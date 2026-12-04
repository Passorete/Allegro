-- GearAdvisor - Data/Stats.lua
-- Definición de estadísticas internas, nombres para mostrar, mapeo de las claves
-- de GetItemStats() (API oficial de Blizzard) y patrones de lectura de tooltips
-- para Classic Era / TBC (donde muchos bonos son líneas "Equipar:").
local _, TS = ...; local ns = TS.GA

-- Orden de presentación de estadísticas
ns.STAT_ORDER = {
	"STR", "AGI", "INT", "STA", "SPI",
	"CRIT", "HASTE", "MASTERY", "VERS",
	"HIT", "SPELLHIT", "EXP", "ARP", "SPELLCRIT", "SPELLHASTE",
	"AP", "RAP", "FERALAP", "SP", "HEAL", "SPELLDMG",
	"FIRE", "FROST", "SHADOW", "ARCANE", "NATURE", "HOLY",
	"MP5", "HP5", "DEF", "DODGE", "PARRY", "BLOCK", "BLOCKVALUE",
	"RES", "PVPPOWER", "SPELLPEN", "ARMOR", "BONUSARMOR",
	"FIRERES", "FROSTRES", "NATURERES", "SHADOWRES", "ARCANERES", "HOLYRES",
	"DPS", "RDPS", "LEECH", "AVOID", "MOVESPEED", "INDESTRUCTIBLE", "SOCKET",
	"HITPCT", "CRITPCT", "SPELLHITPCT", "SPELLCRITPCT", "EXPPCT", "HASTEPCT", "DODGEPCT", "PARRYPCT", "BLOCKPCT", "WEAPONSKILL",
}

-- Estadísticas "secundarias" usadas para valorar la distribución de la build
ns.SECONDARY_STATS = {
	CRIT = true, HASTE = true, MASTERY = true, VERS = true, HIT = true, SPELLHIT = true,
	EXP = true, ARP = true, SPELLCRIT = true, SPELLHASTE = true, SPI = true, MP5 = true,
	DODGE = true, PARRY = true, BLOCK = true, DEF = true, HITPCT = true, CRITPCT = true,
	SPELLHITPCT = true, SPELLCRITPCT = true, EXPPCT = true, HASTEPCT = true, DODGEPCT = true, PARRYPCT = true, BLOCKPCT = true,
}

ns.PRIMARY_STATS = { STR = true, AGI = true, INT = true }

-- Coste aproximado de cada estadística en el "presupuesto" de un objeto
-- (para medir qué parte del objeto se desperdicia en estadísticas inútiles).
ns.BUDGET_COST = {
	STR = 1, AGI = 1, INT = 1, STA = 1, SPI = 1,
	CRIT = 1, HASTE = 1, MASTERY = 1, VERS = 1, HIT = 1, SPELLHIT = 1, EXP = 1, ARP = 1,
	SPELLCRIT = 1, SPELLHASTE = 1, DEF = 1, DODGE = 1, PARRY = 1, BLOCK = 1, RES = 1, PVPPOWER = 1,
	AP = .5, RAP = .4, FERALAP = .35, SP = .86, HEAL = .45, SPELLDMG = .7,
	FIRE = .7, FROST = .7, SHADOW = .7, ARCANE = .7, NATURE = .7, HOLY = .7,
	MP5 = 2.5, HP5 = 2.5, BLOCKVALUE = .65, SPELLPEN = .8,
	FIRERES = 1, FROSTRES = 1, NATURERES = 1, SHADOWRES = 1, ARCANERES = 1, HOLYRES = 1,
	HITPCT = 12, CRITPCT = 12, SPELLHITPCT = 10, SPELLCRITPCT = 12, EXPPCT = 10, HASTEPCT = 10,
	DODGEPCT = 12, PARRYPCT = 12, BLOCKPCT = 5, WEAPONSKILL = 2,
}


