-- GearAdvisor - Data/SimWeights.lua (generado por tools/mythicsim/update.py; no editar a mano)
-- Pesos de dano medidos por MythicSim en WoW Forever: dano por punto respecto a la estadistica
-- de referencia (ref = 1); golpe, critico, celeridad y pericia, por cada 1 %. Weights.lua los pasa
-- a la escala de Allegro. Fuente: https://mythicsim.com/wow-forever/stat-priority/
local _, TS = ...; local ns = TS.GA

ns.SIM_WEIGHTS = {
	source = "MythicSim", url = "https://mythicsim.com/wow-forever/stat-priority/", date = "2026-12-16", client = "1.60.1.70707",
	specs = {
		DRUID_BALANCE = { ref = "SP", build = "Moonkin 38/0/13", ARCANE = 0.581, INT = 0.302, MP5 = 0.336, NATURE = 0.418, SP = 1, SPELLCRITPCT = 9.376, SPELLHASTEPCT = 8.525, SPELLHITPCT = 11.37, SPI = 0.188 },
		DRUID_FERAL = { ref = "AGI", build = "Feral 9/32/10 (Naturalist)", AGI = 1, AP = 0.359, CRITPCT = 10.97, EXPPCT = 7.419, FERALAP = 0.358, HASTEPCT = 4.086, HITPCT = 7.51, STR = 0.861, WEAPON = 3.179 },
		HUNTER_BEASTMASTERY = { ref = "AGI", build = "Beast Mastery 31/20/0 (weave)", AGI = 1, AP = 0.122, CRITPCT = 12.49, EXPPCT = 8.935, HASTEPCT = 6.806, HITPCT = 1.798, INT = 0.796, MP5 = 1.379, RAP = 0.277, STR = 0.134, WEAPON = 1.237 },
		HUNTER_MARKSMANSHIP = { ref = "AGI", build = "Marksmanship 7/31/13 (Cat, weave)", AGI = 1, AP = 0.111, CRITPCT = 12.31, EXPPCT = 6.439, HASTEPCT = 3.943, HITPCT = 2.114, INT = 0.792, MP5 = 1.048, RAP = 0.283, STR = 0.122, WEAPON = 1.763 },
		HUNTER_SURVIVAL = { ref = "AGI", build = "Survival 0/20/31 (light weave)", AGI = 1, AP = 0.211, CRITPCT = 11.64, EXPPCT = 8.923, HASTEPCT = 6.928, HITPCT = 0.93, INT = 0.774, MP5 = 1.482, RAP = 0.185, STR = 0.231, WEAPON = 1.444 },
		MAGE_ARCANE = { ref = "SP", build = "Arc Fire 32/16/3", ARCANE = 0.547, FIRE = 0.453, FROST = 0, INT = 1.11, MP5 = 1.635, SP = 1, SPELLCRITPCT = 10.87, SPELLHASTEPCT = 1.171, SPELLHITPCT = 20.52, SPI = 1.713 },
		MAGE_FIRE = { ref = "SP", build = "Fire Arcane Blast 16/32/3", ARCANE = 0.127, FIRE = 0.873, FROST = 0, INT = 0.519, MP5 = 0.713, SP = 1, SPELLCRITPCT = 12.37, SPELLHASTEPCT = -1.642, SPELLHITPCT = 17.12, SPI = 0.578 },
		MAGE_FROST = { ref = "SP", build = "Missile Barrage 14/5/32", ARCANE = 0.153, FIRE = 0.002, FROST = 0.846, INT = 0.447, MP5 = 0.615, SP = 1, SPELLCRITPCT = 9.302, SPELLHASTEPCT = 9.086, SPELLHITPCT = 16.38, SPI = 0.39 },
		PALADIN_RETRIBUTION = { ref = "STR", build = "Retribution 12/8/31", AGI = 1.273, AP = 0.407, CRITPCT = 22.72, EXPPCT = 21.89, HASTEPCT = 16.7, HITPCT = 0, INT = 2.074, SP = 1.768, STR = 1 },
		PRIEST_SHADOW = { ref = "SP", build = "Shadow 17/0/34", HOLY = 0, INT = 0.262, MP5 = 0, SHADOW = 1, SP = 1, SPELLCRITPCT = 13.23, SPELLHASTEPCT = 6.549, SPELLHITPCT = 11.65, SPI = 0 },
		ROGUE_ASSASSINATION = { ref = "AP", build = "Mutilate 31/20/0", AGI = 1.949, AP = 1, CRITPCT = 22.28, EXPPCT = 29.29, HASTEPCT = 14.86, HITPCT = 17.04, STA = 0, STR = 1.1, WEAPON = 9.701 },
		ROGUE_COMBAT = { ref = "AP", build = "Combat Maces 21/30/0", AGI = 1.817, AP = 1, CRITPCT = 18.96, EXPPCT = 24.37, HASTEPCT = 15.89, HITPCT = 16.74, STA = 0, STR = 1.1, WEAPON = 8.389 },
		ROGUE_SUBTLETY = { ref = "AP", build = "Hemorrhage 12/8/31", AGI = 1.863, AP = 1, CRITPCT = 20.04, EXPPCT = 18.58, HASTEPCT = 11.69, HITPCT = 11.77, STA = 0, STR = 1.102, WEAPON = 7.517 },
		SHAMAN_ELEMENTAL = { ref = "SP", build = "Elemental 31/11/9", INT = 0.206, MP5 = 0, NATURE = 0.89, SP = 1, SPELLCRITPCT = 10.1, SPELLHASTEPCT = 11.28, SPELLHITPCT = 15.02 },
		SHAMAN_ENHANCEMENT = { ref = "STR", build = "Enhancement 17/31/3 (Elemental Focus, Windfury Weapon)", AGI = 0.588, AP = 0.455, CRITPCT = 10.53, EXPPCT = 21.91, HASTEPCT = 8.627, HITPCT = 0, INT = 1.373, NATURE = 0.441, SP = 0.801, SPELLCRITPCT = 5.824, SPELLHITPCT = 0, STR = 1 },
		WARLOCK_AFFLICTION = { ref = "SP", build = "Affliction 35/11/5 (Wrack)", FIRE = 0, INT = 0.27, MP5 = 0.287, SHADOW = 1, SP = 1, SPELLCRITPCT = 9.658, SPELLHASTEPCT = 9.768, SPELLHITPCT = 6.032, STA = 0.035 },
		WARLOCK_DEMONOLOGY = { ref = "SP", build = "Demonic Pact 2/31/18", FIRE = 0.184, INT = 0.306, MP5 = 0.374, SHADOW = 0.778, SP = 1, SPELLCRITPCT = 10.63, SPELLHASTEPCT = 9.265, SPELLHITPCT = 12.19, STA = 0 },
		WARLOCK_DESTRUCTION = { ref = "SP", build = "Shadow Bolt 20/0/31", FIRE = 0.215, INT = 0.303, MP5 = 0.353, SHADOW = 0.769, SP = 1, SPELLCRITPCT = 11.5, SPELLHASTEPCT = 8.324, SPELLHITPCT = 12.13, STA = 0.044 },
		WARRIOR_ARMS = { ref = "STR", build = "Arms 32/18/1", AGI = 0.862, AP = 0.454, CRITPCT = 15.65, EXPPCT = 11.35, HASTEPCT = 6.734, HITPCT = 0, STR = 1 },
		WARRIOR_FURY = { ref = "STR", build = "Fury 18/31/2", AGI = 0.773, AP = 0.454, CRITPCT = 14, EXPPCT = 12.39, HASTEPCT = 8.622, HITPCT = 6.405, STR = 1 },
	},
}
