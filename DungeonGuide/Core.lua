-- Tempo Suite - módulo Dungeon Guide (guía de mazmorras) - Core
-- Base de datos guardada (TempoSuiteDB.dg), bus de mensajes, detección de mazmorra y comandos.
-- Se desactiva solo si el addon suelto DungeonGuide también está cargado.

local ADDON, TS = ...; local ns = TS.DG

-- El módulo se registra al cargarse: solo existe en los clientes cuyo TOC lo incluye
TS.MODULES.DG = { key = "DG", title = "Dungeon Guide", standalone = "DungeonGuide", sv = "dg",
	svGlobals = { "DungeonGuideDB" } }
table.insert(TS.MODULE_ORDER, "DG")
TS.SUITE_DEFAULTS.modules.DG = true

ns.version = "0.3.0"
ns.active = false
ns.isSpanish = (GetLocale() == "esES" or GetLocale() == "esMX")

---------------------------------------------------------------------------
-- Utilidades
---------------------------------------------------------------------------
local PREFIX = "|cff66ccffDungeonGuide|r: "

function ns:Print(msg, ...)
	if select("#", ...) > 0 then msg = msg:format(...) end
	DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. tostring(msg))
end

-- Normaliza nombres para poder comparar "Rhahk'Zor" con "rhahkzor".
-- Respeta los bytes UTF-8 (>127) para que funcione con nombres en español.
function ns.Norm(s)
	if type(s) ~= "string" then return "" end
	return (s:lower():gsub("[%s%p]", ""))
end

-- Ejecuta una función protegida: la API de Midnight/Forever puede devolver
-- "valores secretos" o cambiar firmas entre builds de la beta.
function ns.Try(fn, ...)
	local ok, a, b, c, d, e, f, g, h, i, j, k = pcall(fn, ...)
	if ok then return a, b, c, d, e, f, g, h, i, j, k end
	return nil
end

---------------------------------------------------------------------------
-- Bus de mensajes interno
---------------------------------------------------------------------------
local listeners = {}

function ns:On(msg, fn)
	listeners[msg] = listeners[msg] or {}
	table.insert(listeners[msg], fn)
end

function ns:Fire(msg, ...)
	local list = listeners[msg]
	if not list then return end
	for _, fn in ipairs(list) do
		local ok, err = pcall(fn, ...)
		if not ok then geterrorhandler()(err) end
	end
end

---------------------------------------------------------------------------
-- Base de datos (SavedVariables)
---------------------------------------------------------------------------
local defaults = {
	profile = {
		showArrow = true,      -- flecha de navegación
		showMap = true,        -- ruta / jefes / peligros en el mapa
		warnings = true,       -- avisos de zona peligrosa
		sound = true,          -- sonido con los avisos
		autoOpen = true,       -- abrir la guía al entrar en una mazmorra
		autoAdvance = true,    -- avanzar de paso al matar al jefe
		showAll = false,       -- navegador: mostrar también mazmorras sin entrada conocida
		lootMine = false,      -- ventana de botín: solo objetos para mi clase
		timer = true,          -- cronómetro de la mazmorra
		editor = false,        -- modo editor del mapa
		locked = false,
	},
	custom = {},   -- [dungeonKey] = { dangers = {}, waypoints = {}, bossPos = {}, zoneDangers = {} }
	progress = {}, -- [dungeonKey] = { wing = n, done = { [normName] = true }, current = n, t = time() }
	frames = {},   -- posiciones de ventanas
	wishlist = {}, -- [itemID] = { name, link, icon, eid, boss, dungeon }
	best = {},     -- [dungeonKey:ala] = mejor tiempo en segundos
}

local function CopyDefaults(src, dst)
	for k, v in pairs(src) do
		if type(v) == "table" then
			if type(dst[k]) ~= "table" then dst[k] = {} end
			CopyDefaults(v, dst[k])
		elseif dst[k] == nil then
			dst[k] = v
		end
	end
	return dst
