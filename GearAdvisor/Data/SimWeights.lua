-- GearAdvisor - Data/SimWeights.lua (generado por tools/mythicsim/update.py; no editar a mano)
-- Pesos de dano medidos por MythicSim en WoW Forever: dano por punto respecto a la estadistica
-- de referencia (ref = 1); golpe, critico, celeridad y pericia, por cada 1 %. Weights.lua los pasa
-- a la escala de Allegro. Fuente: https://mythicsim.com/wow-forever/stat-priority/
local _, TS = ...; local ns = TS.GA

ns.SIM_WEIGHTS = {
	source = "MythicSim", url = "https://mythicsim.com/wow-forever/stat-priority/", date = "2026-12-22", client = "1.60.1.70707",
	specs = {
		DRUID_BALANCE = { ref = "SP", build = "Moonkin 38/0/13", ARCANE = 0.616, INT = 0.248, MP5 = 0.163, NATURE = 0.384, SP = 1, SPELLCRITPCT = 10.03, SPELLHASTEPCT = 9.29, SPELLHITPCT = 12.18, SPI = 0.079 },
		DRUID_FERAL = { ref = "AGI", build = "Feral 9/32/10 (Naturalist)", AGI = 1, AP = 0.363, CRITPCT = 10.96, EXPPCT = 7.752, FERALAP = 0.363, HASTEPCT = 3.863, HITPCT = 7.842, STR = 0.902, WEAPON = 3.233 },
		HUNTER_BEASTMASTERY = { ref = "AGI", build = "Beast Mastery 31/20/0 (weave)", AGI = 1, AP = 0.115, CRITPCT = 12.55, EXPPCT = 7.488, HASTEPCT = 4.614, HITPCT = 1.149, INT = 0.833, MP5 = 1.248, RAP = 0.278, STR = 0.126, WEAPON = 1.243 },
		HUNTER_MARKSMANSHIP = { ref = "AGI", build = "Marksmanship 7/31/13 (Cat, weave)", AGI = 1, AP = 0.105, CRITPCT = 11.83, EXPPCT = 6.171, HASTEPCT = 2.898, HITPCT = 2.312, INT = 0.704, MP5 = 0.749, RAP = 0.29, STR = 0.116, WEAPON = 1.721 },
		HUNTER_SURVIVAL = { ref = "AGI", build = "Survival 0/20/31 (light weave)", AGI = 1, AP = 0.195, CRITPCT = 11.46, EXPPCT = 8.333, HASTEPCT = 5.113, HITPCT = 1.406, INT = 0.914, MP5 = 1.085, RAP = 0.193, STR = 0.214, WEAPON = 1.408 },
		MAGE_ARCANE = { ref = "SP", build = "Arc Fire 32/16/3", ARCANE = 0.567, FIRE = 0.431, FROST = 0, INT = 0.835, MP5 = 0.58, SP = 1, SPELLCRITPCT = 11.55, SPELLHASTEPCT = 5.196, SPELLHITPCT = 18.09, SPI = 0.616 },
		MAGE_FIRE = { ref = "SP", build = "Fire Arcane Blast 16/32/3", ARCANE = 0.131, FIRE = 0.871, FROST = 0, INT = 0.426, MP5 = 0.286, SP = 1, SPELLCRITPCT = 11.56, SPELLHASTEPCT = -2.049, SPELLHITPCT = 15.73, SPI = 0.244 },
		MAGE_FROST = { ref = "SP", build = "Missile Barrage 14/5/32", ARCANE = 0.154, FIRE = 0.002, FROST = 0.844, INT = 0.257, MP5 = 0.222, SP = 1, SPELLCRITPCT = 9.386, SPELLHASTEPCT = 10.47, SPELLHITPCT = 1.527, SPI = 0.117 },
		PALADIN_RETRIBUTION = { ref = "STR", build = "Retribution 12/8/31", AGI = 0.867, AP = 0.402, CRITPCT = 15.61, EXPPCT = 23.59, HASTEPCT = 13.04, HITPCT = 0, INT = 0.752, SP = 0.993, STR = 1 },
		PRIEST_SHADOW = { ref = "SP", build = "Shadow 17/0/34", HOLY = 0, INT = 0.279, MP5 = 0, SHADOW = 1, SP = 1, SPELLCRITPCT = 13.33, SPELLHASTEPCT = 6.784, SPELLHITPCT = 11.61, SPI = 0 },
		ROGUE_ASSASSINATION = { ref = "AP", build = "Mutilate 31/20/0", AGI = 1.965, AP = 1, CRITPCT = 23.48, EXPPCT = 29.58, HASTEPCT = 14, HITPCT = 15.48, STA = 0, STR = 1.103, WEAPON = 9.681 },
		ROGUE_COMBAT = { ref = "AP", build = "Combat Maces 21/30/0", AGI = 1.822, AP = 1, CRITPCT = 18.9, EXPPCT = 26.53, HASTEPCT = 15.42, HITPCT = 16.89, STA = 0, STR = 1.099, WEAPON = 8.404 },
		ROGUE_SUBTLETY = { ref = "AP", build = "Hemorrhage 12/8/31", AGI = 1.843, AP = 1, CRITPCT = 19.71, EXPPCT = 19.44, HASTEPCT = 12, HITPCT = 12.8, STA = 0, STR = 1.099, WEAPON = 7.517 },
		SHAMAN_ELEMENTAL = { ref = "SP", build = "Elemental 31/11/9", INT = 0.211, MP5 = 0, NATURE = 0.887, SP = 1, SPELLCRITPCT = 10.37, SPELLHASTEPCT = 11.39, SPELLHITPCT = 15.06 },
		SHAMAN_ENHANCEMENT = { ref = "STR", build = "Enhancement 17/31/3 (Elemental Focus, Windfury Weapon)", AGI = 0.599, AP = 0.454, CRITPCT = 10.91, EXPPCT = 22.49, HASTEPCT = 11.57, HITPCT = 0, INT = 1.147, NATURE = 0.438, SP = 0.81, SPELLCRITPCT = 6.041, SPELLHITPCT = 0, STR = 1 },
		WARLOCK_AFFLICTION = { ref = "SP", build = "Affliction 35/11/5 (Wrack)", FIRE = 0, INT = 0.29, MP5 = 0.331, SHADOW = 1, SP = 1, SPELLCRITPCT = 10.02, SPELLHASTEPCT = 10.56, SPELLHITPCT = 6.611, STA = 0.033 },
		WARLOCK_DEMONOLOGY = { ref = "SP", build = "Demonic Pact 2/31/18", FIRE = 0.184, INT = 0.498, MP5 = 0.432, SHADOW = 0.781, SP = 1, SPELLCRITPCT = 11.37, SPELLHASTEPCT = 9.08, SPELLHITPCT = 14.56, STA = 0 },
		WARLOCK_DESTRUCTION = { ref = "SP", build = "Shadow Bolt 20/0/31", FIRE = 0.213, INT = 0.349, MP5 = 0.43, SHADOW = 0.771, SP = 1, SPELLCRITPCT = 12.15, SPELLHASTEPCT = 7.486, SPELLHITPCT = 11.96, STA = 0.044 },
		WARRIOR_ARMS = { ref = "STR", build = "Arms 32/18/1", AGI = 0.879, AP = 0.454, CRITPCT = 16.14, EXPPCT = 12.43, HASTEPCT = 6.692, HITPCT = 0, STR = 1 },
		WARRIOR_FURY = { ref = "STR", build = "Fury 18/31/2", AGI = 0.786, AP = 0.454, CRITPCT = 14.11, EXPPCT = 13.74, HASTEPCT = 8.606, HITPCT = 6.729, STR = 1 },
	},
}
