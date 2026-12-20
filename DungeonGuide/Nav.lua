-- DungeonGuide - Navegación con coordenadas del mundo
--
-- Forever y Classic no tienen Diario de encuentros: no hay entradas en el mapa
-- ni posiciones de los jefes. Aquí se juntan las fuentes que sí hay:
--   * Data/Geo.lua: entrada exacta de cada mazmorra clásica, ruta calculada
--     dentro de cada ala e ID de PNJ de cada jefe.
--   * Entradas aprendidas: al entrar por la puerta se guarda dónde estabas.
--   * Entradas aproximadas (zona + coordenadas) de Data/Dungeons.lua.
--   * El Diario de encuentros, si el cliente lo tiene (Retail).
-- Coordenadas del mundo como las de UnitPosition(): 1º hacia el norte,
-- 2º hacia el oeste, en yardas (el cliente en español las muestra como "m").

local _, TS = ...; local ns = TS.DG
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local Try, Norm = ns.Try, ns.Norm

local Nav = {}
ns.Nav = Nav

local TWO_PI = math.pi * 2
local DIRS = { "norte", "noreste", "este", "sureste", "sur", "suroeste", "oeste", "noroeste" }
local SHORT = { "N", "NE", "E", "SE", "S", "SO", "O", "NO" }
-- 2.0.0: en inglés
local DIRS_EN = { "north", "northeast", "east", "southeast", "south", "southwest", "west", "northwest" }
local SHORT_EN = { "N", "NE", "E", "SE", "S", "SW", "W", "NW" }
local function Dirs() return TS.lang == "en" and DIRS_EN or DIRS end
local function Short() return TS.lang == "en" and SHORT_EN or SHORT end
Nav.CONTINENTS = { [0] = "los Reinos del Este", [1] = "Kalimdor" }

local function sqrt2(a, b) return math.sqrt(a * a + b * b) end

---------------------------------------------------------------------------
-- Utilidades
---------------------------------------------------------------------------
function Nav:GeoFor(dungeon)
	local sd = dungeon and dungeon.static
	return sd and ns.Geo and ns.Geo[sd.id] or nil
end

-- Posición que da el juego (UnitPosition): norte, oeste, altura, mapa (nil si la oculta)
function Nav:GameWorld()
	if type(UnitPosition) ~= "function" then return nil end
	local n, w, z, map = Try(UnitPosition, "player")
	n, w, z, map = ns.Clean(n), ns.Clean(w), ns.Clean(z), ns.Clean(map)
	if type(n) == "number" and type(w) == "number" then return n, w, z or 0, map end
end

-- 2.0.0: rumbo por cómo cambia tu posición (dentro el juego no dice hacia dónde miras)
local heading = { n = nil, w = nil, b = nil, at = 0, seen = -100 }
local function TrackHeading(n, w)
	local now = GetTime and GetTime() or 0
	heading.seen = now
	if heading.n then
		local dN, dW = n - heading.n, w - heading.w
		if dN * dN + dW * dW >= 4 then
			heading.b, heading.at = math.atan2(dW, dN) % (math.pi * 2), now
			heading.n, heading.w = n, w
		end
	else
		heading.n, heading.w = n, w
	end
end

-- Tu posición en el mundo: norte, oeste, altura, mapa, de dónde sale ("UnitPosition" o "localizador") y si
-- es tu último sitio conocido (old: en combate o sin medir desde que te moviste). Dentro de las mazmorras,
-- donde el juego la oculta, la calcula el localizador (Locator.lua). Sin allowOld, solo la de ahora.
function Nav:PlayerWorld(allowOld)
	local n, w, z, map = self:GameWorld()
	if n then return n, w, z, map, "UnitPosition", false end
	local L = ns.Locator
	if not L then return nil end
	local ln, lw, lz, inst, _, old = L:Get()
	if not ln or (old and not allowOld) then return nil end
	if not old then TrackHeading(ln, lw) end
	return ln, lw, lz, inst, "localizador", old
end

-- Rumbo de un desplazamiento: radianes en sentido antihorario desde el norte (como GetPlayerFacing)
function Nav.Bearing(dN, dW) return math.atan2(dW, dN) % TWO_PI end

---------------------------------------------------------------------------
-- 1.1.2: tu posición dentro de la mazmorra, si el juego la da. TomTom y OpenMap no tienen ningún
-- truco: leen UnitPosition y C_Map.GetPlayerMapPosition (con GetBestMapForUnit) como cualquier
-- addon, y donde el juego las da (como en Bastión Krol'dok) enseñan tus coordenadas. Aquí se
-- prueban las dos y se pasan a la planta del mapa de ruta con la misma cuenta que sus dibujos.
---------------------------------------------------------------------------
local function Num(v)
	v = ns.Clean(v)
	return type(v) == "number" and v == v and v or nil
end

-- Tu posición en el mapa del juego: uiMap, x, y (0-1), o nil
function Nav:PlayerMapPos()
	if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition) then return nil end
	local uiMap = Num(Try(C_Map.GetBestMapForUnit, "player"))
	if not uiMap then return nil end
	local pos = Try(C_Map.GetPlayerMapPosition, uiMap, "player")
	if type(pos) ~= "table" or not pos.GetXY then return nil, nil, nil, uiMap end
	local ok, x, y = pcall(pos.GetXY, pos)
	x, y = ok and Num(x), ok and Num(y)
	if not (x and y) or (x == 0 and y == 0) then return nil, nil, nil, uiMap end
	return uiMap, x, y
end

-- Planta y punto (u, v) de unas coordenadas del mundo: la planta de la mazmorra en la que caen,
-- la más cercana al recorrido dibujado si caen en varias
function Nav.WorldToFloor(fl, n, w)
	local info = Nav.FloorInfo(fl)
	local f = info and info.f
	if f then return f[1] * n + f[2] * w + f[3], f[4] * n + f[5] * w + f[6] end
	local r = info and info.w
	if not r or r[3] == r[1] or r[4] == r[2] then return nil end
	return (r[4] - w) / (r[4] - r[2]), (r[3] - n) / (r[3] - r[1])
end

