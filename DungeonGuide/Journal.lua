-- DungeonGuide - Diario de encuentros (Encounter Journal)
--
-- Toda la información "dura" sale del propio cliente:
--   * lista de mazmorras (incluidas las nuevas de Forever)
--   * jefes en orden y su ID de encuentro
--   * posición de cada jefe en el mapa de la mazmorra (plantas incluidas)
--   * botín de cada jefe
--   * ubicación de la entrada en el mapa del mundo
-- Así el addon funciona con cualquier mazmorra que Blizzard añada al Diario.

local _, TS = ...; local ns = TS.DG
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local Try, Norm = ns.Try, ns.Norm

local Journal = {}
ns.Journal = Journal

local encounterCache = {}   -- [journalInstanceID] = { encounters }
local positionCache = {}    -- [journalInstanceID] = { byEncounter = {}, floors = {} }
local lootCache = {}        -- [journalEncounterID] = { items = {}, pending = bool }
local instanceInfo = {}     -- [journalInstanceID] = { name, uiMapID, mapID }

function Journal:IsAvailable()
	return type(EJ_GetNumTiers) == "function" and type(EJ_SelectInstance) == "function"
end

-- No tocar el estado del Diario mientras el jugador lo está usando.
local function JournalBusy()
	return EncounterJournal and EncounterJournal.IsShown and EncounterJournal:IsShown()
end

---------------------------------------------------------------------------
-- Catálogo de mazmorras
---------------------------------------------------------------------------
local function ReadInstanceByIndex(index, isRaid)
	-- journalInstanceID, name, description, bgImage, buttonImage1, loreImage,
	-- buttonImage2, dungeonAreaMapID, link, shouldDisplayDifficulty, mapID
	local jid, name, _, _, _, _, _, uiMapID, _, _, mapID = EJ_GetInstanceByIndex(index, isRaid)
	return jid, name, uiMapID, mapID
end

function Journal:ScanInstances()
	local list = {}
	if not self:IsAvailable() then return list end
	local seen = {}
	local currentTier = Try(EJ_GetCurrentTier)
	local numTiers = Try(EJ_GetNumTiers) or 0
	for tier = 1, numTiers do
		Try(EJ_SelectTier, tier)
		local tierName = Try(EJ_GetTierInfo, tier)
		for _, isRaid in ipairs({ false, true }) do
			local i = 1
			while true do
				local jid, name, uiMapID, mapID = Try(ReadInstanceByIndex, i, isRaid)
				if not jid then break end
				if not seen[jid] then
					seen[jid] = true
					local entry = { journalID = jid, name = name, uiMapID = uiMapID, mapID = mapID, tier = tier, tierName = tierName, isRaid = isRaid }
					instanceInfo[jid] = entry
					table.insert(list, entry)
				end
				i = i + 1
			end
		end
	end
	if currentTier then Try(EJ_SelectTier, currentTier) end
	return list
end

function Journal:GetInstanceInfo(jid)
	if not instanceInfo[jid] and self:IsAvailable() then
		-- name, description, bgImage, buttonImage1, loreImage, buttonImage2, dungeonAreaMapID, link, shouldDisplayDifficulty, mapID
		local name, _, _, _, _, _, uiMapID, _, _, mapID = Try(EJ_GetInstanceInfo, jid)
		if name then instanceInfo[jid] = { journalID = jid, name = name, uiMapID = uiMapID, mapID = mapID } end
	end
	return instanceInfo[jid]
end

function Journal:GetJournalIDForUiMap(uiMapID)
	if not uiMapID or type(EJ_GetInstanceForMap) ~= "function" then return nil end
	local jid = Try(EJ_GetInstanceForMap, uiMapID)
	if jid and jid > 0 then return jid end
end

---------------------------------------------------------------------------
-- Jefes
---------------------------------------------------------------------------
function Journal:GetEncounters(jid)
	if not jid or not self:IsAvailable() then return {} end
	if encounterCache[jid] then return encounterCache[jid] end
	local list = {}
	local i = 1
	while true do
		-- name, description, journalEncounterID, rootSectionID, link, journalInstanceID, dungeonEncounterID, instanceID
		local name, desc, eid, _, _, _, dungeonEncounterID = Try(EJ_GetEncounterInfoByIndex, i, jid)
		if not name or not eid then break end
		table.insert(list, { name = name, description = desc, journalEncounterID = eid, dungeonEncounterID = dungeonEncounterID, journalID = jid })
		i = i + 1
	end
	encounterCache[jid] = list
	return list
