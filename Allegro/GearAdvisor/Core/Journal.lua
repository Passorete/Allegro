-- GearAdvisor - Core/Journal.lua
-- Diario de encuentros (Retail, MoP y Cata): calibración de los niveles de objeto de la
-- temporada actual con los datos del propio juego. El glosario de botín está en Core/Loot.lua.
local _, TS = ...; local ns = TS.GA
local API = ns.API

function ns:CanUseJournal()
	return ns.HasJournal() and type(EJ_GetNumTiers) == "function" and type(EJ_SelectTier) == "function"
		and type(EJ_GetInstanceByIndex) == "function" and type(EJ_GetNumLoot) == "function"
end

---------------------------------------------------------------------------
-- Calibración de niveles de objeto con el propio juego
-- Lee del Diario de encuentros el nivel de objeto del botín de la temporada/fase
-- actual (mazmorras y bandas por dificultad) y lo guarda en las variables
-- guardadas. La nota usa estos valores en lugar de la tabla fija del addon,
-- así que se actualiza sola cuando empieza una temporada nueva.
---------------------------------------------------------------------------
local CALIB_DIFFS = {
	RETAIL = { dungeon = { 23 }, raid = { 14, 15, 16 } }, -- Mítica 0; banda normal/heroica/mítica
	MISTS = { dungeon = { 2 }, raid = { 3, 4, 5, 6, 7, 14 } },
	CATA = { dungeon = { 2 }, raid = { 3, 4, 5, 6, 7 } },
}
-- Margen de mejora del equipo sobre el botín de banda más alto (pistas de mejora)
local UPGRADE_HEADROOM = { RETAIL = 16, MISTS = 8, CATA = 0 }

