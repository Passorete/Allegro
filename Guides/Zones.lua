-- Tempo Suite - Guides/Zones.lua
-- Las guías nombran las zonas en inglés ("Durotar,43.29,68.53"), con el número de mapa
-- ("1426,23.1,50.9") o con coordenadas del mundo ("1415/0,716.2,-5160.7").
-- Aquí se traducen a un mapa (uiMapID) y coordenadas 0-1.
local _, TS = ...
local G = TS.Guide

-- Mapas de Classic y TBC (uiMapID)
local ZONES = {
	["Durotar"] = 1411, ["Mulgore"] = 1412, ["The Barrens"] = 1413, ["Kalimdor"] = 1414,
	["Eastern Kingdoms"] = 1415, ["Alterac Mountains"] = 1416, ["Arathi Highlands"] = 1417,
	["Badlands"] = 1418, ["Blasted Lands"] = 1419, ["Tirisfal Glades"] = 1420,
	["Silverpine Forest"] = 1421, ["Western Plaguelands"] = 1422, ["Eastern Plaguelands"] = 1423,
	["Hillsbrad Foothills"] = 1424, ["The Hinterlands"] = 1425, ["Dun Morogh"] = 1426,
	["Searing Gorge"] = 1427, ["Burning Steppes"] = 1428, ["Elwynn Forest"] = 1429,
	["Deadwind Pass"] = 1430, ["Duskwood"] = 1431, ["Loch Modan"] = 1432,
	["Redridge Mountains"] = 1433, ["Stranglethorn Vale"] = 1434, ["Swamp of Sorrows"] = 1435,
	["Westfall"] = 1436, ["Wetlands"] = 1437, ["Teldrassil"] = 1438, ["Darkshore"] = 1439,
	["Ashenvale"] = 1440, ["Thousand Needles"] = 1441, ["Stonetalon Mountains"] = 1442,
	["Desolace"] = 1443, ["Feralas"] = 1444, ["Dustwallow Marsh"] = 1445, ["Tanaris"] = 1446,
	["Azshara"] = 1447, ["Felwood"] = 1448, ["Un'Goro Crater"] = 1449, ["Moonglade"] = 1450,
	["Silithus"] = 1451, ["Winterspring"] = 1452, ["Stormwind City"] = 1453, ["Orgrimmar"] = 1454,
	["Ironforge"] = 1455, ["Thunder Bluff"] = 1456, ["Darnassus"] = 1457, ["Undercity"] = 1458,
	["Alterac Valley"] = 1459, ["Warsong Gulch"] = 1460, ["Arathi Basin"] = 1461,
	-- The Burning Crusade
	["Eversong Woods"] = 1941, ["Ghostlands"] = 1942, ["Azuremyst Isle"] = 1943,
	["Hellfire Peninsula"] = 1944, ["Outland"] = 1945, ["Zangarmarsh"] = 1946, ["The Exodar"] = 1947,
	["Shadowmoon Valley"] = 1948, ["Blade's Edge Mountains"] = 1949, ["Bloodmyst Isle"] = 1950,
	["Nagrand"] = 1951, ["Terokkar Forest"] = 1952, ["Netherstorm"] = 1953,
	["Silvermoon City"] = 1954, ["Shattrath City"] = 1955, ["Isle of Quel'Danas"] = 1957,
}
-- Variante de Ventormenta con las coordenadas del mapa de Classic
ZONES["StormwindClassic"] = ZONES["Stormwind City"]
G.ZONES = ZONES

local NAME_OF = {}
for name, id in pairs(ZONES) do
	if not NAME_OF[id] or #name < #NAME_OF[id] then NAME_OF[id] = name end
end

-- Nombre de una zona -> uiMapID (o nil)
function G.MapID(zone)
	if not zone then return nil end
	zone = G.Trim(zone)
	local n = tonumber(zone)
	if n then return n end
	local id = zone:match("^(%d+)/%d+$")
	if id then return tonumber(id) end
	return ZONES[zone]
end

-- Nombre en el idioma del juego (para mostrar)
function G.MapName(uiMapID)
	if not uiMapID then return nil end
	local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(uiMapID)
	return (info and info.name) or NAME_OF[uiMapID]
end

-- Límites de un mapa en coordenadas del mundo (X hacia el norte, Y hacia el oeste), como los da el
-- juego: arriba-izquierda (0,0) y abajo-derecha (1,1). Con ellos se pasa del mundo al mapa y al revés.
local bounds = {}
local function Bounds(id)
	local b = bounds[id]
	if b == nil then
		b = false
		if id and C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D then
			local ok1, c1, tl = pcall(C_Map.GetWorldPosFromMapPos, id, CreateVector2D(0, 0))
			local ok2, _, br = pcall(C_Map.GetWorldPosFromMapPos, id, CreateVector2D(1, 1))
			if ok1 and ok2 and tl and br then
				local top, left = tl:GetXY()
				local bottom, right = br:GetXY()
				if top and left and bottom and right and top ~= bottom and left ~= right then
					b = { c1, top, left, bottom, right }
				end
			end
		end
		bounds[id] = b
	end
	return b or nil
end

-- mundo -> mapa (x, y 0-1, continente)
function G.WorldToMap(id, wx, wy)
	local b = Bounds(id)
	if not b then return nil end
	return (b[3] - wy) / (b[3] - b[5]), (b[2] - wx) / (b[2] - b[4]), b[1]
end

-- mapa -> mundo (X, Y, continente)
function G.MapToWorld(id, x, y)
	local b = Bounds(id)
	if not (b and x and y) then return nil end
	return b[2] + (b[4] - b[2]) * y, b[3] + (b[5] - b[3]) * x, b[1]
end

-- (zona, x, y) de una guía -> uiMapID, x, y (0-1)
function G.ResolvePoint(zone, x, y)
	x, y = tonumber(x), tonumber(y)
	if not (zone and x and y) then return nil end
	zone = G.Trim(zone)
	local id, continent = zone:match("^(%d+)/(%d+)$")
	if id then
		-- coordenadas del mundo: las guías las escriben como en el juego (".gps"), primero la Y
		-- (este-oeste) y luego la X (norte-sur)
		id, continent = tonumber(id), tonumber(continent)
		local wx, wy = y, x
		local mx, my = G.WorldToMap(id, wx, wy)
		if mx and mx > -0.5 and mx < 1.5 and my > -0.5 and my < 1.5 then return id, mx, my end
		if C_Map and C_Map.GetMapPosFromWorldPos and CreateVector2D then
			local ok, mapID, pos = pcall(C_Map.GetMapPosFromWorldPos, continent, CreateVector2D(wx, wy), id)
			if ok and pos then
				local px, py = pos:GetXY()
				return mapID or id, px, py
			end
		end
		return nil
	end
	local mapID = G.MapID(zone)
	if not mapID then return nil end
	return mapID, x / 100, y / 100
end
