-- GearAdvisor - Data/SimWeights.lua (generado por tools/mythicsim/update.py; no editar a mano)
-- Pesos de dano medidos por MythicSim en WoW Forever: dano por punto respecto a la estadistica
-- de referencia (ref = 1); golpe, critico, celeridad y pericia, por cada 1 %. Weights.lua los pasa
-- a la escala de Allegro. Fuente: https://mythicsim.com/wow-forever/stat-priority/
local _, TS = ...; local ns = TS.GA

ns.SIM_WEIGHTS = {
	source = "MythicSim", url = "https://mythicsim.com/wow-forever/stat-priority/", date = "2026-12-26", client = "1.60.1.70707",
	specs = {
		DRUID_BALANCE = { ref = "SP", build = "Moonkin 38/0/13", ARCANE = 0.612, INT = 0.249, MP5 = 0.151, NATURE = 0.388, SP = 1, SPELLCRITPCT = 9.917, SPELLHASTEPCT = 9.432, SPELLHITPCT = 11.08, SPI = 0.085 },
		DRUID_FERAL = { ref = "AGI", build = "Feral 9/32/10 (Naturalist)", AGI = 1, AP = 0.363, CRITPCT = 10.97, EXPPCT = 7.781, FERALAP = 0.363, HASTEPCT = 3.884, HITPCT = 7.871, STR = 0.901, WEAPON = 3.228 },
		HUNTER_BEASTMASTERY = { ref = "AGI", build = "Beast Mastery 31/20/0 (weave)", AGI = 1, AP = 0.112, CRITPCT = 12.26, EXPPCT = 6.781, HASTEPCT = 3.561, HITPCT = 1.446, INT = 0.555, MP5 = 0.341, RAP = 0.283, STR = 0.123, WEAPON = 1.25 },
		HUNTER_MARKSMANSHIP = { ref = "AGI", build = "Marksmanship 7/31/13 (Cat, weave)", AGI = 1, AP = 0.107, CRITPCT = 12.07, EXPPCT = 5.386, HASTEPCT = 2.166, HITPCT = 1.929, INT = 0.447, MP5 = 0.022, RAP = 0.286, STR = 0.119, WEAPON = 1.717 },
		HUNTER_SURVIVAL = { ref = "AGI", build = "Survival 0/20/31 (light weave)", AGI = 1, AP = 0.194, CRITPCT = 11.45, EXPPCT = 7.048, HASTEPCT = 4.917, HITPCT = 1.265, INT = 0.503, MP5 = 0.201, RAP = 0.195, STR = 0.214, WEAPON = 1.425 },
		MAGE_ARCANE = { ref = "SP", build = "Arc Fire 32/16/3", ARCANE = 0.566, FIRE = 0.432, FROST = 0, INT = 0.871, MP5 = 0.613, SP = 1, SPELLCRITPCT = 11.93, SPELLHASTEPCT = 5.611, SPELLHITPCT = 18.95, SPI = 0.653 },
		MAGE_FIRE = { ref = "SP", build = "Fire Arcane Blast 16/32/3", ARCANE = 0.131, FIRE = 0.871, FROST = 0, INT = 0.443, MP5 = 0.305, SP = 1, SPELLCRITPCT = 12.11, SPELLHASTEPCT = -1.846, SPELLHITPCT = 16.51, SPI = 0.262 },
		MAGE_FROST = { ref = "SP", build = "Missile Barrage 14/5/32", ARCANE = 0.154, FIRE = 0.002, FROST = 0.844, INT = 0.427, MP5 = 0.477, SP = 1, SPELLCRITPCT = 9.348, SPELLHASTEPCT = 9.496, SPELLHITPCT = 1.795, SPI = 0.183 },
		PALADIN_RETRIBUTION = { ref = "STR", build = "Retribution 12/8/31", AGI = 0.872, AP = 0.416, CRITPCT = 15.73, EXPPCT = 22.96, HASTEPCT = 13.41, HITPCT = 0, INT = 0.894, SP = 0.858, STR = 1 },
		PRIEST_SHADOW = { ref = "SP", build = "Shadow 17/0/34", HOLY = 0, INT = 0.279, MP5 = 0, SHADOW = 1, SP = 1, SPELLCRITPCT = 13.33, SPELLHASTEPCT = 6.784, SPELLHITPCT = 11.61, SPI = 0 },
		ROGUE_ASSASSINATION = { ref = "AP", build = "Mutilate 31/20/0", AGI = 2.026, AP = 1, CRITPCT = 24.46, EXPPCT = 26.79, HASTEPCT = 13.72, HITPCT = 15.19, STA = 0, STR = 1.103, WEAPON = 9.718 },
		ROGUE_COMBAT = { ref = "AP", build = "Combat Maces 21/30/0", AGI = 1.832, AP = 1, CRITPCT = 19.4, EXPPCT = 24.83, HASTEPCT = 14.94, HITPCT = 15.67, STA = 0, STR = 1.101, WEAPON = 8.466 },
		ROGUE_SUBTLETY = { ref = "AP", build = "Hemorrhage 12/8/31", AGI = 1.888, AP = 1, CRITPCT = 20.74, EXPPCT = 18.7, HASTEPCT = 12.15, HITPCT = 12.02, STA = 0, STR = 1.101, WEAPON = 7.564 },
		SHAMAN_ELEMENTAL = { ref = "SP", build = "Elemental 31/11/9", INT = 0.21, MP5 = 0, NATURE = 0.89, SP = 1, SPELLCRITPCT = 10.43, SPELLHASTEPCT = 12.07, SPELLHITPCT = 14.95 },
		SHAMAN_ENHANCEMENT = { ref = "STR", build = "Enhancement 17/31/3 (Elemental Focus, Windfury Weapon)", AGI = 0.596, AP = 0.455, CRITPCT = 10.84, EXPPCT = 21.74, HASTEPCT = 11.11, HITPCT = 0, INT = 0.973, NATURE = 0.441, SP = 0.668, SPELLCRITPCT = 5.709, SPELLHITPCT = 0, STR = 1 },
		WARLOCK_AFFLICTION = { ref = "SP", build = "Affliction 35/11/5 (Wrack)", FIRE = 0, INT = 0.314, MP5 = 0.341, SHADOW = 1, SP = 1, SPELLCRITPCT = 9.815, SPELLHASTEPCT = 9.203, SPELLHITPCT = 6.753, STA = 0.034 },
		WARLOCK_DEMONOLOGY = { ref = "SP", build = "Demonic Pact 2/31/18", FIRE = 0.184, INT = 0.498, MP5 = 0.432, SHADOW = 0.781, SP = 1, SPELLCRITPCT = 11.37, SPELLHASTEPCT = 9.08, SPELLHITPCT = 14.56, STA = 0 },
		WARLOCK_DESTRUCTION = { ref = "SP", build = "Shadow Bolt 20/0/31", FIRE = 0.208, INT = 0.401, MP5 = 0.373, SHADOW = 0.776, SP = 1, SPELLCRITPCT = 11.63, SPELLHASTEPCT = 11.88, SPELLHITPCT = 11.88, STA = 0 },
		WARRIOR_ARMS = { ref = "STR", build = "Arms 32/18/1", AGI = 0.853, AP = 0.455, CRITPCT = 15.34, EXPPCT = 12.27, HASTEPCT = 6.409, HITPCT = 0, STR = 1 },
		WARRIOR_FURY = { ref = "STR", build = "Fury 18/31/2", AGI = 0.675, AP = 0.454, CRITPCT = 12.69, EXPPCT = 15.28, HASTEPCT = 8.375, HITPCT = 9.841, STR = 1 },
	},
}
