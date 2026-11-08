-- GearAdvisor - Data/Specs.lua
-- Definición de clases y especializaciones para todas las versiones del juego.
-- IDs de especialización: API oficial (GetSpecializationInfo / SpecializationID).
local _, TS = ...; local ns = TS.GA

-- Tipos de armadura (subclase de objeto, classID 4)
ns.ARMOR_CLOTH, ns.ARMOR_LEATHER, ns.ARMOR_MAIL, ns.ARMOR_PLATE = 1, 2, 3, 4

-- Armadura por clase: { antes de nivel 40, desde nivel 40 } (en Retail siempre la segunda)
ns.CLASS_ARMOR = {
	WARRIOR = { 3, 4 }, PALADIN = { 3, 4 }, DEATHKNIGHT = { 4, 4 },
	HUNTER = { 2, 3 }, SHAMAN = { 2, 3 }, EVOKER = { 3, 3 },
	ROGUE = { 2, 2 }, DRUID = { 2, 2 }, MONK = { 2, 2 }, DEMONHUNTER = { 2, 2 },
	PRIEST = { 1, 1 }, MAGE = { 1, 1 }, WARLOCK = { 1, 1 },
}



--[[ Estilo de armas:
  2H     = arma de dos manos
  DW     = dos armas de una mano
  DW2H   = dos armas (también de dos manos: Empuñadura de titán)
  1HS    = arma de una mano + escudo
  CASTER = bastón, o arma de una mano + sostener en mano izquierda / escudo
  RANGED = arma a distancia (arco, fusil, ballesta)
  ANY    = sin recomendación estricta
]]

