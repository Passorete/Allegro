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

-- (zona, x, y) de una guía -> uiMapID, x, y (0-1)
function G.ResolvePoint(zone, x, y)
	x, y = tonumber(x), tonumber(y)
	if not (zone and x and y) then return nil end
	zone = G.Trim(zone)
	local id, continent = zone:match("^(%d+)/(%d+)$")
	if id then
		-- coordenadas del mundo: las guías las escriben como en el juego (".gps"), primero la Y
		-- (este-oeste) y luego la X (norte-sur); el vector del juego va al revés (X, Y)
		id, continent = tonumber(id), tonumber(continent)
		if C_Map and C_Map.GetMapPosFromWorldPos and CreateVector2D then
			local ok, mapID, pos = pcall(C_Map.GetMapPosFromWorldPos, continent, CreateVector2D(y, x), id)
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
