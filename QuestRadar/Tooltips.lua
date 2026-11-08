-- Quest Radar · información de misiones en los tooltips de PNJ y objetos
-- Qué misiones da un PNJ, cuáles se le entregan, qué objetivo tuyo es y cómo va tu grupo.
-- Mantén Mayús para ver más (ID, nivel, experiencia).
local _, TS = ...; local ns = TS.QR
local TT = ns:NewModule("Tooltips")
local QD, DB, MN

local npcIndex = {}      -- npcID -> { {quest, objective}, ... }
local objIndex = {}      -- nombre del objeto -> { {quest, objective}, ... }
local finishIndex = {}   -- "n123"/"o45" -> { quest, ... }
local objNames = {}      -- nombre del objeto -> "o45" (para entregas y misiones que da)

local function Cfg() return ns.db.tooltips end

local function Add(t, k, v)
    local l = t[k]
    if not l then l = {} t[k] = l end
    l[#l + 1] = v
end

function TT:Rebuild()
    wipe(npcIndex) wipe(objIndex) wipe(finishIndex) wipe(objNames)
    if not (DB and DB.ready) then return end
    for _, q in ipairs(QD.list) do
        for _, key in ipairs(DB:Finishers(q.id)) do
            Add(finishIndex, key, q)
            if key:sub(1, 1) == "o" then
                local name = DB:SourceName(key)
                if name then objNames[name] = key end
            end
        end
        if not q.complete then
            local dbObjs = DB:Objectives(q.id)
            local match = MN.MatchObjectives(q, dbObjs)
            for i, o in ipairs(dbObjs) do
                local lo = match[i]
                if lo then
                    for _, src in ipairs(DB:ObjectiveSources(o)) do
                        if src.key then
                            local id = tonumber(src.key:sub(2))
                            if src.key:sub(1, 1) == "n" then
                                Add(npcIndex, id, { q, lo })
                            else
                                local name = DB:Object(id, "name")
                                if name then Add(objIndex, name, { q, lo }) end
                            end
                        end
                    end
                end
            end
        end
    end
end

-- Tempo Suite: objetivos de tu registro que cumple un PNJ ({ {misión, objetivo}, ... } o nil)
function TT:NpcEntries(npcID) return npcIndex[npcID] end

---------------------------------------------------------------------------
-- Líneas
---------------------------------------------------------------------------
local function HasNativeQuestLines(data)
    local lines = data and data.lines
    if type(lines) ~= "table" or ns.IsSecret(lines) then return false end
    for i = 2, #lines do
        local t = lines[i] and lines[i].type
        if not ns.IsSecret(t) and (t == 17 or t == 8) then return true end
    end
    return false
end

local function QuestLabel(id)
    local level = DB:QuestLevel(id)
    local title = (QD.quests[id] and QD.quests[id].title) or DB:QuestName(id)
    if level and level > 0 then return "[" .. level .. "] " .. title end
    return title
end

local function AddQuestLines(tt, key, objectiveEntries, native)
    local shift = IsShiftKeyDown()
    local added = false
    local function header()
        if not added then
            added = true
            tt:AddLine(" ")
        end
    end
    -- objetivos de tus misiones
    if objectiveEntries then
        local seen = {}
        for _, e in ipairs(objectiveEntries) do
            local q, lo = e[1], e[2]
            if not seen[lo] then
                seen[lo] = true
                if not native then
                    header()
                    tt:AddLine(QuestLabel(q.id), 1, 0.82, 0)
                    local c = lo.finished and 0.5 or 0.92
                    tt:AddLine("   " .. lo.text, c, c, c)
                end
                if ns.Party and Cfg().party then
                    local before = tt:NumLines()
                    if native and #ns.Party:MembersWith(q.id) > 0 then
                        header()
                        tt:AddLine(q.title .. " - grupo:", 0.45, 0.7, 1)
                    end
                    ns.Party:AddTooltipLines(tt, q.id, lo.index)
                    if tt:NumLines() > before then added = true end
                end
            end
        end
    end
    -- entregas
    for _, q in ipairs(finishIndex[key] or {}) do
        header()
        local r, g, b = 0.6, 0.6, 0.62
        local tag = "Entregar (sin terminar): "
        if q.complete then r, g, b, tag = 0.91, 0.71, 0.13, "Entregar aquí: " end
        tt:AddLine("|T" .. ns.MEDIA .. (q.complete and "turnin" or "turnin_low") .. ":14|t " .. tag .. q.title, r, g, b)
    end
    -- misiones que da
    local starts = DB:QuestsStartedBy(key)
    if starts then
        local n = 0
        for _, id in ipairs(starts) do
            if DB:IsAvailable(id) then
                n = n + 1
                if n <= 6 then
                    header()
                    local icon = DB:IsRepeatable(id) and "repeat" or "quest"
                    -- Tempo Suite: si ya se conocen sus recompensas, GearAdvisor dice si te mejoran
                    local badge = ns.RewardBadge and ns.RewardBadge(id)
                    tt:AddLine("|T" .. ns.MEDIA .. icon .. ":14|t Misión: " .. QuestLabel(id) ..
                        (badge and ("  " .. badge.text) or ""), 0.91, 0.71, 0.13)
                    if shift then
                        local xp = DB:QuestXP(id)
                        local _, req = DB:QuestLevel(id)
                        local parts = { "ID " .. id }
                        if req and req > 0 then parts[#parts + 1] = "requiere " .. req end
                        if xp and xp > 0 then parts[#parts + 1] = ns.Short(xp) .. " PX" end
                        tt:AddLine("      " .. table.concat(parts, "  ·  "), 0.55, 0.75, 1)
                    end
                end
            end
        end
        if n > 6 then tt:AddLine("      y " .. (n - 6) .. " más", 0.6, 0.6, 0.6) end
    end
    if shift and added then
        local _, id, what = DB:Source(key)
        tt:AddLine((what == "npc" and "PNJ " or "Objeto ") .. id, 0.5, 0.5, 0.55)
    end
    return added
end

local function NpcIDFromUnit(unit)
    local guid = unit and ns.Safe(UnitGUID(unit))
    if type(guid) ~= "string" then return nil end
    local kind, _, _, _, _, id = strsplit("-", guid)
    if kind == "Creature" or kind == "Vehicle" then return tonumber(id) end
    if kind == "GameObject" then return nil, tonumber(id) end
end

local function OnUnit(tt, data)
    if tt ~= GameTooltip or not Cfg().enabled or not (DB and DB.ready) then return end
    local _, unit = tt:GetUnit()
    if not unit or ns.IsSecret(unit) then return end
    local npcID, objectID = NpcIDFromUnit(unit)
    local added
    if npcID then
        added = AddQuestLines(tt, "n" .. npcID, npcIndex[npcID], HasNativeQuestLines(data))
    elseif objectID then
        local name = ns.Safe(UnitName(unit))
        added = AddQuestLines(tt, "o" .. objectID, name and objIndex[name], HasNativeQuestLines(data))
    end
    if added then tt:Show() end
end

-- Objetos del mundo (cofres, carteles...): solo se conoce el nombre
local function OnObject(tt)
    if tt ~= GameTooltip or not Cfg().enabled or not (DB and DB.ready) then return end
    if tt.questRadarDone or tt:GetOwner() ~= UIParent then return end
    local fs = _G.GameTooltipTextLeft1
    local name = fs and ns.Safe(fs:GetText())
    if type(name) ~= "string" or name == "" then return end
    local key = objNames[name]
    local entries = objIndex[name]
    if not key and not entries then return end
    tt.questRadarDone = true
    if AddQuestLines(tt, key or "o0", entries, false) then tt:Show() end
end

function TT:OnLogin()
    QD, DB, MN = ns.QuestData, ns.Database, ns.MapNotes
    if not DB.lib then return end
    local function rebuild() ns:Debounce("tooltips", 0.5, function() TT:Rebuild() end) end
    ns:Listen("QUESTS_UPDATED", rebuild)
    ns:Listen("DB_READY", rebuild)
    ns:Listen("DB_CHANGED", rebuild)

    local TDP = _G.TooltipDataProcessor
    local types = Enum and Enum.TooltipDataType
    if TDP and TDP.AddTooltipPostCall and types then
        TDP.AddTooltipPostCall(types.Unit, OnUnit)
        if types.Object then TDP.AddTooltipPostCall(types.Object, function(tt) OnObject(tt) end) end
    elseif GameTooltip.HookScript then
        GameTooltip:HookScript("OnTooltipSetUnit", function(tt) OnUnit(tt) end)
    end
    GameTooltip:HookScript("OnShow", function(tt)
        if not tt:GetUnit() then OnObject(tt) end
    end)
    GameTooltip:HookScript("OnHide", function(tt) tt.questRadarDone = nil end)
    if GameTooltip:HasScript("OnTooltipCleared") then
        GameTooltip:HookScript("OnTooltipCleared", function(tt) tt.questRadarDone = nil end)
    end
end
