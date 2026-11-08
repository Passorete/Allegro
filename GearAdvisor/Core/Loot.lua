-- GearAdvisor - Core/Loot.lua
-- Glosario de jefes y botín: quién suelta cada objeto y con qué probabilidad.
--  * Classic Era, Forever y TBC: tablas del addon (Data/Loot_*.lua, de AtlasLootClassic) más lo que
--    el propio addon observa al despojar jefes (se actualiza solo si Blizzard cambia el botín).
--  * Retail, MoP Classic y Cata: Diario de encuentros del juego (siempre al día con cada parche).
local _, TS = ...; local ns = TS.GA
local API = ns.API

local Loot = {}
ns.Loot = Loot

local strmatch, strgmatch, tonumber, type = string.match, string.gmatch, tonumber, type

---------------------------------------------------------------------------
-- Tablas del addon
---------------------------------------------------------------------------
-- Conjuntos de datos que usa cada versión (1 = contenido principal, se muestra primero)
local SETS = { VANILLA = { CLASSIC = 1 }, FOREVER = { CLASSIC = 1 }, TBC = { TBC = 1, CLASSIC = 2 } }
local instances = {}

function ns.RegisterLootSet(name, list)
	local prio = SETS[ns.FLAVOR] and SETS[ns.FLAVOR][name]
	if not prio then return end -- esta versión no necesita estos datos: se liberan
	for _, inst in ipairs(list) do
		inst.prio = prio
		instances[#instances + 1] = inst
	end
end
-- Tempo Suite: tablas que se cargaron antes que este archivo
for _, pending in ipairs(ns.pendingLootSets or {}) do ns.RegisterLootSet(pending[1], pending[2]) end
ns.pendingLootSets = nil

local TYPES = {
	D = { raid = false, size = 5 }, R10 = { raid = true, size = 10 }, R20 = { raid = true, size = 20 },
	R25 = { raid = true, size = 25 }, R40 = { raid = true, size = 40 }, R = { raid = true },
}

-- Alas de una misma zona (comparten nombre de área en el juego)
local WINGS = {
	["Scarlet Monastery: Graveyard"] = "WING_GRAVEYARD", ["Scarlet Monastery: Library"] = "WING_LIBRARY",
	["Scarlet Monastery: Armory"] = "WING_ARMORY", ["Scarlet Monastery: Cathedral"] = "WING_CATHEDRAL",
	["Dire Maul: East"] = "WING_EAST", ["Dire Maul: West"] = "WING_WEST", ["Dire Maul: North"] = "WING_NORTH",
	["Lower Blackrock Spire"] = "WING_LOWER", ["Upper Blackrock Spire"] = "WING_UPPER",
}

-- STATIC = tablas del addon y/o botín aprendido; EJ = Diario de encuentros del juego
function Loot:Mode()
	if #instances > 0 then return "STATIC" end
	if ns.HasJournal() then return ns:CanUseJournal() and "EJ" or nil end
	return "STATIC" -- sin tablas ni diario (p. ej. WotLK Classic): solo lo que el addon aprende al jugar
end

local function parseList(str)
	local list = {}
	if type(str) ~= "string" then return list end
	for id, rate in strgmatch(str, "(%d+):?([%d%.]*)") do
		list[#list + 1] = { id = tonumber(id), rate = tonumber(rate) }
	end
	return list
end

local function countList(str)
	if type(str) ~= "string" then return 0 end
	local _, n = string.gsub(str, "%d+:?[%d%.]*", "")
	return n
end

local staticList
local function staticInstances()
	if staticList then return staticList end
	staticList = {}
	for i, inst in ipairs(instances) do
		local t = TYPES[inst[4]] or TYPES.D
		local world = (inst[2] == 0 and inst[3] == 0)
		staticList[#staticList + 1] = {
			raw = inst, order = i, prio = inst.prio, isRaid = t.raid or world, size = t.size, world = world,
			lvMin = inst[5], lvMax = inst[6],
		}
	end
	table.sort(staticList, function(a, b)
		if a.prio ~= b.prio then return a.prio < b.prio end
		if a.isRaid ~= b.isRaid then return a.isRaid end
		return a.order < b.order
	end)
	return staticList
end

function Loot.InstanceName(e)
	if e.name then return e.name end
	local inst, L = e.raw, ns.L
	local en = inst[1]
	local name
	if inst[2] > 0 and C_Map and C_Map.GetAreaInfo then name = ns.Safe(C_Map.GetAreaInfo, inst[2]) end
	if (type(name) ~= "string" or name == "") and inst[3] > 0 and GetRealZoneText then name = ns.Safe(GetRealZoneText, inst[3]) end
	if type(name) ~= "string" or name == "" or ns.IsSecret(name) then
		if e.world then
			name = L.WORLD_BOSSES .. (inst.prio == 1 and ns.FLAVOR == "TBC" and (" (" .. L.OUTLAND .. ")") or "")
		else
			name = en
		end
	elseif WINGS[en] then
		name = name .. ": " .. (L[WINGS[en]] or en)
	end
	e.name = name
	return name
end

local npcIndex -- [npcID] = { canon = npcID principal, multi = varios PNJ }
local function buildNpcIndex()
	npcIndex = {}
	for _, inst in ipairs(instances) do
		for _, b in ipairs(inst[7]) do
			if type(b[2]) == "table" then
				for _, n in ipairs(b[2]) do npcIndex[n] = { canon = b[2][1], multi = true } end
			else
				npcIndex[b[2]] = { canon = b[2] }
			end
		end
	end
end

local function staticBosses(e)
	if e.bosses then return e.bosses end
	local list = {}
	for i, b in ipairs(e.raw[7]) do
		list[#list + 1] = { raw = b, idx = i, inst = e, npc = type(b[2]) == "table" and b[2][1] or b[2] }
	end
	e.bosses = list
	return list
end

function Loot.BossName(b)
	if b.name then return b.name end
	local cached = b.npc and ns.db and ns.db.npcNames and ns.db.npcNames[b.npc]
	return cached or b.raw[1]
end

---------------------------------------------------------------------------
-- Botín observado (Classic Era / Forever / TBC): muertes y objetos vistos por jefe
---------------------------------------------------------------------------
local function npcFromGUID(guid)
	if type(guid) ~= "string" or ns.IsSecret(guid) then return nil end
	local kind, _, _, _, _, npc = strsplit("-", guid)
	if kind == "Creature" or kind == "Vehicle" then return tonumber(npc) end
	return nil
end

local function seenDB()
	if not ns.db then return nil end
	ns.db.seen = ns.db.seen or {}
	local t = ns.db.seen[ns.FLAVOR]
	if not t then t = {}; ns.db.seen[ns.FLAVOR] = t end
	return t
end

function Loot:Seen(npc)
	local db = ns.db and ns.db.seen and ns.db.seen[ns.FLAVOR]
	return db and npc and db[npc]
end

local processed = {} -- [guid] = { [itemID] = true }  (no contar dos veces el mismo cadáver)
local lastKill        -- último jefe derrotado (ENCOUNTER_END) para jefes que no están en las tablas
local observedCache   -- instancias "descubiertas" (se reconstruyen al cambiar los datos)

local function encDB()
	if not ns.db then return nil end
	ns.db.enc = ns.db.enc or {}
	local t = ns.db.enc[ns.FLAVOR]
	if not t then t = {}; ns.db.enc[ns.FLAVOR] = t end
	return t
end

-- Suma una muerte (la primera vez que se despoja el cadáver) y los objetos vistos
local function record(rec, guid, id)
	local p = processed[guid]
	if not p then
		p = {}
		processed[guid] = p
		rec.k = (rec.k or 0) + 1
	end
	if not p[id] then
		p[id] = true
		rec.i[id] = (rec.i[id] or 0) + 1
		return true
	end
	return false
end

function Loot:OnEncounterEnd(encounterID, name, _, _, success)
	if not (success == 1 or success == true) or not encounterID or self:Mode() ~= "STATIC" then return end
	local store = encDB()
	if not store then return end
	local instName, instType = GetInstanceInfo()
	local rec = store[encounterID]
	if not rec then rec = { k = 0, i = {} }; store[encounterID] = rec end
	rec.n, rec.inst, rec.raid = name or rec.n, instName or rec.inst, (instType == "raid")
	lastKill = { id = encounterID, t = GetTime and GetTime() or 0 }
end

function Loot:OnLootOpened()
	if not GetNumLootItems or self:Mode() ~= "STATIC" then return end
	if not npcIndex then buildNpcIndex() end
	local db = seenDB()
	if not db then return end
	local n = tonumber(ns.Safe(GetNumLootItems)) or 0
	local targetGUID = UnitExists and UnitExists("target") and UnitIsDead and UnitIsDead("target") and UnitGUID("target") or nil
	local now = GetTime and GetTime() or 0
	local changed = false
	for slot = 1, n do
		local link = GetLootSlotLink and ns.Safe(GetLootSlotLink, slot)
		local id = type(link) == "string" and tonumber(strmatch(link, "item:(%d+)"))
		local quality = id and API.GetItemQualityByID and tonumber(ns.Safe(API.GetItemQualityByID, id)) or 2
		if id and quality >= 2 then
			local guids = {}
			if GetLootSourceInfo then
				local src = { ns.Safe(GetLootSourceInfo, slot) }
				for i = 1, #src, 2 do guids[#guids + 1] = src[i] end
			end
			if #guids == 0 and targetGUID then guids[1] = targetGUID end
			for _, guid in ipairs(guids) do
				local npc = npcFromGUID(guid)
				local entry = npc and npcIndex[npc]
				if entry then
					local rec = db[entry.canon]
					if not rec then rec = { k = 0, i = {} }; db[entry.canon] = rec end
					changed = record(rec, guid, id) or changed
				elseif npc and lastKill and now - lastKill.t < 600 and quality >= 3 then
					-- Jefe que no está en las tablas: el primer cadáver despojado tras derrotarlo
					lastKill.guid = lastKill.guid or guid
					local store = encDB()
					local rec = store and store[lastKill.id]
					if rec and guid == lastKill.guid then changed = record(rec, guid, id) or changed end
				end
			end
		end
	end
	if changed then observedCache = nil end
end

-- Nombre de los jefes en el idioma del cliente (se aprende al verlos)
local englishClient
function Loot:LearnName(unit)
	if #instances == 0 or not ns.db then return end
	if englishClient == nil then
		local loc = GetLocale and GetLocale() or "enUS"
		englishClient = (loc == "enUS" or loc == "enGB")
	end
	if englishClient then return end
	local npc = npcFromGUID(UnitGUID(unit))
	if not npc then return end
	if not npcIndex then buildNpcIndex() end
	local entry = npcIndex[npc]
	if not entry or entry.multi then return end
	local name = UnitName(unit)
	if type(name) == "string" and name ~= "" and not ns.IsSecret(name) then
		ns.db.npcNames = ns.db.npcNames or {}
		ns.db.npcNames[entry.canon] = name
	end
end

---------------------------------------------------------------------------
-- Diario de encuentros (Retail, MoP Classic, Cata)
---------------------------------------------------------------------------
local EJ_DIFFS = {
	RETAIL = { raid = { 17, 14, 15, 16 }, dungeon = { 1, 2, 23 } },
	MISTS = { raid = { 7, 3, 5, 4, 6, 14 }, dungeon = { 1, 2 } },
	CATA = { raid = { 3, 5, 4, 6 }, dungeon = { 1, 2 } },
}
-- Dificultad que se muestra por defecto (la habitual para equiparse)
local EJ_DEFAULT = { RETAIL = { raid = 14, dungeon = 23 }, MISTS = { raid = 3, dungeon = 2 }, CATA = { raid = 3, dungeon = 2 } }

local function ejBlocked()
	return EncounterJournal and EncounterJournal.IsShown and EncounterJournal:IsShown()
end

-- Ejecuta una consulta al diario guardando y restaurando su estado (no molesta al diario de Blizzard)
local function withEJ(fn, ...)
	if not (ns.HasJournal() and ns:CanUseJournal()) then return nil, "unsupported" end
	if ejBlocked() then return nil, "open" end
	local prevTier = EJ_GetCurrentTier and ns.Safe(EJ_GetCurrentTier)
	local prevDiff = EJ_GetDifficulty and ns.Safe(EJ_GetDifficulty)
	local pc, ps
	if EJ_GetLootFilter then pc, ps = ns.Safe(EJ_GetLootFilter) end
	local slotF = C_EncounterJournal and C_EncounterJournal.GetSlotFilter and ns.Safe(C_EncounterJournal.GetSlotFilter)
	local ok, a, b = pcall(fn, ...)
	if EJ_SetLootFilter and pc then pcall(EJ_SetLootFilter, pc, ps or 0) elseif EJ_ResetLootFilter then pcall(EJ_ResetLootFilter) end
	if slotF and C_EncounterJournal.SetSlotFilter then pcall(C_EncounterJournal.SetSlotFilter, slotF) end
	if prevDiff and EJ_SetDifficulty then pcall(EJ_SetDifficulty, prevDiff) end
	if prevTier and EJ_SelectTier then pcall(EJ_SelectTier, prevTier) end
	if not ok then
		if ns.debug then ns.Print("EJ:", a) end
		return nil, "error"
	end
	return a, b
end

local function noSlotFilter()
	if C_EncounterJournal and C_EncounterJournal.SetSlotFilter and Enum and Enum.ItemSlotFilterType and Enum.ItemSlotFilterType.NoFilter then
		pcall(C_EncounterJournal.SetSlotFilter, Enum.ItemSlotFilterType.NoFilter)
	end
end

function ns.EJLootInfo(index)
	if C_EncounterJournal and C_EncounterJournal.GetLootInfoByIndex then
		local info = ns.Safe(C_EncounterJournal.GetLootInfoByIndex, index)
		if type(info) == "table" then
			return {
				id = info.itemID, link = info.link, name = info.name, icon = info.icon, quality = info.itemQuality,
				enc = info.encounterID, rare = info.displayAsVeryRare or info.displayAsExtremelyRare,
			}
		end
	end
	if EJ_GetLootInfoByIndex then
		local itemID, encounterID, name, icon, _, _, link = ns.Safe(EJ_GetLootInfoByIndex, index)
		if itemID then return { id = itemID, link = link, name = name, icon = icon, enc = encounterID } end
	end
	return nil
end

local ejTiers
function Loot:Tiers()
	if self:Mode() ~= "EJ" then return nil end
	if ejTiers then return ejTiers end
	ejTiers = withEJ(function()
		local list = {}
		for i = 1, tonumber(ns.Safe(EJ_GetNumTiers)) or 0 do
			local name = EJ_GetTierInfo and ns.Safe(EJ_GetTierInfo, i)
			list[#list + 1] = { id = i, name = type(name) == "string" and name or tostring(i) }
		end
		return list
	end)
	return ejTiers
end

local ejInstances = {}
local function ejInstanceList(tier)
	if ejInstances[tier] then return ejInstances[tier] end
	local list = withEJ(function()
		pcall(EJ_SelectTier, tier)
		local out = {}
		for _, isRaid in ipairs({ true, false }) do
			for i = 1, 40 do
				local id, name = ns.Safe(EJ_GetInstanceByIndex, i, isRaid)
				if not id then break end
				out[#out + 1] = { ej = id, name = name, isRaid = isRaid, tier = tier }
			end
		end
		return out
	end)
	if list then ejInstances[tier] = list end
	return list or {}
end

local function ejBosses(e)
	if e.bosses then return e.bosses end
	local list = withEJ(function()
		pcall(EJ_SelectTier, e.tier)
		pcall(EJ_SelectInstance, e.ej)
		local out = {}
		for i = 1, 40 do
			local name, _, encID = ns.Safe(EJ_GetEncounterInfoByIndex, i, e.ej)
			if not encID then break end
			out[#out + 1] = { ej = encID, name = name, inst = e, idx = i }
		end
		return out
	end)
	if list then e.bosses = list end
	return list or {}
end

local function ejDifficulties(e)
	if e.diffs then return e.diffs end
	local list = withEJ(function()
		pcall(EJ_SelectTier, e.tier)
		pcall(EJ_SelectInstance, e.ej)
		local set = EJ_DIFFS[ns.FLAVOR] or EJ_DIFFS.RETAIL
		local out = {}
		for _, d in ipairs(e.isRaid and set.raid or set.dungeon) do
			if EJ_IsValidInstanceDifficulty and ns.Safe(EJ_IsValidInstanceDifficulty, d) then
				local name = GetDifficultyInfo and ns.Safe(GetDifficultyInfo, d)
				out[#out + 1] = { id = d, name = type(name) == "string" and name or tostring(d) }
			end
		end
		return out
	end)
	if list then e.diffs = list end
	return list or {}
end

local function ejLoot(b, diff)
	b.loot = b.loot or {}
	local key = tostring(diff or 0)
	local cached = b.loot[key]
	if cached and not cached.partial then return cached end
	local res = withEJ(function()
		pcall(EJ_SelectTier, b.inst.tier)
		pcall(EJ_SelectInstance, b.inst.ej)
		if diff and EJ_SetDifficulty then pcall(EJ_SetDifficulty, diff) end
		pcall(EJ_SelectEncounter, b.ej)
		noSlotFilter()
		-- Tabla completa (sin filtro de clase): su tamaño da la estimación 1/N
		if EJ_ResetLootFilter then pcall(EJ_ResetLootFilter) elseif EJ_SetLootFilter then pcall(EJ_SetLootFilter, 0, 0) end
		local out = { n = 0 }
		for i = 1, tonumber(ns.Safe(EJ_GetNumLoot)) or 0 do
			local info = ns.EJLootInfo(i)
			if info and info.id then
				out[#out + 1] = info
				if not info.link then out.partial = true end
			end
		end
		out.n = #out
		return out
	end)
	if res then b.loot[key] = res end
	return res
end

-- Índice de procedencia del botín de la temporada actual (para el tooltip)
function Loot:BuildJournalIndex()
	if self.ejIndex or self:Mode() ~= "EJ" or API.InCombat() then return end
	withEJ(function()
		local tier = tonumber(ns.Safe(EJ_GetNumTiers))
		if not tier or tier < 1 then return end
		pcall(EJ_SelectTier, tier)
		if EJ_ResetLootFilter then pcall(EJ_ResetLootFilter) end
		noSlotFilter()
		local idx = {}
		for _, isRaid in ipairs({ true, false }) do
			for i = 1, 40 do
				local id, iname = ns.Safe(EJ_GetInstanceByIndex, i, isRaid)
				if not id then break end
				pcall(EJ_SelectInstance, id)
				for j = 1, tonumber(ns.Safe(EJ_GetNumLoot)) or 0 do
					local info = ns.EJLootInfo(j)
					if info and info.id and info.enc and not idx[info.id] then
						local boss = EJ_GetEncounterInfo and ns.Safe(EJ_GetEncounterInfo, info.enc)
						idx[info.id] = { boss = boss, inst = iname }
					end
				end
			end
		end
		self.ejIndex = idx
	end)
end

---------------------------------------------------------------------------
-- Instancias "descubiertas": encuentros que el addon ha visto y no están en sus tablas
---------------------------------------------------------------------------
local function observedInstances()
	if observedCache then return observedCache end
	observedCache = {}
	local store = ns.db and ns.db.enc and ns.db.enc[ns.FLAVOR]
	if not store then return observedCache end
	local byInst = {}
	for encID, rec in pairs(store) do
		if rec.i and next(rec.i) then
			local key = rec.inst or "?"
			local e = byInst[key]
			if not e then
				e = { observed = true, name = key, isRaid = rec.raid, prio = 0, bosses = {} }
				byInst[key] = e
				observedCache[#observedCache + 1] = e
			end
			e.bosses[#e.bosses + 1] = { observed = true, name = rec.n or "?", rec = rec, inst = e, enc = encID }
		end
	end
	table.sort(observedCache, function(a, b) return a.name < b.name end)
	return observedCache
end

---------------------------------------------------------------------------
-- Interfaz común para la ventana
---------------------------------------------------------------------------
function Loot:GetInstances(tier)
	local mode = self:Mode()
	if mode == "STATIC" then
		local obs = observedInstances()
		if #obs == 0 then return staticInstances() end
		local list = {}
		for _, e in ipairs(obs) do list[#list + 1] = e end
		for _, e in ipairs(staticInstances()) do list[#list + 1] = e end
		return list
	end
	if mode == "EJ" then
		local tiers = self:Tiers() or {}
		return ejInstanceList(tier or #tiers)
	end
	return {}
end

function Loot:InstanceLabel(e)
	if e.ej or e.observed then return e.name or "?" end
	return Loot.InstanceName(e)
end

function Loot:GetBosses(e)
	if e.ej then return ejBosses(e) end
	if e.observed then return e.bosses end
	return staticBosses(e)
end

function Loot:BossLabel(b)
	if b.ej or b.observed then return b.name or "?" end
	return Loot.BossName(b)
end

local ONE_DIFF
function Loot:GetDifficulties(e)
	if e.ej then return ejDifficulties(e) end
	if e.diffs then return e.diffs end
	if e.observed then
		ONE_DIFF = ONE_DIFF or { { id = 1, name = ns.L.NORMAL } }
		return ONE_DIFF
	end
	local hasH = false
	for _, b in ipairs(e.raw[7]) do
		if type(b[4]) == "string" then hasH = true break end
	end
	e.diffs = hasH and { { id = 1, name = ns.L.NORMAL }, { id = 2, name = ns.L.HEROIC } } or { { id = 1, name = ns.L.NORMAL } }
	return e.diffs
end

function Loot:DefaultDifficulty(e)
	local diffs = self:GetDifficulties(e)
	if e.ej then
		local want = EJ_DEFAULT[ns.FLAVOR] and EJ_DEFAULT[ns.FLAVOR][e.isRaid and "raid" or "dungeon"]
		for _, d in ipairs(diffs) do if d.id == want then return d.id end end
	end
	return diffs[1] and diffs[1].id or 1
end

--[[ Botín de un jefe. Cada entrada: { id, link?, rate?, kind = "db"|"seen"|"est", chance, n, seen, kills, observed }
  chance: probabilidad en % (db = Wowhead vía AtlasLoot, seen = observada, est = 1 de N objetos de la tabla) ]]
function Loot:GetLoot(b, diff)
	if b.ej then
		local res = ejLoot(b, diff)
		if not res then return {}, 0 end
		for _, e in ipairs(res) do
			e.n, e.kind = res.n, "est"
			e.chance = (res.n > 0 and not e.rare) and (100 / res.n) or nil
		end
		return res, res.n
	end
	if b.observed then
		local rec, list = b.rec, {}
		for id, cnt in pairs(rec.i) do
			list[#list + 1] = { id = id, observed = true, seen = cnt, kills = rec.k or 0, kind = "seen",
				chance = (rec.k or 0) > 0 and (100 * cnt / rec.k) or nil }
		end
		table.sort(list, function(x, y) return x.seen > y.seen end)
		return list, #list
	end
	local key = (diff == 2) and "lootH" or "lootN"
	local list = b[key]
	if not list then
		list = parseList((diff == 2) and b.raw[4] or b.raw[3])
		b[key] = list
	end
	local n = list.n or #list
	list.n = n
	local seen = self:Seen(b.npc)
	local kills = seen and seen.k or 0
	local known = {}
	for i = 1, n do
		local e = list[i]
		known[e.id] = true
		e.n, e.kills = n, kills
		e.seen = seen and seen.i[e.id] or 0
		if e.rate then
			e.kind, e.chance = "db", e.rate
		elseif kills >= 5 then
			e.kind, e.chance = "seen", 100 * e.seen / kills
		else
			e.kind, e.chance = "est", (n > 0) and (100 / n) or nil
		end
	end
	-- Objetos que has visto caer y no están en las tablas (cambios del parche, Forever...)
	for i = #list, n + 1, -1 do list[i] = nil end
	if seen and diff ~= 2 then
		for id, cnt in pairs(seen.i) do
			if not known[id] then
				list[#list + 1] = { id = id, observed = true, seen = cnt, kills = kills, n = n, kind = "seen",
					chance = kills > 0 and (100 * cnt / kills) or nil }
				known[id] = true
			end
		end
	end
	return list, n
end

-- Texto corto de la probabilidad: "12 %", "≈1/14", "3/10 vistos"
function Loot.ChanceText(e)
	if e.kind == "db" and e.chance then
		if e.chance >= 10 then return string.format("%d%%", math.floor(e.chance + 0.5)) end
		if e.chance < 0.1 then return "<0" .. (ns.lang == "en" and "." or ",") .. "1%" end
		return ns.Fmt(e.chance, 1) .. "%"
	elseif e.kind == "seen" and e.kills and e.kills > 0 then
		return string.format("%d/%d", e.seen or 0, e.kills)
	elseif e.n and e.n > 0 and not e.rare then
		return "~1/" .. e.n
	end
	return e.rare and ns.L.RARE or "?"
end

-- Procedencia de un objeto (para el tooltip): { { boss, inst, text } ... } ordenada por probabilidad
local itemIndex
local function buildItemIndex()
	itemIndex = {}
	for ii, inst in ipairs(instances) do
		for bi, b in ipairs(inst[7]) do
			for d = 3, 4 do
				local str = b[d]
				if type(str) == "string" then
					for id in strgmatch(str, "(%d+):?[%d%.]*") do
						id = tonumber(id)
						local packed = ii * 4096 + bi * 4 + (d - 3)
						local cur = itemIndex[id]
						if not cur then
							itemIndex[id] = packed
						elseif type(cur) == "number" then
							if cur ~= packed then itemIndex[id] = { cur, packed } end
						else
							cur[#cur + 1] = packed
						end
					end
				end
			end
		end
	end
end

local function instEntry(ii)
	for _, e in ipairs(staticInstances()) do
		if e.raw == instances[ii] then return e end
	end
end

function Loot:Sources(itemID)
	itemID = tonumber(itemID)
	if not itemID then return nil end
	local mode = self:Mode()
	if mode == "EJ" then
		local s = self.ejIndex and self.ejIndex[itemID]
		return s and { { boss = s.boss, inst = s.inst } } or nil
	end
	if mode ~= "STATIC" then return nil end
	if not itemIndex then buildItemIndex() end
	local cur = itemIndex[itemID]
	if not cur then
		local store = ns.db and ns.db.enc and ns.db.enc[ns.FLAVOR]
		for _, rec in pairs(store or {}) do
			local cnt = rec.i and rec.i[itemID]
			if cnt then
				return { { boss = rec.n, inst = rec.inst, text = cnt .. "/" .. (rec.k or 0), chance = (rec.k or 0) > 0 and 100 * cnt / rec.k or 0 } }
			end
		end
		return nil
	end
	local packs = type(cur) == "table" and cur or { cur }
	local out = {}
	for _, p in ipairs(packs) do
		local ii = math.floor(p / 4096)
		local rem = p % 4096
		local bi, d = math.floor(rem / 4), rem % 4
		local inst = instances[ii]
		local b = inst and inst[7][bi]
		if b then
			local str = " " .. b[3 + d]
			local rate = tonumber(strmatch(str, " " .. itemID .. ":([%d%.]+)"))
			local e = instEntry(ii)
			local bossEntry = e and staticBosses(e)[bi]
			local entry = { id = itemID, rate = rate, n = countList(b[3 + d]) }
			entry.kind, entry.chance = rate and "db" or "est", rate or (entry.n > 0 and 100 / entry.n or nil)
			out[#out + 1] = {
				boss = bossEntry and Loot.BossName(bossEntry) or b[1], inst = e and Loot.InstanceName(e) or inst[1],
				heroic = (d == 1), chance = entry.chance, text = Loot.ChanceText(entry),
			}
		end
	end
	table.sort(out, function(a, b) return (a.chance or 0) > (b.chance or 0) end)
	return out
end

---------------------------------------------------------------------------
-- Eventos
---------------------------------------------------------------------------
ns:RegisterEvent("LOOT_OPENED", function() ns.Safe(Loot.OnLootOpened, Loot) end)
ns:RegisterEvent("ENCOUNTER_END", function(_, ...) ns.Safe(Loot.OnEncounterEnd, Loot, ...) end)
ns:RegisterEvent("PLAYER_TARGET_CHANGED", function() ns.Safe(Loot.LearnName, Loot, "target") end)
ns:RegisterEvent("UPDATE_MOUSEOVER_UNIT", function() ns.Safe(Loot.LearnName, Loot, "mouseover") end)