-- Definición base de especializaciones (se pueden sobrescribir por versión)
ns.SPECS = {
	WARRIOR_ARMS = { class = "WARRIOR", role = "DAMAGER", primary = "STR", weapon = "2H", cap = "melee", id = 71, slug = "arms", es = "Armas", en = "Arms", tab = 1 },
	WARRIOR_FURY = { class = "WARRIOR", role = "DAMAGER", primary = "STR", weapon = "DW", cap = "melee", id = 72, slug = "fury", es = "Furia", en = "Fury", tab = 2 },
	WARRIOR_PROTECTION = { class = "WARRIOR", role = "TANK", primary = "STR", weapon = "1HS", cap = "tank", id = 73, slug = "protection", es = "Protección", en = "Protection", tab = 3 },

	PALADIN_HOLY = { class = "PALADIN", role = "HEALER", primary = "INT", weapon = "CASTER", id = 65, slug = "holy", es = "Sagrado", en = "Holy", tab = 1 },
	PALADIN_PROTECTION = { class = "PALADIN", role = "TANK", primary = "STR", weapon = "1HS", cap = "tank", id = 66, slug = "protection", es = "Protección", en = "Protection", tab = 2 },
	PALADIN_RETRIBUTION = { class = "PALADIN", role = "DAMAGER", primary = "STR", weapon = "2H", cap = "melee", id = 70, slug = "retribution", es = "Reprensión", en = "Retribution", tab = 3 },

	HUNTER_BEASTMASTERY = { class = "HUNTER", role = "DAMAGER", primary = "AGI", weapon = "RANGED", cap = "ranged", id = 253, slug = "beast-mastery", es = "Bestias", en = "Beast Mastery", tab = 1 },
	HUNTER_MARKSMANSHIP = { class = "HUNTER", role = "DAMAGER", primary = "AGI", weapon = "RANGED", cap = "ranged", id = 254, slug = "marksmanship", es = "Puntería", en = "Marksmanship", tab = 2 },
	HUNTER_SURVIVAL = { class = "HUNTER", role = "DAMAGER", primary = "AGI", weapon = "RANGED", cap = "ranged", id = 255, slug = "survival", es = "Supervivencia", en = "Survival", tab = 3 },

	ROGUE_ASSASSINATION = { class = "ROGUE", role = "DAMAGER", primary = "AGI", weapon = "DW", cap = "melee", id = 259, slug = "assassination", es = "Asesinato", en = "Assassination", tab = 1 },
	ROGUE_COMBAT = { class = "ROGUE", role = "DAMAGER", primary = "AGI", weapon = "DW", cap = "melee", id = 260, slug = "combat", es = "Combate", en = "Combat", tab = 2 },
	ROGUE_OUTLAW = { class = "ROGUE", role = "DAMAGER", primary = "AGI", weapon = "DW", cap = "melee", id = 260, slug = "outlaw", es = "Forajido", en = "Outlaw", tab = 2 },
	ROGUE_SUBTLETY = { class = "ROGUE", role = "DAMAGER", primary = "AGI", weapon = "DW", cap = "melee", id = 261, slug = "subtlety", es = "Sutileza", en = "Subtlety", tab = 3 },

	PRIEST_DISCIPLINE = { class = "PRIEST", role = "HEALER", primary = "INT", weapon = "CASTER", id = 256, slug = "discipline", es = "Disciplina", en = "Discipline", tab = 1 },
	PRIEST_HOLY = { class = "PRIEST", role = "HEALER", primary = "INT", weapon = "CASTER", id = 257, slug = "holy", es = "Sagrado", en = "Holy", tab = 2 },
	PRIEST_SHADOW = { class = "PRIEST", role = "DAMAGER", primary = "INT", weapon = "CASTER", cap = "spell", id = 258, slug = "shadow", es = "Sombras", en = "Shadow", tab = 3 },

	DEATHKNIGHT_BLOOD = { class = "DEATHKNIGHT", role = "TANK", primary = "STR", weapon = "2H", cap = "tank", id = 250, slug = "blood", es = "Sangre", en = "Blood", tab = 1 },
	DEATHKNIGHT_FROST = { class = "DEATHKNIGHT", role = "DAMAGER", primary = "STR", weapon = "DW", cap = "melee", id = 251, slug = "frost", es = "Escarcha", en = "Frost", tab = 2 },
	DEATHKNIGHT_UNHOLY = { class = "DEATHKNIGHT", role = "DAMAGER", primary = "STR", weapon = "2H", cap = "melee", id = 252, slug = "unholy", es = "Profano", en = "Unholy", tab = 3 },

	SHAMAN_ELEMENTAL = { class = "SHAMAN", role = "DAMAGER", primary = "INT", weapon = "CASTER", cap = "spell", id = 262, slug = "elemental", es = "Elemental", en = "Elemental", tab = 1 },
	SHAMAN_ENHANCEMENT = { class = "SHAMAN", role = "DAMAGER", primary = "AGI", weapon = "DW", cap = "melee", id = 263, slug = "enhancement", es = "Mejora", en = "Enhancement", tab = 2 },
	SHAMAN_RESTORATION = { class = "SHAMAN", role = "HEALER", primary = "INT", weapon = "CASTER", id = 264, slug = "restoration", es = "Restauración", en = "Restoration", tab = 3 },

	MAGE_ARCANE = { class = "MAGE", role = "DAMAGER", primary = "INT", weapon = "CASTER", cap = "spell", id = 62, slug = "arcane", es = "Arcano", en = "Arcane", tab = 1 },
	MAGE_FIRE = { class = "MAGE", role = "DAMAGER", primary = "INT", weapon = "CASTER", cap = "spell", id = 63, slug = "fire", es = "Fuego", en = "Fire", tab = 2 },
	MAGE_FROST = { class = "MAGE", role = "DAMAGER", primary = "INT", weapon = "CASTER", cap = "spell", id = 64, slug = "frost", es = "Escarcha", en = "Frost", tab = 3 },

	WARLOCK_AFFLICTION = { class = "WARLOCK", role = "DAMAGER", primary = "INT", weapon = "CASTER", cap = "spell", id = 265, slug = "affliction", es = "Aflicción", en = "Affliction", tab = 1 },
	WARLOCK_DEMONOLOGY = { class = "WARLOCK", role = "DAMAGER", primary = "INT", weapon = "CASTER", cap = "spell", id = 266, slug = "demonology", es = "Demonología", en = "Demonology", tab = 2 },
	WARLOCK_DESTRUCTION = { class = "WARLOCK", role = "DAMAGER", primary = "INT", weapon = "CASTER", cap = "spell", id = 267, slug = "destruction", es = "Destrucción", en = "Destruction", tab = 3 },

	MONK_BREWMASTER = { class = "MONK", role = "TANK", primary = "AGI", weapon = "ANY", cap = "tank", id = 268, slug = "brewmaster", es = "Maestro cervecero", en = "Brewmaster" },
	MONK_WINDWALKER = { class = "MONK", role = "DAMAGER", primary = "AGI", weapon = "ANY", cap = "melee", id = 269, slug = "windwalker", es = "Viajero del viento", en = "Windwalker" },
	MONK_MISTWEAVER = { class = "MONK", role = "HEALER", primary = "INT", weapon = "CASTER", id = 270, slug = "mistweaver", es = "Tejedor de niebla", en = "Mistweaver" },

	DRUID_BALANCE = { class = "DRUID", role = "DAMAGER", primary = "INT", weapon = "CASTER", cap = "spell", id = 102, slug = "balance", es = "Equilibrio", en = "Balance", tab = 1 },
	DRUID_FERAL = { class = "DRUID", role = "DAMAGER", primary = "AGI", weapon = "2H", cap = "melee", id = 103, slug = "feral", es = "Feral", en = "Feral", tab = 2 },
	DRUID_GUARDIAN = { class = "DRUID", role = "TANK", primary = "AGI", weapon = "2H", cap = "tank", id = 104, slug = "guardian", es = "Guardián", en = "Guardian", tab = 2 },
	DRUID_RESTORATION = { class = "DRUID", role = "HEALER", primary = "INT", weapon = "CASTER", id = 105, slug = "restoration", es = "Restauración", en = "Restoration", tab = 3 },

	DEMONHUNTER_HAVOC = { class = "DEMONHUNTER", role = "DAMAGER", primary = "AGI", weapon = "DW", id = 577, slug = "havoc", es = "Devastación", en = "Havoc" },
	DEMONHUNTER_VENGEANCE = { class = "DEMONHUNTER", role = "TANK", primary = "AGI", weapon = "DW", id = 581, slug = "vengeance", es = "Venganza", en = "Vengeance" },
	DEMONHUNTER_DEVOURER = { class = "DEMONHUNTER", role = "DAMAGER", primary = "INT", weapon = "ANY", id = 1480, slug = "devourer", es = "Devorador", en = "Devourer" },

	EVOKER_DEVASTATION = { class = "EVOKER", role = "DAMAGER", primary = "INT", weapon = "CASTER", id = 1467, slug = "devastation", es = "Devastación", en = "Devastation" },
	EVOKER_PRESERVATION = { class = "EVOKER", role = "HEALER", primary = "INT", weapon = "CASTER", id = 1468, slug = "preservation", es = "Preservación", en = "Preservation" },
	EVOKER_AUGMENTATION = { class = "EVOKER", role = "DAMAGER", primary = "INT", weapon = "CASTER", id = 1473, slug = "augmentation", es = "Aumento", en = "Augmentation" },
}

