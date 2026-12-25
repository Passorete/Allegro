-- Quest Radar · Gather.lua (Allegro 2.0.0)
-- Puntos de recolección: ¿es una hierba o un mineral?, ¿qué nivel de profesión pide? y ¿puedes recogerlo?
-- El objeto se reconoce por su ID (6º campo del GUID) con Data/GatherData.lua, por su nombre en el idioma del
-- juego y, si nada de eso sirve (Retail), por el texto de su descripción («Herboristería», «Minería»).
-- Tu nivel de profesión sale del juego: C_SkillInfo (WoW Forever), GetProfessions (Retail y Classic modernos),
-- la lista de habilidades (Classic Era) o, como mínimo, saber si tienes «Buscar hierbas» / «Buscar minerales».
local _, TS = ...; local ns = TS.QR
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local GA = ns:NewModule("Gather") -- ns.Gather

local Safe = ns.Safe
local SKILL = { herb = 182, ore = 186 }               -- líneas de habilidad de Herboristería y Minería
local FIND = { herb = 2383, ore = 2580 }               -- «Buscar hierbas» y «Buscar minerales»
local PROF_SPELL = { herb = 2366, ore = 2575 }         -- hechizos de la profesión (nombre en el idioma del juego)
local NAMES = {
	herb = { "herboristería", "herbalism", "herb gathering", "kräuterkunde", "herboristerie", "травничество", "약초채집", "草药学", "草藥學" },
	ore = { "minería", "mining", "bergbau", "minage", "горное дело", "채광", "采矿", "採礦" },
}
-- minerales de Retail y de las expansiones sin datos: el nombre lo dice (palabras enteras: «ader», veta en
-- alemán, está dentro de «Silla de madera»)
local ORE_WORDS = { "vein", "deposit", "seam", "veta", "filón", "depósito", "yacimiento", "gisement", "filon", "жила", "залежи" }
local ORE_ENDINGS_DE = { "ader", "vorkommen" }         -- palabras compuestas del alemán: «Kupferader»
local ORE_PARTS = { "광맥", "矿脉", "礦脈" }             -- idiomas que no separan las palabras
-- muebles: nunca son recolección ni cofre, aunque el resto del nombre lo parezca («Barrel Chair»)
local FURNITURE_WORDS = { "silla", "sillón", "taburete", "banqueta", "butaca", "trono", "asiento", "sofá", "mesa",
	"cama", "chair", "armchair", "stool", "bench", "throne", "seat", "couch", "sofa", "table", "bed",
	"stuhl", "hocker", "sitzbank", "chaise", "fauteuil", "tabouret", "banc" }

-- ¿El nombre (en minúsculas) tiene alguna de estas palabras enteras, en singular o plural?
local function HasWord(l, list)
	for word in l:gmatch("[^%s%p]+") do
		for _, w in ipairs(list) do
			if word == w or word == w .. "s" or word == w .. "es" then return true end
		end
	end
	return false
end
GA.HasWord = HasWord

function GA.IsFurniture(name)
	return type(name) == "string" and HasWord(name:lower(), FURNITURE_WORDS)
end

local function LooksLikeOre(l)
	if HasWord(l, ORE_WORDS) then return true end
	for _, p in ipairs(ORE_PARTS) do if l:find(p, 1, true) then return true end end
	if GetLocale and GetLocale() == "deDE" then
		for word in l:gmatch("[^%s%p]+") do
			for _, e in ipairs(ORE_ENDINGS_DE) do if word:sub(-#e) == e then return true end end
		end
	end
	return false
end

local function Call(fn, ...)
	if type(fn) ~= "function" then return nil end
	local r = { pcall(fn, ...) }
	if not r[1] then return nil end
	return unpack(r, 2)
end

local function SpellName(id)
	if C_Spell and C_Spell.GetSpellName then return Safe(Call(C_Spell.GetSpellName, id)) end
	if GetSpellInfo then return Safe((Call(GetSpellInfo, id))) end
end

---------------------------------------------------------------------------
-- Tu nivel en cada profesión de recolección: número, true (la tienes, nivel desconocido) o false
---------------------------------------------------------------------------
local ranks, ranksAt = {}, -100
local profNames = {}   -- nombre de la profesión como la llama el juego (de la habilidad que tienes)

local function KnowsSpell(id)
	if IsPlayerSpell then
		local v = Safe(Call(IsPlayerSpell, id))
		if v ~= nil then return v and true or false end
	end
	if IsSpellKnown then return Safe(Call(IsSpellKnown, id)) and true or false end
	return false
end

local function NameMatches(name, kind)
	if type(name) ~= "string" then return false end
	local l = name:lower()
	for _, n in ipairs(NAMES[kind]) do if l == n then return true end end
	local own = SpellName(PROF_SPELL[kind])
	return own ~= nil and l == own:lower()
end

local function ReadRank(kind)
	-- 1) WoW Forever (y Classic modernos): la habilidad por su ID, como su hoja de personaje
	local SI = C_SkillInfo
	if SI and SI.GetSkillLineInfoByID then
		local info = Call(SI.GetSkillLineInfoByID, SKILL[kind])
		local rank = type(info) == "table" and Safe(info.rank)
		if type(rank) == "number" and rank > 0 then
			local name = Safe(info.name) or Safe(info.skillLineDisplayName)
			if type(name) == "string" and name ~= "" then profNames[kind] = name end
			return rank + (tonumber(Safe(info.modifier)) or 0)
		end
	end
	-- 2) Retail, Cata y Mists: las profesiones del libro de hechizos
	if GetProfessions and GetProfessionInfo then
		local list = { Call(GetProfessions) }
		for i = 1, 2 do
			local idx = Safe(list[i])
			if idx then
				local name, _, rank, _, _, _, line = Call(GetProfessionInfo, idx)
				if Safe(line) == SKILL[kind] or NameMatches(Safe(name), kind) then
					if type(Safe(name)) == "string" then profNames[kind] = Safe(name) end
					return tonumber(Safe(rank)) or true
				end
			end
		end
	end
	-- 3) Classic Era: la lista de habilidades por su nombre
	if GetNumSkillLines and GetSkillLineInfo then
		for i = 1, tonumber(Safe(Call(GetNumSkillLines))) or 0 do
			local name, header, _, rank, _, mod = Call(GetSkillLineInfo, i)
			if not Safe(header) and NameMatches(Safe(name), kind) then
				profNames[kind] = Safe(name)
				return (tonumber(Safe(rank)) or 0) + (tonumber(Safe(mod)) or 0)
			end
		end
	end
	-- 4) Al menos: los recolectores aprenden a buscar hierbas o minerales
	if KnowsSpell(FIND[kind]) or KnowsSpell(PROF_SPELL[kind]) then return true end
	return false
