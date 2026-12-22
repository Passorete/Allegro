-- GearAdvisor - Data/Weights.lua
-- Pesos de estadísticas por especialización y versión del juego.
--
-- Cómo se obtuvieron (ver SOURCES.md):
--  * RETAIL (Midnight 12.1.5, Temporada 2): orden de prioridades publicado por
--    Wowhead, Icy Veins, Method, Archon/u.gg (datos de logs) y Noxxic (simulaciones).
--    Escala: estadística principal = 1.00; las secundarias se convierten a peso
--    según su puesto (ratio ~0.35-0.50 del principal, coherente con las simulaciones
--    publicadas para Midnight, p. ej. Int 43 / Maestría 20).
--  * MISTS / CATA: principal = 1.00, golpe/pericia con tope (ver Flavors.lua).
--  * WRATH / TBC: escala de Poder de ataque (AP = 1) o Poder con hechizos (SP = 1).
--  * VANILLA / FOREVER: AP = 1, SP = 1 o Sanación = 1; estadísticas en % (golpe,
--    crítico...) valen "puntos de AP/SP por cada 1 %".
-- Son puntos de partida: importa los pesos de la simulación de tu personaje (/ga importar)
-- para afinarlos.
local _, TS = ...; local ns = TS.GA

ns.WEIGHTS = {}
ns.SPEC_NOTES = {}

---------------------------------------------------------------------------
-- RETAIL - Midnight 12.1.5 (Temporada 2)
---------------------------------------------------------------------------
-- (1.4.4) Orden de secundarias revisado con Method (12.1.7, guías del 2 al 10 dic 2026) en 19 especializaciones:
-- se reparten los mismos valores en el orden nuevo (los empates «=» quedan con la media).
-- (1.5.2) Paladín Protección, Cazador Supervivencia y Chamán Restauración, también con el orden de Method.
ns.WEIGHTS.RETAIL = {
	WARRIOR_ARMS = { STR = 1, CRIT = .50, HASTE = .48, MASTERY = .42, VERS = .36, DPS = 1.5 },
	WARRIOR_FURY = { STR = 1, MASTERY = .50, HASTE = .48, CRIT = .46, VERS = .38, DPS = 1.2 },
	WARRIOR_PROTECTION = { STR = 1, HASTE = .50, CRIT = .46, VERS = .44, MASTERY = .42, DPS = .6 },

	PALADIN_HOLY = { INT = 1, MASTERY = .50, HASTE = .47, CRIT = .42, VERS = .38 },
	PALADIN_PROTECTION = { STR = 1, HASTE = .50, CRIT = .46, VERS = .43, MASTERY = .40, DPS = .6 },
	PALADIN_RETRIBUTION = { STR = 1, MASTERY = .50, CRIT = .45, HASTE = .46, VERS = .38, DPS = 1.5 },

	HUNTER_BEASTMASTERY = { AGI = 1, MASTERY = .50, HASTE = .46, CRIT = .42, VERS = .42, RDPS = 2.0 },
	HUNTER_MARKSMANSHIP = { AGI = 1, CRIT = .50, MASTERY = .47, VERS = .43, HASTE = .40, RDPS = 1.6 },
	HUNTER_SURVIVAL = { AGI = 1, MASTERY = .50, CRIT = .45, HASTE = .45, VERS = .38, DPS = 1.5 },

	ROGUE_ASSASSINATION = { AGI = 1, CRIT = .50, HASTE = .46, MASTERY = .44, VERS = .38, DPS = 1.0 },
	ROGUE_OUTLAW = { AGI = 1, CRIT = .48, HASTE = .50, VERS = .43, MASTERY = .38, DPS = 1.2 },
	ROGUE_SUBTLETY = { AGI = 1, MASTERY = .50, HASTE = .46, CRIT = .44, VERS = .38, DPS = 1.0 },

	PRIEST_DISCIPLINE = { INT = 1, HASTE = .50, CRIT = .42, MASTERY = .46, VERS = .40 },
	PRIEST_HOLY = { INT = 1, CRIT = .50, MASTERY = .45, VERS = .45, HASTE = .38 },
	PRIEST_SHADOW = { INT = 1, MASTERY = .47, HASTE = .50, CRIT = .42, VERS = .38 },

	DEATHKNIGHT_BLOOD = { STR = 1, CRIT = .50, MASTERY = .46, VERS = .44, HASTE = .40, DPS = .6 },
	DEATHKNIGHT_FROST = { STR = 1, MASTERY = .45, CRIT = .50, HASTE = .45, VERS = .38, DPS = 1.2 },
	DEATHKNIGHT_UNHOLY = { STR = 1, CRIT = .50, MASTERY = .47, HASTE = .43, VERS = .38, DPS = 1.5 },

	SHAMAN_ELEMENTAL = { INT = 1, MASTERY = .50, CRIT = .45, HASTE = .45, VERS = .38 },
	SHAMAN_ENHANCEMENT = { AGI = 1, CRIT = .48, MASTERY = .50, HASTE = .48, VERS = .38, DPS = 1.2 },
	SHAMAN_RESTORATION = { INT = 1, CRIT = .50, VERS = .455, HASTE = .455, MASTERY = .38 },

	MAGE_ARCANE = { INT = 1, MASTERY = .38, HASTE = .50, CRIT = .42, VERS = .46 },
	MAGE_FIRE = { INT = 1, HASTE = .50, MASTERY = .42, VERS = .46, CRIT = .38 },
	MAGE_FROST = { INT = 1, MASTERY = .49, CRIT = .49, HASTE = .42, VERS = .38 },

	WARLOCK_AFFLICTION = { INT = 1, HASTE = .45, CRIT = .50, MASTERY = .45, VERS = .38 },
	WARLOCK_DEMONOLOGY = { INT = 1, CRIT = .50, HASTE = .44, MASTERY = .44, VERS = .38 },
	WARLOCK_DESTRUCTION = { INT = 1, CRIT = .46, HASTE = .50, MASTERY = .46, VERS = .44 },

	MONK_BREWMASTER = { AGI = 1, VERS = .49, CRIT = .49, MASTERY = .44, HASTE = .38, DPS = .6 },
	MONK_WINDWALKER = { AGI = 1, HASTE = .48, CRIT = .48, MASTERY = .48, VERS = .32, DPS = 1.0 },
	MONK_MISTWEAVER = { INT = 1, HASTE = .50, CRIT = .46, VERS = .43, MASTERY = .38 },

	DRUID_BALANCE = { INT = 1, MASTERY = .50, HASTE = .44, VERS = .40, CRIT = .44 },
	DRUID_FERAL = { AGI = 1, MASTERY = .50, HASTE = .45, CRIT = .45, VERS = .38 },
	DRUID_GUARDIAN = { AGI = 1, HASTE = .50, VERS = .47, MASTERY = .42, CRIT = .42 },
	DRUID_RESTORATION = { INT = 1, HASTE = .48, VERS = .38, MASTERY = .48, CRIT = .44 },

	DEMONHUNTER_HAVOC = { AGI = 1, CRIT = .50, MASTERY = .47, HASTE = .43, VERS = .38, DPS = 1.0 },
	DEMONHUNTER_VENGEANCE = { AGI = 1, HASTE = .50, VERS = .49, CRIT = .44, MASTERY = .38, DPS = .6 },
	DEMONHUNTER_DEVOURER = { INT = 1, HASTE = .48, MASTERY = .50, CRIT = .42, VERS = .38 },

	EVOKER_DEVASTATION = { INT = 1, CRIT = .50, HASTE = .44, MASTERY = .44, VERS = .38 },
	EVOKER_PRESERVATION = { INT = 1, MASTERY = .50, HASTE = .42, VERS = .41, CRIT = .46 },
	EVOKER_AUGMENTATION = { INT = 1, CRIT = .44, HASTE = .44, MASTERY = .50, VERS = .38 },
}

-- Fuente y matices de cada especialización (Retail)
ns.SPEC_NOTES.RETAIL = {
	WARRIOR_ARMS = { src = "u.gg (M+) / Noxxic 12.0.5", note = "Crítico y Celeridad casi empatados." },
	WARRIOR_FURY = { src = "Noxxic 12.0.5", note = "Maestría >= Celeridad >= Crítico: muy parejas, el nivel de objeto manda." },
	WARRIOR_PROTECTION = { src = "Method 12.1.7 (dic 2026)", note = "La Maestría es la peor, pero muy cerca del resto." },
	PALADIN_HOLY = { src = "Method / Archon 12.0.7", note = "En M+ la Celeridad sube al 2º puesto. Lightsmith valora más el Crítico." },
	PALADIN_PROTECTION = { src = "Method 12.1.7 (dic 2026)", note = "Solo compara secundarias entre objetos del mismo nivel." },
	PALADIN_RETRIBUTION = { src = "Method 12.1.7 (dic 2026); antes u.gg T2 / Archon", note = "Sin topes ni umbrales que perseguir." },
	HUNTER_BEASTMASTERY = { src = "Method 12.1.5", note = "El daño del arma es lo más importante, después Agilidad." },
	HUNTER_MARKSMANSHIP = { src = "Method 12.1.7 (dic 2026)", note = "Sin topes de Celeridad. Igual para todas las builds." },
	HUNTER_SURVIVAL = { src = "Method 12.1.7 (dic 2026)", note = "La Maestría es la que más aporta." },
	ROGUE_ASSASSINATION = { src = "Method 12.1.7 (dic 2026)", note = "" },
	ROGUE_OUTLAW = { src = "Method 12.1.7 (dic 2026); antes SeeMeta 12.1.5 / Noxxic", note = "Crítico y Celeridad muy cerca." },
	ROGUE_SUBTLETY = { src = "Method / wow.gg", note = "" },
	PRIEST_DISCIPLINE = { src = "Method 12.1.7 (dic 2026); antes Archon (logs)", note = "El Crítico interactúa con Égida divina." },
	PRIEST_HOLY = { src = "Method / u.gg T2 / Wowhead", note = "M+: Celeridad > Versatilidad = Crítico > Maestría." },
	PRIEST_SHADOW = { src = "Method 12.1.7 (dic 2026); antes SeeMeta 12.1.5 / Method", note = "Archon AoE: la Celeridad sube al 2º puesto." },
	DEATHKNIGHT_BLOOD = { src = "Valores de Allegro; Method no da un orden fijo", note = "El nivel de objeto suele ganar a cualquier secundaria." },
	DEATHKNIGHT_FROST = { src = "Method 12.1.7 (dic 2026); antes Murlok 12.1", note = "" },
	DEATHKNIGHT_UNHOLY = { src = "Method 12.1.7 (dic 2026)", note = "En 12.1 se quitó la interacción de Comandante de los muertos con la Maestría." },
	SHAMAN_ELEMENTAL = { src = "Method 12.1.5", note = "Farseer: Maestría > Celeridad >= Crítico. Stormbringer: Maestría > Crítico > Celeridad." },
	SHAMAN_ENHANCEMENT = { src = "Method 12.1.7 (dic 2026)", note = "Stormbringer: mantén Crítico, Maestría y Celeridad muy parejos. Totemic: Maestría primero." },
	SHAMAN_RESTORATION = { src = "Method 12.1.7 (dic 2026)", note = "La Celeridad es más fuerte en M+ y combates cortos (gasta más maná)." },
	MAGE_ARCANE = { src = "Method 12.1.7 (dic 2026); antes Method / Archon 12.0.7", note = "" },
	MAGE_FIRE = { src = "Method 12.1.7 (dic 2026); antes Archon 12.1 / SeeMeta 12.1.5", note = "El Crítico es el peor por los críticos garantizados." },
	MAGE_FROST = { src = "Method 12.1.7 (dic 2026); antes wow.gg / Noxxic", note = "Pesos muy personales: simula tu personaje." },
	WARLOCK_AFFLICTION = { src = "Method 12.1.7 (dic 2026)", note = "" },
	WARLOCK_DEMONOLOGY = { src = "Method 12.1.7 (dic 2026); antes Archon 12.1 / Murlok", note = "" },
	WARLOCK_DESTRUCTION = { src = "Method 12.1.7 (dic 2026); antes Wowhead / Noxxic 12.0.5", note = "Celeridad = Crítico según Wowhead." },
	MONK_BREWMASTER = { src = "Method 12.1.7 (dic 2026); antes u.gg", note = "Ofensivo: Crítico > Versatilidad > Maestría > Celeridad." },
	MONK_WINDWALKER = { src = "Wowhead 12.1.5", note = "Celeridad = Crítico = Maestría >>> Versatilidad." },
	MONK_MISTWEAVER = { src = "Wowhead 12.0.5 / Archon", note = "Igual en banda y M+." },
	DRUID_BALANCE = { src = "Method 12.1.7 (dic 2026); antes Wowhead", note = "Celeridad y Crítico van muy parejos: simula si dudas." },
	DRUID_FERAL = { src = "SeeMeta 12.1 / Method", note = "" },
	DRUID_GUARDIAN = { src = "Wowhead", note = "La Agilidad sigue importando mucho." },
	DRUID_RESTORATION = { src = "Method 12.1.7 (dic 2026); antes u.gg (banda)", note = "Cambia entre banda y mazmorra." },
	DEMONHUNTER_HAVOC = { src = "Method 12.1.7 (dic 2026)", note = "" },
	DEMONHUNTER_VENGEANCE = { src = "u.gg T2", note = "No subas Celeridad por encima del primer umbral de rendimientos decrecientes." },
	DEMONHUNTER_DEVOURER = { src = "Method 12.1.7 (dic 2026); antes Wowhead", note = "Con Void-Scarred la Maestría pasa por delante de la Celeridad." },
	EVOKER_DEVASTATION = { src = "Method 12.1.7 (dic 2026); antes Archon 12.1 / u.gg", note = "" },
	EVOKER_PRESERVATION = { src = "Method 12.1.7 (dic 2026); antes Noxxic", note = "La Maestría es la que más sanación da." },
	EVOKER_AUGMENTATION = { src = "Method 12.1.7 (dic 2026)", note = "Maestría solo supera a Versatilidad con Motes of Possibility." },
}