end

---------------------------------------------------------------------------
-- Plantas del mapa y posición de los jefes
---------------------------------------------------------------------------
function Journal:GetFloors(uiMapID)
	local floors = {}
	if not uiMapID then return floors end
	local group = Try(C_Map.GetMapGroupID, uiMapID)
	local members = group and Try(C_Map.GetMapGroupMembersInfo, group)
	if members and #members > 0 then
		table.sort(members, function(a, b) return (a.relativeHeightIndex or 0) < (b.relativeHeightIndex or 0) end)
		for _, m in ipairs(members) do table.insert(floors, { uiMapID = m.mapID, name = m.name }) end
	else
		local info = Try(C_Map.GetMapInfo, uiMapID)
		table.insert(floors, { uiMapID = uiMapID, name = info and info.name or "" })
	end
	return floors
end

local function EncountersOnMap(uiMapID)
	local out = {}
	if C_EncounterJournal and C_EncounterJournal.GetEncountersOnMap then
		local list = Try(C_EncounterJournal.GetEncountersOnMap, uiMapID)
		for _, e in ipairs(list or {}) do
			table.insert(out, { encounterID = e.encounterID, x = e.mapX, y = e.mapY })
		end
	elseif type(EJ_GetMapEncounter) == "function" then
		local i = 1
		while true do
			local x, y, eid = Try(EJ_GetMapEncounter, uiMapID, i)
			if not x then break end
			table.insert(out, { encounterID = eid, x = x, y = y })
			i = i + 1
		end
	end
	return out
end

function Journal:GetPositions(jid)
	if positionCache[jid] then return positionCache[jid] end
	local result = { byEncounter = {}, floors = {} }
	local info = self:GetInstanceInfo(jid)
	if info and info.uiMapID and info.uiMapID > 0 then
		result.floors = self:GetFloors(info.uiMapID)
		for _, floor in ipairs(result.floors) do
			for _, e in ipairs(EncountersOnMap(floor.uiMapID)) do
				if e.encounterID and e.x and not result.byEncounter[e.encounterID] then
					result.byEncounter[e.encounterID] = { uiMapID = floor.uiMapID, x = e.x, y = e.y }
				end
			end
		end
	end
	positionCache[jid] = result
	return result
end

-- ¿Qué instancia del Diario (ala) tiene jefes en esta planta del mapa?
function Journal:GetJournalIDsOnUiMap(uiMapID)
	local found = {}
	for _, e in ipairs(EncountersOnMap(uiMapID)) do
		local _, _, _, _, _, jid = Try(EJ_GetEncounterInfo, e.encounterID)
		if jid then found[jid] = true end
	end
	return found
end

---------------------------------------------------------------------------
-- Botín
---------------------------------------------------------------------------
local function ReadLootItem(i)
	if C_EncounterJournal and C_EncounterJournal.GetLootInfoByIndex then
		return C_EncounterJournal.GetLootInfoByIndex(i)
	end
	-- Firma antigua: itemID, encounterID, name, icon, slot, armorType, link
	local itemID, _, name, icon, slot, armorType, link = EJ_GetLootInfoByIndex(i)
	if itemID then return { itemID = itemID, name = name, icon = icon, slot = slot, armorType = armorType, link = link } end
end

