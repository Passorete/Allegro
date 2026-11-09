-- Quest Radar · ventana de caza: los enemigos de tus misiones en la zona en la que estás.
--
-- Cada fila es un botón (como las macros de "/target" de las guías): al pulsarlo se busca a
-- ese enemigo. Si está cerca, se selecciona, se le pone la calavera y un icono grande encima
-- para que no se pierda (pensado para enemigos únicos que patrullan una zona).
local _, TS = ...; local ns = TS.QR
local HU = ns:NewModule("Hunt")
local API = TS.API
local Safe = ns.Safe
local DB, QD, MN, UI

local MAX_ROWS = 15
local ROW_H = 22
local WIDTH = 236
local SKULL = 8

local frame
local rows = {}
HU.list = {}
HU.hunting = {}   -- npcID -> momento en que lo buscaste
local dirty = false
local alerted = {}
local marks = {}   -- unidad -> marca sobre la placa

local function Cfg() return ns.db.hunt end

local RANK_TEXT = { [1] = "Élite", [2] = "Raro élite", [3] = "Jefe", [4] = "Raro" }
local RANK_COLOR = { [1] = { 1, 0.82, 0.2 }, [2] = { 0.75, 0.55, 1 }, [3] = { 1, 0.35, 0.3 }, [4] = { 0.75, 0.75, 1 } }

---------------------------------------------------------------------------
-- Lista de enemigos de la zona
---------------------------------------------------------------------------
local function FriendlyToMe(npcID)
    local f = DB:Npc(npcID, "friendlyToFaction")
    if not f or f == "" then return false end
    local me = UnitFactionGroup("player") == "Horde" and "H" or "A"
    return f:find(me, 1, true) ~= nil
end

local function CurrentMap()
    return C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
end