ns.STAT_NAMES = {
	es = {
		STR = "Fuerza", AGI = "Agilidad", INT = "Intelecto", STA = "Aguante", SPI = "Espíritu",
		CRIT = "Golpe crítico", HASTE = "Celeridad", MASTERY = "Maestría", VERS = "Versatilidad",
		HIT = "Índice de golpe", SPELLHIT = "Golpe con hechizos", EXP = "Pericia",
		ARP = "Penetración de armadura", SPELLCRIT = "Crítico con hechizos", SPELLHASTE = "Celeridad con hechizos",
		AP = "Poder de ataque", RAP = "Poder de ataque a distancia", FERALAP = "Poder de ataque feral",
		SP = "Poder con hechizos", HEAL = "Sanación", SPELLDMG = "Daño con hechizos",
		FIRE = "Daño de Fuego", FROST = "Daño de Escarcha", SHADOW = "Daño de Sombras",
		ARCANE = "Daño Arcano", NATURE = "Daño de Naturaleza", HOLY = "Daño Sagrado",
		MP5 = "Maná cada 5 s", HP5 = "Salud cada 5 s", DEF = "Defensa", DODGE = "Esquivar",
		PARRY = "Parada", BLOCK = "Bloqueo", BLOCKVALUE = "Valor de bloqueo", RES = "Temple",
		PVPPOWER = "Poder JcJ", SPELLPEN = "Penetración de hechizos", ARMOR = "Armadura",
		BONUSARMOR = "Armadura adicional", DPS = "DPS del arma", RDPS = "DPS a distancia",
		LEECH = "Restitución", AVOID = "Elusión", MOVESPEED = "Velocidad", INDESTRUCTIBLE = "Indestructible",
		SOCKET = "Ranura de gema", HITPCT = "Golpe %", CRITPCT = "Crítico %", SPELLHITPCT = "Golpe con hechizos %",
		SPELLCRITPCT = "Crítico con hechizos %", EXPPCT = "Pericia %", HASTEPCT = "Celeridad %", DODGEPCT = "Esquivar %", PARRYPCT = "Parada %",
		BLOCKPCT = "Bloqueo %", WEAPONSKILL = "Habilidad con armas",
		FIRERES = "Resistencia al Fuego", FROSTRES = "Resistencia a la Escarcha", NATURERES = "Resistencia a la Naturaleza",
		SHADOWRES = "Resistencia a las Sombras", ARCANERES = "Resistencia a lo Arcano", HOLYRES = "Resistencia a lo Sagrado",
	},
	en = {
		STR = "Strength", AGI = "Agility", INT = "Intellect", STA = "Stamina", SPI = "Spirit",
		CRIT = "Critical Strike", HASTE = "Haste", MASTERY = "Mastery", VERS = "Versatility",
		HIT = "Hit Rating", SPELLHIT = "Spell Hit", EXP = "Expertise",
		ARP = "Armor Penetration", SPELLCRIT = "Spell Crit", SPELLHASTE = "Spell Haste",
		AP = "Attack Power", RAP = "Ranged Attack Power", FERALAP = "Feral Attack Power",
		SP = "Spell Power", HEAL = "Healing", SPELLDMG = "Spell Damage",
		FIRE = "Fire Damage", FROST = "Frost Damage", SHADOW = "Shadow Damage",
		ARCANE = "Arcane Damage", NATURE = "Nature Damage", HOLY = "Holy Damage",
		MP5 = "Mana per 5 sec", HP5 = "Health per 5 sec", DEF = "Defense", DODGE = "Dodge",
		PARRY = "Parry", BLOCK = "Block", BLOCKVALUE = "Block Value", RES = "Resilience",
		PVPPOWER = "PvP Power", SPELLPEN = "Spell Penetration", ARMOR = "Armor",
		BONUSARMOR = "Bonus Armor", DPS = "Weapon DPS", RDPS = "Ranged DPS",
		LEECH = "Leech", AVOID = "Avoidance", MOVESPEED = "Speed", INDESTRUCTIBLE = "Indestructible",
		SOCKET = "Gem socket", HITPCT = "Hit %", CRITPCT = "Crit %", SPELLHITPCT = "Spell Hit %",
		SPELLCRITPCT = "Spell Crit %", EXPPCT = "Expertise %", HASTEPCT = "Haste %", DODGEPCT = "Dodge %", PARRYPCT = "Parry %",
		BLOCKPCT = "Block %", WEAPONSKILL = "Weapon Skill",
		FIRERES = "Fire Resistance", FROSTRES = "Frost Resistance", NATURERES = "Nature Resistance",
		SHADOWRES = "Shadow Resistance", ARCANERES = "Arcane Resistance", HOLYRES = "Holy Resistance",
	},
}

