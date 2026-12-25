-- Quest Radar · datos de misiones: registro, objetivos, lectura de enemigos y objetos
local _, TS = ...; local ns = TS.QR
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local QD = ns:NewModule("QuestData")
local Safe, IsSecret = ns.Safe, ns.IsSecret

local LT = (Enum and Enum.TooltipDataLineType) or {}
local LT_OBJECTIVE = LT.QuestObjective or 8
local LT_TITLE = LT.QuestTitle or 17
local LT_PLAYER = LT.QuestPlayer or 18

QD.quests = {}   -- questID -> misión
QD.byTitle = {}  -- título -> misión
QD.byText = {}   -- texto exacto del objetivo -> objetivo
QD.list = {}     -- misiones en orden del registro
QD.extra = {}    -- misiones fuera del registro (misiones de mundo), cacheadas

---------------------------------------------------------------------------
-- Texto: normalizar, raíces de palabras, etiqueta corta
---------------------------------------------------------------------------
local TALK_WORDS = { "habla", "conversa", "pregunta a", "speak", "talk", "ask " }
local KILL_WORDS = { "muert", "asesin", "derrot", "mata ", "matar", "elimin", "acaba con", "slain", "kill", "defeat", "destroy", "slay" }

local STOP = {}
for w in ("de del la las el los un una unos unas y e o con por para en al sin su sus the of a an and to from with in on at"):gmatch("%S+") do
    STOP[w] = true
end

local function HasWord(text, words)
    local l = text:lower()
    for i = 1, #words do
        if l:find(words[i], 1, true) then return true end
    end
    return false
end

function QD.Normalize(text)
    text = tostring(text or "")
    text = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):lower()
    text = text:gsub("%d+%s*/%s*%d+", " "):gsub("%d+%s*%%", " "):gsub("%p", " ")
    text = text:gsub("%s+", " "):gsub("^ ", ""):gsub(" $", "")
    return text
end

-- Raíz muy simple que iguala singular y plural: cajas/caja, cofres/cofre, crates/crate
local function Stem(w)
    return (w:gsub("[aeiosx]+$", ""))
end

function QD.Words(text)
    local out = {}
    for w in QD.Normalize(text):gmatch("%S+") do
        if not STOP[w] and not w:match("^%d+$") then
            local s = Stem(w)
            if #s >= 2 then out[#out + 1] = s end
        end
    end
    return out
end

-- "0/8 Lobos asesinados" -> "Lobos asesinados"
function QD.Label(text)
    local t = tostring(text or "")
    t = t:gsub("^%s*%d+%s*/%s*%d+%s*", "")
    t = t:gsub("%s*:?%s*%d+%s*/%s*%d+%s*$", "")
    t = t:gsub("%s*%(%d+%%%)%s*$", "")
    t = t:gsub("^%s*%d+%%%s*", "")
    t = t:gsub("^[%s%-]+", ""):gsub("[%s:]+$", "")
    if t == "" then return tostring(text or "") end
    return t
end

-- Tipo de objetivo del juego -> tipo de acción de Quest Radar
function QD.KindFor(otype, text)
    if otype == "monster" or otype == "player" then return "kill" end
    if otype == "item" or otype == "currency" or otype == "money" then return "loot" end
    if otype == "object" then return "interact" end
    if otype == "progressbar" then return "area" end
    if text and text ~= "" then
        if HasWord(text, TALK_WORDS) then return "talk" end
        if HasWord(text, KILL_WORDS) then return "kill" end
    end
    return "interact"
end

---------------------------------------------------------------------------
-- Construcción de una misión
---------------------------------------------------------------------------
local function Pass(ok, ...)
    if ok then return ... end
end
local function Call(fn, ...)
    if not fn then return nil end
    return Pass(pcall(fn, ...))
end

