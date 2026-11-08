-- Tempo Suite - Tempo/Party.lua
-- Listos para el pull en grupo: cada miembro con Tempo Suite comparte en segundo plano si ya
-- tiene lo justo para el siguiente combate (MVP), su vida/maná y cuánto le falta. El que tira
-- ve en el HUD quién está listo sin preguntar por el chat. (El progreso de misiones del grupo
-- ya lo comparte Quest Radar.)
local _, TS = ...; local ns = TS.Tempo
local API = TS.API

local Party = {}
ns.Party = Party

Party.PREFIX = "TempoSuite1"
Party.members = {} -- nombre -> { ready, hp, mp, eta, seen }

local function Cfg() return ns.db.party end

local function Short(name)
	if _G.Ambiguate then return _G.Ambiguate(name, "short") end
	return (string.gsub(name, "%-.*$", ""))
end

function Party:Channel()
	local QR = ns.Bridge.QR()
	if QR and QR.Party and QR.Party.GroupChannel then return QR.Party:GroupChannel() end
	if _G.IsInGroup and _G.IsInGroup(_G.LE_PARTY_CATEGORY_INSTANCE or 2) and not _G.IsInGroup(_G.LE_PARTY_CATEGORY_HOME or 1) then
		return "INSTANCE_CHAT"
	end
	if _G.IsInRaid and _G.IsInRaid() then return "RAID" end
	if _G.IsInGroup and _G.IsInGroup() then return "PARTY" end
	return nil
end

---------------------------------------------------------------------------
-- Envío: "R|listo|vida|maná|eta" solo al cambiar (y como mucho cada 2 s)
---------------------------------------------------------------------------
local lastMsg, lastSent = nil, 0
function Party:Share(state)
	if not Cfg().share or state.inCombat then return end
	local channel = self:Channel()
	if not channel or not API.SendAddonMessage then return end
	local ready = state.ready and 1 or 0
	local hp = math.floor((state.hp or 0) / 5 + 0.5) * 5   -- redondeo: menos mensajes
	local mp = state.mp and (math.floor(state.mp / 5 + 0.5) * 5) or -1
	local eta = state.eta and math.min(999, math.floor(state.eta + 0.5)) or -1
	if state.ready then eta = 0 end
	local msg = string.format("R|%d|%d|%d|%d", ready, hp, mp, eta)
	local now = API.Now()
	if msg == lastMsg and now - lastSent < 20 then return end
	if now - lastSent < 2 then return end
	lastMsg, lastSent = msg, now
	pcall(API.SendAddonMessage, self.PREFIX, msg, channel)
end

---------------------------------------------------------------------------
-- Recepción
---------------------------------------------------------------------------
local function OnMessage(_, prefix, text, channel, sender)
	if prefix ~= Party.PREFIX or type(text) ~= "string" or not sender then return end
	if API.IsSecret(text) or API.IsSecret(sender) then return end
	if channel == "GUILD" or channel == "WHISPER" then return end
	local name = Short(sender)
	if name == API.Clean(API.Call(_G.UnitName, "player")) then return end
	local ready, hp, mp, eta = string.match(text, "^R|(%d)|(%d+)|(%-?%d+)|(%-?%d+)$")
	if not ready then return end
	Party.members[name] = {
		ready = ready == "1", hp = tonumber(hp), mp = tonumber(mp) >= 0 and tonumber(mp) or nil,
		eta = tonumber(eta) >= 0 and tonumber(eta) or nil, seen = API.Now(),
	}
	TS:Send("TEMPO_PARTY")
end

-- Resumen para el HUD: listos, total y el que más tarda
function Party:Summary()
	local now = API.Now()
	local ready, total, slowest = 0, 0, nil
	for name, m in pairs(self.members) do
		if now - (m.seen or 0) > 60 or not ((_G.UnitInParty and _G.UnitInParty(name)) or (_G.UnitInRaid and _G.UnitInRaid(name))) then
			self.members[name] = nil
		else
			total = total + 1
			if m.ready then
				ready = ready + 1
			elseif not slowest or (m.eta or 999) > (slowest.eta or 999) then
				slowest = { name = name, eta = m.eta, hp = m.hp, mp = m.mp }
			end
		end
	end
	if total == 0 then return nil end
	return { ready = ready, total = total, slowest = slowest }
end

function Party:OnLogin()
	if API.RegisterAddonMessagePrefix then pcall(API.RegisterAddonMessagePrefix, self.PREFIX) end
	TS.Events:Register("CHAT_MSG_ADDON", OnMessage, "TEMPO")
	TS.Events:Register("GROUP_ROSTER_UPDATE", function()
		lastMsg = nil
		TS:Send("TEMPO_PARTY")
	end, "TEMPO")
	TS:Listen("TEMPO_UPDATE", function(state) Party:Share(state) end, "TEMPO")
end