-- Nombres cortos para el tooltip (lo que suma / lo que resta)
ns.STAT_SHORT = {
	es = {
		STR = "Fuerza", AGI = "Agilidad", INT = "Intelecto", STA = "Aguante", SPI = "Espíritu",
		CRIT = "Crítico", HASTE = "Celeridad", MASTERY = "Maestría", VERS = "Versatilidad",
		HIT = "Golpe", SPELLHIT = "Golpe hech.", EXP = "Pericia", ARP = "Pen. armadura",
		SPELLCRIT = "Crít. hech.", SPELLHASTE = "Celer. hech.", AP = "P. ataque", RAP = "P. distancia",
		FERALAP = "P. feral", SP = "P. hechizos", HEAL = "Sanación", SPELLDMG = "Daño hech.",
		FIRE = "Fuego", FROST = "Escarcha", SHADOW = "Sombras", ARCANE = "Arcano", NATURE = "Naturaleza", HOLY = "Sagrado",
		MP5 = "Maná/5s", HP5 = "Salud/5s", DEF = "Defensa", DODGE = "Esquivar", PARRY = "Parada", BLOCK = "Bloqueo",
		BLOCKVALUE = "V. bloqueo", RES = "Temple", PVPPOWER = "Poder JcJ", SPELLPEN = "Pen. hech.",
		ARMOR = "Armadura", BONUSARMOR = "Armadura+", DPS = "DPS", RDPS = "DPS", LEECH = "Restitución",
		AVOID = "Elusión", MOVESPEED = "Velocidad", SOCKET = "Ranura", HITPCT = "Golpe", CRITPCT = "Crítico",
		SPELLHITPCT = "Golpe hech.", SPELLCRITPCT = "Crít. hech.", EXPPCT = "Pericia", HASTEPCT = "Celeridad",
		DODGEPCT = "Esquivar", PARRYPCT = "Parada", BLOCKPCT = "Bloqueo", WEAPONSKILL = "Hab. arma",
		FIRERES = "Res. Fuego", FROSTRES = "Res. Escarcha", NATURERES = "Res. Naturaleza", SHADOWRES = "Res. Sombras",
		ARCANERES = "Res. Arcano", HOLYRES = "Res. Sagrado",
	},
	en = {
		STR = "Str", AGI = "Agi", INT = "Int", STA = "Stam", SPI = "Spirit",
		CRIT = "Crit", HASTE = "Haste", MASTERY = "Mastery", VERS = "Vers",
		HIT = "Hit", SPELLHIT = "Spell hit", EXP = "Expertise", ARP = "ArPen",
		SPELLCRIT = "Spell crit", SPELLHASTE = "Spell haste", AP = "AP", RAP = "RAP",
		FERALAP = "Feral AP", SP = "SP", HEAL = "Healing", SPELLDMG = "Spell dmg",
		FIRE = "Fire", FROST = "Frost", SHADOW = "Shadow", ARCANE = "Arcane", NATURE = "Nature", HOLY = "Holy",
		MP5 = "MP5", HP5 = "HP5", DEF = "Defense", DODGE = "Dodge", PARRY = "Parry", BLOCK = "Block",
		BLOCKVALUE = "Block value", RES = "Resil", PVPPOWER = "PvP power", SPELLPEN = "Spell pen",
		ARMOR = "Armor", BONUSARMOR = "Bonus armor", DPS = "DPS", RDPS = "DPS", LEECH = "Leech",
		AVOID = "Avoidance", MOVESPEED = "Speed", SOCKET = "Socket", HITPCT = "Hit", CRITPCT = "Crit",
		SPELLHITPCT = "Spell hit", SPELLCRITPCT = "Spell crit", EXPPCT = "Expertise", HASTEPCT = "Haste",
		DODGEPCT = "Dodge", PARRYPCT = "Parry", BLOCKPCT = "Block", WEAPONSKILL = "Wpn skill",
		FIRERES = "Fire res", FROSTRES = "Frost res", NATURERES = "Nature res", SHADOWRES = "Shadow res",
		ARCANERES = "Arcane res", HOLYRES = "Holy res",
	},
}

function ns.StatShort(stat)
	local t = ns.STAT_SHORT[ns.lang or "es"] or ns.STAT_SHORT.es
	return t[stat] or ns.StatName(stat)