end

function ns:GetCustom(dungeon)
	local key = dungeon and dungeon.key or "?"
	local c = ns.db.custom[key]
	if not c then
		c = {}
		ns.db.custom[key] = c
	end
	c.dangers = c.dangers or {}
	c.waypoints = c.waypoints or {}
	c.bossPos = c.bossPos or {}
	c.zoneDangers = c.zoneDangers or {}
	return c
end

---------------------------------------------------------------------------
-- Estado
---------------------------------------------------------------------------
ns.state = {
	inInstance = false,
	instanceMapID = nil,
	dungeon = nil,     -- mazmorra seleccionada / actual
	route = nil,       -- ruta construida (ver Route.lua)
}

-- Selecciona una mazmorra como objetivo (desde el navegador o al entrar).
function ns:SelectDungeon(dungeon, wingIndex)
	if not dungeon then return end
	local st = ns.state
	st.dungeon = dungeon
	ns.db.target = dungeon.key
	st.route = ns.Route:Build(dungeon, wingIndex)
	ns:Fire("DUNGEON_SELECTED", dungeon, st.route)
	ns:Fire("ROUTE_CHANGED", st.route)
end

function ns:ClearDungeon()
	ns.state.dungeon = nil
	ns.state.route = nil
	ns.db.target = nil
	ns:Fire("DUNGEON_SELECTED", nil, nil)
	ns:Fire("ROUTE_CHANGED", nil)
end

function ns:IsInsideSelected()
	local st = ns.state
	return st.inInstance and st.dungeon and st.dungeon.mapID and st.dungeon.mapID == st.instanceMapID
end

local function UpdateInstanceState()
	local name, instanceType, _, _, _, _, _, instanceMapID = GetInstanceInfo()
	local st = ns.state
	local wasInside = st.inInstance and st.instanceMapID
	st.inInstance = (instanceType == "party" or instanceType == "raid")
	st.instanceMapID = st.inInstance and instanceMapID or nil

	if st.inInstance then
		local dungeon = ns:GetDungeonByMapID(instanceMapID) or ns:CreateAdHocDungeon(name, instanceMapID)
		if st.dungeon ~= dungeon or not st.route then
			ns:SelectDungeon(dungeon)
		elseif wasInside ~= instanceMapID then
			-- Ya estaba elegida desde fuera: al entrar, arrancar cronómetro y avisos
			ns:Fire("ROUTE_CHANGED", st.route)
		end
		ns.Route:AutoSelectWing(st.route)
		if ns.db.profile.autoOpen and wasInside ~= instanceMapID then
			ns.UI:ShowGuide()
		end
	end
	if not st.inInstance and not st.dungeon and ns.db.target then
		-- Recuperar el destino tras /reload o al volver a conectar
		local d = ns:GetDungeonByKey(ns.db.target)
		if d then ns:SelectDungeon(d) end
	end
	ns:Fire("INSTANCE_STATE", st.inInstance)
end

---------------------------------------------------------------------------
-- Eventos
---------------------------------------------------------------------------
local ev = CreateFrame("Frame")
ns.eventFrame = ev

local GAME_EVENTS = { "PLAYER_ENTERING_WORLD", "ZONE_CHANGED_NEW_AREA", "ZONE_CHANGED_INDOORS", "ZONE_CHANGED",
	"ENCOUNTER_END", "BOSS_KILL", "PLAYER_REGEN_ENABLED", "EJ_LOOT_DATA_RECIEVED" }

-- ENCOUNTER_END y BOSS_KILL llegan los dos al matar un jefe: avisar una sola vez.
local lastKill = {}
local function BossDefeated(encounterID, name)
	local key = encounterID or ns.Norm(name)
	if not key then return end
	local now = GetTime()
	if lastKill[key] and now - lastKill[key] < 15 then return end
	lastKill[key] = now
	ns:Fire("BOSS_DEFEATED", encounterID, name)
