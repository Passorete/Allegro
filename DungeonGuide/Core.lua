-- Allegro - módulo Dungeon Guide (guía de mazmorras) - Core
-- Base de datos guardada (AllegroDB.dg), bus de mensajes, detección de mazmorra y comandos.
-- Se desactiva solo si el addon suelto DungeonGuide también está cargado.

local _, TS = ...; local ns = TS.DG
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)

-- El módulo se registra al cargarse: solo existe en los clientes cuyo TOC lo incluye
TS.MODULES.DG = { key = "DG", title = "Dungeon Guide", standalone = "DungeonGuide", sv = "dg",
	svGlobals = { "DungeonGuideDB" } }
table.insert(TS.MODULE_ORDER, "DG")
TS.SUITE_DEFAULTS.modules.DG = true

ns.version = "0.4.0"
ns.active = false
-- 2.0.0: el idioma de Allegro (Opciones), no el del cliente: en inglés salvo con el juego en español
function ns.IsSpanish() return TS.lang == "es" end

---------------------------------------------------------------------------
-- Utilidades
---------------------------------------------------------------------------
local PREFIX = "|cff66ccffDungeonGuide|r: "

function ns:Print(msg, ...)
	if select("#", ...) > 0 then msg = msg:format(...) end
	DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. tostring(msg))
end

-- Valores secretos (Forever y Midnight, en combate e instancias): no se pueden comparar, operar ni
-- pasar a texto. ns.Clean(v) devuelve v, o nil si es secreto; se usa con todo lo que viene del juego
-- sobre unidades, el registro de combate y los encuentros.
function ns.IsSecret(v) return TS.API.IsSecret(v) end
function ns.Clean(v) if TS.API.IsSecret(v) then return nil end return v end

-- Normaliza nombres para poder comparar "Rhahk'Zor" con "rhahkzor".
-- Respeta los bytes UTF-8 (>127) para que funcione con nombres en español.
function ns.Norm(s)
	if type(s) ~= "string" or ns.IsSecret(s) then return "" end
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
		if not ok then TS.ReportError("DG", err, msg) end
	end
end

