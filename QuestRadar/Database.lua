-- Quest Radar · base de datos de misiones
-- Usa la base de datos de Questie (addon "QuestieDB") si está instalada: quién da cada misión,
-- dónde se entrega, dónde están los enemigos y objetos, rutas de los PNJ, experiencia...
local _, TS = ...; local ns = TS.QR
local DB = ns:NewModule("Database")

DB.ready = false
DB.status = "missing"      -- missing | old | loading | ok
DB.CONTRACT = 4            -- versión de la API de QuestieDB para la que está hecho Quest Radar

local L, Q, N, O, I
local areaToUi, uiToArea, subToParent, dungeons = {}, {}, {}, {}
local xpDB

DB.completed = {}          -- questID -> true (misiones ya hechas por este personaje)
local starters = {}        -- "n123" / "o45" -> { questIDs que empieza }
local zoneGivers = {}      -- areaID -> { "n123", "o45", ... }
local zoneQuests = {}      -- areaID -> { questIDs de esa zona }
local availCache = {}      -- questID -> true/false (se borra cuando cambia el personaje)
local objCache = {}        -- questID -> objetivos de la base de datos

---------------------------------------------------------------------------
-- Lectura segura
---------------------------------------------------------------------------
local function Get(entity, id, field)
    if not entity or not id then return nil end
    local ok, v = pcall(entity.Get, id, field)
    if ok then return v end
end
function DB:Quest(id, field) return Get(Q, id, field) end
function DB:Npc(id, field) return Get(N, id, field) end
function DB:Object(id, field) return Get(O, id, field) end
function DB:Item(id, field) return Get(I, id, field) end

-- "n123" -> PNJ 123, "o45" -> objeto 45
function DB:Source(key)
    local t, id = key:sub(1, 1), tonumber(key:sub(2))
    if t == "n" then return N, id, "npc" end
    return O, id, "object"
end
function DB:SourceName(key)
    local entity, id = self:Source(key)
    return Get(entity, id, "name")
end
function DB:SourceSpawns(key)
    local entity, id = self:Source(key)
    return Get(entity, id, "spawns")
end

---------------------------------------------------------------------------
-- Zonas: AreaID (base de datos) <-> UiMapID (mapas del juego)
---------------------------------------------------------------------------
local function LoadTable(s)
    if type(s) == "table" then return s end
    if type(s) ~= "string" then return {} end
    local fn = loadstring(s)
    if not fn then return {} end
    local ok, t = pcall(fn)
    return (ok and type(t) == "table") and t or {}
end

local function Merge(base, over)
    for k, v in pairs(over) do base[k] = v end
    return base
end

function DB:AreaToUi(area)
    local m = areaToUi[area]
    if m and m > 0 then return m end
end
function DB:UiToArea(uiMapID) return uiToArea[uiMapID] end