end

function ns.StatName(stat)
	local lang = ns.lang or "es"
	local t = ns.STAT_NAMES[lang] or ns.STAT_NAMES.es
	return t[stat] or ns.STAT_NAMES.es[stat] or stat
end

-- Claves devueltas por C_Item.GetItemStats / GetItemStats (API oficial)
ns.ITEM_MOD_MAP = {
	ITEM_MOD_STRENGTH_SHORT = "STR",
	ITEM_MOD_AGILITY_SHORT = "AGI",
	ITEM_MOD_INTELLECT_SHORT = "INT",
	ITEM_MOD_STAMINA_SHORT = "STA",
	ITEM_MOD_SPIRIT_SHORT = "SPI",
	ITEM_MOD_CRIT_RATING_SHORT = "CRIT",
	ITEM_MOD_CRIT_MELEE_RATING_SHORT = "CRIT",
	ITEM_MOD_CRIT_RANGED_RATING_SHORT = "CRIT",
	ITEM_MOD_CRIT_SPELL_RATING_SHORT = "SPELLCRIT",
	ITEM_MOD_HASTE_RATING_SHORT = "HASTE",
	ITEM_MOD_HASTE_MELEE_RATING_SHORT = "HASTE",
	ITEM_MOD_HASTE_RANGED_RATING_SHORT = "HASTE",
	ITEM_MOD_HASTE_SPELL_RATING_SHORT = "SPELLHASTE",
	ITEM_MOD_HIT_RATING_SHORT = "HIT",
	ITEM_MOD_HIT_MELEE_RATING_SHORT = "HIT",
	ITEM_MOD_HIT_RANGED_RATING_SHORT = "HIT",
	ITEM_MOD_HIT_SPELL_RATING_SHORT = "SPELLHIT",
	ITEM_MOD_MASTERY_RATING_SHORT = "MASTERY",
	ITEM_MOD_VERSATILITY = "VERS",
	ITEM_MOD_VERSATILITY_SHORT = "VERS",
	ITEM_MOD_EXPERTISE_RATING_SHORT = "EXP",
	ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT = "ARP",
	ITEM_MOD_ATTACK_POWER_SHORT = "AP",
	ITEM_MOD_MELEE_ATTACK_POWER_SHORT = "AP",
	ITEM_MOD_RANGED_ATTACK_POWER_SHORT = "RAP",
	ITEM_MOD_FERAL_ATTACK_POWER_SHORT = "FERALAP",
	ITEM_MOD_SPELL_POWER_SHORT = "SP",
	ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = "SPELLDMG",
	ITEM_MOD_SPELL_HEALING_DONE_SHORT = "HEAL",
	ITEM_MOD_SPELL_PENETRATION_SHORT = "SPELLPEN",
	ITEM_MOD_MANA_REGENERATION_SHORT = "MP5",
	ITEM_MOD_POWER_REGEN0_SHORT = "MP5",
	ITEM_MOD_HEALTH_REGEN_SHORT = "HP5",
	ITEM_MOD_HEALTH_REGENERATION_SHORT = "HP5",
	ITEM_MOD_DEFENSE_SKILL_RATING_SHORT = "DEF",
	ITEM_MOD_DODGE_RATING_SHORT = "DODGE",
	ITEM_MOD_PARRY_RATING_SHORT = "PARRY",
	ITEM_MOD_BLOCK_RATING_SHORT = "BLOCK",
	ITEM_MOD_BLOCK_VALUE_SHORT = "BLOCKVALUE",
	ITEM_MOD_RESILIENCE_RATING_SHORT = "RES",
	ITEM_MOD_PVP_POWER_SHORT = "PVPPOWER",
	ITEM_MOD_CR_LIFESTEAL_SHORT = "LEECH",
	ITEM_MOD_CR_AVOIDANCE_SHORT = "AVOID",
	ITEM_MOD_CR_SPEED_SHORT = "MOVESPEED",
	ITEM_MOD_CR_STURDINESS_SHORT = "INDESTRUCTIBLE",
	ITEM_MOD_EXTRA_ARMOR_SHORT = "BONUSARMOR",
	RESISTANCE0_NAME = "ARMOR",
	-- Resistencias (GetItemStats las da con el nombre de cada escuela, como la armadura)
	RESISTANCE1_NAME = "HOLYRES", RESISTANCE2_NAME = "FIRERES", RESISTANCE3_NAME = "NATURERES",
	RESISTANCE4_NAME = "FROSTRES", RESISTANCE5_NAME = "SHADOWRES", RESISTANCE6_NAME = "ARCANERES",
	ITEM_MOD_DAMAGE_PER_SECOND_SHORT = "DPS",
}

