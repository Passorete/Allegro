-- Allegro - Tempo/Ranks.lua
-- Rangos viejos en las barras (1.7): en los clientes con rangos de hechizos (Classic Era, TBC, Wrath y Forever)
-- dice qué hechizos de tus barras de acción tienen un rango más alto que ya has aprendido.
--  * Solo lee: ni coloca ni cambia nada en las barras (el juego no deja hacerlo sin riesgo de bloquearlas).
--  * Si el rango más alto también está en alguna barra, el bajo se lleva a propósito (sanadores): no cuenta.
--  * Los macros se saltan: eligen su propio rango.
local _, TS = ...; local ns = TS.Tempo
local API = TS.API

local Rk = {}
ns.Ranks = Rk

local FLAVORS = { VANILLA = true, TBC = true, WRATH = true, FOREVER = true }
local SLOTS = 180 -- todas las barras (120 en los clientes clásicos; de más no da error, sale vacío)
local SHOWN = 4 -- hechizos que se nombran en un aviso

local es, en = TS.LOCALES.es, TS.LOCALES.en
for k, v in pairs({
	RK_WARN = "Llevas rangos viejos en las barras: %s. Arrastra el nuevo desde el libro de hechizos.",
	RK_ITEM = "|cffffffff%s|r %d (ya sabes el %d)", RK_MORE = " y %d más",
	RK_NONE = "Los hechizos de tus barras están en su rango más alto.",
	RK_NA = "En esta versión del juego los hechizos no tienen rangos.",
	OPT_LV_RANKS = "Avisar de rangos viejos en las barras",
	OPT_LV_RANKS_D = "Cuando aprendes un rango nuevo y en tus barras sigue el anterior. No cambia nada en las barras.",
	LP_RANKS = "Rangos viejos: %s", LP_RANKS_ITEM = "%s %d > %d",
}) do es[k] = v end
for k, v in pairs({
	RK_WARN = "Old spell ranks on your action bars: %s. Drag the new one from your spellbook.",
	RK_ITEM = "|cffffffff%s|r %d (you know %d)", RK_MORE = " and %d more",
	RK_NONE = "The spells on your action bars are at their highest rank.",
	RK_NA = "Spells have no ranks in this version of the game.",
	OPT_LV_RANKS = "Warn about old spell ranks on your bars",
	OPT_LV_RANKS_D = "When you learn a new rank and the old one is still on your action bars. It never changes your bars.",
	LP_RANKS = "Old ranks: %s", LP_RANKS_ITEM = "%s %d > %d",
}) do en[k] = v end

function Rk.Available() return FLAVORS[API.FLAVOR] == true and type(_G.GetActionInfo) == "function" end

local function On()
	local cfg = ns.db.leveling
	return cfg.enabled and cfg.ranks
end

-- Nombre y número de rango de un hechizo; rank nil si no tiene. El tercer valor es true si el juego
-- aún no ha cargado sus datos.
local function NameRank(id)
	local name = API.Clean(API.SpellName(id))
	local CS = _G.C_Spell
	local get = (CS and CS.GetSpellSubtext) or _G.GetSpellSubtext
	local sub = API.Clean(API.Call(get, id))
	if type(name) ~= "string" or type(sub) ~= "string" then
		if CS and CS.RequestLoadSpellData then API.Call(CS.RequestLoadSpellData, id) end
		return nil, nil, true
	end
	return name, tonumber(sub:match("%d+"))
end

-- Llama a fn(spellID) con cada hechizo aprendido del libro (los que aún no sabes no cuentan)
local function EachKnown(fn)
	local CB, Enum = _G.C_SpellBook, _G.Enum
	if CB and CB.GetNumSpellBookSkillLines and CB.GetSpellBookSkillLineInfo and CB.GetSpellBookItemInfo then
		local bank = Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player or 0
		local spell = Enum and Enum.SpellBookItemType and Enum.SpellBookItemType.Spell or 1
		for line = 1, tonumber(API.Call(CB.GetNumSpellBookSkillLines)) or 0 do
			local info = API.Call(CB.GetSpellBookSkillLineInfo, line)
			if type(info) == "table" and (info.offSpecID or 0) == 0 then
				local first = info.itemIndexOffset or 0
				for i = first + 1, first + (info.numSpellBookItems or 0) do
					local item = API.Call(CB.GetSpellBookItemInfo, i, bank)
					local id = type(item) == "table" and item.itemType == spell and API.Clean(item.spellID)
					if id then fn(id) end
				end
			end
		end
	elseif _G.GetNumSpellTabs and _G.GetSpellTabInfo and _G.GetSpellBookItemInfo then
		for tab = 1, tonumber(API.Call(_G.GetNumSpellTabs)) or 0 do
			local _, _, offset, count = API.Call(_G.GetSpellTabInfo, tab)
			for i = (offset or 0) + 1, (offset or 0) + (count or 0) do
				local kind, id = API.Call(_G.GetSpellBookItemInfo, i, "spell")
				if kind == "SPELL" and id then fn(id) end
			end
		end
	end