---------------------------------------------------------------------------
-- MISTS OF PANDARIA CLASSIC (5.5.x) - principal = 1
---------------------------------------------------------------------------
ns.WEIGHTS.MISTS = {
	WARRIOR_ARMS = { STR = 1, HIT = .80, EXP = .75, CRIT = .55, MASTERY = .40, HASTE = .35, DPS = 1.2 },
	WARRIOR_FURY = { STR = 1, HIT = .80, EXP = .75, CRIT = .55, MASTERY = .45, HASTE = .35, DPS = 1.0 },
	WARRIOR_PROTECTION = { STR = .80, STA = .70, HIT = .60, EXP = .60, MASTERY = .55, PARRY = .50, DODGE = .45, CRIT = .30, HASTE = .15, ARMOR = .05, DPS = .3 },
	PALADIN_HOLY = { INT = 1, SPI = .65, MASTERY = .45, HASTE = .42, CRIT = .40 },
	PALADIN_PROTECTION = { STR = .70, STA = .70, HIT = .60, EXP = .60, HASTE = .60, MASTERY = .50, PARRY = .40, DODGE = .35, CRIT = .30, ARMOR = .05, DPS = .3 },
	PALADIN_RETRIBUTION = { STR = 1, HIT = .80, EXP = .75, MASTERY = .45, HASTE = .45, CRIT = .40, DPS = 1.2 },
	HUNTER_BEASTMASTERY = { AGI = 1, HIT = .80, EXP = .75, CRIT = .50, MASTERY = .45, HASTE = .40, RDPS = 1.0 },
	HUNTER_MARKSMANSHIP = { AGI = 1, HIT = .80, EXP = .75, CRIT = .50, HASTE = .45, MASTERY = .35, RDPS = 1.0 },
	HUNTER_SURVIVAL = { AGI = 1, HIT = .80, EXP = .75, CRIT = .50, MASTERY = .40, HASTE = .40, RDPS = 1.0 },
	ROGUE_ASSASSINATION = { AGI = 1, HIT = .80, EXP = .75, MASTERY = .50, CRIT = .45, HASTE = .45, DPS = .6 },
	ROGUE_COMBAT = { AGI = 1, HIT = .85, EXP = .80, HASTE = .50, MASTERY = .40, CRIT = .40, DPS = .9 },
	ROGUE_SUBTLETY = { AGI = 1, HIT = .80, EXP = .75, HASTE = .50, MASTERY = .45, CRIT = .45, DPS = .6 },
	PRIEST_DISCIPLINE = { INT = 1, SPI = .65, CRIT = .45, MASTERY = .45, HASTE = .35 },
	PRIEST_HOLY = { INT = 1, SPI = .65, MASTERY = .45, CRIT = .45, HASTE = .40 },
	PRIEST_SHADOW = { INT = 1, HIT = .85, SPI = .85, EXP = .84, HASTE = .60, CRIT = .45, MASTERY = .40 },
	DEATHKNIGHT_BLOOD = { STR = .70, STA = .80, MASTERY = .60, HIT = .50, EXP = .50, PARRY = .45, DODGE = .40, HASTE = .30, CRIT = .25, ARMOR = .05, DPS = .3 },
	DEATHKNIGHT_FROST = { STR = 1, HIT = .80, EXP = .70, MASTERY = .55, HASTE = .50, CRIT = .45, DPS = .8 },
	DEATHKNIGHT_UNHOLY = { STR = 1, HIT = .80, EXP = .70, HASTE = .55, MASTERY = .50, CRIT = .45, DPS = 1.0 },
	SHAMAN_ELEMENTAL = { INT = 1, HIT = .85, SPI = .85, EXP = .84, HASTE = .55, MASTERY = .45, CRIT = .40 },
	SHAMAN_ENHANCEMENT = { AGI = 1, HIT = .80, EXP = .75, MASTERY = .50, HASTE = .45, CRIT = .35, DPS = .8 },
	SHAMAN_RESTORATION = { INT = 1, SPI = .65, MASTERY = .45, HASTE = .45, CRIT = .40 },
	MAGE_ARCANE = { INT = 1, HIT = .85, EXP = .84, MASTERY = .55, HASTE = .50, CRIT = .40 },
	MAGE_FIRE = { INT = 1, HIT = .85, EXP = .84, CRIT = .55, HASTE = .50, MASTERY = .45 },
	MAGE_FROST = { INT = 1, HIT = .85, EXP = .84, HASTE = .55, CRIT = .45, MASTERY = .45 },
	WARLOCK_AFFLICTION = { INT = 1, HIT = .85, EXP = .84, HASTE = .60, MASTERY = .50, CRIT = .40 },
	WARLOCK_DEMONOLOGY = { INT = 1, HIT = .85, EXP = .84, HASTE = .60, MASTERY = .50, CRIT = .40 },
	WARLOCK_DESTRUCTION = { INT = 1, HIT = .85, EXP = .84, MASTERY = .55, CRIT = .48, HASTE = .47 }, -- Method MoP Classic: Maestría tras el golpe
	MONK_BREWMASTER = { AGI = .90, STA = .70, HIT = .60, EXP = .60, CRIT = .45, MASTERY = .40, HASTE = .30, DODGE = .20, PARRY = .15, ARMOR = .05, DPS = .4 },
	MONK_WINDWALKER = { AGI = 1, HIT = .80, EXP = .75, CRIT = .45, HASTE = .45, MASTERY = .40, DPS = 1.0 },
	MONK_MISTWEAVER = { INT = 1, SPI = .75, CRIT = .45, HASTE = .45, MASTERY = .35, HIT = .30, EXP = .30 },
	DRUID_BALANCE = { INT = 1, HIT = .85, SPI = .85, EXP = .84, HASTE = .60, MASTERY = .45, CRIT = .40 },
	DRUID_FERAL = { AGI = 1, HIT = .75, EXP = .75, CRIT = .50, MASTERY = .45, HASTE = .40 },
	DRUID_GUARDIAN = { AGI = .90, STA = .60, MASTERY = .50, HIT = .50, EXP = .50, DODGE = .40, HASTE = .30, CRIT = .30, ARMOR = .10 },
	DRUID_RESTORATION = { INT = 1, SPI = .70, HASTE = .55, MASTERY = .45, CRIT = .35 },
}

---------------------------------------------------------------------------
-- CATACLYSM CLASSIC (4.4.x) - principal = 1
---------------------------------------------------------------------------
ns.WEIGHTS.CATA = {
	WARRIOR_ARMS = { STR = 1, HIT = .65, EXP = .55, CRIT = .55, MASTERY = .45, HASTE = .30, DPS = 1.5 },
	WARRIOR_FURY = { STR = 1, HIT = .75, EXP = .60, CRIT = .50, MASTERY = .45, HASTE = .35, DPS = 1.2 },
	WARRIOR_PROTECTION = { STA = 1, MASTERY = .90, DODGE = .75, PARRY = .75, STR = .35, EXP = .30, HIT = .30, ARMOR = .05, AGI = .10, DPS = .3 },
	PALADIN_HOLY = { INT = 1, SPI = .65, HASTE = .50, MASTERY = .40, CRIT = .40 },
	PALADIN_PROTECTION = { STA = 1, MASTERY = .90, DODGE = .75, PARRY = .75, STR = .35, EXP = .35, HIT = .35, ARMOR = .05, DPS = .3 },
	PALADIN_RETRIBUTION = { STR = 1, HIT = .75, EXP = .65, MASTERY = .50, CRIT = .45, HASTE = .40, DPS = 1.5 },
	HUNTER_BEASTMASTERY = { AGI = 1, HIT = .65, CRIT = .50, MASTERY = .35, HASTE = .35, RDPS = 1.0 },
	HUNTER_MARKSMANSHIP = { AGI = 1, HIT = .65, CRIT = .50, MASTERY = .45, HASTE = .35, RDPS = 1.1 },
	HUNTER_SURVIVAL = { AGI = 1, HIT = .65, CRIT = .50, HASTE = .45, MASTERY = .40, RDPS = 1.0 },
	ROGUE_ASSASSINATION = { AGI = 1, HIT = .70, EXP = .55, MASTERY = .50, HASTE = .45, CRIT = .40, DPS = .6 },
	ROGUE_COMBAT = { AGI = 1, HIT = .75, EXP = .65, HASTE = .50, MASTERY = .45, CRIT = .40, DPS = .9 },
	ROGUE_SUBTLETY = { AGI = 1, HIT = .65, EXP = .55, HASTE = .45, CRIT = .45, MASTERY = .35, DPS = .6 },
	PRIEST_DISCIPLINE = { INT = 1, SPI = .60, MASTERY = .45, CRIT = .45, HASTE = .45 },
	PRIEST_HOLY = { INT = 1, SPI = .70, MASTERY = .45, HASTE = .45, CRIT = .40 },
	PRIEST_SHADOW = { INT = 1, HIT = .85, SPI = .85, HASTE = .60, CRIT = .50, MASTERY = .45 },
	DEATHKNIGHT_BLOOD = { STA = 1, MASTERY = .90, PARRY = .75, DODGE = .70, STR = .40, EXP = .40, HIT = .35, ARMOR = .05, DPS = .3 },
	DEATHKNIGHT_FROST = { STR = 1, HIT = .70, MASTERY = .55, EXP = .50, HASTE = .45, CRIT = .40, DPS = 1.0 },
	DEATHKNIGHT_UNHOLY = { STR = 1, HIT = .65, HASTE = .50, EXP = .45, MASTERY = .45, CRIT = .45, DPS = 1.3 },
	SHAMAN_ELEMENTAL = { INT = 1, HIT = .85, SPI = .85, HASTE = .60, MASTERY = .50, CRIT = .40 },
	SHAMAN_ENHANCEMENT = { AGI = 1, HIT = .80, EXP = .60, MASTERY = .55, HASTE = .40, CRIT = .40, DPS = .8 },
	SHAMAN_RESTORATION = { INT = 1, SPI = .70, HASTE = .60, MASTERY = .45, CRIT = .40 },
	MAGE_ARCANE = { INT = 1, HIT = .85, MASTERY = .55, HASTE = .50, CRIT = .40 },
	MAGE_FIRE = { INT = 1, HIT = .85, CRIT = .55, HASTE = .55, MASTERY = .45 },
	MAGE_FROST = { INT = 1, HIT = .85, HASTE = .55, CRIT = .45, MASTERY = .40 },
	WARLOCK_AFFLICTION = { INT = 1, HIT = .85, HASTE = .60, MASTERY = .50, CRIT = .40 },
	WARLOCK_DEMONOLOGY = { INT = 1, HIT = .85, HASTE = .60, MASTERY = .45, CRIT = .40 },
	WARLOCK_DESTRUCTION = { INT = 1, HIT = .85, HASTE = .55, CRIT = .50, MASTERY = .45 },
	DRUID_BALANCE = { INT = 1, HIT = .85, SPI = .85, HASTE = .60, CRIT = .45, MASTERY = .45 },
	DRUID_FERAL = { AGI = 1, MASTERY = .55, HIT = .50, EXP = .45, STR = .45, CRIT = .40, HASTE = .35 },
	DRUID_GUARDIAN = { STA = 1, AGI = .90, MASTERY = .60, DODGE = .70, ARMOR = .10, EXP = .30, HIT = .30, STR = .10 },
	DRUID_RESTORATION = { INT = 1, SPI = .70, HASTE = .60, MASTERY = .45, CRIT = .35 },
}

---------------------------------------------------------------------------
-- WRATH OF THE LICH KING CLASSIC (3.4.x) - AP = 1 / SP = 1
---------------------------------------------------------------------------
ns.WEIGHTS.WRATH = {
	WARRIOR_ARMS = { STR = 2.4, AGI = 1.3, AP = 1, CRIT = 1.9, HIT = 1.7, EXP = 1.6, ARP = 1.8, HASTE = 1.2, STA = .05, DPS = 7 },
	WARRIOR_FURY = { STR = 2.5, AGI = 1.4, AP = 1, CRIT = 2.0, HIT = 1.9, EXP = 1.7, ARP = 1.9, HASTE = 1.3, DPS = 6 },
	WARRIOR_PROTECTION = { STA = 1.5, DEF = 1.8, DODGE = 1.15, PARRY = 1.05, BLOCK = .6, BLOCKVALUE = .55, ARMOR = .1, AGI = .85, STR = .55, HIT = .6, EXP = .75, DPS = 1.5 },
	PALADIN_HOLY = { SP = 1, INT = 1.1, MP5 = 1.1, HASTE = .8, CRIT = .7, SPI = .05, STA = .1 },
	PALADIN_PROTECTION = { STA = 1.5, DEF = 1.8, DODGE = 1.15, PARRY = 1.05, BLOCK = .7, BLOCKVALUE = .65, ARMOR = .1, AGI = .85, STR = .7, EXP = .8, HIT = .75, SP = .25, DPS = 1.5 },
	PALADIN_RETRIBUTION = { STR = 2.3, AGI = 1.0, AP = 1, CRIT = 1.6, HIT = 1.9, EXP = 1.7, HASTE = 1.2, ARP = 1.0, SP = .3, INT = .2, DPS = 8 },
	HUNTER_BEASTMASTERY = { AGI = 1.1, RAP = 1, AP = 1, CRIT = 1.0, HIT = 1.9, HASTE = 1.0, ARP = .9, INT = .3, RDPS = 3.0 },
	HUNTER_MARKSMANSHIP = { AGI = 1.25, RAP = 1, AP = 1, CRIT = 1.1, HIT = 2.0, HASTE = .9, ARP = 1.4, INT = .3, RDPS = 3.2 },
	HUNTER_SURVIVAL = { AGI = 1.4, RAP = 1, AP = 1, CRIT = 1.15, HIT = 2.0, HASTE = 1.0, ARP = .8, INT = .3, RDPS = 3.0 },
	ROGUE_ASSASSINATION = { AGI = 1.35, STR = 1.1, AP = 1, CRIT = 1.15, HIT = 1.6, EXP = 1.4, HASTE = 1.3, ARP = .95, DPS = 3.5 },
	ROGUE_COMBAT = { AGI = 1.35, STR = 1.1, AP = 1, CRIT = 1.1, HIT = 1.7, EXP = 1.6, HASTE = 1.4, ARP = 1.3, DPS = 4.5 },
	ROGUE_SUBTLETY = { AGI = 1.35, STR = 1.1, AP = 1, CRIT = 1.15, HIT = 1.5, EXP = 1.4, HASTE = 1.2, ARP = 1.0, DPS = 3.5 },
	PRIEST_DISCIPLINE = { SP = 1, INT = .8, SPI = .6, HASTE = .75, CRIT = .6, MP5 = .75, STA = .1 },
	PRIEST_HOLY = { SP = 1, SPI = .85, INT = .6, HASTE = .8, CRIT = .5, MP5 = .75, STA = .1 },
	PRIEST_SHADOW = { SP = 1, HIT = 1.3, HASTE = 1.0, CRIT = .6, SPI = .4, INT = .2, STA = .05 },
	DEATHKNIGHT_BLOOD = { STA = 1.5, DEF = 1.8, PARRY = 1.15, DODGE = 1.05, ARMOR = .1, STR = .95, AGI = .6, EXP = .85, HIT = .75, AP = .15, DPS = 2 },
	DEATHKNIGHT_FROST = { STR = 2.5, AP = 1, CRIT = 1.4, HIT = 1.8, EXP = 1.5, HASTE = 1.3, ARP = 1.4, AGI = .4, DPS = 5 },
	DEATHKNIGHT_UNHOLY = { STR = 2.5, AP = 1, CRIT = 1.2, HIT = 1.7, EXP = 1.2, HASTE = 1.5, ARP = .9, AGI = .3, DPS = 5.5 },
	SHAMAN_ELEMENTAL = { SP = 1, HIT = 1.2, HASTE = .85, CRIT = .7, INT = .3, MP5 = .6, STA = .05 },
	SHAMAN_ENHANCEMENT = { AP = 1, AGI = 1.3, STR = 1.1, INT = .8, SP = .7, CRIT = 1.1, HIT = 1.8, EXP = 1.3, HASTE = 1.3, ARP = .4, DPS = 5 },
	SHAMAN_RESTORATION = { SP = 1, INT = .6, MP5 = 1.1, HASTE = .9, CRIT = .6, STA = .05 },
	MAGE_ARCANE = { SP = 1, HIT = 1.2, HASTE = .9, CRIT = .7, INT = .5, SPI = .55 },
	MAGE_FIRE = { SP = 1, HIT = 1.2, CRIT = .8, HASTE = .9, INT = .4, SPI = .3 },
	MAGE_FROST = { SP = 1, HIT = 1.2, HASTE = .85, CRIT = .65, INT = .3, SPI = .2 },
	WARLOCK_AFFLICTION = { SP = 1, HIT = 1.3, HASTE = .95, CRIT = .5, SPI = .4, INT = .3, STA = .05 },
	WARLOCK_DEMONOLOGY = { SP = 1, HIT = 1.2, HASTE = .85, CRIT = .65, SPI = .4, INT = .3, STA = .05 },
	WARLOCK_DESTRUCTION = { SP = 1, HIT = 1.2, HASTE = .95, CRIT = .8, SPI = .4, INT = .3, STA = .05 },
	DRUID_BALANCE = { SP = 1, HIT = 1.2, HASTE = .95, CRIT = .8, INT = .4, SPI = .35 },
	DRUID_FERAL = { AGI = 1.25, STR = 2.4, AP = 1, FERALAP = 1, CRIT = 1.0, HIT = 1.4, EXP = 1.3, HASTE = .6, ARP = 1.5, STA = .05 },
	DRUID_GUARDIAN = { STA = 1.6, AGI = 1.4, ARMOR = .18, DODGE = 1.25, DEF = .4, HIT = .5, EXP = .6, STR = .55, AP = .2, FERALAP = .2, CRIT = .3, HASTE = .2 },
	DRUID_RESTORATION = { SP = 1, SPI = .8, HASTE = .9, INT = .5, MP5 = .6, CRIT = .3, STA = .05 },
}

