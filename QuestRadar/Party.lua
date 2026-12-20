-- Quest Radar · progreso de las misiones de tu grupo
-- Los miembros del grupo que también usan Quest Radar comparten su progreso (mensajes de addon,
-- invisibles en el chat). Se ve en el rastreador y en los tooltips.
local _, TS = ...; local ns = TS.QR
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local PA = ns:NewModule("Party")
local QD

PA.PREFIX = "QRadar1"
PA.members = {}            -- nombre -> { quests = { [questID] = { complete, objs = {{have, need}} } }, version, seen }

local lastSent = {}        -- questID -> texto enviado
local queue, sending = {}, false

local function Cfg() return ns.db.party end

local function Short(name)
    if Ambiguate then return Ambiguate(name, "short") end
    return (name:gsub("%-.*$", ""))
end

---------------------------------------------------------------------------
-- Envío
---------------------------------------------------------------------------
function PA:GroupChannel()
    if IsInGroup and IsInGroup(LE_PARTY_CATEGORY_INSTANCE or 2) and not IsInGroup(LE_PARTY_CATEGORY_HOME or 1) then
        return "INSTANCE_CHAT"
    end
    if IsInRaid and IsInRaid() then return "RAID" end
    if IsInGroup and IsInGroup() then return "PARTY" end
end

local function RawSend(msg, channel)
    local send = (C_ChatInfo and C_ChatInfo.SendAddonMessage) or _G.SendAddonMessage
    if send and channel then pcall(send, PA.PREFIX, msg, channel) end
end

local function Flush()
    local item = table.remove(queue, 1)
    if not item then sending = false return end
    RawSend(item.msg, item.channel or PA:GroupChannel())
    C_Timer.After(0.25, Flush)
end

