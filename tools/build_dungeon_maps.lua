-- Allegro - genera DungeonGuide/Data/Maps.lua
--
-- Uso: lua5.1 tools/build_dungeon_maps.lua <carpeta con los datos de origen> > DungeonGuide/Data/Maps.lua
--
-- Lee las tablas de datos de mazmorras (plantas con su rectángulo en el mundo,
-- texturas del minimapa del juego colocadas en cada planta, rutas dibujadas,
-- salas con nombre y encuentros de jefes) y escribe una versión reducida con
-- solo inglés y español, emparejada con los identificadores de DungeonGuide.
-- Los datos de origen se cargan en un entorno vacío (sin acceso a io/os).
-- Licencia de los datos: ver DungeonGuide/Data/LICENSE.txt.

local SRC = assert(arg[1], "falta la carpeta de origen")
local FILES = { "Dungeons", "Floors", "Encounters", "DefaultRoutes", "Rooms", "Pictures", "Minimaps", "Entrances" }

local DR = {}
for _, name in ipairs(FILES) do
	local path = SRC .. "/Data/" .. name .. ".lua"
	local chunk = assert(loadfile(path))
	setfenv(chunk, {}) -- sin librerías: solo datos
	chunk("source", DR)
end

-- Clave de origen -> id de DungeonGuide (con #ala para las mazmorras con alas)
local KEYS = {
	ragefire = "ragefire", hallofthanes = "hallofthanes", ruinsoflordaeron = "ruinsoflordaeron",
	deadmines = "deadmines", wailingcaverns = "wailing", shadowfang = "shadowfang",
	excavationsite = "excavationsite", blackfathom = "blackfathom", stockade = "stockade",
	dalaran = "dalaran", razorfenkraul = "razorfenkraul", gnomeregan = "gnomeregan",
	sm_graveyard = "scarlet#1", sm_library = "scarlet#2", sm_armory = "scarlet#3", sm_cathedral = "scarlet#4",
	drownedcity = "drownedcity", razorfendowns = "razorfendowns", kroldok = "kroldok", uldaman = "uldaman",
	zulfarrak = "zulfarrak", alcazprison = "alcazprison", maraudon = "maraudon", sunkentemple = "sunkentemple",
	blackrockdepths = "brd", diremaul_east = "diremaul#1", diremaul_west = "diremaul#2", diremaul_north = "diremaul#3",
	lowerblackrock = "brs#1", upperblackrock = "brs#2", blackmawhold = "blackmaw", scholomance = "scholomance",
	stratholme = "stratholme", shapersterrace = "shaperterrace", moltencore = "moltencore", onyxia = "onyxia",
	blackwinglair = "blackwinglair", zulgurub = "zulgurub", ruinsofahnqiraj = "aq20", templeofahnqiraj = "aq40",
	naxxramas = "naxxramas",
}

local ASPECT = 668 / 1002
local REACH, SLACK = 0.06, 0.012 -- un jefe a más de REACH (anchos de mapa) de la línea principal no está en ella

---------------------------------------------------------------------------
-- Salida
---------------------------------------------------------------------------
local out = {}
local function w(s) out[#out + 1] = s end

local function num(x, dec)
	if math.floor(x) == x and math.abs(x) < 1e9 then return tostring(x) end
	local s = string.format("%." .. (dec or 4) .. "f", x)
	s = s:gsub("0+$", ""):gsub("%.$", "")
	if s == "-0" then s = "0" end
	return s
end

-- Los textos no citan fuentes externas (ver Data/LICENSE.txt para la atribución)
local SCRUB = {
	{ "lugar según un solo addon, no está en la partida en vídeo", "lugar aproximado" },
	{ "place from one addon only, not in the video run", "place approximate" },
	{ "lugar según un addon, no visto en vídeos", "lugar aproximado" },
	{ "place from one addon, not seen in videos", "place approximate" },
	{ "Ruta aproximada según una partida en vídeo y un addon", "Ruta aproximada" },
	{ "Rough route from one video run and one addon", "Rough route" },
	{ " %(según warcraft%.wiki%.gg%)", "" },
	{ " %(per warcraft%.wiki%.gg%)", "" },
	{ "usa las pestañas de nivel", "usa los botones de planta" },
	{ "use the level tabs", "use the floor buttons" },
}
local scrubbed = 0
local function scrub(s)
	for _, r in ipairs(SCRUB) do
		local n
		s, n = s:gsub(r[1], r[2])
		scrubbed = scrubbed + n
	end
	if s:lower():find("addon") or s:lower():find("wiki") then io.stderr:write("AVISO: texto con fuente: " .. s .. "\n") end
	return s
end

local function str(s) return string.format("%q", scrub(s)) end

local function nums(list, dec)
	local t = {}
	for i, v in ipairs(list) do t[i] = num(v, dec) end
	return table.concat(t, ",")
end

-- Nombre en inglés y, si cambia, en español
local function names(t, field)
	field = field or "name"
	local en, es = t[field], t[field .. "ES"]
	local s = field == "name" and "n=" .. str(en) or "t=" .. str(en)
	if es and es ~= en then s = s .. (field == "name" and ",es=" or ",tes=") .. str(es) end
	return s
end

---------------------------------------------------------------------------
-- Cálculos sobre la ruta
---------------------------------------------------------------------------
local function pathLength(pts)
	local len = 0
	for j = 3, #pts - 1, 2 do
		local dx, dy = pts[j] - pts[j - 2], (pts[j + 1] - pts[j - 1]) * ASPECT
		len = len + math.sqrt(dx * dx + dy * dy)
	end
	return len
end

-- t0/t1 de cada tramo principal: fracción del recorrido total donde empieza y acaba
local function progress(route)
	local total, lens = 0, {}
	for i, p in ipairs(route.paths) do
		if p.kind == "main" then lens[i] = pathLength(p.pts) total = total + lens[i] end
	end
	local run = 0
	for i, p in ipairs(route.paths) do
		if p.kind == "main" then
			p.t0 = total > 0 and run / total or 0
			run = run + lens[i]
			p.t1 = total > 0 and run / total or 1
		end
	end
end

local function onFloor(e, floor)
	if e.floor == floor then return true end
	for _, f in ipairs(e.alt or {}) do if f == floor then return true end end
	return false
end

-- Punto del recorrido principal en que se llega a una parada: la primera pasada
-- cerca de ella (un pasillo de ida y vuelta cuenta a la ida).
local function reach(route, x, y, floor)
	local passes, closest = {}, nil
	for _, p in ipairs(route.paths) do
		local pts = p.pts
		if p.kind == "main" and #pts >= 4 and p.floor == floor then
			local len = pathLength(pts)
			local run = 0
			for j = 3, #pts - 1, 2 do
				local ax, ay = pts[j - 2], pts[j - 1] * ASPECT
				local dx, dy = pts[j] - ax, pts[j + 1] * ASPECT - ay
				local seg = math.sqrt(dx * dx + dy * dy)
				local len2 = dx * dx + dy * dy
				local py = y * ASPECT
				local f = len2 > 0 and math.max(0, math.min(1, ((x - ax) * dx + (py - ay) * dy) / len2)) or 0
				local d = math.sqrt((ax + dx * f - x) ^ 2 + (ay + dy * f - py) ^ 2)
				local t = p.t0 + (len > 0 and (run + f * seg) / len or 0) * (p.t1 - p.t0)
				passes[#passes + 1] = { t = t, d = d }
				if not closest or d < closest then closest = d end
				run = run + seg
			end
		end
	end
	if not closest then return nil end
	if closest > REACH then
		-- lejos de la línea: solo sirve para ordenar (el punto de la línea más cercano)
		local near
		for _, pass in ipairs(passes) do
			if pass.d == closest then near = pass.t break end
		end
		return nil, near
	end
	local best
	for _, pass in ipairs(passes) do
		if pass.d <= closest + SLACK then
			if not best or pass.d < best.d then best = pass end
		elseif best then
			break
		end
	end
	return best and best.t
end

---------------------------------------------------------------------------
-- Escritura
---------------------------------------------------------------------------
w("-- DungeonGuide - Mapas de las mazmorras (generado por tools/build_dungeon_maps.lua: no editar a mano)")
w("--")
w("-- floors[uiMapID] = { n, es, w = { minX, minY, maxX, maxY } (x norte, y oeste) o f = { a..f } (planta girada:")
w("--   u = a*norte + b*oeste + c, v = d*norte + e*oeste + f), tiles = 12 texturas del mapa del juego (4x3 de 256 px),")
w("--   art = texturas del minimapa del juego { id, x, y, ancho, alto (px del mapa de 1002x668), 8 coordenadas de")
w("--   textura (arriba izq., abajo izq., arriba der., abajo der.), subcapa } }")
w("-- encounters[instancia] = { { ids, n, es }, ... } en el orden del juego")
w("-- dungeons[id o id#ala] = { floors, lv = { mín, máx } (Forever), paths = { { k = main|side, fl, t0, t1, ti, p } },")
w("--   stops = { { k = boss|rare|optional, fl, x, y, n, es, enc, t (punto de la ruta, 0-1), tn (el más cercano si")
w("--   queda lejos de la línea: solo para ordenar), no, noes } }, notes = { { fl, x, y, t, tes } },")
w("--   links = { { fl, x, y, to, l } }, rooms = { { n, es, b = { { fl, u, v, ancho, alto, ángulo } } } } }")
w("-- La licencia de estos datos está en Data/LICENSE.txt.")
w("")
w("--")
w("-- Para no ocupar memoria con todas las mazmorras a la vez, lo pesado de cada una (recorrido, jefes, salas y")
w("-- texturas de sus plantas) va como texto en S[id] y se convierte en tabla la primera vez que se pide algo")
w("-- que no está en su índice (floors, lv, instance). Ver el final del archivo.")
w("")
w("local _, TS = ...; local ns = TS.DG")
w("local M = { floors = {}, encounters = {}, dungeons = {}, portals = {} }")
w("ns.Maps = M")
w("local F, E, D, S = M.floors, M.encounters, M.dungeons, {}")
w("")

-- Plantas usadas
local byKey, usedFloors, floorOrder = {}, {}, {}
for _, d in ipairs(DR.Dungeons) do
	byKey[d.key] = d
	for _, fl in ipairs(d.floors) do
		if not usedFloors[fl] then usedFloors[fl] = true floorOrder[#floorOrder + 1] = fl end
	end
end
table.sort(floorOrder)

local nArt, floorSrc = 0, {}
for _, fl in ipairs(floorOrder) do
	local info = DR.Floors[fl]
	if info then
		local parts = { names(info) }
		if info.frame then
			parts[#parts + 1] = "f={" .. nums(info.frame, 10) .. "}"
		elseif info.world then
			parts[#parts + 1] = "w={" .. nums(info.world, 2) .. "}"
		end
		if info.tiles and #info.tiles == 12 then parts[#parts + 1] = "tiles={" .. nums(info.tiles) .. "}" end
		local art = DR.MinimapArt and DR.MinimapArt[fl]
		if art and #art > 0 then
			local rows = {}
			for _, a in ipairs(art) do
				rows[#rows + 1] = "{" .. num(a[1]) .. "," .. num(a[2], 1) .. "," .. num(a[3], 1) .. "," .. num(a[4], 1) .. ","
					.. num(a[5], 1) .. "," .. nums({ a[6], a[7], a[8], a[9], a[10], a[11], a[12], a[13] }, 4) .. "," .. num(a[14] or 0) .. "}"
				nArt = nArt + 1
			end
			parts[#parts + 1] = "art={\n\t" .. table.concat(rows, ",\n\t") .. "}"
		end
		floorSrc[fl] = ("[%d] = { %s }"):format(fl, table.concat(parts, ", "))
	end
end

-- Encuentros por instancia
local instances = {}
for iid in pairs(DR.Encounters) do instances[#instances + 1] = iid end
table.sort(instances)
for _, iid in ipairs(instances) do
	local rows = {}
	for _, e in ipairs(DR.Encounters[iid]) do
		rows[#rows + 1] = "{ ids={" .. nums(e.ids) .. "}, " .. names(e) .. " }"
	end
	w(("E[%d] = {\n\t%s }"):format(iid, table.concat(rows, ",\n\t")))
end
w("")

-- Mazmorras
-- Algunas mazmorras traen varias rutas con nombre ({ { id = "default:full", ... }, ... }): se usa la
-- completa ("full" o "both"), y en las que tienen dos lados que son alas en la guía (Stratholme),
-- cada lado va a su ala.
local SIDES = { stratholme = { ["default:living"] = "stratholme#1", ["default:undead"] = "stratholme#2" } }
local PREFER = { "full", "both" }
local byKeyAlias = {}
for key, r in pairs(DR.DefaultRoutes) do
	if r[1] and not r.paths then
		local sides = SIDES[key]
		if sides then
			for _, one in ipairs(r) do
				local id = sides[one.id]
				if id then
					local alias = key .. "@" .. one.id
					DR.DefaultRoutes[alias] = one
					KEYS[alias] = id
					byKeyAlias[alias] = key
				end
			end
			DR.DefaultRoutes[key] = nil
		else
			local pick = r[1]
			for _, want in ipairs(PREFER) do
				for _, one in ipairs(r) do
					if one.id and one.id:find(":" .. want .. "$") then pick = one break end
				end
				if pick ~= r[1] then break end
			end
			DR.DefaultRoutes[key] = pick
		end
	end
end
local keys = {}
for k in pairs(DR.DefaultRoutes) do keys[#keys + 1] = k end
table.sort(keys)
local nStops, nRooms, missing = 0, 0, {}
for _, key in ipairs(keys) do
	local id = KEYS[key]
	local d = byKey[key] or byKey[byKeyAlias[key]]
	local roomKey = byKeyAlias[key] or key
	if not id or not d then
		missing[#missing + 1] = key
	else
		local r = DR.DefaultRoutes[key]
		r.paths, r.stops = r.paths or {}, r.stops or {}
		progress(r)
		w(("D[%q] = { floors = {%s}, lv = {%s}, instance = %d }"):format(id, nums(d.floors), nums(d.levels), d.instanceID))
		-- lo pesado, a un texto aparte
		local main = out
		out = {}
		w("{")
		w("\tpaths = {")
		for _, p in ipairs(r.paths) do
			local s = ("\t\t{ k=%q, fl=%d"):format(p.kind, p.floor)
			if p.kind == "main" then s = s .. ", t0=" .. num(p.t0) .. ", t1=" .. num(p.t1) end
			if p.title then s = s .. ", ti=" .. str(p.title) end
			w(s .. ", p={" .. nums(p.pts) .. "} },")
		end
		w("\t},")
		w("\tstops = {")
		for _, st in ipairs(r.stops) do
			local s = ("\t\t{ k=%q, fl=%d, x=%s, y=%s, %s"):format(st.kind, st.floor, num(st.x), num(st.y), names(st))
			if st.alt then s = s .. ", alt={" .. nums(st.alt) .. "}" end
			if st.encounters then s = s .. ", enc={" .. nums(st.encounters) .. "}" end
			local t, tn = reach(r, st.x, st.y, st.floor)
			if t then s = s .. ", t=" .. num(t) elseif tn then s = s .. ", tn=" .. num(tn) end
			if st.note then
				s = s .. ", no=" .. str(st.note)
				if st.noteES and st.noteES ~= st.note then s = s .. ", noes=" .. str(st.noteES) end
			end
			w(s .. " },")
			nStops = nStops + 1
		end
		w("\t},")
		if r.notes and #r.notes > 0 then
			w("\tnotes = {")
			for _, n in ipairs(r.notes) do
				w(("\t\t{ fl=%d, x=%s, y=%s, %s },"):format(n.floor, num(n.x), num(n.y), names(n, "text")))
			end
			w("\t},")
		end
		if r.links and #r.links > 0 then
			local rows = {}
			for _, l in ipairs(r.links) do
				rows[#rows + 1] = ("{ fl=%d, x=%s, y=%s, to=%d, l=%s }"):format(l.floor, num(l.x), num(l.y), l.to, str(l.label or ""))
			end
			w("\tlinks = {\n\t\t" .. table.concat(rows, ",\n\t\t") .. " },")
		end
		local rooms = DR.Rooms and DR.Rooms[roomKey]
		if rooms and #rooms > 0 then
			w("\trooms = {")
			for _, room in ipairs(rooms) do
				local boxes = {}
				for _, b in ipairs(room.boxes) do
					boxes[#boxes + 1] = "{" .. num(b[1]) .. "," .. num(b[2]) .. "," .. num(b[3]) .. "," .. num(b[4], 1) .. "," .. num(b[5], 1) .. "," .. num(b[6] or 0, 3) .. "}"
				end
				w(("\t\t{ %s, b={%s} },"):format(names(room), table.concat(boxes, ",")))
				nRooms = nRooms + 1
			end
			w("\t},")
		end
		-- plantas de esta mazmorra
		local fls = {}
		for _, fl in ipairs(d.floors) do
			if floorSrc[fl] then
				fls[#fls + 1] = "\t" .. floorSrc[fl]
				-- (dos lados de la misma mazmorra comparten plantas: cada uno lleva las suyas)
				if not byKeyAlias[key] then floorSrc[fl] = nil end
			end
		end
		if #fls > 0 then w("\tF = {\n" .. table.concat(fls, ",\n") .. " },") end
		w("}")
		local src = table.concat(out, "\n")
		assert(not src:find("]====]", 1, true))
		out = main
		w(("S[%q] = [====[\n%s\n]====]"):format(id, src))
	end
end
w("")
-- Plantas sueltas (de mazmorras sin recorrido): directamente en la tabla
for _, fl in ipairs(floorOrder) do
	if floorSrc[fl] then w("F" .. floorSrc[fl]) end
end
w("")

-- Puertas de las alas (Monasterio Escarlata, La Masacre): punto del mapa de zona en
-- que estabas justo antes de la pantalla de carga -> ala
if DR.WingPortals then
	local iids = {}
	for iid in pairs(DR.WingPortals) do iids[#iids + 1] = iid end
	table.sort(iids)
	for _, iid in ipairs(iids) do
		local wp = DR.WingPortals[iid]
		local rows = {}
		for _, p in ipairs(wp) do
			local id = KEYS[p.key] or p.key
			rows[#rows + 1] = ("{ wing=%s, x=%s, y=%s }"):format(id:match("#(%d+)$") or "1", num(p.x), num(p.y))
		end
		w(("M.portals[%d] = { map=%d, w=%s, h=%s,\n\t%s }"):format(iid, wp.map, num(wp.w, 1), num(wp.h, 1), table.concat(rows, ",\n\t")))
	end
end

w([[

-- Carga perezosa: la primera vez que se pide algo de una mazmorra (o de una de sus plantas) que no
-- está en su índice, su texto se convierte en tabla (en un entorno vacío) y se suelta.
local owner = {} -- planta -> mazmorra
for id, d in pairs(D) do
	for _, fl in ipairs(d.floors) do owner[fl] = owner[fl] or id end
end

local function Build(id)
	local d, src = D[id], S[id]
	if not d then return end
	setmetatable(d, nil)
	if not src then return end
	S[id] = nil
	local fn = loadstring and loadstring("return " .. src, "Maps " .. id)
	if not fn then return end
	if setfenv then setfenv(fn, {}) end
	local ok, data = pcall(fn)
	if not ok or type(data) ~= "table" then return end
	for fl, info in pairs(data.F or {}) do rawset(F, fl, info) end
	data.F = nil
	for k, v in pairs(data) do rawset(d, k, v) end
end
M.Build = Build

-- ¿Cuántas mazmorras se han convertido ya? (para /allegro rendimiento y el simulador)
function M.Loaded()
	local n, total = 0, 0
	for id in pairs(D) do
		total = total + 1
		if not S[id] then n = n + 1 end
	end
	return n, total
end

for id, d in pairs(D) do
	setmetatable(d, { __index = function(t, k)
		Build(id)
		return rawget(t, k)
	end })
end
setmetatable(F, { __index = function(t, fl)
	local id = owner[fl]
	if id and S[id] then Build(id) end
	return rawget(t, fl)
end })]])

io.write(table.concat(out, "\n"), "\n")
io.stderr:write(("textos limpiados %d · "):format(scrubbed))
io.stderr:write(("plantas %d · texturas de minimapa %d · instancias con encuentros %d · paradas %d · salas %d%s\n"):format(
	#floorOrder, nArt, #instances, nStops, nRooms, #missing > 0 and (" · sin emparejar: " .. table.concat(missing, ", ")) or ""))
