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
		local name, _, tier, _, rank, maxRank, _, meets = API.Call(_G.GetTalentInfo, tab, i, false, false, group)
		if type(name) == "string" and name ~= "" then
			return name, tonumber(rank) or 0, tonumber(maxRank) or 1, tonumber(tier) or 1, meets ~= false and meets ~= 0
		end
	end
	return nil
end

local function numTalents(tab, group)
	local n = _G.GetNumTalents and API.Call(_G.GetNumTalents, tab, false, false, group)
	if type(n) == "number" and n > 0 then return n end
	return MAX_TALENTS
end

-- { [tab] = { spent = n, talents = { { name, norm, rank, maxRank, tier, meets } } }, spent = total }
function Tal:Read()
	if self.reader then return self.reader() end
	local tree = { spent = 0 }
	local group = activeGroup()
	for tab = 1, 3 do
		local t = { spent = 0, talents = {} }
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
	local v = _G.UnitCharacterPoints and API.Call(_G.UnitCharacterPoints, "player")
	if type(v) == "number" then return v end
	v = _G.GetUnspentTalentPoints and API.Call(_G.GetUnspentTalentPoints, false, false, activeGroup())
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

local function findTalent(tree, e)
	local tab = tree[e[1]]
	if not tab then return nil end
	local keys = { Norm(e[3]) }
	for _, n in ipairs(e[4] or {}) do keys[#keys + 1] = Norm(n) end
	for _, t in ipairs(tab.talents) do
		for _, k in ipairs(keys) do
			if t.norm == k then return t end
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
	return t.rank < t.maxRank and t.meets and tab.spent >= (t.tier - 1) * 5
end

-- Estado de cada entrada del plan y el siguiente punto recomendado.
-- Devuelve { rows = { { e, talent, state } }, nextRow, fallback, missing = { nombres } }
-- state: "done", "next", "ready", "locked", "missing"
function Tal:Evaluate(plan, tree, level)
	level = level or ns.PlayerLevel()
	local list = plan.list
	local out = { rows = {}, missing = {} }
	for _, e in ipairs(list) do
		local t = findTalent(tree, e)
		local row = { e = e, talent = t }
		if not t then
			row.state = "missing"
			out.missing[#out.missing + 1] = e[3]
		else
			local target = math.min(e[2], t.maxRank)
			if t.rank >= target then
				row.state = "done"
			else
				row.open = gateOpen(tree, list, e, level)
				if row.open and available(tree[e[1]], t) then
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
	-- El primer talento pendiente del plan decide el árbol: si está listo, ese; si le faltan puntos
	-- en su árbol, lo siguiente del plan en ese mismo árbol o, si no hay, cualquier talento libre
	-- de ese árbol (fila más baja) para desbloquearlo
	for idx, row in ipairs(out.rows) do
		if row.state == "ready" then
			out.nextRow = row
			break
		elseif row.tierLocked then
			for j = idx + 1, #out.rows do
				local r2 = out.rows[j]
				if r2.state == "ready" and r2.e[1] == row.e[1] then out.nextRow = r2 break end
			end
			if out.nextRow then break end
			local tab, best = tree[row.e[1]], nil
			for _, t in ipairs(tab and tab.talents or {}) do
				if available(tab, t) and (not best or t.tier < best.tier) then best = t end
			end
			if best then
				out.fallback, out.fallbackFor = best, row
				return out
			end
		end
	end
	if out.nextRow then out.nextRow.state = "next" end
	-- Nada del plan se puede coger aún: el primer talento libre del árbol principal (fila más baja)
	if not out.nextRow and self.owner then
		local tab = tree[self.owner.fill or 3]
		local best
		for _, t in ipairs(tab and tab.talents or {}) do
			if available(tab, t) and (not best or t.tier < best.tier) then best = t end
		end
		out.fallback = best
	end
	return out
end

-- Siguiente punto: talento real del árbol, entrada del plan (o nil si es relleno) y árbol
function Tal:Next()
	local p, spec, key = self:Plan()
	if not p then return nil, nil, nil, spec end
	local tree = self:Read()
	self.owner = p
	local ev = self:Evaluate(p.plans[key], tree)
	if ev.nextRow then return ev.nextRow.talent, ev.nextRow.e, ev.nextRow.e[1], spec end
	if ev.fallback then return ev.fallback, nil, (ev.fallbackFor and ev.fallbackFor.e[1]) or p.fill or 3, spec end
	return nil, nil, nil, spec
end

---------------------------------------------------------------------------
-- Avisos en el chat
---------------------------------------------------------------------------
local function treeName(p, tab)
	local names = p and p.trees
	return names and names[tab] or ("árbol " .. tostring(tab))
end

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
	local msg = string.format(L.TAL_NEXT, "|cffffd200" .. t.name .. "|r", t.rank + 1, target, treeName(p, tab))
	if e and e[5] then msg = msg .. " |cff9aa4b0(" .. e[5] .. ")|r" end
	if not e then msg = msg .. " |cff9aa4b0(" .. L.TAL_FILL .. ")|r" end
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