end

ev:SetScript("OnEvent", function(_, event, ...)
	if not ns.active then
		return
	elseif event == "PLAYER_ENTERING_WORLD" or event == "ZONE_CHANGED_NEW_AREA" then
		UpdateInstanceState()
	elseif event == "ZONE_CHANGED_INDOORS" or event == "ZONE_CHANGED" then
		ns:Fire("SUBZONE_CHANGED", GetSubZoneText())
		if ns.state.route then ns.Route:AutoSelectWing(ns.state.route) end
	elseif event == "ENCOUNTER_END" then
		-- encounterID, encounterName, difficultyID, groupSize, success
		local encounterID, encounterName, _, _, success = ...
		if success == 1 or success == true then
			BossDefeated(encounterID, encounterName)
		end
	elseif event == "BOSS_KILL" then
		local encounterID, encounterName = ...
		BossDefeated(encounterID, encounterName)
	elseif event == "PLAYER_REGEN_ENABLED" then
		ns:Fire("COMBAT_ENDED")
	elseif event == "EJ_LOOT_DATA_RECIEVED" then
		ns:Fire("EJ_LOOT", ...)
	end
end)

---------------------------------------------------------------------------
-- Comandos
---------------------------------------------------------------------------
local HELP = {
	"|cffffd100/dg|r - abre/cierra la guía",
	"|cffffd100/dg lista|r - lista de mazmorras (elige destino y aparece la flecha)",
	"|cffffd100/dg sig|r / |cffffd100/dg ant|r - paso siguiente / anterior",
	"|cffffd100/dg reiniciar|r - reinicia el progreso de la mazmorra",
	"|cffffd100/dg quitar|r - quita el destino actual (oculta la flecha)",
	"|cffffd100/dg flecha|r - muestra/oculta la flecha",
	"|cffffd100/dg mapa|r - muestra/oculta la ruta en el mapa",
	"|cffffd100/dg avisos|r - activa/desactiva avisos de peligro",
	"|cffffd100/dg peligro <texto>|r - guarda un aviso para la subzona en la que estás",
	"|cffffd100/dg editor|r - modo editor del mapa (Ctrl+clic: peligro, Alt+clic: punto de ruta,",
	"      Ctrl+Mayús+clic: colocar jefe actual, Ctrl+clic derecho: borrar marca)",
	"|cffffd100/dg waypoint|r - pone el waypoint nativo de Blizzard en la entrada",
	"|cffffd100/dg decir|r - anuncia el paso actual y sus avisos al grupo",
	"|cffffd100/dg botin|r - ventana de botín (clic en un objeto: lista de deseos)",
	"|cffffd100/dg deseos|r - muestra tu lista de deseos",
	"|cffffd100/dg exportar|r / |cffffd100/dg importar|r - comparte tus marcas del mapa con otros jugadores",
	"|cffffd100/dg opciones|r - abre el panel de opciones",
}

local function Toggle(key, label)
	ns.db.profile[key] = not ns.db.profile[key]
	ns:Print("%s: %s", label, ns.db.profile[key] and "|cff00ff00activado|r" or "|cffff4040desactivado|r")
	ns:Fire("SETTINGS_CHANGED", key)
end

