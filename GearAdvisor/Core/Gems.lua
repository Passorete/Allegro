-- GearAdvisor - Core/Gems.lua (Allegro)
-- Valor de los huecos de gema de un objeto y qué gemas poner.
-- Para cada objeto con huecos se calculan dos opciones y se queda la mejor:
--   a) respetar los colores de los huecos y llevarse el bono de huecos
--   b) poner en todos la mejor gema que haya (sin bono)
-- Las gemas son las típicas de cada expansión (calidad "rara"), con una sola estadística;
-- las mixtas (naranja, morada, verde) se forman con media gema de cada color.
local _, TS = ...; local ns = TS.GA
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local API = ns.API

local Gems = {}
ns.Gems = Gems

-- R = rojo, Y = amarillo, B = azul
local SINGLES = {
	TBC = {
		R = { { STR = 8 }, { AGI = 8 }, { AP = 16 }, { SP = 9 }, { HEAL = 18, SP = 6 } },
		Y = { { INT = 8 }, { HIT = 8 }, { CRIT = 8 }, { DEF = 8 }, { SPELLCRIT = 8 }, { SPELLHIT = 8 }, { RES = 8 } },
		B = { { STA = 12 }, { SPI = 8 }, { MP5 = 3 } },
	},
	WRATH = {
		R = { { STR = 16 }, { AGI = 16 }, { AP = 32 }, { SP = 19 }, { ARP = 16 }, { EXP = 16 } },
		Y = { { INT = 16 }, { HIT = 16 }, { CRIT = 16 }, { HASTE = 16 }, { DEF = 16 }, { RES = 16 } },
		B = { { STA = 24 }, { SPI = 16 }, { MP5 = 8 } },
	},
	CATA = {
		R = { { STR = 40 }, { AGI = 40 }, { INT = 40 }, { EXP = 40 }, { PARRY = 40 } },
		Y = { { CRIT = 40 }, { HASTE = 40 }, { MASTERY = 40 }, { DODGE = 40 } },
		B = { { STA = 60 }, { SPI = 40 }, { HIT = 40 } },
	},
	MISTS = {
		R = { { STR = 160 }, { AGI = 160 }, { INT = 160 }, { EXP = 320 }, { PARRY = 320 } },
		Y = { { CRIT = 320 }, { HASTE = 320 }, { MASTERY = 320 }, { DODGE = 320 } },
		B = { { STA = 240 }, { SPI = 320 }, { HIT = 320 } },
	},
}
local COLOR_NAME = { R = "rojo", Y = "amarillo", B = "azul", P = "prismático" }
local SOCKET_KEYS = {
	EMPTY_SOCKET_RED = "R", EMPTY_SOCKET_YELLOW = "Y", EMPTY_SOCKET_BLUE = "B",
	EMPTY_SOCKET_PRISMATIC = "P", EMPTY_SOCKET_META = "M",
}

function Gems:Supported()
	return SINGLES[ns.FLAVOR] ~= nil
end

local function Value(stats, w)
	local v = 0
	for s, n in pairs(stats) do v = v + (w[s] or 0) * n end
	return v
end
Gems.Value = Value

