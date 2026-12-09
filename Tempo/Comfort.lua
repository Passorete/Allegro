-- Allegro - Tempo/Comfort.lua
-- Comodidades para subir sin clics de más (1.3). Mayús al hablar con el PNJ o al saquear: no hace nada.
--  * Saltar la charla del PNJ cuando solo tiene una opción de vendedor, vuelo, instructor o banco.
--  * Desmontar solo al abrir el mapa de vuelos o cuando el juego dice "estás montado".
--  * Botín rápido: con el despojo automático, recoge todo en cuanto se abre el botín.
--  * Rechazar duelos y aceptar invitaciones de grupo de amigos y de la hermandad (apagados por defecto).
local _, TS = ...; local ns = TS.Tempo
local API = TS.API

local CF = {}
ns.Comfort = CF

local function num(v) return tonumber(API.Clean(v)) end
local function Cfg() return ns.db.comfort end
local function Shift() return _G.IsShiftKeyDown and _G.IsShiftKeyDown() end

local es, en = TS.LOCALES.es, TS.LOCALES.en
es.CF_DUEL = "Duelo de %s rechazado (Opciones > Subida y comodidad)."
es.CF_INVITE = "Invitación de %s aceptada (amigo o hermandad)."
en.CF_DUEL = "Duel from %s declined (Options > Leveling & comfort)."
en.CF_INVITE = "Invite from %s accepted (friend or guild)."

---------------------------------------------------------------------------
-- Charlas de los PNJ
---------------------------------------------------------------------------
-- Opciones que se pueden saltar: tipo (clientes antiguos) o icono (clientes nuevos)
local SKIP_TYPES = { vendor = true, taxi = true, trainer = true, banker = true }
local SKIP_ICONS = { [132060] = true, [132057] = true, [132058] = true, [132050] = true }
CF.SKIP_TYPES, CF.SKIP_ICONS = SKIP_TYPES, SKIP_ICONS

