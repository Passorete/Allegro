-- GearAdvisor - Core/Priority.lua
-- Prioridad de estadísticas de tu especialización (pesos de las guías, topes y rendimientos decrecientes).
local _, TS = ...; local ns = TS.GA

local HIDDEN_IN_PRIORITY = {
	DPS = true, RDPS = true, ARMOR = true, BONUSARMOR = true, LEECH = true, AVOID = true,
	MOVESPEED = true, INDESTRUCTIBLE = true, SOCKET = true, WEAPONSKILL = true, OHDPS = true,
	FIRE = true, FROST = true, SHADOW = true, ARCANE = true, NATURE = true, HOLY = true,
}

-- Lista ordenada de prioridades de estadísticas
function ns:GetStatPriority(ctx, maxItems, noThreshold)
	local w = ctx.weights
	local list, maxW = {}, 0
	for stat, v in pairs(w) do
		if v > maxW and not HIDDEN_IN_PRIORITY[stat] then maxW = v end
	end
	for stat, v in pairs(w) do
		local show = not HIDDEN_IN_PRIORITY[stat] and v > 0
		if stat == "STA" and ctx.def.role ~= "TANK" and ctx.isMax then show = false end
		if show and not noThreshold and v < maxW * 0.05 and not ctx.capByStat[stat] then show = false end
		if show then
			-- Valor por punto de presupuesto del objeto (1 de maná/5 s "cuesta" más que 1 de sanación)
			local cost = (ns.BUDGET_COST and ns.BUDGET_COST[stat]) or 1
			list[#list + 1] = { stat = stat, w = v / cost, raw = v }
		end
	end
	table.sort(list, function(a, b)
		if a.w == b.w then return a.stat < b.stat end
		return a.w > b.w
	end)
	if maxItems and #list > maxItems then
		for i = #list, maxItems + 1, -1 do list[i] = nil end
	end
	return list
end

local function joinPriority(list, ctx)
	local parts = {}
	local hitLike = ns.HitLikeStats(ctx)
	for i, e in ipairs(list) do
		local name = ns.StatName(e.stat)
		if ctx.capByStat[e.stat] or (hitLike[e.stat] and ctx.isMax) then name = name .. " (" .. ns.L.TO_CAP .. ")" end
		parts[#parts + 1] = name
		local nextE = list[i + 1]
		if nextE then
			if math.abs(e.w - nextE.w) / math.max(e.w, 0.0001) < 0.03 then parts[#parts + 1] = " = " else parts[#parts + 1] = " > " end
		end
	end
	return table.concat(parts)
end

function ns:PriorityString(ctx, maxItems)
	local list = ns:GetStatPriority(ctx, maxItems or 7)
	-- Classic Era / Forever: los % (golpe, crítico...) no se comparan punto a punto con los atributos
	if ns.IsVanillaLike() then
		local pct, attr = {}, {}
		for _, e in ipairs(ns:GetStatPriority(ctx, 14, true)) do
			if string.find(e.stat, "PCT$") then pct[#pct + 1] = e else attr[#attr + 1] = e end
		end
		while #attr > 5 do table.remove(attr) end
		while #pct > 4 do table.remove(pct) end
		local a = joinPriority(attr, ctx)
		local b = joinPriority(pct, ctx)
		if b == "" then return a end
		if not ctx.isMax and (ctx.level or 1) < 40 then
			return ns.L.PRIO_ATTR .. ": " .. a .. "  ·  " .. ns.L.PRIO_EQUIP .. ": " .. b
		end
		return ns.L.PRIO_EQUIP .. ": " .. b .. "  ·  " .. ns.L.PRIO_ATTR .. ": " .. a
	end
	return joinPriority(list, ctx)
end