-- key: si ya hay un mensaje con la misma clave en cola, se reemplaza
function PA:Send(msg, key, channel)
    if key then
        for _, it in ipairs(queue) do
            if it.key == key then it.msg = msg return end
        end
    end
    queue[#queue + 1] = { msg = msg, key = key, channel = channel }
    if not sending then
        sending = true
        C_Timer.After(0.1, Flush)
    end
end

-- "Q|questID|1|3/8,10/10"
local function Encode(q)
    local parts = {}
    for i, o in ipairs(q.objectives) do
        parts[i] = (o.have or 0) .. "/" .. (o.need or 0)
    end
    return "Q|" .. q.id .. "|" .. (q.complete and 1 or 0) .. "|" .. table.concat(parts, ",")
end

function PA:SendChanges(full)
    if not Cfg().enabled or not self:GroupChannel() then return end
    local now = {}
    for _, q in ipairs(QD.list) do
        if not q.isWorld and not q.isHidden then
            local msg = Encode(q)
            now[q.id] = msg
            if full or lastSent[q.id] ~= msg then self:Send(msg, q.id) end
        end
    end
    for id in pairs(lastSent) do
        if not now[id] then self:Send("X|" .. id, id) end
    end
    lastSent = now
end

function PA:Hello(channel)
    if channel then
        RawSend("V|" .. ns.Version.Outgoing(), channel)
    else
        self:Send("V|" .. ns.Version.Outgoing(), "hello")
    end
end

---------------------------------------------------------------------------
-- Recepción
---------------------------------------------------------------------------
local function Member(name)
    local m = PA.members[name]
    if not m then
        m = { quests = {} }
        PA.members[name] = m
    end
    m.seen = GetTime()
    return m
end

local function OnMessage(_, prefix, text, channel, sender)
    if prefix ~= PA.PREFIX or type(text) ~= "string" or not sender then return end
    if ns.IsSecret(text) or ns.IsSecret(sender) then return end
    local name = Short(sender)
    if name == ns.playerName then return end
    local kind, rest = text:match("^(%a)|(.*)$")
    if kind == "V" then
        if ns.Version then ns.Version:OnPeerVersion(rest, name) end
        if channel ~= "GUILD" and channel ~= "WHISPER" then
            Member(name).version = rest
            -- alguien nuevo en el grupo: le mandamos todo
            ns:Debounce("party_full", 1.5, function() PA:SendChanges(true) end)
        end
        return
    end
    if not Cfg().enabled or channel == "GUILD" or channel == "WHISPER" then return end
    if kind == "Q" then
        local id, complete, objs = rest:match("^(%d+)|(%d)|(.*)$")
        id = tonumber(id)
        if not id then return end
        local entry = { complete = complete == "1", objs = {} }
        for h, n in objs:gmatch("(%d+)/(%d+)") do
            entry.objs[#entry.objs + 1] = { tonumber(h), tonumber(n) }
        end
        Member(name).quests[id] = entry
        ns:Debounce("party_progress", 0.3, function() ns:Fire("PARTY_PROGRESS") end)
    elseif kind == "X" then
        local id = tonumber(rest)
        if id then Member(name).quests[id] = nil end
        ns:Debounce("party_progress", 0.3, function() ns:Fire("PARTY_PROGRESS") end)
    end
end

local function InGroup(name)
    if UnitInParty and UnitInParty(name) then return true end
    if UnitInRaid and UnitInRaid(name) then return true end
    return false
end

local function OnRoster()
    for name in pairs(PA.members) do
        if not InGroup(name) then PA.members[name] = nil end
    end
    ns:Fire("PARTY_PROGRESS")
    if PA:GroupChannel() then
        ns:Debounce("party_hello", 2, function()
            PA:Hello()
            PA:SendChanges(true)
        end)
    else
        wipe(lastSent)
    end
end

---------------------------------------------------------------------------
-- Consultas para el rastreador y los tooltips
---------------------------------------------------------------------------
-- { {name, entry}, ... } de los miembros que tienen la misión
function PA:MembersWith(questID)
    local out = {}
    for name, m in pairs(self.members) do
        local e = m.quests[questID]
        if e then out[#out + 1] = { name, e } end
    end
    table.sort(out, function(a, b) return a[1] < b[1] end)
    return out
end

local function ProgressText(e, objIndex)
    if e.complete then return "|cff2FB463lista|r" end
    local o = objIndex and e.objs[objIndex]
    if o then
        if o[1] >= o[2] then return "|cff2FB463hecho|r" end
        return o[1] .. "/" .. o[2]
    end
    local done, total = 0, #e.objs
    for _, x in ipairs(e.objs) do if x[1] >= x[2] then done = done + 1 end end
    return done .. "/" .. total .. Tr(" objetivos")
end

-- "Ana 3/8  ·  Luis hecho"
function PA:ObjectiveSummary(questID, objIndex)
    local list = self:MembersWith(questID)
    if #list == 0 then return nil end
    local parts = {}
    for _, m in ipairs(list) do parts[#parts + 1] = m[1] .. " " .. ProgressText(m[2], objIndex) end
    return table.concat(parts, "  ·  ")
end

function PA:AddTooltipLines(tt, questID, objIndex)
    if not ns.db.tooltips.party then return end
    local list = self:MembersWith(questID)
    for _, m in ipairs(list) do
        tt:AddLine("   " .. m[1] .. ": " .. ProgressText(m[2], objIndex), 0.45, 0.7, 1)
    end
end

function PA:OnLogin()
    QD = ns.QuestData
    if C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix then
        pcall(C_ChatInfo.RegisterAddonMessagePrefix, PA.PREFIX)
    elseif RegisterAddonMessagePrefix then
        pcall(RegisterAddonMessagePrefix, PA.PREFIX)
    end
    ns:On("CHAT_MSG_ADDON", OnMessage)
    ns:On("GROUP_ROSTER_UPDATE", OnRoster)
    ns:Listen("QUESTS_UPDATED", function()
        ns:Debounce("party_send", 1, function() PA:SendChanges(false) end)
    end)
    ns:Listen("CONFIG_PARTY", function() if Cfg().enabled then PA:SendChanges(true) end end)
    C_Timer.After(6, OnRoster)
end