-- Convierte la tabla devuelta por GetItemStats a estadísticas internas.
-- Devuelve: stats, sockets
function ns.ConvertItemStats(raw)
	local stats, sockets = {}, 0
	if type(raw) ~= "table" then return stats, sockets end
	for key, value in pairs(raw) do
		if type(value) == "number" then
			local stat = ns.ITEM_MOD_MAP[key]
			if stat then
				stats[stat] = (stats[stat] or 0) + value
			elseif type(key) == "string" and string.find(key, "^EMPTY_SOCKET_") then
				sockets = sockets + value
			elseif type(key) == "string" and string.find(key, "^ITEM_MOD_") then
				-- Objetos de Retail con varias estadísticas principales ("Agilidad o Intelecto")
				local matched = false
				if string.find(key, "STRENGTH") then stats.STR = math.max(stats.STR or 0, value); matched = true end
				if string.find(key, "AGILITY") then stats.AGI = math.max(stats.AGI or 0, value); matched = true end
				if string.find(key, "INTELLECT") then stats.INT = math.max(stats.INT or 0, value); matched = true end
				if not matched and ns.debug then ns.unknownStatKeys = ns.unknownStatKeys or {}; ns.unknownStatKeys[key] = true end
			end
		end
	end
	return stats, sockets
end

---------------------------------------------------------------------------
-- Lectura de tooltips (solo Classic Era / TBC)
---------------------------------------------------------------------------

