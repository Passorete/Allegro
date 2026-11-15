-- GearAdvisor - Core/Scoring.lua
-- Puntuación de objetos y comparación con lo que llevas equipado.
local _, TS = ...; local ns = TS.GA

-- Valor aproximado de una gema (en unidades de la estadística indicada)
local GEM_SIZE = {
	TBC = { primary = 8, AP = 16, SP = 9, HEAL = 18 },
	WRATH = { primary = 16, AP = 32, SP = 19, HEAL = 19 },
	CATA = { primary = 40 },
	MISTS = { primary = 160 },
}

local function socketValue(data, ctx)
	local w = ctx.weights
	if w.SOCKET then return w.SOCKET end
	if ns.IsVanillaLike() then return 0 end
	if ns.FLAVOR == "RETAIL" then
		local sec = 0
		for stat, v in pairs(data.stats) do
			if ns.SECONDARY_STATS[stat] then sec = sec + v end
		end
		return 0.15 * sec * (ctx.topSecondary or 0.5)
	end
	local g = GEM_SIZE[ns.FLAVOR]
	if not g then return 0 end
	local best = (w[ctx.def.primary] or 0) * g.primary
	if g.AP and w.AP then best = math.max(best, w.AP * g.AP) end
	if g.SP and w.SP then best = math.max(best, w.SP * g.SP) end
	if g.HEAL and w.HEAL then best = math.max(best, w.HEAL * g.HEAL) end
	return best
end

-- Estadísticas efectivas del objeto (añade bonos raciales de arma)
function ns.EffectiveStats(data, ctx)
	local racial = ctx.racial
	if not (data.isWeapon and racial and (racial.weaponSkill or racial.expertise or racial.rangedCrit) and ns.IsPhysicalSpec(ctx)) then
		return data.stats, nil
	end
	local s = ns.CopyTable(data.stats)
	local sub = data.subclassID
	local note
	if racial.weaponSkill and racial.weaponSkill[sub] then
		s.WEAPONSKILL = (s.WEAPONSKILL or 0) + racial.weaponSkill[sub]
		note = racial.text
	end
	if racial.expertise and racial.expertise[sub] then
		s.EXP = (s.EXP or 0) + racial.expertise[sub]
		note = racial.text
	end
	if racial.rangedCrit and racial.rangedCrit[sub] then
		s.CRIT = (s.CRIT or 0) + racial.rangedCrit[sub]
		note = racial.text
	end
	return s, note
end

-- Cantidad que aporta un objeto a un tope (el tope puede agrupar varias estadísticas:
-- p. ej. golpe + espíritu convertido en golpe para Sombras/Equilibrio/Elemental)
local function poolAmount(stats, cap)
	local x = stats[cap.stat] or 0
	if cap.pool then
		for _, s in ipairs(cap.pool) do x = x + (stats[s] or 0) end
	end
	return x
end

-- Valor de "x" puntos para un tope partiendo de "base": hasta el tope vale el peso
-- completo; entre el tope y el segundo tope (parada de tanques) vale overcap; después casi nada.
local function cappedValue(x, base, cap, w)
	if x <= 0 then return 0 end
	local room1 = math.max(0, cap.cap - base)
	local a = math.min(x, room1)
	local rest = x - a
	local over = cap.overcap or ns.OVERCAP_FACTOR
	if cap.cap2 and cap.cap2 > cap.cap then
		local room2 = math.max(0, cap.cap2 - math.max(base, cap.cap))
		local b = math.min(rest, room2)
		return w * a + w * over * b + w * 0.02 * (rest - b)
	end
	return w * a + w * over * rest
end

--[[ Puntúa un objeto para un contexto.
  opts.slot    = ranura donde iría (afecta al DPS de mano izquierda)
  opts.capBase = { [estadística del tope] = valor actual SIN el objeto que se reemplaza }
  Devuelve: puntuación, info { racialNote, penalties = {...} } ]]
