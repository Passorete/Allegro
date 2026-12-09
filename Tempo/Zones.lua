-- Allegro - Tempo/Zones.lua
-- Dónde subir (1.3): zonas para tu nivel y aviso cuando la zona en la que estás ya da poca experiencia.
-- Los rangos de nivel son los de las zonas del juego en los mundos clásicos (Classic Era y Forever,
-- TBC y WotLK); en Cataclysm, MoP y Retail las zonas cambiaron o se ajustan a tu nivel y no se sugiere nada.
-- Las zonas nuevas de WoW Forever aún no tienen rango: no salen en la lista.
local _, TS = ...; local ns = TS.Tempo
local API = TS.API

local Z = {}
ns.Zones = Z

local function num(v) return tonumber(API.Clean(v)) end

local es, en = TS.LOCALES.es, TS.LOCALES.en
for k, v in pairs({
	ZN_FACTION_A = "Alianza", ZN_FACTION_H = "Horda", ZN_FACTION_C = "Las dos",
	ZN_NONE = "Sin zonas sugeridas para tu nivel en esta versión del juego.",
	ZN_CHAT = "Zonas para el nivel %d: %s",
	ZN_HERE = "Estás en %s (%d-%d).",
}) do es[k] = v end
for k, v in pairs({
	ZN_FACTION_A = "Alliance", ZN_FACTION_H = "Horde", ZN_FACTION_C = "Both",
	ZN_NONE = "No zone suggestions for your level in this game version.",
	ZN_CHAT = "Zones for level %d: %s",
	ZN_HERE = "You are in %s (%d-%d).",
}) do en[k] = v end

