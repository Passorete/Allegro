-- GearAdvisor - Core/Talents.lua
-- Talentos recomendados: lee tu árbol real del juego, lo compara con el plan de tu especialización
-- (Data/Talents.lua) y te dice dónde va el siguiente punto. Avisa al subir de nivel si te quedan
-- puntos libres. No toca los talentos: solo recomienda.
local _, TS = ...; local ns = TS.GA
local API = ns.API

local Tal = {}
ns.Talents = Tal

local MAX_TALENTS = 40

---------------------------------------------------------------------------
-- Nombres: sin mayúsculas, tildes ni signos (el cliente puede estar en español o en inglés)
---------------------------------------------------------------------------
local ACCENTS = { ["á"] = "a", ["é"] = "e", ["í"] = "i", ["ó"] = "o", ["ú"] = "u", ["ü"] = "u", ["ñ"] = "n",
	["Á"] = "a", ["É"] = "e", ["Í"] = "i", ["Ó"] = "o", ["Ú"] = "u", ["Ü"] = "u", ["Ñ"] = "n" }

function Tal.Norm(s)
	s = tostring(s or "")
	for k, v in pairs(ACCENTS) do s = s:gsub(k, v) end
	return (s:lower():gsub("[%p]", " "):gsub("%s+", " "):gsub("^ ", ""):gsub(" $", ""))
end
local Norm = Tal.Norm

---------------------------------------------------------------------------
-- Lectura del árbol (Forever / Classic Era 1.15 modernos y versiones antiguas)
---------------------------------------------------------------------------
local function activeGroup()
	return API.GetActiveSpecGroup and ns.Safe(API.GetActiveSpecGroup) or nil
end

local function talentInfo(tab, i, group)
	local CSI = _G.C_SpecializationInfo
	if CSI and CSI.GetTalentInfo then
		local ok, r = pcall(CSI.GetTalentInfo, { specializationIndex = tab, talentIndex = i, isInspect = false, isPet = false, groupIndex = group })
		if ok and type(r) == "table" and r.name then
			return r.name, tonumber(r.rank) or 0, tonumber(r.maxRank) or 1, tonumber(r.tier) or 1, r.meetsPrereq ~= false
		end
	end
	if _G.GetTalentInfo then
		local name, _, tier, _, rank, maxRank, _, meets = ns.Safe(_G.GetTalentInfo, tab, i, false, false, group)
		if type(name) == "string" and name ~= "" then
			return name, tonumber(rank) or 0, tonumber(maxRank) or 1, tonumber(tier) or 1, meets ~= false and meets ~= 0
		end
	end
	return nil
end

-- Nombre del árbol en el idioma del cliente
local function tabName(tab, group)
	local CSI = _G.C_SpecializationInfo
	if CSI and CSI.GetSpecializationInfo then
		local ok, _, name = pcall(CSI.GetSpecializationInfo, tab, false, false, nil, nil, group)
		if ok and type(name) == "string" and name ~= "" then return name end
	end
	if _G.GetTalentTabInfo then
		local a, b = ns.Safe(_G.GetTalentTabInfo, tab)
		if type(a) == "number" and type(b) == "string" then return b end
		if type(a) == "string" then return a end
	end
	return nil
end

local function numTalents(tab, group)
	local n = _G.GetNumTalents and ns.Safe(_G.GetNumTalents, tab, false, false, group)
	if type(n) == "number" and n > 0 then return n end
	return MAX_TALENTS
end

