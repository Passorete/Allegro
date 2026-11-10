-- Quest Radar · flecha de navegación hacia un objetivo (propia, o la de TomTom si está instalado)
local _, TS = ...; local ns = TS.QR
local AR = ns:NewModule("Arrow")
local UI

local frame
local target            -- { uiMapID, x, y, title, questID }
local tomtomUID
local sizeCache = {}

local function Cfg() return ns.db.arrow end

local function MapSize(id)
    local c = sizeCache[id]
    if c then return c[1], c[2] end
    if C_Map.GetMapWorldSize then
        local ok, w, h = pcall(C_Map.GetMapWorldSize, id)
        if ok and w and w > 0 then
            sizeCache[id] = { w, h }
            return w, h
        end
    end
    if C_Map.GetWorldPosFromMapPos and CreateVector2D then
        local ok1, _, tl = pcall(C_Map.GetWorldPosFromMapPos, id, CreateVector2D(0, 0))
        local ok2, _, br = pcall(C_Map.GetWorldPosFromMapPos, id, CreateVector2D(1, 1))
        if ok1 and ok2 and tl and br then
            local w, h = math.abs(tl.y - br.y), math.abs(tl.x - br.x)
            if w > 0 and h > 0 then
                sizeCache[id] = { w, h }
                return w, h
            end
        end
    end
end
AR.MapSize = MapSize

-- Distancia (yardas) y rumbo (radianes, 0 = norte, sentido antihorario) desde el jugador
function AR:Vector(uiMapID, x, y)
    local pos = C_Map.GetPlayerMapPosition and C_Map.GetPlayerMapPosition(uiMapID, "player")
    if not pos then return nil end
    local px, py = pos:GetXY()
    if not px or (px == 0 and py == 0) then return nil end
    local w, h = MapSize(uiMapID)
    if not w then return nil end
    local east, south = (x - px) * w, (y - py) * h
    return math.sqrt(east * east + south * south), math.atan2(-east, -south)
end

---------------------------------------------------------------------------
-- Ventana de la flecha
---------------------------------------------------------------------------
local function Build()
    frame = CreateFrame("Button", "QuestRadarArrow", UIParent)
    frame:SetSize(160, 112)
    frame:SetFrameStrata("MEDIUM")
    frame:SetMovable(true)
    frame:SetClampedToScreen(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:RegisterForClicks("RightButtonUp")
    local p = Cfg().point
    frame:SetPoint(p[1], UIParent, p[2], p[3], p[4])
    frame:SetScale(Cfg().scale)

    frame.glow = frame:CreateTexture(nil, "BACKGROUND")
    frame.glow:SetTexture(ns.MEDIA .. "glow")
    frame.glow:SetBlendMode("ADD")
    frame.glow:SetSize(110, 110)
    frame.glow:SetPoint("TOP", 0, 14)
    frame.glow:SetVertexColor(0.91, 0.71, 0.13, 0.25)

    frame.arrow = frame:CreateTexture(nil, "ARTWORK")
    frame.arrow:SetTexture(ns.MEDIA .. "navarrow")
    frame.arrow:SetSize(64, 64)
    frame.arrow:SetPoint("TOP", 0, -4)

    frame.check = frame:CreateTexture(nil, "ARTWORK")
    frame.check:SetTexture(ns.MEDIA .. "i_check")
    frame.check:SetVertexColor(0.3, 0.85, 0.45)
    frame.check:SetSize(46, 46)
    frame.check:SetPoint("CENTER", frame.arrow, "CENTER")
    frame.check:Hide()

    frame.title = UI.Font(frame, 12, UI.C.text, "OUTLINE")
    frame.title:SetPoint("TOP", frame.arrow, "BOTTOM", 0, -4)
    frame.title:SetWidth(200)
    frame.title:SetJustifyH("CENTER")
    frame.title:SetWordWrap(false)

    frame.dist = UI.Font(frame, 11, { 0.91, 0.71, 0.13 }, "OUTLINE")
    frame.dist:SetPoint("TOP", frame.title, "BOTTOM", 0, -2)
    frame.dist:SetJustifyH("CENTER")

    frame:SetScript("OnDragStart", function(self) if not Cfg().locked then self:StartMoving() end end)
    frame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local a, _, b, x, y = self:GetPoint()
        Cfg().point = { a, b, x, y }
    end)
    frame:SetScript("OnClick", function() AR:Clear() end)
    frame:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
        GameTooltip:SetText(target and target.title or "Flecha", 1, 0.82, 0)
        GameTooltip:AddLine("Arrastrar: mover", 0.8, 0.8, 0.8)
        GameTooltip:AddLine("Clic derecho: quitar la flecha", 0.8, 0.8, 0.8)
        GameTooltip:Show()
    end)
    frame:SetScript("OnLeave", function() GameTooltip:Hide() end)

    local elapsed = 0
    frame:SetScript("OnUpdate", function(self, dt)
        elapsed = elapsed + dt
        if elapsed < 0.03 then return end
        elapsed = 0
        AR:Update()
    end)
    frame:Hide()
end

