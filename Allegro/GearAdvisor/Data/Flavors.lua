-- GearAdvisor - Data/Flavors.lua
-- Datos que dependen de la versión del juego: topes, niveles de objeto de
-- referencia, ranuras encantables, mazmorras por nivel, raciales y talentos.
local _, TS = ...; local ns = TS.GA

---------------------------------------------------------------------------
-- Topes (contra jefes de banda, nivel +3). value = índice al nivel máximo
-- (unit "rating") o porcentaje (unit "pct"); skill = habilidad de defensa.
---------------------------------------------------------------------------
ns.CAPS = {
	VANILLA = {
		melee = { stat = "HITPCT", pct = 9, unit = "pct", note = "9 % con 300 de habilidad, 6 % con 305+ (se recalcula con tu habilidad de arma)" },
		ranged = { stat = "HITPCT", pct = 9, unit = "pct", note = "9 %" },
		spell = { stat = "SPELLHITPCT", pct = 16, unit = "pct", note = "16 % (incluye talentos)" },
		def = { stat = "DEF", skill = 440, unit = "skill", note = "440 de defensa: inmune a críticos" },
	},
	FOREVER = {
		melee = { stat = "HITPCT", pct = 8, unit = "pct", note = "8 % con 300 de habilidad (Icy Veins Forever); se recalcula con tu habilidad de arma" },
		ranged = { stat = "HITPCT", pct = 8, unit = "pct", note = "8 % con 300 de habilidad; se recalcula con tu habilidad de arma" },
		spell = { stat = "HITPCT", pct = 17, unit = "pct", note = "17 % contra jefes de nivel 63 (golpe fusionado)" },
		exp = { stat = "EXPPCT", pct = 6.5, parryPct = 14, unit = "pct", note = "6.5 % elimina las esquivas de jefes (constante oficial BASE_ENEMY_DODGE_CHANCE); tanques hasta 14 % (paradas, a medio valor)" },
		def = { stat = "DEF", skill = 440, unit = "skill", note = "440 de defensa: inmune a críticos de jefes (también el oso); cada punto baja un 0,04 % el crítico del jefe" },
	},
	TBC = {
		melee = { stat = "HIT", rating = 142, pct = 9, unit = "rating", note = "142 de índice de golpe (9 %)" },
		ranged = { stat = "HIT", rating = 142, pct = 9, unit = "rating", note = "142 de índice de golpe (9 %)" },
		spell = { stat = "SPELLHIT", rating = 202, pct = 16, unit = "rating", note = "202 de golpe con hechizos (16 %, incluye talentos)" },
		exp = { stat = "EXP", pct = 6.5, parryPct = 14, unit = "rating", note = "26 de pericia (6.5 %): tope de esquiva; tanques hasta 14 % (parada)" },
		def = { stat = "DEF", skill = 490, ratingPerSkill = 2.3654, unit = "skill", note = "490 de defensa: inmune a críticos" },
	},
	WRATH = {
		melee = { stat = "HIT", rating = 263, pct = 8, unit = "rating", note = "263 de índice de golpe (8 %)" },
		ranged = { stat = "HIT", rating = 263, pct = 8, unit = "rating", note = "263 de índice de golpe (8 %)" },
		spell = { stat = "HIT", rating = 446, pct = 17, unit = "rating", note = "446 de índice de golpe (17 %, incluye talentos/auras)" },
		exp = { stat = "EXP", pct = 6.5, parryPct = 14, unit = "rating", note = "26 de pericia (6.5 %): tope de esquiva; tanques hasta 14 % (parada)" },
		def = { stat = "DEF", skill = 540, ratingPerSkill = 4.9188, unit = "skill", note = "540 de defensa: inmune a críticos" },
	},
	CATA = {
		melee = { stat = "HIT", rating = 961, pct = 8, unit = "rating", note = "8 % (BaseMissChancePhysical oficial; ~961 de índice)" },
		ranged = { stat = "HIT", rating = 961, pct = 8, unit = "rating", note = "961 de índice de golpe (8 %)" },
		spell = { stat = "HIT", rating = 1742, pct = 17, unit = "rating", note = "17 % (BaseMissChanceSpell oficial; ~1742 de índice)" },
		exp = { stat = "EXP", pct = 6.5, parryPct = 14, unit = "rating", note = "6.5 % (26 de pericia): esquiva; tanques hasta 14 % (parada) - PaperDollFrameUtil oficial" },
	},
	MISTS = {
		melee = { stat = "HIT", rating = 2550, pct = 7.5, unit = "rating", note = "7.5 % (BaseMissChancePhysical oficial; ~2550 de índice)" },
		ranged = { stat = "HIT", rating = 2550, pct = 7.5, unit = "rating", note = "2550 de índice de golpe (7.5 %)" },
		spell = { stat = "HIT", rating = 5100, pct = 15, unit = "rating", note = "15 % (BaseMissChanceSpell oficial; ~5100); espíritu/pericia cuentan en algunas specs" },
		exp = { stat = "EXP", pct = 7.5, parryPct = 15, unit = "rating", note = "7.5 % de pericia: esquiva; tanques hasta 15 % (parada) - PaperDollFrameUtil oficial" },
	},
	RETAIL = {},
}