---------------------------------------------------------------------------
-- Base de datos (SavedVariables)
---------------------------------------------------------------------------
local defaults = {
	profile = {
		showArrow = true,      -- flecha de navegación
		arrowOutside = false,  -- la flecha también fuera, hasta la entrada (si no, solo dentro de la mazmorra)
		gameMarker = true,     -- 1.1.2: dentro, sin posición, el marcador del juego en el siguiente punto del recorrido
		minimapPath = true,    -- camino a seguir en el minimapa (donde el juego da tu posición)
		locator = true,        -- 2.0.0: tu posición dentro de las mazmorras de Forever (Locator.lua)
		partyPos = true,       -- 2.0.0: tu grupo con Allegro en el mapa de ruta (y tu sitio para ellos)
		showMap = true,        -- ruta / jefes / peligros en el mapa
		warnings = true,       -- avisos de zona peligrosa
		sound = true,          -- sonido con los avisos
		miniGuide = true,      -- abrir la mini guía al entrar en una mazmorra
		autoOpen = true,       -- abrir la guía grande al entrar (si la mini guía está desactivada)
		autoMap = true,        -- y el mapa de ruta, si la mazmorra tiene plantas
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
	learned = {},  -- [id de mazmorra] = { c, x, y, t }: entrada guardada al entrar por la puerta
	instanceMaps = {}, -- [ID de instancia] = id de mazmorra (mazmorras nuevas sin ID conocido)
	npcNames = {}, -- [ID de PNJ] = nombre en el idioma del cliente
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

---------------------------------------------------------------------------
-- Última posición fuera de instancias: al entrar por un portal se guarda
-- como entrada exacta de las mazmorras que no la tienen en Data/Geo.lua.
---------------------------------------------------------------------------
local lastMove = 0
local function TrackOutdoor()
	if not ns.active or ns.state.inInstance then return end
	local n, w, _, map = ns.Nav:PlayerWorld()
	if not n then return end
	local now = GetTime()
	local speed = GetUnitSpeed and tonumber(ns.Clean((GetUnitSpeed("player"))))
	if speed and speed > 0 then lastMove = now end
	ns.lastOutdoor = { c = map, x = n, y = w, t = now, moving = (now - lastMove) < 4 }
end
ns.TrackOutdoor = TrackOutdoor

local function Dist(a, b) return math.sqrt((a.x - b.x) ^ 2 + (a.y - b.y) ^ 2) end

local function LearnEntrance(dungeon)
	local lo = ns.lastOutdoor
	if not (dungeon and dungeon.static and lo and lo.moving and GetTime() - lo.t < 15) then return end
	local geo = ns.Nav:GeoFor(dungeon)
	if geo and geo.entrances then return end -- ya es exacta
	-- Si hay entrada aproximada, solo se acepta una posición razonablemente cerca de ella
	local spec = dungeon.static.entrance
	if spec then
		local uiMap = ns.Nav:ResolveZone(spec)
		local c, n, w = ns.Nav:MapToWorld(uiMap, spec.x / 100, spec.y / 100)
		if n and (c ~= lo.c or Dist({ x = n, y = w }, lo) > 800) then return end
	end
	local old = ns.db.learned[dungeon.static.id]
	if old and old.c == lo.c and Dist(old, lo) < 15 then return end
	ns.Nav:Learn(dungeon, lo)
	ns:Print(Tr("Entrada de |cffffd100%s|r guardada: la flecha te llevará a la puerta exacta."), dungeon.name)
end
ns.LearnEntrance = LearnEntrance

-- Mazmorra de una instancia cuyo ID no está en los datos (las nuevas de Forever)
function ns:FindDungeonForInstance(name, mapID)
	local learned = mapID and ns.db.instanceMaps[mapID]
	local sd = learned and ns.StaticByID[learned]
	local n = ns.Norm(name)
	if not sd and n ~= "" then
		sd = ns.StaticByName[n]
		if not sd then
			for _, s in ipairs(ns.StaticDungeons) do
				for _, kw in ipairs(s.match or {}) do
					if n:find(ns.Norm(kw), 1, true) then sd = s break end
				end
				if sd then break end
			end
		end
	end
	-- Acabas de cruzar la puerta de una mazmorra cercana sin ID conocido
	local lo = ns.lastOutdoor
	if not sd and lo and GetTime() - lo.t < 20 then
		local bestD
		for _, d in ipairs(ns:GetCatalog()) do
			if d.static and not d.mapID then
				for _, e in ipairs(ns.Nav:Entrances(d)) do
					if e.c == lo.c then
						local dd = Dist(e, lo)
						if dd < 400 and (not bestD or dd < bestD) then sd, bestD = d.static, dd end
					end
				end
			end
		end
	end
	if not sd then return nil end
	for _, d in ipairs(ns:GetCatalog()) do
		if d.static == sd then
			if mapID and d.mapID ~= mapID and not (sd.mapIDs and sd.mapIDs[1]) then
				ns.db.instanceMaps[mapID] = sd.id
				ns:RegisterDungeonMap(d, mapID)
			end
			return d
		end
	end
end

-- Registro de combate solo dentro de una mazmorra con jefes conocidos por ID
local function UpdateCombatLog()
	local st = ns.state
	local want = st.inInstance and st.route and st.route.npcSet and ns:IsInsideSelected()
	if want and not ns.cleu then
		ns.cleu = pcall(ns.eventFrame.RegisterEvent, ns.eventFrame, "COMBAT_LOG_EVENT_UNFILTERED")
	elseif not want and ns.cleu then
		pcall(ns.eventFrame.UnregisterEvent, ns.eventFrame, "COMBAT_LOG_EVENT_UNFILTERED")
		ns.cleu = nil
	end
end
ns.UpdateCombatLog = UpdateCombatLog

local function UpdateInstanceState()
	local name, instanceType, _, _, _, _, _, instanceMapID = GetInstanceInfo()
	local st = ns.state
	local wasInside = st.inInstance and st.instanceMapID
	st.inInstance = (instanceType == "party" or instanceType == "raid")
	st.instanceMapID = st.inInstance and instanceMapID or nil

	if st.inInstance then
		local dungeon = ns:GetDungeonByMapID(instanceMapID) or ns:FindDungeonForInstance(name, instanceMapID)
			or ns:CreateAdHocDungeon(name, instanceMapID)
		if not wasInside then LearnEntrance(dungeon) end
		if st.dungeon ~= dungeon or not st.route then
			ns:SelectDungeon(dungeon)
		elseif wasInside ~= instanceMapID then
			-- Ya estaba elegida desde fuera: al entrar, arrancar cronómetro y avisos
			ns:Fire("ROUTE_CHANGED", st.route)
		end
		ns.Route:AutoSelectWing(st.route)
		if wasInside ~= instanceMapID then
			-- Al entrar: la mini guía (o, sin ella, la ventana grande) y el mapa de ruta
			if ns.db.profile.miniGuide then
				ns.MiniGuide:Show(true)
			elseif ns.db.profile.autoOpen then
				ns.UI:ShowGuide()
			end
			-- 1.1.1: el mapa de ruta sale siempre en su ventana suelta, aparte de la mini guía y de la
			-- ventana única (que no se abre por esto), haya o no ventana única
			if ns.db.profile.autoMap and st.route and (st.route.map or st.route.geoWing) then
				ns.RouteMap:OpenOnEnter()
			end
		end
	elseif wasInside then
		-- Al salir: se cierra el mapa de ruta que se abrió solo al entrar
		ns.RouteMap:CloseAutoOpened()
	end
	if not st.inInstance and not st.dungeon and ns.db.target then
		-- Recuperar el destino tras /reload o al volver a conectar
		local d = ns:GetDungeonByKey(ns.db.target)
		if d then ns:SelectDungeon(d) end
	end
	ns:Fire("INSTANCE_STATE", st.inInstance)
	UpdateCombatLog()
end

---------------------------------------------------------------------------
-- Eventos
---------------------------------------------------------------------------
local ev = CreateFrame("Frame")
ns.eventFrame = ev

local GAME_EVENTS = { "PLAYER_ENTERING_WORLD", "ZONE_CHANGED_NEW_AREA", "ZONE_CHANGED_INDOORS", "ZONE_CHANGED",
	"ENCOUNTER_END", "BOSS_KILL", "PLAYER_REGEN_ENABLED", "EJ_LOOT_DATA_RECIEVED", "PLAYER_TARGET_CHANGED",
	"PLAYER_LEAVING_WORLD", "ENCOUNTER_START", "CHAT_MSG_SYSTEM", "UPDATE_MOUSEOVER_UNIT", "NAME_PLATE_UNIT_ADDED" }

---------------------------------------------------------------------------
-- 1.1.1: la guía empieza de cero cuando la instancia se reinicia
--   * a mano: el juego avisa en el chat ("<mazmorra> se ha reiniciado.")
--   * sola o por otro jugador: cada copia de la instancia tiene su número, que va dentro del GUID
--     de sus PNJ ("Creature-0-servidor-mapa-copia-PNJ-..."): si cambia, es otra instancia
--   * un jefe ya marcado como muerto vuelve a empezar su combate
---------------------------------------------------------------------------
local function NewRun(why)
	local route = ns.state.route
	if not route then return end
	local any = route.current > 1
	for _ in pairs(route.done or {}) do any = true break end
	ns.Route:ResetRun(route, true)
	if any then ns:Print(Tr("%s: la guía de |cffffd100%s|r empieza de cero."), why, route.dungeon.name) end
end

local function InstanceCopy(guid)
	guid = ns.Clean(guid)
	if type(guid) ~= "string" then return end
	local kind, _, _, mapID, copy = strsplit("-", guid)
	if kind == "Creature" or kind == "Vehicle" or kind == "GameObject" then return tonumber(mapID), tonumber(copy) end
end

local function NoteInstanceCopy(guid)
	local st = ns.state
	if not (st.route and ns:IsInsideSelected()) then return end
	local mapID, copy = InstanceCopy(guid)
	if not copy or copy == 0 or mapID ~= st.instanceMapID then return end
	local key = st.route.dungeon.key
	local p = ns.db.progress[key]
	if p and p.zone == copy then return end
	if p and p.zone then NewRun(Tr("Instancia nueva")) end
	ns.Route:Save(st.route)
	ns.db.progress[key].zone = copy
end
ns.NoteInstanceCopy = NoteInstanceCopy

-- "%s has been reset." -> patrón que captura el nombre
local resetPattern
local function ResetPattern()
	if resetPattern == nil then
		local fmt = type(_G.INSTANCE_RESET_SUCCESS) == "string" and _G.INSTANCE_RESET_SUCCESS or "%s has been reset."
		resetPattern = "^" .. fmt:gsub("([%^%$%(%)%.%[%]%*%+%-%?])", "%%%1"):gsub("%%s", "(.+)") .. "$"
	end
	return resetPattern
end

local function OnSystemMessage(msg)
	msg = ns.Clean(msg)
	if type(msg) ~= "string" then return end
	local name = msg:match(ResetPattern())
	if not name then return end
	local n = ns.Norm(name)
	-- el progreso guardado de esa mazmorra, aunque no sea la elegida
	for _, d in ipairs(ns:GetCatalog()) do
		local hit = ns.Norm(d.name) == n
		for _, other in ipairs(d.static and d.static.names or {}) do hit = hit or ns.Norm(other) == n end
		if hit then
			if ns.state.route and ns.state.route.dungeon == d then
				NewRun(Tr("Instancia reiniciada"))
			else
				ns.db.progress[d.key] = nil
			end
		end
	end
end

-- ENCOUNTER_END y BOSS_KILL llegan los dos al matar un jefe: avisar una sola vez.
local lastKill = {}
local function BossDefeated(encounterID, name, npcID)
	local key = npcID or encounterID or ns.Norm(name)
	if not key or key == "" then return end
	local now = GetTime()
	if lastKill[key] and now - lastKill[key] < 15 then return end
	lastKill[key] = now
	ns:Fire("BOSS_DEFEATED", encounterID, name, npcID)
end

-- Muerte de un PNJ que es jefe de la ruta (por su ID: funciona en cualquier idioma)
local function OnCombatLog()
	if not CombatLogGetCurrentEventInfo then return end
	local _, sub, _, _, _, _, _, destGUID, destName = CombatLogGetCurrentEventInfo()
	sub, destGUID, destName = ns.Clean(sub), ns.Clean(destGUID), ns.Clean(destName)
	if sub ~= "UNIT_DIED" then return end
	local route = ns.state.route
	NoteInstanceCopy(destGUID)
	local npcID = ns.NpcID(destGUID)
	if npcID and route and route.npcSet and route.npcSet[npcID] then
		BossDefeated(nil, destName, npcID)
	end
end

-- Al seleccionar a un jefe de la ruta se aprende su nombre en tu idioma
local function OnTarget()
	NoteInstanceCopy(UnitGUID and UnitGUID("target"))
	local route = ns.state.route
	if not (route and route.npcSet) then return end
	local npcID = ns.NpcID(UnitGUID and ns.Clean(UnitGUID("target")))
	if npcID and route.npcSet[npcID] and not ns.db.npcNames[npcID] then
		ns:RememberNpcName(npcID, ns.Clean((UnitName("target"))))
		ns.Route:UpdateNames(route)
	end
end

ev:SetScript("OnEvent", TS.GuardScript("DG", "eventos", function(_, event, ...)
	if not ns.active then
		return
	elseif event == "PLAYER_ENTERING_WORLD" or event == "ZONE_CHANGED_NEW_AREA" then
		UpdateInstanceState()
	elseif event == "ZONE_CHANGED_INDOORS" or event == "ZONE_CHANGED" then
		ns:Fire("SUBZONE_CHANGED", GetSubZoneText())
		if ns.state.route then ns.Route:AutoSelectWing(ns.state.route) end
	elseif event == "COMBAT_LOG_EVENT_UNFILTERED" then
		OnCombatLog()
	elseif event == "PLAYER_TARGET_CHANGED" then
		OnTarget()
	elseif event == "ENCOUNTER_END" then
		-- encounterID, encounterName, difficultyID, groupSize, success
		local encounterID, encounterName, _, _, success = ...
		encounterID, encounterName, success = ns.Clean(encounterID), ns.Clean(encounterName), ns.Clean(success)
		if success == 1 or success == true then
			BossDefeated(encounterID, encounterName)
		end
	elseif event == "ENCOUNTER_START" then
		local encounterID, encounterName = ...
		encounterID, encounterName = ns.Clean(encounterID), ns.Clean(encounterName)
		if ns:IsInsideSelected() and ns.Route:IsDoneBoss(ns.state.route, encounterID, encounterName) then
			NewRun(Tr("El jefe vuelve a estar vivo"))
		end
	elseif event == "CHAT_MSG_SYSTEM" then
		OnSystemMessage(...)
	elseif event == "UPDATE_MOUSEOVER_UNIT" then
		NoteInstanceCopy(UnitGUID and UnitGUID("mouseover"))
	elseif event == "NAME_PLATE_UNIT_ADDED" then
		local unit = ...
		if type(unit) == "string" and UnitGUID then NoteInstanceCopy(UnitGUID(unit)) end
	elseif event == "BOSS_KILL" then
		local encounterID, encounterName = ...
		BossDefeated(ns.Clean(encounterID), ns.Clean(encounterName))
	elseif event == "PLAYER_LEAVING_WORLD" then
		-- Justo antes de la pantalla de carga: dónde estabas (puerta del ala usada)
		TrackOutdoor()
	elseif event == "PLAYER_REGEN_ENABLED" then
		ns:Fire("COMBAT_ENDED")
	elseif event == "EJ_LOOT_DATA_RECIEVED" then
		ns:Fire("EJ_LOOT", ...)
	end
end, 1000000))

---------------------------------------------------------------------------
-- Comandos
---------------------------------------------------------------------------
-- 2.0.0: los comandos van en inglés (los de español siguen funcionando); la ayuda se enseña en el idioma de Allegro
local HELP = {
	"|cffffd100/dg|r - abre/cierra la guía",
	"|cffffd100/dg list|r - lista de mazmorras (elige destino y aparece la flecha)",
	"|cffffd100/dg next|r / |cffffd100/dg prev|r - paso siguiente / anterior",
	"|cffffd100/dg reset|r - reinicia el progreso de la mazmorra",
	"|cffffd100/dg clear|r - quita el destino actual (oculta la flecha)",
	"|cffffd100/dg arrow|r - muestra/oculta la flecha",
	"|cffffd100/dg minimap|r - muestra/oculta el camino en el minimapa",
	"|cffffd100/dg map|r - muestra/oculta la ruta en el mapa",
	"|cffffd100/dg warnings|r - activa/desactiva avisos de peligro · |cffffd100/dg sound|r - su sonido",
	"|cffffd100/dg danger <texto>|r - guarda un aviso para la subzona en la que estás",
	"|cffffd100/dg editor|r - modo editor del mapa (Ctrl+clic: peligro, Alt+clic: punto de ruta,",
	"      Ctrl+Mayús+clic: colocar jefe actual, Ctrl+clic derecho: borrar marca)",
	"|cffffd100/dg waypoint|r - pone el waypoint nativo de Blizzard en la entrada",
	"|cffffd100/dg route|r - mapa de la ruta dentro de la mazmorra (camino e indicaciones)",
	"|cffffd100/dg mini|r - mini guía: el jefe que toca, el consejo, el peligro y hacia dónde queda desde tu sala",
	"|cffffd100/dg suggest|r [nivel] - mazmorras para tu nivel · |cffffd100/dg go|r - elige la primera y abre su mapa",
	"|cffffd100/dg pos|r - qué posición da el juego aquí (para ver si la flecha puede seguirte dentro)",
	"|cffffd100/dg locator|r - activa/desactiva tu posición en tiempo real dentro de las mazmorras (WoW Forever)",
	"|cffffd100/dg entrance|r - guarda tu posición como entrada de la mazmorra elegida (|cffffd100/dg entrance forget|r la olvida)",
	"|cffffd100/dg say|r - anuncia el paso actual y sus avisos al grupo",
	"|cffffd100/dg loot|r - ventana de botín (clic en un objeto: lista de deseos)",
	"|cffffd100/dg wishlist|r - muestra tu lista de deseos",
	"|cffffd100/dg export|r / |cffffd100/dg import|r - comparte tus marcas del mapa con otros jugadores",
	"|cffffd100/dg options|r - abre el panel de opciones",
	"|cff999999Los nombres en español (lista, sig, ruta, botin...) también valen.|r",
}

local function Toggle(key, label)
	ns.db.profile[key] = not ns.db.profile[key]
	ns:Print("%s: %s", label, ns.db.profile[key] and Tr("|cff00ff00activado|r") or Tr("|cffff4040desactivado|r"))
	ns:Fire("SETTINGS_CHANGED", key)
end

local function Slash(input)
	input = (input or ""):gsub("^%s+", ""):gsub("%s+$", "")
	local cmd, rest = input:match("^(%S*)%s*(.-)$")
	cmd = (cmd or ""):lower()
	local route = ns.state.route

	if cmd == "" then
		ns.UI:ToggleGuide()
	elseif cmd == "sugerir" or cmd == "suggest" or cmd == "nivel" then
		local list = ns:SuggestDungeons(tonumber(rest), 5)
		if #list == 0 then ns:Print(Tr("No hay mazmorras para tu nivel en la lista.")) return end
		ns:Print(Tr("Mazmorras para tu nivel:"))
		for i, e in ipairs(list) do
			local d = e.dungeon
			ns:Print(Tr("  %d. |cffffd100%s|r (nivel %d-%d)%s"), i, d.name, d.minLevel, d.maxLevel or d.minLevel,
				e.dist and (Tr(" · entrada a ") .. ns.Nav.FormatDist(e.dist)) or "")
		end
		ns:Print(Tr("|cffffd100/dg go|r para elegir la primera (flecha y mapa de ruta)."))
	elseif cmd == "ir" or cmd == "go" then
		local e = ns:SuggestDungeons(nil, 1)[1]
		if not e then ns:Print(Tr("No hay mazmorras para tu nivel en la lista.")) return end
		ns:SelectDungeon(e.dungeon)
		ns.RouteMap:Show()
		ns:Print(Tr("Destino: |cffffd100%s|r."), e.dungeon.name)
	elseif cmd == "mini" then
		ns.MiniGuide:Toggle()
	elseif cmd == "lista" or cmd == "list" then
		ns.UI:ToggleBrowser()
	elseif cmd == "sig" or cmd == "next" then
		if route then ns.Route:Step(route, 1) end
	elseif cmd == "ant" or cmd == "prev" then
		if route then ns.Route:Step(route, -1) end
	elseif cmd == "quitar" or cmd == "clear" then
		ns:ClearDungeon()
		ns:Print(Tr("Destino eliminado."))
	elseif cmd == "reiniciar" or cmd == "reset" then
		if route then ns.Route:Reset(route) end
	elseif cmd == "flecha" or cmd == "arrow" then
		Toggle("showArrow", Tr("Flecha"))
	elseif cmd == "minimapa" or cmd == "minimap" then
		Toggle("minimapPath", Tr("Camino en el minimapa"))
	elseif cmd == "localizador" or cmd == "locator" or cmd == "posicion-viva" then
		if not ns.Locator then ns:Print(Tr("El localizador solo funciona en WoW Forever.")) return end
		Toggle("locator", Tr("Tu posición dentro de las mazmorras"))
		if ns.db.profile.locator and ns.Locator:Blocked() then ns:Print(ns.Locator:Describe()) end
	elseif cmd == "mapa" or cmd == "map" then
		Toggle("showMap", Tr("Ruta en el mapa"))
	elseif cmd == "avisos" or cmd == "warnings" then
		Toggle("warnings", Tr("Avisos de peligro"))
	elseif cmd == "sonido" or cmd == "sound" then
		Toggle("sound", Tr("Sonido de avisos"))
	elseif cmd == "editor" then
		Toggle("editor", Tr("Modo editor del mapa"))
	elseif cmd == "peligro" or cmd == "danger" then
		ns.Route:AddSubzoneDanger(rest)
	elseif cmd == "waypoint" or cmd == "wp" then
		ns.Arrow:SetNativeWaypoint()
	elseif cmd == "ruta" or cmd == "route" then
		ns.RouteMap:Toggle()
	elseif cmd == "entrada" or cmd == "entrance" then
		local d = ns.state.dungeon
		if not d then ns:Print(Tr("Elige antes una mazmorra (/dg list).")) return end
		if rest == "forget" or rest == "clear" or rest == "borrar" or rest == "olvidar" then
			ns.Nav:Forget(d)
			ns:Print(Tr("Entrada guardada de %s olvidada."), d.name)
		else
			local n, w, _, map = ns.Nav:PlayerWorld()
			if not n or ns.state.inInstance then ns:Print(Tr("Tienes que estar fuera, delante de la entrada.")) return end
			ns.Nav:Learn(d, { c = map, x = n, y = w })
			ns:Print(Tr("Entrada de %s guardada aquí."), d.name)
		end
		ns:Fire("SETTINGS_CHANGED", "entrance")
	elseif cmd == "pos" or cmd == "posicion" or cmd == "posición" then
		ns.Nav:PrintPosition()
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
		for _, line in ipairs(HELP) do DEFAULT_CHAT_FRAME:AddMessage(Tr(line)) end
	end
end

ns.Slash = Slash

ns:On("ROUTE_CHANGED", function() UpdateCombatLog() end)

---------------------------------------------------------------------------
-- Arranque dentro de Allegro
---------------------------------------------------------------------------
TS:Listen("SUITE_LOADED", function()
	if not TS:IsActive("DG") then return end
	local db = TS:ModuleDB("dg")
	ns.db = CopyDefaults(defaults, db)
	ns.active = true
	for _, e in ipairs(GAME_EVENTS) do pcall(ev.RegisterEvent, ev, e) end
	if C_Timer and C_Timer.NewTicker then C_Timer.NewTicker(1, TS.GuardScript("DG", "entrada", TrackOutdoor)) end
	_G.SLASH_ALLEGRODG1 = "/dg"
	_G.SLASH_ALLEGRODG2 = "/dungeonguide"
	_G.SLASH_ALLEGRODG3 = "/mazmorras"
	SlashCmdList.ALLEGRODG = Slash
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

-- Atajos de teclado (Bindings.xml): se vuelven a poner cuando se sabe el idioma de Allegro
local function Bindings()
	_G.BINDING_HEADER_ALLEGRODG = "Allegro: Dungeon Guide"
	_G.BINDING_NAME_ALLEGRO_DG_TOGGLE = Tr("Abrir/cerrar la guía de mazmorras")
	_G.BINDING_NAME_ALLEGRO_DG_NEXT = Tr("Paso siguiente")
	_G.BINDING_NAME_ALLEGRO_DG_PREV = Tr("Paso anterior")
	_G.BINDING_NAME_ALLEGRO_DG_SAY = Tr("Anunciar el paso al grupo")
	_G.BINDING_NAME_ALLEGRO_DG_LIST = Tr("Lista de mazmorras")
	_G.BINDING_NAME_ALLEGRO_DG_LOOT = Tr("Botín de la mazmorra")
	_G.BINDING_NAME_ALLEGRO_DG_MAP = Tr("Mapa de ruta de la mazmorra")
	_G.BINDING_NAME_ALLEGRO_DG_MINI = Tr("Mini guía de la mazmorra")
end
Bindings()
TS:Listen("SUITE_LOADED", Bindings, "CORE")