function HU:Build()
    local list, byID = {}, {}
    local mapID = CurrentMap()
    if not (mapID and DB and DB.ready and QD) then return list end
    for _, q in ipairs(QD.list) do
        if not q.complete then
            for _, p in ipairs(MN.PendingObjectives(q)) do
                for _, src in ipairs(DB:ObjectiveSources(p.o)) do
                    local key = src.key
                    if key and key:sub(1, 1) == "n" and (src.kind == "kill" or src.kind == "loot") then
                        local id = tonumber(key:sub(2))
                        local e = byID[id]
                        if not e then
                            local n = 0
                            DB:EachPoint(DB:SourceSpawns(key), mapID, function() n = n + 1 end)
                            local name = DB:SourceName(key)
                            if n > 0 and name and name ~= "" and not FriendlyToMe(id) then
                                local rank = tonumber(DB:Npc(id, "rank")) or 0
                                e = {
                                    npcID = id, key = key, name = name, kind = src.kind, spawns = n,
                                    rank = rank, quests = {}, objective = p.lo,
                                    special = rank > 0 or n <= 3,
                                }
                                byID[id] = e
                                list[#list + 1] = e
                            end
                        end
                        if e then
                            e.quests[q.id] = q.title
                            if src.kind == "kill" then e.kind = "kill" end
                            if not e.objective then e.objective = p.lo end
                        end
                    end
                end
            end
        end
    end
    table.sort(list, function(a, b)
        if a.special ~= b.special then return a.special end
        if a.spawns ~= b.spawns then return a.spawns < b.spawns end
        return a.name < b.name
    end)
    return list
end

function HU:Find(npcID)
    for _, e in ipairs(self.list) do if e.npcID == npcID then return e end end
end

---------------------------------------------------------------------------
-- Icono grande sobre la placa (enemigos únicos o los que estás buscando)
---------------------------------------------------------------------------
local function Tex(f, file, layer, blend)
    local t = f:CreateTexture(nil, layer or "ARTWORK")
    t:SetTexture(ns.MEDIA .. file)
    if blend then t:SetBlendMode(blend) end
    return t
end

local function CreateMark(plate)
    local f = CreateFrame("Frame", nil, plate)
    f:SetSize(44, 44)
    f:SetPoint("BOTTOM", plate, "TOP", 0, 34)
    f:SetFrameStrata("HIGH")
    f.rays = Tex(f, "rays", "BACKGROUND", "ADD")
    f.rays:SetSize(110, 110)
    f.rays:SetPoint("CENTER")
    f.glow = Tex(f, "glow", "BORDER", "ADD")
    f.glow:SetSize(90, 90)
    f.glow:SetPoint("CENTER")
    f.icon = Tex(f, "kill", "ARTWORK")
    f.icon:SetAllPoints()
    f.arrow = Tex(f, "navarrow", "ARTWORK")
    f.arrow:SetSize(26, 26)
    f.arrow:SetPoint("TOP", f, "BOTTOM", 0, 2)
    f.arrow:SetRotation(math.pi)
    f.label = f:CreateFontString(nil, "OVERLAY")
    f.label:SetFont(STANDARD_TEXT_FONT, 12, "OUTLINE")
    f.label:SetPoint("BOTTOM", f, "TOP", 0, 4)
    f.anims = {}
    local ag = f.rays:CreateAnimationGroup()
    ag:SetLooping("REPEAT")
    local r = ag:CreateAnimation("Rotation")
    r:SetDegrees(-360)
    r:SetDuration(6)
    f.anims[#f.anims + 1] = ag
    local ag2 = f.glow:CreateAnimationGroup()
    ag2:SetLooping("BOUNCE")
    local a = ag2:CreateAnimation("Alpha")
    a:SetFromAlpha(0.4)
    a:SetToAlpha(1)
    a:SetDuration(0.7)
    f.anims[#f.anims + 1] = ag2
    local ag3 = f:CreateAnimationGroup()
    ag3:SetLooping("BOUNCE")
    local t = ag3:CreateAnimation("Translation")
    t:SetOffset(0, 8)
    t:SetDuration(0.6)
    t:SetSmoothing("IN_OUT")
    f.anims[#f.anims + 1] = ag3
    plate.QuestRadarHuntMark = f
    return f
end

local function HideMark(plate)
    local f = plate and plate.QuestRadarHuntMark
    if not f then return end
    f:Hide()
    for _, ag in ipairs(f.anims) do ag:Stop() end
end

local function ShowMark(plate, e)
    local f = plate.QuestRadarHuntMark or CreateMark(plate)
    local r, g, b = ns.KindColor(e.kind)
    f.rays:SetVertexColor(r, g, b)
    f.glow:SetVertexColor(r, g, b)
    f.arrow:SetVertexColor(r, g, b)
    f.icon:SetTexture(ns.KindIcon(e.kind))
    f.label:SetText(e.name)
    local c = RANK_COLOR[e.rank] or { r, g, b }
    f.label:SetTextColor(c[1], c[2], c[3])
    if not f:IsShown() or not f.anims[1]:IsPlaying() then
        f:Show()
        for _, ag in ipairs(f.anims) do ag:Play() end
    end
end

local function Wanted(e)
    if not e then return false end
    if HU.hunting[e.npcID] and GetTime() - HU.hunting[e.npcID] < 300 then return true end
    return e.special and Cfg().highlightSpecial
end

function HU:UpdatePlate(unit)
    if not (C_NamePlate and C_NamePlate.GetNamePlateForUnit) then return end
    local ok, plate = pcall(C_NamePlate.GetNamePlateForUnit, unit)
    if not ok or not plate or ns.IsSecret(plate) then return end
    local id = API.NpcID(unit)
    local e = id and self:Find(id)
    local dead = UnitIsDead and Safe(UnitIsDead(unit))
    if not Cfg().enabled or not Cfg().highlight or not Wanted(e) or dead then
        HideMark(plate)
        marks[unit] = nil
        return
    end
    ShowMark(plate, e)
    marks[unit] = plate
    -- aviso: un enemigo que buscas está a la vista
    if Cfg().alert then
        local now = GetTime()
        if not alerted[e.npcID] or now - alerted[e.npcID] > 60 then
            alerted[e.npcID] = now
            if ns.Toasts and ns.Toasts.Show then
                ns.Toasts:Show({
                    key = "hunt:" .. e.npcID, kind = e.kind, title = "¡" .. e.name .. " está cerca!",
                    sub = RANK_TEXT[e.rank] or "Enemigo de misión", sound = ns.SOUNDS.zone, duration = 4,
                })
            end
        end
    end
end

function HU:UpdatePlates()
    if not (C_NamePlate and C_NamePlate.GetNamePlates) then return end
    for _, plate in ipairs(C_NamePlate.GetNamePlates() or {}) do
        local unit = plate.namePlateUnitToken
        if unit then self:UpdatePlate(unit) end
    end
end

---------------------------------------------------------------------------
-- Pulsar una fila: buscar al enemigo
---------------------------------------------------------------------------
local function OnFound(e)
    HU.hunting[e.npcID] = GetTime()
    if Cfg().mark and GetRaidTargetIndex and SetRaidTarget then
        local ok, idx = pcall(GetRaidTargetIndex, "target")
        -- volver a poner la misma marca la quitaría
        if ok and Safe(idx) ~= SKULL then pcall(SetRaidTarget, "target", SKULL) end
    end
    ns.PlaySound(ns.SOUNDS.ready)
    HU:UpdatePlates()
end

local function PostClick(self)
    local e = self.entry
    if not e then return end
    -- un solo aviso por pulsación (algunos clientes llaman al pulsar y al soltar)
    local now = GetTime()
    if self.lastPost and now - self.lastPost < 0.25 then return end
    self.lastPost = now
    local name = Safe(UnitName("target"))
    local id = API.NpcID("target")
    if UnitExists("target") and (id == e.npcID or name == e.name) and not Safe(UnitIsDead("target")) then
        self.status:SetText("¡Encontrado!")
        self.status:SetTextColor(0.3, 0.9, 0.4)
        OnFound(e)
    else
        HU.hunting[e.npcID] = GetTime()
        self.status:SetText("No está cerca")
        self.status:SetTextColor(0.9, 0.4, 0.35)
        ns.PlaySound(ns.SOUNDS.clickOff)
    end
    self.statusUntil = GetTime() + 2.5
    C_Timer.After(2.6, function() HU:RefreshTexts() end)
end

local function RowOnEnter(self)
    local e = self.entry
    if not e then return end
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:AddLine(e.name, 1, 1, 1)
    if RANK_TEXT[e.rank] then
        local c = RANK_COLOR[e.rank]
        GameTooltip:AddLine(RANK_TEXT[e.rank], c[1], c[2], c[3])
    end
    for _, title in pairs(e.quests) do GameTooltip:AddLine(title, 1, 0.82, 0) end
    if e.objective and e.objective.text then GameTooltip:AddLine(e.objective.text, 0.9, 0.9, 0.9) end
    if e.spawns <= 3 then
        GameTooltip:AddLine("Único en la zona: puede estar patrullando.", 0.6, 0.62, 0.68)
    end
    GameTooltip:AddLine("Clic: buscarlo y marcarlo", 0.45, 0.8, 1)
    GameTooltip:Show()
end

---------------------------------------------------------------------------
-- Ventana
---------------------------------------------------------------------------
local function CreateRow(i)
    local b = CreateFrame("Button", "QuestRadarHuntButton" .. i, frame, "SecureActionButtonTemplate")
    b:SetHeight(ROW_H)
    -- Retail decide con ActionButtonUseKeyDown; en Classic basta con soltar
    if API.IsRetail() then b:RegisterForClicks("AnyUp", "AnyDown") else b:RegisterForClicks("AnyUp") end
    b:SetAttribute("type", "macro")
    b.hl = UI.Solid(b, "BACKGROUND", { 1, 1, 1, 0.06 })
    b.hl:SetAllPoints()
    b.hl:Hide()
    b.icon = b:CreateTexture(nil, "ARTWORK")
    b.icon:SetSize(16, 16)
    b.icon:SetPoint("LEFT", 4, 0)
    b.name = UI.Font(b, 11, UI.C.text)
    b.name:SetPoint("LEFT", b.icon, "RIGHT", 6, 0)
    b.name:SetWordWrap(false)
    b.status = UI.Font(b, 10, UI.C.muted)
    b.status:SetPoint("RIGHT", -6, 0)
    b.status:SetJustifyH("RIGHT")
    b.name:SetPoint("RIGHT", b.status, "LEFT", -4, 0)
    b:SetScript("PostClick", PostClick)
    b:SetScript("OnEnter", function(self) self.hl:Show() RowOnEnter(self) end)
    b:SetScript("OnLeave", function(self) self.hl:Hide() GameTooltip:Hide() end)
    rows[i] = b
    return b
end

local function Build()
    UI = ns.UI
    frame = CreateFrame("Frame", "QuestRadarHunt", UIParent, "BackdropTemplate")
    frame:SetSize(WIDTH, 40)
    frame:SetFrameStrata("MEDIUM")
    frame:SetClampedToScreen(true)
    frame:SetMovable(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    UI.Backdrop(frame, { 0.067, 0.071, 0.090, 0.82 }, { 0.19, 0.2, 0.245, 0.7 })
    frame.logo = frame:CreateTexture(nil, "ARTWORK")
    frame.logo:SetTexture(ns.MEDIA .. "kill")
    frame.logo:SetSize(14, 14)
    frame.logo:SetPoint("TOPLEFT", 8, -7)
    frame.title = UI.Font(frame, 11, UI.C.accent, "OUTLINE")
    frame.title:SetPoint("LEFT", frame.logo, "RIGHT", 5, 0)
    frame.title:SetText("Enemigos de la zona")
    frame.count = UI.Font(frame, 10, UI.C.muted)
    frame.count:SetPoint("TOPRIGHT", -8, -9)
    frame:SetScript("OnDragStart", function(self) if not Cfg().locked then self:StartMoving() end end)
    frame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local a, _, b, x, y = self:GetPoint()
        Cfg().point = { a, b, x, y }
    end)
    for i = 1, MAX_ROWS do CreateRow(i) end
    local p = Cfg().point
    frame:SetPoint(p[1], UIParent, p[2], p[3], p[4])
    frame:SetScale(Cfg().scale or 1)
    frame:Hide()
end

-- textos de las filas (se puede hacer en combate)
function HU:RefreshTexts()
    if not frame then return end
    local now = GetTime()
    for _, b in ipairs(rows) do
        local e = b.entry
        if e and b:IsShown() and not (b.statusUntil and now < b.statusUntil) then
            local o = e.objective
            local txt = ""
            if o and o.need and o.need > 1 and not o.isPercent then txt = string.format("%d/%d", o.have or 0, o.need) end
            if RANK_TEXT[e.rank] then txt = RANK_TEXT[e.rank] .. (txt ~= "" and ("  " .. txt) or "") end
            b.status:SetText(txt)
            local c = RANK_COLOR[e.rank] or UI.C.muted
            b.status:SetTextColor(c[1], c[2], c[3])
        end
    end
end

function HU:Update()
    if not frame then return end
    if InCombatLockdown() then dirty = true return end
    dirty = false
    self.list = self:Build()
    local cfg = Cfg()
    local n = math.min(#self.list, MAX_ROWS)
    if not cfg.enabled or n == 0 then
        frame:Hide()
        for _, b in ipairs(rows) do b.entry = nil b:Hide() end
        self:UpdatePlates()
        return
    end
    local y = -26
    for i, b in ipairs(rows) do
        local e = self.list[i]
        b.entry = e
        if e then
            b:SetAttribute("macrotext", "/targetexact " .. e.name)
            b.icon:SetTexture(ns.KindIcon(e.kind))
            b.name:SetText(e.name)
            local c = e.special and (RANK_COLOR[e.rank] or { 1, 0.82, 0.2 }) or UI.C.text
            b.name:SetTextColor(c[1], c[2], c[3])
            b:ClearAllPoints()
            b:SetPoint("TOPLEFT", 4, y)
            b:SetPoint("TOPRIGHT", -4, y)
            b:Show()
            y = y - ROW_H
        else
            b:SetAttribute("macrotext", nil)
            b:Hide()
        end
    end
    frame.count:SetText(#self.list > MAX_ROWS and (MAX_ROWS .. "/" .. #self.list) or tostring(#self.list))
    frame:SetHeight(-y + 6)
    frame:Show()
    self:RefreshTexts()
    self:UpdatePlates()
end

function HU:Toggle()
    ns:Set("hunt.enabled", not Cfg().enabled)
    ns:Print("Ventana de enemigos: " .. (Cfg().enabled and "activada" or "desactivada"))
end

function HU:OnLogin()
    DB, QD, MN = ns.Database, ns.QuestData, ns.MapNotes
    Build()
    local function req() ns:Debounce("hunt", 0.5, function() HU:Update() end) end
    ns:Listen("QUESTS_UPDATED", req)
    ns:Listen("DB_READY", req)
    ns:Listen("CONFIG_HUNT", req)
    ns:On("ZONE_CHANGED_NEW_AREA", req)
    ns:On("PLAYER_ENTERING_WORLD", req)
    ns:On("PLAYER_REGEN_ENABLED", function() if dirty then HU:Update() end end)
    ns:Listen("OBJECTIVE_PROGRESS", function() HU:RefreshTexts() end)
    ns:On("NAME_PLATE_UNIT_ADDED", function(_, unit) HU:UpdatePlate(unit) end)
    ns:On("NAME_PLATE_UNIT_REMOVED", function(_, unit)
        HideMark(marks[unit])
        marks[unit] = nil
    end)
    ns:On("UNIT_HEALTH", function(_, unit) if marks[unit] then HU:UpdatePlate(unit) end end)
    C_Timer.After(2, req)
end

BINDING_NAME_QUESTRADAR_HUNT = "Ventana de enemigos de la zona"
TS.DefineGlobal("QuestRadar_ToggleHunt", function() HU:Toggle() end)
_G["BINDING_NAME_CLICK QuestRadarHuntButton1:LeftButton"] = "Buscar el primer enemigo de la lista"
