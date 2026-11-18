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
	self:Advice(true)
	local tree = self:Read()
	self.owner = p
	local ev = self:Evaluate(plan, tree)
	if #ev.missing > 0 then ns.Print(string.format(L.TAL_MISSING, table.concat(ev.missing, ", "))) end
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
ns:RegisterEvent("PLAYER_ENTERING_WORLD", function(_, isLogin)
	if isLogin == false then return end
	if C_Timer and C_Timer.After then C_Timer.After(10, onPoints) end
end)