-- Valor relativo de una estadística por encima de su tope
ns.OVERCAP_FACTOR = 0.08

---------------------------------------------------------------------------
-- Niveles de objeto de referencia al nivel máximo
---------------------------------------------------------------------------
ns.ILVL = {
	RETAIL = {
		floor = 240, top = 334,
		tiers = {
			{ 279, "Veterano (279-295)" }, { 292, "Campeón (292-308)" },
			{ 305, "Héroe (305-321)" }, { 318, "Mítico (318-334)" },
		},
		note = "Midnight Temporada 2 (12.1 'Curse of Ula'tek', desde el 18 ago 2026). M0: 292; los dos últimos jefes de la banda dan hasta +10.",
	},
	MISTS = {
		floor = 450, top = 572,
		tiers = { { 463, "Mazmorras heroicas" }, { 483, "Buscador T14" }, { 496, "T14 normal" }, { 522, "T15 normal" }, { 540, "T16 normal" }, { 566, "T16 heroico" } },
	},
	CATA = {
		floor = 333, top = 416,
		tiers = { { 346, "Mazmorras heroicas" }, { 359, "T11" }, { 378, "T12 (Tierras de Fuego)" }, { 397, "T13 (Alma de Dragón)" }, { 410, "T13 heroico" } },
	},
	WRATH = {
		floor = 180, top = 277,
		tiers = { { 200, "Heroicas / Naxxramas 10" }, { 213, "Naxxramas 25" }, { 226, "Ulduar" }, { 245, "Prueba del Cruzado" }, { 264, "Ciudadela de la Corona de Hielo" } },
	},
	TBC = {
		floor = 100, top = 141,
		tiers = { { 115, "Heroicas / Karazhan (T4)" }, { 128, "T5 (Caverna Santuario Serpiente / El Castillo de la Tempestad)" }, { 141, "T6 (Hyjal / Templo Oscuro)" }, { 154, "Meseta de la Fuente del Sol" } },
	},
	VANILLA = {
		floor = 50, top = 83,
		tiers = { { 63, "Pre-banda (mazmorras de nivel 60)" }, { 66, "Núcleo de Magma" }, { 76, "Guarida Alanegra" }, { 78, "Templo de Ahn'Qiraj" }, { 83, "Naxxramas" } },
	},
	FOREVER = {
		floor = 50, top = 78,
		tiers = { { 60, "Mazmorras de nivel 60" }, { 66, "Primeras bandas (Guarida de Onyxia, Barrow Deeps, Cima Hyjal: 9 dic 2026)" } },
		note = "WoW Forever acaba de salir (4 nov 2026): los niveles de objeto de banda son provisionales.",
	},
}

