-- Quest Radar · notas en el mapa (como Questie): quién da misiones, dónde se entregan,
-- dónde están los enemigos y objetos de tus objetivos, y la ruta que siguen los PNJ.
local _, TS = ...; local ns = TS.QR
local MN = ns:NewModule("MapNotes")
local DB, QD

local TEMPLATE = "QuestRadarMapPinTemplate"
local cache = {}        -- uiMapID -> { version, notes, paths }
local stateVersion = 0  -- sube cuando cambian misiones, nivel o configuración

local function Cfg() return ns.db.mapNotes end

-- Iconos de las notas
local ICONS = {
    available = ns.MEDIA .. "quest",
    available_low = ns.MEDIA .. "available_low",
    repeatable = ns.MEDIA .. "repeat",
    event = ns.MEDIA .. "event",
    turnin = ns.MEDIA .. "turnin",
}
function MN.NoteIcon(kind)
    return ICONS[kind] or ns.KindIcon(kind)
end

-- prioridad cuando varias cosas caen en el mismo sitio
local PRIORITY = { turnin = 1, available = 2, event = 3, repeatable = 4, available_low = 5 }

---------------------------------------------------------------------------
-- Construcción de notas para un mapa
---------------------------------------------------------------------------
local function FriendlyToMe(key)
    if key:sub(1, 1) ~= "n" then return true end
    local f = DB:Npc(tonumber(key:sub(2)), "friendlyToFaction")
    if not f or f == "" then return true end
    local me = UnitFactionGroup("player") == "Horde" and "H" or "A"
    return f:find(me, 1, true) ~= nil
end

