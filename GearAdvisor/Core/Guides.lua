-- GearAdvisor - Core/Guides.lua
-- Lógica de la guía de macros (texto con nombres del cliente y creación de macros)
-- y de la guía de profesiones (detección de tus profesiones y recomendaciones).
local _, TS = ...; local ns = TS.GA
local API = ns.API

local Guides = {}
ns.Guides = Guides

local function spellName(id)
	local n = API.GetSpellName(id)
	if type(n) == "string" and n ~= "" and not ns.IsSecret(n) then return n end
	return nil
end

local function spellKnown(id)
	if IsPlayerSpell then
		local ok, r = pcall(IsPlayerSpell, id)
		if ok and r then return true end
	end
	if C_SpellBook and C_SpellBook.IsSpellKnown then
		local ok, r = pcall(C_SpellBook.IsSpellKnown, id)
		if ok and r then return true end
	end
	if IsSpellKnown then
		local ok, r = pcall(IsSpellKnown, id)
		if ok and r then return true end
	end
	return false
end

---------------------------------------------------------------------------
-- Rotación de tu especialización (Data/Rotations.lua)
---------------------------------------------------------------------------
local SPEC_ALIAS = { DRUID_GUARDIAN = "DRUID_FERAL", ROGUE_OUTLAW = "ROGUE_COMBAT" }
local MAX_MACRO = 255

local function useSpanish()
	if ns.lang == "en" then return false end
	local loc = _G.GetLocale and ns.Safe(_G.GetLocale) or ""
	return ns.lang == "es" or tostring(loc):sub(1, 2) == "es"
end

-- Nombre del hechizo en tu cliente: por su ID y, si no existe en tu versión, por su nombre
function Guides.RotSpellName(def)
	if not def then return nil end
	local n = def.id and spellName(def.id)
	if n then return n end
	return useSpanish() and def.es or def.en
end

local function spellByName(name)
	if not name then return nil end
	if C_Spell and C_Spell.GetSpellInfo then
		local info = ns.Safe(C_Spell.GetSpellInfo, name)
		if type(info) == "table" and info.name then return info end
	end
	if _G.GetSpellInfo then
		local n, _, icon = ns.Safe(_G.GetSpellInfo, name)
		if n then return { name = n, iconID = icon } end
	end
	return nil
end

function Guides.RotSpellKnown(def)
	if not def then return false end
	if def.id and spellKnown(def.id) then return true end
	-- por nombre: el libro de hechizos solo lo encuentra si lo conoces
	return spellByName(Guides.RotSpellName(def)) ~= nil
end

function Guides.RotSpellIcon(def)
	if not def then return nil end
	local tex = def.id and API.GetSpellTexture(def.id)
	if tex then return tex end
	local info = spellByName(Guides.RotSpellName(def))
	return info and (info.iconID or info.originalIconID) or nil
end

-- Rotación de la especialización que se está viendo (o la tuya): devuelve rot, specKey o nil
function Guides:GetRotation(spec)
	local book = ns.ROTATIONS and ns.ROTATIONS[ns.FLAVOR]
	if not book then return nil end
	spec = spec or ns:DetectSpec()
	local rot = book[spec] or book[SPEC_ALIAS[spec or ""] or ""]
	return rot, spec
end

