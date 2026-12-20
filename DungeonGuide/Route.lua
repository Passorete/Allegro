-- DungeonGuide - Ruta
--
-- Una ruta es la lista ordenada de pasos de una mazmorra (o de un ala):
--   Entrada -> [puntos de ruta] -> Jefe 1 -> [puntos] -> Jefe 2 -> ... -> Fin
-- Cada paso puede tener coordenadas en una planta del mapa (uiMapID, x, y),
-- avisos de peligro y botín. Sin Diario (Forever, Classic) los jefes salen de
-- los datos estáticos y, si hay ruta calculada (Data/Geo.lua), cada jefe trae
-- su tramo de camino desde el paso anterior (leg) y sus ID de PNJ (npcs).

local _, TS = ...; local ns = TS.DG
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local Norm, Try = ns.Norm, ns.Try

local Route = {}
ns.Route = Route

local END_KEY = "__end"
local MatchBossStep -- (más abajo)
local PROGRESS_TTL = 3 * 60 * 60 -- el progreso guardado caduca a las 3 horas

---------------------------------------------------------------------------
-- Alas: combinación de las instancias del Diario con los datos estáticos
---------------------------------------------------------------------------
local function StaticWings(sd)
	if not sd then return {} end
	if sd.wings then return sd.wings end
	return { { name = nil, bosses = sd.bosses or {}, dangers = sd.dangers or {} } }
end

local function CountCommonBosses(encounters, staticWing)
	local names = {}
	for _, b in ipairs(staticWing.bosses or {}) do names[Norm(b.name)] = true end
	local n = 0
	for _, e in ipairs(encounters) do if names[Norm(e.name)] then n = n + 1 end end
	return n
end

function Route:GetWings(dungeon)
	local wings = {}
	local swings = StaticWings(dungeon.static)
	local used = {}

	for idx, jid in ipairs(dungeon.journalIDs or {}) do
		local encounters = ns.Journal:GetEncounters(jid)
		local info = ns.Journal:GetInstanceInfo(jid)
		local wing = { journalID = jid, name = info and info.name, encounters = encounters }
		-- Emparejar con un ala estática: por nombres de jefes, o por posición
		local best, bestScore = nil, 0
		for sIdx, sw in ipairs(swings) do
			if not used[sIdx] then
				local score = CountCommonBosses(encounters, sw)
				if score > bestScore then best, bestScore = sIdx, score end
			end
		end
		if not best and #swings == #dungeon.journalIDs and not used[idx] then best = idx end
		if not best and #swings == 1 and #dungeon.journalIDs == 1 then best = 1 end
		if best then
			used[best] = true
			wing.static = swings[best]
			if #dungeon.journalIDs > 1 and not wing.name then wing.name = swings[best].name end
		end
		table.insert(wings, wing)
	end

	-- Sin Diario: solo datos estáticos
	if #wings == 0 then
		for _, sw in ipairs(swings) do
			table.insert(wings, { name = sw.name, static = sw, encounters = {} })
		end
	end
	if #wings == 0 then
		table.insert(wings, { name = nil, encounters = {} })
	end
	return wings
end

---------------------------------------------------------------------------
-- Construcción
---------------------------------------------------------------------------
local function AttachDangers(steps, bossSteps, staticWing, staticDungeon, startStep)
	local function findStep(at)
		if not at then return startStep end
		local key = Norm(at)
		for _, st in ipairs(bossSteps) do
			if Norm(st.bossName) == key or (st.staticName and Norm(st.staticName) == key) then return st end
		end
		return startStep
	end

	local list = {}
	for _, dgr in ipairs(staticWing and staticWing.dangers or {}) do table.insert(list, dgr) end
	if staticDungeon and staticDungeon.wings and staticDungeon.dangers then
		for _, dgr in ipairs(staticDungeon.dangers) do table.insert(list, dgr) end
	end
	for _, dgr in ipairs(list) do
		local st = findStep(dgr.at)
		st.dangers = st.dangers or {}
		table.insert(st.dangers, { text = dgr.text })
	end
end