-- Al revés: punto (u, v) de una planta -> coordenadas del mundo (norte, oeste)
function Nav.FloorToWorld(fl, u, v)
	local info = Nav.FloorInfo(fl)
	local f = info and info.f
	if f then
		local det = f[1] * f[5] - f[2] * f[4]
		if det == 0 then return nil end
		local du, dv = u - f[3], v - f[6]
		return (f[5] * du - f[2] * dv) / det, (f[1] * dv - f[4] * du) / det
	end
	local r = info and info.w
	if not r then return nil end
	return r[3] - v * (r[3] - r[1]), r[4] - u * (r[4] - r[2])
end

local ART_W0, ART_H0 = 1002, 668
local function NearPath(md, fl, u, v)
	local best
	for _, path in ipairs(md.paths or {}) do
		if path.fl == fl and path.p then
			local p = path.p
			for i = 1, #p - 1, 2 do
				local d = sqrt2((p[i] - u) * ART_W0, (p[i + 1] - v) * ART_H0)
				if not best or d < best then best = d end
			end
		end
	end
	return best
end

local function FloorFor(md, n, w, prefer)
	local bestFl, bestU, bestV, bestScore
	for _, fl in ipairs(md.floors or {}) do
		local u, v = Nav.WorldToFloor(fl, n, w)
		if u and u >= -0.02 and u <= 1.02 and v >= -0.02 and v <= 1.02 then
			-- puntos de pantalla del dibujo hasta el recorrido; la planta que da el juego gana
			local score = NearPath(md, fl, u, v) or 500
			if fl == prefer then score = score - 1000 end
			if not bestScore or score < bestScore then bestFl, bestU, bestV, bestScore = fl, u, v, score end
		end
	end
	return bestFl, bestU, bestV
end

Nav.FloorFor = FloorFor

-- Coordenadas del mundo por la vía que funcione: n, w, de dónde salen, planta que da el juego.
-- No se exige que el continente sea la instancia: Bastión Krol'dok, por ejemplo, está en las mismas
-- coordenadas que los Reinos del Este y el juego te pone en el mapa de Riverglades (2548). Lo que
-- vale es que el punto caiga dentro de una planta del mapa de ruta (FloorFor).
local function LiveWorld(md)
	local n, w, _, _, src, old = Nav:PlayerWorld(true)
	if n and not (n == 0 and w == 0) then
		local fl = FloorFor(md, n, w)
		if fl then return n, w, src, nil, old end
	end
	local uiMap, x, y = Nav:PlayerMapPos()
	if uiMap then
		local _, mn, mw = Nav:MapToWorld(uiMap, x, y)
		if mn then return mn, mw, Tr("mapa ") .. uiMap, uiMap end
	end
end

local live = { at = -1 }

-- Tu sitio en el mapa de ruta: { fl, u, v, n, w, src, old } o nil si no se sabe. old: tu último sitio conocido
-- (el localizador en combate o sin medir desde que te moviste): el mapa lo pinta tenue y la flecha no lo usa.
function Nav:PlayerFloor(md)
	if not md or not md.floors then return nil end
	local now = GetTime and GetTime() or 0
	if live.md == md and now - live.at < 0.1 then return live.pos end
	live.md, live.at, live.pos = md, now, nil
	local n, w, src, uiMap, old = LiveWorld(md)
	if not n then return nil end
	local fl, u, v = FloorFor(md, n, w, uiMap)
	if not fl then return nil end
	if not old then TrackHeading(n, w) end
	live.pos = { fl = fl, u = u, v = v, n = n, w = w, src = src, old = old or false }
	return live.pos
end

-- Rumbo de tu último paso (al andar), o nil si hace rato que no te mueves con posición
function Nav:MoveHeading()
	local now = GetTime and GetTime() or 0
	-- solo mientras se sabe tu posición (sin ella, el rumbo viejo engañaría)
	if heading.b and now - heading.seen < 2 and now - heading.at < 30 then return heading.b end
end

-- Hacia dónde miras: lo que dice el juego (GetPlayerFacing); dentro, donde lo oculta, hacia donde mira la cámara
-- según el localizador (2.0.0) y, sin eso, hacia donde vas
function Nav:Facing()
	local f = GetPlayerFacing and ns.Clean(Try(GetPlayerFacing))
	if type(f) == "number" then return f end
	local L = ns.Locator
	f = L and L:ViewFacing()
	if f then return f end
	return self:MoveHeading()
end
-- /dg pos: lo que da cada vía, para saber si en una mazmorra la flecha puede seguirte
local function Show(v)
	if v == nil then return "|cff999999nada|r" end
	if ns.IsSecret(v) then return "|cffff6060oculto|r" end
	if type(v) == "number" then return ("%.2f"):format(v) end
	return tostring(v)
end
function Nav:PrintPosition()
	local P = function(...) ns:Print(...) end
	local inst = select(8, Try(GetInstanceInfo))
	P(Tr("Instancia: %s · mapa del juego: %s"), Show(ns.Clean(inst)), Show(C_Map and C_Map.GetBestMapForUnit and Try(C_Map.GetBestMapForUnit, "player")))
	if type(UnitPosition) == "function" then
		local a, b, c, d = Try(UnitPosition, "player")
		P(Tr("UnitPosition: %s, %s (mapa %s)"), Show(a), Show(b), Show(d))
	end
	local uiMap, x, y = self:PlayerMapPos()
	if uiMap then
		local info = Try(C_Map.GetMapInfo, uiMap)
		local cont, n, w = self:MapToWorld(uiMap, x, y)
		P(Tr("Mapa %d (%s): %.1f, %.1f · mundo %s: %s, %s"), uiMap, info and info.name or "?", x * 100, y * 100, Show(cont), Show(n), Show(w))
	else
		P(Tr("Coordenadas en el mapa del juego: |cff999999nada|r"))
	end
	P(Tr("Hacia dónde miras: %s"), Show(GetPlayerFacing and ns.Clean(Try(GetPlayerFacing))))
	if ns.Locator and ns.state and ns.state.inInstance then P(ns.Locator:Describe()) end
	local route = ns.state and ns.state.route
	local md = route and route.map
	if md then
		live.at = -1
		local me = self:PlayerFloor(md)
		if me then
			P(Tr("|cff00ff00En el mapa de ruta:|r %s, %.0f%% · %.0f%% (por %s)%s"), Nav.FloorName(me.fl), me.u * 100, me.v * 100, me.src,
				me.old and Tr(": tu último sitio (en pausa).") or Tr(": la flecha te sigue."))
		elseif ns.Locator and ns.Locator:Running() then
			P(Tr("El localizador está midiendo: en un momento sales en el mapa de ruta."))
		else
			P(Tr("|cffff9933Sin posición para el addon:|r la flecha va por lo que andas desde el último jefe."))
			local shown = ns.RouteMap and ns.RouteMap.EngineDotShown and ns.RouteMap:EngineDotShown()
			P(shown and Tr("El mapa de ruta enseña tu flecha dibujada por el propio juego.")
				or Tr("Abre el mapa de ruta: si el juego lo permite, te pinta ahí con su propia flecha."))
			-- sonda: el marcador del juego en el siguiente jefe
			local step = ns.Arrow and ns.Arrow.NextMapBoss and ns.Arrow.NextMapBoss(route)
			local sp = step and step.mapStop
			local bn, bw = sp and Nav.FloorToWorld(sp.fl, sp.x, sp.y)
			if bn then
				local r = Nav.Beacon:Probe(bn, bw)
				if not r.set then
					P(Tr("Marcador del juego: |cffff6060no se puede poner|r en el mapa %s."), Show(r.map))
				elseif r.dist then
					P(Tr("|cff00ff00Marcador del juego:|r se pone (mapa %d) y da la distancia: %s m hasta %s. La flecha puede saber si te acercas."),
						r.map, Show(r.dist), step.bossName or Tr("el jefe"))
				else
					P(Tr("Marcador del juego: se pone (mapa %d), distancia %s."), r.map, r.secret and Tr("|cffff6060oculta|r") or Tr("|cff999999nada|r"))
				end
			end
		end
	end