-- Devuelve items, pendiente(bool). Si el Diario está abierto no tocamos su
-- estado y devolvemos lo que haya en caché.
function Journal:GetLoot(jid, eid, mine)
	if not jid or not eid or not self:IsAvailable() then return nil end
	local cacheKey = mine and (eid .. "m") or eid
	local cached = lootCache[cacheKey]
	if cached and not cached.pending then return cached.items, false end
	if JournalBusy() then return cached and cached.items, true end

	local classID, specID = Try(EJ_GetLootFilter)
	local difficulty = Try(EJ_GetDifficulty)

	Try(EJ_SelectInstance, jid)
	if type(EJ_IsValidInstanceDifficulty) == "function" and Try(EJ_IsValidInstanceDifficulty, 1) then
		Try(EJ_SetDifficulty, 1)
	end
	Try(EJ_SelectEncounter, eid)
	Try(EJ_ResetLootFilter)
	if mine then
		local _, _, playerClassID = UnitClass("player")
		if playerClassID then Try(EJ_SetLootFilter, playerClassID, 0) end
	end
	if C_EncounterJournal and C_EncounterJournal.ResetSlotFilter then Try(C_EncounterJournal.ResetSlotFilter) end

	local items, pending = {}, false
	local n = Try(EJ_GetNumLoot) or 0
	for i = 1, n do
		local info = Try(ReadLootItem, i)
		if info and info.name then
			table.insert(items, info)
		else
			pending = true
		end
	end

	-- Restaurar los filtros del jugador
	if classID then Try(EJ_SetLootFilter, classID, specID or 0) else Try(EJ_ResetLootFilter) end
	if difficulty then Try(EJ_SetDifficulty, difficulty) end

	-- n == 0 suele significar "aún sin cargar"; tras 3 intentos asumimos que no hay botín.
	local attempts = ((cached and cached.attempts) or 0) + 1
	if n == 0 and attempts < 3 then pending = true end
	lootCache[cacheKey] = { items = items, pending = pending, attempts = attempts }
	return items, pending
end

ns:On("EJ_LOOT", function()
	-- Han llegado datos: las entradas pendientes se vuelven a leer en la siguiente consulta.
	ns:Fire("LOOT_UPDATED")
end)

function Journal:OpenJournal(jid, eid)
	if not jid then return end
	if not EncounterJournal then
		if C_AddOns and C_AddOns.LoadAddOn then C_AddOns.LoadAddOn("Blizzard_EncounterJournal")
		elseif LoadAddOn then LoadAddOn("Blizzard_EncounterJournal") end
	end
	if EncounterJournal_OpenJournal then
		Try(EncounterJournal_OpenJournal, nil, jid, eid)
	elseif ToggleEncounterJournal then
		ToggleEncounterJournal()
	end
end

---------------------------------------------------------------------------
-- Entradas de mazmorra en el mapa del mundo (para la flecha exterior)
---------------------------------------------------------------------------
local entranceCache
function Journal:ScanEntrances()
	if entranceCache then return entranceCache end
	entranceCache = { byJournal = {}, byName = {} }
	if not (C_EncounterJournal and C_EncounterJournal.GetDungeonEntrancesForMap) then return entranceCache end

	-- Subir hasta el mapa más alto (cósmico/mundo) y recorrer todas las zonas.
	local start = Try(C_Map.GetBestMapForUnit, "player") or Try(C_Map.GetFallbackWorldMapID)
	local top, guard = start, 0
	while top and guard < 10 do
		local info = Try(C_Map.GetMapInfo, top)
		if not info or not info.parentMapID or info.parentMapID == 0 then break end
		top = info.parentMapID
		guard = guard + 1
	end
	if not top then return entranceCache end

	local function scan(mapType)
		local children = Try(C_Map.GetMapChildrenInfo, top, mapType, true) or {}
		for _, m in ipairs(children) do
			local list = Try(C_EncounterJournal.GetDungeonEntrancesForMap, m.mapID)
			for _, e in ipairs(list or {}) do
				local pos = e.position
				local x, y = pos and pos.x, pos and pos.y
				if x and y then
					local entry = { uiMapID = m.mapID, x = x, y = y, name = e.name, zoneName = m.name, journalID = e.journalInstanceID }
					if e.journalInstanceID and not entranceCache.byJournal[e.journalInstanceID] then
						entranceCache.byJournal[e.journalInstanceID] = entry
					end
					if e.name and not entranceCache.byName[Norm(e.name)] then
						entranceCache.byName[Norm(e.name)] = entry
					end
				end
			end
		end
	end
	if Enum and Enum.UIMapType then
		scan(Enum.UIMapType.Zone)
		scan(Enum.UIMapType.Dungeon)   -- p. ej. Montaña Roca Negra
		scan(Enum.UIMapType.Continent) -- último recurso
	end
	return entranceCache
end

function Journal:GetEntrance(dungeon)
	if not dungeon then return nil end
	local cache = self:ScanEntrances()
	for _, jid in ipairs(dungeon.journalIDs or {}) do
		if cache.byJournal[jid] then return cache.byJournal[jid] end
	end
	if cache.byName[Norm(dungeon.name)] then return cache.byName[Norm(dungeon.name)] end
	if dungeon.static then
		for _, n in ipairs(dungeon.static.names or {}) do
			if cache.byName[Norm(n)] then return cache.byName[Norm(n)] end
		end
	end