function ns:CollectCalibrationLinks()
	if not ns.HasJournal() or not ns:CanUseJournal() then return nil end
	if EncounterJournal and EncounterJournal.IsShown and EncounterJournal:IsShown() then return nil end
	if not EncounterJournal and API.LoadAddOn then pcall(API.LoadAddOn, "Blizzard_EncounterJournal") end
	local diffs = CALIB_DIFFS[ns.FLAVOR]
	local prevTier = EJ_GetCurrentTier and ns.Safe(EJ_GetCurrentTier)
	local prevDiff = EJ_GetDifficulty and ns.Safe(EJ_GetDifficulty)
	local tier = ns.Safe(EJ_GetNumTiers)
	if not tier or tier < 1 then return nil end
	pcall(EJ_SelectTier, tier)
	local _, _, classID = UnitClass("player")
	if EJ_SetLootFilter then pcall(EJ_SetLootFilter, classID or 0, 0) end
	local samples = {}
	for _, isRaid in ipairs({ false, true }) do
		for i = 1, 30 do
			local instanceID = ns.Safe(EJ_GetInstanceByIndex, i, isRaid)
			if not instanceID then break end
			pcall(EJ_SelectInstance, instanceID)
			for _, d in ipairs(isRaid and diffs.raid or diffs.dungeon) do
				if EJ_IsValidInstanceDifficulty and ns.Safe(EJ_IsValidInstanceDifficulty, d) then
					pcall(EJ_SetDifficulty, d)
					local n = math.min(ns.Safe(EJ_GetNumLoot) or 0, 8)
					for j = 1, n do
						local info = ns.EJLootInfo(j)
						local link = info and info.link
						if link then samples[#samples + 1] = { link = link, raid = isRaid, diff = d, inst = instanceID } end
					end
				end
			end
		end
	end
	if EJ_ResetLootFilter then pcall(EJ_ResetLootFilter) end
	if prevDiff and EJ_SetDifficulty then pcall(EJ_SetDifficulty, prevDiff) end
	if prevTier then pcall(EJ_SelectTier, prevTier) end
	return samples, tier
end

function ns:RunCalibration(callback)
	local samples, tier = ns:CollectCalibrationLinks()
	if not samples or #samples == 0 then
		if callback then callback(nil) end
		return false
	end
	for _, smp in ipairs(samples) do
		local inst = API.GetItemInstant(smp.link)
		if inst and API.RequestLoadItemDataByID then ns.Safe(API.RequestLoadItemDataByID, inst.itemID) end
	end
	local tries = 0
	local function finish()
		tries = tries + 1
		local byDiff, missing = {}, 0
		for _, smp in ipairs(samples) do
			local ilvl = API.GetItemLevel(smp.link)
			if ilvl and ilvl > 0 then
				-- Por instancia y dificultad: en Classic un "tier" del diario incluye todas las bandas de la expansión
				local key = (smp.raid and "r" or "d") .. smp.diff .. ":" .. tostring(smp.inst)
				local b = byDiff[key] or { min = math.huge, max = 0, raid = smp.raid, diff = smp.diff }
				b.min, b.max = math.min(b.min, ilvl), math.max(b.max, ilvl)
				byDiff[key] = b
			else
				missing = missing + 1
			end
		end
		if missing > #samples * 0.5 and tries < 4 then API.After(2, finish) return end
		local dungeonTop, raidLow, raidTop = 0, math.huge, 0
		local tierByDiff = {}
		for _, b in pairs(byDiff) do
			if b.raid then
				raidLow = math.min(raidLow, b.min)
				raidTop = math.max(raidTop, b.min) -- primer jefe de la banda/dificultad más alta
			else
				dungeonTop = math.max(dungeonTop, b.max)
			end
			-- Tramo mostrado: el mejor valor de cada dificultad
			local k = (b.raid and "r" or "d") .. b.diff
			local v = b.raid and b.min or b.max
			if not tierByDiff[k] or v > tierByDiff[k][1] then tierByDiff[k] = { v, b.diff, b.raid } end
		end
		local tiers = {}
		for _, t in pairs(tierByDiff) do tiers[#tiers + 1] = t end
		if dungeonTop == 0 and raidTop == 0 then if callback then callback(nil) end return end
		table.sort(tiers, function(a, b) return a[1] < b[1] end)
		local ref = dungeonTop > 0 and dungeonTop or raidLow
		local calib = {
			flavor = ns.FLAVOR, tier = tier, date = time and time() or 0,
			season = C_MythicPlus and C_MythicPlus.GetCurrentSeason and ns.Safe(C_MythicPlus.GetCurrentSeason) or nil,
			floor = math.floor(ref - (ns.FLAVOR == "RETAIL" and 50 or 13)),
			top = math.floor(math.max(raidTop, dungeonTop) + (UPGRADE_HEADROOM[ns.FLAVOR] or 0)),
			tiers = tiers,
		}
		ns.db.calib = ns.db.calib or {}
		ns.db.calib[ns.FLAVOR] = calib
		ns:Fire("CALIBRATED", calib)
		if callback then callback(calib) end
	end
	API.After(1, finish)
	return true
end

-- Valores de nivel de objeto vigentes (calibrados con el juego o, si no, la tabla del addon)
function ns:GetIlvlReference()
	local static = ns.ILVL[ns.FLAVOR]
	local c = ns.db and ns.db.calib and ns.db.calib[ns.FLAVOR]
	if c and c.top and c.floor and c.top > c.floor then
		local currentSeason = C_MythicPlus and C_MythicPlus.GetCurrentSeason and ns.Safe(C_MythicPlus.GetCurrentSeason)
		if not (c.season and currentSeason and currentSeason > 0 and c.season ~= currentSeason) then
			local DIFF_NAMES = ns.L.DIFF_NAMES or {}
			local tiers = {}
			for _, t in ipairs(c.tiers or {}) do
				tiers[#tiers + 1] = { t[1], (t[3] and ns.L.RAID or ns.L.DUNGEON) .. " " .. (DIFF_NAMES[t[2]] or tostring(t[2])) }
			end
			return { floor = c.floor, top = c.top, tiers = tiers, note = ns.L.CALIB_NOTE, calibrated = true }
		end
	end
	return static
end
