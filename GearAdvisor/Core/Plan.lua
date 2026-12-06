-- GearAdvisor - Core/Plan.lua
-- Planificación del equipo:
--   * Plan por ranura: la mejor pieza que puedes conseguir para cada hueco (jefe, instancia, probabilidad)
--     entre las mazmorras y bandas de tu nivel (tablas del addon o Diario de encuentros).
--   * Lista de deseos: objetos que quieres conseguir (por personaje).
--   * Cola de peticiones de objetos al servidor (para no pedir cientos de golpe).
local _, TS = ...; local ns = TS.GA
local API, Loot = ns.API, ns.Loot

local Plan = {}
ns.Plan = Plan

---------------------------------------------------------------------------
-- Cola de peticiones de datos de objetos (25 cada 0,3 s)
---------------------------------------------------------------------------
local queue, queued, qHead, qTail, pumping = {}, {}, 1, 0, false

local function pump()
	local n = 0
	while qHead <= qTail and n < 25 do
		local id = queue[qHead]
		queue[qHead] = nil
		qHead = qHead + 1
		if API.RequestLoadItemDataByID then ns.Safe(API.RequestLoadItemDataByID, id) end
		n = n + 1
	end
	if qHead <= qTail then
		API.After(0.3, pump)
	else
		pumping = false
	end
end

function ns.QueueItemRequest(id)
	if not id or queued[id] then return end
	queued[id] = true
	qTail = qTail + 1
	queue[qTail] = id
	if not pumping then
		pumping = true
		API.After(0.05, pump)
	end
end

---------------------------------------------------------------------------
-- Lista de deseos
---------------------------------------------------------------------------
local function wishDB()
	if not ns.charDB then return nil end
	ns.charDB.wish = ns.charDB.wish or {}
	return ns.charDB.wish
end

function Plan:IsWished(itemID)
	local w = ns.charDB and ns.charDB.wish
	return (w and itemID and w[itemID] ~= nil) and true or false
end

-- Añade o quita; devuelve true si queda en la lista
function Plan:ToggleWish(itemID)
	local w = wishDB()
	itemID = tonumber(itemID)
	if not w or not itemID then return nil end
	if w[itemID] then
		w[itemID] = nil
	else
		w[itemID] = { t = time and time() or 0 }
	end
	if ns.CompareCacheWipe then ns.CompareCacheWipe() end
	ns:Fire("WISHLIST_CHANGED")
	return w[itemID] ~= nil
end

function Plan:WishCount()
	local n = 0
	for _ in pairs(ns.charDB and ns.charDB.wish or {}) do n = n + 1 end
	return n
end