-- { ids, nivel mínimo, nivel máximo, facción (A, H o C), nombre en inglés, nombre en español, región }
-- región: AZ (Azeroth clásico), BC (zonas de inicio de TBC), OUT (Terrallende), NR (Rasganorte)
local ZONES = {
	-- Reinos del Este
	{ { 1426, 27 }, 1, 10, "A", "Dun Morogh", "Dun Morogh", "AZ" },
	{ { 1429, 37 }, 1, 10, "A", "Elwynn Forest", "Bosque de Elwynn", "AZ" },
	{ { 1420, 18 }, 1, 10, "H", "Tirisfal Glades", "Claros de Tirisfal", "AZ" },
	{ { 1432, 48 }, 10, 20, "A", "Loch Modan", "Loch Modan", "AZ" },
	{ { 1436, 52 }, 10, 20, "A", "Westfall", "Páramos de Poniente", "AZ" },
	{ { 1421, 21 }, 10, 20, "H", "Silverpine Forest", "Bosque de Argénteos", "AZ" },
	{ { 1433, 49 }, 15, 25, "C", "Redridge Mountains", "Montañas Crestagrana", "AZ" },
	{ { 1431, 47 }, 18, 30, "A", "Duskwood", "Bosque del Ocaso", "AZ" },
	{ { 1437, 56 }, 20, 30, "A", "Wetlands", "Los Humedales", "AZ" },
	{ { 1424, 25 }, 20, 30, "C", "Hillsbrad Foothills", "Laderas de Trabalomas", "AZ" },
	{ { 1416 }, 30, 40, "C", "Alterac Mountains", "Montañas de Alterac", "AZ" },
	{ { 1417, 14 }, 30, 40, "C", "Arathi Highlands", "Tierras Altas de Arathi", "AZ" },
	{ { 1434, 224 }, 30, 45, "C", "Stranglethorn Vale", "Vega de Tuercespina", "AZ" },
	{ { 1418, 15 }, 35, 45, "C", "Badlands", "Tierras Inhóspitas", "AZ" },
	{ { 1435, 51 }, 35, 45, "C", "Swamp of Sorrows", "Pantano de las Penas", "AZ" },
	{ { 1425, 26 }, 40, 50, "C", "The Hinterlands", "Tierras del Interior", "AZ" },
	{ { 1427, 32 }, 43, 50, "C", "Searing Gorge", "La Garganta de Fuego", "AZ" },
	{ { 1419, 17 }, 45, 55, "C", "Blasted Lands", "Las Tierras Devastadas", "AZ" },
	{ { 1428, 36 }, 50, 58, "C", "Burning Steppes", "Las Estepas Ardientes", "AZ" },
	{ { 1422, 22 }, 51, 58, "C", "Western Plaguelands", "Tierras de la Peste del Oeste", "AZ" },
	{ { 1423, 23 }, 53, 60, "C", "Eastern Plaguelands", "Tierras de la Peste del Este", "AZ" },
	{ { 1430, 42 }, 55, 60, "C", "Deadwind Pass", "Paso de la Muerte", "AZ" },
	-- Kalimdor
	{ { 1411, 1 }, 1, 10, "H", "Durotar", "Durotar", "AZ" },
	{ { 1412, 7 }, 1, 10, "H", "Mulgore", "Mulgore", "AZ" },
	{ { 1438, 57 }, 1, 10, "A", "Teldrassil", "Teldrassil", "AZ" },
	{ { 1413, 10 }, 10, 25, "H", "The Barrens", "Los Baldíos", "AZ" },
	{ { 1439, 62 }, 10, 20, "A", "Darkshore", "Costa Oscura", "AZ" },
	{ { 1442, 65 }, 15, 27, "C", "Stonetalon Mountains", "Sierra Espolón", "AZ" },
	{ { 1440, 63 }, 18, 30, "C", "Ashenvale", "Vallefresno", "AZ" },
	{ { 1441, 64 }, 25, 35, "C", "Thousand Needles", "Las Mil Agujas", "AZ" },
	{ { 1443, 66 }, 30, 40, "C", "Desolace", "Desolace", "AZ" },
	{ { 1445, 70 }, 35, 45, "C", "Dustwallow Marsh", "Marjal Revolcafango", "AZ" },
	{ { 1444, 69 }, 40, 50, "C", "Feralas", "Feralas", "AZ" },
	{ { 1446, 71 }, 40, 50, "C", "Tanaris", "Tanaris", "AZ" },
	{ { 1447, 76 }, 45, 55, "C", "Azshara", "Azshara", "AZ" },
	{ { 1449, 78 }, 48, 55, "C", "Un'Goro Crater", "Cráter de Un'Goro", "AZ" },
	{ { 1448, 77 }, 48, 55, "C", "Felwood", "Frondavil", "AZ" },
	{ { 1452, 83 }, 53, 60, "C", "Winterspring", "Cuna del Invierno", "AZ" },
	{ { 1451, 81 }, 55, 60, "C", "Silithus", "Silithus", "AZ" },
	-- Zonas de inicio de The Burning Crusade
	{ { 1941, 94 }, 1, 10, "H", "Eversong Woods", "Bosque Canción Eterna", "BC" },
	{ { 1942, 95 }, 10, 20, "H", "Ghostlands", "Tierras Fantasma", "BC" },
	{ { 1943, 97 }, 1, 10, "A", "Azuremyst Isle", "Isla Bruma Azur", "BC" },
	{ { 1950, 106 }, 10, 20, "A", "Bloodmyst Isle", "Isla Bruma de Sangre", "BC" },
	-- Terrallende
	{ { 1944, 100 }, 58, 63, "C", "Hellfire Peninsula", "Península del Fuego Infernal", "OUT" },
	{ { 1946, 102 }, 60, 64, "C", "Zangarmarsh", "Marisma de Zangar", "OUT" },
	{ { 1952, 108 }, 62, 65, "C", "Terokkar Forest", "Bosque de Terokkar", "OUT" },
	{ { 1951, 107 }, 64, 67, "C", "Nagrand", "Nagrand", "OUT" },
	{ { 1949, 105 }, 65, 68, "C", "Blade's Edge Mountains", "Montañas Filospada", "OUT" },
	{ { 1953, 109 }, 67, 70, "C", "Netherstorm", "Tormenta Abisal", "OUT" },
	{ { 1948, 104 }, 67, 70, "C", "Shadowmoon Valley", "Valle Sombraluna", "OUT" },
	-- Rasganorte
	{ { 114 }, 68, 72, "C", "Borean Tundra", "Tundra Boreal", "NR" },
	{ { 117 }, 68, 72, "C", "Howling Fjord", "Fiordo Aquilonal", "NR" },
	{ { 115 }, 71, 75, "C", "Dragonblight", "Cementerio de Dragones", "NR" },
	{ { 116 }, 73, 75, "C", "Grizzly Hills", "Colinas Pardas", "NR" },
	{ { 121 }, 74, 77, "C", "Zul'Drak", "Zul'Drak", "NR" },
	{ { 119 }, 76, 78, "C", "Sholazar Basin", "Cuenca de Sholazar", "NR" },
	{ { 127 }, 77, 80, "C", "Crystalsong Forest", "Bosque Canto de Cristal", "NR" },
	{ { 120 }, 77, 80, "C", "The Storm Peaks", "Las Cumbres Tormentosas", "NR" },
	{ { 118 }, 77, 80, "C", "Icecrown", "Corona de Hielo", "NR" },
}
Z.ZONES = ZONES