-- empareja los objetivos de la base de datos con los del registro de misiones
local function MatchObjectives(q, dbObjs)
    local out = {}
    local logs = q.objectives
    local plain = {}
    for i, o in ipairs(dbObjs) do
        if not o.extra and o.type ~= "reputation" and o.type ~= "spell" then plain[#plain + 1] = i end
    end
    local used = {}
    -- por nombre
    for _, i in ipairs(plain) do
        local o = dbObjs[i]
        if o.name then
            local words = QD.Words(o.name)
            if #words > 0 then
                for _, lo in ipairs(logs) do
                    if not used[lo] then
                        local lw = {}
                        for _, w in ipairs(QD.Words(lo.label)) do lw[w] = true end
                        local all = true
                        for _, w in ipairs(words) do if not lw[w] then all = false break end end
                        if all then out[i] = lo used[lo] = true break end
                    end
                end
            end
        end
    end
    -- por orden, para los que no coinciden por nombre
    if #plain == #logs then
        for n, i in ipairs(plain) do
            if not out[i] and not used[logs[n]] then out[i] = logs[n] used[logs[n]] = true end
        end
    end
    return out
end

MN.MatchObjectives = MatchObjectives

-- Objetivos de la base de datos que aún te faltan en una misión (con su línea del registro)
-- Tempo Suite: si un objetivo no se pudo emparejar por nombre (traducciones distintas)
-- y queda algo sin terminar en el registro que tampoco se emparejó, cuenta como pendiente
function MN.PendingObjectives(q)
    local out = {}
    local dbObjs = DB:Objectives(q.id)
    local match = MatchObjectives(q, dbObjs)
    local matched, looseLeft = {}, false
    for _, lo in pairs(match) do matched[lo] = true end
    for _, lo in ipairs(q.objectives) do
        if not matched[lo] and not lo.finished then looseLeft = true end
    end
    for i, o in ipairs(dbObjs) do
        local lo = match[i]
        if (lo and not lo.finished) or (not lo and (o.extra or #q.objectives == 0 or looseLeft)) then
            out[#out + 1] = { index = i, o = o, lo = lo }
        end
    end
    return out
end

local function NewBuilder(uiMapID)
    local b = { notes = {}, cells = {}, paths = {}, nPaths = 0, map = uiMapID }
    function b:Place(x, y, kind, cellKey, cell, entry, srcKey)
        local cx, cy = math.floor(x / cell), math.floor(y / cell)
        local k = cellKey .. ":" .. cx .. ":" .. cy
        local n = self.cells[k]
        if not n then
            n = { x = x, y = y, kind = kind, entries = {}, keys = {}, quests = {}, count = 0, uiMapID = uiMapID }
            self.cells[k] = n
            self.notes[#self.notes + 1] = n
        else
            -- posición media del grupo
            n.x = (n.x * n.count + x) / (n.count + 1)
            n.y = (n.y * n.count + y) / (n.count + 1)
            if (PRIORITY[kind] or 9) < (PRIORITY[n.kind] or 9) then n.kind = kind end
        end
        n.count = n.count + 1
        if srcKey then n.keys[srcKey] = true end
        if entry and not n.quests[entry.questID .. ":" .. (entry.text or "")] then
            n.quests[entry.questID .. ":" .. (entry.text or "")] = true
            n.entries[#n.entries + 1] = entry
        end
        return n
    end
    function b:AddPath(key, kind)
        if self.paths[key] or self.nPaths > 40 or key:sub(1, 1) ~= "n" then return end
        local wp = DB:Npc(tonumber(key:sub(2)), "waypoints")
        if type(wp) ~= "table" then return end
        local list = {}
        for area, paths in pairs(wp) do
            if DB:AreaToUi(area) == uiMapID and type(paths) == "table" then
                for _, path in ipairs(paths) do
                    if type(path) == "table" and #path > 1 then list[#list + 1] = path end
                end
            end
        end
        if #list > 0 then
            self.paths[key] = { kind = kind, list = list }
            self.nPaths = self.nPaths + 1
        end
    end
    return b
end

local function PlaceSource(b, key, uiMapID, kind, cellKey, cell, entry, limit)
    local spawns = DB:SourceSpawns(key)
    local placed = 0
    DB:EachPoint(spawns, uiMapID, function(x, y)
        if placed < limit then
            placed = placed + 1
            b:Place(x, y, kind, cellKey, cell, entry, key)
        end
    end)
    if placed > 0 and Cfg().waypoints then b:AddPath(key, kind) end
    return placed
end

-- quienes dan misiones en este mapa (zona y subzonas), sin repetir
local function GiversOn(uiMapID)
    local out, seen = {}, {}
    for _, area in ipairs(DB:UiToAreas(uiMapID)) do
        for _, key in ipairs(DB:ZoneGivers(area) or {}) do
            if not seen[key] then
                seen[key] = true
                out[#out + 1] = key
            end
        end
    end
    return out
end

local function BuildAvailable(b, uiMapID)
    local cfg = Cfg()
    local trivial = DB:TrivialLevel()
    for _, key in ipairs(GiversOn(uiMapID)) do
        local list = DB:QuestsStartedBy(key)
        if list and FriendlyToMe(key) then
            local entries, best = {}, nil
            for _, qid in ipairs(list) do
                if DB:IsAvailable(qid) then
                    local qLevel = DB:QuestLevel(qid) or 0
                    local kind = "available"
                    if ns.EVENT_QUESTS and ns.EVENT_QUESTS[qid] then kind = "event"
                    elseif DB:IsRepeatable(qid) then kind = "repeatable"
                    elseif qLevel > 0 and qLevel <= trivial then kind = "available_low" end
                    if kind ~= "available_low" or cfg.lowLevel then
                        entries[#entries + 1] = { questID = qid, kind = kind, role = "start", level = qLevel }
                        if not best or (PRIORITY[kind] or 9) < (PRIORITY[best] or 9) then best = kind end
                    end
                end
            end
            if best then
                local placed = 0
                DB:EachPoint(DB:SourceSpawns(key), uiMapID, function(x, y)
                    if placed < 12 then
                        placed = placed + 1
                        for _, e in ipairs(entries) do b:Place(x, y, best, "s" .. key, 0.004, e, key) end
                    end
                end)
                if placed > 0 and cfg.waypoints then b:AddPath(key, "available") end
            end
        end
    end
end

local function BuildLog(b, uiMapID)
    local cfg = Cfg()
    for _, q in ipairs(QD.list) do
        if q.complete then
            if cfg.turnin then
                for _, key in ipairs(DB:Finishers(q.id)) do
                    PlaceSource(b, key, uiMapID, "turnin", "t" .. key, 0.004,
                        { questID = q.id, kind = "turnin", role = "finish" }, 12)
                end
            end
        elseif cfg.objectives then
            for _, p in ipairs(MN.PendingObjectives(q)) do
                local i, o, lo = p.index, p.o, p.lo
                do
                    for _, src in ipairs(DB:ObjectiveSources(o)) do
                        local entry = {
                            questID = q.id, kind = src.kind, role = "objective",
                            text = lo and lo.text or o.text or o.name, objective = lo,
                        }
                        local cellKey = "o" .. q.id .. ":" .. i .. ":" .. src.kind
                        if src.key then
                            PlaceSource(b, src.key, uiMapID, src.kind, cellKey, 0.03, entry, 150)
                        elseif src.spawns then
                            local n = 0
                            DB:EachPoint(src.spawns, uiMapID, function(x, y)
                                if n < 40 then n = n + 1 b:Place(x, y, src.kind, cellKey, 0.02, entry) end
                            end)
                        end
                    end
                end
            end
        end
    end
end

function MN:Build(uiMapID)
    if not uiMapID or not DB or not DB.ready or not Cfg().enabled then return nil end
    local c = cache[uiMapID]
    if c and c.version == stateVersion then return c end
    local b = NewBuilder(uiMapID)
    if Cfg().available then BuildAvailable(b, uiMapID) end
    BuildLog(b, uiMapID)
    for _, n in ipairs(b.notes) do
        n.icon = MN.NoteIcon(n.kind)
        -- misiones de la nota (para el modo "enfocar")
        n.questSet = {}
        for _, e in ipairs(n.entries) do n.questSet[e.questID] = true end
    end
    c = { version = stateVersion, notes = b.notes, paths = b.paths }
    cache[uiMapID] = c
    return c
end

function MN:Invalidate()
    stateVersion = stateVersion + 1
    wipe(cache)
    ns:Fire("MAPNOTES_CHANGED")
end

-- transparencia de una nota según la misión enfocada
function MN:NoteAlpha(n)
    local focus = ns.focusQuest
    if not focus then return 1 end
    if n.questSet and n.questSet[focus] then return 1 end
    return Cfg().fadeOthers
end

-- Tempo Suite: en el mapa del mundo la misión enfocada se resalta un poco más grande
-- (antes el resto se transparentaba y parecía que faltaban iconos)
function MN:NoteScale(n)
    local focus = ns.focusQuest
    if focus and n.questSet and n.questSet[focus] then return 1.25 end
    return 1
end

---------------------------------------------------------------------------
-- Tooltip de una nota
---------------------------------------------------------------------------
local ROLE_TEXT = { start = "Da la misión", finish = "Entrega aquí" }

local function QuestColor(level)
    if not level or level <= 0 then return 1, 0.82, 0 end
    if GetQuestDifficultyColor then
        local ok, c = pcall(GetQuestDifficultyColor, level)
        if ok and c then return c.r, c.g, c.b end
    end
    return 1, 0.82, 0
end

function MN:FillTooltip(tt, n)
    local shift = IsShiftKeyDown()
    local key = next(n.keys)
    local srcName = key and DB:SourceName(key)
    tt:SetText(srcName or "Misión", 1, 1, 1)
    if shift and key then
        local _, id, what = DB:Source(key)
        tt:AddLine((what == "npc" and "PNJ " or "Objeto ") .. id, 0.5, 0.5, 0.55)
    end
    local shown = 0
    for _, e in ipairs(n.entries) do
        shown = shown + 1
        if shown > 12 then
            tt:AddLine("...", 0.6, 0.6, 0.6)
            break
        end
        local q = QD.quests[e.questID]
        local level = e.level or DB:QuestLevel(e.questID)
        local title = (q and q.title) or DB:QuestName(e.questID)
        local r, g, b = QuestColor(level)
        local prefix = (level and level > 0) and ("[" .. level .. "] ") or ""
        tt:AddLine(" ", 1, 1, 1)
        -- Tempo Suite: si la recompensa te mejora (GearAdvisor), se dice al lado del título
        local badge = ns.RewardBadge and ns.RewardBadge(e.questID)
        tt:AddLine(prefix .. title .. (badge and ("  " .. badge.text) or ""), r, g, b)
        if e.role == "objective" then
            local k = ns.KINDS[e.kind]
            local text = e.objective and e.objective.text or e.text or ""
            if text ~= "" then tt:AddLine("   " .. text, 0.92, 0.92, 0.92, true) end
            if k then tt:AddLine("   " .. k.label, k.color[1], k.color[2], k.color[3]) end
            if ns.Party then ns.Party:AddTooltipLines(tt, e.questID, e.objective and e.objective.index) end
        else
            local k = e.kind
            local cr, cg, cb = 0.91, 0.71, 0.13
            if k == "available_low" then cr, cg, cb = 0.6, 0.6, 0.62
            elseif k == "repeatable" then cr, cg, cb = 0.3, 0.6, 1
            elseif k == "event" then cr, cg, cb = 0.9, 0.4, 0.7 end
            local tag = ROLE_TEXT[e.role] or ""
            if k == "repeatable" then tag = tag .. " (repetible)" end
            if k == "event" then tag = tag .. " (evento)" end
            tt:AddLine("   " .. tag, cr, cg, cb)
        end
        if shift then
            local qLevel, reqLevel = DB:QuestLevel(e.questID)
            local xp = DB:QuestXP(e.questID)
            local parts = { "ID " .. e.questID }
            if qLevel and qLevel > 0 then parts[#parts + 1] = "nivel " .. qLevel end
            if reqLevel and reqLevel > 0 then parts[#parts + 1] = "requiere " .. reqLevel end
            if xp and xp > 0 then parts[#parts + 1] = ns.Short(xp) .. " PX" end
            tt:AddLine("   " .. table.concat(parts, "  ·  "), 0.55, 0.75, 1)
        end
    end
    tt:AddLine(" ")
    if not shift then tt:AddLine("Mayús: más información", 0.5, 0.5, 0.55) end
    tt:AddLine("Clic: flecha hasta aquí", 0.45, 0.8, 1)
end

function MN:OnNoteClick(n)
    if ns.Arrow then
        local title = n.entries[1] and ((QD.quests[n.entries[1].questID] or {}).title or DB:QuestName(n.entries[1].questID))
        local key = next(n.keys)
        ns.Arrow:SetTarget(n.uiMapID, n.x, n.y, (key and DB:SourceName(key)) or title, n.entries[1] and n.entries[1].questID)
    end
end

---------------------------------------------------------------------------
-- Mapa del mundo: proveedor de datos con chinchetas propias
---------------------------------------------------------------------------
local provider, pinMixin, linesFrame, linePool = nil, nil, nil, {}
-- Tempo Suite: zonas de los objetivos dibujadas con la base de datos (donde el juego no las pone),
-- y chinchetas propias si el sistema de chinchetas del mapa falla en este cliente
local areaFrame, areaPool = nil, {}
local overlayFrame, overlayPins, createPin = nil, {}, nil
local useOverlay = false

local function PinOnEnter(self)
    if not self.note then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    MN:FillTooltip(GameTooltip, self.note)
    GameTooltip:Show()
    self.hl:Show()
end
local function PinOnLeave(self)
    GameTooltip:Hide()
    self.hl:Hide()
end
local function PinOnMouseUp(self, button)
    if button == "LeftButton" and self.note then MN:OnNoteClick(self.note) end
end

local function SetupWorldMap()
    if provider or not (WorldMapFrame and WorldMapFrame.AddDataProvider and WorldMapFrame.GetCanvas
        and MapCanvasDataProviderMixin and MapCanvasPinMixin) then return end
    provider = CreateFromMixins(MapCanvasDataProviderMixin)
    pinMixin = CreateFromMixins(MapCanvasPinMixin)

    function pinMixin:OnLoad()
        self:UseFrameLevelType("PIN_FRAME_LEVEL_AREA_POI")
        self:SetScalingLimits(1, 1.0, 1.25)
    end
    -- Tempo Suite: por encima de todo lo del mapa (las zonas de misión del juego son semitransparentes
    -- y, si quedaban encima, los iconos se veían borrosos)
    local TOP_TYPES = { "PIN_FRAME_LEVEL_TOPMOST", "PIN_FRAME_LEVEL_SUPER_TRACKED_QUEST", "PIN_FRAME_LEVEL_ACTIVE_QUEST",
        "PIN_FRAME_LEVEL_QUEST_PING", "PIN_FRAME_LEVEL_STORY_LINE", "PIN_FRAME_LEVEL_AREA_POI" }
    function pinMixin:ApplyFrameLevel()
        local top
        local map = self.GetMap and self:GetMap()
        local mgr = map and map.GetPinFrameLevelsManager and map:GetPinFrameLevelsManager()
        if mgr then
            for _, t in ipairs(TOP_TYPES) do
                local ok, lvl = pcall(mgr.GetValidFrameLevel, mgr, t)
                if ok and type(lvl) == "number" and (not top or lvl > top) then top = lvl end
            end
        end
        if not top then top = (self:GetParent() and self:GetParent():GetFrameLevel() or 0) + 50 end
        self:SetFrameLevel(top + 5)
    end
    function pinMixin:OnAcquired(note)
        self.note = note
        local s = Cfg().iconSize * MN:NoteScale(note)
        self:SetSize(s, s)
        self.icon:SetTexture(note.icon)
        self:SetAlpha(1)   -- Tempo Suite: en el mapa del mundo nunca se transparentan
        self:SetPosition(note.x, note.y)
        self:Show()
    end
    function pinMixin:OnReleased()
        self.note = nil
    end
    pinMixin.SetPassThroughButtons = function() end   -- evita errores en combate

    local canvas = WorldMapFrame:GetCanvas()
    local pool
    local function create()
        local f = CreateFrame("Frame", nil, canvas)
        f:SetSize(16, 16)
        f.icon = f:CreateTexture(nil, "ARTWORK")
        f.icon:SetAllPoints()
        f.hl = f:CreateTexture(nil, "BACKGROUND")
        f.hl:SetTexture(ns.MEDIA .. "glow")
        f.hl:SetBlendMode("ADD")
        f.hl:SetPoint("TOPLEFT", -8, 8)
        f.hl:SetPoint("BOTTOMRIGHT", 8, -8)
        f.hl:Hide()
        f:EnableMouse(true)
        f:SetScript("OnEnter", PinOnEnter)
        f:SetScript("OnLeave", PinOnLeave)
        f:SetScript("OnMouseUp", PinOnMouseUp)
        return Mixin(f, pinMixin)
    end
    createPin = create
    local function reset(_, pin)
        pin:Hide()
        pin:ClearAllPoints()
        if pin.OnReleased then pin:OnReleased() end
        pin.pinTemplate = nil
        pin.owningMap = nil
    end
    if CreateUnsecuredRegionPoolInstance then
        pool = CreateUnsecuredRegionPoolInstance(TEMPLATE)
    else
        pool = CreateFramePool("FRAME")
    end
    pool.parent = canvas
    pool.createFunc, pool.creationFunc = create, create
    pool.resetFunc, pool.resetterFunc = reset, reset
    WorldMapFrame.pinPools[TEMPLATE] = pool

    -- capa de líneas para las rutas de los PNJ
    linesFrame = CreateFrame("Frame", nil, canvas)
    linesFrame:SetAllPoints(canvas)
    linesFrame:SetFrameLevel(canvas:GetFrameLevel() + 1)
    -- Tempo Suite: capa de zonas (debajo de las líneas) y capa de chinchetas de respaldo
    areaFrame = CreateFrame("Frame", nil, canvas)
    areaFrame:SetAllPoints(canvas)
    areaFrame:SetFrameLevel(canvas:GetFrameLevel() + 1)
    overlayFrame = CreateFrame("Frame", nil, canvas)
    overlayFrame:SetAllPoints(canvas)
    overlayFrame:SetFrameLevel(canvas:GetFrameLevel() + 20)

    function provider:RemoveAllData()
        pcall(self:GetMap().RemoveAllPinsByTemplate, self:GetMap(), TEMPLATE)
        for _, l in ipairs(linePool) do l:Hide() end
        for _, t in ipairs(areaPool) do t:Hide() end
        for _, p in ipairs(overlayPins) do p:Hide() end
    end
    function provider:RefreshAllData()
        self:RemoveAllData()
        local cfg = Cfg()
        local map = self:GetMap()
        local mapID = map:GetMapID()
        -- zonas de los objetivos (aunque las notas estén apagadas: son "zonas en el mapa del mundo")
        MN:DrawAreas(mapID, canvas)
        if not cfg.enabled or not cfg.worldMap then return end
        local data = MN:Build(mapID)
        if not data then return end
        if not useOverlay then
            for _, n in ipairs(data.notes) do
                if not pcall(map.AcquirePin, map, TEMPLATE, n) then
                    -- el sistema de chinchetas de este cliente no acepta las nuestras: plan B
                    useOverlay = true
                    pcall(map.RemoveAllPinsByTemplate, map, TEMPLATE)
                    break
                end
            end
        end
        if useOverlay then MN:DrawOverlay(data, canvas) end
        if cfg.waypoints then MN:DrawPaths(data, canvas) end
    end
    function provider:OnMapChanged() self:RefreshAllData() end
    WorldMapFrame:AddDataProvider(provider)
end

-- Tempo Suite: zona de cada grupo de enemigos u objetos de tus objetivos, como un círculo suave
-- del color del tipo (matar, botín, usar). Solo donde el juego no dibuja la zona de la misión.
local AREA_KINDS = { kill = true, loot = true, interact = true, area = true }
function MN:DrawAreas(mapID, canvas)
    for _, t in ipairs(areaPool) do t:Hide() end
    if not (areaFrame and mapID and DB and DB.ready) then return end
    local mcfg = ns.db.minimap
    local mode = mcfg.worldMapMode or "ALL"
    if mode == "NONE" then return end
    local data = MN:Build(mapID) or MN:BuildObjectivesOnly(mapID)
    if not data then return end
    local SH = ns.QuestShapes
    local w, h = canvas:GetWidth(), canvas:GetHeight()
    local radius = math.max(w, h) * 0.026
    local alpha = 0.18 + 0.32 * math.min(1, mcfg.areaAlpha or 0.55)
    local n, gameArea = 0, {}
    for _, note in ipairs(data.notes) do
        if AREA_KINDS[note.kind] then
            local e = note.entries[1]
            local qid = e and e.role == "objective" and e.questID
            local q = qid and QD.quests[qid]
            if q and not q.complete and (mode == "ALL" or not SH or SH.IsTracked(q.id, q.logIndex)) then
                if gameArea[qid] == nil then gameArea[qid] = SH and SH:HasGameArea(qid, mapID) or false end
                if not gameArea[qid] and n < 300 then
                    local r, g, b = ns.KindColor(note.kind)
                    local a = alpha * self:NoteAlpha(note)
                    for _, layer in ipairs({ { "areafill", a, 1 }, { "ring", math.min(1, a * 2.2), 1.02 } }) do
                        n = n + 1
                        local t = areaPool[n]
                        if not t then
                            t = areaFrame:CreateTexture(nil, "ARTWORK")
                            t:SetBlendMode("BLEND")
                            areaPool[n] = t
                        end
                        t:SetTexture(ns.MEDIA .. layer[1])
                        t:SetVertexColor(r, g, b, layer[2])
                        local size = radius * 2 * layer[3]
                        t:SetSize(size, size)
                        t:ClearAllPoints()
                        t:SetPoint("CENTER", areaFrame, "TOPLEFT", note.x * w, -note.y * h)
                        t:Show()
                    end
                end
            end
        end
    end
end

-- notas solo de tus objetivos (para las zonas cuando las notas del mapa están apagadas)
function MN:BuildObjectivesOnly(uiMapID)
    if not uiMapID or not DB or not DB.ready then return nil end
    local b = NewBuilder(uiMapID)
    BuildLog(b, uiMapID)
    for _, n in ipairs(b.notes) do
        n.questSet = {}
        for _, e in ipairs(n.entries) do n.questSet[e.questID] = true end
    end
    return { notes = b.notes, paths = b.paths }
end

-- chinchetas propias sobre el lienzo (solo si el sistema del mapa no acepta las nuestras)
function MN:DrawOverlay(data, canvas)
    if not (overlayFrame and createPin) then return end
    local w, h = canvas:GetWidth(), canvas:GetHeight()
    local cs = (WorldMapFrame.GetCanvasScale and WorldMapFrame:GetCanvasScale()) or 1
    local s = Cfg().iconSize / ((cs and cs > 0) and cs or 1)
    for i, note in ipairs(data.notes) do
        local p = overlayPins[i]
        if not p then
            p = createPin()
            p:SetParent(overlayFrame)
            overlayPins[i] = p
        end
        p.note = note
        p:SetSize(s * MN:NoteScale(note), s * MN:NoteScale(note))
        p.icon:SetTexture(note.icon)
        p:SetAlpha(1)
        p:SetFrameLevel(overlayFrame:GetFrameLevel() + (MN:NoteScale(note) > 1 and 5 or 1))
        p:ClearAllPoints()
        p:SetPoint("CENTER", overlayFrame, "TOPLEFT", note.x * w, -note.y * h)
        p:Show()
    end
end

local PATH_ALPHA = 0.55
function MN:DrawPaths(data, canvas)
    local w, h = canvas:GetWidth(), canvas:GetHeight()
    local n = 0
    for key, p in pairs(data.paths) do
        local r, g, b = ns.KindColor(p.kind == "available" and "turnin" or p.kind)
        local focusAlpha = 1
        if ns.focusQuest then
            focusAlpha = Cfg().fadeOthers
            for _, note in ipairs(data.notes) do
                if note.keys[key] and note.questSet[ns.focusQuest] then focusAlpha = 1 break end
            end
        end
        for _, path in ipairs(p.list) do
            for i = 2, #path do
                if n >= 800 then return end
                local a, c = path[i - 1], path[i]
                n = n + 1
                local l = linePool[n]
                if not l then
                    l = linesFrame:CreateLine(nil, "ARTWORK")
                    l:SetTexture(ns.WHITE)
                    linePool[n] = l
                end
                l:SetThickness(3)
                l:SetStartPoint("TOPLEFT", linesFrame, a[1] / 100 * w, -a[2] / 100 * h)
                l:SetEndPoint("TOPLEFT", linesFrame, c[1] / 100 * w, -c[2] / 100 * h)
                l:SetVertexColor(r, g, b, PATH_ALPHA * focusAlpha)
                l:Show()
            end
        end
    end
end

function MN:RefreshWorldMap()
    if provider and WorldMapFrame:IsShown() then provider:RefreshAllData() end
end

-- Tempo Suite: el mapa puede no estar listo al entrar al juego; se monta en cuanto lo esté
-- y se refresca cada vez que se abre (antes solo se montaba una vez al conectar)
local hooked = false
local function EnsureWorldMap()
    if not provider then
        local ok, err = pcall(SetupWorldMap)
        if not ok then geterrorhandler()(err) end
    end
    if not hooked and WorldMapFrame and WorldMapFrame.HookScript then
        hooked = true
        WorldMapFrame:HookScript("OnShow", function()
            EnsureWorldMap()
            C_Timer.After(0, function() MN:RefreshWorldMap() end)
        end)
    end
end
MN.EnsureWorldMap = EnsureWorldMap

---------------------------------------------------------------------------
function MN:OnLogin()
    DB, QD = ns.Database, ns.QuestData
    if not DB.lib then return end
    EnsureWorldMap()
    ns:On("ADDON_LOADED", function(_, addon)
        if addon == "Blizzard_WorldMap" then EnsureWorldMap() end
    end)
    ns:Listen("CONFIG_MINIMAP", function() MN:RefreshWorldMap() end)
    local function changed()
        ns:Debounce("mapnotes", 0.4, function()
            MN:Invalidate()
            MN:RefreshWorldMap()
        end)
    end
    ns:Listen("DB_READY", changed)
    ns:Listen("DB_CHANGED", changed)
    ns:Listen("QUESTS_UPDATED", changed)
    ns:Listen("CONFIG_MAPNOTES", changed)
    ns:Listen("FOCUS_CHANGED", function()
        ns:Fire("MAPNOTES_CHANGED")
        MN:RefreshWorldMap()
    end)
end