function AR:Update()
    if not target then frame:Hide() return end
    local dist, bearing = self:Vector(target.uiMapID, target.x, target.y)
    if not dist then
        frame.arrow:SetAlpha(0.3)
        frame.arrow:SetRotation(0)
        frame.dist:SetText("En otra zona")
        return
    end
    frame.arrow:SetAlpha(1)
    if dist < (Cfg().arrive or 8) then
        frame.arrow:Hide()
        frame.check:Show()
        frame.dist:SetText("¡Has llegado!")
        if not target.arrivedAt then
            target.arrivedAt = GetTime()
            ns.PlaySound(ns.SOUNDS.objective)
        elseif GetTime() - target.arrivedAt > 4 and not target.keep then
            AR:Clear()
        end
        return
    end
    target.arrivedAt = nil
    frame.check:Hide()
    frame.arrow:Show()
    local rel = bearing - (GetPlayerFacing() or 0)
    frame.arrow:SetRotation(rel)
    -- verde cuando vas en la buena dirección
    local a = math.abs(((rel + math.pi) % (2 * math.pi)) - math.pi)
    local t = math.max(0, 1 - a / 0.6)
    frame.arrow:SetVertexColor(1 - 0.55 * t, 1 - 0.1 * t, 1 - 0.55 * t)
    frame.dist:SetText(string.format("%d m", dist))
end

---------------------------------------------------------------------------
-- API
---------------------------------------------------------------------------
local function HasTomTom()
    return _G.TomTom and _G.TomTom.AddWaypoint and Cfg().useTomTom
end
function AR:HasTomTom() return _G.TomTom and _G.TomTom.AddWaypoint and true or false end

-- opts (Tempo Suite): { silent = sin sonido, keep = no se quita al llegar, source = quién la pone }
function AR:SetTarget(uiMapID, x, y, title, questID, opts)
    if not uiMapID or not x or not y then return end
    title = title or "Objetivo"
    opts = opts or {}
    if HasTomTom() then
        if tomtomUID then pcall(_G.TomTom.RemoveWaypoint, _G.TomTom, tomtomUID) end
        local ok, uid = pcall(_G.TomTom.AddWaypoint, _G.TomTom, uiMapID, x, y, {
            title = title, from = "Quest Radar", persistent = false, crazy = true,
        })
        tomtomUID = ok and uid or nil
        if ok then
            if not opts.silent then ns.PlaySound(ns.SOUNDS.zone) end
            return
        end
    end
    if not frame then Build() end
    target = { uiMapID = uiMapID, x = x, y = y, title = title, questID = questID, keep = opts.keep, source = opts.source }
    frame.title:SetText(title)
    frame:Show()
    self:Update()
    if not opts.silent then ns.PlaySound(ns.SOUNDS.zone) end
end

function AR:Clear()
    target = nil
    if frame then frame:Hide() end
    if tomtomUID and _G.TomTom then pcall(_G.TomTom.RemoveWaypoint, _G.TomTom, tomtomUID) end
    tomtomUID = nil
end

function AR:GetTarget() return target end

-- Elige el sitio más cercano para avanzar en una misión y apunta hacia él
function AR:PointToQuest(questID)
    local QD, DB = ns.QuestData, ns.Database
    local q = QD:GetQuest(questID)
    local title = q and q.title or (DB and DB.ready and DB:QuestName(questID)) or "Misión"
    local mapID = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
    local best, bestD
    local function consider(m, x, y, label)
        local d = self:Vector(m, x, y) or 1e9
        if not bestD or d < bestD then best, bestD = { m, x, y, label }, d end
    end
    -- 1) notas de la base de datos en el mapa actual
    if mapID and ns.MapNotes then
        local data = ns.MapNotes:Build(mapID)
        if data then
            for _, n in ipairs(data.notes) do
                if n.questSet[questID] then
                    local key = next(n.keys)
                    consider(mapID, n.x, n.y, (key and DB:SourceName(key)) or title)
                end
            end
        end
    end
    -- 2) punto de misión del juego
    if not best and mapID then
        local ok, list = pcall(C_QuestLog.GetQuestsOnMap, mapID)
        if ok and type(list) == "table" then
            for _, info in ipairs(list) do
                if info.questID == questID and info.x then consider(mapID, info.x, info.y, title) end
            end
        end
    end
    -- 3) en otra zona: primer sitio conocido
    if not best and DB and DB.ready then
        local keys
        if not q then keys = DB:Starters(questID)
        elseif q.complete then keys = DB:Finishers(questID)
        else
            keys = {}
            for _, o in ipairs(DB:Objectives(questID)) do
                for _, s in ipairs(DB:ObjectiveSources(o)) do
                    if s.key then keys[#keys + 1] = s.key end
                end
            end
        end
        for _, key in ipairs(keys) do
            local m, x, y = DB:FirstPoint(DB:SourceSpawns(key))
            if m then best = { m, x, y, DB:SourceName(key) or title } break end
        end
    end
    if best then
        self:SetTarget(best[1], best[2], best[3], best[4] or title, questID)
        return true
    end
    ns:Print("No sé dónde está el siguiente paso de \"" .. title .. "\".")
    return false
end

function AR:OnLogin()
    UI = ns.UI
    ns:Listen("CONFIG_ARROW", function()
        if frame then
            frame:SetScale(Cfg().scale)
            local p = Cfg().point
            frame:ClearAllPoints()
            frame:SetPoint(p[1], UIParent, p[2], p[3], p[4])
        end
    end)
    -- al entregar la misión de la flecha, se quita sola
    ns:On("QUEST_TURNED_IN", function(_, questID)
        if target and target.questID == questID then AR:Clear() end
    end)
end
