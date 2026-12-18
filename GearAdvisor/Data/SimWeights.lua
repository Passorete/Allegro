-- GearAdvisor - Data/SimWeights.lua (generado por tools/mythicsim/update.py; no editar a mano)
-- Pesos de dano medidos por MythicSim en WoW Forever: dano por punto respecto a la estadistica
-- de referencia (ref = 1); golpe, critico, celeridad y pericia, por cada 1 %. Weights.lua los pasa
-- a la escala de Allegro. Fuente: https://mythicsim.com/wow-forever/stat-priority/
local _, TS = ...; local ns = TS.GA

ns.SIM_WEIGHTS = {
	source = "MythicSim", url = "https://mythicsim.com/wow-forever/stat-priority/", date = "2026-12-18", client = "1.60.1.70707",
	specs = {
		DRUID_BALANCE = { ref = "SP", build = "Moonkin 38/0/13", ARCANE = 0.581, INT = 0.303, MP5 = 0.324, NATURE = 0.418, SP = 1, SPELLCRITPCT = 9.668, SPELLHASTEPCT = 8.903, SPELLHITPCT = 11.62, SPI = 0.181 },
		DRUID_FERAL = { ref = "AGI", build = "Feral 9/32/10 (Naturalist)", AGI = 1, AP = 0.355, CRITPCT = 11.06, EXPPCT = 7.695, FERALAP = 0.353, HASTEPCT = 4.046, HITPCT = 7.823, STR = 0.85, WEAPON = 3.138 },
		HUNTER_BEASTMASTERY = { ref = "AGI", build = "Beast Mastery 31/20/0 (weave)", AGI = 1, AP = 0.119, CRITPCT = 12.62, EXPPCT = 8.149, HASTEPCT = 6.757, HITPCT = 1.935, INT = 0.781, MP5 = 1.224, RAP = 0.275, STR = 0.131, WEAPON = 1.216 },
		HUNTER_MARKSMANSHIP = { ref = "AGI", build = "Marksmanship 7/31/13 (Cat, weave)", AGI = 1, AP = 0.111, CRITPCT = 12.34, EXPPCT = 6.345, HASTEPCT = 4.335, HITPCT = 1.994, INT = 0.812, MP5 = 1.087, RAP = 0.282, STR = 0.122, WEAPON = 1.755 },
		HUNTER_SURVIVAL = { ref = "AGI", build = "Survival 0/20/31 (light weave)", AGI = 1, AP = 0.206, CRITPCT = 11.6, EXPPCT = 9.257, HASTEPCT = 5.461, HITPCT = 1.329, INT = 0.879, MP5 = 1.537, RAP = 0.188, STR = 0.226, WEAPON = 1.438 },
		MAGE_ARCANE = { ref = "SP", build = "Arc Fire 32/16/3", ARCANE = 0.558, FIRE = 0.442, FROST = 0, INT = 1.052, MP5 = 1.151, SP = 1, SPELLCRITPCT = 10.96, SPELLHASTEPCT = 3.597, SPELLHITPCT = 20.32, SPI = 1.205 },
		MAGE_FIRE = { ref = "SP", build = "Fire Arcane Blast 16/32/3", ARCANE = 0.13, FIRE = 0.87, FROST = 0, INT = 0.602, MP5 = 0.735, SP = 1, SPELLCRITPCT = 12.06, SPELLHASTEPCT = -1.501, SPELLHITPCT = 16.36, SPI = 0.576 },
		MAGE_FROST = { ref = "SP", build = "Missile Barrage 14/5/32", ARCANE = 0.156, FIRE = 0.002, FROST = 0.843, INT = 0.41, MP5 = 0.545, SP = 1, SPELLCRITPCT = 9.28, SPELLHASTEPCT = 9.254, SPELLHITPCT = 1.75, SPI = 0.352 },
		PALADIN_RETRIBUTION = { ref = "STR", build = "Retribution 12/8/31", AGI = 0.874, AP = 0.403, CRITPCT = 15.67, EXPPCT = 22.9, HASTEPCT = 12.17, HITPCT = 0, INT = 0.746, SP = 0.982, STR = 1 },
		PRIEST_SHADOW = { ref = "SP", build = "Shadow 17/0/34", HOLY = 0, INT = 0.266, MP5 = 0, SHADOW = 1, SP = 1, SPELLCRITPCT = 13.28, SPELLHASTEPCT = 6.649, SPELLHITPCT = 11.78, SPI = 0 },
		ROGUE_ASSASSINATION = { ref = "AP", build = "Mutilate 31/20/0", AGI = 1.955, AP = 1, CRITPCT = 22.28, EXPPCT = 29.81, HASTEPCT = 15.18, HITPCT = 17.72, STA = 0, STR = 1.103, WEAPON = 9.701 },
		ROGUE_COMBAT = { ref = "AP", build = "Combat Maces 21/30/0", AGI = 1.812, AP = 1, CRITPCT = 18.95, EXPPCT = 25.87, HASTEPCT = 16.3, HITPCT = 16.98, STA = 0, STR = 1.1, WEAPON = 8.396 },
		ROGUE_SUBTLETY = { ref = "AP", build = "Hemorrhage 12/8/31", AGI = 1.85, AP = 1, CRITPCT = 19.69, EXPPCT = 19.57, HASTEPCT = 12.25, HITPCT = 12.54, STA = 0, STR = 1.102, WEAPON = 7.524 },
		SHAMAN_ELEMENTAL = { ref = "SP", build = "Elemental 31/11/9", INT = 0.205, MP5 = 0, NATURE = 0.89, SP = 1, SPELLCRITPCT = 10.28, SPELLHASTEPCT = 11.66, SPELLHITPCT = 14.99 },
		SHAMAN_ENHANCEMENT = { ref = "STR", build = "Enhancement 17/31/3 (Elemental Focus, Windfury Weapon)", AGI = 0.611, AP = 0.455, CRITPCT = 10.96, EXPPCT = 22.32, HASTEPCT = 9.037, HITPCT = 0, INT = 1.412, NATURE = 0.441, SP = 0.801, SPELLCRITPCT = 5.939, SPELLHITPCT = 0, STR = 1 },
		WARLOCK_AFFLICTION = { ref = "SP", build = "Affliction 35/11/5 (Wrack)", FIRE = 0, INT = 0.278, MP5 = 0.295, SHADOW = 1, SP = 1, SPELLCRITPCT = 9.949, SPELLHASTEPCT = 10.04, SPELLHITPCT = 6.215, STA = 0.035 },
		WARLOCK_DEMONOLOGY = { ref = "SP", build = "Demonic Pact 2/31/18", FIRE = 0.184, INT = 0.316, MP5 = 0.385, SHADOW = 0.778, SP = 1, SPELLCRITPCT = 10.91, SPELLHASTEPCT = 9.537, SPELLHITPCT = 12.54, STA = 0 },
		WARLOCK_DESTRUCTION = { ref = "SP", build = "Shadow Bolt 20/0/31", FIRE = 0.215, INT = 0.312, MP5 = 0.364, SHADOW = 0.769, SP = 1, SPELLCRITPCT = 11.83, SPELLHASTEPCT = 8.587, SPELLHITPCT = 12.47, STA = 0.044 },
		WARRIOR_ARMS = { ref = "STR", build = "Arms 32/18/1", AGI = 0.876, AP = 0.454, CRITPCT = 15.93, EXPPCT = 12.34, HASTEPCT = 6.966, HITPCT = 0, STR = 1 },
		WARRIOR_FURY = { ref = "STR", build = "Fury 18/31/2", AGI = 0.781, AP = 0.454, CRITPCT = 14.11, EXPPCT = 13.26, HASTEPCT = 8.946, HITPCT = 6.77, STR = 1 },
	},
}