end

-- Nivel de la profesión (número), true si la tienes sin saber el nivel, o false
function GA.Rank(kind)
	local now = GetTime()
	if now - ranksAt > 30 then
		ranks.herb, ranks.ore, ranksAt = ReadRank("herb"), ReadRank("ore"), now
	end
	return ranks[kind]
end

function GA.Refresh() ranksAt = -100 end

-- Nombre de la profesión: el del juego si la tienes; si no, el de Allegro (el hechizo se llama
-- «Recolección de hierbas» en Classic, no «Herboristería»)
function GA.ProfessionName(kind)
	return profNames[kind] or (kind == "herb" and Tr("Herboristería") or Tr("Minería"))
end

---------------------------------------------------------------------------
-- ¿Qué es este objeto? kind ("herb" | "ore"), nivel que pide (o nil) · nil si no es de recolección
---------------------------------------------------------------------------
local function EntryID(unit)
	local guid = UnitGUID and Safe(UnitGUID(unit))
	if type(guid) ~= "string" then return nil end
	local kind, id = guid:match("^(%a+)%-%d+%-%d+%-%d+%-%d+%-(%d+)%-")
	if kind ~= "GameObject" then return nil end
	return tonumber(id)
end
GA.EntryID = EntryID

-- La descripción del objeto (clientes con C_TooltipInfo): «Herboristería 125» / «Requiere Minería (175)»
local function FromTooltip(unit)
	local TI = C_TooltipInfo
	if not (TI and TI.GetUnit) then return nil end
	local data = Call(TI.GetUnit, unit)
	local lines = type(data) == "table" and data.lines
	if type(lines) ~= "table" then return nil end
	for i = 2, math.min(#lines, 6) do
		local text = Safe(lines[i] and lines[i].leftText)
		if type(text) == "string" then
			local l = text:lower()
			for kind, list in pairs(NAMES) do
				local own = SpellName(PROF_SPELL[kind])
				local found = own and l:find(own:lower(), 1, true)
				for _, n in ipairs(list) do found = found or l:find(n, 1, true) end
				if found then return kind, tonumber(l:match("(%d+)")) end
			end
		end
	end
end

local GD
function GA.Identify(unit, name)
	GD = GD or ns.GatherData
	local id = EntryID(unit)
	if GD and id then
		if GD.HERB[id] then return "herb", GD.HERB[id] end
		if GD.ORE[id] then return "ore", GD.ORE[id] end
		if GD.CHEST[id] then return nil, nil, true end
	end
	local l = type(name) == "string" and name:lower() or nil
	if GD and l then
		if GD.HERB_NAMES[l] then return "herb", GD.HERB_NAMES[l] end
		if GD.ORE_NAMES[l] then return "ore", GD.ORE_NAMES[l] end
	end
	if l and GA.IsFurniture(l) then return nil end
	local kind, req = FromTooltip(unit)
	if kind then return kind, req end
	if l and LooksLikeOre(l) then return "ore", nil end
	return nil
end

-- ¿Puedes recogerlo? true, false (no tienes la profesión o te falta nivel) y tu nivel
function GA.CanGather(kind, req)
	local rank = GA.Rank(kind)
	if not rank then return false, rank end
	if rank == true or not req then return true, rank end
	return rank >= req, rank
end

function GA:OnLogin()
	local function refresh() GA.Refresh() end
	ns:On("SKILL_LINES_CHANGED", refresh)
	ns:On("SPELLS_CHANGED", refresh)
	ns:On("LEARNED_SPELL_IN_TAB", refresh)
	ns:On("TRADE_SKILL_LIST_UPDATE", refresh)
end