function ns:ScoreItem(data, ctx, opts)
	if not data or not ctx then return 0, {} end
	opts = opts or {}
	local w = ctx.weights
	local stats, racialNote = ns.EffectiveStats(data, ctx)
	local score = 0
	local info = { racialNote = racialNote, penalties = {} }

	-- 1) Estadísticas con tope (agrupadas)
	local handled = {}
	if opts.capBase then
		for _, cap in ipairs(ctx.caps) do
			local wt = w[cap.stat] or 0
			if wt > 0 and opts.capBase[cap.stat] ~= nil then
				score = score + cappedValue(poolAmount(stats, cap), opts.capBase[cap.stat], cap, wt)
			end
			handled[cap.stat] = true
			if cap.pool then for _, s2 in ipairs(cap.pool) do handled[s2] = true end end
		end
	end

	-- 2) Resto de estadísticas (peso lineal)
	for stat, v in pairs(stats) do
		if not handled[stat] and v and v > 0 then
			local wt = w[stat]
			if stat == "DPS" then
				if data.isRangedWeapon then
					wt = w.RDPS or 0
				elseif opts.slot == 17 then
					wt = (wt or 0) * (w.OHDPS or 0.5)
				end
			end
			if wt and wt ~= 0 then score = score + wt * v end
		end
	end

	if data.sockets and data.sockets > 0 then
		-- Tempo Suite: con colores y bono de huecos cuando se conocen (TBC a MoP)
		local gemScore = ns.Gems and ns.Gems:SocketScore(data, ctx)
		if gemScore and not w.SOCKET then
			score = score + gemScore
		else
			score = score + data.sockets * socketValue(data, ctx)
		end
	end

	-- Especialización en armadura (Cata, MoP, Retail): perder +5 % de principal
	local slot = opts.slot
	if data.armorType and slot and ns.ARMOR_SLOTS[slot] and ctx.expectedArmor and ctx.armorSpec then
		if data.armorType < ctx.expectedArmor then
			local primaryW = w[ctx.def.primary] or 0
			local penalty = 0.05 * (ctx.primaryTotal or 0) * primaryW
			if penalty <= 0 then penalty = score * 0.35 end
			score = score - penalty
			info.penalties[#info.penalties + 1] = "ARMOR"
		end
	end
	if score < 0 then score = 0 end
	return score, info
end

---------------------------------------------------------------------------
-- Comparación con el equipo actual
---------------------------------------------------------------------------
-- Valor actual de cada tope SIN los objetos que se quitan (con sus bonos raciales)
local function capBaseFor(ctx, removed)
	if #ctx.caps == 0 then return nil end
	local base = {}
	for _, c in ipairs(ctx.caps) do
		local v = c.have
		for _, d in ipairs(removed) do
			if d then v = v - poolAmount(ns.EffectiveStats(d, ctx), c) end
		end
		base[c.stat] = math.max(0, v)
	end
	return base
end

local function addStats(base, data, ctx)
	if not base or not data then return base end
	local r = {}
	local stats = ns.EffectiveStats(data, ctx)
	for _, c in ipairs(ctx.caps) do
		if base[c.stat] ~= nil then r[c.stat] = base[c.stat] + poolAmount(stats, c) end
	end
	return r
end

local function scoreSet(ctx, entries, base)
	-- entries = { {data, slot}, ... } puntuadas en orden acumulando topes
	local total = 0
	for _, e in ipairs(entries) do
		if e[1] then
			total = total + ns:ScoreItem(e[1], ctx, { slot = e[2], capBase = base })
			base = addStats(base, e[1], ctx)
		end
	end
	return total
end

-- Mismo objeto: mismo enlace, o mismo ID y nivel de objeto (el equipado lleva encantamientos y gemas)
local function sameItem(a, b)
	if not (a and b) then return false end
	if a.link == b.link then return true end
	return a.itemID ~= nil and a.itemID == b.itemID and (a.ilvl or 0) == (b.ilvl or 0)
end

local SHIELD_CLASSES = { WARRIOR = true, PALADIN = true, SHAMAN = true }

-- Armas que cada clase puede llegar a usar (Classic Era a WotLK, Forever incluido: se aprenden con el
-- maestro de armas). 0 hacha 1M, 1 hacha 2M, 2 arco, 3 arma de fuego, 4 maza 1M, 5 maza 2M, 6 arma de
-- asta, 7 espada 1M, 8 espada 2M, 10 bastón, 13 puño, 15 daga, 16 arrojadiza, 18 ballesta, 19 varita
local function set(...) local t = {} for _, v in ipairs({ ... }) do t[v] = true end return t end
local CLASS_WEAPONS = {
	WARRIOR = set(0, 1, 2, 3, 4, 5, 6, 7, 8, 10, 13, 15, 16, 18),
	PALADIN = set(0, 1, 4, 5, 6, 7, 8),
	HUNTER = set(0, 1, 2, 3, 6, 7, 8, 10, 13, 15, 16, 18),
	ROGUE = set(2, 3, 4, 7, 13, 15, 16, 18),
	PRIEST = set(4, 10, 15, 19),
	SHAMAN = set(0, 1, 4, 5, 10, 13, 15),
	MAGE = set(7, 10, 15, 19),
	WARLOCK = set(7, 10, 15, 19),
	DRUID = set(4, 5, 6, 10, 13, 15),
	DEATHKNIGHT = set(0, 1, 4, 5, 6, 7, 8),
}
ns.CLASS_WEAPONS = CLASS_WEAPONS

--[[ ¿Por qué no puedes usar este objeto, y es para siempre?
  Devuelve kind, extra:
    "LEVEL"   -> armadura que tu clase aprende más adelante (placas o malla a nivel 40); extra = nivel
    "LEARN"   -> arma que tu clase puede usar pero aún no has aprendido (maestro de armas)
    "NEVER"   -> tu clase no podrá usarlo nunca (tipo de armadura, arma, escudo, varita...)
    "OTHER"   -> otro requisito (profesión, reputación, raza...): extra = texto del juego ]]
function ns.UnusableKind(data, ctx)
	local class = ctx.classFile
	if data.armorType and ns.CLASS_ARMOR[class] then
		local now = ns.ExpectedArmor(class, ns.PlayerLevel()) or 0
		local best = ns.ExpectedArmor(class, 999) or 0
		if data.armorType > best then return "NEVER" end
		if data.armorType > now then return "LEVEL", 40 end
	end
	if data.isShield then
		return SHIELD_CLASSES[class] and "OTHER" or "NEVER", data.unusableReason
	end
	if data.isWeapon and data.subclassID then
		local sub = data.subclassID
		local list = CLASS_WEAPONS[class]
		if sub == ns.WEAPON.WARGLAIVE then return class == "DEMONHUNTER" and "OTHER" or "NEVER" end
		if list and not ns.AtLeast("CATA") then
			if list[sub] then return "LEARN", data.unusableReason end
			return "NEVER"
		end
		-- Cata en adelante: las armas de tu clase se conocen sin entrenar
		if list and not list[sub] then return "NEVER" end
	end
	return "OTHER", data.unusableReason
end

-- Estilo de arma de la especialización
local function styleOf(ctx)
	return ctx.def.weapon or "ANY"
end

--[[ Compara un objeto con el equipo actual.
  Devuelve una tabla:
  { status = "ok"|"loading"|"notequip", data, newScore, oldScore, pct,
    slot, replaced = {data...}, empty, equipped, notes = {...}, warnings = {...} } ]]
function ns:CompareItem(link, ctx)
	ctx = ctx or ns:GetContext()
	if not ctx then return { status = "nocontext" } end
	local data, status = ns:GetItemData(link)
	if not data then return { status = status or "loading" } end
	local kind = ns.GetSlotKind(data)
	if not kind then return { status = "notequip", data = data } end

	local res = { status = "ok", data = data, notes = {}, warnings = {} }
	local style = styleOf(ctx)

	-- Ranuras simples o dobles (anillos, abalorios)
	if type(kind) == "table" then
		local best
		for _, slot in ipairs(kind) do
			local old = ns:GetEquipped(slot)
			if sameItem(old, data) then
				res.equipped = true
				best = { slot = slot, old = old, newScore = 0, oldScore = 0, delta = 0 }
				break
			end
			local base = capBaseFor(ctx, { old })
			local newScore = ns:ScoreItem(data, ctx, { slot = slot, capBase = base })
			local oldScore = old and ns:ScoreItem(old, ctx, { slot = slot, capBase = base }) or 0
			local delta = newScore - oldScore
			if not best or delta > best.delta then
				best = { slot = slot, old = old, newScore = newScore, oldScore = oldScore, delta = delta }
			end
		end
		res.slot = best.slot
		res.replaced = { best.old }
		res.newScore, res.oldScore = best.newScore, best.oldScore
		res.empty = (best.old == nil)
	else
		-- Armas
		local mh = ns:GetEquipped(16)
		local oh = ns:GetEquipped(17)
		local mh2H = mh and mh.isTwoHand
		local newScore, oldScore, replaced, slot

		-- Compara contra una sola ranura (16 o 17) y devuelve la mejor opción
		local function bestOf(slots)
			local best
			for _, s in ipairs(slots) do
				local old = (s == 16) and mh or oh
				local base = capBaseFor(ctx, { old })
				local n = ns:ScoreItem(data, ctx, { slot = s, capBase = base })
				local o = old and ns:ScoreItem(old, ctx, { slot = s, capBase = base }) or 0
				if not best or (n - o) > (best.n - best.o) then best = { slot = s, n = n, o = o, old = old } end
			end
			return best
		end

		if sameItem(mh, data) or sameItem(oh, data) then
			res.equipped = true
			newScore, oldScore, replaced, slot = 0, 0, { mh }, 16
		elseif style == "DW2H" and data.isWeapon and not data.isRangedWeapon then
			-- Empuñadura de titán: cualquier arma puede ir en cualquier mano
			local slots = (kind == "MAINHAND" and { 16 }) or (kind == "OFFHAND" and { 17 }) or { 16, 17 }
			local b = bestOf(slots)
			slot, replaced, newScore, oldScore = b.slot, { b.old }, b.n, b.o
		elseif kind == "WEAPON2H" then
			local base = capBaseFor(ctx, { mh, oh })
			slot, replaced = 16, { mh, oh }
			newScore = ns:ScoreItem(data, ctx, { slot = 16, capBase = base })
			oldScore = scoreSet(ctx, { { mh, 16 }, { oh, 17 } }, base)
			if style == "1HS" then res.warnings[#res.warnings + 1] = "STYLE_NEEDS_SHIELD" end
			if style == "DW" and not mh2H and not data.isRangedWeapon then res.warnings[#res.warnings + 1] = "STYLE_DW" end
		else
			-- Una mano, mano derecha o mano izquierda
			local targetSlot
			if kind == "OFFHAND" then
				targetSlot = 17
			elseif kind == "MAINHAND" then
				targetSlot = 16
			else -- WEAPON1H
				if ctx.canDW and mh and not mh2H and oh and oh.isWeapon then
					-- Doble empuñadura: reemplaza la más débil
					targetSlot = bestOf({ 16, 17 }).slot
				elseif ctx.canDW and mh and not mh2H and not oh and (style == "DW" or style == "DW2H") then
					targetSlot = 17
				else
					targetSlot = 16
				end
			end
			slot = targetSlot
			if mh2H then
				-- Llevas un arma de dos manos: compara con la mitad de su valor
				local base = capBaseFor(ctx, { mh })
				replaced = { mh }
				newScore = ns:ScoreItem(data, ctx, { slot = slot, capBase = base })
				oldScore = 0.5 * ns:ScoreItem(mh, ctx, { slot = 16, capBase = base })
				res.notes[#res.notes + 1] = "VS_HALF_2H"
				res.halfOld = true
				if style == "2H" then res.warnings[#res.warnings + 1] = "STYLE_2H" end
			else
				local old = (slot == 17) and oh or mh
				local base = capBaseFor(ctx, { old })
				replaced = { old }
				newScore = ns:ScoreItem(data, ctx, { slot = slot, capBase = base })
				oldScore = old and ns:ScoreItem(old, ctx, { slot = slot, capBase = base }) or 0
				if style == "2H" and data.isWeapon then res.warnings[#res.warnings + 1] = "STYLE_2H" end
				if style == "1HS" and slot == 17 and not data.isShield then res.warnings[#res.warnings + 1] = "STYLE_NEEDS_SHIELD" end
			end
		end
		res.newScore, res.oldScore, res.replaced, res.slot = newScore, oldScore, replaced, slot
		res.empty = (#(replaced or {}) == 0) or (replaced[1] == nil and replaced[2] == nil)
	end

	-- Porcentaje de mejora
	if res.equipped then
		res.pct = 0
	elseif (res.oldScore or 0) > 0 then
		res.pct = (res.newScore - res.oldScore) / res.oldScore * 100
	elseif (res.newScore or 0) > 0 then
		res.pct = nil
		if res.replaced and (res.replaced[1] or res.replaced[2]) then
			res.zeroOld = true -- lo que llevas no aporta nada a tu especialización
			res.empty = false
		else
			res.empty = true
		end
	else
		res.pct = 0
	end

	-- Avisos generales
	local def = ctx.def
	local level = ns.PlayerLevel()
	if data.isWeapon and data.subclassID then
		-- Competencias que el tooltip no siempre marca en rojo
		local sub = data.subclassID
		if ns.RANGED_WEAPONS[sub] and not ns.HasRangedSlot() and ctx.classFile ~= "HUNTER" then data.unusable = true end
		if sub == ns.WEAPON.WAND and not (ctx.classFile == "PRIEST" or ctx.classFile == "MAGE" or ctx.classFile == "WARLOCK") then data.unusable = true end
		if sub == ns.WEAPON.WARGLAIVE and ctx.classFile ~= "DEMONHUNTER" then data.unusable = true end
	end
	if data.isShield and not SHIELD_CLASSES[ctx.classFile] then data.unusable = true end
	if data.unusable then
		res.warnings[#res.warnings + 1] = "UNUSABLE"
		res.unusable = true
		res.unusableKind, res.unusableExtra = ns.UnusableKind(data, ctx)
		-- se podrá usar más adelante (nivel o aprendiendo el arma): sigue contando para mejorar
		res.unusableLater = (res.unusableKind == "LEVEL" or res.unusableKind == "LEARN")
	end
	if (data.minLevel or 0) > level then res.reqLevel = data.minLevel end
	if data.armorType and res.slot and ns.ARMOR_SLOTS[res.slot] and ctx.expectedArmor then
		if data.armorType < ctx.expectedArmor then res.warnings[#res.warnings + 1] = "ARMOR_LOW" end
	end
	if ns.AtLeast("CATA") then
		local prim = ns.ItemPrimaryStats(data)
		if #prim > 0 then
			local any = false
			for _, p in ipairs(prim) do if (ctx.weights[p] or 0) > 0 then any = true end end
			if not any then res.warnings[#res.warnings + 1] = "WRONG_PRIMARY" end
		end
	end
	if def.daggers and data.isWeapon and data.subclassID ~= ns.WEAPON.DAGGER and not data.isRangedWeapon then
		res.notes[#res.notes + 1] = "DAGGERS"
	end
	local _, racialNote = ns.EffectiveStats(data, ctx)
	res.racialNote = racialNote

	local old = res.replaced and res.replaced[1]
	if old then res.ilvlDiff = (data.ilvl or 0) - (old.ilvl or 0) end

	-- Efectos especiales ("Uso:", procs): un abalorio con efecto no se puede valorar por estadísticas
	local effectNew = data.hasEffect
	local effectOld = false
	for _, d in ipairs(res.replaced or {}) do if d and d.hasEffect then effectOld = true end end
	if data.isTrinket and (effectNew or effectOld) and not res.equipped then
		res.uncertain = true
		res.notes[#res.notes + 1] = "TRINKET"
	elseif effectNew or effectOld then
		res.notes[#res.notes + 1] = "EFFECT"
	end

	-- Bonificaciones de conjunto (setID oficial de C_Item.GetItemInfo)
	if not res.equipped then
		local function countSet(setID, exceptSlot)
			if not setID then return 0 end
			local n = 0
			for slot = 1, 19 do
				if slot ~= exceptSlot then
					local d = ns:GetEquipped(slot)
					if d and d.setID == setID then n = n + 1 end
				end
			end
			return n
		end
		if old and old.setID and old.setID ~= data.setID then
			local have = countSet(old.setID)
			if have >= 2 then
				res.setBreak = { id = old.setID, from = have, to = have - 1 }
				res.warnings[#res.warnings + 1] = "SET_BREAK"
			end
		end
		if data.setID and (not old or old.setID ~= data.setID) then
			local after = countSet(data.setID, res.slot) + 1
			if after >= 2 then res.setGain = { id = data.setID, to = after } end
		end
	end

	-- Fiabilidad de la comparación (se muestra "~" delante del % cuando es baja)
	local conf = (ctx.weightSource == "custom" and 3) or (ctx.weightSource == "guide" and 2) or 1
	if res.uncertain then conf = conf - 1 end
	if (effectNew or effectOld) and not data.isTrinket then conf = conf - 1 end
	if data.statsFromTooltip then conf = conf - 1 end
	if ctx.specSource == "default" then conf = conf - 1 end
	res.confidence = (conf >= 3 and "HIGH") or (conf == 2 and "MEDIUM") or "LOW"
	return res
end

-- Clasificación: "UP", "DOWN", "SIDE", "EMPTY", "EQUIPPED"
function ns.Verdict(res)
	if not res or res.status ~= "ok" then return nil end
	if res.equipped then return "EQUIPPED" end
	if res.uncertain then return "UNCERTAIN" end
	if res.zeroOld then return "UP" end
	if res.empty and (res.newScore or 0) > 0 and not res.pct then return "EMPTY" end
	local p = res.pct or 0
	local threshold = (ns.db and ns.db.sidegradeThreshold) or 1
	if p > threshold then return "UP" end
	if p < -threshold then return "DOWN" end
	return "SIDE"
end

---------------------------------------------------------------------------
-- Mejoras en las bolsas
---------------------------------------------------------------------------
function ns:ScanBags(ctx)
	ctx = ctx or ns:GetContext()
	local results = {}
	local pending = 0
	if not ctx or not ns.API.GetContainerNumSlots then return results, 0 end
	local lastBag = (NUM_BAG_SLOTS or 4)
	if _G.NUM_TOTAL_EQUIPPED_BAG_SLOTS then lastBag = _G.NUM_TOTAL_EQUIPPED_BAG_SLOTS end
	for bag = 0, lastBag do
		local n = ns.Safe(ns.API.GetContainerNumSlots, bag) or 0
		for slot = 1, n do
			local link = ns.Safe(ns.API.GetContainerItemLink, bag, slot)
			if link then
				local res = ns:CompareItem(link, ctx)
				if res.status == "loading" then
					pending = pending + 1
				elseif res.status == "ok" then
					local v = ns.Verdict(res)
					local blocked = false
					for _, wkey in ipairs(res.warnings) do
						if wkey == "UNUSABLE" or wkey == "WRONG_PRIMARY" then blocked = true end
					end
					if (v == "UP" or v == "EMPTY") and not blocked then
						res.bag, res.bagSlot = bag, slot
						results[#results + 1] = res
					end
				end
			end
		end
	end
	table.sort(results, function(a, b)
		local pa = a.pct or 999
		local pb = b.pct or 999
		return pa > pb
	end)
	return results, pending
end
