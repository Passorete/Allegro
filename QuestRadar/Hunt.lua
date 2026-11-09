-- Quest Radar · ventana de enemigos: los enemigos de las misiones de la zona en la que estás.
--
-- Cada fila es un botón seguro con "/targetexact <nombre>" (como las macros de las guías):
-- al pulsarlo se selecciona a ese enemigo si está cerca. Nada más: sin iconos ni avisos extra.
--
-- Los botones que seleccionan objetivos son "protegidos": el juego no deja tocarlos (crear,
-- mover, mostrar, cambiar su macro) en combate. Todo eso se hace solo fuera de combate y lo
-- pendiente se aplica al salir.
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
local dirty = false

local function Cfg() return ns.db.hunt end

local RANK_TEXT = { [1] = "Élite", [2] = "Raro élite", [3] = "Jefe", [4] = "Raro" }
local RANK_COLOR = { [1] = { 1, 0.82, 0.2 }, [2] = { 0.75, 0.55, 1 }, [3] = { 1, 0.35, 0.3 }, [4] = { 0.75, 0.75, 1 } }

---------------------------------------------------------------------------
-- Lista: enemigos de las misiones de ESTA zona que aparecen en esta zona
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

local function MapName(mapID)
    local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(mapID)
    return info and info.name
end

-- ¿la misión es de esta zona? Por la base de datos (zona de la misión) o, si no la trae,
-- por la cabecera del registro de misiones (el nombre de la zona)
function HU:QuestInZone(q, mapID, zoneName)
    local zone = tonumber(DB:Quest(q.id, "zoneOrSort"))
    if zone and zone > 0 then
        local ui = DB:AreaToUi(zone) or DB:AreaToUi(DB:ParentArea(zone))
        if ui then return ui == mapID end
    end
    return zoneName ~= nil and q.header == zoneName
end

function HU:Build()
    local list, byID = {}, {}
    local mapID = CurrentMap()
    if not (mapID and DB and DB.ready and QD) then return list end
    local zoneName = MapName(mapID)
    for _, q in ipairs(QD.list) do
        if not q.complete and self:QuestInZone(q, mapID, zoneName) then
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

---------------------------------------------------------------------------
-- Pulsar una fila: la macro ya lo ha seleccionado (si estaba cerca)
---------------------------------------------------------------------------
local function PostClick(self)
    local e = self.entry
    if not e then return end
    -- una sola vez por pulsación (algunos clientes llaman al pulsar y al soltar)
    local now = GetTime()
    if self.lastPost and now - self.lastPost < 0.25 then return end
    self.lastPost = now
    local name = Safe(UnitName("target"))
    local id = API.NpcID("target")
    if UnitExists("target") and (id == e.npcID or name == e.name) then
        self.status:SetText("Seleccionado")
        self.status:SetTextColor(0.3, 0.9, 0.4)
        -- calavera solo si el jugador lo ha pedido en las opciones (volver a ponerla la quitaría)
        if Cfg().mark and GetRaidTargetIndex and SetRaidTarget then
            local ok, idx = pcall(GetRaidTargetIndex, "target")
            if ok and Safe(idx) ~= SKULL then pcall(SetRaidTarget, "target", SKULL) end
        end
    else
        self.status:SetText("No está cerca")
        self.status:SetTextColor(0.9, 0.4, 0.35)
    end
    self.statusUntil = now + 2.5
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
    GameTooltip:AddLine("Clic: seleccionarlo si está cerca", 0.45, 0.8, 1)
    GameTooltip:Show()
end

---------------------------------------------------------------------------
-- Ventana (solo se crea y se toca fuera de combate)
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
    if frame or InCombatLockdown() then return end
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
    -- moverla solo fuera de combate (en combate el juego lo bloquea)
    frame:SetScript("OnDragStart", function(self)
        if not Cfg().locked and not InCombatLockdown() then self:StartMoving() self.moving = true end
    end)
    frame:SetScript("OnDragStop", function(self)
        if not self.moving then return end
        self.moving = nil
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

-- textos de las filas (solo texto: se puede en combate)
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
    if InCombatLockdown() then dirty = true return end
    Build()
    if not frame then return end
    dirty = false
    self.list = self:Build()
    local cfg = Cfg()
    local n = math.min(#self.list, MAX_ROWS)
    if not cfg.enabled or n == 0 then
        frame:Hide()
        for _, b in ipairs(rows) do b.entry = nil b:Hide() end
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
end

function HU:Toggle()
    ns:Set("hunt.enabled", not Cfg().enabled)
    local msg = "Ventana de enemigos: " .. (Cfg().enabled and "activada" or "desactivada")
    if InCombatLockdown() then msg = msg .. " (al salir de combate)" end
    ns:Print(msg)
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
    ns:On("PLAYER_REGEN_ENABLED", function() if dirty or not frame then HU:Update() end end)
    ns:Listen("OBJECTIVE_PROGRESS", function() HU:RefreshTexts() end)
    C_Timer.After(2, req)
end

BINDING_NAME_QUESTRADAR_HUNT = "Ventana de enemigos de la zona"
TS.DefineGlobal("QuestRadar_ToggleHunt", function() HU:Toggle() end)
_G["BINDING_NAME_CLICK QuestRadarHuntButton1:LeftButton"] = "Seleccionar el primer enemigo de la lista"