-- Objetos de la lista con su procedencia: { id, link, src, t }
function Plan:WishItems()
	local out = {}
	for id, info in pairs(wishDB() or {}) do
		local _, link = API.GetItemInfo(id)
		if not link then ns.QueueItemRequest(id) end
		local src = Loot:Sources(id)
		out[#out + 1] = { id = id, link = link, src = src and src[1], t = info.t or 0 }
	end
	table.sort(out, function(a, b) return a.t > b.t end)
	return out
end

---------------------------------------------------------------------------
-- Plan por ranura
---------------------------------------------------------------------------
Plan.SLOT_ORDER = { 1, 2, 3, 15, 5, 9, 10, 6, 7, 8, 11, 12, 13, 14, 16, 17, 18 }

local NOT_GEAR = { INVTYPE_NON_EQUIP_IGNORE = true, INVTYPE_BODY = true, INVTYPE_TABARD = true, INVTYPE_BAG = true, INVTYPE_QUIVER = true, INVTYPE_AMMO = true }

-- Resumen de cada objeto para el plan (no satura la caché de comparaciones del tooltip)
local memo, memoCtx = {}, nil
ns:On("CONTEXT_CHANGED", function() ns.Wipe(memo) end)

local function summarize(link, ctx)
	local s = memo[link]
	if s then return s end
	local res = ns:CompareItem(link, ctx)
	if not res or res.status == "loading" then return nil end
	s = { ok = false }
	if res.status == "ok" and not res.uncertain then
		local v = ns.Verdict(res)
		local blocked = res.unusable or (res.reqLevel and res.reqLevel > ctx.level + 2)
		for _, w in ipairs(res.warnings or {}) do
			if w == "WRONG_PRIMARY" or w == "ARMOR_LOW" or w == "UNUSABLE" then blocked = true end
		end
		if (v == "UP" or v == "EMPTY") and not blocked and res.slot then
			s.ok, s.slot, s.pct, s.zero, s.verdict = true, res.slot, res.pct, res.zeroOld or (v == "EMPTY"), v
			s.name, s.icon, s.quality = res.data.name, res.data.icon, res.data.quality
		end
	end
	memo[link] = s
	return s
end

-- Valoración corta de un objeto para otras partes de la suite (guía de mazmorras):
--   nil = el juego aún no tiene sus datos (vuelve a preguntar) · { ok = false } = no te sirve
--   { ok = true, slot, pct, zero, verdict } = mejora para tu personaje
function Plan:ItemSummary(link, ctx)
	ctx = ctx or ns:GetContext()
	if not (ctx and link) then return nil end
	local key = ctx.specKey .. ":" .. ctx.level
	if memoCtx ~= key then ns.Wipe(memo); memoCtx = key end
	return summarize(link, ctx)
end

-- Instancia del botín por su ID de instancia (8º valor de GetInstanceInfo) o por su nombre en inglés
function Plan:FindInstance(instanceID, name)
	for _, e in ipairs(Loot:GetInstances() or {}) do
		local raw = e.raw
		if raw and ((instanceID and raw[3] == instanceID) or (name and raw[1] == name)) then return e end
	end
end

-- Instancias a tu alcance
local function candidates(ctx)
	local out = {}
	local mode = Loot:Mode()
	for _, e in ipairs(Loot:GetInstances()) do
		if not e.observed and not e.special then
			if mode == "EJ" then
				out[#out + 1] = e
			elseif e.lvMin and e.lvMin > 0 then
				if ctx.level >= e.lvMin - 3 and ctx.level <= e.lvMax + 3 then out[#out + 1] = e end
			elseif ctx.isMax and (e.prio or 1) == 1 then
				out[#out + 1] = e -- bandas y jefes de mundo del contenido principal, al nivel máximo
			end
		end
	end
	return out
end

local function diffsFor(inst, ctx)
	if inst.ej then return { Loot:DefaultDifficulty(inst) } end
	local diffs = Loot:GetDifficulties(inst)
	if ctx.isMax and #diffs > 1 then return { 1, 2 } end
	return { 1 }
end

local function rank(row)
	if row.s.zero then return 1000 end
	return row.s.pct or 0
end

--[[ Devuelve bySlot = { [ranura] = { fila, ... } } (las 5 mejores), pendientes, revisados.
  fila = { link, id, s (resumen), e (entrada de botín con probabilidad), boss, inst, diff } ]]
function Plan:Compute(ctx)
	ctx = ctx or ns:GetContext()
	if not ctx or not Loot:Mode() then return {}, 0, 0 end
	local key = ctx.specKey .. ":" .. ctx.level
	if memoCtx ~= key then ns.Wipe(memo); memoCtx = key end
	local bySlot, byLink, pending, scanned = {}, {}, 0, 0
	for _, inst in ipairs(candidates(ctx)) do
		for _, d in ipairs(diffsFor(inst, ctx)) do
			for _, b in ipairs(Loot:GetBosses(inst)) do
				for _, e in ipairs((Loot:GetLoot(b, d))) do
					local link = e.link
					if not link and not b.ej then
						local info = API.GetItemInstant(e.id)
						if info and info.equipLoc and info.equipLoc ~= "" and not NOT_GEAR[info.equipLoc] then
							local _, l = API.GetItemInfo(e.id)
							if l then link = l else ns.QueueItemRequest(e.id); pending = pending + 1 end
						end
					elseif not link then
						pending = pending + 1
					end
					if link then
						local prev = byLink[link]
						if prev then
							-- Mismo objeto en varios jefes: el de más probabilidad
							if (e.chance or 0) > (prev.e.chance or 0) then prev.e, prev.boss, prev.inst, prev.diff = e, b, inst, d end
						else
							scanned = scanned + 1
							local s = summarize(link, ctx)
							if not s then
								pending = pending + 1
							elseif s.ok then
								local row = { link = link, id = e.id, s = s, e = e, boss = b, inst = inst, diff = d }
								byLink[link] = row
								local list = bySlot[s.slot]
								if not list then list = {}; bySlot[s.slot] = list end
								list[#list + 1] = row
							end
						end
					end
				end
			end
		end
	end
	for _, list in pairs(bySlot) do
		table.sort(list, function(a, b) return rank(a) > rank(b) end)
		for i = #list, 6, -1 do list[i] = nil end
	end
	return bySlot, pending, scanned
end