-- Pasos de la rotación con nombres e iconos del cliente: { { name, when, icon, known } }
function Guides:RotationSteps(list)
	local spells = ns.ROTATION_SPELLS[ns.PlayerClass()] or {}
	local out = {}
	for _, step in ipairs(list or {}) do
		local def = spells[step[1]]
		if def then
			out[#out + 1] = { name = Guides.RotSpellName(def), when = step[2], icon = Guides.RotSpellIcon(def), known = Guides.RotSpellKnown(def) }
		end
	end
	return out
end

-- Cambia {clave} por el nombre del hechizo en tu cliente
function Guides.FillMacro(body, classFile)
	local spells = ns.ROTATION_SPELLS[classFile or ns.PlayerClass()] or {}
	return (body:gsub("{(%w+)}", function(k)
		local def = spells[k]
		return def and Guides.RotSpellName(def) or ("{" .. k .. "}")
	end))
end

-- Adapta una macro a lo que ya sabes lanzar (los {tokens} son hechizos):
--   * en cada /cast se quitan las opciones (separadas por ";") con hechizos que aún no conoces,
--     y la línea entera si no queda ninguna;
--   * en /castsequence se quitan de la secuencia (con uno solo pasa a /cast);
--   * #showtooltip con un hechizo desconocido pasa al primero que sí conoces.
-- resolve(token) -> nombre, conocido. Devuelve plantilla adaptada, { nombres que faltan }, ¿se puede lanzar algo?
function Guides.AdaptMacro(template, resolve)
	local lines, missing, seen = {}, {}, {}
	local castable, firstKnown = false, nil
	local function check(text)
		local ok, any = true, false
		for tok in text:gmatch("{(%w+)}") do
			any = true
			local name, known = resolve(tok)
			if not known then
				ok = false
				if name and not seen[name] then seen[name] = true missing[#missing + 1] = name end
			end
		end
		return ok, any
	end
	for line in (template .. "\n"):gmatch("([^\n]*)\n") do
		local cmd, rest = line:match("^(/%a+)%s*(.*)$")
		if cmd == "/cast" or cmd == "/use" then
			local kept = {}
			for clause in (rest .. ";"):gmatch("([^;]*);") do
				local ok, any = check(clause)
				if ok and clause:match("%S") then
					kept[#kept + 1] = clause
					if any then
						castable = true
						firstKnown = firstKnown or clause:match("{(%w+)}")
					end
				end
			end
			if #kept > 0 then lines[#lines + 1] = cmd .. " " .. (table.concat(kept, ";"):gsub("^%s+", "")) end
		elseif cmd == "/castsequence" then
			local opts, list = rest:match("^(reset=%S+%s+)(.*)$")
			if not opts then opts, list = "", rest end
			local kept = {}
			for entry in (list .. ","):gmatch("([^,]*),") do
				local ok, any = check(entry)
				if ok and any then kept[#kept + 1] = (entry:gsub("^%s+", "")) end
			end
			if #kept > 0 then
				castable = true
				firstKnown = firstKnown or kept[1]:match("{(%w+)}")
				lines[#lines + 1] = #kept == 1 and ("/cast " .. kept[1]) or ("/castsequence " .. opts .. table.concat(kept, ", "))
			end
		else
			lines[#lines + 1] = line
		end
	end
	for i, line in ipairs(lines) do
		local tok = line:match("^#showtooltip%s+{(%w+)}")
		if tok then
			local _, known = resolve(tok)
			if not known then lines[i] = firstKnown and ("#showtooltip {" .. firstKnown .. "}") or "#showtooltip" end
		end
	end
	return table.concat(lines, "\n"), missing, castable
end

local function macroIndex(name)
	return GetMacroIndexByName and tonumber(ns.Safe(GetMacroIndexByName, name)) or 0
end

local function rotationMacros(out)
	local rot = Guides:GetRotation()
	if not rot then return end
	local spells = ns.ROTATION_SPELLS[ns.PlayerClass()] or {}
	local function resolve(k)
		local def = spells[k]
		if not def then return nil, true end
		return Guides.RotSpellName(def), Guides.RotSpellKnown(def)
	end
	for _, m in ipairs(rot.macros or {}) do
		local template, missing, castable = Guides.AdaptMacro(m[4], resolve)
		local body = Guides.FillMacro(template)
		local main = spells[m[5]] or spells[template:match("{(%w+)}") or ""]
		local known = castable and (not m[5] or Guides.RotSpellKnown(spells[m[5]]))
		local macroName = "GA-" .. m[1]
		out[#out + 1] = {
			key = m[1], name = m[2], desc = m[3], body = body, icon = Guides.RotSpellIcon(main), known = known,
			missing = not known and (m[5] and spells[m[5]] and Guides.RotSpellName(spells[m[5]]) or missing[1]) or nil,
			later = known and #missing > 0 and table.concat(missing, ", ") or nil,
			macroName = macroName, exists = macroIndex(macroName) > 0,
			spellID = main and main.id, rotation = true, tooLong = #body > MAX_MACRO,
		}
	end
end

---------------------------------------------------------------------------
-- Macros
---------------------------------------------------------------------------
-- Lista de macros disponibles para tu clase en esta versión:
-- { key, name, desc, body, icon, known, missing = nombre del hechizo que falta, macroName, exists }
function Guides:GetMacros()
	local classFile = ns.PlayerClass()
	local defs = ns.MACROS and ns.MACROS[classFile] or {}
	local en = (ns.lang == "en")
	local out = {}
	-- Primero, las de la rotación de tu especialización
	rotationMacros(out)
	local taken = {}
	for _, m in ipairs(out) do taken[m.key] = true end
	for _, def in ipairs(defs) do
		local only = def[8]
		if not taken[def[1]] and (not only or only[ns.FLAVOR]) then
			local names, ok = {}, true
			for i, id in ipairs(def[2]) do
				names[i] = spellName(id)
				if not names[i] then ok = false break end
			end
			if ok then
				-- %1, %2... son los hechizos; lo que aún no conoces se quita (p. ej. Zurrar a nivel bajo)
				local ids = def[2]
				local template, missing, castable = Guides.AdaptMacro((string.gsub(def[3], "%%(%d)", "{%1}")), function(k)
					local i = tonumber(k)
					return names[i], i ~= nil and ids[i] ~= nil and spellKnown(ids[i])
				end)
				local body = template:gsub("{(%d)}", function(n) return names[tonumber(n)] or "" end)
				local firstID = ids[tonumber(template:match("{(%d)}") or "") or 1] or ids[1]
				local macroName = "GA-" .. def[1]
				out[#out + 1] = {
					key = def[1], name = en and def[6] or def[4], desc = en and def[7] or def[5], body = body,
					icon = API.GetSpellTexture(firstID), known = castable, missing = not castable and missing[1] or nil,
					later = castable and #missing > 0 and table.concat(missing, ", ") or nil,
					macroName = macroName, exists = macroIndex(macroName) > 0, spellID = firstID, tooLong = #body > MAX_MACRO,
				}
			end
		end
	end
	-- Las de tu rotación arriba; dentro de cada grupo, las que puedes usar ya
	for i, m in ipairs(out) do m.order = i end
	table.sort(out, function(a, b)
		if (a.rotation or false) ~= (b.rotation or false) then return a.rotation and true or false end
		if a.known ~= b.known then return a.known end
		return a.order < b.order
	end)
	return out
end

local function remember(m)
	if not ns.charDB then return end
	ns.charDB.macroBodies = ns.charDB.macroBodies or {}
	ns.charDB.macroBodies[m.macroName] = m.body
end

-- Crea (o actualiza) la macro como macro de personaje. Devuelve ok, motivo.
-- No se coge con el ratón (PickupMacro): poner algo en el cursor desde un addon dispara la rejilla de
-- las barras de acción en código del addon y el juego acaba bloqueando las barras en combate.
function Guides:CreateMacro(m)
	if API.InCombat() then return false, "combat" end
	if m.tooLong then return false, "long" end
	if not (CreateMacro and GetNumMacros) then return false, "error" end
	local idx = macroIndex(m.macroName)
	local ok, why
	if idx > 0 and EditMacro then
		ok = pcall(EditMacro, idx, m.macroName, nil, m.body)
		why = ok and "updated" or "error"
	else
		local _, numChar = ns.Safe(GetNumMacros)
		if (tonumber(numChar) or 0) >= (MAX_CHARACTER_MACROS or 18) then return false, "full" end
		ok = pcall(CreateMacro, m.macroName, "INV_MISC_QUESTIONMARK", m.body, true)
		why = ok and "created" or "error"
	end
	if ok then
		remember(m)
	end
	return ok, why
end

local function norm(body) return (tostring(body or ""):gsub("\r", ""):gsub("%s+$", "")) end

-- Las macros GA- que creaste y no has tocado se rehacen al aprender hechizos o talentos nuevos
-- (p. ej. Embate con escudo entra en el botón principal del tanque en cuanto lo aprendes).
function Guides:SyncMacros()
	if API.InCombat() or (ns.db and ns.db.macroAutoUpdate == false) then return 0 end
	if not (EditMacro and GetMacroBody and ns.charDB and ns.charDB.macroBodies) then return 0 end
	local store, n = ns.charDB.macroBodies, 0
	for _, m in ipairs(self:GetMacros()) do
		local mine = store[m.macroName]
		if m.exists and mine and m.known and not m.tooLong and norm(mine) ~= norm(m.body) then
			local idx = macroIndex(m.macroName)
			local cur = idx > 0 and ns.Safe(GetMacroBody, idx)
			if cur and norm(cur) == norm(mine) and pcall(EditMacro, idx, m.macroName, nil, m.body) then
				store[m.macroName] = m.body
				n = n + 1
				ns.Print(string.format(ns.L.MACRO_AUTO, m.macroName))
			end
		end
	end
	return n
end

local syncPending
local function scheduleSync()
	if syncPending then return end
	syncPending = true
	API.After(3, function()
		syncPending = false
		if API.InCombat() then return end
		ns.Safe(Guides.SyncMacros, Guides)
	end)
end
for _, ev in ipairs({ "SPELLS_CHANGED", "LEARNED_SPELL_IN_TAB", "LEARNED_SPELL_IN_SKILL_LINE", "PLAYER_LEVEL_UP",
	"CHARACTER_POINTS_CHANGED", "TRAIT_CONFIG_UPDATED", "PLAYER_TALENT_UPDATE" }) do
	ns:RegisterEvent(ev, scheduleSync)
end

---------------------------------------------------------------------------
-- Profesiones
---------------------------------------------------------------------------
local skillToKey, nameToKey
local function buildMaps()
	skillToKey, nameToKey = {}, {}
	for key, p in pairs(ns.PROFESSIONS) do
		skillToKey[p.skill] = key
		nameToKey[string.lower(p.es)] = key
		nameToKey[string.lower(p.en)] = key
		local n = spellName(p.spell)
		if n then nameToKey[string.lower(n)] = key end
	end
	nameToKey["herb gathering"] = "HERBALISM"
end

function Guides.ProfName(key)
	local p = ns.PROFESSIONS[key]
	if not p then return key end
	if p.loc then return p.loc end
	-- Nombre del cliente: el de la habilidad que conoces o el del hechizo; si no, el del addon
	local known = Guides.mine and Guides.mine[key]
	p.loc = (known and known.name) or ((ns.lang == "en") and p.en or p.es)
	return p.loc
end

function Guides.ProfIcon(key)
	local p = ns.PROFESSIONS[key]
	if not p then return nil end
	local known = Guides.mine and Guides.mine[key]
	return (known and known.icon) or API.GetSpellTexture(p.spell) or "Interface\\Icons\\INV_Misc_QuestionMark"
end

-- Tus profesiones: { [clave] = { rank, max, name, icon } }
function Guides:MyProfessions()
	if not skillToKey then buildMaps() end
	local out = {}
	if GetProfessions and GetProfessionInfo then
		local list = { ns.Safe(GetProfessions) }
		for i = 1, 6 do
			local idx = list[i]
			if idx then
				local name, icon, rank, maxRank, _, _, skillLine = ns.Safe(GetProfessionInfo, idx)
				local key = skillToKey[skillLine] or (type(name) == "string" and nameToKey[string.lower(name)])
				if key then out[key] = { rank = tonumber(rank) or 0, max = tonumber(maxRank) or 0, name = name, icon = icon } end
			end
		end
	end
	if next(out) == nil and GetNumSkillLines and GetSkillLineInfo then
		for i = 1, tonumber(ns.Safe(GetNumSkillLines)) or 0 do
			local name, isHeader, _, rank, _, _, maxRank = ns.Safe(GetSkillLineInfo, i)
			local key = (not isHeader) and type(name) == "string" and nameToKey[string.lower(name)]
			if key then out[key] = { rank = tonumber(rank) or 0, max = tonumber(maxRank) or 0, name = name } end
		end
	end
	Guides.mine = out
	for _, p in pairs(ns.PROFESSIONS) do p.loc = nil end
	return out
end

local CLOTH = { MAGE = true, PRIEST = true, WARLOCK = true }
local PLATE = { WARRIOR = true, PALADIN = true, DEATHKNIGHT = true }

local function fits(who, classFile, ctx)
	if who == "ALL" then return true end
	if who == "CLOTH" then return CLOTH[classFile] end
	if who == "PLATE" then return PLATE[classFile] end
	if who == "LEATHER_MAIL" then return not CLOTH[classFile] and not PLATE[classFile] end
	if who == "LEVELING" then return ctx and not ctx.isMax end
	return false
end

--[[ Recomendaciones para tu personaje.
  Devuelve { picks = { { a, b, text, haveA, haveB } }, perks = { { key, text, have } }, secondary = {...}, tip } ]]
function Guides:Recommendations()
	local guide = ns.PROF_GUIDE and ns.PROF_GUIDE[ns.FLAVOR]
	if not guide then return nil end
	local en = (ns.lang == "en") and 2 or 1
	local mine = self:MyProfessions()
	local classFile = ns.PlayerClass()
	local ctx = ns:GetContext()
	local R = { picks = {}, perks = {}, secondary = {}, mine = mine }
	if guide.picks then
		for _, p in ipairs(guide.picks) do
			if fits(p[3], classFile, ctx) then
				R.picks[#R.picks + 1] = { a = p[1], b = p[2], text = p[3 + en], haveA = mine[p[1]] ~= nil, haveB = mine[p[2]] ~= nil, who = p[3] }
			end
		end
		-- Las específicas de tu clase delante de las generales
		table.sort(R.picks, function(x, y)
			local px = (x.who == "ALL" and 1 or 0)
			local py = (y.who == "ALL" and 1 or 0)
			if px ~= py then return px < py end
			return false
		end)
	end
	if guide.perks then
		local order = {}
		for key in pairs(guide.perks) do order[#order + 1] = key end
		table.sort(order, function(a, b)
			local ha, hb = mine[a] ~= nil, mine[b] ~= nil
			if ha ~= hb then return ha end
			return Guides.ProfName(a) < Guides.ProfName(b)
		end)
		for _, key in ipairs(order) do
			if ns.PROFESSIONS[key] and (key ~= "INSCRIPTION" or ns.AtLeast("WRATH")) and (key ~= "JEWELCRAFTING" or ns.AtLeast("TBC")) then
				R.perks[#R.perks + 1] = { key = key, text = guide.perks[key][en], have = mine[key] ~= nil }
			end
		end
	end
	for _, key in ipairs(guide.secondary or {}) do
		R.secondary[#R.secondary + 1] = { key = key, have = mine[key] ~= nil }
	end
	R.secText = guide.secText and guide.secText[en]
	R.tip = guide.tip and guide.tip[en]
	return R
end