-- Filas del registro de misiones.
-- Retail usa C_QuestLog.GetInfo; WoW Forever y Classic usan GetQuestLogTitle.
-- En esos clientes el contador solo cuenta filas visibles, así que se mira un poco más allá.
function QD:CollectLog()
    local rows = {}
    if C_QuestLog and C_QuestLog.GetInfo then
        local n = Call(C_QuestLog.GetNumQuestLogEntries) or 0
        local header
        for i = 1, n + 40 do
            local info = Call(C_QuestLog.GetInfo, i)
            if not info then
                if i > n then break end
            else
                if info.isHeader then header = info.title end
                rows[#rows + 1] = {
                    index = i, questID = info.questID, title = info.title, isHeader = info.isHeader,
                    isTask = info.isTask, isHidden = info.isHidden, header = header,
                    level = info.level, frequency = info.frequency,
                }
            end
        end
    elseif GetQuestLogTitle then
        local n = Call(GetNumQuestLogEntries) or 0
        local header
        for i = 1, n + 40 do
            local title, level, _, isHeader, _, isComplete, frequency, questID = Call(GetQuestLogTitle, i)
            if not title then
                if i > n then break end
            else
                if isHeader then header = title end
                rows[#rows + 1] = {
                    index = i, questID = questID, title = title, isHeader = isHeader and true or false,
                    isComplete = (isComplete == 1 or isComplete == true), header = header,
                    level = level, frequency = frequency,
                }
            end
        end
    end
    return rows
end

-- Objetivos: C_QuestLog.GetQuestObjectives o, si no existe, el método clásico
local function GetObjectives(questID, logIndex)
    if C_QuestLog and C_QuestLog.GetQuestObjectives then
        local objs = Call(C_QuestLog.GetQuestObjectives, questID)
        if objs and #objs > 0 then return objs end
    end
    local out = {}
    if logIndex and GetNumQuestLeaderBoards and GetQuestLogLeaderBoard then
        for j = 1, (Call(GetNumQuestLeaderBoards, logIndex) or 0) do
            local text, otype, finished = Call(GetQuestLogLeaderBoard, j, logIndex)
            if text then
                local have, need = text:match("(%d+)%s*/%s*(%d+)")
                out[#out + 1] = {
                    text = text, type = otype, finished = finished and true or false,
                    numFulfilled = tonumber(have) or (finished and 1 or 0),
                    numRequired = tonumber(need) or 1,
                }
            end
        end
    end
    return out
end

local function IsQuestComplete(questID, info)
    return (Call(C_QuestLog.ReadyForTurnIn, questID) or Call(C_QuestLog.IsComplete, questID)
        or (info and info.isComplete)) and true or false
end

function QD:BuildQuest(questID, title, logIndex, info, objs)
    title = title or Call(C_QuestLog.GetTitleForQuestID, questID)
    local q = {
        id = questID,
        title = title or (Tr("Misión ") .. questID),
        logIndex = logIndex,
        objectives = {},
        isTask = info and info.isTask or false,
        isHidden = info and info.isHidden or false,
        header = info and info.header,
        level = info and info.level,
    }
    q.isWorld = Call(C_QuestLog.IsWorldQuest, questID) and true or false
    if info and info.complete ~= nil then
        q.complete = info.complete
    else
        q.complete = IsQuestComplete(questID, info)
    end

    objs = objs or GetObjectives(questID, logIndex)
    for idx, o in ipairs(objs) do
        local text = o.text or ""
        local have, need = o.numFulfilled or 0, o.numRequired or 0
        local isPercent = false
        if o.type == "progressbar" then
            local pct = Call(GetQuestProgressBarPercent, questID) or tonumber(text:match("(%d+)%%")) or 0
            have, need, isPercent = math.floor(pct), 100, true
        end
        q.objectives[idx] = {
            quest = q,
            index = idx,
            text = text,
            label = QD.Label(text),
            type = o.type,
            kind = QD.KindFor(o.type, text),
            finished = o.finished and true or false,
            have = have,
            need = need,
            isPercent = isPercent,
        }
    end

    if q.complete then
        q.kind = "turnin"
    else
        for _, o in ipairs(q.objectives) do
            if not o.finished then q.kind = o.kind break end
        end
        q.kind = q.kind or "interact"
    end
    return q
end

function QD:GetQuest(questID)
    if not questID then return nil end
    local q = self.quests[questID]
    if q then return q end
    local cached = self.extra[questID]
    if cached and cached.time > GetTime() - 5 then return cached.quest end
    q = self:BuildQuest(questID)
    self.extra[questID] = { quest = q, time = GetTime() }
    return q
end

