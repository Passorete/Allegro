-- Tempo Suite - Core/Events.lua
-- Motor de eventos combinado (especificación §4).
-- Un solo marco escucha los eventos del juego para toda la suite y los reparte a cada módulo
-- (GearAdvisor, Quest Radar, Tempo) por orden de registro, cada manejador protegido con pcall.
-- Encima, una pequeña máquina de estados sigue las transiciones de combate, inventario y
-- registro de misiones y las publica como mensajes internos de la suite.
local _, TS = ...
local API = TS.API

local Events = {}
TS.Events = Events

local frame = CreateFrame("Frame")
Events.frame = frame

local handlers = {}       -- evento -> { { fn =, owner = }, ... }
local muted = {}          -- owner -> true (módulo desactivado: no recibe nada)
local errorHandlers = {}  -- owner -> function(err, event)
Events.stats = {}         -- evento -> { n = llamadas, ms = tiempo total } (solo con /tempo debug)

local function report(owner, err, event)
	local h = errorHandlers[owner]
	if h then
		pcall(h, err, event)
	elseif TS.ReportError then
		TS.ReportError(owner, err, event)
	elseif TS.debug then
		TS.Print("|cffff3030error|r", owner, event, err)
	end
end

-- Registra fn para un evento del juego. owner = "CORE" | "GA" | "QR" | "TEMPO".
-- Devuelve false si el evento no existe en este cliente (igual que hacían los addons originales).
function Events:Register(event, fn, owner)
	local list = handlers[event]
	if not list then
		local ok = pcall(frame.RegisterEvent, frame, event)
		if not ok then return false end
		list = {}
		handlers[event] = list
	end
	list[#list + 1] = { fn = fn, owner = owner or "CORE" }
	return true
end

function Events:Unregister(event, fn)
	local list = handlers[event]
	if not list then return end
	for i = #list, 1, -1 do
		if list[i].fn == fn then table.remove(list, i) end
	end
end

function Events:SetMuted(owner, on) muted[owner] = on and true or nil end
function Events:IsMuted(owner) return muted[owner] == true end
function Events:SetErrorHandler(owner, fn) errorHandlers[owner] = fn end

local profile = _G.debugprofilestop
frame:SetScript("OnEvent", function(_, event, ...)
	local list = handlers[event]
	if not list then return end
	local t0 = TS.debug and profile and profile()
	for i = 1, #list do
		local h = list[i]
		if h and not muted[h.owner] then
			local ok, err = TS.ProfiledCall(h.owner, event, h.fn, event, ...)
			if not ok then report(h.owner, err, event) end
		end
	end
	if t0 then
		local s = Events.stats[event] or { n = 0, ms = 0 }
		s.n, s.ms = s.n + 1, s.ms + (profile() - t0)
		Events.stats[event] = s
	end
end)

---------------------------------------------------------------------------
-- Mensajes internos de la suite (entre módulos)
---------------------------------------------------------------------------
local listeners = {}
function TS:Listen(msg, fn, owner)
	listeners[msg] = listeners[msg] or {}
	table.insert(listeners[msg], { fn = fn, owner = owner or "CORE" })
end
function TS:Send(msg, ...)
	local list = listeners[msg]
	if not list then return end
	for i = 1, #list do
		local l = list[i]
		if not muted[l.owner] then
			local ok, err = TS.ProfiledCall(l.owner, msg, l.fn, ...)
			if not ok then report(l.owner, err, msg) end
		end
	end
end

---------------------------------------------------------------------------
-- Máquina de estados: combate, inventario y registro de misiones
---------------------------------------------------------------------------
local State = {
	inCombat = false,
	combatStart = nil,     -- GetTime() del inicio de la ventana de combate
	lastCombatEnd = nil,
	combats = 0,
	sessionStart = nil,
	startSnapshot = nil,   -- vida/poder al empezar el combate
}
TS.State = State

local function snapshot()
	local hp = API.HealthPct("player")
	local mp = API.UsesMana("player") and API.PowerPct("player") or nil
	return { t = API.Now(), hp = hp, mp = mp }
end

local pendingQuest, pendingBags = false, false
local function debounce(flagName, delay, fn)
	if flagName == "quest" then
		if pendingQuest then return end
		pendingQuest = true
	else
		if pendingBags then return end
		pendingBags = true
	end
	API.After(delay, function()
		if flagName == "quest" then pendingQuest = false else pendingBags = false end
		fn()
	end)
end

-- Tempo: PLAYER_REGEN_DISABLED marca el inicio de la ventana de combate
Events:Register("PLAYER_REGEN_DISABLED", function()
	if State.inCombat then return end
	State.inCombat = true
	State.combatStart = API.Now()
	State.startSnapshot = snapshot()
	TS:Send("COMBAT_START", State.startSnapshot)
end, "CORE")

-- Tempo: PLAYER_REGEN_ENABLED cierra la ventana y dispara los temporizadores de fricción y regeneración
Events:Register("PLAYER_REGEN_ENABLED", function()
	if not State.inCombat then return end
	State.inCombat = false
	local now = API.Now()
	local duration = now - (State.combatStart or now)
	State.lastCombatEnd = now
	State.combats = State.combats + 1
	TS:Send("COMBAT_END", duration, State.startSnapshot, snapshot())
end, "CORE")

-- GearAdvisor: UNIT_INVENTORY_CHANGED (recalcula topes y nota) — aquí solo se publica el estado
Events:Register("UNIT_INVENTORY_CHANGED", function(_, unit)
	if unit == "player" then TS:Send("INVENTORY_CHANGED") end
end, "CORE")
Events:Register("BAG_UPDATE_DELAYED", function()
	debounce("bags", 0.2, function() TS:Send("BAGS_CHANGED") end)
end, "CORE")
-- GearAdvisor: INSPECT_READY (la puntuación de otros jugadores la procesa y guarda GearAdvisor)
Events:Register("INSPECT_READY", function(_, guid) TS:Send("INSPECT_READY", guid) end, "CORE")

-- Quest Radar: QUEST_LOG_UPDATE y QUEST_ACCEPTED (rastreador, flecha y zonas los gestiona Quest Radar)
local function questlog() debounce("quest", 0.3, function() TS:Send("QUESTLOG_CHANGED") end) end
Events:Register("QUEST_LOG_UPDATE", questlog, "CORE")
Events:Register("QUEST_ACCEPTED", function(_, a, b)
	TS:Send("QUEST_ACCEPTED", b or a)
	questlog()
end, "CORE")
Events:Register("QUEST_TURNED_IN", function(_, questID, xp, money)
	TS:Send("QUEST_TURNED_IN", questID, xp, money)
	questlog()
end, "CORE")

---------------------------------------------------------------------------
-- Arranque: variables guardadas, módulos activos e idioma (antes que cualquier módulo)
---------------------------------------------------------------------------
Events:Register("ADDON_LOADED", function(_, name)
	if name ~= TS.NAME then return end
	TS:InitSavedVariables()
	TS:ResolveModules()
	TS:ApplyLanguage()
	State.sessionStart = API.Now()
	TS:Send("SUITE_LOADED")
end, "CORE")

Events:Register("PLAYER_LOGIN", function()
	-- el addon suelto puede haberse cargado después (carga bajo demanda): se vuelve a mirar
	TS:ResolveModules()
	TS:ApplyLanguage()
	TS:Send("SUITE_LOGIN")
end, "CORE")
