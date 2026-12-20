-- GearAdvisor - Core/Core.lua
-- Inicialización, variables guardadas, eventos, comandos y pesos importados.
local ADDON_NAME, TS = ...; local ns = TS.GA
local API = ns.API

local DEFAULTS = {
	tooltip = true,
	tooltipCard = true, -- tarjeta visual pegada al tooltip (false = líneas dentro del tooltip)
	tooltipSource = true, -- "Cae de: jefe" en el tooltip
	lootAlerts = true, -- aviso cuando cae una mejora o un objeto de tu lista de deseos
	bagArrows = true, -- Allegro: flecha de mejora en bolsas, vendedor y botín
	auctionPanel = true, -- panel con los resultados de la subasta ordenados de mejor a peor
	gemAdvice = true, -- Allegro: qué gemas poner (TBC a MoP)
	talentAdvice = true, -- Allegro: aviso del siguiente talento recomendado al subir de nivel
	talentPlan = "AUTO", -- "AUTO" (subida y mazmorras) o "RAID" (banda al nivel máximo)
	macroAutoUpdate = true, -- las macros GA- que no has tocado se completan al aprender hechizos nuevos
	inspectTooltip = true, -- puntuación, nivel de objeto y especialización al pasar el ratón por jugadores
	charFrame = true, -- puntuación, nivel de objeto y nota en la hoja de personaje y de inspección
	itemScore = true, -- puntuación del objeto en la tarjeta del tooltip
	allSpecs = true, -- una fila por especialización de tu clase en el tooltip, siempre visible
	otherSpecs = true,
	otherSpecsShift = true, -- otras especializaciones solo con Mayús (tooltip más limpio)
	lootMine = false,
	minimap = true,
	minimapAngle = 220,
	useCustom = true,
	sidegradeThreshold = 1,
	lang = nil, -- nil = automático (2.0.0: el de la suite; sin él, inglés salvo cliente en español)
	customWeights = {},
	lastTab = "GEAR",
}
local CHAR_DEFAULTS = { specOverride = "AUTO", roleOverride = "AUTO" }
-- Lo que GearAdvisor guarda además de las opciones con valor por defecto (idioma elegido, botín visto,
-- calibración, posiciones...)
local DATA_KEYS = { lang = true, enc = true, calib = true, seen = true, npcNames = true, rewardCache = true,
	rewards = true, framePos = true, alertPos = true, ts340 = true }

local function applyDefaults(db, defaults)
	for k, v in pairs(defaults) do
		if db[k] == nil then db[k] = ns.CopyTable(v) end
	end
end