-- Regiones de cada versión del juego
local REGIONS = {
	VANILLA = { AZ = true }, FOREVER = { AZ = true },
	TBC = { AZ = true, BC = true, OUT = true },
	WRATH = { AZ = true, BC = true, OUT = true, NR = true },
}

function Z.Available() return REGIONS[API.FLAVOR] ~= nil end

local function Faction()
	local f = API.Clean(API.Call(_G.UnitFactionGroup, "player"))
	return (f == "Alliance" and "A") or (f == "Horde" and "H") or nil
end

local function Entry(z)
	local lang = TS.lang == "en" and 5 or 6
	return { ids = z[1], min = z[2], max = z[3], faction = z[4], name = z[lang], en = z[5], es = z[6], region = z[7] }
end

-- Zonas para un nivel, de la mejor a la peor: tu nivel cerca del centro de su rango y de tu facción
function Z:Suggest(level, max)
	local regions = REGIONS[API.FLAVOR]
	if not regions then return {} end
	level = tonumber(level) or num(API.Call(_G.UnitLevel, "player")) or 1
	local fac = Faction()
	local out = {}
	for _, z in ipairs(ZONES) do
		local lo, hi, f = z[2], z[3], z[4]
		if regions[z[7]] and level >= lo and level <= hi - 1 and (f == "C" or not fac or f == fac) then
			local e = Entry(z)
			local mid = (lo + hi) / 2
			e.score = math.abs(level - mid) - (f == fac and 1.5 or 0)
			out[#out + 1] = e
		end
	end
	table.sort(out, function(a, b)
		if a.score ~= b.score then return a.score < b.score end
		return a.name < b.name
	end)
	if max then for i = #out, max + 1, -1 do out[i] = nil end end
	return out
end

-- Zona en la que estás (si está en la lista)
function Z:Current()
	local regions = REGIONS[API.FLAVOR]
	if not regions then return nil end
	local CM = _G.C_Map
	local id = CM and CM.GetBestMapForUnit and tonumber(API.Clean(API.Call(CM.GetBestMapForUnit, "player")))
	local text = API.Clean(API.Call(_G.GetRealZoneText))
	for _, z in ipairs(ZONES) do
		if regions[z[7]] then
			for _, zid in ipairs(z[1]) do if id and zid == id then return Entry(z) end end
		end
	end
	if type(text) == "string" and text ~= "" then
		for _, z in ipairs(ZONES) do
			if regions[z[7]] and (z[5] == text or z[6] == text) then return Entry(z) end
		end
	end
	return nil
end

-- ¿La zona en la que estás ya se te queda pequeña?
function Z:CurrentTooLow(level)
	local c = self:Current()
	return c and level and level > c.max + 1 or false
end

function Z:PrintSuggest(level)
	level = tonumber(level) or num(API.Call(_G.UnitLevel, "player")) or 1
	local list = self:Suggest(level, 6)
	if #list == 0 then TS.Print(TS.L.ZN_NONE) return end
	local parts = {}
	for i, z in ipairs(list) do parts[i] = string.format("%s (%d-%d)", z.name, z.min, z.max) end
	TS.Print(string.format(TS.L.ZN_CHAT, level, table.concat(parts, ", ")))
	local c = self:Current()
	if c then TS.Print(string.format(TS.L.ZN_HERE, c.name, c.min, c.max)) end
end
