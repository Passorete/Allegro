-- GearAdvisor - Data/SimWeights.lua (generado por tools/mythicsim/update.py; no editar a mano)
-- Pesos de dano medidos por MythicSim en WoW Forever: dano por punto respecto a la estadistica
-- de referencia (ref = 1); golpe, critico, celeridad y pericia, por cada 1 %. Weights.lua los pasa
-- a la escala de Allegro. Fuente: https://mythicsim.com/wow-forever/stat-priority/
local _, TS = ...; local ns = TS.GA

ns.SIM_WEIGHTS = {
	source = "MythicSim", url = "https://mythicsim.com/wow-forever/stat-priority/", date = "2026-12-24", client = "1.60.1.70707",
	specs = {
		DRUID_BALANCE = { ref = "SP", build = "Moonkin 38/0/13", ARCANE = 0.612, INT = 0.249, MP5 = 0.151, NATURE = 0.388, SP = 1, SPELLCRITPCT = 9.917, SPELLHASTEPCT = 9.432, SPELLHITPCT = 11.08, SPI = 0.085 },
		DRUID_FERAL = { ref = "AGI", build = "Feral 9/32/10 (Naturalist)", AGI = 1, AP = 0.363, CRITPCT = 10.97, EXPPCT = 7.781, FERALAP = 0.363, HASTEPCT = 3.884, HITPCT = 7.871, STR = 0.901, WEAPON = 3.228 },
		HUNTER_BEASTMASTERY = { ref = "AGI", build = "Beast Mastery 31/20/0 (weave)", AGI = 1, AP = 0.109, CRITPCT = 12.29, EXPPCT = 6.806, HASTEPCT = 3.535, HITPCT = 1.411, INT = 0.552, MP5 = 0.34, RAP = 0.282, STR = 0.119, WEAPON = 1.239 },
		HUNTER_MARKSMANSHIP = { ref = "AGI", build = "Marksmanship 7/31/13 (Cat, weave)", AGI = 1, AP = 0.104, CRITPCT = 11.84, EXPPCT = 5.483, HASTEPCT = 2.244, HITPCT = 1.947, INT = 0.444, MP5 = 0.021, RAP = 0.29, STR = 0.113, WEAPON = 1.716 },
		HUNTER_SURVIVAL = { ref = "AGI", build = "Survival 0/20/31 (light weave)", AGI = 1, AP = 0.196, CRITPCT = 11.35, EXPPCT = 7.919, HASTEPCT = 5.235, HITPCT = 1.376, INT = 0.752, MP5 = 0.916, RAP = 0.196, STR = 0.215, WEAPON = 1.426 },
		MAGE_ARCANE = { ref = "SP", build = "Arc Fire 32/16/3", ARCANE = 0.566, FIRE = 0.432, FROST = 0, INT = 0.871, MP5 = 0.613, SP = 1, SPELLCRITPCT = 11.93, SPELLHASTEPCT = 5.611, SPELLHITPCT = 18.95, SPI = 0.653 },
		MAGE_FIRE = { ref = "SP", build = "Fire Arcane Blast 16/32/3", ARCANE = 0.131, FIRE = 0.871, FROST = 0, INT = 0.443, MP5 = 0.305, SP = 1, SPELLCRITPCT = 12.11, SPELLHASTEPCT = -1.846, SPELLHITPCT = 16.51, SPI = 0.262 },
		MAGE_FROST = { ref = "SP", build = "Missile Barrage 14/5/32", ARCANE = 0.154, FIRE = 0.002, FROST = 0.844, INT = 0.427, MP5 = 0.477, SP = 1, SPELLCRITPCT = 9.348, SPELLHASTEPCT = 9.496, SPELLHITPCT = 1.795, SPI = 0.183 },
		PALADIN_RETRIBUTION = { ref = "STR", build = "Retribution 12/8/31", AGI = 0.911, AP = 0.416, CRITPCT = 16.27, EXPPCT = 23.36, HASTEPCT = 13.4, HITPCT = 0, INT = 0.902, SP = 0.862, STR = 1 },
		PRIEST_SHADOW = { ref = "SP", build = "Shadow 17/0/34", HOLY = 0, INT = 0.279, MP5 = 0, SHADOW = 1, SP = 1, SPELLCRITPCT = 13.33, SPELLHASTEPCT = 6.784, SPELLHITPCT = 11.61, SPI = 0 },
		ROGUE_ASSASSINATION = { ref = "AP", build = "Mutilate 31/20/0", AGI = 1.987, AP = 1, CRITPCT = 24.03, EXPPCT = 29.42, HASTEPCT = 14.1, HITPCT = 15.52, STA = 0, STR = 1.103, WEAPON = 9.681 },
		ROGUE_COMBAT = { ref = "AP", build = "Combat Maces 21/30/0", AGI = 1.842, AP = 1, CRITPCT = 19.38, EXPPCT = 26.33, HASTEPCT = 15.73, HITPCT = 16.55, STA = 0, STR = 1.099, WEAPON = 8.404 },
		ROGUE_SUBTLETY = { ref = "AP", build = "Hemorrhage 12/8/31", AGI = 1.863, AP = 1, CRITPCT = 20.23, EXPPCT = 19.6, HASTEPCT = 11.82, HITPCT = 12.79, STA = 0, STR = 1.102, WEAPON = 7.512 },
		SHAMAN_ELEMENTAL = { ref = "SP", build = "Elemental 31/11/9", INT = 0.21, MP5 = 0, NATURE = 0.89, SP = 1, SPELLCRITPCT = 10.43, SPELLHASTEPCT = 12.07, SPELLHITPCT = 14.95 },
		SHAMAN_ENHANCEMENT = { ref = "STR", build = "Enhancement 17/31/3 (Elemental Focus, Windfury Weapon)", AGI = 0.611, AP = 0.455, CRITPCT = 11.22, EXPPCT = 22.23, HASTEPCT = 11.11, HITPCT = 0, INT = 1.025, NATURE = 0.441, SP = 0.666, SPELLCRITPCT = 5.738, SPELLHITPCT = 0, STR = 1 },
		WARLOCK_AFFLICTION = { ref = "SP", build = "Affliction 35/11/5 (Wrack)", FIRE = 0, INT = 0.314, MP5 = 0.341, SHADOW = 1, SP = 1, SPELLCRITPCT = 9.815, SPELLHASTEPCT = 9.203, SPELLHITPCT = 6.753, STA = 0.034 },
		WARLOCK_DEMONOLOGY = { ref = "SP", build = "Demonic Pact 2/31/18", FIRE = 0.184, INT = 0.498, MP5 = 0.432, SHADOW = 0.781, SP = 1, SPELLCRITPCT = 11.37, SPELLHASTEPCT = 9.08, SPELLHITPCT = 14.56, STA = 0 },
		WARLOCK_DESTRUCTION = { ref = "SP", build = "Shadow Bolt 20/0/31", FIRE = 0.208, INT = 0.401, MP5 = 0.373, SHADOW = 0.776, SP = 1, SPELLCRITPCT = 11.63, SPELLHASTEPCT = 11.88, SPELLHITPCT = 11.88, STA = 0 },
		WARRIOR_ARMS = { ref = "STR", build = "Arms 32/18/1", AGI = 0.881, AP = 0.454, CRITPCT = 16.16, EXPPCT = 12.44, HASTEPCT = 6.692, HITPCT = 0, STR = 1 },
		WARRIOR_FURY = { ref = "STR", build = "Fury 18/31/2", AGI = 0.787, AP = 0.454, CRITPCT = 14.15, EXPPCT = 13.78, HASTEPCT = 8.633, HITPCT = 6.743, STR = 1 },
	},
}