-- Especializaciones disponibles en cada versión (orden de pestañas de talentos)
local CLASSIC_COMMON = {
	WARRIOR = { "WARRIOR_ARMS", "WARRIOR_FURY", "WARRIOR_PROTECTION" },
	PALADIN = { "PALADIN_HOLY", "PALADIN_PROTECTION", "PALADIN_RETRIBUTION" },
	HUNTER = { "HUNTER_BEASTMASTERY", "HUNTER_MARKSMANSHIP", "HUNTER_SURVIVAL" },
	ROGUE = { "ROGUE_ASSASSINATION", "ROGUE_COMBAT", "ROGUE_SUBTLETY" },
	PRIEST = { "PRIEST_DISCIPLINE", "PRIEST_HOLY", "PRIEST_SHADOW" },
	SHAMAN = { "SHAMAN_ELEMENTAL", "SHAMAN_ENHANCEMENT", "SHAMAN_RESTORATION" },
	MAGE = { "MAGE_ARCANE", "MAGE_FIRE", "MAGE_FROST" },
	WARLOCK = { "WARLOCK_AFFLICTION", "WARLOCK_DEMONOLOGY", "WARLOCK_DESTRUCTION" },
	DRUID = { "DRUID_BALANCE", "DRUID_FERAL", "DRUID_GUARDIAN", "DRUID_RESTORATION" },
}

local function withDK(t)
	local r = ns.CopyTable(t)
	r.DEATHKNIGHT = { "DEATHKNIGHT_BLOOD", "DEATHKNIGHT_FROST", "DEATHKNIGHT_UNHOLY" }
	return r
end