-- Todas las gemas (puras y mixtas) con sus colores
local catalogCache
local function Catalog()
	if catalogCache then return catalogCache end
	local singles = SINGLES[ns.FLAVOR]
	local list = {}
	if not singles then return list end
	for color, gems in pairs(singles) do
		for _, s in ipairs(gems) do list[#list + 1] = { colors = { [color] = true }, stats = s } end
	end
	-- mixtas: media gema de cada color
	local pairsList = { { "R", "Y" }, { "R", "B" }, { "Y", "B" } }
	for _, pc in ipairs(pairsList) do
		for _, a in ipairs(singles[pc[1]]) do
			for _, b in ipairs(singles[pc[2]]) do
				local s = {}
				for k, v in pairs(a) do s[k] = (s[k] or 0) + v / 2 end
				for k, v in pairs(b) do s[k] = (s[k] or 0) + v / 2 end
				list[#list + 1] = { colors = { [pc[1]] = true, [pc[2]] = true }, stats = s }
			end
		end
	end
	catalogCache = list
	return list
end

-- Mejor gema para un hueco de ese color ("P" = cualquiera)
function Gems:Best(color, w)
	local best, bestV
	for _, g in ipairs(Catalog()) do
		if color == "P" or color == nil or g.colors[color] then
			local v = Value(g.stats, w)
			if not bestV or v > bestV then best, bestV = g, v end
		end
	end
	return best, bestV or 0
end

-- Colores de los huecos y bono de huecos del objeto (se guarda en el propio objeto)
function Gems:Info(data)
	if data.gemInfo then return data.gemInfo end
	local info = { colors = {}, bonus = {} }
	data.gemInfo = info
	if (data.sockets or 0) == 0 or not data.link then return info end
	local clean = ns.CleanLink(data.link)
	local raw = API.GetItemStats and ns.Safe(API.GetItemStats, clean)
	if type(raw) == "table" then
		for key, n in pairs(raw) do
			local c = SOCKET_KEYS[key]
			if c and type(n) == "number" then info.colors[c] = (info.colors[c] or 0) + n end
		end
	end
	-- bono de huecos: "Bonus de ranura: +3 Fuerza"
	local fmt = _G.ITEM_SOCKET_BONUS or "Socket Bonus: %s"
	local prefix = fmt:gsub("%%s.*$", "")
	for _, l in ipairs(ns.GetTooltipLines(clean) or {}) do
		local text = l.text or ""
		if prefix ~= "" and text:sub(1, #prefix) == prefix then
			local rest = text:sub(#prefix + 1):gsub("^%s+", "")
			if not ns.ParseGlobalStatLine(rest, true, info.bonus) then ns.ParseEquipText(rest, info.bonus) end
			break
		end
	end
	return info
end

-- Mejor forma de llenar los huecos. Devuelve valor y plan:
-- { value, matched = true/false, gems = { { color, gem, value } }, bonus = stats, bonusValue }
function Gems:Plan(data, ctx, colorsOverride, bonusOverride)
	local w = ctx.weights or {}
	local info = colorsOverride and { colors = colorsOverride, bonus = bonusOverride or {} } or self:Info(data)
	local n = 0
	for c, k in pairs(info.colors) do if c ~= "M" then n = n + k end end
	if n == 0 then n = data.sockets or 0 end
	if n == 0 then return { value = 0, gems = {} } end
	-- a) cada hueco con la mejor de su color + bono
	local matched = { gems = {}, value = 0, matched = true }
	local counted = 0
	for _, c in ipairs({ "R", "Y", "B", "P" }) do
		for _ = 1, info.colors[c] or 0 do
			local g, v = self:Best(c, w)
			matched.gems[#matched.gems + 1] = { color = c, gem = g, value = v }
			matched.value = matched.value + v
			counted = counted + 1
		end
	end
	-- huecos sin color conocido: los mejores sin más
	for _ = counted + 1, n do
		local g, v = self:Best("P", w)
		matched.gems[#matched.gems + 1] = { color = "P", gem = g, value = v }
		matched.value = matched.value + v
	end
	matched.bonus = info.bonus
	matched.bonusValue = Value(info.bonus or {}, w)
	matched.value = matched.value + matched.bonusValue
	-- b) la mejor gema en todos, sin bono
	local g, v = self:Best("P", w)
	local any = { gems = {}, value = v * n, matched = false }
	for i = 1, n do any.gems[i] = { color = "P", gem = g, value = v } end
	if any.value > matched.value + 0.001 then return any end
	return matched
end

-- Para la puntuación del objeto (sustituye al valor fijo por hueco)
function Gems:SocketScore(data, ctx)
	if not self:Supported() or (data.sockets or 0) == 0 then return nil end
	return self:Plan(data, ctx).value
end

local function GemText(stats)
	local parts = {}
	for _, s in ipairs(ns.STAT_ORDER) do
		local v = stats[s]
		if v and v > 0 then
			local short = (ns.STAT_SHORT[ns.lang or "es"] or ns.STAT_SHORT.es)[s] or ns.StatName(s)
			parts[#parts + 1] = string.format("+%s %s", (v == math.floor(v)) and tostring(v) or string.format("%.1f", v), short)
		end
	end
	return table.concat(parts, " ")
end
Gems.GemText = GemText

-- Línea para el tooltip: "Gemas: 2× +8 Fuerza (rojo), +12 Aguante (azul) · con bono +3 Fuerza"
function Gems:Advice(data, ctx)
	if not self:Supported() or (data.sockets or 0) == 0 or not ctx then return nil end
	local plan = self:Plan(data, ctx)
	if not plan.gems[1] or not plan.gems[1].gem then return nil end
	local groups, order = {}, {}
	for _, e in ipairs(plan.gems) do
		local text = GemText(e.gem.stats)
		local key = text .. "|" .. e.color
		if not groups[key] then
			groups[key] = { text = text, color = e.color, n = 0 }
			order[#order + 1] = key
		end
		groups[key].n = groups[key].n + 1
	end
	local parts = {}
	for _, k in ipairs(order) do
		local g = groups[k]
		parts[#parts + 1] = (g.n > 1 and (g.n .. "× ") or "") .. g.text
			.. ((plan.matched and g.color ~= "P") and (" (" .. Tr(COLOR_NAME[g.color]) .. ")") or "")
	end
	local line = Tr("Gemas: ") .. table.concat(parts, ", ")
	if plan.matched and plan.bonus and next(plan.bonus) then
		line = line .. Tr(" · con bono ") .. GemText(plan.bonus)
	elseif not plan.matched then
		line = line .. Tr(" · no compensa el bono")
	end
	return line
end