---------------------------------------------------------------------------
-- THE BURNING CRUSADE CLASSIC (2.5.x) - AP = 1 / SP = 1 / Sanación = 1
---------------------------------------------------------------------------
ns.WEIGHTS.TBC = {
	WARRIOR_ARMS = { STR = 2.2, AGI = 1.4, AP = 1, CRIT = 2.0, HIT = 2.4, EXP = 2.3, HASTE = 1.6, ARP = .35, STA = .1, DPS = 12 },
	WARRIOR_FURY = { STR = 2.2, AGI = 1.5, AP = 1, CRIT = 2.1, HIT = 2.6, EXP = 2.4, HASTE = 1.8, ARP = .35, STA = .1, DPS = 12 },
	WARRIOR_PROTECTION = { STA = 1.5, DEF = 1.8, DODGE = 1.3, PARRY = 1.2, BLOCK = .9, BLOCKVALUE = .6, ARMOR = .12, AGI = 1.0, STR = .6, HIT = .7, EXP = .9, AP = .15, DPS = 2 },
	PALADIN_HOLY = { HEAL = 1, SP = 1, INT = 1.0, MP5 = 1.6, SPELLCRIT = .9, SPELLHASTE = .7, SPI = .1, STA = .1 },
	PALADIN_PROTECTION = { STA = 1.5, DEF = 1.8, SP = 1.2, HOLY = 1.2, SPELLDMG = 1.2, DODGE = 1.3, PARRY = 1.2, BLOCK = 1.0, BLOCKVALUE = .7, ARMOR = .12, AGI = .9, STR = .5, INT = .4, SPELLHIT = .6, EXP = .5, HIT = .4, DPS = 2 },
	PALADIN_RETRIBUTION = { STR = 2.2, AGI = 1.1, AP = 1, CRIT = 2.0, HIT = 2.5, EXP = 2.4, HASTE = 1.5, SP = .3, ARP = .3, INT = .3, STA = .1, DPS = 14 },
	HUNTER_BEASTMASTERY = { AGI = 1.65, RAP = 1, AP = 1, CRIT = 1.4, HIT = 1.8, HASTE = 1.3, ARP = .25, INT = .4, STA = .1, MP5 = 1.0, RDPS = 4.5, DPS = .2 },
	HUNTER_MARKSMANSHIP = { AGI = 1.75, RAP = 1, AP = 1, CRIT = 1.5, HIT = 1.8, HASTE = 1.2, ARP = .3, INT = .4, MP5 = 1.0, RDPS = 5, DPS = .2 },
	HUNTER_SURVIVAL = { AGI = 2.0, RAP = 1, AP = 1, CRIT = 1.5, HIT = 1.8, HASTE = 1.2, ARP = .25, INT = .4, MP5 = 1.0, RDPS = 4.5, DPS = .2 },
	ROGUE_ASSASSINATION = { AGI = 2.0, STR = 1.1, AP = 1, CRIT = 1.9, HIT = 2.3, EXP = 2.2, HASTE = 1.6, ARP = .3, DPS = 8, STA = .1 },
	ROGUE_COMBAT = { AGI = 2.0, STR = 1.1, AP = 1, CRIT = 1.8, HIT = 2.6, EXP = 2.4, HASTE = 1.8, ARP = .35, DPS = 10, STA = .1 },
	ROGUE_SUBTLETY = { AGI = 2.0, STR = 1.1, AP = 1, CRIT = 1.7, HIT = 2.2, EXP = 2.1, HASTE = 1.6, ARP = .3, DPS = 9, STA = .1 },
	PRIEST_DISCIPLINE = { HEAL = 1, SP = 1, MP5 = 1.6, INT = .6, SPI = .4, SPELLCRIT = .5, SPELLHASTE = .6, STA = .1 },
	PRIEST_HOLY = { HEAL = 1, SP = 1, MP5 = 1.5, SPI = .65, INT = .55, SPELLCRIT = .45, SPELLHASTE = .6, STA = .1 },
	PRIEST_SHADOW = { SP = 1, SHADOW = 1, SPELLDMG = 1, SPELLHIT = 1.3, SPELLHASTE = 1.0, SPELLCRIT = .5, INT = .25, SPI = .25, STA = .15, MP5 = .6 },
	SHAMAN_ELEMENTAL = { SP = 1, NATURE = 1, SPELLDMG = 1, FIRE = .3, SPELLHIT = 1.3, SPELLCRIT = .9, SPELLHASTE = 1.0, INT = .35, MP5 = .9, STA = .1 },
	SHAMAN_ENHANCEMENT = { STR = 2.1, AGI = 1.6, AP = 1, CRIT = 1.8, HIT = 2.5, EXP = 2.4, HASTE = 1.7, ARP = .3, INT = .5, STA = .1, DPS = 10 },
	SHAMAN_RESTORATION = { HEAL = 1, SP = 1, MP5 = 1.7, INT = .7, SPELLCRIT = .6, SPELLHASTE = .7, SPI = .1, STA = .1 },
	MAGE_ARCANE = { SP = 1, ARCANE = 1, SPELLDMG = 1, FROST = .2, SPELLHIT = 1.25, SPELLCRIT = .75, SPELLHASTE = 1.0, INT = .8, SPI = .35, STA = .05 },
	MAGE_FIRE = { SP = 1, FIRE = 1, SPELLDMG = 1, SPELLHIT = 1.3, SPELLCRIT = .95, SPELLHASTE = .9, INT = .4, SPI = .1, STA = .05 },
	MAGE_FROST = { SP = 1, FROST = 1, SPELLDMG = 1, SPELLHIT = 1.25, SPELLCRIT = .75, SPELLHASTE = .85, INT = .35, SPI = .1, STA = .05 },
	WARLOCK_AFFLICTION = { SP = 1, SHADOW = 1, SPELLDMG = 1, SPELLHIT = 1.3, SPELLCRIT = .5, SPELLHASTE = .9, INT = .3, SPI = .1, STA = .15 },
	WARLOCK_DEMONOLOGY = { SP = 1, SHADOW = 1, SPELLDMG = 1, FIRE = .3, SPELLHIT = 1.3, SPELLCRIT = .7, SPELLHASTE = .9, INT = .3, STA = .2 },
	WARLOCK_DESTRUCTION = { SP = 1, SHADOW = 1, SPELLDMG = 1, FIRE = .4, SPELLHIT = 1.3, SPELLCRIT = .85, SPELLHASTE = 1.0, INT = .3, STA = .15 },
	DRUID_BALANCE = { SP = 1, ARCANE = .7, NATURE = .7, SPELLDMG = 1, SPELLHIT = 1.3, SPELLCRIT = .9, SPELLHASTE = .9, INT = .5, SPI = .2, MP5 = .8, STA = .05 },
	DRUID_FERAL = { STR = 2.4, AGI = 1.7, AP = 1, FERALAP = 1, CRIT = 1.6, HIT = 2.0, EXP = 1.9, HASTE = .6, ARP = .35, STA = .1 },
	DRUID_GUARDIAN = { STA = 1.6, AGI = 1.2, ARMOR = .18, DODGE = 1.4, DEF = .9, RES = .8, HIT = .6, EXP = .8, STR = .5, AP = .2, FERALAP = .2, CRIT = .3 },
	DRUID_RESTORATION = { HEAL = 1, SP = 1, SPI = .9, INT = .6, MP5 = 1.4, SPELLHASTE = .7, SPELLCRIT = .3, STA = .1 },
}

---------------------------------------------------------------------------
-- CLASSIC ERA / HARDCORE / ANNIVERSARY (1.15.x) - % de golpe y crítico
---------------------------------------------------------------------------
ns.WEIGHTS.VANILLA = {
	WARRIOR_ARMS = { STR = 2.0, AGI = 1.25, AP = 1, CRITPCT = 26, HITPCT = 30, STA = .15, ARMOR = .01, DPS = 14, WEAPONSKILL = 8 },
	WARRIOR_FURY = { STR = 2.0, AGI = 1.3, AP = 1, CRITPCT = 28, HITPCT = 34, STA = .15, ARMOR = .01, DPS = 14, WEAPONSKILL = 10 },
	-- (4.1, Icy Veins y Warcraft Tavern Classic) Defensa hasta 440 > Aguante > Golpe (amenaza) > Agilidad = Esquiva > Parada > Valor de bloqueo
	WARRIOR_PROTECTION = { STA = 1.4, DEF = 1.6, DODGEPCT = 10, PARRYPCT = 9, BLOCKPCT = 3, BLOCKVALUE = .4, ARMOR = .12, AGI = .8, STR = .55, HITPCT = 14, AP = .2, CRITPCT = 4, DPS = 3 },
	PALADIN_HOLY = { HEAL = 1, SP = 1, MP5 = 2.2, INT = .55, SPELLCRITPCT = 11, SPI = .15, STA = .1 },
	PALADIN_PROTECTION = { STA = 1.4, DEF = 1.5, SP = .8, HOLY = .8, BLOCKVALUE = .35, BLOCKPCT = 3, DODGEPCT = 10, PARRYPCT = 9, ARMOR = .11, INT = .35, STR = .35, AGI = .6, HITPCT = 8 },
	PALADIN_RETRIBUTION = { STR = 2.0, AGI = 1.2, AP = 1, CRITPCT = 28, HITPCT = 30, SP = .35, HOLY = .35, INT = .25, STA = .15, DPS = 15, WEAPONSKILL = 8 },
	HUNTER_BEASTMASTERY = { AGI = 2.3, RAP = 1, AP = 1, CRITPCT = 28, HITPCT = 30, INT = .35, STA = .15, MP5 = .6, RDPS = 12, DPS = .5 },
	HUNTER_MARKSMANSHIP = { AGI = 2.4, RAP = 1, AP = 1, CRITPCT = 28, HITPCT = 32, INT = .35, STA = .15, MP5 = .6, RDPS = 12, DPS = .5 },
	HUNTER_SURVIVAL = { AGI = 2.6, RAP = 1, AP = 1, CRITPCT = 28, HITPCT = 30, INT = .35, STA = .2, MP5 = .6, RDPS = 11, DPS = 1 },
	ROGUE_ASSASSINATION = { AGI = 1.85, STR = 1.0, AP = 1, CRITPCT = 28, HITPCT = 32, STA = .1, DPS = 12, WEAPONSKILL = 6 },
	ROGUE_COMBAT = { AGI = 1.85, STR = 1.0, AP = 1, CRITPCT = 26, HITPCT = 34, STA = .1, DPS = 14, WEAPONSKILL = 10 },
	ROGUE_SUBTLETY = { AGI = 1.85, STR = 1.0, AP = 1, CRITPCT = 24, HITPCT = 30, STA = .1, DPS = 12, WEAPONSKILL = 6 },
	PRIEST_DISCIPLINE = { HEAL = 1, SP = 1, MP5 = 2.2, INT = .6, SPI = .5, SPELLCRITPCT = 8, STA = .1, RDPS = .5 },
	PRIEST_HOLY = { HEAL = 1, SP = 1, MP5 = 2.0, INT = .55, SPI = .8, SPELLCRITPCT = 6, STA = .1, RDPS = .5 },
	PRIEST_SHADOW = { SP = 1, SHADOW = 1, SPELLHITPCT = 14, SPELLCRITPCT = 2, INT = .3, SPI = .25, STA = .2, MP5 = .8, RDPS = 1 },
	SHAMAN_ELEMENTAL = { SP = 1, NATURE = 1, FIRE = .25, FROST = .1, SPELLCRITPCT = 12, SPELLHITPCT = 14, INT = .35, MP5 = 1.0, SPI = .05, STA = .15 },
	SHAMAN_ENHANCEMENT = { STR = 2.0, AGI = 1.2, AP = 1, CRITPCT = 26, HITPCT = 30, INT = .3, STA = .15, MP5 = .5, DPS = 15, WEAPONSKILL = 8 },
	SHAMAN_RESTORATION = { HEAL = 1, SP = 1, MP5 = 2.5, INT = .6, SPELLCRITPCT = 9, SPI = .15, STA = .1 },
	MAGE_ARCANE = { SP = 1, ARCANE = 1, FIRE = .3, FROST = .3, SPELLCRITPCT = 10, SPELLHITPCT = 15, INT = .45, SPI = .25, MP5 = .8, STA = .1, RDPS = 1 },
	MAGE_FIRE = { SP = 1, FIRE = 1, SPELLCRITPCT = 13, SPELLHITPCT = 15, INT = .35, SPI = .1, MP5 = .6, STA = .1, RDPS = 1 },
	MAGE_FROST = { SP = 1, FROST = 1, SPELLCRITPCT = 10, SPELLHITPCT = 15, INT = .3, SPI = .1, MP5 = .6, STA = .15, RDPS = 1 },
	WARLOCK_AFFLICTION = { SP = 1, SHADOW = 1, SPELLHITPCT = 15, SPELLCRITPCT = 6, INT = .25, SPI = .1, STA = .35, MP5 = .4, RDPS = 1 },
	WARLOCK_DEMONOLOGY = { SP = 1, SHADOW = 1, FIRE = .3, SPELLHITPCT = 15, SPELLCRITPCT = 8, INT = .3, STA = .35, SPI = .1, RDPS = 1 },
	WARLOCK_DESTRUCTION = { SP = 1, SHADOW = 1, FIRE = .4, SPELLHITPCT = 15, SPELLCRITPCT = 10, INT = .3, STA = .3, SPI = .05, RDPS = 1 },
	DRUID_BALANCE = { SP = 1, ARCANE = .7, NATURE = .7, SPELLCRITPCT = 11, SPELLHITPCT = 15, INT = .4, SPI = .15, MP5 = 1.0, STA = .1 },
	DRUID_FERAL = { STR = 2.0, AGI = 2.2, AP = 1, FERALAP = 1, CRITPCT = 26, HITPCT = 30, STA = .15, INT = .1 },
	-- (4.1) El oso no se vuelve inmune a críticos con Defensa en Classic: Armadura > Aguante > Agilidad > Defensa
	DRUID_GUARDIAN = { STA = 1.1, AGI = 1.0, ARMOR = .17, DEF = .75, DODGEPCT = 11, STR = .5, AP = .25, FERALAP = .25, HITPCT = 8, CRITPCT = 3 },
	DRUID_RESTORATION = { HEAL = 1, SP = 1, MP5 = 2.2, INT = .55, SPI = .55, SPELLCRITPCT = 7, STA = .1 },
}