-- { [tab] = { spent = n, talents = { { name, norm, rank, maxRank, tier, meets } } }, spent = total }
function Tal:Read()
	if self.reader then return self.reader() end
	local tree = { spent = 0 }
	local group = activeGroup()
	for tab = 1, 3 do
		local t = { spent = 0, talents = {}, name = tabName(tab, group) }
		local n = numTalents(tab, group)
		for i = 1, n do
			local name, rank, maxRank, tier, meets = talentInfo(tab, i, group)
			if not name then
				if n == MAX_TALENTS then break end
			else
				t.talents[#t.talents + 1] = { name = name, norm = Norm(name), rank = rank, maxRank = maxRank, tier = tier, meets = meets, index = i }
				t.spent = t.spent + rank
			end
		end
		tree[tab] = t
		tree.spent = tree.spent + t.spent
	end
	return tree
end

function Tal:Unspent(tree)
	if self.unspentReader then return self.unspentReader() end
	local v = _G.UnitCharacterPoints and ns.Safe(_G.UnitCharacterPoints, "player")
	if type(v) == "number" then return v end
	v = _G.GetUnspentTalentPoints and ns.Safe(_G.GetUnspentTalentPoints, false, false, activeGroup())
	if type(v) == "number" then return v end
	local level = ns.PlayerLevel()
	return math.max(0, level - 9 - ((tree and tree.spent) or 0))
end

---------------------------------------------------------------------------
-- Plan de tu especialización
---------------------------------------------------------------------------
-- Devuelve plan, specKey, planKey ("LEVELING" o "RAID")
function Tal:Plan()
	local plans = ns.TALENT_PLANS and ns.TALENT_PLANS[ns.FLAVOR]
	if not plans then return nil end
	local spec, source = ns:DetectSpec()
	local p = plans[spec]
	if not p and source == "default" then
		-- Sin puntos gastados aún: si tu clase solo tiene un plan, ese
		local classFile, only, onlyPlan, count = ns.PlayerClass(), nil, nil, 0
		for key, plan in pairs(plans) do
			if key:match("^" .. classFile .. "_") then only, onlyPlan, count = key, plan, count + 1 end
		end
		if count == 1 then spec, p = only, onlyPlan end
	end
	if not p then return nil, spec end
	local want = ns.db and ns.db.talentPlan or "AUTO"
	local key = "LEVELING"
	if want == "RAID" and p.plans.RAID and ns.PlayerLevel() >= API.GetMaxLevel() then key = "RAID" end
	return p, spec, key
end

-- Busca el talento en su árbol y, si no está ahí (Forever movió algunos), en los demás.
-- Devuelve el talento y el índice de su árbol
local function findTalent(tree, e)
	local keys = { Norm(e[3]) }
	for _, n in ipairs(e[4] or (ns.TALENT_ES and ns.TALENT_ES[e[3]]) or {}) do keys[#keys + 1] = Norm(n) end
	local order = { e[1] }
	for tab = 1, 3 do if tab ~= e[1] then order[#order + 1] = tab end end
	for _, tabIndex in ipairs(order) do
		local tab = tree[tabIndex]
		for _, t in ipairs(tab and tab.talents or {}) do
			for _, k in ipairs(keys) do
				if t.norm == k then return t, tabIndex end
			end
		end
	end
	return nil
end
Tal.Find = findTalent

-- ¿Ya tienes el talento que abre o cierra una parte del plan? nil si no aparece en tu árbol
local function gateDone(tree, list, name)
	for _, e in ipairs(list) do
		if e[3] == name then
			local t = findTalent(tree, e)
			if t then return t.rank >= math.min(e[2], t.maxRank) end
			return nil
		end
	end
	return nil
end

local function gateOpen(tree, list, e, level)
	if e.after then
		local done = gateDone(tree, list, e.after)
		if done == nil then return level >= 41 end
		if not done then return false end
	end
	if e.before then
		local done = gateDone(tree, list, e.before)
		if done == nil then return level <= 40 end
		if done then return false end
	end
	return true
end

local function available(tab, t)
	return tab and t.rank < t.maxRank and t.meets and tab.spent >= (t.tier - 1) * 5
end

-- Primer talento libre de un árbol, de la fila más baja (relleno para desbloquear filas)
local function lowestFree(tab)
	local best
	for _, t in ipairs(tab and tab.talents or {}) do
		if available(tab, t) and (not best or t.tier < best.tier) then best = t end
	end
	return best
end

local function buildRows(plan, tree, level, out)
	local list = plan.list
	for _, e in ipairs(list) do
		local t, tabIndex = findTalent(tree, e)
		local row = { e = e, talent = t, tab = tabIndex or e[1] }
		if not t then
			row.state = "missing"
			out.missing[#out.missing + 1] = e[3]
		else
			local target = math.min(e[2], t.maxRank)
			if t.rank >= target then
				row.state = "done"
			else
				row.open = gateOpen(tree, list, e, level)
				if row.open and available(tree[row.tab], t) then
					row.state = "ready"
				else
					row.state = "locked"
					-- bloqueado solo por la fila: faltan puntos en ese árbol
					row.tierLocked = row.open and t.meets and t.rank < t.maxRank
				end
			end
		end
		out.rows[#out.rows + 1] = row
	end
end

-- Plan de reparto (split): árbol objetivo = el primero del orden que aún no tiene sus puntos;
-- dentro de él, el primer talento clave disponible o, si no hay, relleno de ese árbol
local function evaluateSplit(plan, tree, out)
	local target
	for _, tab in ipairs(plan.order) do
		if (tree[tab] and tree[tab].spent or 0) < (plan.split[tab] or 0) then target = tab break end
	end
	out.target = target
	if not target then return out end
	for _, row in ipairs(out.rows) do
		if row.state == "ready" and row.tab == target then out.nextRow = row break end
	end
	if not out.nextRow then
		for _, row in ipairs(out.rows) do
			if row.tab == target and row.state == "locked" then out.nextKey = row break end
		end
		out.fallback = lowestFree(tree[target])
		out.fallbackTab = target
	end
	if out.nextRow then out.nextRow.state = "next" end
	return out
end

-- Estado de cada entrada del plan y el siguiente punto recomendado.
-- Devuelve { rows = { { e, talent, tab, state } }, nextRow, fallback, fallbackTab, missing = { nombres } }
-- state: "done", "next", "ready", "locked", "missing"
function Tal:Evaluate(plan, tree, level)
	level = level or ns.PlayerLevel()
	local out = { rows = {}, missing = {} }
	buildRows(plan, tree, level, out)
	if plan.split then return evaluateSplit(plan, tree, out) end
	-- Lista de prioridad: el primer talento pendiente decide el árbol: si está listo, ese; si le faltan
	-- puntos en su árbol, lo siguiente del plan en ese mismo árbol o, si no hay, cualquier talento
	-- libre de ese árbol (fila más baja) para desbloquearlo
	for idx, row in ipairs(out.rows) do
		if row.state == "ready" then
			out.nextRow = row
			break
		elseif row.tierLocked then
			for j = idx + 1, #out.rows do
				local r2 = out.rows[j]
				if r2.state == "ready" and r2.tab == row.tab then out.nextRow = r2 break end
			end
			if out.nextRow then break end
			local best = lowestFree(tree[row.tab])
			if best then
				out.fallback, out.fallbackTab, out.nextKey = best, row.tab, row
				return out
			end
		end
	end
	if out.nextRow then out.nextRow.state = "next" end
	-- Nada del plan se puede coger aún: el primer talento libre del árbol principal
	if not out.nextRow and self.owner then
		out.fallbackTab = self.owner.fill or 3
		out.fallback = lowestFree(tree[out.fallbackTab])
	end
	return out
end

-- Siguiente punto: talento real del árbol, entrada del plan (o nil si es relleno), árbol y especialización
function Tal:Next()
	local p, spec, key = self:Plan()
	if not p then return nil, nil, nil, spec end
	local tree = self:Read()
	self.owner = p
	local ev = self:Evaluate(p.plans[key], tree)
	self.lastEval, self.lastTree = ev, tree
	if ev.nextRow then return ev.nextRow.talent, ev.nextRow.e, ev.nextRow.tab, spec end
	if ev.fallback then return ev.fallback, nil, ev.fallbackTab, spec end
	return nil, nil, nil, spec
end

---------------------------------------------------------------------------
-- Mists: una elección por fila (niveles 15, 30, 45, 60, 75 y 90)
---------------------------------------------------------------------------
Tal.TIER_LEVELS = { 15, 30, 45, 60, 75, 90 }

-- Devuelve nombre, seleccionado de la fila/columna (varias firmas según el cliente)
local function tierTalent(tier, column, group)
	local CSI = _G.C_SpecializationInfo
	if CSI and CSI.GetTalentInfo then
		local ok, r = pcall(CSI.GetTalentInfo, { tier = tier, column = column, groupIndex = group })
		if ok and type(r) == "table" and r.name then return r.name, r.selected and true or false end
	end
	if _G.GetTalentInfo then
		local a, b, _, d = ns.Safe(_G.GetTalentInfo, tier, column, group)
		if type(a) == "number" and type(b) == "string" then return b, d and true or false end
		local name, _, _, _, selected = ns.Safe(_G.GetTalentInfo, (tier - 1) * 3 + column, false, group)
		if type(name) == "string" then return name, selected and true or false end
	end
	return nil
end

-- { [fila] = { { name, norm, selected } x3 } }
function Tal:ReadTiers()
	if self.tierReader then return self.tierReader() end
	local out, group = {}, activeGroup()
	for tier = 1, 6 do
		local row = {}
		for column = 1, 3 do
			local name, selected = tierTalent(tier, column, group)
			if name then row[#row + 1] = { name = name, norm = Norm(name), selected = selected } end
		end
		out[tier] = row
	end
	return out
end

local function tierMatches(t, want)
	local keys = { Norm(want[1]) }
	for _, n in ipairs(want[2] or (ns.TALENT_ES and ns.TALENT_ES[want[1]]) or {}) do keys[#keys + 1] = Norm(n) end
	for _, k in ipairs(keys) do if t.norm == k then return true end end
	return false
end

-- rows = { { tier, level, want, state = "done"|"next"|"other"|"locked"|"missing", chosen } }
function Tal:EvaluateTiers(plan, tiers, level)
	level = level or ns.PlayerLevel()
	local out = { rows = {}, missing = {} }
	for tier = 1, 6 do
		local want = plan.tiers[tier]
		local row = { tier = tier, level = Tal.TIER_LEVELS[tier], want = want }
		local found
		for _, t in ipairs(tiers[tier] or {}) do
			if t.selected then row.chosen = t end
			if want and tierMatches(t, want) then found = t end
		end
		if not want then
			row.state = "done"
		elseif level < row.level then
			row.state = "locked"
		elseif #(tiers[tier] or {}) > 0 and not found then
			row.state = "missing"
			out.missing[#out.missing + 1] = want[1]
		elseif found and found.selected then
			row.state = "done"
		else
			row.state = row.chosen and "other" or "next"
			if not out.nextRow then out.nextRow = row end
		end
		row.talent = found
		out.rows[#out.rows + 1] = row
	end
	return out
end

function Tal:TierAdvice(p, plan, force)
	local L = ns.L
	local ev = self:EvaluateTiers(plan, self:ReadTiers())
	self.lastEval = ev
	local r = ev.nextRow
	if not r then
		if force then
			local later
			for _, row in ipairs(ev.rows) do if row.state == "locked" then later = row break end end
			ns.Print(later and string.format(L.TAL_TIER_LATER, later.level, later.want and later.want[1] or "-") or L.TAL_DONE)
		end
		return nil
	end
	local name = (r.talent and r.talent.name) or r.want[1]
	local msg = string.format(L.TAL_TIER_NEXT, r.tier, r.level, "|cffffd200" .. name .. "|r")
	if r.chosen then msg = msg .. " · " .. string.format(L.TAL_TIER_HAVE, r.chosen.name) end
	if r.want[3] then msg = msg .. " |cff9aa4b0(" .. r.want[3] .. ")|r" end
	if force or self.lastMsg ~= msg then
		self.lastMsg = msg
		ns.Print(msg)
	end
	return msg
end

---------------------------------------------------------------------------
-- Retail: árbol de héroe (nivel 71+)
---------------------------------------------------------------------------
Tal.HERO_LEVEL = 71

function Tal:ActiveHero()
	if self.heroReader then return self.heroReader() end
	local CCT, CT = _G.C_ClassTalents, _G.C_Traits
	if not (CCT and CCT.GetActiveHeroTalentSpec and CT and CT.GetSubTreeInfo) then return nil end
	local sub = ns.Safe(CCT.GetActiveHeroTalentSpec)
	local config = CCT.GetActiveConfigID and ns.Safe(CCT.GetActiveConfigID)
	if not (sub and config) then return nil end
	local info = ns.Safe(CT.GetSubTreeInfo, config, sub)
	return info and info.name or nil
end

local function heroMatches(name, h)
	if not (name and h) then return false end
	local n = Norm(name)
	if n == Norm(h[1]) then return true end
	for _, a in ipairs(h[2] or {}) do if n == Norm(a) then return true end end
	return false
end
Tal.HeroMatches = heroMatches

local function heroName(h) return h and ((h[2] and h[2][1]) or h[1]) or nil end
Tal.HeroName = heroName

-- Texto con la recomendación; ok = tu árbol activo coincide con alguno de los recomendados
function Tal:HeroText(plan)
	local L, h = ns.L, plan.hero
	local parts = {}
	if h.raid or h.mplus then
		if h.raid and h.mplus and h.raid[1] == h.mplus[1] then
			parts[#parts + 1] = string.format(L.TAL_HERO_BOTH, heroName(h.raid))
		else
			if h.raid then parts[#parts + 1] = string.format(L.TAL_HERO_RAID, heroName(h.raid)) end
			if h.mplus then parts[#parts + 1] = string.format(L.TAL_HERO_MPLUS, heroName(h.mplus)) end
		end
	else
		local names = {}
		for _, o in ipairs(h.options or {}) do names[#names + 1] = heroName(o) end
		parts[#parts + 1] = string.format(L.TAL_HERO_NONE, table.concat(names, " / "))
	end
	local active = self:ActiveHero()
	local ok = (not h.raid and not h.mplus) or heroMatches(active, h.raid) or heroMatches(active, h.mplus)
	return table.concat(parts, " · "), active, ok
end

function Tal:HeroAdvice(plan, force)
	local L = ns.L
	if ns.PlayerLevel() < Tal.HERO_LEVEL then
		if force then ns.Print(string.format(L.TAL_HERO_LATER, Tal.HERO_LEVEL)) end
		return nil
	end
	local text, active, ok = self:HeroText(plan)
	local msg = L.TAL_HERO .. ": " .. text
	if active then msg = msg .. " · " .. string.format(L.TAL_HERO_YOURS, active) end
	if not ok or force then
		if force or self.lastMsg ~= msg then
			self.lastMsg = msg
			ns.Print(msg)
		end
	end
	if force then ns.Print("|cff9aa4b0" .. L.TAL_RETAIL_NOTE .. "|r") end
	return msg
end

---------------------------------------------------------------------------
-- Avisos en el chat
---------------------------------------------------------------------------
function Tal.TreeName(p, tab, tree)
	local real = tree and tree[tab] and tree[tab].name
	if real and real ~= "" then return real end
	local names = p and p.trees
	if names and names[tab] then return names[tab] end
	local map = ns.CLASSIC_TAB_TO_SPEC[ns.PlayerClass()]
	if map and map[tab] then return ns.SpecDisplayName(map[tab]) end
	return "árbol " .. tostring(tab)
end
local function treeName(p, tab, tree) return Tal.TreeName(p, tab, tree) end

function Tal:Advice(force)
	local L = ns.L
	local p, _, key = self:Plan()
	if not p then
		if force then ns.Print(L.TAL_NO_PLAN) end
		return nil
	end
	if p.plans[key].tiers then return self:TierAdvice(p, p.plans[key], force) end
	if p.plans[key].hero then return self:HeroAdvice(p.plans[key], force) end
	local tree = self:Read()
	local free = self:Unspent(tree)
	if free <= 0 and not force then return nil end
	local t, e, tab = self:Next()
	if not t then
		if force then ns.Print(L.TAL_DONE) end
		return nil
	end
	local target = e and math.min(e[2], t.maxRank) or t.maxRank
	local msg = string.format(L.TAL_NEXT, "|cffffd200" .. t.name .. "|r", t.rank + 1, target, treeName(p, tab, self.lastTree))
	if e and e[5] then msg = msg .. " |cff9aa4b0(" .. e[5] .. ")|r" end
	if not e then
		local nk = self.lastEval and self.lastEval.nextKey
		local nkName = nk and ((nk.talent and nk.talent.name) or nk.e[3])
		msg = msg .. " |cff9aa4b0(" .. (nkName and string.format(L.TAL_FILL_FOR, nkName) or L.TAL_FILL) .. ")|r"
	end
	if free > 1 then msg = msg .. " · " .. string.format(L.TAL_FREE, free) end
	if force or self.lastMsg ~= msg then
		self.lastMsg = msg
		ns.Print(msg)
	end
	if force and key == "RAID" then ns.Print(L.TAL_RAID_ON) end
	return msg
end

function Tal:Report()
	local L = ns.L
	local p, spec, key = self:Plan()
	if not p then ns.Print(L.TAL_NO_PLAN) return end
	local plan = p.plans[key]
	ns.Print(string.format(L.TAL_HEAD, ns.SpecDisplayName(spec), plan.title))
	ns.Print("|cff9aa4b0" .. plan.note .. "|r")
	if plan.hero then
		self:Advice(true)
		return
	end
	self:Advice(true)
	if plan.tiers then
		local ev = self.lastEval
		if ev and #ev.missing > 0 then ns.Print(string.format(L.TAL_MISSING, table.concat(ev.missing, ", "))) end
		return
	end
	local tree = self:Read()
	self.owner = p
	local ev = self:Evaluate(plan, tree)
	if #ev.missing > 0 then ns.Print(string.format(L.TAL_MISSING, table.concat(ev.missing, ", "))) end
end

-- Resumen en una línea (sin escribir en el chat) para la página de inicio de la ventana única
function Tal:Summary()
	local L = ns.L
	local p, _, key = self:Plan()
	if not p then return L.TAL_NO_PLAN, false end
	local plan = p.plans[key]
	if plan.hero then
		if ns.PlayerLevel() < Tal.HERO_LEVEL then return string.format(L.TAL_HERO_LATER, Tal.HERO_LEVEL), false end
		local text, active, ok = self:HeroText(plan)
		return L.TAL_HERO .. ": " .. text .. (active and (" · " .. string.format(L.TAL_HERO_YOURS, active)) or ""), not ok
	end
	if plan.tiers then
		local ev = self:EvaluateTiers(plan, self:ReadTiers())
		local r = ev.nextRow
		if not r then return L.TAL_DONE, false end
		return string.format(L.TAL_TIER_NEXT, r.tier, r.level, (r.talent and r.talent.name) or r.want[1]), true
	end
	local tree = self:Read()
	local free = self:Unspent(tree)
	local t, e, tab = self:Next()
	if not t then return L.TAL_DONE, false end
	local target = e and math.min(e[2], t.maxRank) or t.maxRank
	local msg = string.format(L.TAL_NEXT, t.name, t.rank + 1, target, Tal.TreeName(p, tab, self.lastTree))
	if free > 1 then msg = msg .. " · " .. string.format(L.TAL_FREE, free) end
	return msg, free > 0
end

local function onPoints()
	if not (ns.db and ns.db.talentAdvice ~= false) then return end
	if ns.PlayerLevel() < 10 then return end
	Tal:Advice(false)
end

ns:RegisterEvent("PLAYER_LEVEL_UP", function()
	if C_Timer and C_Timer.After then C_Timer.After(2, onPoints) else onPoints() end
end)
ns:RegisterEvent("CHARACTER_POINTS_CHANGED", onPoints)
ns:RegisterEvent("PLAYER_TALENT_UPDATE", function() if ns.FLAVOR == "MISTS" then onPoints() end end)
ns:RegisterEvent("TRAIT_CONFIG_UPDATED", function() if ns.FLAVOR == "RETAIL" then onPoints() end end)
ns:RegisterEvent("PLAYER_ENTERING_WORLD", function(_, isLogin)
	if isLogin == false then return end
	if C_Timer and C_Timer.After then C_Timer.After(10, onPoints) end
end)