---------------------------------------------------------------------------
-- Ranuras que deberían llevar encantamiento al nivel máximo
-- 1 cabeza, 3 hombros, 5 pecho, 7 piernas, 8 pies, 9 muñecas, 10 manos,
-- 11/12 anillos, 15 espalda, 16 mano derecha, 17 mano izquierda, 18 distancia
---------------------------------------------------------------------------
ns.ENCHANT_SLOTS = {
	RETAIL = { 1, 3, 5, 7, 8, 11, 12, 16, 17 }, -- Midnight: vuelven cabeza/hombros; sin capa ni muñecas
	MISTS = { 3, 5, 7, 8, 9, 10, 15, 16, 17 },
	CATA = { 1, 3, 5, 7, 8, 9, 10, 15, 16, 17, 18 },
	WRATH = { 1, 3, 5, 7, 8, 9, 10, 15, 16, 17, 18 },
	TBC = { 1, 3, 5, 7, 8, 9, 10, 15, 16, 17, 18 },
	VANILLA = { 1, 3, 5, 7, 8, 9, 10, 15, 16, 17, 18 },
	FOREVER = { 5, 8, 9, 10, 15, 16, 17 },
}

ns.SLOT_NAMES = {
	[1] = "Cabeza", [2] = "Cuello", [3] = "Hombros", [4] = "Camisa", [5] = "Pecho", [6] = "Cintura",
	[7] = "Piernas", [8] = "Pies", [9] = "Muñecas", [10] = "Manos", [11] = "Anillo 1", [12] = "Anillo 2",
	[13] = "Abalorio 1", [14] = "Abalorio 2", [15] = "Espalda", [16] = "Mano derecha", [17] = "Mano izquierda",
	[18] = "A distancia / reliquia", [19] = "Tabardo",
}
ns.SLOT_NAMES_EN = {
	[1] = "Head", [2] = "Neck", [3] = "Shoulder", [4] = "Shirt", [5] = "Chest", [6] = "Waist",
	[7] = "Legs", [8] = "Feet", [9] = "Wrist", [10] = "Hands", [11] = "Ring 1", [12] = "Ring 2",
	[13] = "Trinket 1", [14] = "Trinket 2", [15] = "Back", [16] = "Main Hand", [17] = "Off Hand",
	[18] = "Ranged / Relic", [19] = "Tabard",
}
function ns.SlotName(slot)
	if ns.lang == "en" then return ns.SLOT_NAMES_EN[slot] or tostring(slot) end
	return ns.SLOT_NAMES[slot] or tostring(slot)
end


---------------------------------------------------------------------------
-- Raciales relevantes para el equipo (por versión)
--   weaponSkill = { [subclaseArma] = puntos } (Classic Era / TBC)
--   expertise   = { [subclaseArma] = índice equivalente } (WotLK, Cata, MoP)
--   rangedCrit  = { [subclaseArma] = índice de crítico equivalente }
--   hitPct      = reduce el tope de golpe necesario
--   mods        = multiplicadores sobre el peso de una estadística
---------------------------------------------------------------------------
local SWORDS_MACES = { [4] = true, [5] = true, [7] = true, [8] = true }
local function bonusFor(set, value)
	local t = {}
	for k in pairs(set) do t[k] = value end
	return t
end