end

---------------------------------------------------------------------------
-- Catálogo unificado (Diario + datos estáticos)
---------------------------------------------------------------------------
local catalog, byMapID, byKey

local function StaticName(sd)
	if not sd or not sd.names then return nil end
	return ns.IsSpanish() and (sd.names[2] or sd.names[1]) or sd.names[1]
end

-- Rango de niveles de Data/Maps.lua (solo el índice: no convierte los datos de la mazmorra)
local function MapLevels(id)
	local all = ns.Maps.dungeons
	local md = all[id]
	if md and md.lv and md.lv[1] then return md.lv[1], md.lv[2] end
	local lo, hi
	for i = 1, 9 do
		local w = all[id .. "#" .. i]
		if not w then break end
		if w.lv and w.lv[1] then
			lo = math.min(lo or w.lv[1], w.lv[1])
			hi = math.max(hi or w.lv[2], w.lv[2])
		end
	end
	return lo, hi
end

function ns:BuildCatalog()
	catalog, byMapID, byKey = {}, {}, {}
	local groups = {}
	local scanned = Journal:ScanInstances()
	ns.catalogHasJournal = #scanned > 0
	for _, inst in ipairs(scanned) do
		local key = inst.mapID and inst.mapID > 0 and ("map:" .. inst.mapID) or ("ej:" .. inst.journalID)
		local d = groups[key]
		if not d then
			local sd = inst.mapID and ns.StaticByMapID[inst.mapID] or ns.StaticByName[Norm(inst.name)]
			d = { key = key, mapID = inst.mapID, name = inst.name, journalIDs = {}, static = sd, tierName = inst.tierName, isRaid = inst.isRaid }
			groups[key] = d
			table.insert(catalog, d)
		end
		table.insert(d.journalIDs, inst.journalID)
	end
	-- Si varias alas comparten instancia, el nombre del grupo es el de los datos estáticos.
	for _, d in ipairs(catalog) do
		if #d.journalIDs > 1 and d.static then d.name = StaticName(d.static) or d.name end
	end
	-- Mazmorras con datos estáticos que el Diario no tiene. Las nuevas de Forever no traen ID de
	-- instancia: se usa el que se aprendió al entrar en ellas.
	local learnedMap = {}
	for mapID, id in pairs(ns.db and ns.db.instanceMaps or {}) do learnedMap[id] = mapID end
	for _, sd in ipairs(ns.StaticDungeons) do
		local mapID = sd.mapIDs and sd.mapIDs[1]
		local key = mapID and ("map:" .. mapID) or ("static:" .. sd.id)
		if not groups[key] then
			local d = { key = key, mapID = mapID or learnedMap[sd.id], name = StaticName(sd), journalIDs = {}, static = sd, isRaid = sd.raid }
			groups[key] = d
			table.insert(catalog, d)
		end
	end
	for _, d in ipairs(catalog) do
		byKey[d.key] = d
		if d.mapID then byMapID[d.mapID] = d end
		if d.static and d.static.level then
			d.minLevel, d.maxLevel = d.static.level[1], d.static.level[2]
		end
		-- Forever cambió algunos rangos de nivel: los de su lista de mazmorras mandan
		-- (en las que tienen alas, del mínimo de todas al máximo de todas)
		if TS.FLAVOR == "FOREVER" and ns.Maps and d.static then
			local lo, hi = MapLevels(d.static.id)
			if lo then d.minLevel, d.maxLevel = lo, hi end
		end
		d.zone = d.static and d.static.zone
	end
	table.sort(catalog, function(a, b)
		local la, lb = a.minLevel or 999, b.minLevel or 999
		if la ~= lb then return la < lb end
		return (a.name or "") < (b.name or "")
	end)
	return catalog
end

function ns:GetCatalog()
	-- Si el Diario no respondió la primera vez (p. ej. en pantalla de carga), reintentar.
	if catalog and not ns.catalogHasJournal and Journal:IsAvailable() then
		return ns:BuildCatalog()
	end
	return catalog or ns:BuildCatalog()
end