end

---------------------------------------------------------------------------
-- 1.1.2: el marcador del juego como sonda. Dentro de Krol'dok ningún addon puede leer tu posición,
-- pero el juego sí sabe dónde estás (te pinta en el mapa y el minimapa). Si se pone el marcador del
-- propio juego (el punto de ruta de Blizzard, el rombo que sale en pantalla) en un punto conocido del
-- recorrido, el juego te enseña hacia dónde queda de verdad y, si lo deja leer, a cuántos metros está
-- (C_Navigation.GetDistance). Con esa distancia la flecha sabe por dónde vas del camino y si te
-- acercas o te alejas. Tu propio marcador se guarda y vuelve a su sitio al salir.
---------------------------------------------------------------------------
local Beacon = { saved = nil, owned = false }
Nav.Beacon = Beacon

local function CanSetOn(uiMap)
	return uiMap and C_Map and C_Map.CanSetUserWaypointOnMap and Try(C_Map.CanSetUserWaypointOnMap, uiMap) and true or false
end

-- Mapa del juego y punto (0-1) en el que se puede poner el marcador para unas coordenadas del mundo
function Beacon.MapPoint(n, w)
	local uiMap = Num(Try(C_Map.GetBestMapForUnit, "player"))
	if not uiMap then return nil end
	local cont = Nav:MapToWorld(uiMap, 0.5, 0.5)
	if cont == nil then return nil end
	local x, y = Nav:WorldToMap(uiMap, cont, n, w)
	if not x then return nil end
	if CanSetOn(uiMap) then return uiMap, x, y end
	-- en el continente no siempre se puede: la zona de debajo (Riverglades para Krol'dok)
	local info = C_Map.GetMapInfoAtPosition and Try(C_Map.GetMapInfoAtPosition, uiMap, x, y)
	local child = info and Num(info.mapID)
	if child and child ~= uiMap and CanSetOn(child) then
		local cx, cy = Nav:WorldToMap(child, cont, n, w)
		if cx then return child, cx, cy end
	end
	return nil, nil, nil, uiMap
end

-- Pone el marcador del juego en (n, w); true si se pudo
function Beacon:Place(n, w)
	if not (C_Map and C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates) then return false end
	local uiMap, x, y = Beacon.MapPoint(n, w)
	if not uiMap then return false end
	local key = ("%d:%.4f:%.4f"):format(uiMap, x, y)
	if self.key == key and self.owned then return true end
	if not self.owned then
		-- el tuyo, para devolverlo luego
		local had = C_Map.HasUserWaypoint and Try(C_Map.HasUserWaypoint)
		self.saved = {
			point = had and Try(C_Map.GetUserWaypoint) or nil,
			tracking = C_SuperTrack and C_SuperTrack.IsSuperTrackingUserWaypoint and Try(C_SuperTrack.IsSuperTrackingUserWaypoint) or false,
		}
	end
	local ok = pcall(C_Map.SetUserWaypoint, UiMapPoint.CreateFromCoordinates(uiMap, x, y))
	if not ok then return false end
	if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then pcall(C_SuperTrack.SetSuperTrackedUserWaypoint, true) end
	self.owned, self.key, self.map, self.n, self.w = true, key, uiMap, n, w
	self.at = GetTime and GetTime() or 0
	return true
end

-- Metros hasta el marcador, si el juego deja leerlos (nil si oculto o sin marcador nuestro)
function Beacon:Distance()
	if not self.owned or not (C_Navigation and C_Navigation.GetDistance) then return nil end
	local d = Num(Try(C_Navigation.GetDistance))
	if d and d > 0 then return d end
end

-- Devuelve tu marcador como estaba
function Beacon:Release()
	if not self.owned then return end
	self.owned, self.key = false, nil
	local saved = self.saved
	self.saved = nil
	if saved and saved.point then
		pcall(C_Map.SetUserWaypoint, saved.point)
		if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then pcall(C_SuperTrack.SetSuperTrackedUserWaypoint, saved.tracking and true or false) end
	elseif C_Map.ClearUserWaypoint then
		pcall(C_Map.ClearUserWaypoint)
	end
end

-- Para /dg pos: ¿se puede poner el marcador y leer la distancia aquí?
function Beacon:Probe(n, w)
	local uiMap, x, y, tried = Beacon.MapPoint(n, w)
	if not uiMap then return { map = tried, set = false } end
	local mine = self.owned
	local ok = self:Place(n, w)
	local d = ok and Num(C_Navigation and C_Navigation.GetDistance and Try(C_Navigation.GetDistance)) or nil
	local secret = ok and C_Navigation and C_Navigation.GetDistance and ns.IsSecret(Try(C_Navigation.GetDistance)) or false
	if not mine then self:Release() end
	return { map = uiMap, x = x, y = y, set = ok, dist = d, secret = secret }
end

function Nav:ResetLive() live.at, live.md, live.pos = -1, nil, nil heading.n, heading.w, heading.b, heading.seen = nil, nil, nil, -100 end

function Nav.DirIndex(bearing)
	local cw = (-bearing) % TWO_PI
	return (math.floor(cw / TWO_PI * 8 + 0.5) % 8) + 1
end
function Nav.DirName(bearing) return Dirs()[Nav.DirIndex(bearing)] end
function Nav.DirShort(bearing) return Short()[Nav.DirIndex(bearing)] end

function Nav.FormatDist(yd)
	yd = math.floor((yd or 0) + 0.5)
	if yd >= 1000 then
		local km = ("%.1f"):format(yd / 1000):gsub("%.", ",")
		return km .. " km"
	end
	return yd .. " m"
end

---------------------------------------------------------------------------
-- Zonas y conversión mapa <-> mundo
---------------------------------------------------------------------------
-- Convierte coordenadas de un mapa (0-1) a mundo: continente, norte, oeste
function Nav:MapToWorld(uiMapID, x, y)
	if not (uiMapID and C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D) then return end
	local cont, pos = Try(C_Map.GetWorldPosFromMapPos, uiMapID, CreateVector2D(x, y))
	if type(pos) ~= "table" or not pos.GetXY then return end
	-- el vector va como UnitPosition: 1º norte, 2º oeste (igual que en HereBeDragons)
	local north, west = pos:GetXY()
	north, west = ns.Clean(north), ns.Clean(west)
	if type(north) == "number" and type(west) == "number" then return ns.Clean(cont), north, west end
end

-- Mundo -> coordenadas (0-1) de un mapa concreto (nil si el punto no está en ese mapa)
function Nav:WorldToMap(uiMapID, cont, north, west)
	if not (uiMapID and cont and C_Map and C_Map.GetMapPosFromWorldPos and CreateVector2D) then return end
	local _, pos = Try(C_Map.GetMapPosFromWorldPos, cont, CreateVector2D(north, west), uiMapID)
	if type(pos) ~= "table" or not pos.GetXY then return end
	local x, y = pos:GetXY()
	if x and y and x >= 0 and x <= 1 and y >= 0 and y <= 1 then return x, y end
end

local allZones
local function AllZones()
	if allZones then return allZones end
	if not (C_Map and C_Map.GetMapInfo and C_Map.GetMapChildrenInfo) then return {} end
	local top = Try(C_Map.GetBestMapForUnit, "player") or Try(C_Map.GetFallbackWorldMapID)
	local guard = 0
	while top and guard < 10 do
		local info = Try(C_Map.GetMapInfo, top)
		if not info or not info.parentMapID or info.parentMapID == 0 then break end
		top = info.parentMapID
		guard = guard + 1
	end
	local zoneType = Enum and Enum.UIMapType and Enum.UIMapType.Zone or 3
	local list = top and Try(C_Map.GetMapChildrenInfo, top, zoneType, true) or {}
	if #list > 0 then allZones = list end
	return list
end

local function NameIn(name, list)
	if not name then return false end
	local n = Norm(name)
	for _, cand in ipairs(list or {}) do
		if Norm(cand) == n then return true end
	end
	return false
end

-- Zona nueva (no clásica) más cercana al centro de unas zonas conocidas: Riverglades,
-- que está entre Crestagrana, las Estepas Ardientes, el Pantano de las Penas y las Tierras Inhóspitas.
function Nav:GuessNewZone(nearMaps)
	local sumN, sumW, cont, n = 0, 0, nil, 0
	local skip = {}
	for _, id in ipairs(nearMaps) do
		skip[id] = true
		local c, north, west = self:MapToWorld(id, 0.5, 0.5)
		if north then sumN, sumW, cont, n = sumN + north, sumW + west, c, n + 1 end
	end
	if n == 0 then return nil end
	local cN, cW = sumN / n, sumW / n
	local best, bestD
	for _, m in ipairs(AllZones()) do
		-- los mapas clásicos de zona van del 1411 al 1458
		if not skip[m.mapID] and not (m.mapID >= 1411 and m.mapID <= 1458) then
			local c, north, west = self:MapToWorld(m.mapID, 0.5, 0.5)
			if north and c == cont then
				local d = sqrt2(north - cN, west - cW)
				if d < 2500 and (not bestD or d < bestD) then best, bestD = m.mapID, d end
			end
		end
	end
	return best
end

local zoneCache = {}
-- uiMapID de la zona de una entrada aproximada: el ID esperado si su nombre coincide,
-- si no, la zona con ese nombre, y como último recurso la zona nueva de la zona cercana.
function Nav:ResolveZone(spec)
	local key = tostring(spec.map) .. ":" .. table.concat(spec.zone or {}, "/")
	if zoneCache[key] ~= nil then return zoneCache[key] or nil end
	local found
	if spec.map then
		local info = Try(C_Map.GetMapInfo, spec.map)
		if info and info.name and (not spec.zone or NameIn(info.name, spec.zone)) then found = spec.map end
	end
	if not found and spec.zone then
		for _, m in ipairs(AllZones()) do
			if NameIn(m.name, spec.zone) then found = m.mapID break end
		end
	end
	if not found and spec.near then found = self:GuessNewZone(spec.near) end
	if found or allZones then zoneCache[key] = found or false end
	return found
end

---------------------------------------------------------------------------
-- Entradas
---------------------------------------------------------------------------
local function LearnKey(dungeon)
	return dungeon.static and dungeon.static.id or dungeon.key
end

-- Entradas conocidas: { c, x (norte), y (oeste), label, wing, approx, learned, zoneName, uiMapID, mx, my }
function Nav:Entrances(dungeon)
	local list = {}
	if not dungeon then return list end
	-- 1) Diario de encuentros (Retail): la fuente de Blizzard manda
	if ns.Journal:IsAvailable() then
		local e = ns.Journal:GetEntrance(dungeon)
		if e then
			local c, n, w = self:MapToWorld(e.uiMapID, e.x, e.y)
			if n then
				table.insert(list, { c = c, x = n, y = w, label = e.name, zoneName = e.zoneName, uiMapID = e.uiMapID, mx = e.x, my = e.y })
				return list
			end
		end
	end
	-- 2) Entradas exactas de Data/Geo.lua
	local geo = self:GeoFor(dungeon)
	for _, e in ipairs(geo and geo.entrances or {}) do
		table.insert(list, { c = e.c, x = e.x, y = e.y, wing = e.wing, label = e.label, zoneName = dungeon.zone })
	end
	if #list > 0 then return list end
	-- 3) La que se guardó al entrar por la puerta
	local learned = ns.db and ns.db.learned and ns.db.learned[LearnKey(dungeon)]
	if learned and learned.x then
		table.insert(list, { c = learned.c, x = learned.x, y = learned.y, learned = true,
			label = Tr("Entrada (guardada al entrar)"), zoneName = dungeon.zone })
		return list
	end
	-- 4) Aproximada: zona + coordenadas de la comunidad
	local spec = dungeon.static and dungeon.static.entrance
	if spec then
		local uiMap = self:ResolveZone(spec)
		if uiMap then
			local c, n, w = self:MapToWorld(uiMap, spec.x / 100, spec.y / 100)
			if n then
				local info = Try(C_Map.GetMapInfo, uiMap)
				table.insert(list, { c = c, x = n, y = w, approx = true, label = Tr("Entrada aproximada"),
					zoneName = info and info.name or dungeon.zone, uiMapID = uiMap, mx = spec.x / 100, my = spec.y / 100 })
			end
		end
	end
	return list
