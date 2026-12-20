-- GearAdvisor - Core/Talents.lua
-- Talentos recomendados: lee tu árbol real del juego, lo compara con el plan de tu especialización
-- (Data/Talents.lua) y te dice dónde va el siguiente punto, con la hoja de ruta nivel a nivel hasta
-- el máximo. Avisa al subir de nivel si te quedan puntos libres. Solo aprende un talento si tú lo
-- pides (botón Aprender, con confirmación).
local _, TS = ...; local ns = TS.GA
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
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
			return r.name, tonumber(r.rank) or 0, tonumber(r.maxRank) or 1, tonumber(r.tier) or 1, r.meetsPrereq ~= false,
				r.icon, tonumber(r.column) or 1
		end
	end
	if _G.GetTalentInfo then
		local name, icon, tier, column, rank, maxRank, _, meets = ns.Safe(_G.GetTalentInfo, tab, i, false, false, group)
		if type(name) == "string" and name ~= "" then
			return name, tonumber(rank) or 0, tonumber(maxRank) or 1, tonumber(tier) or 1, meets ~= false and meets ~= 0,
				icon, tonumber(column) or 1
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

---------------------------------------------------------------------------
-- Forever (y cualquier cliente con el árbol moderno): los talentos clásicos viven en C_Traits.
-- Un solo árbol por clase con tres grupos (Armas, Furia, Protección...). Cada nodo tiene rango
-- actual y máximo, posición (posY = fila) y los grupos a los que pertenece. Así lo lee el panel
-- de talentos oficial de Forever (Blizzard_PlayerSpells/Camelot/ClassTalents).
---------------------------------------------------------------------------
local function spellName(id)
	if not id or id == 0 then return nil end
	local CS = _G.C_Spell
	if CS and CS.GetSpellName then
		local n = ns.Safe(CS.GetSpellName, id)
		if type(n) == "string" and n ~= "" then return n end
	end
	if CS and CS.GetSpellInfo then
		local info = ns.Safe(CS.GetSpellInfo, id)
		if type(info) == "table" and info.name then return info.name end
	end
	if _G.GetSpellInfo then
		local n = ns.Safe(_G.GetSpellInfo, id)
		if type(n) == "string" and n ~= "" then return n end
	end
	return nil
end

-- Configuración activa de talentos (nil si el cliente no usa C_Traits o aún no ha cargado)
function Tal.ActiveConfig()
	local TR = _G.C_Traits
	if not (TR and TR.GetConfigInfo and TR.GetTreeNodes and TR.GetNodeInfo) then return nil end
	local configID
	local CCT = _G.C_ClassTalents
	if CCT and CCT.GetActiveConfigID then configID = ns.Safe(CCT.GetActiveConfigID) end
	local CSI = _G.C_SpecializationInfo
	if not configID and CSI and CSI.GetCombatConfigIDForSpecGroup then
		local g = CSI.GetActiveSpecGroup and ns.Safe(CSI.GetActiveSpecGroup) or 1
		configID = ns.Safe(CSI.GetCombatConfigIDForSpecGroup, g or 1)
	end
	if type(configID) ~= "number" then return nil end
	local info = ns.Safe(TR.GetConfigInfo, configID)
	local treeID = type(info) == "table" and info.treeIDs and info.treeIDs[1]
	if not treeID then return nil end
	return configID, treeID
end

-- Nombre e icono de una opción de un nodo
local function entryName(TR, configID, entryID)
	local entry = entryID and ns.Safe(TR.GetEntryInfo, configID, entryID)
	local def = type(entry) == "table" and entry.definitionID and ns.Safe(TR.GetDefinitionInfo, entry.definitionID)
	if type(def) ~= "table" then return nil end
	local icon = def.overrideIcon or (def.spellID and API.GetSpellTexture and API.GetSpellTexture(def.spellID)) or nil
	local spellID = def.spellID or def.overriddenSpellID
	if type(def.overrideName) == "string" and def.overrideName ~= "" then return def.overrideName, icon, spellID end
	return spellName(def.spellID) or spellName(def.overriddenSpellID), icon, spellID
end

