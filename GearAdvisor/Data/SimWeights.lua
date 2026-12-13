-- GearAdvisor - Data/SimWeights.lua (generado por tools/mythicsim/update.py; no editar a mano)
-- Pesos de dano medidos por MythicSim en WoW Forever: dano por punto respecto a la estadistica
-- de referencia (ref = 1); golpe, critico, celeridad y pericia, por cada 1 %. Weights.lua los pasa
-- a la escala de Allegro. Fuente: https://mythicsim.com/wow-forever/stat-priority/
local _, TS = ...; local ns = TS.GA

ns.SIM_WEIGHTS = {
	source = "MythicSim", url = "https://mythicsim.com/wow-forever/stat-priority/", date = "2026-12-10", client = "1.60.1.70707",
	specs = {
		DRUID_BALANCE = { ref = "SP", build = "Moonkin 38/0/13", ARCANE = 0.624, INT = 0.214, MP5 = 0, NATURE = 0.376, SP = 1, SPELLCRITPCT = 9.974, SPELLHASTEPCT = 9.961, SPELLHITPCT = 11.55, SPI = 0 },
		DRUID_FERAL = { ref = "AGI", build = "Feral 9/32/10 (Naturalist)", AGI = 1, AP = 0.362, CRITPCT = 10.96, EXPPCT = 7.217, FERALAP = 0.362, HASTEPCT = 3.863, HITPCT = 7.522, STR = 0.87, WEAPON = 3.314 },
		HUNTER_BEASTMASTERY = { ref = "AGI", build = "Beast Mastery 31/20/0 (weave)", AGI = 1, AP = 0.096, CRITPCT = 12.38, EXPPCT = 7.746, HASTEPCT = 8.986, HITPCT = 1.592, INT = 0.715, MP5 = 0.439, RAP = 0.29, STR = 0.104, WEAPON = 1.172 },
		HUNTER_MARKSMANSHIP = { ref = "AGI", build = "Marksmanship 5/31/15 (Surefooted, weave)", AGI = 1, AP = 0.123, CRITPCT = 11.65, EXPPCT = 4.255, HASTEPCT = 2.36, HITPCT = 2.634, INT = 0.452, MP5 = 0, RAP = 0.282, STR = 0.136, WEAPON = 1.858 },
		HUNTER_SURVIVAL = { ref = "AGI", build = "Survival 0/20/31 (light weave)", AGI = 1, AP = 0.171, CRITPCT = 11.45, EXPPCT = 6.294, HASTEPCT = 2.19, HITPCT = 1.34, INT = 0.541, MP5 = 0.189, RAP = 0.205, STR = 0.188, WEAPON = 1.308 },
		MAGE_ARCANE = { ref = "SP", build = "Arc Fire 32/16/3", ARCANE = 0.565, FIRE = 0.435, FROST = 0, INT = 0.966, MP5 = 0.381, SP = 1, SPELLCRITPCT = 11.83, SPELLHASTEPCT = 5.666, SPELLHITPCT = 17.52, SPI = 0.252 },
		MAGE_FIRE = { ref = "SP", build = "Fire Arcane Blast 16/32/3", ARCANE = 0.125, FIRE = 0.874, FROST = 0, INT = 0.419, MP5 = 0.1, SP = 1, SPELLCRITPCT = 11.57, SPELLHASTEPCT = 0.201, SPELLHITPCT = 15.72, SPI = 0.043 },
		MAGE_FROST = { ref = "SP", build = "Missile Barrage 14/5/32", ARCANE = 0.152, FIRE = 0.003, FROST = 0.845, INT = 0.166, MP5 = 0.005, SP = 1, SPELLCRITPCT = 9.259, SPELLHASTEPCT = 10.84, SPELLHITPCT = 15.4, SPI = 0.002 },
		PALADIN_RETRIBUTION = { ref = "STR", build = "Retribution 12/8/31", AGI = 1.249, AP = 0.41, CRITPCT = 22.48, EXPPCT = 23.12, HASTEPCT = 27.41, HITPCT = 0, INT = 1.498, SP = 1.931, STR = 1 },
		PRIEST_SHADOW = { ref = "SP", build = "Shadow 17/0/34", HOLY = 0, INT = 0.251, MP5 = 0, SHADOW = 1, SP = 1, SPELLCRITPCT = 12.71, SPELLHASTEPCT = 6.315, SPELLHITPCT = 11.86, SPI = 0 },
		ROGUE_ASSASSINATION = { ref = "AP", build = "Mutilate 31/20/0", AGI = 1.986, AP = 1, CRITPCT = 23.1, EXPPCT = 28.56, HASTEPCT = 14.08, HITPCT = 15.31, STA = 0, STR = 1.101, WEAPON = 9.924 },
		ROGUE_COMBAT = { ref = "AP", build = "Combat Maces 21/30/0", AGI = 1.824, AP = 1, CRITPCT = 19.07, EXPPCT = 24.42, HASTEPCT = 16.31, HITPCT = 16.19, STA = 0, STR = 1.099, WEAPON = 8.051 },
		ROGUE_SUBTLETY = { ref = "AP", build = "Hemorrhage 12/8/31", AGI = 1.831, AP = 1, CRITPCT = 19.05, EXPPCT = 20.96, HASTEPCT = 15.73, HITPCT = 12.91, STA = 0, STR = 1.103, WEAPON = 8.063 },
		SHAMAN_ELEMENTAL = { ref = "SP", build = "Elemental 31/11/9", INT = 0.201, MP5 = 0, NATURE = 0.881, SP = 1, SPELLCRITPCT = 10.16, SPELLHASTEPCT = 10.9, SPELLHITPCT = 15.34 },
		SHAMAN_ENHANCEMENT = { ref = "STR", build = "Enhancement 17/31/3 (Elemental Focus, Windfury Weapon)", AGI = 0.592, AP = 0.454, CRITPCT = 10.69, EXPPCT = 20.87, HASTEPCT = 5.345, HITPCT = 0, INT = 0.913, NATURE = 0.428, SP = 0.821, SPELLCRITPCT = 5.826, SPELLHITPCT = 0, STR = 1 },
		WARLOCK_AFFLICTION = { ref = "SP", build = "Affliction 35/11/5 (Wrack)", FIRE = 0, INT = 0.274, MP5 = 0.129, SHADOW = 1, SP = 1, SPELLCRITPCT = 9.864, SPELLHASTEPCT = 9.821, SPELLHITPCT = 6.244, STA = 0.045 },
		WARLOCK_DEMONOLOGY = { ref = "SP", build = "Demonic Pact 2/31/18", FIRE = 0.176, INT = 0.501, MP5 = 0.361, SHADOW = 0.788, SP = 1, SPELLCRITPCT = 11.03, SPELLHASTEPCT = 9.391, SPELLHITPCT = 13.83, STA = 0 },
		WARLOCK_DESTRUCTION = { ref = "SP", build = "Shadow Bolt 20/0/31", FIRE = 0.207, INT = 0.336, MP5 = 0.2, SHADOW = 0.774, SP = 1, SPELLCRITPCT = 11.57, SPELLHASTEPCT = 8.954, SPELLHITPCT = 12.36, STA = 0.056 },
		WARRIOR_ARMS = { ref = "STR", build = "Arms 32/18/1", AGI = 0.869, AP = 0.454, CRITPCT = 16.09, EXPPCT = 10.95, HASTEPCT = 8.471, HITPCT = 0, STR = 1 },
		WARRIOR_FURY = { ref = "STR", build = "Fury 18/31/2", AGI = 0.822, AP = 0.454, CRITPCT = 14.69, EXPPCT = 12.06, HASTEPCT = 9.649, HITPCT = 7.616, STR = 1 },
	},
}