end

-- La mejor entrada: la del ala elegida, y entre varias la más cercana al jugador
function Nav:BestEntrance(dungeon, wingIndex)
	local list = self:Entrances(dungeon)
	if #list == 0 then return nil end
	local pn, pw, _, pmap = self:PlayerWorld()
	local best, bestScore
	for _, e in ipairs(list) do
		local score = 0
		if e.wing and wingIndex and e.wing ~= wingIndex then score = score + 1e7 end
		if pn and pmap == e.c then
			score = score + sqrt2(e.x - pn, e.y - pw)
		elseif pn then
			score = score + 1e6
		end
		if not bestScore or score < bestScore then best, bestScore = e, score end
	end
	return best
end

-- Distancia en línea recta del jugador a la mejor entrada (nil si no se sabe o está en otro continente)
function Nav:DistanceToEntrance(dungeon)
	local e = self:BestEntrance(dungeon)
	if not e then return nil end
	local pn, pw, _, pmap = self:PlayerWorld()
	if not pn or pmap ~= e.c then return nil, e end
	return sqrt2(e.x - pn, e.y - pw), e
end

function Nav:Learn(dungeon, pos)
	if not (dungeon and pos and ns.db) then return end
	ns.db.learned = ns.db.learned or {}
	ns.db.learned[LearnKey(dungeon)] = { c = pos.c, x = pos.x, y = pos.y, t = time() }
