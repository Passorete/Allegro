-- GearAdvisor - Core/Grader.lua
-- Nota de la build actual según nivel, equipo y estadísticas.
local _, TS = ...; local ns = TS.GA
local API = ns.API

local BUDGET_COST = ns.BUDGET_COST

-- Estadísticas secundarias (en índice) que existen en cada versión
ns.DISTRIBUTION_STATS = {
	RETAIL = { "CRIT", "HASTE", "MASTERY", "VERS" },
	MISTS = { "CRIT", "HASTE", "MASTERY", "HIT", "EXP", "DODGE", "PARRY", "SPI" },
	CATA = { "CRIT", "HASTE", "MASTERY", "HIT", "EXP", "DODGE", "PARRY", "SPI" },
	WRATH = { "CRIT", "HASTE", "HIT", "EXP", "ARP", "DODGE", "PARRY", "BLOCK", "DEF" },
	TBC = { "CRIT", "HASTE", "HIT", "EXP", "ARP", "SPELLHIT", "SPELLCRIT", "SPELLHASTE", "DODGE", "PARRY", "BLOCK", "DEF", "RES" },
}

local GRADE_LETTERS = {
	{ 95, "S" }, { 85, "A" }, { 70, "B" }, { 55, "C" }, { 40, "D" }, { 25, "E" }, { 0, "F" },
}
local GRADE_COLORS = { S = "ffff8000", A = "ffa335ee", B = "ff0070dd", C = "ff1eff00", D = "ffffff00", E = "ffff8020", F = "ffff2020" }

function ns.GradeLetter(score)
	for _, g in ipairs(GRADE_LETTERS) do
		if score >= g[1] then return g[2], GRADE_COLORS[g[2]] end
	end
	return "F", GRADE_COLORS.F
end

-- Nota escolar española (0-10) y calificación
function ns.SchoolGrade(score)
	local nota = score / 10
	local label
	if nota >= 9 then label = "Sobresaliente"
	elseif nota >= 7 then label = "Notable"
	elseif nota >= 6 then label = "Bien"
	elseif nota >= 5 then label = "Suficiente"
	else label = "Insuficiente" end
	if ns.lang == "en" then
		local en = { Sobresaliente = "Outstanding", Notable = "Very good", Bien = "Good", Suficiente = "Pass", Insuficiente = "Fail" }
		label = en[label]
	end
	return nota, label
end

---------------------------------------------------------------------------
-- Instantánea del equipo
---------------------------------------------------------------------------
function ns:GetEquipmentSnapshot()
	local snap = { items = {}, count = 0, loading = 0 }
	for slot = 1, 19 do
		if slot ~= 4 and slot ~= 19 then
			local link = GetInventoryItemLink("player", slot)
			if link then
				local data = ns:GetEquipped(slot)
				if data then
					snap.items[slot] = data
					snap.count = snap.count + 1
				else
					snap.loading = snap.loading + 1
				end
			end
		end
	end
	return snap
end

-- Nivel de objeto medio equipado. Devuelve media y número de huecos de equipo vacíos.
--  * Retail, MoP, Cata, WotLK y TBC: el del juego (GetAverageItemLevel, el de la hoja de personaje).
--  * Classic Era y Forever: el juego no lo muestra y esa función no es de esa versión (cuenta los
--    huecos vacíos como 0 y baja mucho la media mientras subes). Aquí es la media de lo que llevas
--    puesto, con el arma de dos manos contando doble si la mano izquierda está vacía.
local GEAR_SLOTS = { 1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17 }