---------------------------------------------------------------------------
-- Pesos personalizados: cadenas "( Nombre: v1: "Escala": Fuerza=1.2, ... )" (las que exportan
-- las webs de simulación) o una lista "Estadística=valor"
---------------------------------------------------------------------------
local STAT_KEYS = {
	strength = "STR", agility = "AGI", intellect = "INT", stamina = "STA", spirit = "SPI",
	critrating = "CRIT", hasterating = "HASTE", masteryrating = "MASTERY", versatility = "VERS",
	hitrating = "HIT", expertiserating = "EXP", armorpenetration = "ARP", armorpenetrationrating = "ARP",
	spellpower = "SP", ap = "AP", attackpower = "AP", rap = "RAP", feralap = "FERALAP", mp5 = "MP5", hp5 = "HP5",
	dodgerating = "DODGE", parryrating = "PARRY", blockrating = "BLOCK", blockvalue = "BLOCKVALUE",
	defenserating = "DEF", defense = "DEF", resiliencerating = "RES", spellpenetration = "SPELLPEN",
	spellhitrating = "SPELLHIT", spellcritrating = "SPELLCRIT", spellhasterating = "SPELLHASTE",
	healing = "HEAL", spelldamage = "SPELLDMG", firespelldamage = "FIRE", shadowspelldamage = "SHADOW",
	frostspelldamage = "FROST", arcanespelldamage = "ARCANE", naturespelldamage = "NATURE", holyspelldamage = "HOLY",
	avoidance = "AVOID", leech = "LEECH", movementspeed = "MOVESPEED", indestructible = "INDESTRUCTIBLE",
	armor = "ARMOR", bonusarmor = "BONUSARMOR", dps = "DPS", meleedps = "DPS", mainhanddps = "DPS",
	onehanddps = "DPS", twohanddps = "DPS", rangeddps = "RDPS",
	prismaticsocket = "SOCKET", redsocket = "SOCKET", yellowsocket = "SOCKET", bluesocket = "SOCKET",
	hit = "HITPCT", crit = "CRITPCT", spellhit = "SPELLHITPCT", spellcrit = "SPELLCRITPCT",
	dodge = "DODGEPCT", parry = "PARRYPCT", block = "BLOCKPCT", expertise = "EXP", haste = "HASTE",
	weaponskill = "WEAPONSKILL",
}
local EXPORT_NAMES = {
	STR = "Strength", AGI = "Agility", INT = "Intellect", STA = "Stamina", SPI = "Spirit",
	CRIT = "CritRating", HASTE = "HasteRating", MASTERY = "MasteryRating", VERS = "Versatility",
	HIT = "HitRating", EXP = "ExpertiseRating", ARP = "ArmorPenetration", SP = "SpellPower", AP = "Ap",
	RAP = "Rap", FERALAP = "FeralAp", MP5 = "Mp5", HP5 = "Hp5", DODGE = "DodgeRating", PARRY = "ParryRating",
	BLOCK = "BlockRating", BLOCKVALUE = "BlockValue", DEF = "DefenseRating", RES = "ResilienceRating",
	SPELLPEN = "SpellPenetration", SPELLHIT = "SpellHitRating", SPELLCRIT = "SpellCritRating",
	SPELLHASTE = "SpellHasteRating", HEAL = "Healing", SPELLDMG = "SpellDamage", FIRE = "FireSpellDamage",
	SHADOW = "ShadowSpellDamage", FROST = "FrostSpellDamage", ARCANE = "ArcaneSpellDamage",
	NATURE = "NatureSpellDamage", HOLY = "HolySpellDamage", AVOID = "Avoidance", LEECH = "Leech",
	MOVESPEED = "MovementSpeed", INDESTRUCTIBLE = "Indestructible", ARMOR = "Armor", BONUSARMOR = "BonusArmor",
	DPS = "Dps", RDPS = "RangedDps", SOCKET = "PrismaticSocket", HITPCT = "Hit", CRITPCT = "Crit",
	SPELLHITPCT = "SpellHit", SPELLCRITPCT = "SpellCrit", DODGEPCT = "Dodge", PARRYPCT = "Parry", BLOCKPCT = "Block",
	EXPPCT = "ExpertisePct", HASTEPCT = "HastePct", WEAPONSKILL = "WeaponSkill",
}

function ns:ParseWeightString(str)
	if type(str) ~= "string" then return nil end
	local weights, count = {}, 0
	for key, value in string.gmatch(str, "([%a][%w_]*)%s*=%s*(%-?[%d]*%.?[%d]+)") do
		local num = tonumber(value)
		if num then
			local upper = string.upper(key)
			local stat = (ns.STAT_NAMES.es[upper] and upper) or STAT_KEYS[string.lower(key)]
			if upper == "EXPERTISEPCT" then stat = "EXPPCT" elseif upper == "HASTEPCT" then stat = "HASTEPCT" end
			if stat == "EXP" and ns.IsVanillaLike() then stat = "EXPPCT" end
			if stat == "HASTE" and ns.IsVanillaLike() then stat = "HASTEPCT" end
			if stat then
				weights[stat] = (weights[stat] or 0) + num
				count = count + 1
			end
		end
	end
	if count == 0 then return nil end
	return weights, count
end

function ns:ImportWeights(str, specKey)
	local weights, count = ns:ParseWeightString(str)
	if not weights or not specKey then return false end
	ns.db.customWeights[ns.FLAVOR] = ns.db.customWeights[ns.FLAVOR] or {}
	ns.db.customWeights[ns.FLAVOR][specKey] = weights
	ns:InvalidateContext()
	return true, count