-- Opciones de la charla: { { id, index, type, icon, name } }
local function Options()
	local G = _G.C_GossipInfo
	local out = {}
	if G and G.GetOptions then
		for i, o in ipairs(API.Call(G.GetOptions) or {}) do
			if type(o) == "table" then
				out[#out + 1] = { id = o.gossipOptionID, index = o.orderIndex or i, type = o.type, icon = o.icon, name = o.name }
			end
		end
	elseif _G.GetGossipOptions then
		local t = { API.Call(_G.GetGossipOptions) }
		for i = 1, #t, 2 do out[#out + 1] = { index = (i + 1) / 2, name = t[i], type = t[i + 1] } end
	end
	return out
end

local function HasQuests()
	local G = _G.C_GossipInfo
	if G then
		local a = G.GetActiveQuests and API.Call(G.GetActiveQuests) or {}
		local b = G.GetAvailableQuests and API.Call(G.GetAvailableQuests) or {}
		if (type(a) == "table" and #a > 0) or (type(b) == "table" and #b > 0) then return true end
		if G.GetNumActiveQuests and (num(API.Call(G.GetNumActiveQuests)) or 0) > 0 then return true end
		if G.GetNumAvailableQuests and (num(API.Call(G.GetNumAvailableQuests)) or 0) > 0 then return true end
		return false
	end
	return ((num(API.Call(_G.GetNumGossipActiveQuests)) or 0) + (num(API.Call(_G.GetNumGossipAvailableQuests)) or 0)) > 0
end

-- La opción a elegir sola, o nil
function CF:GossipChoice()
	if HasQuests() then return nil end
	local opts = Options()
	if #opts ~= 1 then return nil end
	local o = opts[1]
	if (o.type and SKIP_TYPES[o.type]) or (o.icon and SKIP_ICONS[o.icon]) then return o end
	return nil
end

function CF:OnGossip()
	if not (ns.db and Cfg().gossip) or Shift() then return end
	local o = self:GossipChoice()
	if not o then return end
	local G = _G.C_GossipInfo
	if G and G.SelectOption then
		API.Call(G.SelectOption, o.id or o.index)
	elseif _G.SelectGossipOption then
		API.Call(_G.SelectGossipOption, o.index)
	end
	return true
end

---------------------------------------------------------------------------
-- Desmontar
---------------------------------------------------------------------------
local MOUNT_ERRORS
local function MountErrors()
	if MOUNT_ERRORS then return MOUNT_ERRORS end
	MOUNT_ERRORS = {}
	for _, k in ipairs({ "ERR_TAXIPLAYERALREADYMOUNTED", "ERR_NOT_WHILE_MOUNTED", "SPELL_FAILED_NOT_MOUNTED",
		"ERR_ATTACK_MOUNTED", "ERR_USE_CANT_WHILE_MOUNTED" }) do
		local s = _G[k]
		if type(s) == "string" and s ~= "" then MOUNT_ERRORS[s] = true end
	end
	return MOUNT_ERRORS
end

function CF:Dismount()
	if not (ns.db and Cfg().dismount) or API.InCombat() then return false end
	if not (_G.IsMounted and API.Clean(API.Call(_G.IsMounted))) then return false end
	if not _G.Dismount then return false end
	API.Call(_G.Dismount)
	return true
end

local function OnError(_, a, b)
	-- Retail y Classic actual: (tipo, mensaje); clientes antiguos: (mensaje)
	local msg = type(b) == "string" and b or a
	if type(msg) == "string" and MountErrors()[msg] then CF:Dismount() end
end

---------------------------------------------------------------------------
-- Botín rápido
---------------------------------------------------------------------------
local lastLoot = -10
function CF:FastLoot()
	if not (ns.db and Cfg().fastLoot) then return 0 end
	local getBool = _G.GetCVarBool or (_G.C_CVar and _G.C_CVar.GetCVarBool)
	local auto = getBool and API.Clean(API.Call(getBool, "autoLootDefault"))
	local toggle = _G.IsModifiedClick and API.Clean(API.Call(_G.IsModifiedClick, "AUTOLOOTTOGGLE"))
	if (auto and true or false) == (toggle and true or false) then return 0 end
	local now = API.Now()
	if now - lastLoot < 0.3 then return 0 end
	lastLoot = now
	local n = num(API.Call(_G.GetNumLootItems)) or 0
	local loot = CF._loot or _G.LootSlot
	if not loot then return 0 end
	for i = n, 1, -1 do API.Call(loot, i) end
	return n
end

---------------------------------------------------------------------------
-- Duelos e invitaciones
---------------------------------------------------------------------------
local function OnDuel(_, who)
	if not (ns.db and Cfg().declineDuels) then return end
	API.Call(_G.CancelDuel)
	if _G.StaticPopup_Hide then API.Call(_G.StaticPopup_Hide, "DUEL_REQUESTED") end
	TS.Print(string.format(TS.L.CF_DUEL, tostring(API.Clean(who) or "?")))
end

local function Short(name) return type(name) == "string" and (name:match("^([^%-]+)") or name) or nil end

function CF.IsFriendOrGuild(name, guid)
	name = Short(name)
	local FL = _G.C_FriendList
	if guid and FL and FL.IsFriend and API.Clean(API.Call(FL.IsFriend, guid)) then return true end
	if guid and _G.IsGuildMember and API.Clean(API.Call(_G.IsGuildMember, guid)) then return true end
	if not name then return false end
	if FL and FL.GetNumFriends and FL.GetFriendInfoByIndex then
		for i = 1, num(API.Call(FL.GetNumFriends)) or 0 do
			local info = API.Call(FL.GetFriendInfoByIndex, i)
			if type(info) == "table" and Short(info.name) == name then return true end
		end
	end
	if _G.IsInGuild and API.Clean(API.Call(_G.IsInGuild)) and _G.GetNumGuildMembers and _G.GetGuildRosterInfo then
		for i = 1, num(API.Call(_G.GetNumGuildMembers)) or 0 do
			if Short(API.Clean(API.Call(_G.GetGuildRosterInfo, i))) == name then return true end
		end
	end
	return false
end

local function OnInvite(_, name, ...)
	if not (ns.db and Cfg().acceptInvites) then return end
	local guid
	for i = 1, select("#", ...) do
		local v = select(i, ...)
		if type(v) == "string" and v:find("^Player%-") then guid = v end
	end
	if CF.IsFriendOrGuild(API.Clean(name), guid) then
		API.Call(_G.AcceptGroup)
		if _G.StaticPopup_Hide then API.Call(_G.StaticPopup_Hide, "PARTY_INVITE") end
		TS.Print(string.format(TS.L.CF_INVITE, tostring(API.Clean(name))))
	end
end

---------------------------------------------------------------------------
-- Eventos
---------------------------------------------------------------------------
function CF:OnLogin()
	local E = TS.Events
	-- después de que Quest Radar mire si hay misiones que aceptar o entregar
	E:Register("GOSSIP_SHOW", function() API.After(0, function() CF:OnGossip() end) end, "TEMPO")
	E:Register("TAXIMAP_OPENED", function() CF:Dismount() end, "TEMPO")
	E:Register("UI_ERROR_MESSAGE", OnError, "TEMPO")
	E:Register("LOOT_READY", function() CF:FastLoot() end, "TEMPO")
	E:Register("DUEL_REQUESTED", OnDuel, "TEMPO")
	E:Register("PARTY_INVITE_REQUEST", OnInvite, "TEMPO")
end