ns.CLASS_SPECS = {
	VANILLA = ns.CopyTable(CLASSIC_COMMON),
	FOREVER = ns.CopyTable(CLASSIC_COMMON),
	TBC = ns.CopyTable(CLASSIC_COMMON),
	WRATH = withDK(CLASSIC_COMMON),
	CATA = withDK(CLASSIC_COMMON),
}
do
	local mists = withDK(CLASSIC_COMMON)
	mists.MONK = { "MONK_BREWMASTER", "MONK_WINDWALKER", "MONK_MISTWEAVER" }
	ns.CLASS_SPECS.MISTS = mists

	local retail = ns.CopyTable(mists)
	retail.ROGUE = { "ROGUE_ASSASSINATION", "ROGUE_OUTLAW", "ROGUE_SUBTLETY" }
	retail.DEMONHUNTER = { "DEMONHUNTER_HAVOC", "DEMONHUNTER_VENGEANCE", "DEMONHUNTER_DEVOURER" }
	retail.EVOKER = { "EVOKER_DEVASTATION", "EVOKER_PRESERVATION", "EVOKER_AUGMENTATION" }
	ns.CLASS_SPECS.RETAIL = retail
end

-- Pestaña de talentos clásica -> especialización (Classic Era, TBC, WotLK, Cata)
ns.CLASSIC_TAB_TO_SPEC = {
	WARRIOR = { "WARRIOR_ARMS", "WARRIOR_FURY", "WARRIOR_PROTECTION" },
	PALADIN = { "PALADIN_HOLY", "PALADIN_PROTECTION", "PALADIN_RETRIBUTION" },
	HUNTER = { "HUNTER_BEASTMASTERY", "HUNTER_MARKSMANSHIP", "HUNTER_SURVIVAL" },
	ROGUE = { "ROGUE_ASSASSINATION", "ROGUE_COMBAT", "ROGUE_SUBTLETY" },
	PRIEST = { "PRIEST_DISCIPLINE", "PRIEST_HOLY", "PRIEST_SHADOW" },
	SHAMAN = { "SHAMAN_ELEMENTAL", "SHAMAN_ENHANCEMENT", "SHAMAN_RESTORATION" },
	MAGE = { "MAGE_ARCANE", "MAGE_FIRE", "MAGE_FROST" },
	WARLOCK = { "WARLOCK_AFFLICTION", "WARLOCK_DEMONOLOGY", "WARLOCK_DESTRUCTION" },
	DRUID = { "DRUID_BALANCE", "DRUID_FERAL", "DRUID_RESTORATION" },
	DEATHKNIGHT = { "DEATHKNIGHT_BLOOD", "DEATHKNIGHT_FROST", "DEATHKNIGHT_UNHOLY" },
}

-- Especialización por defecto mientras no hay talentos (personajes de nivel bajo)
ns.DEFAULT_SPEC = {
	WARRIOR = "WARRIOR_ARMS", PALADIN = "PALADIN_RETRIBUTION", HUNTER = "HUNTER_BEASTMASTERY",
	ROGUE = "ROGUE_COMBAT", PRIEST = "PRIEST_SHADOW", SHAMAN = "SHAMAN_ENHANCEMENT",
	MAGE = "MAGE_FROST", WARLOCK = "WARLOCK_AFFLICTION", DRUID = "DRUID_FERAL",
	DEATHKNIGHT = "DEATHKNIGHT_UNHOLY", MONK = "MONK_WINDWALKER", DEMONHUNTER = "DEMONHUNTER_HAVOC",
	EVOKER = "EVOKER_DEVASTATION",
}