end

function ns:ClearCustomWeights(specKey)
	if ns.db.customWeights[ns.FLAVOR] then ns.db.customWeights[ns.FLAVOR][specKey] = nil end
	ns:InvalidateContext()
end

function ns:ExportWeights(specKey)
	local ctx = ns:GetContext(specKey, ns.API.GetMaxLevel())
	if not ctx then return "" end
	local def = ctx.def
	local parts = {}
	local keys = {}
	for stat in pairs(ctx.weights) do keys[#keys + 1] = stat end
	table.sort(keys)
	for _, stat in ipairs(keys) do
		local name = EXPORT_NAMES[stat] or stat
		parts[#parts + 1] = name .. "=" .. string.format("%.3f", ctx.weights[stat])
	end
	local className = string.lower(def.class):gsub("^%l", string.upper)
	return string.format('( Allegro: v1: "%s": Class=%s, Spec=%s, %s )', def.en, className, def.en, table.concat(parts, ", "))
end

---------------------------------------------------------------------------
-- Idioma
---------------------------------------------------------------------------
function ns:ApplyLanguage()
	local lang = ns.db and ns.db.lang
	if not lang then
		-- 2.0.0: el idioma de la suite (inglés de base; español con el juego en español)
		lang = (TS.db and TS.db.suite and TS.db.suite.lang) or TS.DefaultLanguage()
	end
	ns.lang = lang
	ns.L = ns.LOCALES[lang] or ns.LOCALES.es
end

---------------------------------------------------------------------------
-- Resumen en el chat
---------------------------------------------------------------------------
function ns:PrintGrade()
	local L = ns.L
	local grade = ns:ComputeGrade()
	if not grade then ns.Print(L.NO_DATA) return end
	local ctx = grade.ctx
	ns.Print(string.format("%s: |c%s%s|r  %s/10 (%s) · %s %s · %s %s",
		L.GRADE, grade.letterColor, grade.letter, string.gsub(ns.Fmt(grade.nota, 1), "%.", ","), grade.notaLabel,
		ns.SpecDisplayName(ctx.specKey), ctx.level, L.ILVL_SHORT, ns.Fmt(grade.avgIlvl or 0, 1)))
	for _, p in ipairs(grade.parts) do
		ns.Print(string.format("  %s: %s/%d", p.label, ns.Fmt(p.value, 1), p.max))
	end
	for i, t in ipairs(grade.tips) do
		if i > 6 then break end
		ns.Print("  - " .. t)
	end
	ns.Print(L.PRIORITY .. ": " .. ns:PriorityString(ctx, 6))
end

---------------------------------------------------------------------------
-- Comandos
---------------------------------------------------------------------------
local function slash(msg)
	local L = ns.L
	msg = msg or ""
	local cmd, rest = string.match(msg, "^%s*(%S*)%s*(.-)%s*$")
	cmd = string.lower(cmd or "")
	if cmd == "" then
		ns.UI:Toggle()
	elseif cmd == "nota" or cmd == "grade" then
		ns:PrintGrade()
	elseif cmd == "equipo" or cmd == "gear" or cmd == "build" or cmd == "mejoras" or cmd == "upgrades" then
		ns.UI:Toggle("GEAR")
	elseif cmd == "jefes" or cmd == "bosses" or cmd == "botin" or cmd == "loot" then
		ns.UI:Toggle("BOSSES")
	elseif cmd == "ilvl" or cmd == "nivel" or cmd == "niveles" then
		ns:ItemLevelReport()
	elseif cmd == "puntos" or cmd == "puntuacion" or cmd == "score" then
		local value, ilvl, _, quality = ns.Score.Unit("player")
		ns.Print(L.SCORE .. " " .. ns.Score.Text(value, quality) .. " · iLvl " .. ns.Fmt(ilvl, 1))
	elseif cmd == "plan" then
		ns.UI:Create()
		ns.UI.pendingPlanSlot = 0
		ns.UI.frame:Show()
		ns.UI:SelectTab("BOSSES")
	elseif cmd == "deseo" or cmd == "wish" or cmd == "deseos" then
		local id = tonumber(string.match(rest or "", "item:(%d+)") or string.match(rest or "", "^(%d+)$"))
		if id then
			local added = ns.Plan:ToggleWish(id)
			local link = string.match(rest, "(|c.-|r)") or ("item:" .. id)
			ns.Print(string.format(added and L.WISH_ADDED or L.WISH_REMOVED, link))
		else
			ns.UI:Create()
			ns.UI.frame:Show()
			ns.UI:SelectTab("BOSSES")
			local page = ns.UI.pages.BOSSES
			if page then page.special = "WISH" end
			ns.UI:Refresh()
		end
	elseif cmd == "macros" then
		ns.UI:Toggle("MACROS")
	elseif cmd == "profesiones" or cmd == "profs" or cmd == "professions" then
		ns.UI:Toggle("PROFS")
	elseif cmd == "opciones" or cmd == "options" or cmd == "config" then
		ns.UI:Toggle("OPTIONS")
	elseif cmd == "spec" or cmd == "especializacion" then
		local specs = ns:GetClassSpecs()
		local n = tonumber(rest)
		if string.lower(rest) == "auto" then
			ns.charDB.specOverride = "AUTO"
		elseif n and specs[n] then
			ns.charDB.specOverride = specs[n]
		else
			for i, k in ipairs(specs) do ns.Print(i .. ") " .. ns.SpecDisplayName(k)) end
			ns.Print(L.HELP_SPEC)
			return
		end
		ns:InvalidateContext()
		ns.Print(L.SPEC .. ": " .. ns.SpecDisplayName((ns:DetectSpec())))
	elseif cmd == "rol" or cmd == "role" then
		local map = { tanque = "TANK", tank = "TANK", dps = "DAMAGER", auto = "AUTO" }
		local r = map[string.lower(rest)]
		if r then
			ns.charDB.roleOverride = r
			ns:InvalidateContext()
			ns.Print(L.OPT_ROLE .. ": " .. (L["ROLE_" .. r] or r))
		else
			ns.Print(L.HELP_ROLE)
		end
	elseif cmd == "idioma" or cmd == "lang" then
		local l = string.lower(rest)
		if l == "es" or l == "en" then
			ns.db.lang = l
			ns:ApplyLanguage()
			ns.Print(ns.L.RELOAD_HINT)
		end
	elseif cmd == "importar" or cmd == "import" then
		local spec = ns:DetectSpec()
		local ok, count = ns:ImportWeights(rest, spec)
		ns.Print(ok and string.format(L.IMPORT_OK, count, ns.SpecDisplayName(spec)) or L.IMPORT_FAIL)
	elseif cmd == "comparar" or cmd == "compare" then
		local link = string.match(rest, "(|c.-|r)") or rest
		-- Allegro: sin objeto abre la ventana de comparar; con objeto, además lo pone en ella
		if ns.Upgrades then ns.Upgrades:Open(link ~= "" and link or nil) end
		if link == "" then return end
		local res = ns:CompareItem(link)
		local v = ns.Verdict(res)
		if v then
			ns.Print(link .. ": " .. (v == "EMPTY" and L.TT_EMPTY_SLOT or (L["TT_" .. ({ UP = "UPGRADE", DOWN = "DOWNGRADE", SIDE = "SIDEGRADE", EQUIPPED = "EQUIPPED" })[v]] .. " " .. ns.Fmt(res.pct or 0, 1) .. "%")))
		else
			ns.Print(L.TT_LOADING)
		end
	elseif cmd == "talentos" or cmd == "talents" or cmd == "talento" then
		local arg = string.lower(rest or "")
		if arg == "banda" or arg == "raid" then
			ns.db.talentPlan = "RAID"
			ns.Print(L.TAL_SET_RAID)
		elseif arg == "subida" or arg == "leveling" or arg == "mazmorras" or arg == "auto" then
			ns.db.talentPlan = "AUTO"
			ns.Print(L.TAL_SET_AUTO)
		end
		if arg == "diag" or arg == "diagnostico" or arg == "diagnóstico" then ns.Talents:Diag() return end
		if arg == "chat" or not (ns.TalentsUI and ns.TalentsUI:Open()) then ns.Talents:Report() end
	elseif cmd == "candidato" or cmd == "candidatos" or cmd == "candidate" then
		local link = string.match(rest, "(|c.-|r)")
		if link then ns.Upgrades:Open(link) elseif ns.Candidates then ns.Candidates:AddHovered() end
	elseif cmd == "calibrar" or cmd == "calibrate" then
		if not ns.HasJournal() then
			ns.Print(L.JOURNAL_UNSUPPORTED)
		elseif not ns:RunCalibration(function(c)
			if c then ns.Print(string.format(L.CALIB_DONE, c.floor, c.top)) else ns.Print(L.CALIB_FAIL) end
		end) then
			ns.Print(L.CALIB_FAIL)
		end
	elseif cmd == "reset" then
		ns.db = TS:ResetModuleDB("ga")
		applyDefaults(ns.db, DEFAULTS)
		ns:InvalidateContext()
		ns.Print(L.RESET_DONE)
	elseif cmd == "debug" then
		ns.debug = not ns.debug
		ns.Print("debug: " .. tostring(ns.debug) .. " · TOC " .. ns.TOC .. " · " .. ns.FLAVOR)
	else
		for _, line in ipairs(L.HELP) do ns.Print(line) end
	end
end

---------------------------------------------------------------------------
-- Eventos
---------------------------------------------------------------------------
local refreshPending = false
function ns:ScheduleRefresh(delay)
	if refreshPending then return end
	refreshPending = true
	API.After(delay or 0.4, function()
		refreshPending = false
		if ns.UI and ns.UI.frame and ns.UI.frame:IsShown() then ns.UI:Refresh() end
	end)
end

-- Allegro: las variables guardadas viven en AllegroDB.ga y AllegroCharDB.ga
-- (se copian de GearAdvisorDB/GearAdvisorCharDB la primera vez, si el addon suelto estaba activo)
local function loadDB()
	local db, charDB = TS:ModuleDB("ga")
	-- 3.4: puntuación de equipo propia y solo pesos tuyos o de GearAdvisor. Se quitan las opciones que
	-- ya no existen; si alguna guardaba qué pesos se copiaron solos ({ ["VERSIÓN:ESPEC"] = "..." }),
	-- esos pesos también se quitan (vuelven los de GearAdvisor).
	if not db.ts340 then
		db.ts340 = true
		local old = {}
		for k in pairs(db) do
			if DEFAULTS[k] == nil and not DATA_KEYS[k] then old[#old + 1] = k end
		end
		for _, k in ipairs(old) do
			local v = db[k]
			if type(v) == "table" and type(db.customWeights) == "table" then
				for key, tag in pairs(v) do
					if type(key) == "string" and type(tag) == "string" then
						local flavor, spec = key:match("^(%u+):(.+)$")
						local byFlavor = flavor and db.customWeights[flavor]
						if type(byFlavor) == "table" then byFlavor[spec] = nil end
					end
				end
			end
			db[k] = nil
		end
	end
	applyDefaults(db, DEFAULTS)
	applyDefaults(charDB, CHAR_DEFAULTS)
	ns.db, ns.charDB = db, charDB
	ns:ApplyLanguage()
end

ns:RegisterEvent("ADDON_LOADED", function(_, name)
	if name ~= ADDON_NAME then return end
	loadDB()
end)

ns:RegisterEvent("PLAYER_LOGIN", function()
	if not ns.db then loadDB() end
	ns:SetupTooltips()
	ns:SetupUnitTooltips()
	ns:RegisterOptionsPanel()
	ns:InvalidateContext()
	if ns.FLAVOR_APPROX then ns.Print(ns.L.APPROX_FLAVOR) end
	-- Calibración automática de niveles de objeto con el Diario de encuentros (una vez cada 3 días
	-- o al cambiar de temporada), fuera de combate y sin tocar el diario si está abierto.
	if ns.HasJournal() then
		API.After(20, function()
			if API.InCombat() then return end
			local c = ns.db.calib and ns.db.calib[ns.FLAVOR]
			local now = time and time() or 0
			local season = C_MythicPlus and C_MythicPlus.GetCurrentSeason and ns.Safe(C_MythicPlus.GetCurrentSeason)
			local stale = not c or (now - (c.date or 0)) > 3 * 86400 or (season and season > 0 and c.season ~= season)
			if stale then ns.Safe(ns.RunCalibration, ns) end
			-- Índice "de qué jefe cae" del botín de la temporada (para el tooltip)
			API.After(5, function()
				if not API.InCombat() and ns.Loot then ns.Safe(ns.Loot.BuildJournalIndex, ns.Loot) end
			end)
		end)
	end
end)

ns:On("CALIBRATED", function()
	ns:ScheduleRefresh(0.5)
end)

local function invalidate()
	if ns.InvalidateEquipped then ns:InvalidateEquipped() end
	ns:InvalidateContext()
	ns:ScheduleRefresh()
end

for _, ev in ipairs({
	"PLAYER_ENTERING_WORLD", "PLAYER_EQUIPMENT_CHANGED", "PLAYER_LEVEL_UP", "PLAYER_SPECIALIZATION_CHANGED",
	"ACTIVE_TALENT_GROUP_CHANGED", "CHARACTER_POINTS_CHANGED", "PLAYER_TALENT_UPDATE", "TRAIT_CONFIG_UPDATED",
	"COMBAT_RATING_UPDATE", "SOCKET_INFO_UPDATE",
}) do
	ns:RegisterEvent(ev, invalidate)
end

-- Al subir de nivel o aprender habilidades (p. ej. Placas a nivel 40) cambian los
-- requisitos en rojo y el nivel de las reliquias: se vuelve a leer cada objeto.
for _, ev in ipairs({ "PLAYER_LEVEL_UP", "SKILL_LINES_CHANGED", "LEARNED_SPELL_IN_SKILL_LINE" }) do
	ns:RegisterEvent(ev, function()
		ns:ClearItemCache()
		invalidate()
	end)
end

ns:RegisterEvent("UPDATE_SHAPESHIFT_FORM", function()
	if ns.PlayerClass() == "DRUID" and not ns.AtLeast("MISTS") then invalidate() end
end)

ns:RegisterEvent("UNIT_INVENTORY_CHANGED", function(_, unit)
	if unit == "player" then invalidate() end
end)

ns:RegisterEvent("GET_ITEM_INFO_RECEIVED", function()
	ns:ScheduleRefresh(0.8)
end)

ns:On("WISHLIST_CHANGED", function() ns:ScheduleRefresh(0.2) end)

-- Refrescos de la ventana según la pestaña abierta
local TAB_EVENTS = {
	BAG_UPDATE_DELAYED = "GEAR", UPDATE_INVENTORY_DURABILITY = "GEAR", EJ_LOOT_DATA_RECIEVED = "BOSSES", UPDATE_MACROS = "MACROS",
	SKILL_LINES_CHANGED = "PROFS", TRADE_SKILL_LIST_UPDATE = "PROFS",
}
for ev, tab in pairs(TAB_EVENTS) do
	ns:RegisterEvent(ev, function()
		if ns.UI and ns.UI.tab == tab then ns:ScheduleRefresh(0.5) end
	end)
end

-- Allegro: si el addon suelto GearAdvisor también está cargado, /ga sigue siendo suyo
local standaloneSlash = SlashCmdList["GEARADVISOR"]
SLASH_GEARADVISOR1 = "/ga"
SLASH_GEARADVISOR2 = "/gearadvisor"
SLASH_GEARADVISOR3 = "/asesor"
SlashCmdList["GEARADVISOR"] = function(msg)
	if not TS:IsActive("GA") then
		if standaloneSlash then return standaloneSlash(msg) end
		return TS:ModuleOffMessage("GA")
	end
	slash(msg)
end
ns.Slash = slash