function ns.AverageItemLevel(snap)
	snap = snap or ns:GetEquipmentSnapshot()
	local slots = { unpack(GEAR_SLOTS) }
	if ns.HasRangedSlot() then slots[#slots + 1] = 18 end
	local total, n, empty = 0, 0, 0
	for _, slot in ipairs(slots) do
		local d = snap.items[slot]
		if d then
			total = total + (d.ilvl or 0)
			n = n + 1
			if slot == 16 and d.isTwoHand and not snap.items[17] then
				total = total + (d.ilvl or 0)
				n = n + 1
			end
		elseif slot ~= 17 or not (snap.items[16] and snap.items[16].isTwoHand) then
			if slot ~= 18 then empty = empty + 1 end
		end
	end
	if not ns.IsVanillaLike() and GetAverageItemLevel then
		local _, equipped = ns.Safe(GetAverageItemLevel)
		if equipped and equipped > 0 and not ns.IsSecret(equipped) then return equipped, empty end
	end
	if n == 0 then return 0, empty end
	return total / n, empty
end

-- /ga ilvl: nivel de cada pieza según cada fuente del juego y la media (para detectar diferencias)
function ns:ItemLevelReport()
	local L = ns.L
	ns:InvalidateEquipped()
	local snap = ns:GetEquipmentSnapshot()
	local avg, empty = ns.AverageItemLevel(snap)
	ns.Print(string.format(L.ILVL_DIAG_HEAD, ns.Fmt(avg, 1), empty or 0))
	local slots = { 1, 2, 3, 15, 5, 9, 10, 6, 7, 8, 11, 12, 13, 14, 16, 17, 18 }
	for _, slot in ipairs(slots) do
		local link = GetInventoryItemLink("player", slot)
		if link then
			local info = API.GetItemInfoTable(link)
			local base = info and info.baseIlvl
			local detailed = API.GetDetailedItemLevelInfo and ns.Safe(API.GetDetailedItemLevelInfo, link)
			local current
			if C_Item and C_Item.GetCurrentItemLevel and ItemLocation and ItemLocation.CreateFromEquipmentSlot then
				local loc = ns.Safe(ItemLocation.CreateFromEquipmentSlot, ItemLocation, slot)
				if loc then current = ns.Safe(C_Item.GetCurrentItemLevel, loc) end
			end
			local used = snap.items[slot] and snap.items[slot].ilvl
			local diff = (detailed and base and detailed ~= base) or (current and base and current ~= base)
			ns.Print(string.format(L.ILVL_DIAG_LINE, ns.SlotName(slot), link, tostring(used or "?"), tostring(base or "?"),
				tostring(detailed or "-"), tostring(current or "-")) .. (diff and ("  " .. ns.C("warn", L.ILVL_DIAG_DIFF)) or ""))
		end
	end
	if GetAverageItemLevel then
		local overall, equipped = ns.Safe(GetAverageItemLevel)
		ns.Print(string.format(L.ILVL_DIAG_GAME, ns.Fmt(equipped or 0, 1), ns.Fmt(overall or 0, 1)))
	end
end

-- Ranuras que se esperan ocupadas a este nivel
local function requiredSlots(ctx, snap)
	local req = { 1, 3, 5, 6, 7, 8, 9, 10, 15, 16 }
	local level = ctx.level
	if level >= 20 then
		for _, s in ipairs({ 2, 11, 12 }) do req[#req + 1] = s end
	end
	if level >= (ns.FLAVOR == "RETAIL" and 20 or 40) then
		req[#req + 1] = 13
		req[#req + 1] = 14
	end
	local style = ctx.def.weapon
	local mh = snap.items[16]
	local needsOH = (style == "DW" or style == "DW2H" or style == "1HS" or (style == "CASTER" and not (mh and mh.isTwoHand)))
	if mh and mh.isTwoHand and style ~= "DW2H" then needsOH = false end
	if needsOH and (style ~= "DW" or ctx.canDW) then req[#req + 1] = 17 end
	if ns.HasRangedSlot() and level >= 10 then req[#req + 1] = 18 end
	return req
end

local function statAmount(stat, snap, useAPI)
	if useAPI then
		local CR = ns.CR
		local map = {
			CRIT = { CR.CRIT_MELEE, CR.CRIT_RANGED, CR.CRIT_SPELL },
			HASTE = { CR.HASTE_MELEE, CR.HASTE_RANGED, CR.HASTE_SPELL },
			MASTERY = { CR.MASTERY }, VERS = { CR.VERSATILITY },
			HIT = { CR.HIT_MELEE, CR.HIT_RANGED, ns.FLAVOR ~= "TBC" and CR.HIT_SPELL or nil },
			SPELLHIT = { CR.HIT_SPELL }, SPELLCRIT = { CR.CRIT_SPELL }, SPELLHASTE = { CR.HASTE_SPELL },
			EXP = { CR.EXPERTISE }, ARP = { CR.ARMOR_PEN }, DODGE = { CR.DODGE }, PARRY = { CR.PARRY },
			BLOCK = { CR.BLOCK }, DEF = { CR.DEFENSE },
		}
		local crs = map[stat]
		if crs then
			local best = 0
			for _, cr in pairs(crs) do
				best = math.max(best, API.CombatRating(cr))
			end
			if best > 0 then return best end
		end
	end
	local total = 0
	for _, d in pairs(snap.items) do
		total = total + (d.stats[stat] or 0)
	end
	return total
end

---------------------------------------------------------------------------
-- Cálculo de la nota
---------------------------------------------------------------------------
function ns:ComputeGrade(ctx)
	ctx = ctx or ns:GetContext()
	if not ctx then return nil end
	local snap = ns:GetEquipmentSnapshot()
	local w = ctx.weights
	local L = ns.L
	local R = { parts = {}, tips = {}, good = {}, snap = snap, ctx = ctx }
	local flavorIlvl = ns:GetIlvlReference()
	R.ilvlCalibrated = flavorIlvl and flavorIlvl.calibrated

	-- 1) Nivel de objeto / equipo al día (40)
	local avg = ns.AverageItemLevel(snap)
	R.avgIlvl = avg
	local ilvlFrac
	if ctx.isMax and flavorIlvl then
		ilvlFrac = ns.Clamp((avg - flavorIlvl.floor) / (flavorIlvl.top - flavorIlvl.floor), 0, 1) ^ 0.8
		local tierName
		for _, t in ipairs(flavorIlvl.tiers) do
			if avg >= t[1] then tierName = t[2] end
		end
		R.ilvlTier = tierName
		R.ilvlTarget = flavorIlvl.top
		if ilvlFrac < 0.6 then
			R.tips[#R.tips + 1] = string.format(L.TIP_ILVL_LOW, ns.Fmt(avg, 1), flavorIlvl.top)
		end
	else
		local grace = (ns.FLAVOR == "RETAIL") and 8 or 5
		local sum, n, outdated = 0, 0, {}
		for slot, d in pairs(snap.items) do
			local f = 1
			if not d.isHeirloom and (d.minLevel or 0) > 1 then
				local gap = ctx.level - d.minLevel
				if gap > grace then f = math.max(0, 1 - (gap - grace) / 15) end
			elseif not d.isHeirloom and ctx.level > 15 then
				f = 0.5
			end
			if f < 0.5 then outdated[#outdated + 1] = ns.SlotName(slot) end
			sum = sum + f
			n = n + 1
		end
		ilvlFrac = n > 0 and (sum / n) or 0
		if #outdated > 0 then
			R.tips[#R.tips + 1] = string.format(L.TIP_OUTDATED, table.concat(outdated, ", "))
		end
		-- Retail/Forever: el juego conoce el nivel de objeto mínimo de tu nivel (C_PaperDollInfo.GetMinItemLevel)
		local minIlvl = API.GetMinItemLevel and tonumber(ns.Safe(API.GetMinItemLevel))
		if minIlvl and minIlvl > 0 and avg > 0 then
			R.minIlvl = minIlvl
			if avg < minIlvl then
				ilvlFrac = math.min(ilvlFrac, 0.5 * avg / minIlvl)
				R.tips[#R.tips + 1] = string.format(L.TIP_BELOW_MIN_ILVL, ns.Fmt(avg, 0), ns.Fmt(minIlvl, 0))
			end
		end
	end
	R.parts[#R.parts + 1] = { key = "ILVL", label = L.PART_ILVL, max = 40, value = 40 * ilvlFrac }

	-- 2) Estadísticas (25): aprovechamiento, distribución y topes
	local usefulBudget, totalBudget = 0, 0
	local wasteItems = {}
	for slot, d in pairs(snap.items) do
		local itemUseful, itemTotal = 0, 0
		for stat, v in pairs(d.stats) do
			local cost = BUDGET_COST[stat]
			if cost and v > 0 then
				itemTotal = itemTotal + v * cost
				if (w[stat] or 0) > 0 then itemUseful = itemUseful + v * cost end
			end
		end
		usefulBudget = usefulBudget + itemUseful
		totalBudget = totalBudget + itemTotal
		if itemTotal > 0 and itemUseful / itemTotal < 0.6 then wasteItems[#wasteItems + 1] = ns.SlotName(slot) end
	end
	local useful = totalBudget > 0 and (usefulBudget / totalBudget) or 1
	R.useful = useful
	if #wasteItems > 0 then
		R.tips[#R.tips + 1] = string.format(L.TIP_WASTED, table.concat(wasteItems, ", "))
	end

	-- Distribución de secundarias (versiones con índices)
	local dist
	local ratingFlavor = not ns.IsVanillaLike()
	if ratingFlavor then
		local useAPI = true
		local secs, totalV, value = {}, 0, 0
		local hitLike = ns.HitLikeStats(ctx)
		for _, stat in ipairs(ns.DISTRIBUTION_STATS[ns.FLAVOR] or {}) do
			local v = hitLike[stat] and 0 or statAmount(stat, snap, useAPI)
			if not hitLike[stat] and (v > 0 or (w[stat] or 0) > 0) then
				secs[#secs + 1] = { stat = stat, v = v, w = w[stat] or 0 }
			end
		end
		local weightsList = {}
		for _, s in ipairs(secs) do
			if s.w > 0 then weightsList[#weightsList + 1] = s.w end
			local cap = ctx.capByStat[s.stat]
			local eff
			if cap and cap.cap > 0 then
				local within = math.min(s.v, cap.cap)
				eff = s.w * within + s.w * ns.OVERCAP_FACTOR * (s.v - within)
			else
				eff = s.w * s.v
			end
			value = value + eff
			totalV = totalV + s.v
		end
		table.sort(weightsList, function(a, b) return a > b end)
		if totalV > 0 and #weightsList >= 2 then
			local wHigh = (weightsList[1] + weightsList[2]) / 2
			local wLow = weightsList[#weightsList] * 0.85
			local E = value / totalV
			dist = ns.Clamp((E - wLow) / math.max(0.0001, wHigh - wLow), 0, 1)
		end
		R.secondaries = secs
		R.secondaryTotal = totalV
	end
	R.distribution = dist

	-- Topes
	local capScore
	if #ctx.caps > 0 then
		capScore = 1
		R.capsStatus = {}
		for _, c in ipairs(ctx.caps) do
			local frac = c.cap > 0 and ns.Clamp(c.have / c.cap, 0, 2) or 1
			R.capsStatus[#R.capsStatus + 1] = { stat = c.stat, have = c.have, cap = c.cap, note = c.note, kind = c.kind }
			local dHave, dCap = c.displayHave or c.have, c.displayCap or c.cap
			if frac < 1 then
				capScore = capScore * (0.4 + 0.6 * frac)
				R.tips[#R.tips + 1] = string.format(L.TIP_UNDER_CAP, ns.StatName(c.stat), ns.Fmt(dHave, 1), ns.Fmt(dCap, 1))
			elseif frac > 1.15 then
				capScore = capScore * 0.92
				R.tips[#R.tips + 1] = string.format(L.TIP_OVER_CAP, ns.StatName(c.stat), ns.Fmt(dHave, 1), ns.Fmt(dCap, 1))
			else
				R.good[#R.good + 1] = string.format(L.GOOD_CAP, ns.StatName(c.stat))
			end
		end
	end

	-- Rendimientos decrecientes en Retail (por encima de ~30 % desde índice)
	if ns.FLAVOR == "RETAIL" then
		local CR = ns.CR
		for stat, cr in pairs({ CRIT = CR.CRIT_MELEE, HASTE = CR.HASTE_MELEE, MASTERY = CR.MASTERY, VERS = CR.VERSATILITY }) do
			local pct = API.CombatRatingBonus(cr)
			if pct > 30 then
				R.tips[#R.tips + 1] = string.format(L.TIP_DR, ns.StatName(stat), ns.Fmt(pct, 1))
			end
		end
	end

	local comps = { { useful, 0.4 } }
	if dist then comps[#comps + 1] = { dist, 0.35 } end
	if capScore then comps[#comps + 1] = { capScore, 0.35 } end
	local sumW, sumV = 0, 0
	for _, c in ipairs(comps) do sumV = sumV + c[1] * c[2]; sumW = sumW + c[2] end
	R.parts[#R.parts + 1] = { key = "STATS", label = L.PART_STATS, max = 25, value = 25 * (sumV / sumW) }

	-- 3) Encantamientos y gemas (15) - solo cerca del nivel máximo
	if ctx.level >= ctx.maxLevel - 2 then
		local slots = ns.ENCHANT_SLOTS[ns.FLAVOR] or {}
		local need, have, missing = 0, 0, {}
		for _, slot in ipairs(slots) do
			local d = snap.items[slot]
			local applies = d ~= nil
			if d and slot == 17 then
				applies = d.isWeapon or (d.isShield and ns.FLAVOR ~= "RETAIL") or (d.equipLoc == "INVTYPE_HOLDABLE" and (ns.FLAVOR == "CATA" or ns.FLAVOR == "MISTS"))
			end
			if d and slot == 18 then
				applies = ctx.classFile == "HUNTER" and d.isRangedWeapon
			end
			if applies then
				need = need + 1
				if (d.enchant or 0) > 0 then have = have + 1 else missing[#missing + 1] = ns.SlotName(slot) end
			end
		end
		local sockets, filled = 0, 0
		for _, d in pairs(snap.items) do
			sockets = sockets + (d.sockets or 0)
			filled = filled + math.min(d.gems or 0, d.sockets or 0)
		end
		local enchFrac = need > 0 and have / need or 1
		local gemFrac = sockets > 0 and filled / sockets or 1
		if #missing > 0 then R.tips[#R.tips + 1] = string.format(L.TIP_ENCHANTS, table.concat(missing, ", ")) end
		if sockets > filled then R.tips[#R.tips + 1] = string.format(L.TIP_GEMS, sockets - filled) end
		R.enchants = { need = need, have = have, sockets = sockets, filled = filled }
		R.parts[#R.parts + 1] = { key = "ENCH", label = L.PART_ENCHANTS, max = 15, value = 15 * (0.7 * enchFrac + 0.3 * gemFrac) }
	end

	-- 4) Idoneidad de los objetos (10)
	local issues = {}
	for slot, d in pairs(snap.items) do
		if d.armorType and ns.ARMOR_SLOTS[slot] and ctx.expectedArmor and d.armorType < ctx.expectedArmor and (ctx.armorSpec or ns.FLAVOR == "RETAIL") then
			issues[#issues + 1] = string.format(L.ISSUE_ARMOR, ns.SlotName(slot))
		end
		if ns.AtLeast("CATA") then
			local prim = ns.ItemPrimaryStats(d)
			if #prim > 0 then
				local any = false
				for _, p in ipairs(prim) do if (w[p] or 0) > 0 then any = true end end
				if not any then issues[#issues + 1] = string.format(L.ISSUE_PRIMARY, ns.SlotName(slot)) end
			end
		end
	end
	local mh = snap.items[16]
	local style = ctx.def.weapon
	if mh and mh.isWeapon then
		if style == "2H" and not mh.isTwoHand and not mh.isRangedWeapon then issues[#issues + 1] = L.ISSUE_WANT_2H
		elseif style == "1HS" and mh.isTwoHand then issues[#issues + 1] = L.ISSUE_WANT_SHIELD
		elseif ctx.def.daggers and mh.subclassID ~= ns.WEAPON.DAGGER then issues[#issues + 1] = L.ISSUE_WANT_DAGGERS end
	end
	for _, s in ipairs(issues) do R.tips[#R.tips + 1] = s end
	R.parts[#R.parts + 1] = { key = "FIT", label = L.PART_FIT, max = 10, value = 10 * math.max(0, 1 - 0.2 * #issues) }

	-- 5) Equipo completo (10)
	local req = requiredSlots(ctx, snap)
	local filledSlots, empty = 0, {}
	for _, slot in ipairs(req) do
		if snap.items[slot] then filledSlots = filledSlots + 1 else empty[#empty + 1] = ns.SlotName(slot) end
	end
	if #empty > 0 then R.tips[#R.tips + 1] = string.format(L.TIP_EMPTY, table.concat(empty, ", ")) end
	R.parts[#R.parts + 1] = { key = "SLOTS", label = L.PART_SLOTS, max = 10, value = 10 * (filledSlots / math.max(1, #req)) }

	-- Total
	local got, max = 0, 0
	for _, p in ipairs(R.parts) do got = got + p.value; max = max + p.max end
	R.score = max > 0 and (got / max * 100) or 0
	R.letter, R.letterColor = ns.GradeLetter(R.score)
	R.nota, R.notaLabel = ns.SchoolGrade(R.score)
	return R
end
