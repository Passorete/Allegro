-- GearAdvisor - Data/SimWeights.lua (generado por tools/mythicsim/update.py; no editar a mano)
-- Pesos de dano medidos por MythicSim en WoW Forever: dano por punto respecto a la estadistica
-- de referencia (ref = 1); golpe, critico, celeridad y pericia, por cada 1 %. Weights.lua los pasa
-- a la escala de Allegro. Fuente: https://mythicsim.com/wow-forever/stat-priority/
local _, TS = ...; local ns = TS.GA

ns.SIM_WEIGHTS = {
	source = "MythicSim", url = "https://mythicsim.com/wow-forever/stat-priority/", date = "2026-12-20", client = "1.60.1.70707",
	specs = {
		DRUID_BALANCE = { ref = "SP", build = "Moonkin 38/0/13", ARCANE = 0.618, INT = 0.241, MP5 = 0.102, NATURE = 0.381, SP = 1, SPELLCRITPCT = 9.987, SPELLHASTEPCT = 9.162, SPELLHITPCT = 11.61, SPI = 0.06 },
		DRUID_FERAL = { ref = "AGI", build = "Feral 9/32/10 (Naturalist)", AGI = 1, AP = 0.368, CRITPCT = 10.93, EXPPCT = 7.692, FERALAP = 0.368, HASTEPCT = 3.703, HITPCT = 7.771, STR = 0.881, WEAPON = 3.271 },
		HUNTER_BEASTMASTERY = { ref = "AGI", build = "Beast Mastery 31/20/0 (weave)", AGI = 1, AP = 0.117, CRITPCT = 13.04, EXPPCT = 7.833, HASTEPCT = 4.7, HITPCT = 1.4, INT = 0.815, MP5 = 1.233, RAP = 0.275, STR = 0.128, WEAPON = 1.24 },
		HUNTER_MARKSMANSHIP = { ref = "AGI", build = "Marksmanship 7/31/13 (Cat, weave)", AGI = 1, AP = 0.108, CRITPCT = 12.23, EXPPCT = 6.169, HASTEPCT = 4.046, HITPCT = 1.692, INT = 0.694, MP5 = 0.725, RAP = 0.286, STR = 0.118, WEAPON = 1.755 },
		HUNTER_SURVIVAL = { ref = "AGI", build = "Survival 0/20/31 (light weave)", AGI = 1, AP = 0.198, CRITPCT = 11.55, EXPPCT = 8.666, HASTEPCT = 5.487, HITPCT = 1.473, INT = 0.915, MP5 = 1.073, RAP = 0.193, STR = 0.218, WEAPON = 1.422 },
		MAGE_ARCANE = { ref = "SP", build = "Arc Fire 32/16/3", ARCANE = 0.568, FIRE = 0.432, FROST = 0, INT = 0.827, MP5 = 0.5, SP = 1, SPELLCRITPCT = 11.54, SPELLHASTEPCT = 5.749, SPELLHITPCT = 17.23, SPI = 0.544 },
		MAGE_FIRE = { ref = "SP", build = "Fire Arcane Blast 16/32/3", ARCANE = 0.129, FIRE = 0.871, FROST = 0, INT = 0.435, MP5 = 0.308, SP = 1, SPELLCRITPCT = 12.3, SPELLHASTEPCT = -1.672, SPELLHITPCT = 16.29, SPI = 0.27 },
		MAGE_FROST = { ref = "SP", build = "Missile Barrage 14/5/32", ARCANE = 0.153, FIRE = 0.002, FROST = 0.843, INT = 0.278, MP5 = 0.234, SP = 1, SPELLCRITPCT = 9.273, SPELLHASTEPCT = 10.27, SPELLHITPCT = 1.567, SPI = 0.09 },
		PALADIN_RETRIBUTION = { ref = "STR", build = "Retribution 12/8/31", AGI = 0.872, AP = 0.4, CRITPCT = 15.73, EXPPCT = 22.57, HASTEPCT = 12.59, HITPCT = 0, INT = 0.754, SP = 0.993, STR = 1 },
		PRIEST_SHADOW = { ref = "SP", build = "Shadow 17/0/34", HOLY = 0, INT = 0.268, MP5 = 0, SHADOW = 1, SP = 1, SPELLCRITPCT = 13.21, SPELLHASTEPCT = 6.737, SPELLHITPCT = 11.5, SPI = 0 },
		ROGUE_ASSASSINATION = { ref = "AP", build = "Mutilate 31/20/0", AGI = 1.971, AP = 1, CRITPCT = 22.3, EXPPCT = 30.13, HASTEPCT = 14.39, HITPCT = 17.53, STA = 0, STR = 1.099, WEAPON = 9.673 },
		ROGUE_COMBAT = { ref = "AP", build = "Combat Maces 21/30/0", AGI = 1.812, AP = 1, CRITPCT = 19.03, EXPPCT = 25.75, HASTEPCT = 16.3, HITPCT = 16.98, STA = 0, STR = 1.1, WEAPON = 8.39 },
		ROGUE_SUBTLETY = { ref = "AP", build = "Hemorrhage 12/8/31", AGI = 1.843, AP = 1, CRITPCT = 19.56, EXPPCT = 19.47, HASTEPCT = 11.97, HITPCT = 12.8, STA = 0, STR = 1.099, WEAPON = 7.512 },
		SHAMAN_ELEMENTAL = { ref = "SP", build = "Elemental 31/11/9", INT = 0.207, MP5 = 0, NATURE = 0.888, SP = 1, SPELLCRITPCT = 10.31, SPELLHASTEPCT = 11.34, SPELLHITPCT = 14.98 },
		SHAMAN_ENHANCEMENT = { ref = "STR", build = "Enhancement 17/31/3 (Elemental Focus, Windfury Weapon)", AGI = 0.595, AP = 0.455, CRITPCT = 10.85, EXPPCT = 23.85, HASTEPCT = 8.421, HITPCT = 0, INT = 1.184, NATURE = 0.435, SP = 0.806, SPELLCRITPCT = 6.15, SPELLHITPCT = 0, STR = 1 },
		WARLOCK_AFFLICTION = { ref = "SP", build = "Affliction 35/11/5 (Wrack)", FIRE = 0, INT = 0.285, MP5 = 0.313, SHADOW = 1, SP = 1, SPELLCRITPCT = 9.957, SPELLHASTEPCT = 9.555, SPELLHITPCT = 6.233, STA = 0.035 },
		WARLOCK_DEMONOLOGY = { ref = "SP", build = "Demonic Pact 2/31/18", FIRE = 0.183, INT = 0.367, MP5 = 0.36, SHADOW = 0.781, SP = 1, SPELLCRITPCT = 10.84, SPELLHASTEPCT = 9.47, SPELLHITPCT = 12.42, STA = 0 },
		WARLOCK_DESTRUCTION = { ref = "SP", build = "Shadow Bolt 20/0/31", FIRE = 0.214, INT = 0.376, MP5 = 0.373, SHADOW = 0.769, SP = 1, SPELLCRITPCT = 11.81, SPELLHASTEPCT = 7.983, SPELLHITPCT = 12.86, STA = 0.044 },
		WARRIOR_ARMS = { ref = "STR", build = "Arms 32/18/1", AGI = 0.879, AP = 0.454, CRITPCT = 16.14, EXPPCT = 12.43, HASTEPCT = 6.692, HITPCT = 0, STR = 1 },
		WARRIOR_FURY = { ref = "STR", build = "Fury 18/31/2", AGI = 0.786, AP = 0.454, CRITPCT = 14.11, EXPPCT = 13.74, HASTEPCT = 8.606, HITPCT = 6.729, STR = 1 },
	},
}