function Tal:ReadTraits()
	local now = _G.GetTime and _G.GetTime() or 0
	local c = self.traitsCache
	if c and now - c.t < 1 then return c.tree end
	local tree = self:ReadTraitsNow()
	self.traitsCache = { t = now, tree = tree }
	return tree
end

function Tal:ReadTraitsNow()
	local TR = _G.C_Traits
	local configID, treeID = Tal.ActiveConfig()
	if not configID then return nil end
	-- Grupos (árboles) en su orden: orderIndex
	local groups = TR.GetGroupDisplayInfoByTreeID and ns.Safe(TR.GetGroupDisplayInfoByTreeID, treeID)
	if type(groups) ~= "table" or #groups < 2 then return nil end
	local sorted = {}
	for _, g in ipairs(groups) do sorted[#sorted + 1] = g end
	table.sort(sorted, function(a, b) return (a.orderIndex or 0) < (b.orderIndex or 0) end)
	-- Si los nombres coinciden con las pestañas clásicas (Armas/Furia/Protección...), ese orden manda
	local map = ns.CLASSIC_TAB_TO_SPEC and ns.CLASSIC_TAB_TO_SPEC[ns.PlayerClass()]
	if map and #sorted == 3 then
		local byName, ok = {}, true
		for tab = 1, 3 do
			local spec = map[tab]
			local want = spec and Norm(ns.SpecDisplayName(spec))
			for _, g in ipairs(sorted) do
				if want and Norm(g.displayName) == want then byName[tab] = g end
			end
			if not byName[tab] then ok = false end
		end
		if ok and byName[1] ~= byName[2] and byName[2] ~= byName[3] and byName[1] ~= byName[3] then sorted = byName end
	end
	local tabOf, tree = {}, { spent = 0, traits = true, configID = configID, treeID = treeID }
	for i, g in ipairs(sorted) do
		tabOf[g.groupID] = i
		tree[i] = { spent = 0, talents = {}, name = g.displayName, groupID = g.groupID }
	end
	local nodes = ns.Safe(TR.GetTreeNodes, treeID)
	if type(nodes) ~= "table" then return nil end
	local raw, ys, xs = {}, {}, {}
	local byNode, edges = {}, {}
	for _, nodeID in ipairs(nodes) do
		local n = ns.Safe(TR.GetNodeInfo, configID, nodeID)
		if type(n) == "table" and (n.ID or 0) ~= 0 and n.isVisible ~= false then
			local tab
			for _, gid in ipairs(n.groupIDs or {}) do if tabOf[gid] then tab = tabOf[gid] break end end
			if tab then
				raw[#raw + 1] = { n = n, tab = tab }
				ys[#ys + 1] = n.posY or 0
				xs[#xs + 1] = n.posX or 0
			end
		end
	end
	if #raw == 0 then return nil end
	-- Fila = posición vertical dentro de su árbol (paso = menor distancia entre filas)
	table.sort(ys)
	local step
	for i = 2, #ys do
		local d = ys[i] - ys[i - 1]
		if d > 0 and (not step or d < step) then step = d end
	end
	step = step or 1
	-- Columna: igual, con la posición horizontal dentro de su árbol
	table.sort(xs)
	local stepX
	for i = 2, #xs do
		local d = xs[i] - xs[i - 1]
		if d > 0 and (not stepX or d < stepX) then stepX = d end
	end
	stepX = stepX or 1
	local minY, minX = {}, {}
	for _, r in ipairs(raw) do
		local y, x = r.n.posY or 0, r.n.posX or 0
		if not minY[r.tab] or y < minY[r.tab] then minY[r.tab] = y end
		if not minX[r.tab] or x < minX[r.tab] then minX[r.tab] = x end
	end
	for _, r in ipairs(raw) do
		local n, tab = r.n, r.tab
		local tier = math.floor(((n.posY or 0) - minY[tab]) / step + 0.5) + 1
		local column = math.floor(((n.posX or 0) - minX[tab]) / stepX + 0.5) + 1
		local rank = tonumber(n.currentRank) or tonumber(n.activeRank) or tonumber(n.ranksPurchased) or 0
		local maxRank = tonumber(n.maxRanks) or 1
		local meets = n.meetsEdgeRequirements ~= false
		local ids = n.entryIDs or {}
		local active = n.activeEntry and n.activeEntry.entryID
		if #ids > 1 then
			-- Nodo de elección: cada opción cuenta como un talento; el rango, solo la elegida
			for _, id in ipairs(ids) do
				local name, icon, spellID = entryName(TR, configID, id)
				if name then
					local rk = (id == active) and rank or 0
					local t = { name = name, norm = Norm(name), rank = rk, maxRank = maxRank,
						tier = tier, column = column, icon = icon, meets = meets and (rank == 0 or id == active), nodeID = n.ID, entryID = id,
						choice = true, spellID = spellID }
					tree[tab].talents[#tree[tab].talents + 1] = t
					byNode[n.ID] = byNode[n.ID] or {}
					table.insert(byNode[n.ID], t)
				end
			end
		else
			local name, icon, spellID = entryName(TR, configID, active or ids[1])
			if name then
				local t = { name = name, norm = Norm(name), rank = rank, maxRank = maxRank,
					tier = tier, column = column, icon = icon, meets = meets, nodeID = n.ID, entryID = active or ids[1], spellID = spellID }
				tree[tab].talents[#tree[tab].talents + 1] = t
				byNode[n.ID] = { t }
			end
		end
		-- Flechas del árbol: este nodo abre los nodos a los que apunta
		for _, edge in ipairs(type(n.visibleEdges) == "table" and n.visibleEdges or {}) do
			if type(edge) == "table" and edge.targetNode then
				edges[#edges + 1] = { from = n.ID, to = edge.targetNode, kind = edge.type }
			end
		end
		tree[tab].spent = tree[tab].spent + rank
		tree.spent = tree.spent + rank
	end
	-- Requisitos: tipo 3 (o desconocido) = obligatorio; tipo 2 = basta con uno de ellos; el resto, solo dibujo
	for _, e in ipairs(edges) do
		local parents, children = byNode[e.from], byNode[e.to]
		if parents and children and e.kind ~= 0 and e.kind ~= 1 and e.kind ~= 4 and e.kind ~= 5 then
			for _, c in ipairs(children) do
				c.reqs = c.reqs or {}
				table.insert(c.reqs, { list = parents, any = (e.kind == 2) })
			end
		end
	end
	for i = 1, #sorted do
		table.sort(tree[i].talents, function(a, b) return a.tier < b.tier end)
	end
	-- Puntos sin gastar: moneda del árbol
	if TR.GetTreeCurrencyInfo then
		local cur = ns.Safe(TR.GetTreeCurrencyInfo, configID, treeID, false)
		if type(cur) == "table" then
			for _, c in ipairs(cur) do
				if type(c) == "table" and type(c.quantity) == "number" then
					tree.unspent = math.max(tree.unspent or 0, c.quantity)
				end
			end
		end
	end
	return tree
end

-- { [tab] = { spent = n, talents = { { name, norm, rank, maxRank, tier, meets } } }, spent = total }
function Tal:Read()
	if self.reader then return self.reader() end
	local traits = self:ReadTraits()
	if traits then return traits end
	local tree = { spent = 0 }
	local group = activeGroup()
	for tab = 1, 3 do
		local t = { spent = 0, talents = {}, name = tabName(tab, group) }
		local n = numTalents(tab, group)
		for i = 1, n do
			local name, rank, maxRank, tier, meets, icon, column = talentInfo(tab, i, group)
			if not name then
				if n == MAX_TALENTS then break end
			else
				t.talents[#t.talents + 1] = { name = name, norm = Norm(name), rank = rank, maxRank = maxRank, tier = tier, meets = meets,
					index = i, icon = icon, column = column }
				t.spent = t.spent + rank
			end
		end
		-- Requisitos (flechas): fila y columna del talento que hay que completar antes
		if _G.GetTalentPrereqs then
			local at = {}
			for _, x in ipairs(t.talents) do at[(x.tier or 0) * 100 + (x.column or 0)] = x end
			for _, x in ipairs(t.talents) do
				local req = { ns.Safe(_G.GetTalentPrereqs, tab, x.index, false, false, group) }
				for k = 1, #req - 1, 3 do
					local parent = at[(tonumber(req[k]) or 0) * 100 + (tonumber(req[k + 1]) or 0)]
					if parent and parent ~= x then
						x.reqs = x.reqs or {}
						table.insert(x.reqs, { list = { parent } })
					end
				end
			end
		end
		tree[tab] = t
		tree.spent = tree.spent + t.spent
	end
	return tree
end

-- ¿Están completos los talentos que abren este? (para la hoja de ruta; en tu árbol real manda el juego)
function Tal.ReqsMet(t)
	if not t.reqs then return true end
	local anyGroups, anyOk = false, false
	for _, req in ipairs(t.reqs) do
		local ok = false
		for _, p in ipairs(req.list) do
			if p.rank >= p.maxRank then ok = true break end
		end
		if req.any then
			anyGroups = true
			anyOk = anyOk or ok
		elseif not ok then
			return false
		end
	end
	return not anyGroups or anyOk
end

-- ¿Se ha podido leer algún talento? (si no, mejor no recomendar nada que avisar en falso)
function Tal.Readable(tree)
	if not tree then return false end
	for tab = 1, 3 do
		if tree[tab] and #(tree[tab].talents or {}) > 0 then return true end
	end
	return false
end

function Tal:Unspent(tree)
	if self.unspentReader then return self.unspentReader() end
	if tree and tree.unspent then return tree.unspent end
	local level = ns.PlayerLevel()
	local byLevel = math.max(0, level - 9)
	local v = _G.UnitCharacterPoints and ns.Safe(_G.UnitCharacterPoints, "player")
	if type(v) == "number" then return v end
	v = _G.GetUnspentTalentPoints and ns.Safe(_G.GetUnspentTalentPoints, false, false, activeGroup())
	if type(v) == "number" then return v end
	if tree and Tal.Readable(tree) then return math.max(0, byLevel - (tree.spent or 0)) end
	return 0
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
-- Comparación flexible: sin artículos ni preposiciones y sin plurales ("Especialización en escudo"
-- = "Especialización en escudos", "Cólera desenfrenada" = "La cólera desenfrenada")
local STOP = { de = true, del = true, la = true, las = true, el = true, los = true, en = true, y = true,
	a = true, con = true, of = true, the = true, al = true }
function Tal.Loose(s)
	local out = {}
	for w in Norm(s):gmatch("%S+") do
		if not STOP[w] then
			if #w > 3 then w = w:gsub("es$", ""):gsub("s$", "") end
			out[#out + 1] = w
		end
	end
	return table.concat(out, " ")
end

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
	-- Segunda pasada, flexible
	local loose = {}
	for i, k in ipairs(keys) do loose[i] = Tal.Loose(k) end
	for _, tabIndex in ipairs(order) do
		local tab = tree[tabIndex]
		for _, t in ipairs(tab and tab.talents or {}) do
			t.loose = t.loose or Tal.Loose(t.name)
			for _, k in ipairs(loose) do
				if k ~= "" and t.loose == k then return t, tabIndex end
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
-- Hoja de ruta: dónde irá cada punto que te queda, nivel a nivel, hasta el máximo.
-- Se simula el plan sobre una copia de tu árbol respetando sus flechas (un talento no se coge hasta
-- completar el que lo abre) y las 5 puntos por fila. Devuelve { { level, name, rank, target, icon, tab, why } }
---------------------------------------------------------------------------
function Tal:Roadmap(maxSteps)
	local p, _, key = self:Plan()
	if not p then return {} end
	local plan = p.plans[key]
	if not plan.list or plan.tiers or plan.hero then return {} end
	local tree = self:Read()
	if not Tal.Readable(tree) then return {} end
	local sim = { spent = tree.spent or 0 }
	local copyOf = {}
	for tab = 1, 3 do
		local src = tree[tab]
		if src then
			local copy = { spent = src.spent or 0, talents = {}, name = src.name }
			for i, t in ipairs(src.talents) do
				local c = {}
				for k, v in pairs(t) do c[k] = v end
				copy.talents[i] = c
				copyOf[t] = c
			end
			sim[tab] = copy
		end
	end
	-- Los requisitos de la copia apuntan a las copias: se van cumpliendo según se simulan los puntos
	local all = {}
	for tab = 1, 3 do
		for _, c in ipairs(sim[tab] and sim[tab].talents or {}) do
			all[#all + 1] = c
			if c.reqs then
				local reqs = {}
				for _, req in ipairs(c.reqs) do
					local list = {}
					for _, parent in ipairs(req.list) do list[#list + 1] = copyOf[parent] or parent end
					reqs[#reqs + 1] = { list = list, any = req.any }
				end
				c.reqs = reqs
			end
		end
	end
	-- Elecciones: una opción elegida bloquea las demás del mismo nodo
	local function refreshMeets()
		local chosen = {}
		for _, c in ipairs(all) do if c.choice and c.rank > 0 then chosen[c.nodeID] = c end end
		for _, c in ipairs(all) do
			c.meets = Tal.ReqsMet(c) and not (c.choice and chosen[c.nodeID] and chosen[c.nodeID] ~= c)
		end
	end
	local level = ns.PlayerLevel()
	local maxLevel = API.GetMaxLevel and API.GetMaxLevel() or 60
	local points = {}
	for _ = 1, self:Unspent(tree) do points[#points + 1] = level end
	for l = math.max(level + 1, 10), maxLevel do points[#points + 1] = l end
	local out = {}
	local saveOwner = self.owner
	self.owner = p
	for _, lvl in ipairs(points) do
		if maxSteps and #out >= maxSteps then break end
		refreshMeets()
		local ev = self:Evaluate(plan, sim, lvl)
		local t, tab, e
		if ev.nextRow then
			t, tab, e = ev.nextRow.talent, ev.nextRow.tab, ev.nextRow.e
		elseif ev.fallback then
			t, tab = ev.fallback, ev.fallbackTab
		end
		if not t then break end
		-- el árbol real de la copia (Forever movió algunos talentos de árbol)
		for i = 1, 3 do
			for _, x in ipairs(sim[i] and sim[i].talents or {}) do if x == t then tab = i end end
		end
		t.rank = t.rank + 1
		sim[tab].spent = sim[tab].spent + 1
		sim.spent = sim.spent + 1
		out[#out + 1] = { level = lvl, name = t.name, rank = t.rank, target = e and math.min(e[2], t.maxRank) or t.maxRank,
			icon = t.icon, tab = tab, why = e and e[5] or nil }
	end
	self.owner = saveOwner
	return out
end

-- Texto de la hoja de ruta agrupando los puntos seguidos del mismo talento: "29-31 Desafío 3/3"
function Tal:RoadmapLines(maxLines)
	local lines, steps = {}, self:Roadmap()
	local i = 1
	while i <= #steps do
		local s = steps[i]
		local j = i
		while steps[j + 1] and steps[j + 1].name == s.name do j = j + 1 end
		local last = steps[j]
		local lv = (s.level == last.level) and tostring(s.level) or (s.level .. "-" .. last.level)
		lines[#lines + 1] = { text = string.format("%s  %s %d/%d", lv, s.name, last.rank, last.target), icon = s.icon,
			why = s.why, tab = s.tab, now = s.level <= ns.PlayerLevel() }
		i = j + 1
		if maxLines and #lines >= maxLines then break end
	end
	return lines, #steps
end

---------------------------------------------------------------------------
-- Descripción de cada rango, leída del propio juego (siempre al día con los parches):
--   now  = lo que te da el rango que tienes (nil si no tienes ninguno)
--   next = lo que te da el siguiente punto (nil si ya está al máximo)
-- Árbol moderno (Forever): descripción del talento en el rango pedido (C_TooltipInfo.GetTraitEntry).
-- Árbol clásico: el tooltip del juego del talento (rango actual y "Siguiente rango").
---------------------------------------------------------------------------
local scanTip
local function scanLines(setter, ...)
	if not scanTip then
		scanTip = CreateFrame("GameTooltip", "AllegroTalentScanTip", UIParent, "GameTooltipTemplate")
	end
	local fn = scanTip[setter]
	if type(fn) ~= "function" then return nil end
	scanTip:SetOwner(UIParent, "ANCHOR_NONE")
	if scanTip.ClearLines then scanTip:ClearLines() end
	if not pcall(fn, scanTip, ...) then scanTip:Hide() return nil end
	local out = {}
	for i = 1, (scanTip.NumLines and scanTip:NumLines()) or 0 do
		local fs = _G["AllegroTalentScanTipTextLeft" .. i]
		local text = fs and fs.GetText and fs:GetText()
		if type(text) == "string" and text ~= "" then
			-- las líneas en rojo son requisitos ("Requiere 5 puntos en..."), no la descripción
			local r, g = 1, 1
			if fs.GetTextColor then r, g = fs:GetTextColor() end
			out[#out + 1] = { text = text, red = (r or 1) > 0.9 and (g or 1) < 0.25 }
		end
	end
	scanTip:Hide()
	return #out > 0 and out or nil
end

local function isRankLine(text)
	return text:find("%d+%s*/%s*%d+") ~= nil and #text < 30
end

-- Texto de la descripción: sin el nombre, sin la línea de rango y sin datos cortos ("Pasivo", "Instantáneo")
local function bodyText(lines, name)
	local long, short = {}, {}
	for i, l in ipairs(lines or {}) do
		local text = type(l) == "table" and l.text or l
		if type(text) == "string" and text ~= "" and not (i == 1 and text == name) and not isRankLine(text)
			and not (type(l) == "table" and l.red) then
			if #text > 24 then long[#long + 1] = text else short[#short + 1] = text end
		end
	end
	local list = #long > 0 and long or short
	return #list > 0 and table.concat(list, " ") or nil
end

local function traitRankText(t, rank)
	local TI = _G.C_TooltipInfo
	if TI and TI.GetTraitEntry then
		local data = ns.Safe(TI.GetTraitEntry, t.entryID, rank)
		if type(data) == "table" and type(data.lines) == "table" then
			local lines = {}
			for _, l in ipairs(data.lines) do
				if type(l) == "table" and type(l.leftText) == "string" then lines[#lines + 1] = l.leftText end
			end
			local text = bodyText(lines, t.name)
			if text then return text end
		end
	end
	return bodyText(scanLines("SetTraitEntry", t.entryID, rank), t.name)
end

local function spellText(id)
	if not id then return nil end
	local fn = (_G.C_Spell and _G.C_Spell.GetSpellDescription) or _G.GetSpellDescription
	local d = fn and ns.Safe(fn, id)
	return type(d) == "string" and d ~= "" and d or nil
end

local descCache = {}
function Tal:Describe(t)
	if not t then return {} end
	local key = (t.entryID or t.name) .. ":" .. tostring(t.rank)
	if descCache[key] then return descCache[key] end
	local d = {}
	if t.entryID then
		if t.rank > 0 then d.now = traitRankText(t, t.rank) end
		if t.rank < t.maxRank then d.next = traitRankText(t, t.rank + 1) end
	elseif t.index then
		local tab
		local tree = self.lastTree or self:Read()
		for i = 1, 3 do
			for _, x in ipairs(tree and tree[i] and tree[i].talents or {}) do
				if x == t or (x.index == t.index and x.name == t.name) then tab = i end
			end
		end
		local lines = tab and scanLines("SetTalent", tab, t.index)
		if lines then
			-- "Siguiente rango:" separa la descripción actual de la del próximo punto
			local marker = Norm((_G.TOOLTIP_TALENT_NEXT_RANK or "Next rank:"):gsub(":", ""))
			local cut
			for i, l in ipairs(lines) do
				if Norm(l.text) == marker or Norm(l.text) == "siguiente rango" then cut = i break end
			end
			if cut then
				d.now = bodyText({ unpack(lines, 1, cut - 1) }, t.name)
				d.next = bodyText({ unpack(lines, cut + 1) }, t.name)
			elseif t.rank > 0 then
				d.now = bodyText(lines, t.name)
			else
				d.next = bodyText(lines, t.name)
			end
		end
	end
	-- Si el juego da el mismo texto para dos rangos distintos, no separa por rango: se dice
	if d.now and d.next and d.now == d.next then d.next, d.generic = nil, true end
	-- Último recurso: la descripción del hechizo del talento (la que tenga el juego)
	if not d.now and not d.next and t.spellID then
		local text = spellText(t.spellID)
		if text then
			if t.rank > 0 then d.now = text else d.next = text end
			d.generic = true
		end
	end
	-- sin texto (datos del hechizo aún sin cargar): se vuelve a preguntar la próxima vez
	if d.now or d.next then descCache[key] = d end
	return d
end

function Tal:ClearDescriptions() descCache = {} end

-- Primera frase de un texto largo (para una línea de la tarjeta)
function Tal.FirstSentence(text, max)
	if not text then return nil end
	local s = text:match("^(.-[%.!?])%s") or text
	max = max or 140
	if #s > max then s = s:sub(1, max - 1):gsub("[\128-\255]*$", "") .. "…" end
	return s
end

---------------------------------------------------------------------------
-- Aprender el punto recomendado (solo cuando lo pides tú)
---------------------------------------------------------------------------
function Tal:Learn(t)
	if not t then return false, "none" end
	if API.InCombat() then return false, "combat" end
	local tree = self.lastTree or self:Read()
	if tree and tree.traits and t.nodeID then
		local TR = _G.C_Traits
		local configID = tree.configID
		if not (TR and configID) then return false, "api" end
		local fn = (t.choice and TR.SetSelection) or TR.PurchaseRank
		if not fn then return false, "api" end
		local ok, res
		if t.choice then
			ok, res = pcall(fn, configID, t.nodeID, t.entryID)
		else
			ok, res = pcall(fn, configID, t.nodeID)
		end
		if not ok or res == false then return false, "api" end
		local commit = (_G.C_ClassTalents and _G.C_ClassTalents.CommitConfig) or TR.CommitConfig
		if commit then
			ok, res = pcall(commit, configID)
			if not ok or res == false then return false, "api" end
		end
		self.traitsCache = nil
		return true
	end
	if t.index and _G.LearnTalent then
		local tab
		for i = 1, 3 do
			for _, x in ipairs(tree and tree[i] and tree[i].talents or {}) do if x == t then tab = i end end
		end
		if not tab then return false, "api" end
		local ok = pcall(_G.LearnTalent, tab, t.index)
		return ok, not ok and "api" or nil
	end
	return false, "api"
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
	return Tr("árbol ") .. tostring(tab)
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
	if not Tal.Readable(tree) then
		if force then ns.Print(L.TAL_UNREADABLE) end
		return nil
	end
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

-- (1.1.0) Fuente y fecha del plan: "Fuente: Icy Veins, Method  ·  Revisada el 18 nov 2026"
function Tal.FormatDate(iso)
	local y, m, d = tostring(iso or ""):match("^(%d+)-(%d+)-(%d+)$")
	if not y then return nil end
	local L, months = ns.L, {}
	for w in L.TAL_MONTHS:gmatch("[^,]+") do months[#months + 1] = w end
	local out = L.TAL_DATE_FMT:gsub("{d}", tostring(tonumber(d))):gsub("{m}", months[tonumber(m)] or m):gsub("{y}", y)
	return out
end

function Tal.SourceLine(p)
	if not p then return "" end
	local L, parts = ns.L, {}
	if p.src and p.src ~= "" then parts[#parts + 1] = string.format(L.TAL_SOURCE, p.src) end
	local date = Tal.FormatDate(p.date)
	if date then parts[#parts + 1] = string.format(L.TAL_DATE, date) end
	return table.concat(parts, "  ·  ")
end

function Tal:Report()
	local L = ns.L
	local p, spec, key = self:Plan()
	if not p then ns.Print(L.TAL_NO_PLAN) return end
	local plan = p.plans[key]
	ns.Print(string.format(L.TAL_HEAD, ns.SpecDisplayName(spec), plan.title))
	ns.Print("|cff9aa4b0" .. plan.note .. "|r")
	local srcLine = Tal.SourceLine(p)
	if srcLine ~= "" then ns.Print("|cff7a8290" .. srcLine .. "|r") end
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
	if not Tal.Readable(tree) then return end
	self.owner = p
	local ev = self:Evaluate(plan, tree)
	if #ev.missing > 0 then ns.Print(string.format(L.TAL_MISSING, table.concat(ev.missing, ", "))) end
	local lines = self:RoadmapLines(14)
	if #lines > 0 then
		ns.Print(L.TAL_ROADMAP)
		for _, l in ipairs(lines) do ns.Print("  " .. l.text .. (l.why and (" |cff9aa4b0(" .. l.why .. ")|r") or "")) end
	end
end

-- /ga talentos diag: qué lee el addon de tu árbol (para arreglar nombres que no casan)
function Tal:Diag()
	local L = ns.L
	self.traitsCache = nil
	local tree = self:Read()
	local names = {}
	for tab = 1, 3 do names[#names + 1] = (tree[tab] and tree[tab].name) or "?" end
	ns.Print(string.format(L.TAL_DIAG, tree.traits and "C_Traits" or Tr("clásica"), table.concat(names, " / "), tree.spent or 0, self:Unspent(tree)))
	if not Tal.Readable(tree) then ns.Print(L.TAL_DIAG_NONE) return end
	for tab = 1, 3 do
		local t = tree[tab]
		if t then
			local ex = {}
			for i = 1, math.min(3, #t.talents) do ex[#ex + 1] = t.talents[i].name .. " (" .. t.talents[i].tier .. ")" end
			ns.Print(string.format(L.TAL_DIAG_TREE, tab, t.name or "?", #t.talents, t.spent or 0, table.concat(ex, ", ")))
		end
	end
	local p, _, key = self:Plan()
	if p and p.plans[key].list then
		self.owner = p
		local ev = self:Evaluate(p.plans[key], tree)
		if #ev.missing > 0 then ns.Print(string.format(L.TAL_MISSING, table.concat(ev.missing, ", "))) end
		-- Descripción por rangos del siguiente talento: de dónde sale
		local t = (ev.nextRow and ev.nextRow.talent) or ev.fallback
		if t then
			self:ClearDescriptions()
			local d = self:Describe(t)
			ns.Print(string.format(L.TAL_DIAG_DESC, t.name, t.rank, t.maxRank,
				d.generic and L.TAL_DIAG_DESC_GENERIC or ((d.now or d.next) and L.TAL_DIAG_DESC_RANK or L.TAL_DIAG_DESC_NONE),
				Tal.FirstSentence(d.next or d.now, 90) or "-"))
		end
	end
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
	if not Tal.Readable(tree) then return L.TAL_UNREADABLE, false end
	local free = self:Unspent(tree)
	local t, e, tab = self:Next()
	if not t then
		if free > 0 then return string.format(L.TAL_FREE_NOPLAN, free), true end
		return L.TAL_DONE, false
	end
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
ns:RegisterEvent("CHARACTER_POINTS_CHANGED", function() Tal:ClearDescriptions() onPoints() end)
ns:RegisterEvent("PLAYER_TALENT_UPDATE", function() if ns.FLAVOR == "MISTS" then onPoints() end end)
-- Forever y Retail: el árbol moderno avisa con estos eventos al aprender o quitar talentos
local function traitsChanged()
	Tal.traitsCache = nil
	Tal:ClearDescriptions()
	TS:Send("SUITE_TALENTS")
	onPoints()
end
ns:RegisterEvent("TRAIT_CONFIG_UPDATED", traitsChanged)
-- Al poner un punto en la ventana del juego puede llegar solo el cambio de nodo o de puntos: se
-- vuelve a leer el árbol (agrupando los avisos seguidos) para que rangos y descripciones estén al día
local nodePending
local function nodeChanged()
	Tal.traitsCache = nil
	Tal:ClearDescriptions()
	if nodePending then return end
	nodePending = true
	API.After(0.3, function()
		nodePending = false
		TS:Send("SUITE_TALENTS")
	end)
end
ns:RegisterEvent("TRAIT_TREE_CURRENCY_INFO_UPDATED", nodeChanged)
ns:RegisterEvent("TRAIT_NODE_CHANGED", nodeChanged)
ns:RegisterEvent("PLAYER_ENTERING_WORLD", function(_, isLogin)
	if isLogin == false then return end
	if C_Timer and C_Timer.After then C_Timer.After(10, onPoints) end
end)
