-- Quest Radar · anunciar en el chat del grupo el progreso de las misiones
local _, TS = ...; local ns = TS.QR
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local AN = ns:NewModule("Announce")
local QD

local function Cfg() return ns.db.announce end

---------------------------------------------------------------------------
-- Canal
---------------------------------------------------------------------------
local function GroupChannel()
    local instanceCat = LE_PARTY_CATEGORY_INSTANCE or 2
    if IsInGroup and IsInGroup(instanceCat) and not (IsInGroup(1)) then return "INSTANCE_CHAT" end
    if IsInRaid and IsInRaid() then return "RAID" end
    if IsInGroup and IsInGroup() then return "PARTY" end
end

local function Channel()
    local mode = Cfg().channel
    -- /decir fuera de una instancia exige una pulsación del jugador: enviado por el addon, el juego
    -- lo bloquea y muestra el aviso de "acción bloqueada". Fuera de instancias se usa el grupo.
    if mode == "SAY" then
        local inInstance = IsInInstance and IsInInstance()
        if inInstance then return "SAY" end
        return GroupChannel()
    end
    if mode == "PARTY" then
        if IsInGroup and IsInGroup() and not (IsInRaid and IsInRaid()) then return "PARTY" end
        return nil
    end
    return GroupChannel()
end

---------------------------------------------------------------------------
-- Cola de envío (evita saturar el chat)
---------------------------------------------------------------------------
local queue, sending = {}, false
local lastByKey = {}

local function Flush()
    local item = table.remove(queue, 1)
    if not item then sending = false return end
    local channel = Channel()
    if channel then
        local send = (C_ChatInfo and C_ChatInfo.SendChatMessage) or SendChatMessage
        pcall(send, item.text, channel)
    elseif Cfg().soloEcho then
        ns:Print(item.text)
    end
    C_Timer.After(0.4, Flush)
end

function AN:Send(text, key)
    local cfg = Cfg()
    if not cfg.enabled then return end
    if not Channel() and not cfg.soloEcho then return end
    if key then
        local now = GetTime()
        if lastByKey[key] and now - lastByKey[key] < 1 then
            -- reemplazar el mensaje pendiente del mismo objetivo en vez de repetir
            for i, q in ipairs(queue) do
                if q.key == key then queue[i].text = text return end
            end
        end
        lastByKey[key] = now
    end
    if #queue >= 6 then table.remove(queue, 1) end
    queue[#queue + 1] = { text = text, key = key }
    if not sending then
        sending = true
        C_Timer.After(0.2, Flush)
    end
end

local function Prefix()
    return Cfg().prefix and "[Quest Radar] " or ""
end

---------------------------------------------------------------------------
-- Eventos
---------------------------------------------------------------------------
local function OnProgress(q, obj)
    local cfg = Cfg()
    if cfg.progress == "NONE" then return end
    if cfg.progress == "DONE" and not obj.finished then return end
    local count = ""
    if obj.isPercent then
        count = ": " .. obj.have .. "%"
    elseif obj.need > 1 then
        count = ": " .. obj.have .. "/" .. obj.need
    end
    local text = Prefix() .. obj.label .. count
    if obj.finished then text = text .. Tr(" - ¡hecho!") end
    if cfg.questName then text = text .. " (" .. q.title .. ")" end
    AN:Send(text, q.id .. ":" .. obj.index)
end

local function OnReady(q)
    if not Cfg().ready then return end
    AN:Send(Prefix() .. Tr("¡Misión completada!: ") .. q.title)
end

local function OnTurnedIn(_, questID)
    if not Cfg().turnedIn then return end
    local q = QD.quests[questID]
    local title = (q and q.title) or (C_QuestLog.GetTitleForQuestID and C_QuestLog.GetTitleForQuestID(questID))
    if title then AN:Send(Prefix() .. Tr("Misión entregada: ") .. title) end
end

local function OnAccepted(_, a, b)
    local questID = b or a   -- Retail: (questID) · Forever/Classic: (índice, questID)
    if not Cfg().accepted or not questID then return end
    C_Timer.After(0.5, function()
        local q = QD:GetQuest(questID)
        if q and not q.isWorld and not q.isTask then
            AN:Send(Prefix() .. Tr("Misión aceptada: ") .. q.title)
        end
    end)
end

function AN:Test()
    local was = Cfg().enabled
    Cfg().enabled = true
    AN:Send(Prefix() .. Tr("Lobos sarnosos asesinados: 5/8") .. (Cfg().questName and Tr(" (Problemas en el bosque)") or ""))
    Cfg().enabled = was
    if not Channel() then
        ns:Print(Tr("No estás en grupo: el mensaje se enviaría al chat del grupo cuando lo estés."))
    end
end

function AN:OnLogin()
    QD = ns.QuestData
    ns:Listen("OBJECTIVE_PROGRESS", OnProgress)
    ns:Listen("QUEST_READY", OnReady)
    ns:On("QUEST_TURNED_IN", OnTurnedIn)
    ns:On("QUEST_ACCEPTED", OnAccepted)
end