-- Convierte una cadena de formato de Blizzard ("%c%s Fuerza") en patrón Lua.
function ns.FormatToPattern(fmt)
	if type(fmt) ~= "string" or fmt == "" then return nil end
	local out = {}
	local i, n = 1, #fmt
	local captures = 0
	while i <= n do
		local ch = string.sub(fmt, i, i)
		if ch == "%" then
			local spec = string.match(fmt, "^%%(%d*%$?[%-%+ #0]*%d*%.?%d*[sdcfg%%])", i)
			if spec then
				local kind = string.sub(spec, -1)
				if kind == "%" then
					out[#out + 1] = "%%"
				elseif kind == "c" then
					out[#out + 1] = "[%+%-]?"
				else
					out[#out + 1] = "([%d%.,]+)"
					captures = captures + 1
				end
				i = i + 1 + #spec
			else
				out[#out + 1] = "%%"
				i = i + 1
			end
		elseif string.find(ch, "[%(%)%.%+%-%*%?%[%]%^%$]") then
			out[#out + 1] = "%" .. ch
			i = i + 1
		else
			out[#out + 1] = ch
			i = i + 1
		end
	end
	if captures == 0 then return nil end
	return "^" .. table.concat(out) .. "$"
end

-- Patrones construidos desde las cadenas globales localizadas del cliente.
-- white = líneas blancas (estadísticas base y sufijos), green = líneas "Equipar:"
local GLOBAL_STAT_STRINGS = {
	{ "ITEM_MOD_STRENGTH", "STR", "white" },
	{ "ITEM_MOD_AGILITY", "AGI", "white" },
	{ "ITEM_MOD_INTELLECT", "INT", "white" },
	{ "ITEM_MOD_STAMINA", "STA", "white" },
	{ "ITEM_MOD_SPIRIT", "SPI", "white" },
	{ "ITEM_MOD_HIT_RATING", "HIT", "any" },
	{ "ITEM_MOD_HIT_SPELL_RATING", "SPELLHIT", "any" },
	{ "ITEM_MOD_CRIT_RATING", "CRIT", "any" },
	{ "ITEM_MOD_CRIT_SPELL_RATING", "SPELLCRIT", "any" },
	{ "ITEM_MOD_HASTE_RATING", "HASTE", "any" },
	{ "ITEM_MOD_HASTE_SPELL_RATING", "SPELLHASTE", "any" },
	{ "ITEM_MOD_EXPERTISE_RATING", "EXP", "any" },
	{ "ITEM_MOD_DEFENSE_SKILL_RATING", "DEF", "any" },
	{ "ITEM_MOD_DODGE_RATING", "DODGE", "any" },
	{ "ITEM_MOD_PARRY_RATING", "PARRY", "any" },
	{ "ITEM_MOD_BLOCK_RATING", "BLOCK", "any" },
	{ "ITEM_MOD_BLOCK_VALUE", "BLOCKVALUE", "any" },
	{ "ITEM_MOD_RESILIENCE_RATING", "RES", "any" },
	{ "ITEM_MOD_ATTACK_POWER", "AP", "any" },
	{ "ITEM_MOD_RANGED_ATTACK_POWER", "RAP", "any" },
	{ "ITEM_MOD_FERAL_ATTACK_POWER", "FERALAP", "any" },
	{ "ITEM_MOD_SPELL_POWER", "SP", "any" },
	{ "ITEM_MOD_SPELL_DAMAGE_DONE", "SPELLDMG", "any" },
	{ "ITEM_MOD_SPELL_HEALING_DONE", "HEAL", "any" },
	{ "ITEM_MOD_MANA_REGENERATION", "MP5", "any" },
	{ "ITEM_MOD_SPELL_PENETRATION", "SPELLPEN", "any" },
	{ "ITEM_MOD_ARMOR_PENETRATION_RATING", "ARP", "any" },
}

local globalPatterns
function ns.GetGlobalStatPatterns()
	if globalPatterns then return globalPatterns end
	globalPatterns = {}
	for _, entry in ipairs(GLOBAL_STAT_STRINGS) do
		local fmt = _G[entry[1]]
		local pat = ns.FormatToPattern(fmt)
		if pat then
			globalPatterns[#globalPatterns + 1] = { pat = pat, stat = entry[2], where = entry[3] }
		end
	end
	return globalPatterns
end

-- Patrones en inglés para efectos "Equip:" (Classic Era / TBC). Se aplican
-- sobre el texto en minúsculas y sin el prefijo "Equip:". Orden: de más
-- específico a más genérico.
ns.EQUIP_PATTERNS_EN = {
	{ "increases healing done by up to (%d+) and damage done by up to (%d+)", { "HEAL", "SPELLDMG" } },
	{ "increases damage and healing done by magical spells and effects by up to (%d+)", { "SP" } },
	{ "increases healing done by spells and effects by up to (%d+)", { "HEAL" } },
	{ "increases healing done by up to (%d+)", { "HEAL" } },
	{ "increases damage done by fire spells and effects by up to (%d+)", { "FIRE" } },
	{ "increases damage done by frost spells and effects by up to (%d+)", { "FROST" } },
	{ "increases damage done by shadow spells and effects by up to (%d+)", { "SHADOW" } },
	{ "increases damage done by arcane spells and effects by up to (%d+)", { "ARCANE" } },
	{ "increases damage done by nature spells and effects by up to (%d+)", { "NATURE" } },
	{ "increases damage done by holy spells and effects by up to (%d+)", { "HOLY" } },
	{ "increases spell damage by up to (%d+)", { "SPELLDMG" } },
	{ "increases spell power by (%d+)", { "SP" } },
	{ "increases attack power by (%d+) in cat, bear, dire bear, and moonkin forms only", { "FERALAP" } },
	{ "%+(%d+) attack power in cat, bear, and dire bear forms only", { "FERALAP" } },
	{ "increases ranged attack power by (%d+)", { "RAP" } },
	{ "%+(%d+) ranged attack power", { "RAP" } },
	{ "increases attack power by (%d+)", { "AP" } },
	{ "%+(%d+) attack power", { "AP" } },
	{ "restores (%d+) mana per 5 sec", { "MP5" } },
	{ "restores (%d+) health per 5 sec", { "HP5" } },
	{ "improves your chance to hit with all spells and attacks by (%d+)%%", { "HITPCT" } },
	{ "improves your chance to get a critical strike with all spells and attacks by (%d+)%%", { "CRITPCT" } },
	{ "improves your chance to hit with spells by (%d+)%%", { "SPELLHITPCT" } },
	{ "improves your chance to get a critical strike with spells by (%d+)%%", { "SPELLCRITPCT" } },
	{ "improves your chance to hit by (%d+)%%", { "HITPCT" } },
	{ "improves your chance to get a critical strike by (%d+)%%", { "CRITPCT" } },
	{ "expertise by (%d+)%%", { "EXPPCT" } },
	{ "chance for your attacks to be dodged by (%d+)%%", { "EXPPCT" } },
	{ "increases your attack and casting speed by (%d+)%%", { "HASTEPCT" } },
	{ "increases your haste by (%d+)%%", { "HASTEPCT" } },
	{ "haste by (%d+)%%", { "HASTEPCT" } },
	{ "increases your chance to dodge an attack by (%d+)%%", { "DODGEPCT" } },
	{ "increases your chance to parry an attack by (%d+)%%", { "PARRYPCT" } },
	{ "increases your chance to block attacks with a shield by (%d+)%%", { "BLOCKPCT" } },
	{ "increases the block value of your shield by (%d+)", { "BLOCKVALUE" } },
	{ "increased defense %+(%d+)", { "DEF" } },
	{ "decreases the magical resistances of your spell targets by (%d+)", { "SPELLPEN" } },
	{ "spell penetration by (%d+)", { "SPELLPEN" } },
	{ "your attacks ignore (%d+) of your opponent's armor", { "ARP" } },
	{ "spell hit rating by (%d+)", { "SPELLHIT" } },
	{ "spell critical strike rating by (%d+)", { "SPELLCRIT" } },
	{ "spell critical rating by (%d+)", { "SPELLCRIT" } },
	{ "spell haste rating by (%d+)", { "SPELLHASTE" } },
	{ "armor penetration rating by (%d+)", { "ARP" } },
	{ "hit rating by (%d+)", { "HIT" } },
	{ "critical strike rating by (%d+)", { "CRIT" } },
	{ "haste rating by (%d+)", { "HASTE" } },
	{ "expertise rating by (%d+)", { "EXP" } },
	{ "defense rating by (%d+)", { "DEF" } },
	{ "dodge rating by (%d+)", { "DODGE" } },
	{ "parry rating by (%d+)", { "PARRY" } },
	{ "block rating by (%d+)", { "BLOCK" } },
	{ "resilience rating by (%d+)", { "RES" } },
	{ "increased %a+ %+(%d+)", { "WEAPONSKILL" } },
	{ "skill with [%a%s%-]+ by (%d+)", { "WEAPONSKILL" } },
}

-- Reglas por palabras clave para clientes en español (esES / esMX).
-- Cada regla: todas las palabras deben aparecer en la línea (minúsculas).
ns.EQUIP_RULES_ES = {
	{ { "golpe crítico", "hechizo", "%" }, "SPELLCRITPCT" },
	{ { "golpear", "hechizo", "%" }, "SPELLHITPCT" },
	{ { "golpe crítico", "%" }, "CRITPCT" },
	{ { "golpear", "%" }, "HITPCT" },
	{ { "pericia", "%" }, "EXPPCT" },
	{ { "celeridad", "%" }, "HASTEPCT" },
	{ { "velocidad de ataque", "%" }, "HASTEPCT" },
	{ { "esquivar", "%" }, "DODGEPCT" },
	{ { "parar", "%" }, "PARRYPCT" },
	{ { "bloquear", "%" }, "BLOCKPCT" },
	{ { "valor de bloqueo" }, "BLOCKVALUE" },
	{ { "índice de golpe crítico con hechizos" }, "SPELLCRIT" },
	{ { "índice de golpe con hechizos" }, "SPELLHIT" },
	{ { "índice de celeridad con hechizos" }, "SPELLHASTE" },
	{ { "índice de penetración de armadura" }, "ARP" },
	{ { "índice de golpe crítico" }, "CRIT" },
	{ { "índice de golpe" }, "HIT" },
	{ { "índice de celeridad" }, "HASTE" },
	{ { "índice de pericia" }, "EXP" },
	{ { "índice de defensa" }, "DEF" },
	{ { "índice de esquivar" }, "DODGE" },
	{ { "índice de parada" }, "PARRY" },
	{ { "índice de bloqueo" }, "BLOCK" },
	{ { "índice de temple" }, "RES" },
	{ { "penetración de hechizos" }, "SPELLPEN" },
	{ { "resistencias mágicas" }, "SPELLPEN" },
	{ { "armadura", "ignora" }, "ARP" },
	{ { "poder de ataque", "felina" }, "FERALAP" },
	{ { "poder de ataque", "oso" }, "FERALAP" },
	{ { "poder de ataque a distancia" }, "RAP" },
	{ { "poder de ataque" }, "AP" },
	{ { "poder con hechizos" }, "SP" },
	{ { "sanación", "daño" }, "SP_OR_SPLIT" },
	{ { "sanación" }, "HEAL" },
	{ { "daño", "fuego" }, "FIRE" },
	{ { "daño", "escarcha" }, "FROST" },
	{ { "daño", "sombras" }, "SHADOW" },
	{ { "daño", "arcano" }, "ARCANE" },
	{ { "daño", "naturaleza" }, "NATURE" },
	{ { "daño", "sagrado" }, "HOLY" },
	{ { "daño", "hechizo" }, "SPELLDMG" },
	{ { "maná", "5 s" }, "MP5" },
	{ { "salud", "5 s" }, "HP5" },
	{ { "habilidad con" }, "WEAPONSKILL" },
	{ { "defensa" }, "DEF" },
}

local function addStat(out, stat, value)
	value = tonumber(value)
	if not value or value <= 0 then return end
	out[stat] = (out[stat] or 0) + value
end

local function numbersIn(text)
	local nums = {}
	for num in string.gmatch(text, "(%d+)") do nums[#nums + 1] = tonumber(num) end
	return nums
end

-- Bonificaciones condicionales o temporales: no son estadísticas permanentes del objeto
-- ("+30 Attack Power when fighting Undead", procs, bufos de X segundos...).
local CONDITIONAL_EN = { "when fighting", "against", "undead", "demons", "a chance", "% chance", "chance on",
	"while ", "when you", "when struck", "after ", "your next", "nearby", "party member", "raid member" }
local CONDITIONAL_ES = { "contra ", "no-muertos", "demonios", "una probabilidad", "probabilidad de que", "cuando ",
	"mientras", "tras ", "aliados", "miembros del grupo", "cercan" }
function ns.IsConditionalText(lower)
	for _, k in ipairs(CONDITIONAL_EN) do
		if string.find(lower, k, 1, true) then return true end
	end
	for _, k in ipairs(CONDITIONAL_ES) do
		if string.find(lower, k, 1, true) then return true end
	end
	if string.find(lower, "for %d+ sec") or string.find(lower, "durante %d+ s") then return true end
	return false
end

-- Analiza el texto de una línea "Equipar:" (ya sin el prefijo).
-- Devuelve true si la línea era una estadística (y la suma a out).
function ns.ParseEquipText(text, out)
	if not text or text == "" then return false end
	local lower = string.lower(text)
	if ns.IsConditionalText(lower) then return false end
	-- 1) Inglés (patrones exactos)
	for _, rule in ipairs(ns.EQUIP_PATTERNS_EN) do
		local caps = { string.match(lower, rule[1]) }
		if #caps > 0 then
			for i, stat in ipairs(rule[2]) do addStat(out, stat, caps[i]) end
			return true
		end
	end
	-- 2) Español (palabras clave)
	for _, rule in ipairs(ns.EQUIP_RULES_ES) do
		local all = true
		for _, word in ipairs(rule[1]) do
			if not string.find(lower, word, 1, true) then all = false; break end
		end
		if all then
			local nums = numbersIn(lower)
			if #nums > 0 then
				if rule[2] == "SP_OR_SPLIT" then
					if #nums >= 2 then
						addStat(out, "HEAL", nums[1]); addStat(out, "SPELLDMG", nums[2])
					else
						addStat(out, "SP", nums[1])
					end
				else
					addStat(out, rule[2], nums[1])
				end
				return true
			end
		end
	end
	return false
end

-- Analiza una línea blanca/verde con las cadenas globales del cliente.
function ns.ParseGlobalStatLine(text, isWhite, out)
	if not text or text == "" then return false end
	for _, p in ipairs(ns.GetGlobalStatPatterns()) do
		if p.where == "any" or (p.where == "white" and isWhite) then
			local v = string.match(text, p.pat)
			if v then
				v = string.gsub(v, "[%.,]", "")
				addStat(out, p.stat, v)
				return true
			end
		end
	end
	return false
end