end

-- { { name, rank, best } } ordenada por barra; el segundo valor es true si faltaban datos por cargar
function Rk:Old()
	local out, pending = {}, false
	if not Rk.Available() then return out, pending end
	local best = {}
	EachKnown(function(id)
		local name, rank, loading = NameRank(id)
		if loading then pending = true
		elseif rank and rank > (best[name] or 0) then best[name] = rank end
	end)
	local bars, order = {}, {}
	for slot = 1, SLOTS do
		local kind, id = API.Call(_G.GetActionInfo, slot)
		id = API.Clean(id)
		if API.Clean(kind) == "spell" and id then
			local name, rank, loading = NameRank(id)
			if loading then pending = true
			elseif rank then
				if not bars[name] then order[#order + 1] = name end
				bars[name] = math.max(bars[name] or 0, rank) -- el más alto que hay en las barras
			end
		end
	end
	for _, name in ipairs(order) do
		if best[name] and bars[name] < best[name] then
			out[#out + 1] = { name = name, rank = bars[name], best = best[name] }
		end
	end
	return out, pending
end

-- item: formato de cada hechizo (nombre, rango puesto, rango que ya sabes)
function Rk:Text(list, max, item)
	local T, names = TS.L, {}
	max = max or SHOWN
	for i = 1, math.min(#list, max) do
		names[i] = string.format(item or T.RK_ITEM, list[i].name, list[i].rank, list[i].best)
	end
	return table.concat(names, ", ") .. (#list > max and string.format(T.RK_MORE, #list - max) or "")
end

function Rk:Print()
	local T = TS.L
	if not Rk.Available() then return TS.Print(T.RK_NA) end
	local list = self:Old()
	TS.Print(#list > 0 and string.format(T.RK_WARN, self:Text(list, 20)) or T.RK_NONE)
end

-- Avisa una sola vez por hechizo y rango nuevo (se recuerda entre sesiones)
function Rk:Check()
	if not (On() and Rk.Available()) then return end
	local list, pending = self:Old()
	local char, new = ns.char, {}
	char.ranks = char.ranks or {}
	for _, s in ipairs(list) do
		if (char.ranks[s.name] or 0) < s.best then
			char.ranks[s.name] = s.best
			new[#new + 1] = s
		end
	end
	if #new > 0 then TS.Print(string.format(TS.L.RK_WARN, self:Text(new))) end
	return #new > 0, pending
end

function Rk:OnLogin()
	if not Rk.Available() then return end
	local token, waiting = 0, false
	-- Espera a que acabe la tanda (al instructor se aprenden varios seguidos) y a que el juego o tú pongáis el nuevo
	local function queue(delay, tries)
		token = token + 1
		local mine = token
		API.After(delay, function()
			if mine ~= token then return end
			if API.InCombat() then waiting = true return end
			local _, pending = Rk:Check()
			TS:Send("LEVELING_CHANGED")
			if pending and tries > 0 then queue(3, tries - 1) end
		end)
	end
	local function learned() queue(8, 3) end
	-- LEARNED_SPELL_IN_TAB pasó a llamarse LEARNED_SPELL_IN_SKILL_LINE en los clientes modernos
	TS.Events:Register("LEARNED_SPELL_IN_TAB", learned, "TEMPO")
	TS.Events:Register("LEARNED_SPELL_IN_SKILL_LINE", learned, "TEMPO")
	TS:Listen("COMBAT_END", function()
		if waiting then waiting = false queue(3, 3) end
	end, "TEMPO")
	queue(12, 3)
end