-- ¿Merece la pena listar esta mazmorra? Sí si tenemos datos propios o si su
-- entrada está en algún mapa del mundo (así no se listan mazmorras de otras
-- expansiones que el Diario del cliente pueda contener).
function ns:IsDungeonRelevant(d)
	if d.static then return true end
	return Journal:GetEntrance(d) ~= nil
end

function ns:GetDungeonByMapID(mapID)
	ns:GetCatalog() -- reconstruye si el Diario no respondió la primera vez
	return mapID and byMapID[mapID]
end

-- Asocia una mazmorra al ID de instancia que se acaba de descubrir al entrar
function ns:RegisterDungeonMap(d, mapID)
	if not catalog then ns:BuildCatalog() end
	d.mapID = mapID
	byMapID[mapID] = d
end

-- Mazmorras para tu nivel (no bandas), de la que mejor te va a la peor: la que tiene tu nivel cerca
-- del centro de su rango y, a igualdad, la entrada más cerca (en tu continente).
function ns:SuggestDungeons(level, max)
	-- En Retail las mazmorras se ajustan a tu nivel: los rangos de los datos son los de Classic
	if TS.FLAVOR == "RETAIL" then return {} end
	level = tonumber(level) or (UnitLevel and UnitLevel("player")) or 1
	local list = {}
	for _, d in ipairs(self:GetCatalog()) do
		local lo, hi = d.minLevel, d.maxLevel or d.minLevel
		if lo and not d.isRaid and not (d.static and d.static.raid) and level >= lo - 1 and level <= hi + 1 then
			local dist = ns.Nav and ns.Try(ns.Nav.DistanceToEntrance, ns.Nav, d)
			local mid = (lo + hi) / 2
			-- por debajo del mínimo cuesta más que por encima del máximo
			local score = math.abs(level - mid) + (level < lo and 2 or 0)
			score = score + (type(dist) == "number" and math.min(dist / 2500, 2) or 2.5)
			table.insert(list, { dungeon = d, score = score, dist = type(dist) == "number" and dist or nil })
		end
	end
	table.sort(list, function(a, b)
		if a.score ~= b.score then return a.score < b.score end
		return (a.dungeon.name or "") < (b.dungeon.name or "")
	end)
	if max then for i = #list, max + 1, -1 do list[i] = nil end end
	return list
end

function ns:GetDungeonByKey(key)
	if not catalog then ns:BuildCatalog() end
	return byKey[key]
end

-- Mazmorra que no está en el catálogo (p. ej. una nueva de la beta sin Diario).
function ns:CreateAdHocDungeon(name, mapID)
	if not catalog then ns:BuildCatalog() end
	local key = "map:" .. tostring(mapID or name)
	if byKey[key] then return byKey[key] end
	local d = { key = key, mapID = mapID, name = name or "?", journalIDs = {}, static = ns.StaticByName[Norm(name)] }
	local uiMap = Try(C_Map.GetBestMapForUnit, "player")
	local jid = Journal:GetJournalIDForUiMap(uiMap)
	if jid then table.insert(d.journalIDs, jid) end
	byKey[key] = d
	if mapID then byMapID[mapID] = d end
	table.insert(catalog, d)
	return d
end

---------------------------------------------------------------------------
-- Depuración: /dg debug
---------------------------------------------------------------------------
function Journal:DebugDump()
	local name, instType, _, _, _, _, _, mapID = GetInstanceInfo()
	local uiMap = Try(C_Map.GetBestMapForUnit, "player")
	ns:Print(Tr("Instancia: %s (%s) mapID=%s uiMap=%s"), tostring(name), tostring(instType), tostring(mapID), tostring(uiMap))
	ns:Print(Tr("Diario disponible: %s, ID del Diario para este mapa: %s"), tostring(self:IsAvailable()), tostring(self:GetJournalIDForUiMap(uiMap)))
	local d = ns.state.dungeon
	if d then
		ns:Print(Tr("Seleccionada: %s key=%s alas=%d estático=%s"), d.name, d.key, #d.journalIDs, d.static and d.static.id or "no")
	end
	local pos = C_Map.GetPlayerMapPosition and Try(C_Map.GetPlayerMapPosition, uiMap or 0, "player")
	ns:Print(Tr("Posición del jugador disponible: %s"), pos and Tr("sí") or Tr("no (restringida en instancias)"))
end