ns.RACIALS = {
	VANILLA = {
		Human = { text = "Especialización en espadas y mazas (+5 de habilidad). Espíritu humano (+5 % Espíritu).", weaponSkill = bonusFor(SWORDS_MACES, 5) },
		Orc = { text = "Especialización en hachas (+5 de habilidad). Furia sangrienta (+poder de ataque).", weaponSkill = { [0] = 5, [1] = 5 } },
		Dwarf = { text = "Especialización en armas de fuego (+5 de habilidad). Forma de piedra.", weaponSkill = { [3] = 5 } },
		Troll = { text = "Especialización en arcos y arrojadizas (+5). Rabiar (celeridad).", weaponSkill = { [2] = 5, [16] = 5 } },
		NightElf = { text = "Presteza (+1 % de esquivar). Fusión de las sombras." },
		Gnome = { text = "Mente expansiva (+5 % de Intelecto).", mods = { INT = 1.05 } },
		Tauren = { text = "Resistencia (+5 % de salud). Pisotón de guerra." },
		Scourge = { text = "Voluntad de los Renegados. Canibalizar." },
	},
	FOREVER = {
		-- Raciales tras el último repaso (26-27 oct y 2 nov 2026): Icy Veins, Timesaver, MMOExp, metammo,
		-- outputlag y wowforevertierlist coinciden en estos valores
		Human = { text = "Ruthless (+1 % de crítico con ataques y hechizos) y The Human Spirit (+10 % de Espíritu).", mods = { SPI = 1.10 } },
		Orc = { text = "Command (+5 % de daño de las mascotas de cazador y brujo) y Furia sangrienta." },
		Dwarf = { text = "Artisan's Precision (+1 % de golpe con ataques y hechizos): tu tope de golpe baja un 1 %. Forma de piedra.", hitPct = 1 },
		NightElf = { text = "Elune's Light (+10 % de crítico durante 15 s, cada 3 min), Wisp Spirit y Fusión de las sombras." },
		Gnome = { text = "Expansive Mind (+5 % de maná o energía máximos), Eureka! y Artista del escape.", mods = { INT = 1.05 } },
		Troll = { text = "Rabiar (celeridad durante 15 s) y regeneración en combate." },
		Tauren = { text = "Endurance (+5 % de salud; ya sin golpe ni daño crítico) y Pisotón de guerra.", mods = { STA = 1.05 } },
		Scourge = { text = "Touch of the Grave (cada 15 s) y Voluntad de los Renegados." },
		Skyborne = { text = "Wind-Blessed (+2 % de celeridad cuerpo a cuerpo y a distancia), Elemental Insight (+5 % de daño a elementales), Skysight y Walk on Air." },
	},
	TBC = {
		Human = { text = "Especialización en espadas y mazas (+5 de habilidad).", weaponSkill = bonusFor(SWORDS_MACES, 5) },
		Orc = { text = "Especialización en hachas (+5 de habilidad). Mando (+5 % daño de mascotas).", weaponSkill = { [0] = 5, [1] = 5 } },
		Dwarf = { text = "Especialización en armas de fuego (+5 de habilidad).", weaponSkill = { [3] = 5 } },
		Troll = { text = "Especialización en arcos y arrojadizas (+5). Rabiar.", weaponSkill = { [2] = 5, [16] = 5 } },
		Draenei = { text = "Presencia heroica (+1 % de golpe para el grupo): tu tope de golpe baja un 1 %.", hitPct = 1 },
		BloodElf = { text = "Torrente arcano (recupera maná/energía)." },
		NightElf = { text = "Presteza (+1 % de esquivar)." },
		Gnome = { text = "Mente expansiva (+5 % de Intelecto).", mods = { INT = 1.05 } },
		Tauren = { text = "Resistencia (+5 % de salud)." },
		Scourge = { text = "Voluntad de los Renegados." },
	},
	WRATH = {
		Human = { text = "Especialización en espadas y mazas (+3 de pericia).", expertise = bonusFor(SWORDS_MACES, 25) },
		Orc = { text = "Especialización en hachas (+5 de pericia con hachas y armas de puño).", expertise = { [0] = 41, [1] = 41, [13] = 41 } },
		Dwarf = { text = "Especialización en mazas (+5 de pericia) y armas de fuego (+1 % crítico).", expertise = { [4] = 41, [5] = 41 }, rangedCrit = { [3] = 46 } },
		Troll = { text = "Especialización en arcos (+1 % de crítico con arcos). Rabiar.", rangedCrit = { [2] = 46 } },
		Draenei = { text = "Presencia heroica (+1 % de golpe para el grupo).", hitPct = 1 },
		Gnome = { text = "Mente expansiva (+5 % de Intelecto).", mods = { INT = 1.05 } },
		NightElf = { text = "Presteza (+2 % de esquivar)." },
		BloodElf = { text = "Torrente arcano." }, Tauren = { text = "Resistencia (+5 % de salud base)." }, Scourge = { text = "Voluntad de los Renegados." },
	},
	CATA = {
		Human = { text = "Especialización en espadas y mazas (+3 de pericia).", expertise = bonusFor(SWORDS_MACES, 90) },
		Orc = { text = "Especialización en hachas y armas de puño (+3 de pericia).", expertise = { [0] = 90, [1] = 90, [13] = 90 } },
		Dwarf = { text = "Especialización en mazas (+3 de pericia) y armas de fuego (+1 % crítico).", expertise = { [4] = 90, [5] = 90 }, rangedCrit = { [3] = 179 } },
		Gnome = { text = "Especialización en armas cortas (+3 de pericia con dagas y espadas de una mano). Mente expansiva.", expertise = { [15] = 90, [7] = 90 } },
		Troll = { text = "Especialización en arcos (+1 % de crítico). Rabiar.", rangedCrit = { [2] = 179 } },
		Draenei = { text = "Presencia heroica (+1 % de golpe).", hitPct = 1 },
		Worgen = { text = "Saña (+1 % de crítico)." }, Goblin = { text = "El tiempo es oro (+1 % de celeridad)." },
		NightElf = { text = "Presteza (+2 % de esquivar)." }, BloodElf = { text = "Torrente arcano." },
		Tauren = { text = "Resistencia." }, Scourge = { text = "Voluntad de los Renegados." },
	},
	MISTS = {
		Human = { text = "Especialización en espadas y mazas (+1 % de pericia).", expertise = bonusFor(SWORDS_MACES, 340) },
		Orc = { text = "Especialización en hachas y armas de puño (+1 % de pericia).", expertise = { [0] = 340, [1] = 340, [13] = 340 } },
		Dwarf = { text = "Especialización en mazas (+1 % de pericia).", expertise = { [4] = 340, [5] = 340 } },
		Gnome = { text = "Especialización en armas cortas (+1 % de pericia con dagas y espadas de una mano).", expertise = { [15] = 340, [7] = 340 } },
		Draenei = { text = "Presencia heroica (+estadística principal)." },
		Worgen = { text = "Saña (+1 % de crítico)." }, Goblin = { text = "El tiempo es oro (+1 % de celeridad)." },
		Pandaren = { text = "Epicúreo: la comida da el doble de estadísticas." },
		Troll = { text = "Rabiar (celeridad al usar)." }, NightElf = { text = "Presteza." },
		BloodElf = { text = "Torrente arcano." }, Tauren = { text = "Resistencia." }, Scourge = { text = "Voluntad de los Renegados." },
	},
	RETAIL = {
		Human = { text = "The Human Spirit: bonificación de Versatilidad." },
		Dwarf = { text = "Might of the Mountain: +2 % de daño/sanación crítica.", mods = { CRIT = 1.02 } },
		NightElf = { text = "Touch of Elune: +Celeridad de noche / +Crítico de día." },
		Worgen = { text = "Viciousness: +1 % de crítico." },
		Draenei = { text = "Heroic Presence: +estadística principal." },
		Pandaren = { text = "Epicurean: la comida da el doble de estadísticas." },
		Earthen = { text = "Ingest Minerals: las gemas consumidas dan estadísticas." },
		EarthenDwarf = { text = "Ingest Minerals: las gemas consumidas dan estadísticas." },
		Haranir = { text = "Thorn Bloom (daño y sanación en área) y bonos de profesión." },
		_default = { text = "En Retail las raciales apenas cambian el equipo (<1 %): elige por estadísticas y nivel de objeto." },
	},
}