-- Todas las áreas de la base de datos que se dibujan en un mapa (zona + subzonas con su propio ID)
local uiToAreas = {}
function DB:UiToAreas(uiMapID)
    local list = uiToAreas[uiMapID]
    if not list then
        list = {}
        for area, ui in pairs(areaToUi) do
            if ui == uiMapID then list[#list + 1] = area end
        end
        uiToAreas[uiMapID] = list
    end
    return list
end
function DB:ParentArea(area) return subToParent[area] or area end

-- Todos los puntos de una lista de apariciones que caen en el mapa uiMapID.
-- Las mazmorras se marcan en su entrada. Devuelve un iterador de (x, y) en 0..1.
function DB:EachPoint(spawns, uiMapID, fn)
    if type(spawns) ~= "table" then return end
    for area, coords in pairs(spawns) do
        if type(coords) == "table" then
            if self:AreaToUi(area) == uiMapID then
                for _, c in ipairs(coords) do
                    local x, y = c[1], c[2]
                    if x and y and x >= 0 and y >= 0 then fn(x / 100, y / 100) end
                end
            elseif dungeons[area] then
                for _, e in ipairs(dungeons[area][4] or {}) do
                    if self:AreaToUi(e[1]) == uiMapID then fn(e[2] / 100, e[3] / 100, true) end
                end
            end
        end
    end
end

function DB:FirstPoint(spawns)
    if type(spawns) ~= "table" then return end
    for area, coords in pairs(spawns) do
        local ui = self:AreaToUi(area)
        if ui and type(coords) == "table" and coords[1] and coords[1][1] and coords[1][1] >= 0 then
            return ui, coords[1][1] / 100, coords[1][2] / 100
        end
    end
end

---------------------------------------------------------------------------
-- Personaje: nivel, raza, clase, misiones completadas
---------------------------------------------------------------------------
local player = {}

local function Bit(mask, flag)
    if not mask or mask == 0 or not flag then return true end
    return math.floor(mask / flag) % 2 == 1
end

function DB:UpdatePlayer()
    player.level = UnitLevel("player") or 1
    local _, _, raceID = UnitRace("player")
    local _, _, classID = UnitClass("player")
    local masks = L and L.Enum and L.Enum.raceMaskById
    player.raceFlag = masks and raceID and masks[raceID]
    player.classFlag = classID and 2 ^ (classID - 1)
    player.faction = UnitFactionGroup("player")
end

function DB:RefreshCompleted()
    local t = {}
    if C_QuestLog and C_QuestLog.GetAllCompletedQuestIDs then
        local ok, ids = pcall(C_QuestLog.GetAllCompletedQuestIDs)
        if ok and type(ids) == "table" then
            for _, id in ipairs(ids) do t[id] = true end
        end
    elseif GetQuestsCompleted then
        local ok, r = pcall(GetQuestsCompleted)
        if ok and type(r) == "table" then
            for id, v in pairs(r) do if v then t[id] = true end end
        end
    end
    self.completed = t
    wipe(availCache)
end

function DB:IsCompleted(id)
    if self.completed[id] then return true end
    if C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted and not next(self.completed) then
        local ok, v = pcall(C_QuestLog.IsQuestFlaggedCompleted, id)
        return ok and v and true or false
    end
    return false
end

local function IsActive(id)
    return ns.QuestData and ns.QuestData.quests[id] ~= nil
end

-- Nivel a partir del cual una misión se ve gris (no da casi experiencia)
function DB:TrivialLevel()
    local lvl = player.level or UnitLevel("player") or 1
    if GetQuestGreenRange then
        local ok, r = pcall(GetQuestGreenRange)
        if ok and r then return lvl - r end
    end
    if lvl <= 5 then return 0 end
    if lvl <= 39 then return lvl - 5 - math.floor(lvl / 10) end
    return lvl - 1 - math.floor(lvl / 5)
end

---------------------------------------------------------------------------
-- Requisitos: profesión, reputación, hechizo
---------------------------------------------------------------------------
local function SkillRank(skillID)
    if GetProfessions and GetProfessionInfo then
        local list = { GetProfessions() }
        for _, idx in pairs(list) do
            local ok, _, _, rank, _, _, _, line = pcall(GetProfessionInfo, idx)
            if ok and line == skillID then return rank end
        end
    end
    return nil
end

local function FactionValue(factionID)
    if C_Reputation and C_Reputation.GetFactionDataByID then
        local ok, d = pcall(C_Reputation.GetFactionDataByID, factionID)
        if ok and type(d) == "table" and d.name then return d.currentStanding end
    end
    if GetFactionInfoByID then
        local ok, name, _, _, _, _, value = pcall(GetFactionInfoByID, factionID)
        if ok and name then return value end
    end
end

local function SpellKnown(id)
    local fn = (C_SpellBook and C_SpellBook.IsSpellKnown) or IsSpellKnown
    if not fn then return false end
    local ok, v = pcall(fn, id)
    return ok and v and true or false
end

---------------------------------------------------------------------------
-- ¿Puede este personaje coger la misión ahora?
-- Devuelve true, o false y un motivo: "done" "active" "level" "race" "class" "pre" "chain" "other"
---------------------------------------------------------------------------
local function AnyDoneOrActive(list)
    if type(list) ~= "table" then return false end
    for _, id in pairs(list) do
        if DB:IsCompleted(id) or IsActive(id) then return true end
    end
    return false
end

local function PreGroupOK(list)
    if type(list) ~= "table" then return true end
    for _, pre in pairs(list) do
        local id = math.abs(pre)
        if not DB:IsCompleted(id) then
            -- vale si se completó una misión excluyente de la previa
            local alt = pre > 0 and Get(Q, id, "exclusiveTo")
            local any = false
            if type(alt) == "table" then
                for _, a in pairs(alt) do if DB:IsCompleted(a) then any = true break end end
            end
            if not any then return false end
        end
    end
    return true
end

local function PreSingleOK(list)
    if type(list) ~= "table" or not next(list) then return true end
    for _, id in pairs(list) do
        if DB:IsCompleted(id) then return true end
    end
    return false
end

function DB:CheckQuest(id, ignoreLevel)
    if self:IsCompleted(id) then return false, "done" end
    if IsActive(id) then return false, "active" end
    if ns.HIDDEN_QUESTS and ns.HIDDEN_QUESTS[id] then return false, "other" end
    if ns.EVENT_QUESTS and ns.EVENT_QUESTS[id] and not ns.db.mapNotes.events then return false, "event" end
    local row = Q.GetAll and select(2, pcall(Q.GetAll, id, {
        "requiredLevel", "requiredRaces", "requiredClasses", "preQuestGroup", "preQuestSingle",
        "exclusiveTo", "nextQuestInChain", "parentQuest", "requiredMaxLevel", "breadcrumbForQuestId",
        "requiredSkill", "requiredMinRep", "requiredMaxRep", "requiredSpell", "availableUntilCompleted",
        "availableStartingWith", "disabledByQuest",
    }))
    if type(row) ~= "table" then return false, "other" end
    local reqLevel, races, classes, preG, preS, excl, nextQ, parent, maxLevel, crumbFor,
        skill, minRep, maxRep, spell, untilDone, startWith, disabledBy =
        row[1], row[2], row[3], row[4], row[5], row[6], row[7], row[8], row[9], row[10],
        row[11], row[12], row[13], row[14], row[15], row[16], row[17]

    if not Bit(races, player.raceFlag) then return false, "race" end
    if not Bit(classes, player.classFlag) then return false, "class" end
    if not ignoreLevel and (reqLevel or 0) > (player.level or 1) then return false, "level" end
    if maxLevel and maxLevel > 0 and (player.level or 1) > maxLevel then return false, "level" end
    if not PreSingleOK(preS) then return false, "pre" end
    if (not preS or not next(preS)) and not PreGroupOK(preG) then return false, "pre" end
    if parent and parent ~= 0 and not IsActive(parent) then return false, "pre" end
    if nextQ and nextQ ~= 0 and (self:IsCompleted(nextQ) or IsActive(nextQ)) then return false, "chain" end
    if AnyDoneOrActive(excl) then return false, "chain" end
    if crumbFor and crumbFor ~= 0 and (self:IsCompleted(crumbFor) or IsActive(crumbFor)) then return false, "chain" end
    if untilDone and untilDone ~= 0 and self:IsCompleted(untilDone) then return false, "chain" end
    if disabledBy and disabledBy ~= 0 and IsActive(disabledBy) then return false, "chain" end
    if startWith and startWith ~= 0 and not (self:IsCompleted(startWith) or IsActive(startWith)) then return false, "pre" end
    if type(skill) == "table" and skill[1] then
        local rank = SkillRank(skill[1])
        if not rank or rank < (skill[2] or 0) then return false, "other" end
    end
    if type(minRep) == "table" and minRep[1] then
        local v = FactionValue(minRep[1])
        if not v or v < (minRep[2] or 0) then return false, "other" end
    end
    if type(maxRep) == "table" and maxRep[1] then
        local v = FactionValue(maxRep[1])
        if v and v >= (maxRep[2] or 0) then return false, "other" end
    end
    if spell and spell ~= 0 then
        local known = SpellKnown(math.abs(spell))
        if (spell > 0 and not known) or (spell < 0 and known) then return false, "other" end
    end
    return true
end

function DB:IsAvailable(id)
    local v = availCache[id]
    if v == nil then
        v = self:CheckQuest(id) and true or false
        availCache[id] = v
    end
    return v
end

function DB:Invalidate()
    wipe(availCache)
    self.version = (self.version or 0) + 1
    ns:Fire("DB_CHANGED")
end

---------------------------------------------------------------------------
-- Información de una misión
---------------------------------------------------------------------------
function DB:QuestName(id)
    local name = Get(Q, id, "name")
    if not name and C_QuestLog and C_QuestLog.GetTitleForQuestID then
        local ok, t = pcall(C_QuestLog.GetTitleForQuestID, id)
        if ok then name = t end
    end
    return name or ("Misión " .. tostring(id))
end

function DB:QuestLevel(id)
    return Get(Q, id, "questLevel"), Get(Q, id, "requiredLevel")
end

-- ¿Es repetible (diaria, semanal, repetible)?
function DB:IsRepeatable(id)
    local sf = Get(Q, id, "specialFlags")
    return (sf and sf % 2 == 1) and true or false
end

-- Experiencia aproximada (misma fórmula que Questie, tomada de cmangos)
function DB:QuestXP(id)
    local e = xpDB and xpDB[id]
    if not e or not e[1] or e[1] <= 0 or not e[2] or e[2] <= 0 then return nil end
    local qLevel, xp = e[1], e[2]
    local lvl = UnitLevel("player") or 1
    local maxLevel = GetMaxPlayerLevel and GetMaxPlayerLevel()
    if maxLevel and lvl >= maxLevel then return 0 end
    local mult = math.max(1, math.min(10, 2 * (qLevel - lvl) + 20))
    xp = xp * mult / 10
    if xp <= 100 then xp = 5 * math.floor((xp + 2) / 5)
    elseif xp <= 500 then xp = 10 * math.floor((xp + 5) / 10)
    elseif xp <= 1000 then xp = 25 * math.floor((xp + 12) / 25)
    else xp = 50 * math.floor((xp + 25) / 50) end
    return math.floor(xp)
end

-- Quién da la misión y quién la recoge: listas de claves "n123" / "o45"
local function Keys(tbl, out)
    out = out or {}
    if type(tbl) ~= "table" then return out end
    if type(tbl[1]) == "table" then for _, id in pairs(tbl[1]) do out[#out + 1] = "n" .. id end end
    if type(tbl[2]) == "table" then for _, id in pairs(tbl[2]) do out[#out + 1] = "o" .. id end end
    return out
end
function DB:Starters(id) return Keys(Get(Q, id, "startedBy")) end
function DB:Finishers(id) return Keys(Get(Q, id, "finishedBy")) end
function DB:StartItem(id)
    local sb = Get(Q, id, "startedBy")
    return type(sb) == "table" and type(sb[3]) == "table" and sb[3][1] or nil
end

function DB:QuestsStartedBy(key) return starters[key] end

-- Misiones que empieza / termina un PNJ (por su ID)
function DB:NpcQuests(npcID)
    return starters["n" .. npcID], Get(N, npcID, "questEnds")
end

---------------------------------------------------------------------------
-- Objetivos de la base de datos (en el mismo orden que los muestra el juego)
--   { type = "monster"|"object"|"item"|"killcredit"|"event"|"reputation"|"spell",
--     id, ids, text, spawns (solo event) }
---------------------------------------------------------------------------
function DB:Objectives(id)
    local cached = objCache[id]
    if cached then return cached end
    local list = {}
    local raw = Get(Q, id, "objectives")
    local first = L.ObjectiveFirst or {}
    local function add(e, front)
        if front then table.insert(list, 1, e) else list[#list + 1] = e end
    end
    if type(raw) == "table" then
        for _, o in ipairs(raw[1] or {}) do add({ type = "monster", id = o[1], text = o[2] }) end
        for _, o in ipairs(raw[2] or {}) do
            add({ type = "object", id = o[1], text = o[2] }, first.objectObjectiveFirst and first.objectObjectiveFirst[id])
        end
        for _, o in ipairs(raw[3] or {}) do
            add({ type = "item", id = o[1], text = o[2] }, first.itemObjectiveFirst and first.itemObjectiveFirst[id])
        end
        if type(raw[4]) == "table" and raw[4][1] then add({ type = "reputation", id = raw[4][1] }) end
        if type(raw[5]) == "table" then
            for _, o in ipairs(raw[5]) do
                add({ type = "killcredit", ids = o[1], id = o[2], text = o[3] },
                    first.killCreditObjectiveFirst and first.killCreditObjectiveFirst[id])
            end
        end
        if type(raw[6]) == "table" then
            for _, o in ipairs(raw[6]) do
                add({ type = "spell", id = o[1], text = o[2] }, first.spellObjectiveFirst and first.spellObjectiveFirst[id])
            end
        end
    end
    local te = Get(Q, id, "triggerEnd")
    if type(te) == "table" and te[2] then
        add({ type = "event", text = te[1], spawns = te[2] }, first.eventObjectiveFirst and first.eventObjectiveFirst[id])
    end
    -- objetivos especiales (por ejemplo: usa este objeto aquí)
    local extra = Get(Q, id, "extraObjectives")
    if type(extra) == "table" then
        for _, e in ipairs(extra) do
            if type(e[1]) == "table" then
                list[#list + 1] = { type = "extra", text = e[3], spawns = e[1], extra = true }
            end
        end
    end
    -- nombres (traducidos) para emparejar con el registro
    for _, o in ipairs(list) do
        if not o.name then
            if o.type == "monster" or o.type == "killcredit" then o.name = Get(N, o.id, "name")
            elseif o.type == "object" then o.name = Get(O, o.id, "name")
            elseif o.type == "item" then o.name = Get(I, o.id, "name") end
        end
    end
    objCache[id] = list
    return list
end

-- Fuentes de un objetivo: lista de { key = "n123"/"o45", kind = "kill"/"loot"/"interact" }
-- o, para zonas, { spawns = ..., kind = "area" }
local MAX_SOURCES = 24
function DB:ObjectiveSources(o)
    if o.sources then return o.sources end
    local src = {}
    local function addKey(key, kind)
        if #src < MAX_SOURCES then src[#src + 1] = { key = key, kind = kind } end
    end
    if o.type == "monster" then
        addKey("n" .. o.id, "kill")
    elseif o.type == "killcredit" then
        for _, nid in ipairs(o.ids or {}) do addKey("n" .. nid, "kill") end
    elseif o.type == "object" then
        addKey("o" .. o.id, "interact")
    elseif o.type == "item" then
        for _, nid in ipairs(Get(I, o.id, "npcDrops") or {}) do addKey("n" .. nid, "loot") end
        for _, oid in ipairs(Get(I, o.id, "objectDrops") or {}) do addKey("o" .. oid, "interact") end
        for _, nid in ipairs(Get(I, o.id, "vendors") or {}) do addKey("n" .. nid, "talk") end
    elseif (o.type == "event" or o.type == "extra") and o.spawns then
        src[1] = { spawns = o.spawns, kind = o.type == "event" and "area" or "interact" }
    end
    o.sources = src
    return src
end

---------------------------------------------------------------------------
-- Índices por zona (se construyen poco a poco al entrar, sin trabones)
---------------------------------------------------------------------------
function DB:ZoneGivers(area) return zoneGivers[area] end
function DB:ZoneQuests(area) return zoneQuests[area] end
function DB:ZoneList()
    local out = {}
    for area in pairs(zoneQuests) do
        if self:AreaToUi(area) then out[#out + 1] = area end
    end
    return out
end
function DB:AreaName(area)
    if C_Map and C_Map.GetAreaInfo then
        local ok, n = pcall(C_Map.GetAreaInfo, area)
        if ok and n then return n end
    end
    local ui = self:AreaToUi(area)
    local info = ui and C_Map.GetMapInfo and C_Map.GetMapInfo(ui)
    return info and info.name or ("Zona " .. area)
end

local function AddTo(t, k, v)
    local l = t[k]
    if not l then l = {} t[k] = l end
    l[#l + 1] = v
end

local function BuildIndex()
    local ids = Q.GetAllIds()
    local zoneless = {}
    for i, id in ipairs(ids) do
        local sb = Get(Q, id, "startedBy")
        if type(sb) == "table" then
            for _, key in ipairs(Keys(sb)) do AddTo(starters, key, id) end
        end
        local zone = Get(Q, id, "zoneOrSort")
        if zone and zone > 0 then
            AddTo(zoneQuests, subToParent[zone] or zone, id)
        else
            zoneless[#zoneless + 1] = id
        end
        if i % 120 == 0 then coroutine.yield() end
    end
    local n = 0
    for key in pairs(starters) do
        local spawns = DB:SourceSpawns(key)
        if type(spawns) == "table" then
            for area, coords in pairs(spawns) do
                if type(coords) == "table" and coords[1] and (coords[1][1] or -1) >= 0 then
                    AddTo(zoneGivers, area, key)
                end
            end
        end
        n = n + 1
        if n % 60 == 0 then coroutine.yield() end
    end
    -- misiones sin zona (de clase, de profesión...): a la zona de quien las da
    for i, id in ipairs(zoneless) do
        local key = DB:Starters(id)[1]
        if key then
            local spawns = DB:SourceSpawns(key)
            local area = type(spawns) == "table" and next(spawns)
            if area then AddTo(zoneQuests, subToParent[area] or area, id) end
        end
        if i % 120 == 0 then coroutine.yield() end
    end
end

local builder
local function RunBuilder()
    local budget = (debugprofilestop and 6) or nil
    local start = debugprofilestop and debugprofilestop()
    repeat
        local ok, err = coroutine.resume(builder)
        if not ok then
            geterrorhandler()(err)
            builder = nil
            return true
        end
        if coroutine.status(builder) == "dead" then
            builder = nil
            return true
        end
    until not budget or debugprofilestop() - start > budget
    return false
end

---------------------------------------------------------------------------
-- Búsqueda por nombre o ID (índice de nombres que se crea la primera vez)
---------------------------------------------------------------------------
local names                      -- { quest = {{id, name, lower}}, npc = ..., object = ..., item = ... }
local nameBuilder
local function BuildNames()
    local out = { quest = {}, npc = {}, object = {}, item = {} }
    local sets = { { "quest", Q }, { "npc", N }, { "object", O }, { "item", I } }
    for _, s in ipairs(sets) do
        local list, entity = out[s[1]], s[2]
        for i, id in ipairs(entity.GetAllIds()) do
            local name = Get(entity, id, "name")
            if type(name) == "string" and name ~= "" then
                list[#list + 1] = { id, name, name:lower() }
            end
            if i % 200 == 0 then coroutine.yield(s[1]) end
        end
    end
    names = out
end

function DB:NamesReady() return names ~= nil end

-- Prepara el índice de nombres; onDone se llama al terminar
function DB:PrepareSearch(onDone)
    if names then if onDone then onDone() end return end
    self.searchWaiters = self.searchWaiters or {}
    if onDone then table.insert(self.searchWaiters, onDone) end
    if nameBuilder then return end
    nameBuilder = coroutine.create(BuildNames)
    local f = CreateFrame("Frame")
    f:SetScript("OnUpdate", function(frame)
        local start = debugprofilestop and debugprofilestop()
        repeat
            local ok, err = coroutine.resume(nameBuilder)
            if not ok then geterrorhandler()(err) frame:SetScript("OnUpdate", nil) nameBuilder = nil return end
            if coroutine.status(nameBuilder) == "dead" then
                frame:SetScript("OnUpdate", nil)
                nameBuilder = nil
                for _, fn in ipairs(DB.searchWaiters) do pcall(fn) end
                wipe(DB.searchWaiters)
                return
            end
        until not start or debugprofilestop() - start > 8
    end)
end

-- kind: "quest" | "npc" | "object" | "item". Devuelve hasta "limit" resultados {id, name}
function DB:Search(text, kind, limit)
    limit = limit or 60
    local out = {}
    if not names then return out end
    text = (text or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
    if text == "" then return out end
    local num = tonumber(text)
    local list = names[kind] or {}
    if num then
        for _, e in ipairs(list) do
            if e[1] == num then out[1] = e break end
        end
        return out
    end
    -- primero los que empiezan por el texto, luego los que lo contienen
    local rest = {}
    for _, e in ipairs(list) do
        local s = e[3]:find(text, 1, true)
        if s == 1 then
            out[#out + 1] = e
            if #out >= limit then return out end
        elseif s then
            rest[#rest + 1] = e
        end
    end
    for _, e in ipairs(rest) do
        if #out >= limit then break end
        out[#out + 1] = e
    end
    return out
end

---------------------------------------------------------------------------
-- Arranque
---------------------------------------------------------------------------
local function FindLib()
    if _G.LibQuestieDB then return _G.LibQuestieDB end
    local load = (C_AddOns and C_AddOns.LoadAddOn) or _G.LoadAddOn
    if load then pcall(load, "QuestieDB") end
    return _G.LibQuestieDB
end

function DB:Init()
    local lib = FindLib()
    if not lib then
        self.status = "missing"
        return
    end
    local ok, fits = pcall(lib.RequireContract, self.CONTRACT)
    if not ok or not fits then
        self.status = "old"
        self.libVersion = lib.contractVersion
        return
    end
    L, Q, N, O, I = lib, lib.Quest, lib.Npc, lib.Object, lib.Item
    self.lib = lib
    local support = lib.Support and lib.Support.Get
    local Z = support and support("ZoneDB")
    local zp = Z and Z.private or {}
    areaToUi = Merge(LoadTable(zp.areaIdToUiMapId), LoadTable(zp.areaIdToUiMapIdOverride))
    uiToArea = Merge(LoadTable(zp.uiMapIdToAreaId), LoadTable(zp.uiMapIdToAreaIdOverride))
    subToParent = Merge(LoadTable(zp.subZoneToParentZone), LoadTable(zp.subZoneToParentZoneOverride))
    dungeons = type(zp.dungeons) == "table" and zp.dungeons or {}
    -- si falta el mapa inverso, se construye
    if not next(uiToArea) then
        for area, ui in pairs(areaToUi) do
            if ui > 0 and not uiToArea[ui] then uiToArea[ui] = area end
        end
    end
    local XP = support and support("QuestXP")
    xpDB = XP and XP.db
    self:UpdatePlayer()
    self:RefreshCompleted()
    self.status = "loading"

    builder = coroutine.create(BuildIndex)
    local f = CreateFrame("Frame")
    f:SetScript("OnUpdate", function(frame)
        if RunBuilder() then
            frame:SetScript("OnUpdate", nil)
            DB.ready = true
            DB.status = "ok"
            DB:Invalidate()
            ns:Fire("DB_READY")
        end
    end)
end

function DB:OnLogin()
    self:Init()
    if not L then return end
    local function changed() ns:Debounce("db", 0.5, function() DB:Invalidate() end) end
    ns:On("PLAYER_LEVEL_UP", function(_, level)
        player.level = level or UnitLevel("player")
        changed()
    end)
    ns:On("QUEST_TURNED_IN", function(_, questID)
        if questID then DB.completed[questID] = true end
        changed()
    end)
    ns:On("QUEST_ACCEPTED", changed)
    ns:On("QUEST_REMOVED", changed)
    ns:On("SKILL_LINES_CHANGED", changed)
    ns:On("UPDATE_FACTION", function() ns:Debounce("dbfaction", 5, changed) end)
    -- la lista de misiones hechas a veces llega tarde
    C_Timer.After(5, function() DB:RefreshCompleted() DB:Invalidate() end)
end
