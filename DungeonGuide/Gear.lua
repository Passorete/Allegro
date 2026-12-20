-- DungeonGuide - Gear.lua
-- Botín de cada jefe de la ruta con la valoración de GearAdvisor: qué te sirve a ti.
--   1) Diario de encuentros del juego (Retail, MoP, Cata...): objetos con enlace.
--   2) Tablas de botín de GearAdvisor (Classic, TBC, Forever): por ID de instancia y nombre del jefe,
--      con su probabilidad.
--   3) Nombres de referencia de Data/Dungeons.lua (sin enlace: solo se listan).
-- Los objetos cuyos datos aún no tiene el juego se piden al servidor y la lista se completa sola.
local _, TS = ...; local ns = TS.DG
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)

local Gear = {}
ns.Gear = Gear

local Norm = ns.Norm

local function GA()
	local ga = TS.GA
	if ga and TS:IsActive("GA") and ga.Plan and ga.Loot and ga.Plan.ItemSummary then return ga end
end

local function itemIDOf(link)
	return link and tonumber(tostring(link):match("item:(%d+)"))
end

-- IDs de instancia posibles de una mazmorra (sin huecos: ipairs se pararía en el primer nil)
function Gear.InstanceIDs(d, extra)
	local ids = {}
	if extra then ids[#ids + 1] = extra end
	if d and d.mapID then ids[#ids + 1] = d.mapID end
	for _, id in ipairs(d and d.static and d.static.mapIDs or {}) do ids[#ids + 1] = id end
	return ids
end

-- Instancia de las tablas de GearAdvisor para la ruta (caché por ruta)
local function gaInstance(ga, route)
	if route.gaInst ~= nil then return route.gaInst or nil end
	local sd = route.dungeon and route.dungeon.static
	local found
	for _, id in ipairs(Gear.InstanceIDs(route.dungeon, route.instanceID)) do
		found = found or ga.Plan:FindInstance(id)
	end
	if not found and sd and sd.names then found = ga.Plan:FindInstance(nil, sd.names[1]) end
	route.gaInst = found or false
	return found
end

local function gaBoss(ga, inst, step)
	local want = {}
	for _, n in ipairs({ step.bossName, step.staticName, step.displayName, step.mapName }) do
		if n then want[Norm(n)] = true end
	end
	for _, b in ipairs(ga.Loot:GetBosses(inst) or {}) do
		local raw = b.raw and b.raw[1]
		if (raw and want[Norm(raw)]) or want[Norm(ga.Loot.BossName(b) or "")] then return b end
	end
end

local function wished(id)
	if not id then return false end
	if ns.db.wishlist[id] then return true end
	local ga = GA()
	return ga and ga.Plan:IsWished(id) or false
end

--[[ Botín de un paso de jefe:
  devuelve lista { id, link, name, icon, quality, chance (texto), s (valoración GA o nil), wish }, pendiente ]]
function Gear:BossLoot(route, step)
	if not (route and step and step.kind == "boss") then return {}, false end
	local ga = GA()
	local ctx = ga and ga:GetContext()
	local out, pending = {}, false
	local function add(it)
		if it.link and ga and ctx then
			local s = ga.Plan:ItemSummary(it.link, ctx)
			if s == nil then pending = true end
			it.s = s
		end
		it.wish = wished(it.id)
		out[#out + 1] = it
	end
	-- 1) Diario de encuentros
	if step.journalID and step.journalEncounterID and ns.Journal then
		local items, wait = ns.Journal:GetLoot(step.journalID, step.journalEncounterID)
		if wait then pending = true end
		for _, it in ipairs(items or {}) do
			add({ id = it.itemID or itemIDOf(it.link), link = it.link, name = it.name, icon = it.icon })
		end
		if #out > 0 then return out, pending end
	end
	-- 2) Tablas de GearAdvisor
	if ga then
		local inst = gaInstance(ga, route)
		local b = inst and gaBoss(ga, inst, step)
		if b then
			for _, e in ipairs((ga.Loot:GetLoot(b, 1))) do
				local name, link, quality, icon
				if ga.API.GetItemInfo then
					name, link, quality = ga.API.GetItemInfo(e.id)
					icon = select(10, ga.API.GetItemInfo(e.id))
				end
				if not link then
					pending = true
					ga.QueueItemRequest(e.id)
				end
				add({ id = e.id, link = link, name = name, icon = icon, quality = quality,
					chance = ga.Loot.ChanceText and ga.Loot.ChanceText(e) or nil })
			end
			if #out > 0 then return out, pending end
		end
	end
	-- 3) Nombres de referencia
	for _, name in ipairs(step.staticLoot or {}) do add({ name = name }) end
	return out, pending
end

-- Mejoras por jefe en toda la ruta: guarda step.upgrades (número) y devuelve el total y si falta algo
function Gear:ScanRoute(route)
	if not route then return 0, false end
	local total, pending = 0, false
	for _, st in ipairs(route.steps) do
		if st.kind == "boss" then
			local items, wait = self:BossLoot(route, st)
			local n = 0
			for _, it in ipairs(items) do if it.s and it.s.ok then n = n + 1 end end
			st.upgrades = n
			total = total + n
			pending = pending or wait
		end
	end
	route.upgrades, route.upgradesPending = total, pending
	return total, pending
end

-- Mejoras para ti en una mazmorra entera (lista de mazmorras), sin construir su ruta. nil = sin datos.
local upCache = {}
function Gear:DungeonUpgrades(d)
	local ga = GA()
	if not (ga and d) then return nil end
	if upCache[d.key] then return upCache[d.key] end
	local ctx = ga:GetContext()
	if not ctx then return nil end
	local inst
	for _, id in ipairs(Gear.InstanceIDs(d)) do
		inst = inst or ga.Plan:FindInstance(id)
	end
	if not inst then return nil end
	local n, pending, seen = 0, false, {}
	for _, b in ipairs(ga.Loot:GetBosses(inst) or {}) do
		for _, e in ipairs((ga.Loot:GetLoot(b, 1))) do
			if e.id and not seen[e.id] then
				seen[e.id] = true
				local _, link = ga.API.GetItemInfo(e.id)
				if link then
					local sm = ga.Plan:ItemSummary(link, ctx)
					if sm == nil then pending = true elseif sm.ok then n = n + 1 end
				else
					pending = true
					ga.QueueItemRequest(e.id)
				end
			end
		end
	end
	if not pending then upCache[d.key] = n end
	return n
end

-- Texto corto de la valoración: "+12 %", "hueco vacío", "" (no te sirve o sin datos)
function Gear.VerdictText(s)
	if not (s and s.ok) then return "" end
	if s.zero then return Tr("|cff57e06ahueco vacío|r") end
	return ("|cff57e06a+%s %%|r"):format(s.pct and string.format("%.0f", s.pct) or "?")
end

-- Al cambiar el equipo o el nivel se vuelve a valorar
TS:Listen("SUITE_READY", function()
	local ga = GA()
	if not (ga and ga.On) then return end
	ga:On("CONTEXT_CHANGED", function()
		local route = ns.state.route
		if route then route.upgrades = nil end
		upCache = {}
		ns:Fire("LOOT_CHANGED")
	end)
end)