---------------------------------------------------------------------------
-- WORLD OF WARCRAFT: FOREVER (1.60.x, noviembre 2026)
-- Base Classic Era + cambios de Forever: golpe y crítico fusionados (una sola
-- estadística para físico y hechizos), Pericia nueva (en %), Celeridad en %,
-- y el poder de sanación incluye 1/3 del daño con hechizos. Pesos revisados
-- especialización a especialización con las guías publicadas tras el
-- lanzamiento (nov 2026): Icy Veins, Method, Mobalytics, Warcraft Tavern,
-- wow.gg y MythicSim. Ver SPEC_NOTES.FOREVER y docs/GearAdvisor_SOURCES.md.
---------------------------------------------------------------------------
do
	local F = {}
	for spec, w in pairs(ns.WEIGHTS.VANILLA) do
		local def = ns.SPECS[spec]
		local t = ns.CopyTable(w)
		-- Golpe/crítico fusionados: una sola estadística; se queda el mayor de los dos pesos
		if t.SPELLHITPCT then t.HITPCT = math.max(t.HITPCT or 0, t.SPELLHITPCT); t.SPELLHITPCT = nil end
		if t.SPELLCRITPCT then t.CRITPCT = math.max(t.CRITPCT or 0, t.SPELLCRITPCT); t.SPELLCRITPCT = nil end
		local melee = def and (def.cap == "melee" or def.cap == "tank")
		if melee and (t.AP or t.FERALAP) then
			-- Pericia: quita esquivas (tope 6.5 %); casi tan valiosa como el golpe por detrás del jefe
			t.EXPPCT = ns.Round((t.HITPCT or 20) * 0.9, 1)
			t.HASTEPCT = ns.Round((t.CRITPCT or 20) * 0.70, 1)
		elseif def and def.role == "DAMAGER" then
			-- A distancia y lanzadores: sin pericia (sus ataques no se esquivan)
			t.HASTEPCT = ns.Round((t.CRITPCT or 10) * 0.80, 1)
		elseif def and def.role == "HEALER" then
			t.SPELLDMG = 0.33 -- 1/3 del daño con hechizos cuenta como sanación
			t.HASTEPCT = ns.Round((t.CRITPCT or 8) * 0.9, 1)
		end
		F[spec] = t
	end

	-- Ajustes por especialización con las guías publicadas para Forever
	local function adj(spec, over)
		local t = F[spec]
		if t then for k, v in pairs(over) do t[k] = (v ~= 0) and v or nil end end
	end

	-- Guerrero (Icy Veins Forever): DPS del arma > Golpe 8 % > Pericia 6.5 % > Crítico > Fuerza
	adj("WARRIOR_FURY", { DPS = 16, HITPCT = 36, EXPPCT = 28, CRITPCT = 26, HASTEPCT = 14, WEAPONSKILL = 8 })
	adj("WARRIOR_ARMS", { DPS = 16, HITPCT = 34, EXPPCT = 28, CRITPCT = 26, HASTEPCT = 13, WEAPONSKILL = 8 })
	-- Protección al 60: consenso de 9 guías de Forever (Method, Icy Veins, Mobalytics x2, wow.gg,
	-- wowforeverbislist, Conquest Capped, Leprestore, Foreverhispano; nov 2026). Puesto medio:
	--   Aguante (1.º en 6 de 9) > Pericia 6.5 % (2.º-3.º en 6) > Defensa 440 (1.º-2.º en 3,
	--   4.º-5.º en 3; Anticipación da +20 y el tope cuesta menos) > Golpe 8 % (siempre detrás de
	--   la Pericia) > Armadura (2.º defensivo en 3) > Agilidad > Crítico > Fuerza > Valor de
	--   bloqueo > Esquiva/Parada > Pericia de 6.5 a 14 % (a medio valor).
	-- Valores de referencia: EP de wowforeverbislist (Aguante = 1: Pericia 20.17/1 %, Golpe 9.83/1 %,
	-- Crítico 7.06/1 %, Agilidad .57, Fuerza .54, Valor de bloqueo .52), escalados a Aguante = 1.2.
	-- 4.1: escalado para que el orden que ves (por punto de objeto) sea el del consenso; antes el
	-- % de bloqueo salía el primero y el Aguante el cuarto
	-- (4.8.2) Poder de ataque coherente con la Fuerza: 1 de Fuerza = 2 de poder de ataque + 0,05 de valor de
	-- bloqueo (Classic), así que PA = (0,75 - 0,45 / 20) / 2 = 0,36 (antes 0,2: la Fuerza valía 1,8 veces
	-- lo que da)
	adj("WARRIOR_PROTECTION", { STA = 2.1, EXPPCT = 20, DEF = 1.85, HITPCT = 20, ARMOR = .15, AGI = .9,
		CRITPCT = 10, STR = .75, BLOCKVALUE = .45, DODGEPCT = 7, PARRYPCT = 6.5, BLOCKPCT = 2.5, HASTEPCT = 0, AP = .36 })

	-- Pícaro (Icy Veins Forever): Pericia ~ Golpe por detrás del jefe; los golpes blancos
	-- con dos armas aprovechan el golpe hasta el 27 %
	-- 4.1 (Icy Veins, MythicSim, Conquest Capped): Golpe 8 % > Pericia 6.5 % > Agilidad > Crítico > Celeridad;
	-- Asesinato: el golpe por encima del 8 % sigue sirviendo a los venenos (la pericia no);
	-- Sutileza: el PA en bruto rinde más que la Agilidad (1 PA por punto de Agilidad o Fuerza)
	adj("ROGUE_COMBAT", { DPS = 14, HITPCT = 36, EXPPCT = 28, CRITPCT = 21, HASTEPCT = 12, WEAPONSKILL = 8 })
	adj("ROGUE_ASSASSINATION", { DPS = 12, HITPCT = 36, EXPPCT = 26, CRITPCT = 22, HASTEPCT = 11 })
	adj("ROGUE_SUBTLETY", { DPS = 12, HITPCT = 32, EXPPCT = 29, CRITPCT = 20, HASTEPCT = 10, AP = 1.05 })

	-- Paladín Reprensión (Method): Golpe 8 % > Pericia 6.5 % > Poder con hechizos > Fuerza = PA
	-- > Intelecto > Crítico (los sellos escalan sobre todo con poder con hechizos)
	adj("PALADIN_RETRIBUTION", { DPS = 16, HITPCT = 34, EXPPCT = 27, SP = 2.2, HOLY = 2.2, STR = 2.0,
		INT = .5, CRITPCT = 14, HASTEPCT = 8, WEAPONSKILL = 6 })
	-- Protección (consenso de Method, wowforeverbislist, MythicSim, wow.gg, Mobalytics e Icy Veins):
	-- Defensa 440 y Aguante arriba (1.º-2.º en 4 de 5) > Poder con hechizos > Golpe 8 % = Pericia >
	-- Bloqueo > Fuerza > Intelecto
	-- (4.1: Icy Veins pone el Aguante delante de la Defensa; escalado para que el % de bloqueo no salga el primero)
	-- (4.4.1) Icy Veins: Aguante primero y Poder con hechizos para el daño; las guías que citan a Icy Veins
	-- (Timesaver) ponen el Intelecto por delante de la Fuerza
	adj("PALADIN_PROTECTION", { STA = 2.1, DEF = 1.9, SP = 1.4, HOLY = 1.4, INT = .95, STR = .9,
		HITPCT = 18, EXPPCT = 15, BLOCKPCT = 6, DODGEPCT = 8, PARRYPCT = 7, BLOCKVALUE = .35, HASTEPCT = 0, DPS = 6 })
	-- Sagrado (consenso de Conquest Capped, Method, wow.gg, WoW Handbook y Sportskeeda):
	-- Sanación > Intelecto > Crítico > MP5 > Espíritu (Handbook: Crítico 7/1 %, MP5 .7, Int .45)
	adj("PALADIN_HOLY", { INT = .9, MP5 = 1.3, SPI = .3, CRITPCT = 10, HASTEPCT = 4 })

	-- Cazador (consenso de Mobalytics, MythicSim, WoW Handbook, WoW Vendor e Icy Veins): arma a
	-- distancia > Golpe 8 % > Agilidad > Crítico (solo Handbook pone el crítico primero).
	-- Sin pericia: los disparos no se esquivan; la mascota hereda el 100 % del crítico
	-- 4.1 (MythicSim BM): Golpe > Agilidad > Crítico > Pericia (para la mascota) > Intelecto > Celeridad
	adj("HUNTER_BEASTMASTERY", { HITPCT = 32, CRITPCT = 26, EXPPCT = 12, HASTEPCT = 4 })
	adj("HUNTER_MARKSMANSHIP", { HITPCT = 32, CRITPCT = 27, EXPPCT = 10, HASTEPCT = 4 })
	-- (4.4.1, Icy Veins como fuente principal) Supervivencia: Golpe 8 % > Crítico > Agilidad > PA > daño del
	-- arma; en Forever la mascota hereda el 100 % de tu crítico
	adj("HUNTER_SURVIVAL", { HITPCT = 32, CRITPCT = 31.5, EXPPCT = 12, HASTEPCT = 4 })

	-- Chamán Mejora (Method, tras el arreglo en vivo del 12 nov 2026: Destreza mental da menos
	-- poder de ataque por Intelecto y la Fuerza vuelve a ser la mejor):
	-- Golpe 8 % > Fuerza > Intelecto > Crítico = Agilidad > Espíritu = MP5
	adj("SHAMAN_ENHANCEMENT", { DPS = 15, HITPCT = 32, EXPPCT = 24, INT = 1.3, SP = .7, SPELLDMG = .7,
		STR = 2.0, CRITPCT = 14.5, AGI = 1.2, HASTEPCT = 8, WEAPONSKILL = 6, MP5 = .6 })
	-- Elemental (Icy Veins): Poder con hechizos > Golpe 17 % (los talentos ya dan 5 %) > Crítico
	-- (4.4.1) Icy Veins aún sin lista al 60: Method, Wowhead, Mobalytics, MythicSim y Conquest Capped ponen el
	-- Intelecto por delante de MP5 y Espíritu
	adj("SHAMAN_ELEMENTAL", { HITPCT = 13.5, CRITPCT = 12.5, HASTEPCT = 6, INT = .45 })
	-- Restauración (neverff): Sanación > MP5 > Intelecto > Espíritu > Crítico
	-- 4.1: Icy Veins pone el Crítico justo detrás del poder de sanación; neverff, el MP5
	adj("SHAMAN_RESTORATION", { MP5 = 2.3, INT = .75, SPI = .3, CRITPCT = 11.5, HASTEPCT = 6 })

	-- Druida Feral gato (neverff/Icy Veins): Golpe > Crítico > Agilidad > Fuerza
	-- 4.1 (Icy Veins Forever): el DPS del arma se suma a tu daño en forma de gato/oso:
	-- DPS del arma > Pericia > Golpe 8 % > Agilidad > Fuerza (Crítico y PA, parecidos)
	adj("DRUID_FERAL", { DPS = 14, HITPCT = 31, EXPPCT = 33, CRITPCT = 26, HASTEPCT = 8 })
	-- Oso (Icy Veins): en Forever la Defensa 440 también hace al oso inmune a críticos
	adj("DRUID_GUARDIAN", { DEF = 1.3, STA = 1.1, AGI = 1.0, HITPCT = 8, EXPPCT = 7, DPS = 4, HASTEPCT = 0 })
	-- Equilibrio (wow.gg): Golpe 17 % > Crítico > Poder con hechizos > Intelecto
	adj("DRUID_BALANCE", { HITPCT = 15, CRITPCT = 14.5, HASTEPCT = 6 })
	-- 4.1 (Icy Veins): Sanación > Intelecto > Espíritu > MP5 (neverff ponía el Espíritu primero)
	adj("DRUID_RESTORATION", { MP5 = 1.8, SPI = .75, INT = .85, CRITPCT = 7, HASTEPCT = 5 })

	-- Sacerdote Sombras (Method/Mobalytics): Golpe 17 % > Poder con hechizos > Crítico
	-- (los DoT ahora pueden ser críticos: el crítico sube respecto a Classic)
	-- (4.4.1) Icy Veins aún sin lista al 60: Method, Wowhead y Conquest Capped: Golpe > Daño de las Sombras ~
	-- Crítico > Intelecto > Espíritu
	adj("PRIEST_SHADOW", { HITPCT = 15, CRITPCT = 11, HASTEPCT = 5, INT = .42 })
	-- Sanadores (Warcraft Tavern): Sanación > Intelecto > MP5 > Espíritu > Crítico
	adj("PRIEST_DISCIPLINE", { INT = 1.0, MP5 = 2.2, SPI = .6, CRITPCT = 6, HASTEPCT = 5.5 })
	-- Sagrado (Overgear, Icy Veins, Leprestore): Sanación > Intelecto > MP5 > Espíritu; el crítico, lo último
	-- 4.1 (wow.gg e Icy Veins): Sanación > MP5 > Espíritu > Intelecto > Crítico
	adj("PRIEST_HOLY", { INT = .6, MP5 = 2.2, SPI = .8, CRITPCT = 6, HASTEPCT = 5 })

	-- Mago: Golpe 16-17 % > Poder con hechizos > Crítico (Fuego el que más crítico quiere)
	-- (4.1: Icy Veins avisa de que la Celeridad vale poco en Forever: siempre detrás del Crítico)
	adj("MAGE_FIRE", { HITPCT = 15, CRITPCT = 13, HASTEPCT = 7 })
	adj("MAGE_FROST", { HITPCT = 15, CRITPCT = 11, HASTEPCT = 6.5 })
	adj("MAGE_ARCANE", { HITPCT = 15, CRITPCT = 10, HASTEPCT = 7 })

	-- Brujo (Icy Veins/MythicSim): Golpe 17 % > Poder con hechizos > Crítico/Celeridad según rama.
	-- Aflicción tras el rediseño de Devastar (10 nov 2026): el crítico sube (los DoT critican)
	-- y la celeridad cae al fondo (los DoT y Devastar no escalan con ella)
	adj("WARLOCK_AFFLICTION", { HITPCT = 15, CRITPCT = 9, HASTEPCT = 4 })
	adj("WARLOCK_DEMONOLOGY", { HITPCT = 15, CRITPCT = 9, HASTEPCT = 7 })
	adj("WARLOCK_DESTRUCTION", { HITPCT = 15, CRITPCT = 10, HASTEPCT = 7 })

	-- (4.9.0) Equilibrio de todas las especializaciones: cada peso que es criterio (no sale de la mecánica) queda en la
	-- media geométrica entre el de las guías (arriba) y una escala de referencia de nivel 60 corregida con los datos del
	-- cliente (crítico 14, golpe 10, esquiva 12, parada 15 y bloqueo 5 de índice por 1 %). No se tocan: golpe y pericia
	-- (tabla de ataque y topes), la Agilidad de guerrero, paladín y chamán (se calcula de su crítico, esquiva y armadura),
	-- la armadura de los tanques (fórmula), las resistencias ni la estadística de referencia (Fuerza o Agilidad, poder
	-- con hechizos, sanación o Aguante del tanque). Fuerza = 2 de poder de ataque (1 el pícaro). Si la Agilidad da poder de
	-- ataque (pícaro: 1 y 29 por 1 % de crítico; cazador: 2 a distancia y 52,9; druida felino: 1 y 20), sube o baja
	-- con lo que vale lo que da, conservando la prima de las guías. Ver docs/GearAdvisor_SOURCES.md.
	adj("DRUID_BALANCE", { CRITPCT = 13.5, HASTEPCT = 6.21, INT = 0.49, SPI = 0.324 })
	adj("DRUID_FERAL", { AP = 1.2, CRITPCT = 21.9, DPS = 13.6, FERALAP = 1.2, HASTEPCT = 7.8, INT = 0.148, STA = 0.315, STR = 2.39 })
	adj("DRUID_GUARDIAN", { AGI = 0.727, AP = 0.203, CRITPCT = 4.3, DEF = 1.13, DODGEPCT = 7.43, DPS = 4.69, FERALAP = 0.203, STR = 0.406 })
	adj("DRUID_RESTORATION", { HASTEPCT = 4.07, INT = 0.75, MP5 = 1.44, SPI = 0.787, STA = 0.091 })
	adj("HUNTER_BEASTMASTERY", { DPS = 1.52, HASTEPCT = 6.08, INT = 0.802, MP5 = 1.34, RDPS = 12.9, STA = 0.186 })
	adj("HUNTER_MARKSMANSHIP", { AGI = 2.62, AP = 1.15, CRITPCT = 23.3, DPS = 1.55, HASTEPCT = 5.55, INT = 0.82, MP5 = 1.37, RAP = 1.15, RDPS = 13.7, STA = 0.19 })
	adj("HUNTER_SURVIVAL", { AGI = 2.92, AP = 1.2, CRITPCT = 27.3, DPS = 3.95, HASTEPCT = 5.78, INT = 0.853, MP5 = 1.77, RAP = 1.2, RDPS = 13.1, STA = 0.395 })
	adj("MAGE_ARCANE", { CRITPCT = 9.17, HASTEPCT = 5.76, INT = 0.52, MP5 = 0.775, SPI = 0.354 })
	adj("MAGE_FIRE", { HASTEPCT = 6.79, INT = 0.397, MP5 = 0.671, SPI = 0.224 })
	adj("MAGE_FROST", { CRITPCT = 10.4, HASTEPCT = 5.73, INT = 0.367, MP5 = 0.671, SPI = 0.224, STA = 0.122 })
	adj("PALADIN_HOLY", { CRITPCT = 10.9, HASTEPCT = 4.82, INT = 1.29, MP5 = 1.55, SPI = 0.471, STA = 0.136 })
	adj("PALADIN_PROTECTION", { BLOCKPCT = 7.1, BLOCKVALUE = 0.332, DEF = 2.05, DODGEPCT = 11.9, DPS = 7.94, INT = 0.999, PARRYPCT = 11.5, STR = 0.869 })
	adj("PALADIN_RETRIBUTION", { CRITPCT = 16.6, DPS = 13.9, HASTEPCT = 5.67, INT = 0.775, STA = 0.3 })
	adj("PRIEST_DISCIPLINE", { CRITPCT = 9.17, HASTEPCT = 6.15, INT = 1.13, SPI = 0.926, STA = 0.12 })
	adj("PRIEST_HOLY", { CRITPCT = 9.17, HASTEPCT = 5.87, INT = 0.878, SPI = 1.07, STA = 0.12 })
	adj("PRIEST_SHADOW", { HASTEPCT = 5.11, INT = 0.458, MP5 = 1.1, SPI = 0.418, STA = 0.141 })
	adj("ROGUE_ASSASSINATION", { AGI = 2.1, AP = 1.22, CRITPCT = 22.6, DPS = 11.5, HASTEPCT = 10.7, STA = 0.236, STR = 1.22 })
	adj("ROGUE_COMBAT", { AGI = 2.13, AP = 1.22, CRITPCT = 22.1, DPS = 12.5, HASTEPCT = 11.2, STA = 0.236, STR = 1.22 })
	adj("ROGUE_SUBTLETY", { AGI = 2.12, AP = 1.25, CRITPCT = 21.6, DPS = 11.5, STA = 0.236, STR = 1.25 })
	adj("SHAMAN_ELEMENTAL", { HASTEPCT = 5.81, INT = 0.52, MP5 = 1.14, SPI = 0.2, STA = 0.122 })
	adj("SHAMAN_ENHANCEMENT", { CRITPCT = 19.1, DPS = 13.4, HASTEPCT = 8.78, INT = 1.25, MP5 = 1.2, STA = 0.3 })
	adj("SHAMAN_RESTORATION", { CRITPCT = 10.4, HASTEPCT = 6.29, INT = 0.913, MP5 = 1.89, SPI = 0.548, STA = 0.105 })
	adj("WARLOCK_AFFLICTION", { CRITPCT = 9.39, HASTEPCT = 5.07, INT = 0.387, MP5 = 0.632, SPI = 0.2, STA = 0.187 })
	adj("WARLOCK_DEMONOLOGY", { CRITPCT = 9.39, HASTEPCT = 6.27, INT = 0.424, SPI = 0.2, STA = 0.187 })
	adj("WARLOCK_DESTRUCTION", { CRITPCT = 11.2, INT = 0.424, SPI = 0.141, STA = 0.173 })
	adj("WARRIOR_ARMS", { CRITPCT = 24.9, DPS = 13.9, HASTEPCT = 11.2, STA = 0.3 })
	adj("WARRIOR_FURY", { CRITPCT = 24.1, DPS = 13.9, HASTEPCT = 12.5, STA = 0.3 })
	-- (Defensa sin equilibrar: el Aguante sigue siendo lo primero, como en Icy Veins)
	adj("WARRIOR_PROTECTION", { AP = 0.472, BLOCKPCT = 3.94, BLOCKVALUE = 0.575, CRITPCT = 10.8, DODGEPCT = 11.1, DPS = 5.61, PARRYPCT = 10.9, STR = 0.972 })

	-- (4.9.1) Lo que se puede medir en el cliente de Forever (foreverdb, simulador del juego con la mejor
	-- equipación de nivel 60 y artículos del 1 de diciembre de 2026):
	-- * Reprensión: su daño sale del arma (ataques automáticos 48 %, Sello de orden 29 % y Golpe sagrado 18 %, los
	--   dos según el daño del arma) y su prioridad no nombra el poder con hechizos: Fuerza por delante de él.
	-- * Daño de una escuela = parte del daño que hace esa escuela: Equilibrio (Cólera 66 %, Fuego lunar 19 %, Enjambre
	--   de insectos 15 %): Naturaleza 0,81 y Arcano 0,19; Elemental (Descarga de relámpagos 74 % y Sobrecarga 11 %,
	--   Choque de llamas 14 %): Naturaleza 0,86 y Fuego 0,14; Arcano (Misiles arcanos 70 %, Explosión arcana 25 %,
	--   varita 5 %): nada de Fuego ni Escarcha.
	-- * Sanadores: el daño con hechizos solo daña (no hay nada en el cliente que lo pase a sanación).
	-- * Desde el 1 de diciembre cada punto de Aguante da 15 de vida (antes 10) y en mazmorras de nivel 50+ se tiene
	--   ~35 % más de vida: la armadura de los tanques al 60 vale un 10 % menos en Aguante (1,35 x 10 / 15 = 0,9).
	adj("PALADIN_RETRIBUTION", { SP = 1.45, HOLY = 1.45 })
	adj("DRUID_BALANCE", { NATURE = 0.81, ARCANE = 0.19 })
	adj("SHAMAN_ELEMENTAL", { NATURE = 0.86, FIRE = 0.14, FROST = 0 })
	adj("MAGE_ARCANE", { FIRE = 0, FROST = 0 })
	for _, spec in ipairs({ "PALADIN_HOLY", "PRIEST_DISCIPLINE", "PRIEST_HOLY", "SHAMAN_RESTORATION", "DRUID_RESTORATION" }) do
		adj(spec, { SPELLDMG = 0 })
	end
	for _, spec in ipairs({ "WARRIOR_PROTECTION", "PALADIN_PROTECTION", "DRUID_GUARDIAN" }) do
		F[spec].ARMOR = ns.Round(F[spec].ARMOR * 0.9, 3)
	end
	-- (4.9.1) Lo que no se puede medir queda a no más de x1,5 ni a menos de x0,67 de la escala de referencia del 60
	-- corregida (lo que valía 0 entra a x0,7). En esa escala, antes de comparar, se corrige solo lo demostrado: índices
	-- del cliente; Fuerza = 2 de poder de ataque (+ valor de bloqueo / 20); en pícaro, cazador y felino, el poder de
	-- ataque que da la Agilidad; golpe >= (1 + c (m - 1)) / (m - 1) veces el crítico y pericia >= golpe (cuerpo a cuerpo);
	-- sin Parada para mago, sacerdote, brujo, druida y chamán; Transfusión de vida del brujo (10 de vida = 10 de maná);
	-- daño por escuela según el reparto del simulador; daño con hechizos "solo daño" = poder con hechizos para quien
	-- hace daño (antes no contaba para mago, brujo, sacerdote Sombras, Equilibrio ni Elemental). Supervivencia de los
	-- que no tanquean (armadura, Defensa, esquiva, parada, bloqueo; Agilidad del lanzador = 2 de armadura + esquiva),
	-- Espíritu, MP5, Aguante, Intelecto y DPS cuerpo a cuerpo del cazador, a la banda. Ver docs/GearAdvisor_SOURCES.md.
	adj("DRUID_BALANCE", { AGI = 0.035, ARMOR = 0.0035, DEF = 0.0525, DODGEPCT = 0.42, SPELLDMG = 1, SPI = 0.49 })
	adj("DRUID_FERAL", { ARMOR = 0.0257, DEF = 0.0965, DODGEPCT = 0.772, EXPPCT = 28, HEAL = 0.0322, HITPCT = 28, MP5 = 0.386, SP = 0.0322, SPI = 0.0643, STA = 0.386 })
	adj("DRUID_GUARDIAN", { HASTEPCT = 1.92, HEAL = 0.0192, INT = 0.077, MP5 = 0.231, NATURE = 0.0192, SP = 0.0192, SPI = 0.0385 })
	adj("DRUID_RESTORATION", { AGI = 0.0289, ARMOR = 0.00289, DEF = 0.0434, DODGEPCT = 0.347 })
	adj("HUNTER_BEASTMASTERY", { ARMOR = 0.00805, DEF = 0.121, DODGEPCT = 0.966, DPS = 3.22, EXPPCT = 1.67, HASTEPCT = 6.46, INT = 1.29, MP5 = 2.09, PARRYPCT = 1.21, SPI = 1.13 })
	adj("HUNTER_MARKSMANSHIP", { ARMOR = 0.00917, DEF = 0.138, DODGEPCT = 1.1, DPS = 3.67, EXPPCT = 1.9, HASTEPCT = 5.89, INT = 1.47, MP5 = 2.38, PARRYPCT = 1.38, SPI = 1.28 })
	adj("HUNTER_SURVIVAL", { ARMOR = 0.0102, DEF = 0.153, DODGEPCT = 1.23, DPS = 12.3, HASTEPCT = 6.57, INT = 1.64, MP5 = 4.09, PARRYPCT = 1.53, SPI = 0.715, STA = 0.613 })
	adj("MAGE_ARCANE", { AGI = 0.035, ARMOR = 0.0035, DEF = 0.0525, DODGEPCT = 0.42, SPELLDMG = 1 })
	adj("MAGE_FIRE", { AGI = 0.035, ARMOR = 0.0035, DEF = 0.0525, DODGEPCT = 0.42, SPELLDMG = 1, SPI = 0.35 })
	adj("MAGE_FROST", { AGI = 0.035, ARMOR = 0.0035, DEF = 0.0525, DODGEPCT = 0.42, SPELLDMG = 1, SPI = 0.35 })
	adj("PALADIN_HOLY", { AGI = 0.0648, ARMOR = 0.00648, BLOCKPCT = 0.0648, DEF = 0.0972, DODGEPCT = 0.778, PARRYPCT = 0.972, SPI = 0.519 })
	adj("PALADIN_PROTECTION", { AP = 0.426, CRITPCT = 12.3, HASTEPCT = 5.9, HOLY = 1.34, MP5 = 1.47, PARRYPCT = 13.2, SP = 1.34, SPELLDMG = 1.34, SPI = 0.0735 })
	adj("PALADIN_RETRIBUTION", { ARMOR = 0.007, DEF = 0.105, DODGEPCT = 0.84, INT = 0.84, MP5 = 1.4, PARRYPCT = 1.05, SPELLDMG = 1.45, SPI = 0.07, STA = 0.42 })
	adj("PRIEST_DISCIPLINE", { AGI = 0.05, ARMOR = 0.005, CRITPCT = 9.8, DEF = 0.075, DODGEPCT = 0.6, SPI = 1 })
	adj("PRIEST_HOLY", { AGI = 0.05, ARMOR = 0.005, CRITPCT = 9.8, DEF = 0.075, DODGEPCT = 0.6 })
	adj("PRIEST_SHADOW", { AGI = 0.035, ARMOR = 0.0035, DEF = 0.0525, DODGEPCT = 0.42, HITPCT = 16, SPELLDMG = 1, SPI = 0.49 })
	adj("ROGUE_ASSASSINATION", { ARMOR = 0.00735, DEF = 0.11, DODGEPCT = 0.882, PARRYPCT = 2.65, SPI = 0.0735, STA = 0.441 })
	adj("ROGUE_COMBAT", { ARMOR = 0.00745, DEF = 0.112, DODGEPCT = 0.895, PARRYPCT = 2.68, SPI = 0.0745, STA = 0.447 })
	adj("ROGUE_SUBTLETY", { ARMOR = 0.00742, DEF = 0.111, DODGEPCT = 0.89, PARRYPCT = 2.67, SPI = 0.0742, STA = 0.445 })
	adj("SHAMAN_ELEMENTAL", { AGI = 0.035, ARMOR = 0.0035, BLOCKPCT = 0.035, DEF = 0.0525, DODGEPCT = 0.42, SPELLDMG = 1, SPI = 0.56 })
	adj("SHAMAN_ENHANCEMENT", { ARMOR = 0.007, DEF = 0.105, DODGEPCT = 0.84, MP5 = 1.68, NATURE = 0.42, SPI = 0.7, STA = 0.42 })
	adj("SHAMAN_RESTORATION", { AGI = 0.0389, ARMOR = 0.00389, BLOCKPCT = 0.0389, DEF = 0.0583, DODGEPCT = 0.467, SPI = 0.7 })
	adj("WARLOCK_AFFLICTION", { AGI = 0.035, ARMOR = 0.0035, DEF = 0.0525, DODGEPCT = 0.42, FIRE = 0.245, INT = 0.42, MP5 = 0.7, SPELLDMG = 1, SPI = 0.28, STA = 0.205 })
	adj("WARLOCK_DEMONOLOGY", { AGI = 0.035, ARMOR = 0.0035, DEF = 0.0525, DODGEPCT = 0.42, FIRE = 0.56, MP5 = 0.7, SPELLDMG = 1, SPI = 0.28, STA = 0.205 })
	adj("WARLOCK_DESTRUCTION", { AGI = 0.035, ARMOR = 0.0035, DEF = 0.0525, DODGEPCT = 0.42, FIRE = 0.42, MP5 = 0.7, SPELLDMG = 1, SPI = 0.28, STA = 0.183 })
	adj("WARRIOR_ARMS", { DEF = 0.105, DODGEPCT = 0.84, PARRYPCT = 1.05, SPI = 0.07, STA = 0.42 })
	adj("WARRIOR_FURY", { DEF = 0.105, DODGEPCT = 0.84, PARRYPCT = 2.52, SPI = 0.07, STA = 0.42 })
	adj("WARRIOR_PROTECTION", { BLOCKPCT = 4.34, DODGEPCT = 12.3, DPS = 7.35, HASTEPCT = 2.48, PARRYPCT = 12.8, SPI = 0.0735 })

	-- (4.9.2) Cada peso de Forever = escala de referencia del 60 corregida (±0,5 %), sustituye a la banda de 4.9.1.
	-- Sobre esa escala solo se corrige lo demostrado (ver el comentario de 4.9.1 de arriba y docs/GearAdvisor_SOURCES.md).
	-- Se quedan distintos, porque la escala se equivoca: resistencias (fórmula de reducción, en Character.lua), habilidad
	-- con armas (quita roces), varita de magos y Sombras (5-10 % de su daño en el simulador del cliente), armadura de los
	-- tanques (fórmula de reducción) y la Agilidad del tanque de placas (incluye 2 de esa armadura). Generado
	-- comparando peso a peso a los niveles 20, 28, 40, 50 y 60.
	-- (4.9.3) Cambios en las correcciones: la Agilidad da 2 de armadura también en pícaro, cazador y felino; la Fuerza del
	-- cazador, la de la escala (PA = PA a distancia + Fuerza); su Agilidad sale de lo que da, porque sacar de ella el PA a
	-- distancia lo dejaba por debajo de DPS a distancia / 14 (cliente: 14 PA = 1 DPS); sin el mínimo de Aguante del brujo
	-- por Transfusión de vida (no hay equivalencia demostrable).
	-- (4.9.2) BEGIN escala de referencia
	adj("DRUID_BALANCE", { AGI = 0.05, ARMOR = 0.005, CRITPCT = 12.6, DEF = 0.075, DODGEPCT = 0.6, HASTEPCT = 6.42, HITPCT = 14.5, INT = 0.6, SPI = 0.7 })
	adj("DRUID_FERAL", { AGI = 2.04, ARMOR = 0.0368, CRITPCT = 15.4, DEF = 0.138, DODGEPCT = 1.1, DPS = 11, EXPPCT = 19.3, HASTEPCT = 6.35, HEAL = 0.046, HITPCT = 19.3, INT = 0.184, MP5 = 0.552, SP = 0.046, SPI = 0.0919, STA = 0.552 })
	adj("DRUID_GUARDIAN", { AGI = 0.637, AP = 0.165, CRITPCT = 6.16, DEF = 0.99, DODGEPCT = 5.02, DPS = 5.5, EXPPCT = 7.7, FERALAP = 0.165, HASTEPCT = 2.74, HEAL = 0.0275, HITPCT = 7.7, INT = 0.11, MP5 = 0.33, NATURE = 0.0275, SP = 0.0275, SPI = 0.055, STR = 0.33 })
	adj("DRUID_RESTORATION", { AGI = 0.0413, ARMOR = 0.00413, CRITPCT = 6.94, DEF = 0.062, DODGEPCT = 0.496, HASTEPCT = 3.32, INT = 0.661, MP5 = 1.16, SPI = 0.826, STA = 0.0826 })
	adj("HUNTER_BEASTMASTERY", { AP = 0.976, ARMOR = 0.0102, CRITPCT = 22.8, DEF = 0.152, DODGEPCT = 1.22, DPS = 4.06, EXPPCT = 1.02, HASTEPCT = 8.16, HITPCT = 23.2, INT = 1.63, MP5 = 2.64, PARRYPCT = 1.52, RAP = 0.874, RDPS = 12.2, SPI = 1.42, STA = 0.203, STR = 0.102 })
	adj("HUNTER_MARKSMANSHIP", { AP = 1.19, ARMOR = 0.00993, CRITPCT = 16.7, DEF = 0.149, DODGEPCT = 1.19, DPS = 3.97, EXPPCT = 0.993, HASTEPCT = 6.38, HITPCT = 19.9, INT = 1.59, MP5 = 2.58, PARRYPCT = 1.49, RAP = 1.09, RDPS = 12.9, SPI = 1.39, STA = 0.199, STR = 0.0993 })
	adj("HUNTER_SURVIVAL", { AP = 1.57, ARMOR = 0.00923, CRITPCT = 16.8, DEF = 0.138, DODGEPCT = 1.11, DPS = 11.1, EXPPCT = 7.38, HASTEPCT = 5.93, HITPCT = 18.5, INT = 1.48, MP5 = 3.69, PARRYPCT = 1.38, RAP = 1.02, RDPS = 11.1, SPI = 0.646, STA = 0.554, STR = 0.554 })
	adj("MAGE_ARCANE", { AGI = 0.05, ARMOR = 0.005, CRITPCT = 8.4, DEF = 0.075, DODGEPCT = 0.6, HASTEPCT = 4.74, HITPCT = 18.1, INT = 0.6, MP5 = 0.75, SPI = 0.5 })
	adj("MAGE_FIRE", { AGI = 0.05, ARMOR = 0.005, CRITPCT = 12.6, DEF = 0.075, DODGEPCT = 0.6, HASTEPCT = 6.58, HITPCT = 13.3, INT = 0.45, MP5 = 0.75, SPI = 0.5 })
	adj("MAGE_FROST", { AGI = 0.05, ARMOR = 0.005, CRITPCT = 9.8, DEF = 0.075, DODGEPCT = 0.6, HASTEPCT = 5.06, HITPCT = 12.2, INT = 0.45, MP5 = 0.75, SPI = 0.5, STA = 0.1 })
	adj("PALADIN_HOLY", { AGI = 0.0926, ARMOR = 0.00926, BLOCKPCT = 0.0926, CRITPCT = 11.9, DEF = 0.139, DODGEPCT = 1.11, HASTEPCT = 5.8, INT = 1.85, MP5 = 1.85, PARRYPCT = 1.39, SPI = 0.741, STA = 0.185 })
	adj("PALADIN_PROTECTION", { AP = 0.412, BLOCKPCT = 8.4, BLOCKVALUE = 0.315, CRITPCT = 17.6, DEF = 2.2, DODGEPCT = 17.6, DPS = 10.5, EXPPCT = 22.1, HASTEPCT = 8.43, HITPCT = 22.1, HOLY = 0.924, INT = 1.05, MP5 = 2.1, PARRYPCT = 18.9, SP = 0.924, SPELLDMG = 0.924, SPI = 0.105, STR = 0.84 })
	adj("PALADIN_RETRIBUTION", { ARMOR = 0.01, CRITPCT = 19.6, DEF = 0.15, DODGEPCT = 1.2, DPS = 12, EXPPCT = 24.5, HASTEPCT = 4.01, HITPCT = 24.5, HOLY = 1, INT = 1.2, MP5 = 2, PARRYPCT = 1.5, SP = 1, SPELLDMG = 1, SPI = 0.1, STA = 0.6 })
	adj("PRIEST_DISCIPLINE", { AGI = 0.0714, ARMOR = 0.00714, CRITPCT = 14, DEF = 0.107, DODGEPCT = 0.857, HASTEPCT = 6.88, INT = 1.29, MP5 = 2.14, RDPS = 0, SPI = 1.43, STA = 0.143 })
	adj("PRIEST_HOLY", { AGI = 0.0714, ARMOR = 0.00714, CRITPCT = 14, DEF = 0.107, DODGEPCT = 0.857, HASTEPCT = 6.88, INT = 1.29, MP5 = 2.14, RDPS = 0, SPI = 1.43, STA = 0.143 })
	adj("PRIEST_SHADOW", { AGI = 0.05, ARMOR = 0.005, CRITPCT = 10.6, DEF = 0.075, DODGEPCT = 0.6, HASTEPCT = 5.22, HITPCT = 22.9, INT = 0.5, MP5 = 1.5, SPI = 0.7, STA = 0.1 })
	adj("ROGUE_ASSASSINATION", { AP = 1.17, ARMOR = 0.0105, CRITPCT = 26.5, DEF = 0.158, DODGEPCT = 1.26, DPS = 12.6, EXPPCT = 27, HASTEPCT = 11.8, HITPCT = 27, PARRYPCT = 3.78, SPI = 0.105, STA = 0.63, STR = 1.17 })
	adj("ROGUE_COMBAT", { AP = 1.18, ARMOR = 0.0106, CRITPCT = 26.8, DEF = 0.16, DODGEPCT = 1.28, DPS = 12.8, EXPPCT = 27.4, HASTEPCT = 12, HITPCT = 27.4, PARRYPCT = 3.83, SPI = 0.106, STA = 0.639, STR = 1.18 })
	adj("ROGUE_SUBTLETY", { AP = 1.18, ARMOR = 0.0106, CRITPCT = 26.7, DEF = 0.159, DODGEPCT = 1.27, DPS = 12.7, EXPPCT = 27.2, HASTEPCT = 11.9, HITPCT = 27.2, PARRYPCT = 3.82, SPI = 0.106, STA = 0.636, STR = 1.18 })
	adj("SHAMAN_ELEMENTAL", { AGI = 0.05, ARMOR = 0.005, BLOCKPCT = 0.05, CRITPCT = 12.6, DEF = 0.075, DODGEPCT = 0.6, HASTEPCT = 5.62, HITPCT = 14.5, INT = 0.6, MP5 = 1.3, SPI = 0.8, STA = 0.1 })
	adj("SHAMAN_ENHANCEMENT", { ARMOR = 0.01, CRITPCT = 25.2, DEF = 0.15, DODGEPCT = 1.2, DPS = 12, EXPPCT = 31.5, HASTEPCT = 9.64, HITPCT = 31.5, INT = 1.2, MP5 = 2.4, NATURE = 0.6, SP = 0.6, SPELLDMG = 0.6, SPI = 1, STA = 0.6 })
	adj("SHAMAN_RESTORATION", { AGI = 0.0556, ARMOR = 0.00556, BLOCKPCT = 0.0556, CRITPCT = 9.33, DEF = 0.0833, DODGEPCT = 0.667, HASTEPCT = 6.6, INT = 1.11, MP5 = 1.56, SPI = 1, STA = 0.111 })
	adj("WARLOCK_AFFLICTION", { AGI = 0.05, ARMOR = 0.005, CRITPCT = 9.8, DEF = 0.075, DODGEPCT = 0.6, FIRE = 0.35, HASTEPCT = 6.42, HITPCT = 11.3, INT = 0.6, MP5 = 1, RDPS = 0, SHADOW = 0.91, SPI = 0.4, STA = 0.1 })
	adj("WARLOCK_DEMONOLOGY", { AGI = 0.05, ARMOR = 0.005, CRITPCT = 9.8, DEF = 0.075, DODGEPCT = 0.6, FIRE = 0.8, HASTEPCT = 5.62, HITPCT = 11.3, INT = 0.6, MP5 = 1, RDPS = 0, SHADOW = 0.8, SPI = 0.4, STA = 0.1 })
	adj("WARLOCK_DESTRUCTION", { AGI = 0.05, ARMOR = 0.005, CRITPCT = 12.6, DEF = 0.075, DODGEPCT = 0.6, FIRE = 0.6, HASTEPCT = 7.23, HITPCT = 14.5, INT = 0.6, MP5 = 1, RDPS = 0, SHADOW = 0.8, SPI = 0.4, STA = 0.1 })
	adj("WARRIOR_ARMS", { CRITPCT = 23.8, DEF = 0.15, DODGEPCT = 1.2, DPS = 12, EXPPCT = 25.8, HASTEPCT = 9.64, HITPCT = 25.8, PARRYPCT = 1.5, SPI = 0.1, STA = 0.6 })
	adj("WARRIOR_FURY", { CRITPCT = 22.4, DEF = 0.15, DODGEPCT = 1.2, DPS = 12, HASTEPCT = 11.2, HITPCT = 28, PARRYPCT = 3.6, SPI = 0.1, STA = 0.6 })
	adj("WARRIOR_PROTECTION", { AP = 0.612, BLOCKPCT = 6.19, BLOCKVALUE = 0.735, CRITPCT = 11.8, DEF = 2.52, DODGEPCT = 17.6, DPS = 10.5, EXPPCT = 14.7, HASTEPCT = 3.54, HITPCT = 14.7, PARRYPCT = 18.3, SPI = 0.105, STR = 1.26 })
	-- (4.9.2) END

	-- (1.1.0) Pesos de daño medidos por MythicSim (Data/SimWeights.lua, decisión del usuario del 8 dic 2026) en las 20
	-- especializaciones de daño. Primera fuente que mide los pesos con los datos del cliente de Forever (10.000
	-- iteraciones, jefe de banda, ~2 minutos). Se toman de la simulación: crítico, celeridad, Intelecto (como mínimo el
	-- de antes: la simulación corta no cuenta el maná), poder con hechizos de los híbridos y daño por escuela. No se
	-- tocan: golpe y pericia (topes y tabla de ataque: por debajo del tope valen al menos lo que el crítico), la
	-- supervivencia, el maná (MP5, Espíritu), el arma ni la estadística de referencia. La escala de la simulación se pasa
	-- a la de Allegro con una estadística que valen igual las dos: poder con hechizos (lanzadores), Fuerza (guerrero,
	-- Reprensión), poder de ataque (pícaro, Mejora), poder de ataque a distancia (cazador) o feral (felino). En Forever
	-- el índice de golpe y de crítico sirve a la vez para golpes y hechizos: el crítico de Mejora suma los dos.
	-- Después, la Agilidad del pícaro, el cazador y el felino se vuelve a calcular con lo que da (crítico nuevo).
	local SIM = ns.SIM_WEIGHTS and ns.SIM_WEIGHTS.specs
	local SIM_ANCHOR = {
		WARRIOR_ARMS = "STR", WARRIOR_FURY = "STR", PALADIN_RETRIBUTION = "STR",
		ROGUE_ASSASSINATION = "AP", ROGUE_COMBAT = "AP", ROGUE_SUBTLETY = "AP", SHAMAN_ENHANCEMENT = "AP",
		HUNTER_BEASTMASTERY = "RAP", HUNTER_MARKSMANSHIP = "RAP", HUNTER_SURVIVAL = "RAP", DRUID_FERAL = "FERALAP",
	}
	local SCHOOLS = { "ARCANE", "FIRE", "FROST", "SHADOW", "NATURE", "HOLY" }
	ns.SIM_APPLIED = {}
	local RATIOS = {} -- (1.4.0) golpe y pericia por cada 1 % de crítico antes de la simulación (los usa también el consenso)
	for spec, s in pairs(SIM or {}) do
		local t, def = F[spec], ns.SPECS[spec]
		local anchor = SIM_ANCHOR[spec] or "SP"
		if t and def and def.role == "DAMAGER" and t[anchor] and (s[anchor] or 0) > 0 then
			local k = t[anchor] / s[anchor]
			local function v(key) return (s[key] or 0) * k end
			local hitPerCrit = (t.HITPCT and t.CRITPCT and t.CRITPCT > 0) and math.max(1, t.HITPCT / t.CRITPCT) or 1
			local expPerCrit = (t.EXPPCT and t.CRITPCT and t.CRITPCT > 0) and math.max(1, t.EXPPCT / t.CRITPCT) or 1
			RATIOS[spec] = { hit = hitPerCrit, exp = expPerCrit }
			local crit = v("CRITPCT") + v("SPELLCRITPCT")
			local haste = v("HASTEPCT") + v("SPELLHASTEPCT")
			if crit > 0 then t.CRITPCT = ns.Round(crit, 2) end
			-- (1.4.3) Nunca negativa: con el motor del 16 dic MythicSim da a Fuego -1,6 (gasta antes el maná en su
			-- combate de prueba); un peso negativo haría que Allegro quitara puntos a cualquier pieza con celeridad
			if s.HASTEPCT or s.SPELLHASTEPCT then t.HASTEPCT = ns.Round(math.max(0, haste), 2) end
			-- (1.3.1) Mejora: la simulación mide el Intelecto contra la Fuerza (1 Fuerza = 2,2 PA en su equipo, con bufos);
			-- con el poder de ataque como ancla el Intelecto adelantaba a la Fuerza (2 PA por punto en Allegro)
			local int = v("INT")
			if spec == "SHAMAN_ENHANCEMENT" and s.ref == "STR" and (s.STR or 0) > 0 and t.STR then
				int = (s.INT or 0) / s.STR * t.STR
				-- (1.4.3) El motor del 16 dic pone el Intelecto de Mejora por encima de la Fuerza (1,37), pero Method y
				-- ForeverDB lo dejan por debajo de Fuerza y Agilidad (ForeverDB: «dentro del margen de error»): como mucho
				-- un poco menos que la Fuerza
				int = math.min(int, 0.95 * t.STR)
			end
			if s.INT then t.INT = ns.Round(math.max(t.INT or 0, int), 3) end
			if anchor ~= "SP" and s.SP then
				-- Híbridos: el poder con hechizos de "daño y sanación" y el de "solo daño" valen lo mismo para quien hace daño
				t.SP = ns.Round(v("SP"), 3); t.SPELLDMG = t.SP
				if spec == "PALADIN_RETRIBUTION" then t.HOLY = t.SP end
			end
			for _, sc in ipairs(SCHOOLS) do
				if s[sc] ~= nil and not (spec == "PALADIN_RETRIBUTION" and sc == "HOLY") then t[sc] = ns.Round(v(sc), 3) end
			end
			-- Tabla de ataque: por debajo del tope, 1 % de golpe (y de pericia, cuerpo a cuerpo) vale al menos lo que 1 % de
			-- crítico por la relación de 4.9.1 ((1 + c (m - 1)) / (m - 1), la que ya tenía cada especialización): si el
			-- crítico sube, el golpe y la pericia suben con él
			if t.HITPCT and t.CRITPCT then t.HITPCT = ns.Round(math.max(t.HITPCT, t.CRITPCT * hitPerCrit), 2) end
			if def.cap == "melee" and t.EXPPCT and t.CRITPCT then t.EXPPCT = ns.Round(math.max(t.EXPPCT, t.CRITPCT * expPerCrit), 2) end
			-- La Agilidad, con lo que da (cliente de Forever, nivel 60): ver las comprobaciones del simulador
			local arm = 2 * (t.ARMOR or 0)
			if def.class == "ROGUE" then t.AGI = ns.Round(t.AP + t.CRITPCT / 29 + arm, 3)
			elseif def.class == "HUNTER" then t.AGI = ns.Round(2 * t.RAP + (t.STR or 0) + t.CRITPCT / 52.9 + arm, 3)
			elseif spec == "DRUID_FERAL" then t.AGI = ns.Round(t.FERALAP + t.CRITPCT / 20 + arm, 3) end
			ns.SIM_APPLIED[spec] = s.build or true
		end
	end

	-- (1.1.0) Hotfix del 1 de diciembre de 2026, en las 28 especializaciones: cada punto de Aguante por encima de 20 da
	-- 15 de vida (antes 10) y al 60, con equipo de mazmorra, se tiene ~35 % más de vida (Blizzard). La escala de
	-- referencia es de Classic (10 de vida por Aguante), así que un punto de Aguante es ahora 15 / (10 x 1,35) = 1,11
	-- veces más parte de tu vida. La esquiva, la parada, el bloqueo, la Defensa y la armadura quitan un % del daño, que
	-- vale lo mismo con más o menos vida.
	-- * Quien no tanquea: Aguante x1,11 (sus resistencias, que salen del Aguante en Character.lua, vuelven al valor de
	--   antes del hotfix, que ya contaba con los 15 de vida).
	-- * Tanques (el Aguante es su estadística de referencia): todo lo demás x0,9, salvo la armadura (fórmula, ya con
	--   15 de vida desde 4.9.1). Equivale a subir su Aguante x1,11.
	-- Fuente: https://foreverdb.net/article/december-1-hotfixes-stamina-health-food-potions-creature-damage
	ns.FOREVER_STA_HOTFIX = 15 / (10 * 1.35)
	for spec, t in pairs(F) do
		local def = ns.SPECS[spec]
		if def and def.role == "TANK" then
			for k, v in pairs(t) do
				if k ~= "STA" and k ~= "ARMOR" then t[k] = ns.Round(v / ns.FOREVER_STA_HOTFIX, 3) end
			end
		elseif t.STA then
			t.STA = ns.Round(t.STA * ns.FOREVER_STA_HOTFIX, 3)
		end
	end

	-- (1.4.0) Consenso de fuentes (decisión del usuario del 10 dic 2026): el peso único de cada estadística es la media
	-- (geométrica) de lo que opina cada fuente. Los números (MythicSim en las 20 especializaciones de daño; en tanques y
	-- sanadores, los pesos de Allegro) cuentan doble. Cada guía (Wowhead, que cuenta doble, Method y ForeverDB) da
	-- un orden, y su opinión son esos mismos números cambiados lo mínimo para que respeten su orden (regresión
	-- isotónica en escala logarítmica). Solo opina una guía sobre lo que nombra. El orden se compara por punto de
	-- presupuesto de objeto (coste de Classic/TBC: 1 % de crítico = 14 puntos, 1 % de celeridad = 10, PA 0,5, poder con
	-- hechizos 0,86, sanación 0,45, daño de una escuela 0,7, MP5 2,5, Aguante 2/3, valor de bloqueo 0,65), que es lo
	-- que comparan las guías al elegir equipo. No se mueve lo que fija la mecánica (la estadística de referencia,
	-- Fuerza = 2 PA, la Agilidad del pícaro, el cazador y el felino, que se vuelve a calcular con el crítico nuevo) ni
	-- lo que tiene tope (golpe, pericia, Defensa), y cada peso queda entre la mitad y el doble del de antes.
	local CONS = ns.CONSENSUS and ns.CONSENSUS.stats
	local COST = { CRITPCT = 14, HASTEPCT = 10, STA = 2 / 3, AP = 0.5, RAP = 0.4, FERALAP = 0.4, SP = 0.86, SPELLDMG = 0.86,
		HEAL = 0.45, ARCANE = 0.7, FIRE = 0.7, FROST = 0.7, SHADOW = 0.7, NATURE = 0.7, HOLY = 0.7, MP5 = 2.5, BLOCKVALUE = 0.65 }
	local GUIDES = { "wowhead", "method", "foreverdb" }
	local GUIDE_WEIGHT = { wowhead = 2 } -- la fuente principal (1.5.2) cuenta doble; igual en tools/consensus/update.py
	local BIG = 1e6
	local function fixedKeys(spec, t, def)
		local fixed = { [SIM_ANCHOR[spec] or (def.role == "TANK" and "STA") or (def.role == "HEALER" and "HEAL") or "SP"] = true }
		fixed.AP, fixed.RAP, fixed.FERALAP = true, true, true
		local cls = def.class
		if (cls == "WARRIOR" or cls == "PALADIN" or cls == "SHAMAN" or cls == "DRUID") and t.STR and t.AP then fixed.STR = true end
		if cls == "ROGUE" or cls == "HUNTER" or spec == "DRUID_FERAL" then fixed.AGI, fixed.STR = true, true end
		if def.role == "HEALER" then fixed.SP = true end
		return fixed
	end
	-- Opinión de una guía: valor (por punto de presupuesto, en logaritmo) de cada estadística que nombra
	local function guideOpinion(t, order, fixed, tank)
		local atoms = {}
		for _, tier in ipairs(order) do
			local free, fix = {}, {}
			for _, k in ipairs(tier) do
				local v = t[k]
				if v and v > 0 and not (tank and (k == "STR" or k == "AP" or k == "FERALAP")) then
					local y = math.log(v / (COST[k] or 1))
					if fixed[k] then fix[#fix + 1] = { k = k, y = y } else free[#free + 1] = { k = k, y = y } end
				end
			end
			if #fix > 1 then
				-- Dos estadísticas fijas «iguales» que no valen lo mismo: cada una por su lado (de mayor a menor)
				table.sort(fix, function(a, b) return a.y > b.y end)
				for _, f in ipairs(fix) do atoms[#atoms + 1] = { y = f.y, w = BIG, fixed = true, keys = {} } end
				fix = {}
			end
			if #fix == 1 then
				local a = { y = fix[1].y, w = BIG, fixed = true, keys = {} }
				for _, f in ipairs(free) do a.keys[#a.keys + 1] = f.k end
				atoms[#atoms + 1] = a
			elseif #free > 0 then
				local sum, keys = 0, {}
				for _, f in ipairs(free) do sum = sum + f.y; keys[#keys + 1] = f.k end
				atoms[#atoms + 1] = { y = sum / #free, w = #free, keys = keys }
			end
		end
		-- Si la guía y la mecánica no están de acuerdo entre dos estadísticas fijas, manda la mecánica: fuera la fija que
		-- no cabe en el orden (no se puede mover)
		local kept, lastFixed = {}, nil
		for _, a in ipairs(atoms) do
			if a.fixed and lastFixed and a.y > lastFixed + 1e-9 then
				if #a.keys > 0 then kept[#kept + 1] = { y = a.y, w = #a.keys, keys = a.keys } end
			else
				if a.fixed then lastFixed = a.y end
				kept[#kept + 1] = a
			end
		end
		-- Regresión isotónica (de mayor a menor) uniendo vecinos que no cumplen el orden
		local blocks = {}
		for _, a in ipairs(kept) do
			blocks[#blocks + 1] = { s = a.y * a.w, w = a.w, atoms = { a } }
			while #blocks > 1 do
				local b, c = blocks[#blocks - 1], blocks[#blocks]
				if b.s / b.w + 1e-12 >= c.s / c.w then break end
				b.s, b.w = b.s + c.s, b.w + c.w
				for _, x in ipairs(c.atoms) do b.atoms[#b.atoms + 1] = x end
				blocks[#blocks] = nil
			end
		end
		local out = {}
		for _, b in ipairs(blocks) do
			for _, a in ipairs(b.atoms) do
				for _, k in ipairs(a.keys) do out[k] = b.s / b.w end
			end
		end
		return out
	end
	ns.CONSENSUS_APPLIED = {}
	for spec, t in pairs(F) do
		local def, ops = ns.SPECS[spec], CONS and CONS[spec]
		if def and ops then
			local fixed, tank = fixedKeys(spec, t, def), def.role == "TANK"
			local acc, used = {}, {}
			for _, src in ipairs(GUIDES) do
				local o = ops[src]
				if o and o.order then
					used[#used + 1] = src
					for k, y in pairs(guideOpinion(t, o.order, fixed, tank)) do
						acc[k] = acc[k] or {}
						acc[k][#acc[k] + 1] = { y, GUIDE_WEIGHT[src] or 1 }
					end
				end
			end
			local changed = {}
			for k, ys in pairs(acc) do
				local v = t[k]
				local y0 = math.log(v / (COST[k] or 1))
				local sum, w = 2 * y0, 2
				for _, o in ipairs(ys) do sum, w = sum + o[1] * o[2], w + o[2] end
				local nv = math.exp(sum / w) * (COST[k] or 1)
				nv = math.max(v * 0.5, math.min(v * 2, nv))
				if math.abs(nv - v) > 0.0005 * v then
					changed[k] = { v, ns.Round(nv, 3) }
					t[k] = ns.Round(nv, (k == "CRITPCT" or k == "HASTEPCT") and 2 or 3)
				end
			end
			-- Lo que depende de lo que ha cambiado, como en el paso de MythicSim
			local ratio, arm = RATIOS[spec] or {}, 2 * (t.ARMOR or 0)
			if t.HITPCT and t.CRITPCT then t.HITPCT = ns.Round(math.max(t.HITPCT, t.CRITPCT * (ratio.hit or 1)), 2) end
			if def.cap == "melee" and t.EXPPCT and t.CRITPCT then t.EXPPCT = ns.Round(math.max(t.EXPPCT, t.CRITPCT * (ratio.exp or 1)), 2) end
			if def.class == "ROGUE" then t.AGI = ns.Round(t.AP + t.CRITPCT / 29 + arm, 3)
			elseif def.class == "HUNTER" then t.AGI = ns.Round(2 * t.RAP + (t.STR or 0) + t.CRITPCT / 52.9 + arm, 3)
			elseif spec == "DRUID_FERAL" then t.AGI = ns.Round(t.FERALAP + t.CRITPCT / 20 + arm, 3) end
			if def.role == "DAMAGER" and not fixed.SP and t.SP and t.SPELLDMG then t.SPELLDMG = t.SP end
			if spec == "PALADIN_RETRIBUTION" and t.SP then t.HOLY = t.SP end
			if #used > 0 then ns.CONSENSUS_APPLIED[spec] = { sources = used, changed = changed } end
		end
	end

	ns.WEIGHTS.FOREVER = F
end

---------------------------------------------------------------------------
-- Pesos mientras subes de nivel (sustituyen a los del nivel máximo)
-- Guerrero protección en Forever (consenso de Icy Veins, Mobalytics x3 y Conquest Capped): el daño
-- del arma hace casi todo tu daño al subir (2 de 5 lo ponen 1.º); Fuerza/PA > Aguante > Agilidad >
-- Defensa/Valor de bloqueo (la Defensa casi no sirve mientras subes, según Icy Veins).
-- Después se aplican los ajustes generales de subida (golpe y pericia a la mitad).
---------------------------------------------------------------------------
ns.LEVELING_WEIGHTS = {
	FOREVER = {
		-- Paladín protección subiendo: Icy Veins (fuente principal) pone el Aguante primero y el Poder con
		-- hechizos para el daño; Mobalytics y Timesaver, Intelecto > Fuerza > Defensa
		-- (4.3.2) Agilidad = lo que da al guerrero/paladín, que no saca poder de ataque de ella:
		-- crítico (20 = 1 %) + esquiva (20 = 1 %) + 2 de armadura. Antes faltaba la esquiva (y al
		-- paladín toda la Agilidad).
		-- (4.4.1) Icy Veins (subida): "prioriza el Aguante, y Poder con hechizos para el daño"; Intelecto > Fuerza
		-- (4.9.1) Armadura de los dos tanques al subir: 0,035 de Aguante por punto (reducción A / (A + 400 + 85 x nivel),
		-- ~78 de vida por nivel con 15 de vida por Aguante desde el 1 de diciembre); la del paladín estaba en 0,017
		PALADIN_PROTECTION = { SP = 1.5, HOLY = 1.5, STA = 1.8, STR = 1.0, AP = .5, INT = 1.05, DEF = .3, DPS = 4,
			CRITPCT = 10, HITPCT = 12, EXPPCT = 8, BLOCKVALUE = .3, ARMOR = .063, DODGEPCT = 4, AGI = .83 },
		WARRIOR_PROTECTION = { DPS = 10, STR = 2.0, AP = 1, STA = 1.25, AGI = 1.2, CRITPCT = 16, HITPCT = 16, EXPPCT = 14,
			DEF = .45, BLOCKVALUE = .4, DODGEPCT = 6, PARRYPCT = 5, BLOCKPCT = 3, ARMOR = .044, WEAPONSKILL = 4 },
	},
}

ns.SPEC_NOTES.FOREVER = {
	WARRIOR_FURY = { src = "Escala de referencia de Allegro (nov 2026)", note = "DPS del arma > Golpe 8 % > Pericia 6.5 % > Crítico > Fuerza (1 Fuerza = 2 PA). Con dos armas, el golpe sigue sirviendo a los blancos hasta el 27 %." },
	WARRIOR_ARMS = { src = "Escala de referencia de Allegro", note = "Golpe y Pericia cubren fallos distintos: necesitas ambos." },
	WARRIOR_PROTECTION = { src = "Consenso de 9 guías de Forever (nov 2026)", note = "Al 60: Aguante > Pericia 6.5 % > Defensa 440 > Golpe 8 % > Armadura > Agilidad > Crítico > Fuerza > Valor de bloqueo > Esquiva/Parada." },
	PALADIN_RETRIBUTION = { src = "Method + simulador del cliente (Forever)", note = "Golpe 8 % > Pericia 6.5 % > Fuerza = PA > Poder con hechizos > Crítico. Tu daño sale del arma (ataques 48 %, Sello de orden 29 %, Golpe sagrado 18 %)." },
	PALADIN_PROTECTION = { src = "Method / Mobalytics (Forever)", note = "Aguante > Defensa 440 > Poder con hechizos > Golpe 8 % = Pericia > Bloqueo > Fuerza > Intelecto." },
	PALADIN_HOLY = { src = "Consenso de 5 guías (Forever)", note = "Sanación > Intelecto > Crítico > MP5 > Espíritu. La Celeridad vale poco en Forever." },
	HUNTER_BEASTMASTERY = { src = "MythicSim / Mobalytics (Forever)", note = "DPS del arma a distancia > Golpe 8 % > Agilidad > Crítico > Intelecto > Celeridad. La pericia solo le sirve a la mascota." },
	HUNTER_MARKSMANSHIP = { src = "MythicSim / Mobalytics (Forever)", note = "DPS del arma a distancia > Golpe 8 % > Agilidad > Crítico > Intelecto (Puntería cuidadosa) > Celeridad." },
	HUNTER_SURVIVAL = { src = "MythicSim (Forever)", note = "Golpe 8 % > Agilidad > Crítico > Pericia > Celeridad." },
	ROGUE_COMBAT = { src = "MythicSim / Conquest Capped (Forever)", note = "Arma > Golpe 8 % > Pericia 6.5 % > Agilidad > Crítico > Celeridad. Los blancos con dos armas aprovechan el golpe hasta el 27 %." },
	ROGUE_ASSASSINATION = { src = "Conquest Capped (Forever)", note = "Golpe 8 % > Pericia 6.5 % > Agilidad > Crítico. El golpe por encima del 8 % sigue sirviendo a los venenos; la pericia no." },
	ROGUE_SUBTLETY = { src = "Escala de referencia de Allegro", note = "Pericia 6.5 % > Golpe 8 % > Poder de ataque > Agilidad: el PA en bruto rinde más (1 PA por punto de Agilidad o Fuerza)." },
	PRIEST_SHADOW = { src = "Method / Mobalytics (Forever)", note = "Golpe 17 % > Poder con hechizos > Crítico. Los DoT ya pueden ser críticos: el crítico vale más que en Classic." },
	PRIEST_DISCIPLINE = { src = "Warcraft Tavern (Forever)", note = "Sanación > Intelecto > MP5 > Espíritu > Crítico." },
	PRIEST_HOLY = { src = "wow.gg (Forever)", note = "Sanación > MP5 > Espíritu > Intelecto > Crítico." },
	SHAMAN_ELEMENTAL = { src = "Escala de referencia de Allegro", note = "Poder con hechizos > Golpe 17 % (los talentos dan 5 %: con ~12 % del equipo basta) > Crítico." },
	SHAMAN_ENHANCEMENT = { src = "Method (Forever, 12 nov 2026)", note = "Golpe 8 % > Fuerza > Intelecto > Crítico = Agilidad. El arreglo del 12 nov bajó Destreza mental (menos poder de ataque por Intelecto): la Fuerza vuelve a mandar." },
	SHAMAN_RESTORATION = { src = "neverff (Forever)", note = "Sanación > Crítico ~ MP5 > Intelecto. Prioridad provisional hasta tener datos del 60." },
	MAGE_ARCANE = { src = "guías de lanzadores (Forever)", note = "Golpe 17 % > Poder con hechizos > Crítico > Celeridad (vale poco en Forever)." },
	MAGE_FIRE = { src = "guías de lanzadores (Forever)", note = "Golpe > Poder con hechizos > Crítico (Fuego es la rama que más crítico quiere)." },
	MAGE_FROST = { src = "guías de lanzadores (Forever)", note = "Golpe 17 % > Poder con hechizos > Crítico > Celeridad." },
	WARLOCK_AFFLICTION = { src = "Warcraft Tavern (Forever)", note = "Golpe 17 % > Poder con hechizos > Crítico (los DoT critican) > Celeridad (los DoT y Devastar no escalan con ella)." },
	WARLOCK_DEMONOLOGY = { src = "MythicSim (Forever)", note = "Golpe 17 % > Poder con hechizos ~ Celeridad ~ Crítico." },
	WARLOCK_DESTRUCTION = { src = "Escala de referencia de Allegro", note = "Golpe 17 % > Poder con hechizos > Crítico." },
	DRUID_BALANCE = { src = "wow.gg (Forever)", note = "Golpe 17 % > Crítico > Poder con hechizos > Intelecto." },
	DRUID_FERAL = { src = "Escala de referencia de Allegro", note = "En Forever el DPS del arma se suma a tu daño en forma: DPS del arma > Pericia > Fuerza ~ Golpe 8 % > Agilidad > Crítico." },
	DRUID_GUARDIAN = { src = "Escala de referencia de Allegro", note = "Defensa primero: a 440 el oso también es inmune a críticos; por encima sigue dando esquiva." },
	DRUID_RESTORATION = { src = "Escala de referencia de Allegro", note = "Sanación > Intelecto > Espíritu > MP5. Provisional hasta tener datos del 60." },
}

---------------------------------------------------------------------------
-- Estadísticas menores comunes y utilidades
---------------------------------------------------------------------------
local RETAIL_MINOR = {
	DAMAGER = { STA = .03, LEECH = .05, AVOID = .03, MOVESPEED = .03 },
	HEALER = { STA = .03, LEECH = .08, AVOID = .03, MOVESPEED = .04 },
	TANK = { STA = .25, LEECH = .10, AVOID = .08, MOVESPEED = .03, ARMOR = .02 },
}

-- Devuelve una copia de los pesos base de la especialización (sin personalizar).
function ns.GetBaseWeights(specKey, flavor)
	flavor = flavor or ns.FLAVOR
	local tbl = ns.WEIGHTS[flavor] or ns.WEIGHTS.VANILLA
	local w = tbl[specKey]
	if not w then
		-- Respaldo: misma especialización con otra clave (Combate/Forajido) o genérico por rol
		local alt = { ROGUE_OUTLAW = "ROGUE_COMBAT", ROGUE_COMBAT = "ROGUE_OUTLAW" }
		w = alt[specKey] and tbl[alt[specKey]]
	end
	if not w then
		-- Especialización desconocida (nueva): pesos genéricos por rol y estadística principal
		local def = ns.SPECS[specKey]
		if not def then return nil end
		local p = def.primary or "STR"
		local generic = {
			RETAIL = { [p] = 1, CRIT = .45, HASTE = .45, MASTERY = .45, VERS = .42 },
			MISTS = { [p] = 1, HIT = .7, EXP = .6, CRIT = .45, HASTE = .45, MASTERY = .45 },
			CATA = { [p] = 1, HIT = .7, EXP = .55, CRIT = .45, HASTE = .45, MASTERY = .45 },
		}
		w = generic[flavor] or { [p] = 1 }
		if def.role == "HEALER" then w.HIT, w.EXP = nil, nil end
		if def.role == "TANK" then w.STA = .4 end
	end
	w = ns.CopyTable(w)
	if flavor == "RETAIL" then
		local def = ns.SPECS[specKey]
		local minor = RETAIL_MINOR[(def and def.role) or "DAMAGER"]
		for k, v in pairs(minor) do
			if w[k] == nil then w[k] = v end
		end
	end
	return w
end

-- Nota y fuente de la especialización
function ns.GetSpecNote(specKey, flavor)
	flavor = flavor or ns.FLAVOR
	local t = ns.SPEC_NOTES[flavor]
	return t and t[specKey]
end

-- (4.9.2) Los pesos de Forever siguen la escala de referencia corregida, no las listas de las guías: las notas se
-- quedan como lo que dicen las guías (topes, rotación), marcadas como tal
for _, n in pairs(ns.SPEC_NOTES.FOREVER) do
	n.src = "Notas de las guías: " .. n.src
	n.note = "Según las guías: " .. n.note
end
-- (1.1.0) Las especializaciones de daño dicen de dónde salen sus pesos de daño (MythicSim, fecha y equipo de referencia)
do
	local sim = ns.SIM_WEIGHTS
	for spec, build in pairs(ns.SIM_APPLIED or {}) do
		local n = ns.SPEC_NOTES.FOREVER[spec]
		if n and sim then
			n.src = n.src .. " · Pesos de daño: " .. sim.source .. " (" .. sim.date .. (type(build) == "string" and (", " .. build) or "") .. ")"
		end
	end
	ns.SIM_WEIGHTS = nil -- ya aplicados: no hace falta tenerlos en memoria
end
-- (1.4.0) Y qué guías entran en el consenso de sus pesos, con la fecha de cada una
do
	local C = ns.CONSENSUS
	local notes = ns.SPEC_NOTES.FOREVER
	for spec, a in pairs(ns.CONSENSUS_APPLIED or {}) do
		local n = notes and notes[spec]
		if n and C then
			local parts = {}
			for _, src in ipairs(a.sources) do
				local info, o = C.sources and C.sources[src], C.stats and C.stats[spec] and C.stats[spec][src]
				parts[#parts + 1] = ((info and info.name) or src) .. ((o and o.date) and (" " .. o.date) or "")
			end
			n.src = n.src .. " · Consenso con " .. table.concat(parts, ", ")
		end
	end
	if C then C.stats = nil end -- ya aplicados
end

-- (4.9.2) Los sacerdotes de Forever ya no tienen perfil de subida propio (Espíritu >= 0,6 y varita >= 3 de las guías
-- de subida): usan la escala de referencia del 60 con los % de su nivel, como las demás especializaciones.

-- Solo se quedan en memoria los pesos de este cliente (y los de Classic Era, que sirven de respaldo)
for flavor in pairs(ns.WEIGHTS) do
	if flavor ~= ns.FLAVOR and flavor ~= "VANILLA" then ns.WEIGHTS[flavor] = nil end
end
for flavor in pairs(ns.SPEC_NOTES) do
	if flavor ~= ns.FLAVOR then ns.SPEC_NOTES[flavor] = nil end
end
for flavor in pairs(ns.LEVELING_WEIGHTS) do
	if flavor ~= ns.FLAVOR then ns.LEVELING_WEIGHTS[flavor] = nil end
end