-- Mejor raza por clase (consenso de Hotspawn, foreverdb, wowforeverleveling, wowforeverguides, Timesaver,
-- gamingcy, MMOnster, Skycoach, Leprestore y Odealo, tras los cambios del 27 oct 2026)
ns.BEST_RACE = {
	FOREVER = {
		WARRIOR = "Alianza: Humano (daño) o Enano (tanque) · Horda: Orco",
		PALADIN = "Alianza: Humano · Horda: No-muerto",
		HUNTER = "Alianza: Enano · Horda: Orco (mascota +5 %)",
		ROGUE = "Alianza: Elfo de la noche o Gnomo · Horda: Orco",
		PRIEST = "Alianza: Gnomo · Horda: No-muerto",
		SHAMAN = "Alianza: Enano · Horda: Orco o Trol",
		MAGE = "Alianza: Gnomo · Horda: Orco o No-muerto",
		WARLOCK = "Alianza: Humano o Gnomo · Horda: Orco (mascota +5 %)",
		DRUID = "Alianza: Elfo de la noche · Horda: Tauren",
	},
	-- Classic Era: PC Gamer, progameguides, rankedboost, Dot Esports, mein-mmo (guías antiguas: orientativo)
	VANILLA = {
		WARRIOR = "Alianza: Humano · Horda: Orco",
		PALADIN = "Alianza: Humano",
		HUNTER = "Alianza: Enano · Horda: Trol (Orco en JcJ)",
		PRIEST = "Alianza: Humano o Enano · Horda: No-muerto",
		SHAMAN = "Horda: Orco, Tauren o Trol",
		MAGE = "Alianza: Gnomo · Horda: Trol",
		WARLOCK = "Alianza: Gnomo o Humano · Horda: Orco (mascota)",
		DRUID = "Alianza: Elfo de la noche · Horda: Tauren",
	},
	-- TBC: Warcraft Tavern, foros de Blizzard, Wowhead, Dot Esports, aoeah (orientativo)
	TBC = {
		WARRIOR = "Alianza: Draenei · Horda: Orco",
		PALADIN = "Alianza: Humano · Horda: Elfo de sangre (única opción)",
		HUNTER = "Alianza: Draenei (+golpe) · Horda: Orco",
		PRIEST = "Alianza: Humano · Horda: Elfo de sangre",
		SHAMAN = "Alianza: Draenei · Horda: Orco",
		MAGE = "Alianza: Gnomo · Horda: Trol",
		WARLOCK = "Alianza: Gnomo · Horda: Orco",
		DRUID = "Alianza: Elfo de la noche · Horda: Tauren (única opción)",
	},
	-- WotLK: Warcraft Tavern, Dot Esports, magicgameworld (parcial)
	WRATH = {
		DEATHKNIGHT = "Alianza: Draenei (Presencia heroica) · Horda: Orco o Trol",
		HUNTER = "Horda: Trol, Orco o Elfo de sangre",
		PALADIN = "Horda: Elfo de sangre (única opción)",
	},
	-- Cata: Wowhead (raciales de huargen y goblin), Sportskeeda (parcial)
	CATA = {
		HUNTER = "Alianza: Huargen (+1 % de crítico)",
		ROGUE = "Alianza: Huargen",
		DRUID = "Alianza: Huargen",
	},
	-- Mists: Skill Capped (sobre todo JcJ), ssegold, Warcraft Tavern, wowvendor (orientativo)
	MISTS = {
		WARRIOR = "Alianza: Humano · Horda: Orco",
		PALADIN = "Alianza: Humano · Horda: Elfo de sangre",
		HUNTER = "Alianza: Elfo de la noche · Horda: Trol (Rabiar)",
		PRIEST = "Alianza: Elfo de la noche · Horda: No-muerto",
		SHAMAN = "Alianza: Enano · Horda: Orco",
		MAGE = "Alianza: Humano",
		DRUID = "Alianza: Elfo de la noche · Horda: Tauren",
		MONK = "Pandaren (cualquier facción) · Horda: Orco",
	},
}

function ns.GetRacial(raceFile, flavor)
	flavor = flavor or ns.FLAVOR
	local t = ns.RACIALS[flavor] or {}
	return t[raceFile or ""] or t._default
end