end

function Nav:Forget(dungeon)
	if dungeon and ns.db and ns.db.learned then ns.db.learned[LearnKey(dungeon)] = nil end
end

---------------------------------------------------------------------------
-- Rutas
---------------------------------------------------------------------------
-- { len, x1, y1, z1, x2, ... } -> { { x, y, z }, ... }, len
function Nav.LegPoints(flat)
	if type(flat) == "string" then
		-- "largo x1 y1 z1 x2 y2 z2 ..." (Data/Geo.lua guarda así los tramos)
		local t = {}
		for v in flat:gmatch("%S+") do t[#t + 1] = tonumber(v) end
		flat = t
	end
	if type(flat) ~= "table" or #flat < 7 then return nil end
	local pts = {}
	for i = 2, #flat - 2, 3 do
		table.insert(pts, { flat[i], flat[i + 1], flat[i + 2] })
	end
	return pts, flat[1]
end

---------------------------------------------------------------------------
-- Plantas y salas (Data/Maps.lua). Coordenadas de planta: u crece hacia la
-- derecha del mapa y v hacia abajo, de 0 a 1 (mapa de 1002x668 píxeles).
---------------------------------------------------------------------------
local ART_W, ART_H = 1002, 668

function Nav.FloorInfo(fl) return ns.Maps and fl and ns.Maps.floors[fl] or nil end

function Nav.FloorName(fl)
	local info = Nav.FloorInfo(fl)
	return info and ns.Route.Loc(info.n, info.es) or tostring(fl)
end

-- Desplazamiento en el mapa de una planta -> en el mundo (yardas hacia el norte y hacia el oeste)
function Nav.FloorDeltaToWorld(fl, du, dv)
	local info = Nav.FloorInfo(fl)
	local f = info and info.f
	if f then
		-- planta girada: u = a*norte + b*oeste + c, v = d*norte + e*oeste + f
		local det = f[1] * f[5] - f[2] * f[4]
		if det == 0 then return nil end
		return (f[5] * du - f[2] * dv) / det, (f[1] * dv - f[4] * du) / det
	end
	local r = info and info.w
	if not r then return nil end
	return -dv * (r[3] - r[1]), -du * (r[4] - r[2])
end

-- Sala del juego en la que estás: el juego no da tu posición dentro de las
-- mazmorras, pero sí el nombre de la sala (texto de la subzona o del minimapa)
-- Nombre de sala para comparar sin acentos ni artículos ("La Sala de los Thanes" = "sala de los thanes")
local ACCENTS = { ["á"] = "a", ["é"] = "e", ["í"] = "i", ["ó"] = "o", ["ú"] = "u", ["ü"] = "u", ["ñ"] = "n",
	["Á"] = "a", ["É"] = "e", ["Í"] = "i", ["Ó"] = "o", ["Ú"] = "u", ["Ü"] = "u", ["Ñ"] = "n" }
local function Loose(s)
	if type(s) ~= "string" or ns.IsSecret(s) then return "" end
	s = s:lower():gsub("\195[\128-\191]", ACCENTS)
	s = (" " .. s .. " "):gsub("[%p]", " "):gsub("%s+", " ")
	for _, art in ipairs({ "the", "el", "la", "los", "las", "del", "de", "of" }) do s = s:gsub(" " .. art .. " ", " ") end
	return (s:gsub("%s", ""))
end
Nav.Loose = Loose

function Nav:FindRoom(md)
	if not (md and md.rooms) then return nil end
	local texts = { GetSubZoneText and Try(GetSubZoneText) or "", GetMinimapZoneText and Try(GetMinimapZoneText) or "" }
	for _, text in ipairs(texts) do
		if type(text) == "string" and text ~= "" then
			local n = Norm(text)
			for _, room in ipairs(md.rooms) do
				if Norm(room.n) == n or (room.es and Norm(room.es) == n) then return room end
			end
		end
	end
	-- 1.1.1: sin acentos ni artículos, y un nombre dentro del otro (el juego a veces añade o quita una palabra)
	for _, text in ipairs(texts) do
		local n = Loose(text)
		if #n >= 5 then
			for _, room in ipairs(md.rooms) do
				for _, name in ipairs({ room.n, room.es }) do
					local r = Loose(name)
					if r == n then return room end
				end
			end
			for _, room in ipairs(md.rooms) do
				for _, name in ipairs({ room.n, room.es }) do
					local r = Loose(name)
					if #r >= 6 and (n:find(r, 1, true) or r:find(n, 1, true)) then return room end
				end
			end
		end
	end
end

-- Plantas en las que tiene partes la sala: { [planta] = superficie }
function Nav.RoomFloors(room)
	local area = {}
	for _, b in ipairs(room and room.b or {}) do area[b[1]] = (area[b[1]] or 0) + b[4] * b[5] end
	return area
end

-- Planta con más superficie de la sala
function Nav.RoomFloor(room)
	local best, bestA
	for fl, a in pairs(Nav.RoomFloors(room)) do
		if not bestA or a > bestA or (a == bestA and fl < best) then best, bestA = fl, a end
	end
	return best
end

-- Centro de la sala en una planta (media de sus partes por superficie)
function Nav.RoomCenter(room, fl)
	local su, sv, sum = 0, 0, 0
	for _, b in ipairs(room and room.b or {}) do
		if b[1] == fl then
			local a = math.max(1, b[4] * b[5])
			su, sv, sum = su + b[2] * a, sv + b[3] * a, sum + a
		end
	end
	if sum == 0 then return nil end
	return su / sum, sv / sum
end

-- ¿Cae el punto (u, v) de la planta dentro de la sala? margin en píxeles del mapa
function Nav.InRoom(room, fl, u, v, margin)
	margin = margin or 0
	for _, b in ipairs(room and room.b or {}) do
		if b[1] == fl then
			local dx, dy = (u - b[2]) * ART_W, (v - b[3]) * ART_H
			local a = b[6] or 0
			-- a la caja sin girar (ángulo con la y hacia abajo)
			local lx = dx * math.cos(a) + dy * math.sin(a)
			local ly = -dx * math.sin(a) + dy * math.cos(a)
			if math.abs(lx) <= b[4] / 2 + margin and math.abs(ly) <= b[5] / 2 + margin then return true end
		end
	end
	return false
end

-- Primer paso (escalera) para ir de una planta a otra: busca en anchura por las escaleras del mapa
function Nav.FloorLink(md, from, to)
	if not (md and md.links) or from == to then return nil end
	local firstHop, seen, queue = {}, { [from] = true }, { from }
	local head = 1
	while queue[head] do
		local fl = queue[head]
		head = head + 1
		for _, l in ipairs(md.links) do
			if l.fl == fl and not seen[l.to] then
				seen[l.to] = true
				firstHop[l.to] = firstHop[fl] or l
				if l.to == to then return firstHop[l.to] end
				queue[#queue + 1] = l.to
			end
		end
	end
	return nil
end

---------------------------------------------------------------------------
-- Caminata por el recorrido dibujado (5.2). Los tramos "main" del mapa van en orden
-- (t0-t1, de 0 a 1 en toda la ruta) y pueden cambiar de planta entre uno y otro.
---------------------------------------------------------------------------
local walkCache = setmetatable({}, { __mode = "k" })

-- Recorrido principal como lista de puntos { fl, u, v, t, jump } (jump = empieza otro tramo)
function Nav.MainWalk(md)
	if not (md and md.paths) then return nil end
	local w = walkCache[md]
	if w ~= nil then return w or nil end
	local mains = {}
	for _, path in ipairs(md.paths) do
		if path.k == "main" and path.p and #path.p >= 4 then mains[#mains + 1] = path end
	end
	table.sort(mains, function(a, b) return (a.t0 or 0) < (b.t0 or 0) end)
	w = {}
	for _, path in ipairs(mains) do
		local p, cum = path.p, { 0 }
		for i = 2, #p / 2 do
			cum[i] = cum[i - 1] + sqrt2((p[2 * i - 1] - p[2 * i - 3]) * ART_W, (p[2 * i] - p[2 * i - 2]) * ART_H)
		end
		local total = cum[#cum] > 0 and cum[#cum] or 1
		local t0, t1 = path.t0 or 0, path.t1 or 1
		for i = 1, #p / 2 do
			w[#w + 1] = { fl = path.fl, u = p[2 * i - 1], v = p[2 * i], t = t0 + (t1 - t0) * cum[i] / total, jump = i == 1 and #w > 0 }
		end
	end
	walkCache[md] = #w >= 2 and w or false
	return #w >= 2 and w or nil
end

-- Hasta dónde va la partida en el recorrido (jefes hechos) y hasta dónde llega el tramo actual (0-1)
function Nav.RouteProgress(route)
	local walked, target = 0, nil
	for i, st in ipairs(route and route.steps or {}) do
		local t = st.mapStop and st.mapStop.t
		if t then
			if st.completed or i < route.current then
				if t > walked then walked = t end
			elseif not target and i >= route.current then
				target = t
			end
		end
	end
	if target and target < walked then target = nil end
	return walked, target
end

-- Camino a pie desde el punto (u, v) de la planta fl hasta el punto tTo del recorrido, sin volver atrás
-- de tFrom. Devuelve nil si no hay recorrido en esa planta, o:
--   { dist (yardas, contando lo que hay hasta el camino), bearing (rumbo a un punto "ahead" yardas por
--     delante en el camino), pts (puntos del mundo relativos a (u, v) hasta la escalera o el final, para
--     Nav:Directions), nextFloor (planta a la que lleva el camino antes de llegar), toStairs (yardas hasta
--     ese cambio), off (yardas de (u, v) al camino), t (punto del camino más cercano) }
-- full (1.1.1): los puntos siguen tras las escaleras (pts llega hasta el jefe) y stairs = { { at = yardas, to = planta } }
function Nav:WalkFrom(md, fl, u, v, tFrom, tTo, ahead, full)
	local w = Nav.MainWalk(md)
	if not (w and fl and u and v and tTo) then return nil end
	tFrom, ahead = tFrom or 0, ahead or 40
	-- tramo más cercano en esta planta dentro de la parte de la ruta que toca
	local bestI, bestF, bestD
	for pass = 1, 2 do
		local lo = pass == 1 and tFrom - 0.005 or -1
		for i = 1, #w - 1 do
			local a, b = w[i], w[i + 1]
			if not b.jump and a.fl == fl and a.t <= tTo and b.t >= lo then
				local dx, dy = (b.u - a.u) * ART_W, (b.v - a.v) * ART_H
				local l2 = dx * dx + dy * dy
				local f = l2 > 0 and (((u - a.u) * ART_W * dx + (v - a.v) * ART_H * dy) / l2) or 0
				if f < 0 then f = 0 elseif f > 1 then f = 1 end
				local d = sqrt2((a.u + (b.u - a.u) * f - u) * ART_W, (a.v + (b.v - a.v) * f - v) * ART_H)
				if not bestD or d < bestD then bestI, bestF, bestD = i, f, d end
			end
		end
		if bestI then break end
	end
	if not bestI then return nil end
	local a, b = w[bestI], w[bestI + 1]
	local cur = { fl = fl, u = a.u + (b.u - a.u) * bestF, v = a.v + (b.v - a.v) * bestF, t = a.t + (b.t - a.t) * bestF }
	local n0, w0 = Nav.FloorDeltaToWorld(fl, cur.u - u, cur.v - v)
	if not n0 then return nil end
	local res = { off = sqrt2(n0, w0), t = cur.t, pts = { { 0, 0, 0 } } }
	if res.off > 1 then res.pts[2] = { n0, w0, 0 } end
	local dist, pn, pw = res.off, n0, w0
	local lookN, lookW
	local i = bestI + 1
	while w[i] and cur.t < tTo - 1e-6 do
		local nb = w[i]
		if nb.jump then
			-- otro tramo: si cambia de planta es la escalera; se deja de contar el rumbo por puntos
			if nb.fl ~= cur.fl and not res.nextFloor then res.nextFloor, res.toStairs = nb.fl, dist end
			if nb.fl ~= cur.fl and full then
				res.stairs = res.stairs or {}
				res.stairs[#res.stairs + 1] = { at = dist, to = nb.fl }
			end
			cur = nb
		else
			local tu, tv, tt = nb.u, nb.v, nb.t
			if tt > tTo then
				local f = (tTo - cur.t) / (tt - cur.t)
				tu, tv, tt = cur.u + (tu - cur.u) * f, cur.v + (tv - cur.v) * f, tTo
			end
			local dN, dW = Nav.FloorDeltaToWorld(cur.fl, tu - cur.u, tv - cur.v)
			if not dN then break end
			local len = sqrt2(dN, dW)
			if not res.nextFloor then
				if not lookN and dist + len >= ahead and len > 0 then
					local f = (ahead - dist) / len
					if f < 0 then f = 0 end
					lookN, lookW = pn + dN * f, pw + dW * f
				end
				pn, pw = pn + dN, pw + dW
				res.pts[#res.pts + 1] = { pn, pw, 0 }
			elseif full then
				res.fullN, res.fullW = (res.fullN or pn) + dN, (res.fullW or pw) + dW
				res.more = res.more or {}
				res.more[#res.more + 1] = { res.fullN, res.fullW, 0 }
			end
			dist = dist + len
			cur = { fl = cur.fl, u = tu, v = tv, t = tt }
		end
		i = i + 1
	end
	res.dist = dist
	lookN, lookW = lookN or pn, lookW or pw
	-- full: los puntos de después de la escalera van detrás (Directions los lee igual: la escalera no suma)
	if full then
		res.toFloor = #res.pts
		for _, p in ipairs(res.more or {}) do res.pts[#res.pts + 1] = p end
		res.more = nil
	end
	if lookN * lookN + lookW * lookW > 0.25 then res.bearing = Nav.Bearing(lookN, lookW) end
	return res
end

-- Ordena los jefes de la guía según la ruta calculada. Los que no tienen ruta (aparecen por
-- evento) van detrás del jefe que los precede en la guía.
function Nav:OrderBosses(list, order)
	local byName, out, used = {}, {}, {}
	for _, b in ipairs(list) do byName[b.name] = b end
	for _, n in ipairs(order or {}) do
		if byName[n] and not used[n] then
			table.insert(out, byName[n])
			used[n] = true
		end
	end
	for i, b in ipairs(list) do
		if not used[b.name] then
			local pos = 0
			for j = i - 1, 1, -1 do
				for k, ob in ipairs(out) do
					if ob.name == list[j].name then pos = k break end
				end
				if pos > 0 then break end
			end
			table.insert(out, pos + 1, b)
			used[b.name] = true
		end
	end
	return out
end

-- Indicaciones de un tramo: { { dir = 1-8, len, dz, text }, ... }
-- minLen: los trozos más cortos se suman al anterior (8 m por defecto; la flecha usa más con el recorrido del mapa)
function Nav:Directions(pts, minLen)
	minLen = minLen or 8
	local out = {}
	if not pts or #pts < 2 then return out end
	-- 1) trozos seguidos con el mismo rumbo
	local runs = {}
	for i = 1, #pts - 1 do
		local a, b = pts[i], pts[i + 1]
		local dN, dW = b[1] - a[1], b[2] - a[2]
		local len = sqrt2(dN, dW)
		if len > 0.5 then
			local dir = Nav.DirIndex(Nav.Bearing(dN, dW))
			local dz = (b[3] or 0) - (a[3] or 0)
			local last = runs[#runs]
			if last and last.dir == dir then
				last.len, last.dz, last.n, last.w = last.len + len, last.dz + dz, last.n + dN, last.w + dW
			else
				runs[#runs + 1] = { dir = dir, len = len, dz = dz, n = dN, w = dW }
			end
		end
	end
	-- 2) los trozos cortos se suman al anterior (el rumbo pasa a ser el neto de lo sumado); un primer
	--    trozo corto va con el siguiente; y al final se juntan los vecinos que han quedado con el mismo rumbo
	local function add(into, r)
		into.len, into.dz, into.n, into.w = into.len + r.len, into.dz + r.dz, into.n + r.n, into.w + r.w
		into.dir = Nav.DirIndex(Nav.Bearing(into.n, into.w))
	end
	local merged = {}
	for _, r in ipairs(runs) do
		local last = merged[#merged]
		if last and (last.dir == r.dir or r.len < minLen) then add(last, r) else merged[#merged + 1] = r end
	end
	if #merged >= 2 and merged[1].len < minLen then
		local first = table.remove(merged, 1)
		add(first, merged[1])
		merged[1] = first
	end
	for i = #merged, 2, -1 do
		if merged[i].dir == merged[i - 1].dir then add(merged[i - 1], table.remove(merged, i)) end
	end
	for _, s in ipairs(merged) do
		local text = (Tr("%s hacia el %s")):format(Nav.FormatDist(s.len), Dirs()[s.dir])
		if s.dz >= 5 then
			text = text .. (Tr(" (sube %d m)")):format(math.floor(s.dz + 0.5))
		elseif s.dz <= -5 then
			text = text .. (Tr(" (baja %d m)")):format(math.floor(-s.dz + 0.5))
		end
		s.text = text
		table.insert(out, s)
	end
	return out
end

-- Resumen corto: "N → NO ↑ → O"
function Nav:Summary(pts, maxParts)
	local parts = {}
	for i, s in ipairs(self:Directions(pts)) do
		if maxParts and i > maxParts then
			table.insert(parts, "…")
			break
		end
		local p = Short()[s.dir]
		if s.dz >= 5 then p = p .. "↑" elseif s.dz <= -5 then p = p .. "↓" end
		table.insert(parts, p)
	end
	return table.concat(parts, " → ")
end

-- Sigue un tramo: busca el punto del camino más cercano al jugador y devuelve un objetivo
-- unos metros por delante, lo que falta por el camino y lo lejos que estás de él (y, para las
-- indicaciones, el tramo en el que estás y el punto del camino más cercano: bestI, qx, qy, qz).
function Nav:Follow(pts, pn, pw, pz, ahead)
	ahead = ahead or 15
	local bestI, bestT, bestD
	for i = 1, #pts - 1 do
		local a, b = pts[i], pts[i + 1]
		local dx, dy = b[1] - a[1], b[2] - a[2]
		local l2 = dx * dx + dy * dy
		local t = l2 > 0 and (((pn - a[1]) * dx + (pw - a[2]) * dy) / l2) or 0
		if t < 0 then t = 0 elseif t > 1 then t = 1 end
		local qz = (a[3] or 0) + ((b[3] or 0) - (a[3] or 0)) * t
		-- la altura pesa más: así no se elige un pasillo de otra planta
		local d = math.sqrt((pn - (a[1] + dx * t)) ^ 2 + (pw - (a[2] + dy * t)) ^ 2 + (((pz or qz) - qz) * 1.5) ^ 2)
		if not bestD or d < bestD then bestI, bestT, bestD = i, t, d end
	end
	if not bestI then
		local p = pts[#pts]
		return p[1], p[2], 0, 0
	end
	local a, b = pts[bestI], pts[bestI + 1]
	local qx, qy = a[1] + (b[1] - a[1]) * bestT, a[2] + (b[2] - a[2]) * bestT
	local remaining = sqrt2(b[1] - qx, b[2] - qy)
	for i = bestI + 1, #pts - 1 do
		remaining = remaining + sqrt2(pts[i + 1][1] - pts[i][1], pts[i + 1][2] - pts[i][2])
	end
	local qz = (a[3] or 0) + ((b[3] or 0) - (a[3] or 0)) * bestT
	if bestD > 25 then return qx, qy, remaining, bestD, bestI, qx, qy, qz end -- fuera del camino: vuelve a él
	local tx, ty, left, cx, cy = qx, qy, ahead, qx, qy
	for i = bestI, #pts - 1 do
		local nb = pts[i + 1]
		local seg = sqrt2(nb[1] - cx, nb[2] - cy)
		if seg >= left then
			local f = seg > 0 and left / seg or 0
			tx, ty = cx + (nb[1] - cx) * f, cy + (nb[2] - cy) * f
			break
		end
		left = left - seg
		cx, cy = nb[1], nb[2]
		tx, ty = cx, cy
	end
	return tx, ty, remaining, bestD, bestI, qx, qy, qz
end

-- Lo que queda del tramo desde tu posición (para Nav:Directions): tú, el punto del camino y el resto
function Nav.AheadPoints(pts, pn, pw, pz, bestI, qx, qy, qz)
	local out = { { pn, pw, pz or qz or 0 }, { qx, qy, qz or 0 } }
	for i = (bestI or #pts) + 1, #pts do out[#out + 1] = pts[i] end
	return out
end

---------------------------------------------------------------------------
-- Nombres de los jefes en el idioma del cliente
---------------------------------------------------------------------------
-- ID de PNJ de un GUID ("Creature-0-1-2-3-<id>-<spawn>")
function ns.NpcID(guid)
	if type(guid) ~= "string" or ns.IsSecret(guid) then return nil end
	local kind, _, _, _, _, id = strsplit("-", guid)
	if kind == "Creature" or kind == "Vehicle" then return tonumber(id) end
end

function ns:RememberNpcName(id, name)
	if not (id and type(name) == "string" and not ns.IsSecret(name) and name ~= "" and ns.db) then return end
	ns.db.npcNames = ns.db.npcNames or {}
	ns.db.npcNames[id] = name
end

local scanTip, asked = nil, {}
local function ScanNpcName(id)
	local link = ("unit:Creature-0-0-0-0-%d-0000000000"):format(id)
	if C_TooltipInfo and C_TooltipInfo.GetHyperlink then
		local data = Try(C_TooltipInfo.GetHyperlink, link)
		local line = data and data.lines and data.lines[1]
		return line and line.leftText
	end
	if not scanTip then
		scanTip = CreateFrame("GameTooltip", "AllegroDGScanTip", UIParent, "GameTooltipTemplate")
	end
	scanTip:SetOwner(UIParent, "ANCHOR_NONE")
	local ok = pcall(scanTip.SetHyperlink, scanTip, link)
	local fs = _G.AllegroDGScanTipTextLeft1
	local name = ok and fs and fs.GetText and fs:GetText() or nil
	scanTip:Hide()
	return name
end

-- Nombre localizado de un jefe (se pregunta al cliente; si aún no lo tiene, se usa el de la guía)
function ns:NpcName(id)
	if not id then return nil end
	local cache = ns.db and ns.db.npcNames
	if cache and cache[id] then return cache[id] end
	if not asked[id] then
		asked[id] = true
		local name = ScanNpcName(id)
		if type(name) == "string" and name ~= "" then
			ns:RememberNpcName(id, name)
			return name
		end
	end
end