-- Empareja los jefes del Diario (en el idioma del cliente) con los datos
-- estáticos (en inglés). Primero por nombre; los que no coincidan se asignan
-- por orden sin cruzar los ya emparejados. Así funciona en clientes en español.
local function AlignStatic(encounters, sbosses)
	local result, usedStatic, byName = {}, {}, {}
	for i, b in ipairs(sbosses) do byName[Norm(b.name)] = i end
	for i, e in ipairs(encounters) do
		local si = byName[Norm(e.name)]
		if si and not usedStatic[si] then result[i] = si; usedStatic[si] = true end
	end
	local lastStatic = 0
	for i = 1, #encounters do
		if result[i] then
			lastStatic = result[i]
		else
			-- límite superior: el siguiente jefe ya emparejado
			local upper = #sbosses + 1
			for j = i + 1, #encounters do
				if result[j] then upper = result[j] break end
			end
			-- Preferir jefes normales: los raros suelen faltar en el Diario.
			for _, allowRare in ipairs({ false, true }) do
				for si = lastStatic + 1, upper - 1 do
					if not usedStatic[si] and (allowRare or not sbosses[si].rare) then
						result[i] = si; usedStatic[si] = true; lastStatic = si
						break
					end
				end
				if result[i] then break end
			end
		end
	end
	return result
end

---------------------------------------------------------------------------
-- Mapas de las plantas (Data/Maps.lua): orden de la ruta dibujada, posición de
-- cada jefe en su planta, IDs de encuentro y nombres en español
---------------------------------------------------------------------------
-- Nombre o texto en el idioma de Allegro (2.0.0: inglés de base; español si se elige o el juego está en español)
function Route.Loc(en, es) return (TS.lang == "es" and es) or en end

-- Datos de mapa de la mazmorra o del ala; shared = los comparten todas sus alas
function Route:MapFor(dungeon, wingIndex)
	local M, sd = ns.Maps, dungeon and dungeon.static
	if not (M and sd) then return nil end
	local own = M.dungeons[sd.id .. "#" .. (wingIndex or 1)]
	if own then return own, false end
	local md = M.dungeons[sd.id]
	return md, md ~= nil and #StaticWings(sd) > 1
end

local function HasID(list, id)
	for _, v in ipairs(list or {}) do if v == id then return true end end
	return false
end

local function MergeIDs(a, b)
	if not a then return b end
	if not b then return a end
	local out = {}
	for _, v in ipairs(a) do table.insert(out, v) end
	for _, v in ipairs(b) do if not HasID(out, v) then table.insert(out, v) end end
	return out
end

-- IDs de encuentro del juego para un jefe de la instancia, por su nombre (inglés o español)
function Route:EncounterIDs(instanceID, name)
	local list = ns.Maps and instanceID and ns.Maps.encounters[instanceID]
	if not list or not name then return nil end
	local n = Norm(name)
	for _, e in ipairs(list) do
		if Norm(e.n) == n or (e.es and Norm(e.es) == n) then return e.ids end
	end
end

-- Nombre del encuentro del juego en el idioma del cliente (y en inglés)
function Route:EncounterName(instanceID, encounterID)
	local list = ns.Maps and instanceID and ns.Maps.encounters[instanceID]
	for _, e in ipairs(list or {}) do
		if HasID(e.ids, encounterID) then return Route.Loc(e.n, e.es), e.n end
	end
end

-- Empareja los jefes estáticos con las paradas del mapa y añade las que faltan
-- (si el mapa es solo de esta ala). El orden de los jefes que ya había no
-- cambia (es el del camino calculado); los añadidos se colocan según el
-- recorrido dibujado, tras el jefe que queda antes en él.
local function ApplyMap(route, md, bosses, shared, instanceID)
	local stops = md.stops or {}
	local okey, last = {}, 0
	for i, sp in ipairs(stops) do
		okey[i] = sp.t or sp.tn or (last + 0.0001) -- sin línea en su planta: tras la anterior
		last = okey[i]
	end
	local used = {}
	local function findStop(b, ids)
		local n = Norm(b.bossName)
		for i, sp in ipairs(stops) do
			if not used[i] and (Norm(sp.n) == n or (sp.es and Norm(sp.es) == n)) then return i end
		end
		for i, sp in ipairs(stops) do
			if not used[i] and sp.enc and ids then
				for _, id in ipairs(sp.enc) do if HasID(ids, id) then return i end end
			end
		end
	end
	for _, b in ipairs(bosses) do
		local ids = Route:EncounterIDs(instanceID, b.bossName)
		local si = findStop(b, ids)
		b.encounterIDs = ids
		if si then
			used[si] = true
			local sp = stops[si]
			b.mapStop = sp
			b.encounterIDs = MergeIDs(ids, sp.enc)
			b.sortKey = okey[si]
			b.mapName = Route.Loc(sp.n, sp.es)
			if not b.note and sp.no then b.note = Route.Loc(sp.no, sp.noes) end
		end
	end
	if shared then return end
	for i, sp in ipairs(stops) do
		if not used[i] then
			local extra = {
				bossName = sp.n, staticName = sp.n, mapStop = sp, mapName = Route.Loc(sp.n, sp.es),
				note = sp.no and Route.Loc(sp.no, sp.noes), rare = (sp.k == "rare") or nil,
				optional = (sp.k == "optional") or nil, encounterIDs = sp.enc, sortKey = okey[i], fromMap = true,
			}
			-- tras el último jefe que el recorrido pasa antes (o al principio)
			local at = 0
			for j, b in ipairs(bosses) do
				if b.sortKey and b.sortKey <= extra.sortKey then at = j end
			end
			table.insert(bosses, at + 1, extra)
		end
	end