-- Ajustes de especialización por versión (estilo de arma, etc.)
ns.SPEC_OVERRIDES = {
	VANILLA = {
		SHAMAN_ENHANCEMENT = { weapon = "2H", primary = "STR" }, -- sin doble empuñadura en Classic Era
		HUNTER_SURVIVAL = { weapon = "RANGED" },
		DRUID_FERAL = { weapon = "ANY", primary = "STR" },
		DRUID_GUARDIAN = { weapon = "ANY", primary = "STA" },
		PALADIN_HOLY = { weapon = "1HS" },
		PALADIN_PROTECTION = { primary = "STA" },
		WARRIOR_PROTECTION = { primary = "STA" },
		ROGUE_ASSASSINATION = { daggers = true },
	},
	FOREVER = {
		-- WoW Forever: árboles de 51 puntos reescritos; Paladín puede tanquear.
		SHAMAN_ENHANCEMENT = { weapon = "ANY", primary = "STR" },
		HUNTER_SURVIVAL = { weapon = "RANGED" },
		DRUID_FERAL = { weapon = "ANY", primary = "STR" },
		DRUID_GUARDIAN = { weapon = "ANY", primary = "STA" },
		PALADIN_HOLY = { weapon = "1HS" },
		PALADIN_PROTECTION = { primary = "STA" },
		WARRIOR_PROTECTION = { primary = "STA" },
	},
	TBC = {
		SHAMAN_ENHANCEMENT = { weapon = "DW", primary = "STR" },
		DRUID_FERAL = { weapon = "ANY", primary = "AGI" },
		DRUID_GUARDIAN = { weapon = "ANY", primary = "STA" },
		PALADIN_HOLY = { weapon = "1HS" },
		PALADIN_PROTECTION = { primary = "STA" },
		WARRIOR_PROTECTION = { primary = "STA" },
		ROGUE_ASSASSINATION = { daggers = true },
	},
	WRATH = {
		WARRIOR_FURY = { weapon = "DW2H" },
		SHAMAN_ENHANCEMENT = { weapon = "DW" },
		DRUID_FERAL = { weapon = "2H" },
		DRUID_GUARDIAN = { weapon = "2H", primary = "STA" },
		PALADIN_HOLY = { weapon = "1HS" },
		PALADIN_PROTECTION = { primary = "STA" },
		WARRIOR_PROTECTION = { primary = "STA" },
		DEATHKNIGHT_BLOOD = { primary = "STA" },
		ROGUE_ASSASSINATION = { daggers = true },
	},
	CATA = {
		WARRIOR_FURY = { weapon = "DW2H" },
		PALADIN_HOLY = { weapon = "1HS" },
		ROGUE_ASSASSINATION = { daggers = true },
	},
	MISTS = {
		WARRIOR_FURY = { weapon = "DW2H" },
		ROGUE_ASSASSINATION = { daggers = true },
	},
	RETAIL = {
		WARRIOR_FURY = { weapon = "DW2H" },
		HUNTER_SURVIVAL = { weapon = "2H", cap = nil },
		HUNTER_BEASTMASTERY = { cap = nil },
		HUNTER_MARKSMANSHIP = { cap = nil },
	},
}

-- Devuelve la definición final de una especialización para la versión actual
local specCache = {}
function ns.GetSpecDef(specKey, flavor)
	flavor = flavor or ns.FLAVOR
	local cacheKey = flavor .. ":" .. tostring(specKey)
	if specCache[cacheKey] then return specCache[cacheKey] end
	local base = ns.SPECS[specKey]
	if not base then return nil end
	local def = ns.CopyTable(base)
	def.key = specKey
	local ov = ns.SPEC_OVERRIDES[flavor] and ns.SPEC_OVERRIDES[flavor][specKey]
	if ov then
		for k, v in pairs(ov) do def[k] = v end
	end
	-- En Retail ya no hay topes de golpe/pericia
	if flavor == "RETAIL" then def.cap = nil end
	specCache[cacheKey] = def
	return def
end

function ns.SpecDisplayName(specKey)
	local def = ns.SPECS[specKey]
	if not def then return tostring(specKey) end
	if ns.lang == "en" then return def.en end
	return def.es
end

---------------------------------------------------------------------------
-- Clasificación de armas
---------------------------------------------------------------------------
-- Subclases de armas (classID 2)
ns.WEAPON = {
	AXE1H = 0, AXE2H = 1, BOW = 2, GUN = 3, MACE1H = 4, MACE2H = 5, POLEARM = 6,
	SWORD1H = 7, SWORD2H = 8, WARGLAIVE = 9, STAFF = 10, FIST = 13, MISC = 14,
	DAGGER = 15, THROWN = 16, SPEAR = 17, CROSSBOW = 18, WAND = 19, FISHING = 20,
}
ns.TWOHAND_WEAPONS = { [1] = true, [5] = true, [6] = true, [8] = true, [10] = true, [17] = true, [20] = true }
ns.RANGED_WEAPONS = { [2] = true, [3] = true, [18] = true }