local function Slash(input)
	input = (input or ""):gsub("^%s+", ""):gsub("%s+$", "")
	local cmd, rest = input:match("^(%S*)%s*(.-)$")
	cmd = (cmd or ""):lower()
	local route = ns.state.route

	if cmd == "" then
		ns.UI:ToggleGuide()
	elseif cmd == "lista" or cmd == "list" then
		ns.UI:ToggleBrowser()
	elseif cmd == "sig" or cmd == "next" then
		if route then ns.Route:Step(route, 1) end
	elseif cmd == "ant" or cmd == "prev" then
		if route then ns.Route:Step(route, -1) end
	elseif cmd == "quitar" or cmd == "clear" then
		ns:ClearDungeon()
		ns:Print("Destino eliminado.")
	elseif cmd == "reiniciar" or cmd == "reset" then
		if route then ns.Route:Reset(route) end
	elseif cmd == "flecha" or cmd == "arrow" then
		Toggle("showArrow", "Flecha")
	elseif cmd == "mapa" or cmd == "map" then
		Toggle("showMap", "Ruta en el mapa")
	elseif cmd == "avisos" or cmd == "warnings" then
		Toggle("warnings", "Avisos de peligro")
	elseif cmd == "sonido" or cmd == "sound" then
		Toggle("sound", "Sonido de avisos")
	elseif cmd == "editor" then
		Toggle("editor", "Modo editor del mapa")
	elseif cmd == "peligro" or cmd == "danger" then
		ns.Route:AddSubzoneDanger(rest)
	elseif cmd == "waypoint" or cmd == "wp" then
		ns.Arrow:SetNativeWaypoint()
	elseif cmd == "decir" or cmd == "say" or cmd == "anunciar" then
		ns.Route:AnnounceToParty(route)
	elseif cmd == "opciones" or cmd == "options" or cmd == "config" then
		ns.UI:OpenOptions()
	elseif cmd == "botin" or cmd == "botín" or cmd == "loot" then
		ns.Loot:Toggle()
	elseif cmd == "deseos" or cmd == "wishlist" then
		ns.Loot:PrintWishlist()
	elseif cmd == "exportar" or cmd == "export" then
		ns.Share:ShowExport()
	elseif cmd == "importar" or cmd == "import" then
		ns.Share:ShowImport()
	elseif cmd == "debug" then
		ns.Journal:DebugDump()
	else
		for _, line in ipairs(HELP) do DEFAULT_CHAT_FRAME:AddMessage(line) end
	end
end

ns.Slash = Slash

---------------------------------------------------------------------------
-- Arranque dentro de Tempo Suite
---------------------------------------------------------------------------
TS:Listen("SUITE_LOADED", function()
	if not TS:IsActive("DG") then return end
	local db = TS:ModuleDB("dg")
	ns.db = CopyDefaults(defaults, db)
	ns.active = true
	for _, e in ipairs(GAME_EVENTS) do pcall(ev.RegisterEvent, ev, e) end
	_G.SLASH_TEMPOSUITEDG1 = "/dg"
	_G.SLASH_TEMPOSUITEDG2 = "/dungeonguide"
	_G.SLASH_TEMPOSUITEDG3 = "/mazmorras"
	SlashCmdList.TEMPOSUITEDG = Slash
	ns:Fire("DB_READY")
end, "CORE")

TS:Listen("SUITE_LOGIN", function()
	if not ns.active then return end
	if not TS:IsActive("DG") then
		-- el addon suelto se cargó después: se le deja el sitio
		ns.active = false
		ev:UnregisterAllEvents()
		return
	end
	ns:Fire("LOGIN")
end, "CORE")

-- Atajos de teclado (Bindings.xml)
_G.BINDING_HEADER_TEMPOSUITEDG = "Tempo Suite: Dungeon Guide"
_G.BINDING_NAME_TEMPOSUITE_DG_TOGGLE = "Abrir/cerrar la guía de mazmorras"
_G.BINDING_NAME_TEMPOSUITE_DG_NEXT = "Paso siguiente"
_G.BINDING_NAME_TEMPOSUITE_DG_PREV = "Paso anterior"
_G.BINDING_NAME_TEMPOSUITE_DG_SAY = "Anunciar el paso al grupo"
_G.BINDING_NAME_TEMPOSUITE_DG_LIST = "Lista de mazmorras"
_G.BINDING_NAME_TEMPOSUITE_DG_LOOT = "Botín de la mazmorra"