---------------------------------------------------------------------------
-- Reconstrucción del registro y detección de cambios
---------------------------------------------------------------------------
-- El juego lanza QUEST_LOG_UPDATE muchísimas veces aunque no cambie nada.
-- Se calcula una "firma" del registro y, si es igual a la anterior, no se hace nada más.
local sigParts = {}
function QD:Rebuild(force)
    wipe(sigParts)
    local rows = self:CollectLog()
    local entries = {}
    for _, info in ipairs(rows) do
        if not info.isHeader and info.questID and info.questID > 0 then
            local objs = GetObjectives(info.questID, info.index)
            info.complete = IsQuestComplete(info.questID, info)
            entries[#entries + 1] = { info = info, objs = objs }
            sigParts[#sigParts + 1] = info.questID .. (info.complete and "c" or "")
            for _, o in ipairs(objs) do
                sigParts[#sigParts + 1] = (o.text or "") .. (o.finished and "+" or "")
            end
        end
    end
    local sig = table.concat(sigParts, "|")
    if sig == self.sig and not force then return end
    self.sig = sig

    local old = self.quests
    local quests, byTitle, byText, list = {}, {}, {}, {}
    for _, e in ipairs(entries) do
        local info = e.info
        local q = self:BuildQuest(info.questID, info.title, info.index, info, e.objs)
        quests[q.id] = q
        list[#list + 1] = q
        if q.title then byTitle[q.title] = q end
        for _, o in ipairs(q.objectives) do
            if o.text ~= "" then byText[o.text] = o end
        end
    end
    self.quests, self.byTitle, self.byText, self.list = quests, byTitle, byText, list
    wipe(self.extra)

    if GetTime() > (self.quietUntil or 0) then
        self:Diff(old, quests)
    end
    ns:Fire("QUESTS_UPDATED")
end

function QD:Diff(old, new)
    for id, q in pairs(new) do
        local o = old[id]
        if o and #o.objectives > 0 then
            if q.complete and not o.complete then
                ns:Fire("QUEST_READY", q)
            else
                for idx, obj in ipairs(q.objectives) do
                    local prev = o.objectives[idx]
                    if prev and obj.text ~= "" and (obj.have > prev.have or (obj.finished and not prev.finished)) then
                        ns:Fire("OBJECTIVE_PROGRESS", q, obj, prev.have)
                    end
                end
            end
        end
    end
end

---------------------------------------------------------------------------
-- Búsqueda de objetivos por texto
---------------------------------------------------------------------------
local function WordSet(obj)
    if not obj.words then
        obj.words = {}
        for _, w in ipairs(QD.Words(obj.label)) do obj.words[w] = true end
    end
    return obj.words
end

function QD:FindObjective(quest, text)
    local obj = self.byText[text]
    if obj and (not quest or obj.quest == quest) then return obj end
    local norm = QD.Normalize(text)
    if norm == "" then return obj end
    local function search(q)
        for _, o in ipairs(q.objectives) do
            local on = o.norm or QD.Normalize(o.text)
            o.norm = on
            if on == norm then return o end
        end
    end
    if quest then return search(quest) or obj end
    for _, q in ipairs(self.list) do
        local found = search(q)
        if found then return found end
    end
    return obj
end

-- ¿El nombre de este objeto coincide con algún objetivo pendiente?
function QD:MatchObjectName(name)
    local words = QD.Words(name)
    if #words == 0 then return nil end
    for _, q in ipairs(self.list) do
        if not q.complete then
            for _, o in ipairs(q.objectives) do
                if not o.finished and o.kind ~= "kill" then
                    local set = WordSet(o)
                    local all = true
                    for i = 1, #words do
                        if not set[words[i]] then all = false break end
                    end
                    if all then return o end
                end
            end
        end
    end
    return nil
end

---------------------------------------------------------------------------
-- Leer qué necesita un enemigo / PNJ (a partir de su tooltip)
--   devuelve nil  -> no se pudo leer (valor secreto o sin datos aún)
--   devuelve {}   -> no es de misión
--   devuelve { {kind=, count=, isPercent=, objective=}, ... }
---------------------------------------------------------------------------
local function AddResult(result, kind, count, isPercent, objective)
    for _, r in ipairs(result) do
        if r.kind == kind then
            if count and (not r.count or count > r.count) then
                r.count, r.isPercent = count, isPercent
            end
            return
        end
    end
    if #result < 2 then
        result[#result + 1] = { kind = kind, count = count, isPercent = isPercent, objective = objective }
    end
end

local function KindForUnit(kind, hostile)
    if hostile then
        if kind == "area" or kind == "interact" or kind == "talk" then return "kill" end
    else
        if kind == "kill" or kind == "area" then return "interact" end
    end
    return kind
end

-- Allegro: en los clientes Classic el tooltip de los enemigos no trae las líneas de misión
-- del juego (y algunos no tienen C_TooltipInfo). Sin depender de otros addons, se compara el
-- nombre del enemigo con los objetivos de "matar" de tu registro ("Lobo joven matado: 3/8").
-- Los objetivos de botín no dicen qué enemigo suelta el objeto: esos no se pueden saber así.
function QD:ScanUnitByName(unit, hostile)
    local name = Safe(Call(UnitName, unit))
    if not name or name == "" then return {} end
    local words = QD.Words(name)
    if #words == 0 then return {} end
    local result = {}
    for _, q in ipairs(self.list) do
        if not q.complete then
            for _, o in ipairs(q.objectives) do
                if not o.finished and (o.kind == "kill" or o.kind == "area") then
                    local set = WordSet(o)
                    local all = true
                    for i = 1, #words do
                        if not set[words[i]] then all = false break end
                    end
                    if all then
                        AddResult(result, KindForUnit("kill", hostile), math.max(0, (o.need or 0) - (o.have or 0)), o.isPercent, o)
                    end
                end
            end
        end
    end
    return result
end

-- ¿Esta línea "jugador" del tooltip eres tú? (en grupo el juego pone el nombre de cada miembro,
-- a veces con color o con el reino: "Ana-Reino")
local function IsMe(text)
    if text == nil then return true end
    local me = ns.playerName or Safe(Call(UnitName, "player"))
    if not me then return true end
    local t = tostring(text):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
    t = t:gsub("^[%s%-]+", ""):gsub("[%s:]+$", ""):gsub("%-.*$", "")
    return t == me
end

function QD:ScanUnit(unit, isObject)
    local GetUnit = C_TooltipInfo and C_TooltipInfo.GetUnit
    if not GetUnit then
        if isObject then return nil end
        return self:ScanUnitByName(unit, Safe(Call(UnitCanAttack, "player", unit)) or false)
    end
    local ok, data = pcall(GetUnit, unit)
    if not ok or IsSecret(data) then return nil end
    if not data then return {} end
    local lines = data.lines
    if IsSecret(lines) or type(lines) ~= "table" then return nil end

    local hostile = (not isObject) and Safe(Call(UnitCanAttack, "player", unit)) or false
    local result = {}
    local quest, mine = nil, true
    local sawQuestLines, sawSecret = false, false

    for i = 2, #lines do
        local line = lines[i]
        if type(line) == "table" then
            local lt = line.type
            local text = line.leftText
            if IsSecret(lt) or IsSecret(text) then
                sawSecret = true
            elseif lt == LT_TITLE then
                sawQuestLines = true
                quest = text and self.byTitle[text] or nil
                if not quest then
                    local id = Safe(line.id)
                    quest = id and self.quests[id] or nil
                end
                mine = true
            elseif lt == LT_PLAYER then
                mine = IsMe(text)
            elseif lt == LT_OBJECTIVE and text and text ~= "" then
                sawQuestLines = true
                -- En grupo el juego pone el progreso de cada miembro debajo de su nombre. Si el
                -- objetivo es de una misión de TU registro, el enemigo te sirve aunque la línea sea
                -- la de un compañero (lo que falta se lee de tu registro, no del tooltip).
                local obj = (mine or quest) and self:FindObjective(quest, text) or nil
                if obj and not mine and obj.quest ~= quest then obj = nil end
                -- (una línea de otro jugador sin misión tuya no se marca)
                if obj then
                    if not obj.finished then
                        AddResult(result, KindForUnit(obj.kind, hostile), math.max(0, obj.need - obj.have), obj.isPercent, obj)
                    end
                elseif mine and quest and hostile then
                    -- misión tuya pero el texto no coincide exacto: deducir (solo enemigos)
                    local have, need = text:match("(%d+)%s*/%s*(%d+)")
                    have, need = tonumber(have), tonumber(need)
                    local pct = tonumber(text:match("(%d+)%%"))
                    local done = (have and need and have >= need) or (pct and pct >= 100) or Safe(line.completed) == true
                    if not done then
                        local count = (have and need) and (need - have) or (pct and 100 - pct) or nil
                        AddResult(result, KindForUnit(QD.KindFor(nil, text), hostile), count, pct ~= nil and not have, nil)
                    end
                end
            end
        end
    end

    -- Solo se marca lo que coincide con TU registro de misiones. Nada de adivinar:
    -- quien da o recoge misiones no lleva icono (el juego ya pone su "!" o "?").
    if #result == 0 and not isObject then
        if hostile and Safe(Call(UnitIsQuestBoss, unit)) then
            AddResult(result, "kill")
        elseif sawSecret then
            return nil
        elseif not sawQuestLines then
            -- Allegro: tooltip sin líneas de misión (Classic): por el nombre del enemigo
            local byName = self:ScanUnitByName(unit, hostile)
            if byName and #byName > 0 then return byName end
        end
    end
    return result
end

---------------------------------------------------------------------------
-- Clasificar un objeto del mundo (cofre, caja...)
---------------------------------------------------------------------------
local CHEST_WORDS = {
    "cofre", "tesoro", "arca", "baul", "baúl", "alijo", "botín", "botin", "caja", "saco", "barril",
    "arcón", "cesta", "fardo", "paquete", "suministro", "cajón", "cajon",
    "chest", "treasure", "cache", "coffer", "strongbox", "stash", "trove", "lockbox", "toolbox", "footlocker", "hoard",
    "crate", "box", "sack", "barrel", "basket", "bundle", "package", "supplies", "supply",
}

-- devuelve tipo ("quest" | "herb" | "ore" | "treasure" | "object"), objetivo (o datos de recolección), nombre
function QD:ClassifyObject(unit)
    local name = Safe(Call(UnitName, unit))
    local res = self:ScanUnit(unit, true)
    if res and res[1] then
        return "quest", res[1].objective, name
    end
    if name and name ~= "" then
        local obj = self:MatchObjectName(name)
        if obj then return "quest", obj, name end
    end
    -- Allegro 2.0.0: hierbas y minerales (solo si tienes esa profesión) y cofres por su ID
    local G = ns.Gather
    if G and G.Identify then
        local gkind, req, chest = G.Identify(unit, name)
        if gkind then
            local can, rank = G.CanGather(gkind, req)
            -- no es de tu profesión: un objeto más (ni aviso ni brillo de recolección)
            if not rank then return "object", nil, name end
            return gkind, { req = req, rank = rank, can = can, prof = G.ProfessionName(gkind) }, name
        end
        if chest then return "treasure", nil, name end
    end
    -- por el nombre, con palabras enteras («box» no es «Mailbox», «arca» no es «Barca») y nunca un mueble
    if G and name and name ~= "" and not G.IsFurniture(name) and G.HasWord(name:lower(), CHEST_WORDS) then
        return "treasure", nil, name
    end
    return "object", nil, name
end

---------------------------------------------------------------------------
-- Eventos
---------------------------------------------------------------------------
function QD:Request()
    ns:Debounce("questdata", 0.15, function() QD:Rebuild() end)
end

function QD:OnLogin()
    self.quietUntil = GetTime() + 6
    self:Rebuild(true)
    local function req() QD:Request() end
    ns:On("QUEST_LOG_UPDATE", req)
    ns:On("QUEST_ACCEPTED", req)
    ns:On("QUEST_REMOVED", req)
    ns:On("QUEST_TURNED_IN", req)
    ns:On("QUEST_WATCH_UPDATE", req)
    ns:On("UNIT_QUEST_LOG_CHANGED", function(_, unit)
        if unit == "player" then req() end
    end)
    ns:On("PLAYER_ENTERING_WORLD", function()
        QD.quietUntil = GetTime() + 4
        req()
    end)
    C_Timer.After(3, req)
end