end

-- Misiones de la mazmorra para tu facción (side = "A" Alianza, "H" Horda, nil las dos)
function Route:QuestsFor(sd)
	local out = {}
	local faction = UnitFactionGroup and UnitFactionGroup("player")
	local mine = faction == "Alliance" and "A" or faction == "Horde" and "H" or nil
	for _, q in ipairs(sd and sd.quests or {}) do
		if not q.side or not mine or q.side == mine then out[#out + 1] = q end
	end
	return out
end

function Route.QuestLine(q)
	local side = q.side == "A" and "|cff4f8fffA|r " or q.side == "H" and "|cffe04040H|r " or ""
	local from = q.from and (" |cff999999(" .. q.from .. ")|r") or ""
	return ("• %s%s%s%s"):format(side, q.name or "?", from, q.text and (": " .. q.text) or "")
end

-- Texto de un paso de jefe: dónde está y cómo se hace
function Route.StepNote(step, sep)
	if not step then return "" end
	local note, tactic = step.note, step.tactic
	if note and tactic then return note .. (sep or "\n") .. "|cff9fe08a" .. tactic .. "|r" end
	return note or (tactic and ("|cff9fe08a" .. tactic .. "|r")) or ""
end

function Route:Build(dungeon, wingIndex)
	local route = { dungeon = dungeon, steps = {}, current = 1, done = {} }
	route.wings = self:GetWings(dungeon)

	-- Progreso guardado: { wing = n, t = hora, wings = { [n] = { current, done, start, finished } } }
	local saved = ns.db.progress[dungeon.key]
	if saved and (not saved.wings or (saved.t and (time() - saved.t) > PROGRESS_TTL)) then
		ns.db.progress[dungeon.key] = nil
		saved = nil
	end
	if not wingIndex and ns:IsInsideSelected() then wingIndex = self:DetectWing(route.wings, dungeon) end
	route.wingIndex = wingIndex or (saved and saved.wing) or 1
	if not route.wings[route.wingIndex] then route.wingIndex = 1 end
	local wing = route.wings[route.wingIndex]
	route.wing = wing

	local custom = ns:GetCustom(dungeon)
	local sd = dungeon.static
	local sw = wing.static
	local steps = route.steps

	-- Datos de los jefes: Diario primero, estáticos como respaldo
	local bosses = {}
	local sbosses = sw and sw.bosses or {}

	if wing.journalID and #wing.encounters > 0 then
		local pos = ns.Journal:GetPositions(wing.journalID)
		route.floors = pos.floors
		local align = AlignStatic(wing.encounters, sbosses)
		for i, e in ipairs(wing.encounters) do
			local p = pos.byEncounter[e.journalEncounterID]
			local sb = align[i] and sbosses[align[i]] or nil
			table.insert(bosses, {
				staticName = sb and sb.name,
				bossName = e.name,
				journalID = e.journalID,
				journalEncounterID = e.journalEncounterID,
				dungeonEncounterID = e.dungeonEncounterID,
				uiMapID = p and p.uiMapID, x = p and p.x, y = p and p.y,
				note = sb and sb.note,
				tactic = sb and sb.tactic,
				rare = sb and sb.rare,
				staticLoot = sb and sb.loot,
				description = e.description,
			})
		end
	elseif sw then
		local geo = ns.Nav:GeoFor(dungeon)
		local gw = geo and geo.wings and geo.wings[route.wingIndex]
		local list = sw.bosses or {}
		if gw and gw.order then list = ns.Nav:OrderBosses(list, gw.order) end
		for _, b in ipairs(list) do
			local step = { bossName = b.name, staticName = b.name, note = b.note, tactic = b.tactic, rare = b.rare, optional = b.optional, staticLoot = b.loot }
			step.npcs = geo and geo.npcs and geo.npcs[b.name]
			local flat = gw and gw.legs and gw.legs[b.name]
			if flat then
				step.leg, step.legLen = ns.Nav.LegPoints(flat)
				if step.leg then
					local last = step.leg[#step.leg]
					step.wx, step.wy, step.wz = last[1], last[2], last[3]
				end
			end
			table.insert(bosses, step)
		end
		if geo then
			route.geo, route.geoWing = geo, gw
			for _, ids in pairs(geo.npcs or {}) do
				for _, id in ipairs(ids) do
					route.npcSet = route.npcSet or {}
					route.npcSet[id] = true
				end
			end
		end
		local md, shared = self:MapFor(dungeon, route.wingIndex)
		if md then
			route.map, route.mapShared = md, shared
			route.instanceID = md.instance or (sd and sd.mapIDs and sd.mapIDs[1])
			ApplyMap(route, md, bosses, shared, route.instanceID)
			for _, b in ipairs(bosses) do
				if b.encounterIDs then route.hasEncounterIDs = true break end
			end
		end
	end
	if not route.floors then
		local uiMap = Try(C_Map.GetBestMapForUnit, "player")
		if ns:IsInsideSelected() and uiMap then route.floors = ns.Journal:GetFloors(uiMap) else route.floors = {} end
	end

	-- Posiciones colocadas a mano en el editor
	for _, b in ipairs(bosses) do
		local cp = custom.bossPos[Norm(b.bossName)] or (b.staticName and custom.bossPos[Norm(b.staticName)])
		if cp then b.uiMapID, b.x, b.y, b.customPos = cp.uiMapID, cp.x, cp.y, true end
	end

	-- Paso de entrada
	local tips = {}
	for _, t in ipairs(sd and sd.tips or {}) do table.insert(tips, t) end
	local start = {
		kind = "start",
		title = Tr("Entrada"),
		text = #tips > 0 and table.concat(tips, "\n") or Tr("Entra en la mazmorra y sigue los pasos."),
		quests = Route:QuestsFor(sd),
	}
	if #start.quests > 0 then
		local lines = {}
		for _, q in ipairs(start.quests) do lines[#lines + 1] = Route.QuestLine(q) end
		start.text = start.text .. Tr("\n|cffffd100Misiones:|r\n") .. table.concat(lines, "\n")
	end
	if route.geoWing and route.geoWing.start then
		start.wx, start.wy, start.wz = route.geoWing.start[1], route.geoWing.start[2], route.geoWing.start[3]
	end
	table.insert(steps, start)
	if #bosses == 0 then
		start.text = start.text .. Tr("\n|cffaaaaaaNo hay datos de jefes para esta mazmorra (ni en el Diario ni en la base del addon). Puedes marcar puntos de ruta y peligros con el editor del mapa.|r")
	end

	local function addWaypoints(beforeKey)
		for _, wp in ipairs(custom.waypoints) do
			if wp.before == beforeKey and (wp.wing or 1) == route.wingIndex then
				table.insert(steps, {
					kind = "waypoint", title = wp.text ~= "" and wp.text or Tr("Punto de ruta"),
					uiMapID = wp.uiMapID, x = wp.x, y = wp.y, custom = wp,
				})
			end
		end
	end

	local bossSteps = {}
	for i, b in ipairs(bosses) do
		addWaypoints(Norm(b.bossName))
		b.kind = "boss"
		b.bossIndex = i
		b.displayName = (b.npcs and ns:NpcName(b.npcs[1])) or b.mapName or b.bossName
		b.title = b.displayName .. (b.rare and Tr(" |cff999999(raro)|r") or b.optional and Tr(" |cff999999(opcional)|r") or "")
		table.insert(steps, b)
		table.insert(bossSteps, b)
	end
	addWaypoints(END_KEY)
	table.insert(steps, { kind = "end", title = Tr("¡Mazmorra completada!"), text = Tr("Buen trabajo. Puedes reiniciar con /dg reset.") })

	AttachDangers(steps, bossSteps, sw, sd, start)

	-- Peligros colocados en el mapa
	route.mapDangers = {}
	for _, dgr in ipairs(custom.dangers) do
		if (dgr.wing or 1) == route.wingIndex then
			table.insert(route.mapDangers, dgr)
			for _, st in ipairs(bossSteps) do
				if dgr.before and Norm(st.bossName) == dgr.before then
					st.dangers = st.dangers or {}
					table.insert(st.dangers, { text = dgr.text, custom = true })
				end
			end
		end
	end

	-- Restaurar el progreso de esta ala
	local ws = saved and saved.wings[route.wingIndex]
	if ws then
		for k in pairs(ws.done or {}) do route.done[k] = true end
		for _, st in ipairs(steps) do
			if st.kind == "boss" and route.done[Norm(st.bossName)] then st.completed = true end
		end
		route.current = math.min(ws.current or 1, #steps)
		route.start, route.finished = ws.start, ws.finished
	end
	self:RefreshWishes(route)
	return route
end

-- Nombres en tu idioma aprendidos durante la partida (al seleccionar o matar al jefe)
function Route:UpdateNames(route)
	if not route then return end
	local changed = false
	for _, st in ipairs(route.steps) do
		if st.kind == "boss" and st.npcs then
			local name = ns:NpcName(st.npcs[1])
			if name and name ~= st.displayName then
				st.displayName = name
				st.title = name .. (st.rare and Tr(" |cff999999(raro)|r") or st.optional and Tr(" |cff999999(opcional)|r") or "")
				changed = true
			end
		end
	end
	if changed then ns:Fire("STEP_CHANGED", route, route.steps[route.current]) end
end

function Route:Rebuild(route, wingIndex)
	if not route then return end
	ns:SelectDungeon(route.dungeon, wingIndex or route.wingIndex)
end

---------------------------------------------------------------------------
-- Navegación entre pasos
---------------------------------------------------------------------------
local function Save(route)
	local p = ns.db.progress[route.dungeon.key]
	if not p or not p.wings then
		p = { wings = {} }
		ns.db.progress[route.dungeon.key] = p
	end
	p.wing, p.t = route.wingIndex, time()
	p.wings[route.wingIndex] = {
		current = route.current, done = route.done, start = route.start, finished = route.finished,
	}
end

-- Jefes cuyo botín está en tu lista de deseos
function Route:RefreshWishes(route)
	if not route then return end
	for _, st in ipairs(route.steps) do
		if st.kind == "boss" then
			st.wishItems = nil
			for _, w in pairs(ns.db.wishlist) do
				-- con Diario, por encuentro; sin él (Classic, Forever), por mazmorra y nombre del jefe
				if (w.eid and w.eid == st.journalEncounterID)
					or (not w.eid and w.dkey and w.dkey == route.dungeon.key and w.boss and Norm(w.boss) == Norm(st.bossName)) then
					st.wishItems = st.wishItems or {}
					table.insert(st.wishItems, w)
				end
			end
		end
	end
end

function Route.FormatTime(sec)
	sec = math.max(0, math.floor(sec or 0))
	if sec >= 3600 then return ("%d:%02d:%02d"):format(sec / 3600, (sec % 3600) / 60, sec % 60) end
	return ("%d:%02d"):format(sec / 60, sec % 60)
end

function Route:BestKey(route)
	return route.dungeon.key .. ":" .. route.wingIndex
end

function Route:GetCurrent(route)
	return route and route.steps[route.current]
end

-- Paso anterior que tiene coordenadas (para la brújula interior)
function Route:GetPreviousWithPos(route)
	for i = route.current - 1, 1, -1 do
		local st = route.steps[i]
		if st.x then return st end
	end
end

function Route:SetStep(route, index, silent)
	if not route then return end
	index = math.max(1, math.min(index, #route.steps))
	local changed = index ~= route.current
	route.current = index
	Save(route)
	ns:Fire("STEP_CHANGED", route, route.steps[index])
	if changed and not silent then self:AnnounceStep(route.steps[index]) end
end

function Route:Step(route, delta)
	self:SetStep(route, route.current + delta)
end

-- 1.1.1: la instancia se reinició (o se pide a mano): todas las alas de cero
function Route:ResetRun(route, quiet)
	if not route then return end
	local p = ns.db.progress[route.dungeon.key]
	local zone = p and p.zone
	ns.db.progress[route.dungeon.key] = nil
	self:Reset(route, quiet)
	return zone
end

function Route:Save(route) Save(route) end

-- ¿Ya se marcó como muerto el jefe de este encuentro? (si vuelve a empezar, la instancia es otra)
function Route:IsDoneBoss(route, encounterID, name)
	for _, st in ipairs(route and route.steps or {}) do
		if st.kind == "boss" and st.completed and MatchBossStep(st, encounterID, name) then return true end
	end
	return false
end

function Route:Reset(route, quiet)
	if ns.Arrow and ns.Arrow.ResetOdometer then ns.Arrow:ResetOdometer() end
	route.done = {}
	for _, st in ipairs(route.steps) do st.completed = nil end
	route.current = 1
	route.finished = nil
	route.start = ns:IsInsideSelected() and time() or nil
	Save(route)
	ns:Fire("STEP_CHANGED", route, route.steps[1])
	if not quiet then ns:Print(Tr("Progreso reiniciado.")) end
end

function Route:SetWing(route, wingIndex)
	if not route or wingIndex == route.wingIndex then return end
	Save(route) -- cada ala conserva su progreso
	self:Rebuild(route, wingIndex)
	Save(ns.state.route)
end

-- Ala que tiene una planta, una sala o una puerta que no tiene ninguna otra
local function OnlyWing(dungeon, wings, test)
	local found
	for i = 1, #wings do
		local md, shared = Route:MapFor(dungeon, i)
		if md and not shared and test(md) then
			if found then return nil end
			found = i
		end
	end
	return found
end

-- Puerta usada: dónde estabas fuera justo antes de la pantalla de carga
local function WingFromPortal(dungeon)
	local M, lo = ns.Maps, ns.lastOutdoor
	local iid = dungeon and dungeon.mapID
	local portals = M and iid and M.portals[iid]
	if not (portals and lo and GetTime() - lo.t < 120) then return nil end
	local best, bestD
	for _, p in ipairs(portals) do
		local c, n, w = ns.Nav:MapToWorld(portals.map, p.x, p.y)
		if n and c == lo.c then
			local d = math.sqrt((n - lo.x) ^ 2 + (w - lo.y) ^ 2)
			if not bestD or d < bestD then best, bestD = tonumber(p.wing), d end
		end
	end
	if bestD and bestD <= 25 then return best end
end
Route.WingFromPortal = WingFromPortal

-- ¿En qué ala estamos? Con Diario: según los jefes que sitúa en la planta actual.
-- Sin Diario: la planta del juego o la sala (texto de subzona) que solo tiene un
-- ala, o la puerta por la que entraste.
function Route:DetectWing(wings, dungeon)
	if not wings or #wings < 2 then return nil end
	local uiMap = Try(C_Map.GetBestMapForUnit, "player")
	if uiMap then
		local found = ns.Journal:GetJournalIDsOnUiMap(uiMap)
		for i, w in ipairs(wings) do
			if w.journalID and found[w.journalID] then return i end
		end
	end
	dungeon = dungeon or (ns.state.route and ns.state.route.dungeon)
	if not (dungeon and ns.Maps) then return nil end
	if uiMap then
		local i = OnlyWing(dungeon, wings, function(md) return HasID(md.floors, uiMap) end)
		if i then return i end
	end
	local sub = GetSubZoneText and GetSubZoneText()
	if sub and sub ~= "" then
		local n = Norm(sub)
		local i = OnlyWing(dungeon, wings, function(md)
			for _, room in ipairs(md.rooms or {}) do
				if Norm(room.n) == n or (room.es and Norm(room.es) == n) then return true end
			end
			return false
		end)
		if i then return i end
	end
	return WingFromPortal(dungeon)
end

-- Al entrar/cambiar de planta: elegir el ala cuyo mapa coincide.
function Route:AutoSelectWing(route)
	if not route or #route.wings < 2 or not ns:IsInsideSelected() then return end
	local i = self:DetectWing(route.wings, route.dungeon)
	if i and i ~= route.wingIndex then
		ns:Print(Tr("Ala detectada: %s"), route.wings[i].name or i)
		self:SetWing(route, i)
	end
end

---------------------------------------------------------------------------
-- Avisos
---------------------------------------------------------------------------
local lastWarn = {}

function Route:Warn(text, key)
	if not ns.db.profile.warnings or not text then return end
	key = key or text
	if lastWarn[key] and GetTime() - lastWarn[key] < 45 then return end
	lastWarn[key] = GetTime()
	ns.UI:ShowAlert(text)
	if ns.db.profile.sound then
		PlaySound(SOUNDKIT and SOUNDKIT.RAID_WARNING or 8959, "Master")
	end
	ns:Print(Tr("|cffff5050¡Peligro!|r %s"), text)
end

function Route:AnnounceStep(step)
	if not step then return end
	if step.dangers then
		for _, dgr in ipairs(step.dangers) do self:Warn(dgr.text) end
	end
	if step.wishItems then
		local names = {}
		for _, w in ipairs(step.wishItems) do table.insert(names, w.link or w.name or "?") end
		ns:Print(Tr("|cffffd100★|r %s suelta de tu lista de deseos: %s"), step.displayName or step.bossName, table.concat(names, ", "))
	end
end

-- Aviso guardado por subzona (funciona dentro de la mazmorra porque el
-- nombre de la subzona sí está disponible aunque la posición no).
function Route:AddSubzoneDanger(text)
	local route = ns.state.route
	if not route or not ns:IsInsideSelected() then
		ns:Print(Tr("Tienes que estar dentro de la mazmorra."))
		return
	end
	local sub = GetSubZoneText()
	if not sub or sub == "" then
		ns:Print(Tr("Esta zona no tiene nombre de subzona; usa el editor del mapa (/dg editor)."))
		return
	end
	if not text or text == "" then
		ns:Print(Tr("Uso: /dg danger <texto del aviso>"))
		return
	end
	local custom = ns:GetCustom(route.dungeon)
	custom.zoneDangers[sub] = text
	ns:Print(Tr("Aviso guardado para la subzona «%s»."), sub)
end

ns:On("SUBZONE_CHANGED", function(sub)
	local route = ns.state.route
	if not route or not ns:IsInsideSelected() or not sub or sub == "" then return end
	local custom = ns:GetCustom(route.dungeon)
	local text = custom.zoneDangers[sub]
	if text then Route:Warn(("%s: %s"):format(sub, text), "sub:" .. sub) end
end)

-- Anunciar el paso actual al grupo (o a ti mismo si vas solo)
function Route:AnnounceToParty(route)
	local step = self:GetCurrent(route)
	if not step then ns:Print(Tr("No hay ninguna ruta activa.")) return end
	local channel = (IsInRaid and IsInRaid()) and "RAID" or (IsInGroup and IsInGroup()) and "PARTY" or nil
	local function send(text)
		text = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T[^|]*|t", "")
		if channel then
			SendChatMessage(text:sub(1, 255), channel)
		else
			ns:Print(text)
		end
	end
	local what = step.kind == "boss" and (Tr("Siguiente jefe: ") .. (step.title or "?")) or (step.title or "?")
	send(("[Dungeon Guide] %s (%d/%d)"):format(what, route.current, #route.steps))
	if step.note then send("  " .. step.note) end
	if step.tactic then send(Tr("  Táctica: ") .. step.tactic) end
	if step.leg then
		send((Tr("  Camino: %s (%s)")):format(ns.Nav.FormatDist(step.legLen), ns.Nav:Summary(step.leg, 6)))
	end
	for _, dgr in ipairs(step.dangers or {}) do send(Tr("  PELIGRO: ") .. dgr.text) end
end

---------------------------------------------------------------------------
-- Jefe derrotado -> avance automático
---------------------------------------------------------------------------
local function HasNpc(ids, npcID)
	for _, id in ipairs(ids or {}) do
		if id == npcID then return true end
	end
	return false
end

local function MatchBoss(step, encounterID, name, npcID)
	if step.kind ~= "boss" then return false end
	if npcID and step.npcs then return HasNpc(step.npcs, npcID) end
	if encounterID and step.dungeonEncounterID and step.dungeonEncounterID == encounterID then return true end
	if encounterID and step.encounterIDs and HasID(step.encounterIDs, encounterID) then return true end
	if not name then return false end
	local n = Norm(name)
	return Norm(step.bossName) == n or (step.displayName and Norm(step.displayName) == n) or false
end

MatchBossStep = function(step, encounterID, name) return MatchBoss(step, encounterID, name) end

-- ¿En qué ala (estática) está el jefe con este PNJ?
local function WingOfNpc(route, npcID)
	local npcs = route.geo and route.geo.npcs
	if not (npcID and npcs) then return nil end
	for wi, w in ipairs(route.wings) do
		for _, b in ipairs(w.static and w.static.bosses or {}) do
			if HasNpc(npcs[b.name], npcID) then return wi end
		end
	end
end

-- ¿En qué ala está el encuentro? (por los IDs de encuentro de los mapas)
local function WingOfEncounter(route, encounterID)
	if not encounterID then return nil end
	for wi in ipairs(route.wings) do
		local md, shared = Route:MapFor(route.dungeon, wi)
		if md and not shared then
			for _, sp in ipairs(md.stops or {}) do
				if HasID(sp.enc, encounterID) then return wi end
			end
		end
	end
end

ns:On("BOSS_DEFEATED", function(encounterID, name, npcID)
	local route = ns.state.route
	if not route then return end

	local ok, err = pcall(function()
		-- ¿Es de otra ala? Cambiamos de ala y marcamos allí.
		local hitIndex
		for i, st in ipairs(route.steps) do
			if MatchBoss(st, encounterID, name, npcID) then hitIndex = i break end
		end
		if not hitIndex and #route.wings > 1 then
			local target = WingOfNpc(route, npcID) or WingOfEncounter(route, encounterID)
			for wi, w in ipairs(route.wings) do
				if not target then
					for _, e in ipairs(w.encounters or {}) do
						if (encounterID and e.dungeonEncounterID == encounterID) or Norm(e.name) == Norm(name) then
							target = wi
							break
						end
					end
				end
				if target then break end
			end
			if target and target ~= route.wingIndex then
				Route:SetWing(route, target)
				route = ns.state.route
				for i, st in ipairs(route.steps) do
					if MatchBoss(st, encounterID, name, npcID) then hitIndex = i break end
				end
			end
		end
		-- Mazmorras nuevas sin ID de PNJ ni nombres en tu idioma: un encuentro terminado
		-- dentro de la mazmorra cuenta como el jefe que toca.
		if not hitIndex and encounterID and not npcID and not route.npcSet and not route.hasEncounterIDs
			and ns:IsInsideSelected() then
			local cur = route.steps[route.current]
			if cur and cur.kind == "boss" and not cur.completed then
				hitIndex = route.current
			else
				for i, st in ipairs(route.steps) do
					if st.kind == "boss" and not st.completed and not st.rare then hitIndex = i break end
				end
			end
		end
		if not hitIndex then return end

		local step = route.steps[hitIndex]
		if step.completed then return end
		step.completed = true
		route.done[Norm(step.bossName)] = true
		if npcID and name then ns:RememberNpcName(npcID, name) end
		ns:Print(Tr("|cff00ff00%s derrotado.|r"), step.displayName or step.bossName)

		-- ¿Ala completada? (todos los jefes no raros) -> cronómetro
		if not route.finished then
			local all = true
			for _, st in ipairs(route.steps) do
				if st.kind == "boss" and not st.rare and not st.optional and not st.completed then all = false break end
			end
			if all then
				route.finished = true
				if route.start then
					local dur = time() - route.start
					route.duration = dur
					local key = Route:BestKey(route)
					local best = ns.db.best[key]
					if not best or dur < best then
						ns.db.best[key] = dur
						ns:Print(Tr("Completada en |cffffd100%s|r. |cff00ff00¡Nuevo mejor tiempo!|r%s"), Route.FormatTime(dur),
							best and (Tr(" (antes ") .. Route.FormatTime(best) .. ")") or "")
					else
						ns:Print(Tr("Completada en |cffffd100%s|r (mejor: %s)."), Route.FormatTime(dur), Route.FormatTime(best))
					end
				end
			end
		end

		if ns.db.profile.autoAdvance and hitIndex >= route.current then
			-- Siguiente paso no completado (saltando jefes raros si ya pasaste)
			local nextIndex = #route.steps
			for i = hitIndex + 1, #route.steps do
				if not route.steps[i].completed then nextIndex = i break end
			end
			Route:SetStep(route, nextIndex)
		else
			Save(route)
			ns:Fire("STEP_CHANGED", route, route.steps[route.current])
		end
	end)
	if not ok then
		-- Valores secretos u otro cambio de API: sin avance automático (queda en /allegro errores)
		TS.ReportError("DG", err, "BOSS_DEFEATED")
	end
end)

ns:On("ROUTE_CHANGED", function(route)
	if route and ns:IsInsideSelected() then
		if not route.start and not route.finished then
			route.start = time() -- arranca el cronómetro al entrar
			Save(route)
		end
		Route:AnnounceStep(Route:GetCurrent(route))
	end
end)
