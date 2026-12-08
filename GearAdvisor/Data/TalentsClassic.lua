-- GearAdvisor - Data/TalentsClassic.lua
-- Planes de talentos de las versiones con árboles clásicos: Classic Era, TBC, WotLK y Cata.
-- Mismo formato que Forever: reparto final (mediana de las guías consultadas) + talentos clave en
-- orden de prioridad. Los nombres en español salen de ns.TALENT_ES cuando no se indican aquí.
--   K(árbol, rango, "nombre en inglés", { "nombres en español" })
local _, TS = ...; local ns = TS.GA
local add = ns.AddTalentPlan

local function K(tab, rank, en, es) return { tab, rank, en, es } end

---------------------------------------------------------------------------
-- CLASSIC ERA / ANNIVERSARY (1.15, 51 puntos)
-- Fuentes: Icy Veins, Warcraft Tavern, NoobToBoss, wowtbc.gg, wowx5, BlizzardWatch, Odealo,
-- wowisclassic, boosting-ground (nov 2026). Árboles: ver ns.CLASSIC_TAB_TO_SPEC.
---------------------------------------------------------------------------
local V = "VANILLA"

add(V, "WARRIOR_ARMS", "NoobToBoss, BlizzardWatch, wowx5", "Armas 31/20/0",
	"Armas hasta Golpe mortal y Furia por Crueldad y Cólera desenfrenada.",
	{ [1] = 31, [2] = 20, [3] = 0 }, { 1, 2 }, {
	K(1, 5, "Tactical Mastery", { "Maestría táctica" }), K(1, 1, "Anger Management", { "Control de la ira" }),
	K(1, 3, "Improved Heroic Strike"), K(1, 3, "Deep Wounds"), K(1, 5, "Two-Handed Weapon Specialization"),
	K(1, 2, "Impale"), K(1, 1, "Sweeping Strikes"), K(1, 1, "Mortal Strike"),
	K(2, 5, "Cruelty"), K(2, 5, "Unbridled Wrath"), K(2, 5, "Improved Battle Shout", { "Grito de batalla mejorado" }),
})
add(V, "WARRIOR_FURY", "wowx5, wowtbc.gg, NoobToBoss (17/34/0)", "Furia 17/34/0",
	"Armas por Maestría táctica, Control de la ira y Heridas profundas; Furia hasta Sed de sangre.",
	{ [1] = 17, [2] = 34, [3] = 0 }, { 2, 1 }, {
	K(2, 5, "Cruelty"), K(2, 5, "Unbridled Wrath"), K(2, 5, "Improved Battle Shout", { "Grito de batalla mejorado" }),
	K(2, 5, "Dual Wield Specialization"), K(2, 5, "Enrage"), K(2, 1, "Death Wish"), K(2, 5, "Flurry"), K(2, 1, "Bloodthirst"),
	K(1, 5, "Tactical Mastery", { "Maestría táctica" }), K(1, 1, "Anger Management", { "Control de la ira" }),
	K(1, 3, "Improved Heroic Strike"), K(1, 5, "Deflection"), K(1, 3, "Deep Wounds"),
})
add(V, "WARRIOR_PROTECTION", "wowx5 (5/3/43), BlizzardWatch (11/5/35), NoobToBoss", "Protección 8/4/39",
	"Protección hasta Embate con escudo; Armas por Maestría táctica y algo de Furia.",
	{ [1] = 8, [2] = 4, [3] = 39 }, { 3, 1, 2 }, {
	K(3, 5, "Shield Specialization"), K(3, 5, "Anticipation"), K(3, 5, "Toughness"), K(3, 5, "Defiance"),
	K(3, 1, "Last Stand"), K(3, 3, "Improved Sunder Armor"), K(3, 1, "Concussion Blow"),
	K(3, 5, "One-Handed Weapon Specialization", { "Especialización en armas de una mano" }), K(3, 1, "Shield Slam"),
	K(1, 5, "Tactical Mastery", { "Maestría táctica" }), K(1, 3, "Improved Heroic Strike"), K(2, 3, "Cruelty"),
})

add(V, "PALADIN_HOLY", "NoobToBoss (31/20/0), boosting-ground, wowx5 (31/11/9), wowtbc.gg", "Sagrado 31/15/5",
	"Sagrado hasta Choque Sagrado; Protección por Bendición de reyes y el resto en Reprensión.",
	{ [1] = 31, [2] = 15, [3] = 5 }, { 1, 2, 3 }, {
	K(1, 5, "Divine Intellect"), K(1, 3, "Healing Light"), K(1, 1, "Consecration", { "Consagración" }),
	K(1, 5, "Illumination"), K(1, 1, "Divine Favor"), K(1, 5, "Holy Power"), K(1, 1, "Holy Shock"),
	K(2, 5, "Improved Devotion Aura", { "Aura de devoción mejorada" }), K(2, 1, "Blessing of Kings", { "Bendición de reyes" }),
	K(3, 5, "Benediction"),
})
add(V, "PALADIN_PROTECTION", "NoobToBoss (11/33/7), wowx5 (8/33/10), boosting-ground (11/31/9)", "Protección 10/33/8",
	"Protección hasta Escudo sagrado; Sagrado por Intelecto divino y Consagración; Reprensión por Bendición.",
	{ [1] = 10, [2] = 33, [3] = 8 }, { 2, 1, 3 }, {
	K(2, 5, "Redoubt", { "Reducto" }), K(2, 3, "Precision"), K(2, 5, "Toughness"), K(2, 3, "Improved Righteous Fury"),
	K(2, 3, "Shield Specialization"), K(2, 1, "Blessing of Kings", { "Bendición de reyes" }), K(2, 5, "Reckoning"),
	K(2, 1, "Blessing of Sanctuary", { "Bendición de salvaguardia", "Bendición de santuario" }),
	K(2, 5, "One-Handed Weapon Specialization", { "Especialización en armas de una mano" }), K(2, 1, "Holy Shield"),
	K(1, 5, "Divine Intellect"), K(1, 1, "Consecration", { "Consagración" }), K(3, 5, "Benediction"),
})
add(V, "PALADIN_RETRIBUTION", "Warcraft Tavern (12/8/31), Icy Veins (11/8/31), Odealo", "Reprensión 12/8/31",
	"Reprensión hasta Arrepentimiento; Protección por Precisión (+3 % golpe); Sagrado por Fuerza divina y Consagración.",
	{ [1] = 12, [2] = 8, [3] = 31 }, { 3, 2, 1 }, {
	K(3, 5, "Benediction"), K(3, 2, "Improved Judgement"), K(3, 1, "Seal of Command"), K(3, 5, "Conviction", { "Convicción" }),
	K(3, 3, "Two-Handed Weapon Specialization"), K(3, 1, "Sanctity Aura", { "Aura de santidad" }), K(3, 5, "Vengeance"),
	K(3, 1, "Repentance"), K(2, 3, "Precision"), K(1, 5, "Divine Strength"), K(1, 1, "Consecration", { "Consagración" }),
})

add(V, "HUNTER_BEASTMASTERY", "Warcraft Tavern, Odealo, wowx5", "Bestias 31/20/0",
	"Bestias hasta Cólera bestial; Puntería por Disparos letales, Disparo apuntado y Disparos mortales.",
	{ [1] = 31, [2] = 20, [3] = 0 }, { 1, 2 }, {
	K(1, 5, "Improved Aspect of the Hawk"), K(1, 5, "Endurance Training"), K(1, 5, "Unleashed Fury"), K(1, 5, "Ferocity"),
	K(1, 1, "Intimidation"), K(1, 2, "Bestial Discipline", { "Disciplina bestial" }), K(1, 5, "Frenzy"), K(1, 1, "Bestial Wrath"),
	K(2, 5, "Lethal Shots", { "Disparos letales" }), K(2, 5, "Efficiency"), K(2, 1, "Aimed Shot"), K(2, 5, "Mortal Shots"),
})
add(V, "HUNTER_MARKSMANSHIP", "Warcraft Tavern (MM/BM estándar), wowx5, classicmmo", "Puntería 21/30/0",
	"Puntería hasta Aura de disparo certero; Bestias por Aspecto del halcón mejorado y Ferocidad.",
	{ [1] = 21, [2] = 30, [3] = 0 }, { 2, 1 }, {
	K(2, 5, "Lethal Shots", { "Disparos letales" }), K(2, 5, "Improved Hunter's Mark", { "Marca del cazador mejorada" }),
	K(2, 1, "Aimed Shot"), K(2, 5, "Mortal Shots"), K(2, 5, "Ranged Weapon Specialization"), K(2, 1, "Trueshot Aura"),
	K(1, 5, "Improved Aspect of the Hawk"), K(1, 5, "Endurance Training"), K(1, 5, "Unleashed Fury"), K(1, 5, "Ferocity"),
})
add(V, "HUNTER_SURVIVAL", "Warcraft Tavern (variante MM/Sup), wowx5", "Supervivencia 0/20/31",
	"Puntería por Disparos letales y Disparo apuntado; Supervivencia hasta Picadura de dracoleón.",
	{ [1] = 0, [2] = 20, [3] = 31 }, { 3, 2 }, {
	K(3, 3, "Surefooted"), K(3, 3, "Killer Instinct"), K(3, 5, "Lightning Reflexes"), K(3, 1, "Deterrence"),
	K(3, 1, "Wyvern Sting"), K(2, 5, "Lethal Shots", { "Disparos letales" }), K(2, 5, "Efficiency"), K(2, 1, "Aimed Shot"),
	K(2, 5, "Mortal Shots"),
})

add(V, "ROGUE_COMBAT", "Icy Veins, Warcraft Tavern, NoobToBoss (19/32/0); wowx5 y wowsod (15/31/5)", "Combate 19/32/0",
	"Combate con espadas hasta Subidón de adrenalina; Asesinato hasta Golpes implacables y Letalidad.",
	{ [1] = 19, [2] = 32, [3] = 0 }, { 2, 1 }, {
	K(2, 2, "Improved Sinister Strike", { "Golpe siniestro mejorado" }), K(2, 5, "Precision"),
	K(2, 5, "Dual Wield Specialization"), K(2, 1, "Blade Flurry"), K(2, 5, "Sword Specialization", { "Especialización en espadas" }),
	K(2, 2, "Weapon Expertise"), K(2, 3, "Aggression"), K(2, 1, "Adrenaline Rush"),
	K(1, 5, "Malice"), K(1, 3, "Ruthlessness", { "Despiadado", "Crueldad" }), K(1, 2, "Murder"),
	K(1, 3, "Improved Slice and Dice", { "Hacer picadillo mejorado" }), K(1, 1, "Relentless Strikes"), K(1, 5, "Lethality", { "Letalidad" }),
})
add(V, "ROGUE_ASSASSINATION", "wowisclassic, NoobToBoss (30/16/5), Icy Veins (Sellar destino)", "Asesinato 30/16/5",
	"Asesinato con dagas hasta Sellar destino; Combate por Precisión y Especialización en dagas.",
	{ [1] = 30, [2] = 16, [3] = 5 }, { 1, 2, 3 }, {
	K(1, 5, "Malice"), K(1, 3, "Ruthlessness", { "Despiadado", "Crueldad" }), K(1, 2, "Murder"),
	K(1, 3, "Improved Slice and Dice", { "Hacer picadillo mejorado" }), K(1, 1, "Relentless Strikes"), K(1, 5, "Lethality", { "Letalidad" }),
	K(1, 1, "Cold Blood"), K(1, 5, "Seal Fate"), K(1, 1, "Vigor", { "Vigor" }),
	K(2, 5, "Precision"), K(2, 5, "Dagger Specialization", { "Especialización en dagas" }), K(3, 5, "Opportunity"),
})
add(V, "ROGUE_SUBTLETY", "wowx5, wowisclassic (pocas guías de banda: sobre todo JcJ)", "Sutileza 21/0/30",
	"Asesinato por Malicia y Golpes implacables; Sutileza hasta Hemorragia y Preparación.",
	{ [1] = 21, [2] = 0, [3] = 30 }, { 3, 1 }, {
	K(3, 5, "Opportunity"), K(3, 3, "Serrated Blades", { "Hojas dentadas" }), K(3, 1, "Hemorrhage"), K(3, 1, "Preparation"),
	K(3, 1, "Premeditation"), K(1, 5, "Malice"), K(1, 3, "Ruthlessness", { "Despiadado", "Crueldad" }), K(1, 1, "Relentless Strikes"),
	K(1, 5, "Lethality", { "Letalidad" }),
})

add(V, "PRIEST_DISCIPLINE", "Warcraft Tavern (variante de Infusión de poder), Odealo", "Disciplina 31/20/0",
	"Disciplina hasta Infusión de poder; Sagrado por Sanación espiritual.",
	{ [1] = 31, [2] = 20, [3] = 0 }, { 1, 2 }, {
	K(1, 3, "Meditation"), K(1, 1, "Inner Focus"), K(1, 5, "Mental Agility"), K(1, 5, "Mental Strength", { "Fuerza mental" }),
	K(1, 1, "Divine Spirit", { "Espíritu divino" }), K(1, 5, "Force of Will", { "Fuerza de voluntad" }), K(1, 1, "Power Infusion"),
	K(2, 5, "Holy Specialization"), K(2, 5, "Divine Fury"), K(2, 3, "Improved Renew"), K(2, 5, "Spiritual Healing"),
})
add(V, "PRIEST_HOLY", "Warcraft Tavern (21/30/0), wowisclassic, Odealo", "Sagrado 21/30/0",
	"Sagrado profundo sin Pozo de luz ni Espíritu redentor; Disciplina hasta Espíritu divino.",
	{ [1] = 21, [2] = 30, [3] = 0 }, { 2, 1 }, {
	K(2, 3, "Improved Renew"), K(2, 5, "Holy Specialization"), K(2, 5, "Divine Fury"), K(2, 3, "Improved Healing", { "Sanación mejorada" }),
	K(2, 5, "Spiritual Guidance"), K(2, 5, "Spiritual Healing"), K(2, 2, "Improved Prayer of Healing", { "Rezo de sanación mejorado" }),
	K(1, 3, "Meditation"), K(1, 1, "Inner Focus"), K(1, 5, "Mental Agility"), K(1, 1, "Divine Spirit", { "Espíritu divino" }),
})
add(V, "PRIEST_SHADOW", "wowisclassic (18/0/33 y 16/0/35), NoobToBoss", "Sombra 17/0/34",
	"Sombra hasta Forma de las Sombras; Disciplina por Meditación y Foco interno.",
	{ [1] = 17, [2] = 0, [3] = 34 }, { 3, 1 }, {
	K(3, 5, "Spirit Tap"), K(3, 5, "Shadow Focus"), K(3, 2, "Improved Shadow Word: Pain", { "Palabra de las Sombras: dolor mejorada" }),
	K(3, 5, "Improved Mind Blast"), K(3, 1, "Mind Flay"), K(3, 5, "Shadow Weaving"), K(3, 1, "Vampiric Embrace", { "Abrazo vampírico" }),
	K(3, 5, "Darkness"), K(3, 1, "Shadowform"), K(1, 5, "Wand Specialization"), K(1, 3, "Meditation"), K(1, 1, "Inner Focus"),
})

add(V, "SHAMAN_ELEMENTAL", "Odealo, wowwiki, wowx5", "Elemental 30/0/21",
	"Elemental hasta Maestría elemental; Restauración hasta Presteza de la naturaleza.",
	{ [1] = 30, [2] = 0, [3] = 21 }, { 1, 3 }, {
	K(1, 5, "Convection"), K(1, 5, "Concussion"), K(1, 3, "Call of Flame", { "Llamada de llamas" }),
	K(1, 1, "Elemental Focus", { "Foco elemental" }), K(1, 5, "Reverberation", { "Reverberación" }), K(1, 5, "Call of Thunder"),
	K(1, 1, "Elemental Fury"), K(1, 1, "Elemental Mastery"), K(3, 5, "Tidal Focus"), K(3, 3, "Nature's Guidance"),
	K(3, 5, "Tidal Mastery"), K(3, 1, "Nature's Swiftness"),
})
add(V, "SHAMAN_ENHANCEMENT", "Warcraft Tavern (5/31/15), wowtbc.gg, wowx5", "Mejora 5/31/15",
	"Mejora hasta Golpe de tormenta; al menos 13 en Restauración (Guía de la naturaleza baja el tope de golpe).",
	{ [1] = 5, [2] = 31, [3] = 15 }, { 2, 3, 1 }, {
	K(2, 5, "Ancestral Knowledge"), K(2, 5, "Thundering Strikes"), K(2, 5, "Flurry"), K(2, 5, "Weapon Mastery"),
	K(2, 3, "Elemental Weapons"), K(2, 1, "Stormstrike"), K(3, 3, "Nature's Guidance"), K(3, 5, "Tidal Focus"),
	K(1, 5, "Convection"),
})
add(V, "SHAMAN_RESTORATION", "Icy Veins, wowtbc.gg, Odealo", "Restauración 0/5/46",
	"Restauración hasta Tótem de marea de maná; Mejora por Conocimiento ancestral.",
	{ [1] = 0, [2] = 5, [3] = 46 }, { 3, 2 }, {
	K(3, 5, "Improved Healing Wave"), K(3, 5, "Tidal Focus"), K(3, 3, "Ancestral Healing", { "Sanación ancestral" }),
	K(3, 5, "Totemic Focus", { "Foco totémico" }), K(3, 3, "Healing Way"), K(3, 1, "Nature's Swiftness"),
	K(3, 5, "Tidal Mastery"), K(3, 5, "Restorative Totems", { "Tótems restauradores" }), K(3, 5, "Purification"),
	K(3, 1, "Mana Tide Totem"), K(2, 5, "Ancestral Knowledge"),
})

add(V, "MAGE_ARCANE", "NoobToBoss, classicmmo (Arcano-Escarcha 31/0/20 en las primeras fases)", "Arcano 31/0/20",
	"Arcano hasta Poder arcano; Escarcha por Descarga de Escarcha mejorada y Fragmentos de hielo.",
	{ [1] = 31, [2] = 0, [3] = 20 }, { 1, 3 }, {
	K(1, 2, "Arcane Subtlety"), K(1, 5, "Arcane Focus"), K(1, 5, "Arcane Concentration"), K(1, 3, "Arcane Meditation"),
	K(1, 1, "Presence of Mind"), K(1, 5, "Arcane Mind"), K(1, 3, "Arcane Instability"), K(1, 1, "Arcane Power"),
	K(3, 5, "Improved Frostbolt"), K(3, 3, "Elemental Precision"), K(3, 5, "Ice Shards"), K(3, 3, "Piercing Ice"),
})
add(V, "MAGE_FIRE", "NoobToBoss, Warcraft Tavern (17/31/3)", "Fuego 17/31/3",
	"Fuego hasta Combustión con Ignición y Abrasar mejorado; Arcano por Concentración arcana.",
	{ [1] = 17, [2] = 31, [3] = 3 }, { 2, 1, 3 }, {
	K(2, 5, "Improved Fireball"), K(2, 5, "Ignite"), K(2, 2, "Incinerate"), K(2, 3, "Improved Scorch", { "Abrasar mejorado" }),
	K(2, 3, "Critical Mass"), K(2, 5, "Fire Power"), K(2, 1, "Combustion"),
	K(1, 2, "Arcane Subtlety"), K(1, 5, "Arcane Concentration"), K(1, 3, "Arcane Meditation"), K(3, 3, "Elemental Precision"),
})
add(V, "MAGE_FROST", "NoobToBoss, Warcraft Tavern (pocas guías de Escarcha profunda en banda)", "Escarcha 21/0/30",
	"Escarcha hasta Frío invernal y Barrera de hielo; Arcano por Concentración y Meditación arcanas.",
	{ [1] = 21, [2] = 0, [3] = 30 }, { 3, 1 }, {
	K(3, 5, "Improved Frostbolt"), K(3, 3, "Elemental Precision"), K(3, 5, "Ice Shards"), K(3, 3, "Piercing Ice"),
	K(3, 3, "Frost Channeling", { "Canalización de Escarcha" }), K(3, 5, "Shatter"), K(3, 5, "Winter's Chill"), K(3, 1, "Ice Barrier"),
	K(1, 5, "Arcane Focus"), K(1, 5, "Arcane Concentration"), K(1, 3, "Arcane Meditation"),
})

add(V, "WARLOCK_AFFLICTION", "Warcraft Tavern, NoobToBoss, wowsod (SM/Ruina 30/0/21)", "Aflicción 30/0/21 (SM/Ruina)",
	"Aflicción hasta Maestría en las Sombras; Destrucción hasta Ruina.",
	{ [1] = 30, [2] = 0, [3] = 21 }, { 1, 3 }, {
	K(1, 5, "Suppression"), K(1, 5, "Improved Corruption"), K(1, 3, "Improved Curse of Agony"), K(1, 2, "Nightfall"),
	K(1, 1, "Siphon Life"), K(1, 5, "Shadow Mastery"), K(3, 5, "Improved Shadow Bolt"), K(3, 5, "Bane"),
	K(3, 5, "Devastation"), K(3, 1, "Ruin"),
})
add(V, "WARLOCK_DEMONOLOGY", "NoobToBoss, wowsod (Vínculo de alma)", "Demonología 0/31/20",
	"Demonología hasta Vínculo de alma; Destrucción por Descarga de las Sombras mejorada y Perdición.",
	{ [1] = 0, [2] = 31, [3] = 20 }, { 2, 3 }, {
	K(2, 5, "Demonic Embrace"), K(2, 1, "Fel Domination", { "Dominación vil" }), K(2, 5, "Unholy Power"),
	K(2, 5, "Master Demonologist"), K(2, 1, "Soul Link"), K(3, 5, "Improved Shadow Bolt"), K(3, 5, "Bane"), K(3, 5, "Devastation"),
})
add(V, "WARLOCK_DESTRUCTION", "Warcraft Tavern, NoobToBoss (SD/Ruina)", "Destrucción 0/21/30 (SD/Ruina)",
	"Demonología hasta Sacrificio demoníaco; Destrucción hasta Ruina.",
	{ [1] = 0, [2] = 21, [3] = 30 }, { 3, 2 }, {
	K(3, 5, "Improved Shadow Bolt"), K(3, 5, "Bane"), K(3, 5, "Devastation"), K(3, 1, "Ruin"),
	K(2, 5, "Demonic Embrace"), K(2, 1, "Fel Domination", { "Dominación vil" }), K(2, 1, "Demonic Sacrifice"),
})

add(V, "DRUID_BALANCE", "wowx5, Odealo, wowsod", "Equilibrio 31/0/20",
	"Equilibrio hasta Forma de lechúcico lunar (+3 % de crítico para los lanzadores); Restauración por Presteza de la naturaleza.",
	{ [1] = 31, [2] = 0, [3] = 20 }, { 1, 3 }, {
	K(1, 5, "Improved Wrath"), K(1, 1, "Nature's Grace"), K(1, 5, "Improved Moonfire", { "Fuego lunar mejorado" }),
	K(1, 5, "Vengeance"), K(1, 5, "Moonfury"), K(1, 1, "Moonkin Form"), K(3, 5, "Furor"), K(3, 3, "Reflection"),
	K(3, 1, "Nature's Swiftness"),
})
add(V, "DRUID_FERAL", "wowx5, Odealo, Icy Veins, wowtbc.gg (0/30/21)", "Feral 0/30/21",
	"Combate feral hasta Líder de la manada con Corazón de lo salvaje; Restauración por Furor y Marca mejorada.",
	{ [1] = 0, [2] = 30, [3] = 21 }, { 2, 3 }, {
	K(2, 5, "Ferocity"), K(2, 3, "Sharpened Claws"), K(2, 2, "Blood Frenzy"), K(2, 3, "Predatory Strikes"),
	K(2, 5, "Heart of the Wild"), K(2, 1, "Leader of the Pack"), K(3, 5, "Furor"), K(3, 5, "Improved Mark of the Wild"),
})
add(V, "DRUID_GUARDIAN", "wowforeverbuilder (0/31/20), wowx5 (0/30/21)", "Oso 0/31/20",
	"Combate feral con Piel gruesa, Carga feral y Líder de la manada; Restauración por Furor.",
	{ [1] = 0, [2] = 31, [3] = 20 }, { 2, 3 }, {
	K(2, 5, "Ferocity"), K(2, 5, "Thick Hide"), K(2, 1, "Feral Charge"), K(2, 5, "Feral Instinct"),
	K(2, 3, "Sharpened Claws"), K(2, 3, "Predatory Strikes"), K(2, 5, "Heart of the Wild"), K(2, 1, "Leader of the Pack"),
	K(3, 5, "Furor"), K(3, 5, "Improved Mark of the Wild"),
})
add(V, "DRUID_RESTORATION", "Warcraft Tavern, NoobToBoss, wowx5 (11/0/40)", "Restauración 11/0/40",
	"Restauración hasta Alivio presto; Equilibrio por Gracia de la naturaleza.",
	{ [1] = 11, [2] = 0, [3] = 40 }, { 3, 1 }, {
	K(3, 5, "Furor"), K(3, 5, "Improved Healing Touch"), K(3, 3, "Reflection"), K(3, 5, "Tranquil Spirit"),
	K(3, 3, "Improved Rejuvenation"), K(3, 1, "Nature's Swiftness"), K(3, 5, "Gift of Nature"), K(3, 5, "Improved Regrowth"),
	K(3, 1, "Swiftmend"), K(1, 5, "Improved Wrath"), K(1, 1, "Nature's Grace"),
})

---------------------------------------------------------------------------
-- TBC (Classic / Anniversary, 61 puntos)
-- Fuentes: Icy Veins, Warcraft Tavern, Not Too Late for Classic, Timeless Azeroth, wowtbc.gg,
-- accountshark, lootxphub, boosting-ground, expcarry, wowtbcarena, sportskeeda (nov 2026).
---------------------------------------------------------------------------
local B = "TBC"

add(B, "WARRIOR_ARMS", "Warcraft Tavern, Icy Veins, Timeless Azeroth, accountshark (33/28/0)", "Armas 33/28/0",
	"Armas hasta Golpe mortal y Frenesí sangriento; Furia hasta Ráfaga y Embate mejorado.",
	{ [1] = 33, [2] = 28, [3] = 0 }, { 1, 2 }, {
	K(1, 3, "Improved Heroic Strike"), K(1, 5, "Deflection"), K(1, 3, "Improved Rend"), K(1, 3, "Deep Wounds"),
	K(1, 5, "Two-Handed Weapon Specialization"), K(1, 2, "Impale"), K(1, 1, "Sweeping Strikes"), K(1, 1, "Mortal Strike"),
	K(1, 2, "Blood Frenzy"), K(1, 5, "Improved Mortal Strike", { "Golpe mortal mejorado" }),
	K(2, 5, "Cruelty"), K(2, 5, "Unbridled Wrath"), K(2, 5, "Flurry"), K(2, 2, "Improved Slam", { "Embate mejorado" }),
})
add(B, "WARRIOR_FURY", "Warcraft Tavern (Rampage y 21/40/0), Timeless Azeroth, accountshark (17/44/0)", "Furia 17/44/0",
	"Furia hasta Desenfreno con doble empuñadura; Armas por Heridas profundas y Empalar.",
	{ [1] = 17, [2] = 44, [3] = 0 }, { 2, 1 }, {
	K(2, 5, "Cruelty"), K(2, 5, "Unbridled Wrath"), K(2, 5, "Dual Wield Specialization"), K(2, 5, "Enrage"),
	K(2, 3, "Precision"), K(2, 1, "Death Wish"), K(2, 5, "Flurry"), K(2, 5, "Weapon Mastery"), K(2, 1, "Bloodthirst"),
	K(2, 5, "Improved Berserker Stance", { "Actitud rabiosa mejorada" }), K(2, 1, "Rampage", { "Desenfreno" }),
	K(1, 3, "Improved Heroic Strike"), K(1, 3, "Deep Wounds"), K(1, 2, "Impale"),
})
add(B, "WARRIOR_PROTECTION", "Not Too Late for Classic, accountshark (8/5/48), Icy Veins", "Protección 8/5/48",
	"Protección hasta Devastar; Armas por Desviación y Furia por Crueldad.",
	{ [1] = 8, [2] = 5, [3] = 48 }, { 3, 1, 2 }, {
	K(3, 5, "Shield Specialization"), K(3, 5, "Anticipation"), K(3, 5, "Toughness"), K(3, 3, "Defiance"),
	K(3, 1, "Last Stand"), K(3, 3, "Improved Sunder Armor"), K(3, 1, "Concussion Blow"),
	K(3, 5, "One-Handed Weapon Specialization", { "Especialización en armas de una mano" }), K(3, 1, "Shield Slam"),
	K(3, 2, "Shield Mastery", { "Maestría con escudos" }), K(3, 5, "Vitality", { "Vitalidad" }), K(3, 1, "Devastate", { "Devastar" }),
	K(1, 5, "Deflection"), K(2, 5, "Cruelty"),
})

add(B, "PALADIN_HOLY", "Warcraft Tavern (45/11/5), accountshark (41/20/0, 41/5/15), wowtbcarena", "Sagrado 45/11/5",
	"Sagrado hasta Iluminación divina; Protección por Bendición de reyes; Reprensión por Bendición.",
	{ [1] = 45, [2] = 11, [3] = 5 }, { 1, 2, 3 }, {
	K(1, 5, "Divine Intellect"), K(1, 3, "Healing Light"), K(1, 5, "Illumination"), K(1, 1, "Divine Favor"),
	K(1, 3, "Sanctified Light", { "Luz santificada" }), K(1, 5, "Holy Power"), K(1, 3, "Light's Grace", { "Gracia de la Luz" }),
	K(1, 1, "Holy Shock"), K(1, 5, "Holy Guidance", { "Guía sagrada" }), K(1, 1, "Divine Illumination", { "Iluminación divina" }),
	K(2, 1, "Blessing of Kings", { "Bendición de reyes" }), K(3, 5, "Benediction"),
})
add(B, "PALADIN_PROTECTION", "Warcraft Tavern y Timeless Azeroth (Aura de santidad o Escudo de vengador)", "Protección 0/49/12",
	"Protección hasta Escudo sagrado y Defensor ferviente; Reprensión hasta Aura de santidad mejorada.",
	{ [1] = 0, [2] = 49, [3] = 12 }, { 2, 3 }, {
	K(2, 5, "Redoubt", { "Reducto" }), K(2, 5, "Toughness"), K(2, 3, "Improved Righteous Fury"), K(2, 3, "Shield Specialization"),
	K(2, 1, "Blessing of Kings", { "Bendición de reyes" }), K(2, 1, "Blessing of Sanctuary", { "Bendición de salvaguardia" }),
	K(2, 5, "Reckoning"), K(2, 5, "One-Handed Weapon Specialization", { "Especialización en armas de una mano" }),
	K(2, 1, "Holy Shield"), K(2, 5, "Ardent Defender", { "Defensor ferviente" }), K(2, 5, "Combat Expertise", { "Pericia de combate" }),
	K(3, 5, "Benediction"), K(3, 1, "Sanctity Aura", { "Aura de santidad" }), K(3, 2, "Improved Sanctity Aura", { "Aura de santidad mejorada" }),
})
add(B, "PALADIN_RETRIBUTION", "Timeless Azeroth, Warcraft Tavern, expcarry (5/11/45), classicwow.gg", "Reprensión 5/11/45",
	"Reprensión hasta Golpe de cruzado con Fanatismo y Sellos santificados; Protección por Precisión.",
	{ [1] = 5, [2] = 11, [3] = 45 }, { 3, 2, 1 }, {
	K(3, 5, "Benediction"), K(3, 2, "Improved Judgement"), K(3, 3, "Improved Seal of the Crusader", { "Sello del cruzado mejorado" }),
	K(3, 1, "Seal of Command"), K(3, 5, "Conviction", { "Convicción" }), K(3, 3, "Two-Handed Weapon Specialization"),
	K(3, 1, "Sanctity Aura", { "Aura de santidad" }), K(3, 2, "Improved Sanctity Aura", { "Aura de santidad mejorada" }),
	K(3, 5, "Vengeance"), K(3, 3, "Sanctified Judgement", { "Sentencia santificada" }), K(3, 3, "Sanctified Seals", { "Sellos santificados" }),
	K(3, 1, "Repentance"), K(3, 5, "Fanaticism", { "Fanatismo" }), K(3, 1, "Crusader Strike", { "Golpe de cruzado" }),
	K(2, 3, "Precision"), K(1, 5, "Divine Strength"),
})

add(B, "HUNTER_BEASTMASTERY", "Icy Veins (Bestias es la mejor en JcE), lootxphub (41/20/0)", "Bestias 41/20/0",
	"Bestias hasta La bestia interior; Puntería hasta Disparos mortales (mínimo 20 en Puntería).",
	{ [1] = 41, [2] = 20, [3] = 0 }, { 1, 2 }, {
	K(1, 5, "Improved Aspect of the Hawk"), K(1, 5, "Endurance Training"), K(1, 5, "Unleashed Fury"), K(1, 5, "Ferocity"),
	K(1, 1, "Intimidation"), K(1, 5, "Frenzy"), K(1, 1, "Bestial Wrath"), K(1, 5, "Serpent's Swiftness", { "Presteza de la serpiente" }),
	K(1, 1, "The Beast Within", { "La bestia interior" }), K(2, 5, "Lethal Shots", { "Disparos letales" }), K(2, 1, "Aimed Shot"),
	K(2, 5, "Mortal Shots"),
})
add(B, "HUNTER_MARKSMANSHIP", "Icy Veins (Puntería, la peor en JcE), Warcraft Tavern", "Puntería 7/47/7",
	"Puntería hasta Disparo silenciador; algo de Bestias y Supervivencia. Pocas guías la usan en banda.",
	{ [1] = 7, [2] = 47, [3] = 7 }, { 2, 1, 3 }, {
	K(2, 5, "Lethal Shots", { "Disparos letales" }), K(2, 5, "Improved Hunter's Mark", { "Marca del cazador mejorada" }),
	K(2, 1, "Aimed Shot"), K(2, 5, "Mortal Shots"), K(2, 5, "Ranged Weapon Specialization"), K(2, 1, "Trueshot Aura"),
	K(2, 5, "Master Marksman", { "Maestro tirador" }), K(2, 1, "Silencing Shot", { "Disparo silenciador" }),
	K(1, 5, "Improved Aspect of the Hawk"),
})
add(B, "HUNTER_SURVIVAL", "Icy Veins (Exponer debilidad), lootxphub (0/20/41)", "Supervivencia 0/20/41",
	"Puntería hasta Disparos mortales; Supervivencia hasta Exponer debilidad (cada banda quiere uno).",
	{ [1] = 0, [2] = 20, [3] = 41 }, { 3, 2 }, {
	K(3, 3, "Surefooted"), K(3, 3, "Killer Instinct"), K(3, 5, "Lightning Reflexes"), K(3, 3, "Expose Weakness", { "Exponer debilidad" }),
	K(3, 5, "Survival Instincts", { "Instintos de supervivencia" }), K(3, 1, "Readiness", { "Disposición" }),
	K(2, 5, "Lethal Shots", { "Disparos letales" }), K(2, 1, "Aimed Shot"), K(2, 5, "Mortal Shots"),
})

add(B, "ROGUE_COMBAT", "Icy Veins, lootxphub (20/41/0), Not Too Late for Classic (15/41/5)", "Combate 20/41/0",
	"Combate hasta Potencia de combate y Pericia con armas; Asesinato hasta Golpes implacables y Malicia.",
	{ [1] = 20, [2] = 41, [3] = 0 }, { 2, 1 }, {
	K(2, 2, "Improved Sinister Strike", { "Golpe siniestro mejorado" }), K(2, 5, "Precision"), K(2, 5, "Dual Wield Specialization"),
	K(2, 1, "Blade Flurry"), K(2, 5, "Sword Specialization", { "Especialización en espadas" }), K(2, 2, "Weapon Expertise"),
	K(2, 3, "Aggression"), K(2, 3, "Vitality", { "Vitalidad" }), K(2, 1, "Adrenaline Rush"),
	K(2, 5, "Combat Potency", { "Potencia de combate" }), K(2, 1, "Surprise Attacks", { "Ataques sorpresa" }),
	K(1, 5, "Malice"), K(1, 3, "Ruthlessness", { "Despiadado", "Crueldad" }), K(1, 1, "Relentless Strikes"),
	K(1, 5, "Lethality", { "Letalidad" }),
})
add(B, "ROGUE_ASSASSINATION", "Icy Veins y accountshark (Mutilar solo para optimizar)", "Asesinato 41/20/0",
	"Asesinato hasta Mutilar; Combate por Precisión y Especialización en dagas.",
	{ [1] = 41, [2] = 20, [3] = 0 }, { 1, 2 }, {
	K(1, 5, "Malice"), K(1, 3, "Ruthlessness", { "Despiadado", "Crueldad" }), K(1, 1, "Relentless Strikes"),
	K(1, 5, "Lethality", { "Letalidad" }), K(1, 1, "Cold Blood"), K(1, 5, "Seal Fate"), K(1, 5, "Vile Poisons", { "Venenos viles" }),
	K(1, 1, "Mutilate"), K(2, 5, "Precision"), K(2, 5, "Dagger Specialization", { "Especialización en dagas" }),
})
add(B, "ROGUE_SUBTLETY", "pvpskills, Not Too Late for Classic (sobre todo JcJ)", "Sutileza 20/0/41",
	"Sutileza hasta Paso de las Sombras; Asesinato por Malicia y Letalidad. Casi no se usa en banda.",
	{ [1] = 20, [2] = 0, [3] = 41 }, { 3, 1 }, {
	K(3, 5, "Opportunity"), K(3, 1, "Hemorrhage"), K(3, 1, "Preparation"), K(3, 1, "Premeditation"),
	K(3, 1, "Shadowstep", { "Paso de las Sombras" }), K(1, 5, "Malice"), K(1, 5, "Lethality", { "Letalidad" }),
})

add(B, "PRIEST_DISCIPLINE", "Warcraft Tavern (42/19/0, Supresión de dolor)", "Disciplina 42/19/0",
	"Disciplina hasta Supresión de dolor; Sagrado por Sanación espiritual. Menos eficiente que Sagrado en banda.",
	{ [1] = 42, [2] = 19, [3] = 0 }, { 1, 2 }, {
	K(1, 3, "Meditation"), K(1, 1, "Inner Focus"), K(1, 5, "Mental Agility"), K(1, 5, "Mental Strength", { "Fuerza mental" }),
	K(1, 1, "Divine Spirit", { "Espíritu divino" }), K(1, 1, "Power Infusion"), K(1, 1, "Pain Suppression", { "Supresión de dolor" }),
	K(2, 5, "Holy Specialization"), K(2, 5, "Divine Fury"), K(2, 5, "Spiritual Healing"),
})
add(B, "PRIEST_HOLY", "Warcraft Tavern (20/41/0 y 23/38/0), Icy Veins, wowtbc.gg", "Sagrado 20/41/0",
	"Sagrado hasta Círculo de sanación; Disciplina hasta Espíritu divino.",
	{ [1] = 20, [2] = 41, [3] = 0 }, { 2, 1 }, {
	K(2, 3, "Improved Renew"), K(2, 5, "Holy Specialization"), K(2, 5, "Divine Fury"), K(2, 5, "Spiritual Guidance"),
	K(2, 5, "Spiritual Healing"), K(2, 3, "Holy Concentration", { "Concentración sagrada" }), K(2, 5, "Empowered Healing", { "Sanación potenciada" }),
	K(2, 1, "Circle of Healing", { "Círculo de sanación" }), K(1, 3, "Meditation"), K(1, 1, "Inner Focus"),
	K(1, 5, "Mental Agility"), K(1, 1, "Divine Spirit", { "Espíritu divino" }),
})
add(B, "PRIEST_SHADOW", "Warcraft Tavern (14/0/47), Timeless Azeroth", "Sombra 14/0/47",
	"Sombra hasta Toque vampírico; Disciplina por Meditación y Foco interno.",
	{ [1] = 14, [2] = 0, [3] = 47 }, { 3, 1 }, {
	K(3, 5, "Shadow Focus"), K(3, 5, "Improved Mind Blast"), K(3, 1, "Mind Flay"), K(3, 5, "Shadow Weaving"),
	K(3, 1, "Vampiric Embrace", { "Abrazo vampírico" }), K(3, 5, "Darkness"), K(3, 1, "Shadowform"),
	K(3, 5, "Shadow Power", { "Poder de las Sombras" }), K(3, 5, "Misery", { "Miseria" }),
	K(3, 1, "Vampiric Touch", { "Toque vampírico" }), K(1, 3, "Meditation"), K(1, 1, "Inner Focus"),
})

add(B, "SHAMAN_ELEMENTAL", "Warcraft Tavern (41/0/20), Icy Veins", "Elemental 41/0/20",
	"Elemental hasta Tótem de cólera; Restauración hasta Maestría de las mareas.",
	{ [1] = 41, [2] = 0, [3] = 20 }, { 1, 3 }, {
	K(1, 5, "Convection"), K(1, 5, "Concussion"), K(1, 5, "Call of Thunder"), K(1, 1, "Elemental Fury"),
	K(1, 1, "Elemental Mastery"), K(1, 3, "Elemental Precision"), K(1, 5, "Lightning Mastery"),
	K(1, 1, "Totem of Wrath", { "Tótem de cólera" }), K(3, 5, "Tidal Focus"), K(3, 3, "Nature's Guidance"), K(3, 5, "Tidal Mastery"),
})
add(B, "SHAMAN_ENHANCEMENT", "Icy Veins, Warcraft Tavern (3/44/14), Not Too Late for Classic (0/41/20)", "Mejora 3/44/14",
	"Mejora hasta Ira chamánica; Restauración por Guía de la naturaleza.",
	{ [1] = 3, [2] = 44, [3] = 14 }, { 2, 3, 1 }, {
	K(2, 5, "Ancestral Knowledge"), K(2, 5, "Thundering Strikes"), K(2, 5, "Flurry"), K(2, 3, "Elemental Weapons"),
	K(2, 1, "Stormstrike"), K(2, 5, "Weapon Mastery"), K(2, 3, "Dual Wield", { "Doble empuñadura" }),
	K(2, 5, "Unleashed Rage"), K(2, 1, "Shamanistic Rage", { "Ira chamánica" }), K(3, 3, "Nature's Guidance"),
})
add(B, "SHAMAN_RESTORATION", "Timeless Azeroth, wowtbc.gg, Not Too Late for Classic (0/5/56)", "Restauración 0/5/56",
	"Restauración hasta Escudo de tierra con Tótem de marea de maná; Mejora por Conocimiento ancestral.",
	{ [1] = 0, [2] = 5, [3] = 56 }, { 3, 2 }, {
	K(3, 5, "Improved Healing Wave"), K(3, 5, "Tidal Focus"), K(3, 3, "Healing Way"), K(3, 1, "Nature's Swiftness"),
	K(3, 5, "Tidal Mastery"), K(3, 5, "Purification"), K(3, 1, "Mana Tide Totem"), K(3, 5, "Nature's Blessing", { "Bendición de la naturaleza" }),
	K(3, 1, "Earth Shield", { "Escudo de tierra" }), K(2, 5, "Ancestral Knowledge"),
})

add(B, "MAGE_ARCANE", "Warcraft Tavern, Not Too Late for Classic (40/0/21)", "Arcano 40/0/21",
	"Arcano hasta Poder arcano y Lentitud; Escarcha hasta Gélido.",
	{ [1] = 40, [2] = 0, [3] = 21 }, { 1, 3 }, {
	K(1, 5, "Arcane Focus"), K(1, 5, "Arcane Concentration"), K(1, 3, "Arcane Meditation"), K(1, 1, "Presence of Mind"),
	K(1, 5, "Arcane Mind"), K(1, 3, "Arcane Instability"), K(1, 1, "Arcane Power"), K(1, 5, "Spell Power", { "Poder de hechizos" }),
	K(1, 5, "Mind Mastery", { "Maestría mental" }), K(1, 1, "Slow", { "Lentitud" }), K(3, 5, "Improved Frostbolt"),
	K(3, 1, "Icy Veins", { "Venas gélidas" }),
})
add(B, "MAGE_FIRE", "Warcraft Tavern (2/48/11)", "Fuego 2/48/11",
	"Fuego hasta Aliento de dragón; Escarcha por Precisión elemental.",
	{ [1] = 2, [2] = 48, [3] = 11 }, { 2, 3, 1 }, {
	K(2, 5, "Improved Fireball"), K(2, 5, "Ignite"), K(2, 3, "Improved Scorch", { "Abrasar mejorado" }), K(2, 3, "Critical Mass"),
	K(2, 5, "Fire Power"), K(2, 1, "Combustion"), K(2, 3, "Molten Fury", { "Furia fundida" }), K(2, 5, "Empowered Fireball", { "Bola de Fuego potenciada" }),
	K(2, 1, "Dragon's Breath", { "Aliento de dragón" }), K(3, 3, "Elemental Precision"), K(1, 2, "Arcane Subtlety"),
})
add(B, "MAGE_FROST", "lootxphub (18/0/43), Warcraft Tavern", "Escarcha 18/0/43",
	"Escarcha hasta Invocar elemental de agua; Arcano por Concentración y Meditación arcanas.",
	{ [1] = 18, [2] = 0, [3] = 43 }, { 3, 1 }, {
	K(3, 5, "Improved Frostbolt"), K(3, 3, "Elemental Precision"), K(3, 5, "Ice Shards"), K(3, 3, "Piercing Ice"),
	K(3, 1, "Icy Veins", { "Venas gélidas" }), K(3, 5, "Shatter"), K(3, 5, "Winter's Chill"), K(3, 1, "Ice Barrier"),
	K(3, 5, "Empowered Frostbolt", { "Descarga de Escarcha potenciada" }), K(3, 1, "Summon Water Elemental", { "Invocar elemental de agua" }),
	K(1, 5, "Arcane Focus"), K(1, 5, "Arcane Concentration"), K(1, 3, "Arcane Meditation"),
})

add(B, "WARLOCK_AFFLICTION", "Warcraft Tavern, Icy Veins (Aflicción con Ruina)", "Aflicción 41/0/20",
	"Aflicción hasta Aflicción inestable; Destrucción hasta Ruina.",
	{ [1] = 41, [2] = 0, [3] = 20 }, { 1, 3 }, {
	K(1, 5, "Suppression"), K(1, 5, "Improved Corruption"), K(1, 3, "Improved Curse of Agony"), K(1, 2, "Nightfall"),
	K(1, 1, "Siphon Life"), K(1, 5, "Shadow Mastery"), K(1, 5, "Contagion", { "Contagio" }),
	K(1, 1, "Unstable Affliction", { "Aflicción inestable" }), K(3, 5, "Improved Shadow Bolt"), K(3, 5, "Bane"), K(3, 1, "Ruin"),
})
add(B, "WARLOCK_DEMONOLOGY", "Warcraft Tavern (guardia vil), Icy Veins", "Demonología 0/41/20",
	"Demonología hasta Invocar guardia vil; Destrucción hasta Ruina.",
	{ [1] = 0, [2] = 41, [3] = 20 }, { 2, 3 }, {
	K(2, 5, "Demonic Embrace"), K(2, 1, "Fel Domination", { "Dominación vil" }), K(2, 5, "Unholy Power"),
	K(2, 5, "Master Demonologist"), K(2, 1, "Soul Link"), K(2, 5, "Demonic Knowledge", { "Conocimiento demoníaco" }),
	K(2, 1, "Summon Felguard", { "Invocar guardia vil" }), K(3, 5, "Improved Shadow Bolt"), K(3, 5, "Bane"), K(3, 1, "Ruin"),
})
add(B, "WARLOCK_DESTRUCTION", "lootxphub (0/21/40), Icy Veins (Destrucción de Fuego o de Sombras)", "Destrucción 0/21/40",
	"Demonología hasta Sacrificio demoníaco; Destrucción hasta Furia de las Sombras.",
	{ [1] = 0, [2] = 21, [3] = 40 }, { 3, 2 }, {
	K(3, 5, "Improved Shadow Bolt"), K(3, 5, "Bane"), K(3, 5, "Devastation"), K(3, 1, "Ruin"),
	K(3, 5, "Shadow and Flame", { "Sombra y llama" }), K(3, 1, "Shadowfury", { "Furia de las Sombras" }),
	K(2, 5, "Demonic Embrace"), K(2, 1, "Fel Domination", { "Dominación vil" }), K(2, 1, "Demonic Sacrifice"),
})

add(B, "DRUID_BALANCE", "boosting-ground (48/0/13), expcarry, skycoach", "Equilibrio 48/0/13",
	"Equilibrio hasta Fuerza de la naturaleza; Restauración por Intensidad y Furor.",
	{ [1] = 48, [2] = 0, [3] = 13 }, { 1, 3 }, {
	K(1, 5, "Starlight Wrath"), K(1, 1, "Nature's Grace"), K(1, 5, "Vengeance"), K(1, 3, "Lunar Guidance", { "Guía lunar" }),
	K(1, 5, "Moonfury"), K(1, 1, "Moonkin Form"), K(1, 5, "Wrath of Cenarius", { "Cólera de Cenarius" }),
	K(1, 1, "Force of Nature", { "Fuerza de la naturaleza" }), K(3, 5, "Furor"), K(3, 3, "Intensity", { "Intensidad" }),
})
add(B, "DRUID_FERAL", "boosting-ground, Warcraft Tavern, expcarry (0/44/17)", "Feral 0/44/17",
	"Combate feral hasta Mutilar con Líder de la manada; Restauración por Furor y Naturalista.",
	{ [1] = 0, [2] = 44, [3] = 17 }, { 2, 3 }, {
	K(2, 5, "Ferocity"), K(2, 3, "Sharpened Claws"), K(2, 3, "Predatory Strikes"), K(2, 2, "Primal Fury"),
	K(2, 5, "Heart of the Wild"), K(2, 1, "Leader of the Pack"), K(2, 3, "Predatory Instincts", { "Instintos depredadores" }),
	K(2, 1, "Mangle", { "Destrozar", "Mutilar" }), K(3, 5, "Furor"), K(3, 5, "Naturalist", { "Naturalista" }),
	K(3, 5, "Improved Mark of the Wild"),
})
add(B, "DRUID_GUARDIAN", "boosting-ground (0/47/14), Warcraft Tavern", "Oso 0/47/14",
	"Combate feral hasta Mutilar con Piel gruesa y Fuerza de la supervivencia; Restauración por Furor.",
	{ [1] = 0, [2] = 47, [3] = 14 }, { 2, 3 }, {
	K(2, 5, "Ferocity"), K(2, 3, "Thick Hide"), K(2, 1, "Feral Charge"), K(2, 3, "Feral Instinct"),
	K(2, 5, "Heart of the Wild"), K(2, 1, "Leader of the Pack"), K(2, 5, "Survival of the Fittest", { "Supervivencia del más apto" }),
	K(2, 1, "Mangle", { "Destrozar", "Mutilar" }), K(3, 5, "Furor"), K(3, 5, "Naturalist", { "Naturalista" }),
})
add(B, "DRUID_RESTORATION", "Warcraft Tavern (guía de subida, build de banda 0/14/47), boosting-ground", "Restauración 0/14/47",
	"Restauración hasta Forma de árbol de vida; Combate feral por Naturalista.",
	{ [1] = 0, [2] = 14, [3] = 47 }, { 3, 2 }, {
	K(3, 5, "Furor"), K(3, 3, "Intensity", { "Intensidad" }), K(3, 1, "Nature's Swiftness"), K(3, 3, "Improved Rejuvenation"),
	K(3, 5, "Gift of Nature"), K(3, 5, "Empowered Rejuvenation", { "Rejuvenecimiento potenciado" }), K(3, 1, "Swiftmend"),
	K(3, 5, "Living Spirit", { "Espíritu vivo" }), K(3, 1, "Tree of Life", { "Árbol de vida" }),
	K(2, 5, "Naturalist", { "Naturalista" }),
})

---------------------------------------------------------------------------
-- WotLK (Classic, 71 puntos)
-- Fuentes: Icy Veins, Warcraft Tavern, Overgear, wowtbc.gg, realnibba (calculadora 3.3.5a),
-- mmogah, Wowhead (nov 2026). Caballero de la muerte: 1 Sangre, 2 Escarcha, 3 Profano.
---------------------------------------------------------------------------
local W = "WRATH"

add(W, "WARRIOR_ARMS", "realnibba (55/8/8), Warcraft Tavern, Icy Veins", "Armas 55/8/8",
	"Armas hasta Filotormenta con Golpe mortal mejorado; algo de Furia y Protección.",
	{ [1] = 55, [2] = 8, [3] = 8 }, { 1, 2, 3 }, {
	K(1, 3, "Improved Heroic Strike"), K(1, 3, "Improved Rend"), K(1, 5, "Tactical Mastery", { "Maestría táctica" }),
	K(1, 3, "Deep Wounds"), K(1, 5, "Two-Handed Weapon Specialization"), K(1, 2, "Impale"), K(1, 5, "Poleaxe Specialization", { "Especialización en hachas de armas" }),
	K(1, 1, "Sweeping Strikes"), K(1, 1, "Mortal Strike"), K(1, 2, "Blood Frenzy"), K(1, 3, "Improved Mortal Strike", { "Golpe mortal mejorado" }),
	K(1, 1, "Endless Rage", { "Ira sin fin" }), K(1, 3, "Trauma", { "Trauma" }), K(1, 3, "Taste for Blood", { "Sed de sangre", "Gusto por la sangre" }),
	K(1, 1, "Bladestorm", { "Filotormenta" }), K(2, 3, "Armored to the Teeth", { "Armado hasta los dientes" }), K(2, 5, "Cruelty"),
})
add(W, "WARRIOR_FURY", "realnibba (18/53/0), Warcraft Tavern (estándar)", "Furia 18/53/0",
	"Furia hasta Titán con dos manos; Armas por Heridas profundas e Ímpetu del héroe.",
	{ [1] = 18, [2] = 53, [3] = 0 }, { 2, 1 }, {
	K(2, 3, "Armored to the Teeth", { "Armado hasta los dientes" }), K(2, 5, "Cruelty"), K(2, 5, "Unbridled Wrath"),
	K(2, 5, "Dual Wield Specialization"), K(2, 3, "Precision"), K(2, 1, "Death Wish"), K(2, 5, "Flurry"),
	K(2, 1, "Bloodthirst"), K(2, 2, "Weapon Mastery"), K(2, 5, "Improved Berserker Stance", { "Actitud rabiosa mejorada" }),
	K(2, 1, "Rampage", { "Desenfreno" }), K(2, 3, "Bloodsurge", { "Oleada de sangre" }), K(2, 1, "Heroic Fury", { "Furia heroica" }),
	K(2, 1, "Titan's Grip", { "Agarre de titán" }), K(1, 3, "Improved Heroic Strike"), K(1, 3, "Deep Wounds"), K(1, 2, "Impale"),
})
add(W, "WARRIOR_PROTECTION", "realnibba (15/5/51), Warcraft Tavern (estándar de banda), Icy Veins", "Protección 15/5/51",
	"Protección hasta Onda de choque; Armas hasta Heridas profundas; Furia por Crueldad.",
	{ [1] = 15, [2] = 5, [3] = 51 }, { 3, 1, 2 }, {
	K(3, 5, "Shield Specialization"), K(3, 3, "Toughness"), K(3, 5, "Anticipation"), K(3, 2, "Shield Mastery", { "Maestría con escudos" }),
	K(3, 1, "Last Stand"), K(3, 1, "Concussion Blow"), K(3, 3, "Improved Defensive Stance", { "Actitud defensiva mejorada" }),
	K(3, 1, "Shield Slam"), K(3, 3, "Vitality", { "Vitalidad" }), K(3, 1, "Devastate", { "Devastar" }),
	K(3, 3, "Critical Block", { "Bloqueo crítico" }), K(3, 3, "Sword and Board", { "Espada y escudo" }), K(3, 1, "Shockwave", { "Onda de choque" }),
	K(1, 3, "Improved Heroic Strike"), K(1, 3, "Deep Wounds"), K(2, 5, "Cruelty"),
})

add(W, "PALADIN_HOLY", "realnibba (51/20/0), Overgear, Icy Veins", "Sagrado 51/20/0",
	"Sagrado hasta Señal de la Luz; Protección por Bendición de reyes y Mano divina.",
	{ [1] = 51, [2] = 20, [3] = 0 }, { 1, 2 }, {
	K(1, 5, "Divine Intellect"), K(1, 5, "Illumination"), K(1, 3, "Healing Light"), K(1, 1, "Divine Favor"),
	K(1, 3, "Sanctified Light", { "Luz santificada" }), K(1, 5, "Holy Power"), K(1, 3, "Light's Grace", { "Gracia de la Luz" }),
	K(1, 1, "Holy Shock"), K(1, 5, "Holy Guidance", { "Guía sagrada" }), K(1, 1, "Divine Illumination", { "Iluminación divina" }),
	K(1, 2, "Infusion of Light"), K(1, 1, "Beacon of Light", { "Señal de la Luz" }),
	K(2, 1, "Divinity", { "Divinidad" }), K(2, 1, "Blessing of Kings", { "Bendición de reyes" }),
})
add(W, "PALADIN_PROTECTION", "realnibba (0/56/15), Overgear (0/51/20)", "Protección 0/53/18",
	"Protección hasta Martillo del honrado; Reprensión por Corazón del cruzado y Sentencias.",
	{ [1] = 0, [2] = 53, [3] = 18 }, { 2, 3 }, {
	K(2, 5, "Divinity", { "Divinidad" }), K(2, 5, "Toughness"), K(2, 3, "Improved Righteous Fury"), K(2, 5, "Anticipation"),
	K(2, 1, "Blessing of Sanctuary", { "Bendición de salvaguardia" }), K(2, 1, "Holy Shield"), K(2, 3, "Ardent Defender", { "Defensor ferviente" }),
	K(2, 2, "Combat Expertise", { "Pericia de combate" }), K(2, 1, "Avenger's Shield", { "Escudo de vengador" }),
	K(2, 3, "Redoubt", { "Reducto" }), K(2, 1, "Hammer of the Righteous", { "Martillo del honrado" }),
	K(3, 5, "Benediction"), K(3, 2, "Improved Judgements", { "Sentencias mejoradas" }), K(3, 3, "Heart of the Crusader", { "Corazón del cruzado" }),
})
add(W, "PALADIN_RETRIBUTION", "Overgear (11/5/55), Warcraft Tavern", "Reprensión 11/5/55",
	"Reprensión hasta Tormenta divina; Sagrado por Maestría de aura o Sacrificio divino.",
	{ [1] = 11, [2] = 5, [3] = 55 }, { 3, 1, 2 }, {
	K(3, 5, "Benediction"), K(3, 2, "Improved Judgements", { "Sentencias mejoradas" }), K(3, 3, "Heart of the Crusader", { "Corazón del cruzado" }),
	K(3, 5, "Conviction", { "Convicción" }), K(3, 1, "Seal of Command"), K(3, 3, "Two-Handed Weapon Specialization"),
	K(3, 1, "Sanctity of Battle", { "Santidad de batalla" }), K(3, 3, "Vengeance"), K(3, 3, "Sanctified Seals", { "Sellos santificados" }),
	K(3, 1, "Divine Storm", { "Tormenta divina" }), K(3, 5, "Fanaticism", { "Fanatismo" }), K(3, 1, "Crusader Strike", { "Golpe de cruzado" }),
	K(3, 3, "Art of War", { "El arte de la guerra" }), K(3, 3, "Righteous Vengeance", { "Venganza justa" }),
	K(1, 1, "Aura Mastery", { "Maestría en auras" }), K(2, 3, "Divine Sacrifice", { "Sacrificio divino" }),
})

add(W, "HUNTER_BEASTMASTERY", "Overgear (53/13/5)", "Bestias 53/13/5",
	"Bestias hasta Maestría en bestias (mascotas exóticas) con La bestia interior; Puntería por Disparos letales.",
	{ [1] = 53, [2] = 13, [3] = 5 }, { 1, 2, 3 }, {
	K(1, 5, "Improved Aspect of the Hawk"), K(1, 5, "Unleashed Fury"), K(1, 5, "Ferocity"), K(1, 1, "Intimidation"),
	K(1, 5, "Frenzy"), K(1, 1, "Bestial Wrath"), K(1, 5, "Serpent's Swiftness", { "Presteza de la serpiente" }),
	K(1, 1, "The Beast Within", { "La bestia interior" }), K(1, 1, "Beast Mastery", { "Maestría en bestias" }),
	K(2, 5, "Lethal Shots", { "Disparos letales" }), K(2, 3, "Careful Aim"), K(3, 5, "Improved Tracking", { "Rastreo mejorado" }),
})
add(W, "HUNTER_MARKSMANSHIP", "Icy Veins (la mejor con equipo de banda), Overgear (7/57/7), Warcraft Tavern", "Puntería 7/57/7",
	"Puntería hasta Disparo de quimera; Bestias y Supervivencia por lo básico.",
	{ [1] = 7, [2] = 57, [3] = 7 }, { 2, 1, 3 }, {
	K(2, 5, "Lethal Shots", { "Disparos letales" }), K(2, 3, "Careful Aim"), K(2, 5, "Mortal Shots"), K(2, 1, "Aimed Shot"),
	K(2, 1, "Readiness", { "Disposición" }), K(2, 1, "Trueshot Aura"), K(2, 5, "Master Marksman", { "Maestro tirador" }),
	K(2, 3, "Improved Steady Shot", { "Disparo firme mejorado" }), K(2, 2, "Piercing Shots", { "Disparos penetrantes" }),
	K(2, 1, "Chimera Shot", { "Disparo de quimera" }), K(1, 5, "Improved Aspect of the Hawk"),
})
add(W, "HUNTER_SURVIVAL", "Overgear (0/17/54), Warcraft Tavern (Partida de caza: Reabastecimiento), wowtbc.gg", "Supervivencia 0/17/54",
	"Supervivencia hasta Disparo explosivo con Partida de caza; Puntería por Disparos letales.",
	{ [1] = 0, [2] = 17, [3] = 54 }, { 3, 2 }, {
	K(3, 3, "Killer Instinct"), K(3, 5, "Lightning Reflexes"), K(3, 3, "Expose Weakness", { "Exponer debilidad" }),
	K(3, 1, "Lock and Load", { "Carga y descarga" }), K(3, 5, "Hunting Party", { "Partida de caza" }),
	K(3, 1, "Explosive Shot", { "Disparo explosivo" }), K(2, 5, "Lethal Shots", { "Disparos letales" }), K(2, 3, "Careful Aim"),
	K(2, 5, "Mortal Shots"),
})

add(W, "ROGUE_COMBAT", "Warcraft Tavern (estándar toda la expansión), Overgear", "Combate 15/51/5",
	"Combate hasta Matanza; Asesinato por Despiadado y Letalidad.",
	{ [1] = 15, [2] = 51, [3] = 5 }, { 2, 1, 3 }, {
	K(2, 2, "Improved Sinister Strike", { "Golpe siniestro mejorado" }), K(2, 5, "Precision"), K(2, 5, "Dual Wield Specialization"),
	K(2, 1, "Blade Flurry"), K(2, 2, "Weapon Expertise"), K(2, 3, "Aggression"), K(2, 1, "Adrenaline Rush"),
	K(2, 5, "Combat Potency", { "Potencia de combate" }), K(2, 5, "Hack and Slash", { "Cortar y rajar" }),
	K(2, 5, "Savage Combat", { "Combate salvaje" }), K(2, 1, "Killing Spree", { "Matanza" }),
	K(1, 3, "Ruthlessness", { "Despiadado", "Crueldad" }), K(1, 5, "Lethality", { "Letalidad" }), K(3, 5, "Relentless Strikes"),
})
add(W, "ROGUE_ASSASSINATION", "Overgear (51/13/7)", "Asesinato 51/13/7",
	"Asesinato hasta Hambre de sangre con Mutilar; Combate por Precisión.",
	{ [1] = 51, [2] = 13, [3] = 7 }, { 1, 2, 3 }, {
	K(1, 3, "Malice"), K(1, 3, "Ruthlessness", { "Despiadado", "Crueldad" }), K(1, 5, "Lethality", { "Letalidad" }),
	K(1, 1, "Cold Blood"), K(1, 5, "Seal Fate"), K(1, 1, "Mutilate"), K(1, 3, "Focused Attacks", { "Ataques centrados" }),
	K(1, 2, "Overkill", { "Exceso" }), K(1, 1, "Hunger For Blood", { "Hambre de sangre" }), K(2, 5, "Precision"),
	K(3, 5, "Relentless Strikes"),
})
add(W, "ROGUE_SUBTLETY", "Overgear, mmogah (poco usada en banda)", "Sutileza 14/3/54",
	"Sutileza hasta Danza de las Sombras; Asesinato por Malicia.",
	{ [1] = 14, [2] = 3, [3] = 54 }, { 3, 1, 2 }, {
	K(3, 5, "Relentless Strikes"), K(3, 5, "Opportunity"), K(3, 1, "Hemorrhage"), K(3, 1, "Preparation"),
	K(3, 1, "Premeditation"), K(3, 1, "Shadowstep", { "Paso de las Sombras" }), K(3, 1, "Shadow Dance", { "Danza de las Sombras" }),
	K(1, 3, "Malice"),
})

add(W, "PRIEST_DISCIPLINE", "Warcraft Tavern (54/17/0), Overgear", "Disciplina 54/17/0",
	"Disciplina hasta Penitencia con Égida divina y Tiempo prestado; Sagrado por Sanación espiritual.",
	{ [1] = 54, [2] = 17, [3] = 0 }, { 1, 2 }, {
	K(1, 3, "Twin Disciplines", { "Disciplinas gemelas" }), K(1, 3, "Meditation"), K(1, 1, "Inner Focus"), K(1, 5, "Mental Agility"),
	K(1, 1, "Power Infusion"), K(1, 1, "Pain Suppression", { "Supresión de dolor" }), K(1, 2, "Soul Warding"),
	K(1, 3, "Renewed Hope"), K(1, 5, "Borrowed Time", { "Tiempo prestado" }), K(1, 3, "Divine Aegis"), K(1, 1, "Penance"),
	K(2, 5, "Holy Specialization"), K(2, 5, "Spiritual Healing"),
})
add(W, "PRIEST_HOLY", "Overgear (14/57/0), Icy Veins, Warcraft Tavern", "Sagrado 14/57/0",
	"Sagrado hasta Espíritu guardián con Círculo de sanación; Disciplina hasta Agilidad mental.",
	{ [1] = 14, [2] = 57, [3] = 0 }, { 2, 1 }, {
	K(2, 5, "Holy Specialization"), K(2, 5, "Divine Fury"), K(2, 3, "Improved Renew"), K(2, 5, "Spiritual Guidance"),
	K(2, 5, "Spiritual Healing"), K(2, 3, "Holy Concentration", { "Concentración sagrada" }), K(2, 1, "Circle of Healing", { "Círculo de sanación" }),
	K(2, 5, "Empowered Healing", { "Sanación potenciada" }), K(2, 3, "Serendipity", { "Serendipia" }),
	K(2, 1, "Guardian Spirit", { "Espíritu guardián" }), K(1, 3, "Meditation"), K(1, 5, "Mental Agility"),
})
add(W, "PRIEST_SHADOW", "Overgear (14/0/57), Icy Veins, Warcraft Tavern", "Sombra 14/0/57",
	"Sombra hasta Dispersión; Disciplina por Disciplinas gemelas y Meditación.",
	{ [1] = 14, [2] = 0, [3] = 57 }, { 3, 1 }, {
	K(3, 5, "Shadow Focus"), K(3, 5, "Improved Mind Blast"), K(3, 1, "Mind Flay"), K(3, 3, "Shadow Weaving"),
	K(3, 1, "Vampiric Embrace", { "Abrazo vampírico" }), K(3, 5, "Darkness"), K(3, 1, "Shadowform"), K(3, 5, "Shadow Power", { "Poder de las Sombras" }),
	K(3, 3, "Misery", { "Miseria" }), K(3, 1, "Vampiric Touch", { "Toque vampírico" }), K(3, 1, "Dispersion", { "Dispersión" }),
	K(1, 3, "Twin Disciplines", { "Disciplinas gemelas" }), K(1, 3, "Meditation"), K(1, 1, "Inner Focus"),
})

add(W, "SHAMAN_ELEMENTAL", "Warcraft Tavern, mmogah (Elemental es la mejor opción a distancia)", "Elemental 57/14/0",
	"Elemental hasta Tormenta de truenos; Mejora por Conocimiento ancestral y Armas elementales.",
	{ [1] = 57, [2] = 14, [3] = 0 }, { 1, 2 }, {
	K(1, 5, "Convection"), K(1, 5, "Concussion"), K(1, 5, "Call of Flame", { "Llamada de llamas" }), K(1, 1, "Elemental Focus", { "Foco elemental" }),
	K(1, 5, "Reverberation", { "Reverberación" }), K(1, 1, "Elemental Fury"), K(1, 1, "Elemental Mastery"), K(1, 3, "Elemental Precision"),
	K(1, 5, "Lightning Mastery"), K(1, 1, "Totem of Wrath", { "Tótem de cólera" }), K(1, 3, "Lava Flows", { "Flujo de lava" }),
	K(1, 1, "Thunderstorm", { "Tormenta de truenos", "Trueno" }), K(2, 5, "Ancestral Knowledge"), K(2, 3, "Elemental Weapons"),
})
add(W, "SHAMAN_ENHANCEMENT", "mmogah, Warcraft Tavern", "Mejora 16/55/0",
	"Mejora hasta Lobo feral con Arma vorágine; Elemental por Llamada de llamas y Convección.",
	{ [1] = 16, [2] = 55, [3] = 0 }, { 2, 1 }, {
	K(2, 5, "Ancestral Knowledge"), K(2, 5, "Thundering Strikes"), K(2, 5, "Flurry"), K(2, 3, "Elemental Weapons"),
	K(2, 1, "Stormstrike"), K(2, 3, "Dual Wield Specialization"), K(2, 5, "Unleashed Rage"), K(2, 1, "Lava Lash", { "Latigazo de lava" }),
	K(2, 1, "Shamanistic Rage", { "Ira chamánica" }), K(2, 5, "Maelstrom Weapon", { "Arma vorágine" }),
	K(2, 1, "Feral Spirit", { "Espíritu feral", "Lobo feral" }), K(1, 5, "Convection"), K(1, 5, "Call of Flame", { "Llamada de llamas" }),
})
add(W, "SHAMAN_RESTORATION", "Warcraft Tavern (dos builds estándar), mmogah", "Restauración 0/13/58",
	"Restauración hasta Mareas vivas; Mejora por Conocimiento ancestral.",
	{ [1] = 0, [2] = 13, [3] = 58 }, { 3, 2 }, {
	K(3, 5, "Tidal Focus"), K(3, 5, "Improved Healing Wave"), K(3, 3, "Healing Way"), K(3, 1, "Nature's Swiftness"),
	K(3, 5, "Tidal Mastery"), K(3, 5, "Purification"), K(3, 1, "Mana Tide Totem"), K(3, 3, "Tidal Waves", { "Olas de marea" }),
	K(3, 1, "Earth Shield", { "Escudo de tierra" }), K(3, 1, "Riptide", { "Mareas vivas" }), K(2, 5, "Ancestral Knowledge"),
})

add(W, "MAGE_ARCANE", "Overgear (universal), mmogah", "Arcano 57/3/11",
	"Arcano hasta Tromba arcana con Andanada de misiles y Poder arcano; algo de Fuego y Escarcha.",
	{ [1] = 57, [2] = 3, [3] = 11 }, { 1, 3, 2 }, {
	K(1, 5, "Arcane Focus"), K(1, 5, "Arcane Concentration"), K(1, 3, "Arcane Meditation"), K(1, 1, "Presence of Mind"),
	K(1, 5, "Arcane Mind"), K(1, 3, "Arcane Instability"), K(1, 1, "Arcane Power"), K(1, 2, "Spell Power", { "Poder de hechizos" }),
	K(1, 5, "Missile Barrage", { "Andanada de misiles" }), K(1, 2, "Arcane Empowerment", { "Potenciación arcana" }),
	K(1, 1, "Arcane Barrage", { "Tromba arcana", "Barrera arcana" }), K(3, 3, "Improved Frostbolt"),
})
add(W, "MAGE_FIRE", "Overgear, mmogah", "Fuego 18/53/0",
	"Fuego hasta Bomba viva con Ráfaga de calor; Arcano por Concentración arcana.",
	{ [1] = 18, [2] = 53, [3] = 0 }, { 2, 1 }, {
	K(2, 5, "Improved Fireball"), K(2, 5, "Ignite"), K(2, 3, "Improved Scorch", { "Abrasar mejorado" }), K(2, 3, "Critical Mass"),
	K(2, 5, "Fire Power"), K(2, 1, "Combustion"), K(2, 2, "Molten Fury", { "Furia fundida" }), K(2, 3, "Hot Streak", { "Racha de calor" }),
	K(2, 1, "Living Bomb", { "Bomba viva" }), K(1, 3, "Arcane Concentration"), K(1, 3, "Arcane Focus"),
})
add(W, "MAGE_FROST", "Overgear, mmogah (poco usado en banda)", "Escarcha 18/0/53",
	"Escarcha hasta Congelación profunda; Arcano por Concentración y Meditación arcanas.",
	{ [1] = 18, [2] = 0, [3] = 53 }, { 3, 1 }, {
	K(3, 5, "Improved Frostbolt"), K(3, 3, "Ice Shards"), K(3, 3, "Piercing Ice"), K(3, 1, "Icy Veins", { "Venas gélidas" }),
	K(3, 3, "Shatter"), K(3, 5, "Winter's Chill"), K(3, 1, "Summon Water Elemental", { "Invocar elemental de agua" }),
	K(3, 3, "Fingers of Frost", { "Dedos de Escarcha" }), K(3, 3, "Brain Freeze", { "Congelación cerebral" }),
	K(3, 1, "Deep Freeze", { "Congelación profunda" }), K(1, 5, "Arcane Concentration"), K(1, 3, "Arcane Meditation"),
})

add(W, "WARLOCK_AFFLICTION", "realnibba (55/0/16), Overgear", "Aflicción 55/0/16",
	"Aflicción hasta Embrujar con Aflicción inestable; Destrucción por Descarga de las Sombras mejorada.",
	{ [1] = 55, [2] = 0, [3] = 16 }, { 1, 3 }, {
	K(1, 5, "Improved Corruption"), K(1, 3, "Improved Curse of Agony"), K(1, 2, "Nightfall"), K(1, 1, "Siphon Life"),
	K(1, 5, "Shadow Mastery"), K(1, 5, "Contagion", { "Contagio" }), K(1, 1, "Unstable Affliction", { "Aflicción inestable" }),
	K(1, 3, "Eradication", { "Erradicación" }), K(1, 5, "Everlasting Affliction", { "Aflicción eterna" }), K(1, 1, "Haunt", { "Embrujar" }),
	K(3, 5, "Improved Shadow Bolt"), K(3, 5, "Bane"),
})
add(W, "WARLOCK_DEMONOLOGY", "realnibba (0/54/17), Overgear (0/56/15)", "Demonología 0/55/16",
	"Demonología hasta Metamorfosis; Destrucción por Descarga de las Sombras mejorada y Perdición.",
	{ [1] = 0, [2] = 55, [3] = 16 }, { 2, 3 }, {
	K(2, 5, "Demonic Embrace"), K(2, 1, "Fel Domination", { "Dominación vil" }), K(2, 5, "Master Demonologist"),
	K(2, 1, "Soul Link"), K(2, 3, "Demonic Knowledge", { "Conocimiento demoníaco" }), K(2, 1, "Summon Felguard", { "Invocar guardia vil" }),
	K(2, 3, "Demonic Pact", { "Pacto demoníaco" }), K(2, 3, "Decimation", { "Decimación" }), K(2, 1, "Metamorphosis", { "Metamorfosis" }),
	K(3, 5, "Improved Shadow Bolt"), K(3, 5, "Bane"),
})
add(W, "WARLOCK_DESTRUCTION", "realnibba y Overgear (0/13/58)", "Destrucción 0/13/58",
	"Destrucción hasta Descarga de caos; Demonología por Abrazo demoníaco y Dominación vil.",
	{ [1] = 0, [2] = 13, [3] = 58 }, { 3, 2 }, {
	K(3, 5, "Improved Shadow Bolt"), K(3, 5, "Bane"), K(3, 5, "Ruin"), K(3, 5, "Emberstorm"), K(3, 1, "Conflagrate"),
	K(3, 3, "Backlash", { "Contragolpe" }), K(3, 3, "Backdraft", { "Corriente regresiva" }), K(3, 1, "Shadowfury", { "Furia de las Sombras" }),
	K(3, 1, "Chaos Bolt", { "Descarga de caos" }), K(2, 5, "Demonic Embrace"), K(2, 1, "Fel Domination", { "Dominación vil" }),
})

add(W, "DRUID_BALANCE", "realnibba (58/0/13)", "Equilibrio 58/0/13",
	"Equilibrio hasta Caída de estrellas con Eclipse; Restauración por Intensidad y Furor.",
	{ [1] = 58, [2] = 0, [3] = 13 }, { 1, 3 }, {
	K(1, 5, "Starlight Wrath"), K(1, 3, "Nature's Grace"), K(1, 5, "Vengeance"), K(1, 5, "Moonfury"), K(1, 1, "Moonkin Form"),
	K(1, 3, "Improved Moonkin Form", { "Forma de lechúcico lunar mejorada" }), K(1, 3, "Eclipse", { "Eclipse" }),
	K(1, 1, "Typhoon", { "Tifón" }), K(1, 3, "Earth and Moon", { "Tierra y luna" }), K(1, 1, "Starfall", { "Lluvia de estrellas", "Caída de estrellas" }),
	K(3, 5, "Furor"), K(3, 3, "Intensity", { "Intensidad" }),
})
add(W, "DRUID_FERAL", "realnibba (0/55/16)", "Feral (gato) 0/55/16",
	"Combate feral hasta Rabiar con Destrozar; Restauración por Furor y Naturalista.",
	{ [1] = 0, [2] = 55, [3] = 16 }, { 2, 3 }, {
	K(2, 5, "Ferocity"), K(2, 3, "Sharpened Claws"), K(2, 3, "Predatory Strikes"), K(2, 2, "Primal Fury"),
	K(2, 5, "Heart of the Wild"), K(2, 1, "Leader of the Pack"), K(2, 3, "Predatory Instincts", { "Instintos depredadores" }),
	K(2, 1, "Mangle", { "Destrozar", "Mutilar" }), K(2, 2, "Rend and Tear", { "Desgarrar y rasgar" }), K(2, 1, "Berserk", { "Rabiar" }),
	K(3, 5, "Furor"), K(3, 5, "Naturalist", { "Naturalista" }),
})
add(W, "DRUID_GUARDIAN", "realnibba (0/60/11)", "Oso 0/60/11",
	"Combate feral casi entero con Supervivencia del más apto y Rabiar; Restauración por Furor.",
	{ [1] = 0, [2] = 60, [3] = 11 }, { 2, 3 }, {
	K(2, 5, "Ferocity"), K(2, 3, "Thick Hide"), K(2, 1, "Feral Charge"), K(2, 3, "Feral Instinct"),
	K(2, 5, "Heart of the Wild"), K(2, 1, "Leader of the Pack"), K(2, 3, "Survival of the Fittest", { "Supervivencia del más apto" }),
	K(2, 1, "Mangle", { "Destrozar", "Mutilar" }), K(2, 3, "Protector of the Pack", { "Protector de la manada" }),
	K(2, 1, "Berserk", { "Rabiar" }), K(3, 5, "Furor"),
})
add(W, "DRUID_RESTORATION", "realnibba (18/0/53)", "Restauración 18/0/53",
	"Restauración hasta Crecimiento salvaje con Árbol de vida; Equilibrio por Gracia de la naturaleza.",
	{ [1] = 18, [2] = 0, [3] = 53 }, { 3, 1 }, {
	K(3, 5, "Furor"), K(3, 3, "Intensity", { "Intensidad" }), K(3, 1, "Nature's Swiftness"), K(3, 3, "Improved Rejuvenation"),
	K(3, 5, "Gift of Nature"), K(3, 3, "Empowered Rejuvenation", { "Rejuvenecimiento potenciado" }), K(3, 1, "Swiftmend"),
	K(3, 3, "Living Spirit", { "Espíritu vivo" }), K(3, 1, "Tree of Life", { "Árbol de vida" }),
	K(3, 1, "Wild Growth", { "Crecimiento salvaje" }), K(1, 3, "Nature's Grace"), K(1, 3, "Celestial Focus", { "Foco celestial" }),
})

add(W, "DEATHKNIGHT_BLOOD", "Icy Veins (estándar de banda con Poder de la abominación y Garras gélidas mejoradas)", "Sangre (tanque) 53/18/0",
	"Sangre hasta Arma de runas danzante con Sangre vampírica; Escarcha por Garras gélidas mejoradas.",
	{ [1] = 53, [2] = 18, [3] = 0 }, { 1, 2 }, {
	K(1, 3, "Blade Barrier", { "Barrera de hojas" }), K(1, 5, "Bladed Armor", { "Armadura afilada" }), K(1, 1, "Mark of Blood", { "Marca de sangre" }),
	K(1, 1, "Vampiric Blood", { "Sangre vampírica" }), K(1, 5, "Will of the Necropolis", { "Voluntad de la Necrópolis" }),
	K(1, 2, "Abomination's Might", { "Poder de la abominación" }), K(1, 1, "Heart Strike", { "Golpe en el corazón" }),
	K(1, 1, "Dancing Rune Weapon", { "Arma de runas danzante" }), K(2, 3, "Toughness"), K(2, 1, "Improved Icy Talons", { "Garras gélidas mejoradas" }),
})
add(W, "DEATHKNIGHT_FROST", "Overgear (13/58/0), Warcraft Tavern (Aniquilación y Amenaza de Thassarian), Icy Veins", "Escarcha 13/58/0",
	"Escarcha hasta Viento helado con Amenaza de Thassarian; Sangre por Subversión.",
	{ [1] = 13, [2] = 58, [3] = 0 }, { 2, 1 }, {
	K(2, 3, "Nerves of Cold Steel", { "Nervios de acero frío" }), K(2, 3, "Annihilation", { "Aniquilación" }),
	K(2, 1, "Improved Icy Talons", { "Garras gélidas mejoradas" }), K(2, 3, "Killing Machine", { "Máquina de matar" }),
	K(2, 3, "Threat of Thassarian", { "Amenaza de Thassarian" }), K(2, 1, "Frost Strike", { "Golpe de Escarcha" }),
	K(2, 3, "Rime", { "Escarcha blanca" }), K(2, 1, "Howling Blast", { "Viento helado" }), K(1, 3, "Subversion", { "Subversión" }),
})
add(W, "DEATHKNIGHT_UNHOLY", "Icy Veins (doble empuñadura estándar), GameRant, wowtbc.gg", "Profano 0/17/54",
	"Profano hasta Gárgola invocada con Plaga de ébano; Escarcha por Nervios de acero frío (doble empuñadura).",
	{ [1] = 0, [2] = 17, [3] = 54 }, { 3, 2 }, {
	K(3, 3, "Virulence", { "Virulencia" }), K(3, 5, "Morbidity", { "Morbosidad" }), K(3, 3, "Ravenous Dead", { "Muertos voraces" }),
	K(3, 2, "Outbreak", { "Brote" }), K(3, 5, "Necrosis", { "Necrosis" }), K(3, 1, "Master of Ghouls", { "Maestro de necrófagos" }),
	K(3, 3, "Desolation", { "Desolación" }), K(3, 3, "Ebon Plaguebringer", { "Portador de la Peste de ébano" }),
	K(3, 1, "Summon Gargoyle", { "Invocar gárgola" }), K(2, 3, "Nerves of Cold Steel", { "Nervios de acero frío" }),
	K(2, 1, "Improved Icy Talons", { "Garras gélidas mejoradas" }),
})

---------------------------------------------------------------------------
-- CATACLYSM (Classic, 41 puntos)
-- En Cata hay que poner 31 puntos en el árbol principal antes de tocar los demás, así que el
-- addon siempre llena primero ese árbol (con sus talentos clave). Los 10 puntos restantes son
-- orientativos: las guías (Icy Veins, Warcraft Tavern, Overgear, Wowhead) coinciden en el árbol
-- principal, pero las búsquedas solo confirman el reparto completo de algunas (Armas 31/7/3,
-- Profano 7/1/33). Árboles del caballero de la muerte: 1 Sangre, 2 Escarcha, 3 Profano.
---------------------------------------------------------------------------
local C = "CATA"
local NOTE10 = " Los 10 puntos fuera del árbol principal son orientativos."

local function cata(spec, src, title, note, points, order, keys)
	add(C, spec, src, title, note .. NOTE10, points, order, keys)
end

cata("WARRIOR_ARMS", "Overgear (31/7/3), Icy Veins", "Armas 31/7/3", "Armas hasta Filotormenta; Furia por Trance de batalla y Crueldad.",
	{ [1] = 31, [2] = 7, [3] = 3 }, { 1, 2, 3 }, {
	K(1, 3, "War Academy", { "Academia de guerra" }), K(1, 2, "Blitz", { "Asalto relámpago" }), K(1, 3, "Deep Wounds"),
	K(1, 2, "Impale"), K(1, 2, "Taste for Blood", { "Gusto por la sangre" }), K(1, 1, "Sweeping Strikes"), K(1, 3, "Wrecking Crew", { "Equipo de demolición" }),
	K(1, 2, "Lambs to the Slaughter", { "Corderos al matadero" }), K(1, 1, "Bladestorm", { "Filotormenta" }),
	K(2, 3, "Battle Trance", { "Trance de batalla" }), K(2, 2, "Cruelty"), K(3, 3, "Incite", { "Incitar" }),
})
cata("WARRIOR_FURY", "Icy Veins, Overgear", "Furia 7/34/0", "Furia hasta Agarre de titán o Ataque furioso; Armas por Heridas profundas.",
	{ [1] = 7, [2] = 34, [3] = 0 }, { 2, 1 }, {
	K(2, 2, "Cruelty"), K(2, 3, "Battle Trance", { "Trance de batalla" }), K(2, 1, "Raging Blow", { "Golpe enfurecido" }),
	K(2, 3, "Flurry"), K(2, 1, "Death Wish"), K(2, 2, "Enrage"), K(2, 3, "Bloodsurge", { "Oleada de sangre" }),
	K(2, 1, "Meat Cleaver", { "Hacha de carnicero" }), K(2, 1, "Single-Minded Fury", { "Furia resuelta" }),
	K(2, 1, "Titan's Grip", { "Agarre de titán" }), K(1, 3, "War Academy", { "Academia de guerra" }), K(1, 3, "Deep Wounds"),
})
cata("WARRIOR_PROTECTION", "Icy Veins (casi todo obligatorio)", "Protección 3/4/34", "Protección hasta Onda de choque y Último recurso; Armas por Heridas profundas.",
	{ [1] = 3, [2] = 4, [3] = 34 }, { 3, 1, 2 }, {
	K(3, 3, "Incite", { "Incitar" }), K(3, 3, "Toughness"), K(3, 2, "Shield Specialization"), K(3, 3, "Shield Mastery", { "Maestría con escudos" }),
	K(3, 1, "Last Stand"), K(3, 1, "Concussion Blow"), K(3, 2, "Safeguard", { "Salvaguardia" }), K(3, 3, "Sword and Board", { "Espada y escudo" }),
	K(3, 1, "Devastate", { "Devastar" }), K(3, 1, "Vigilance", { "Vigilancia" }), K(3, 1, "Shockwave", { "Onda de choque" }),
	K(1, 3, "Deep Wounds"), K(2, 2, "Cruelty"),
})

cata("PALADIN_HOLY", "Icy Veins, Overgear", "Sagrado 32/9/0", "Sagrado hasta Señal de la Luz con Luz de amanecer; Protección por Divinidad.",
	{ [1] = 32, [2] = 9, [3] = 0 }, { 1, 2 }, {
	K(1, 3, "Protector of the Innocent", { "Protector del inocente" }), K(1, 3, "Judgements of the Pure", { "Sentencias del puro" }),
	K(1, 2, "Clarity of Purpose", { "Claridad de propósito" }), K(1, 3, "Infusion of Light"), K(1, 1, "Daybreak", { "Luz del amanecer" }),
	K(1, 3, "Enlightened Judgements", { "Sentencias iluminadas" }), K(1, 1, "Beacon of Light", { "Señal de la Luz" }),
	K(1, 2, "Tower of Radiance", { "Torre de radiancia" }), K(1, 1, "Light of Dawn", { "Luz del alba" }),
	K(2, 3, "Divinity", { "Divinidad" }), K(2, 2, "Seals of the Pure", { "Sellos del puro" }),
})
cata("PALADIN_PROTECTION", "Icy Veins (11/31/9 en la página de Classic), Wowhead", "Protección 0/32/9", "Protección hasta Defensor ferviente con Escudo sagrado; Reprensión por Cruzada.",
	{ [1] = 0, [2] = 32, [3] = 9 }, { 2, 3 }, {
	K(2, 3, "Divinity", { "Divinidad" }), K(2, 3, "Seals of the Pure", { "Sellos del puro" }), K(2, 3, "Toughness"),
	K(2, 1, "Hammer of the Righteous", { "Martillo del honrado" }), K(2, 1, "Holy Shield"), K(2, 3, "Sanctuary", { "Santuario" }),
	K(2, 3, "Grand Crusader", { "Gran cruzado" }), K(2, 1, "Divine Guardian", { "Guardián divino" }), K(2, 1, "Ardent Defender", { "Defensor ferviente" }),
	K(3, 3, "Crusade", { "Cruzada" }), K(3, 2, "Eye for an Eye", { "Ojo por ojo" }),
})
cata("PALADIN_RETRIBUTION", "Icy Veins, Warcraft Tavern", "Reprensión 2/7/32", "Reprensión hasta Propósito divino con Veredicto del templario; Protección por Sellos del puro.",
	{ [1] = 2, [2] = 7, [3] = 32 }, { 3, 2, 1 }, {
	K(3, 3, "Crusade", { "Cruzada" }), K(3, 2, "Rule of Law", { "Imperio de la ley" }), K(3, 1, "Templar's Verdict", { "Veredicto del templario" }),
	K(3, 3, "Sanctity of Battle", { "Santidad de batalla" }), K(3, 2, "Art of War", { "El arte de la guerra" }),
	K(3, 1, "Divine Storm", { "Tormenta divina" }), K(3, 2, "Sanctified Wrath", { "Cólera santificada" }),
	K(3, 2, "Divine Purpose", { "Propósito divino" }), K(3, 3, "Inquiry of Faith", { "Indagación de fe" }),
	K(2, 2, "Seals of the Pure", { "Sellos del puro" }), K(2, 3, "Divinity", { "Divinidad" }),
})

cata("HUNTER_BEASTMASTERY", "Icy Veins (31 en Bestias y 6 sueltos)", "Bestias 31/8/2", "Bestias hasta La bestia interior; Puntería por Ir a por la garganta y Eficiencia.",
	{ [1] = 31, [2] = 8, [3] = 2 }, { 1, 2, 3 }, {
	K(1, 2, "Improved Kill Command", { "Matar mejorado" }), K(1, 3, "One with Nature", { "Uno con la naturaleza" }),
	K(1, 2, "Bestial Discipline", { "Disciplina bestial" }), K(1, 3, "Frenzy"), K(1, 1, "Focus Fire", { "Fuego concentrado" }),
	K(1, 1, "Bestial Wrath"), K(1, 3, "Killing Streak", { "Racha asesina" }), K(1, 1, "The Beast Within", { "La bestia interior" }),
	K(2, 2, "Go for the Throat", { "Ir a por la garganta" }), K(2, 3, "Efficiency"), K(3, 2, "Pathing", { "Senda" }),
})
cata("HUNTER_MARKSMANSHIP", "Icy Veins (31 justos en Puntería)", "Puntería 7/32/2", "Puntería hasta Disparo de quimera con Disparo silenciador y Aura de disparo certero.",
	{ [1] = 7, [2] = 32, [3] = 2 }, { 2, 1, 3 }, {
	K(2, 2, "Go for the Throat", { "Ir a por la garganta" }), K(2, 3, "Efficiency"), K(2, 3, "Careful Aim"),
	K(2, 1, "Silencing Shot", { "Disparo silenciador" }), K(2, 2, "Piercing Shots", { "Disparos penetrantes" }),
	K(2, 1, "Trueshot Aura"), K(2, 3, "Master Marksman", { "Maestro tirador" }), K(2, 1, "Readiness", { "Disposición" }),
	K(2, 1, "Chimera Shot", { "Disparo de quimera" }), K(1, 3, "One with Nature", { "Uno con la naturaleza" }), K(3, 2, "Pathing", { "Senda" }),
})
cata("HUNTER_SURVIVAL", "Icy Veins, Warcraft Tavern", "Supervivencia 2/7/32", "Supervivencia hasta Disparo explosivo y Picadura negra; Puntería por Ir a por la garganta.",
	{ [1] = 2, [2] = 7, [3] = 32 }, { 3, 2, 1 }, {
	K(3, 3, "Hunter vs. Wild", { "Cazador contra lo salvaje" }), K(3, 3, "Pathing", { "Senda" }), K(3, 3, "Improved Serpent Sting", { "Picadura de serpiente mejorada" }),
	K(3, 2, "Lock and Load", { "Carga y descarga" }), K(3, 3, "Resourcefulness", { "Ingenio" }), K(3, 1, "Explosive Shot", { "Disparo explosivo" }),
	K(3, 3, "Toxicology", { "Toxicología" }), K(3, 1, "Black Arrow", { "Flecha negra" }), K(3, 2, "Sniper Training", { "Entrenamiento de francotirador" }),
	K(2, 2, "Go for the Throat", { "Ir a por la garganta" }), K(2, 3, "Efficiency"),
})

cata("ROGUE_ASSASSINATION", "Icy Veins, Warcraft Tavern", "Asesinato 31/2/8", "Asesinato hasta Vendetta; Sutileza por Oportunidad.",
	{ [1] = 31, [2] = 2, [3] = 8 }, { 1, 3, 2 }, {
	K(1, 3, "Lethality", { "Letalidad" }), K(1, 3, "Ruthlessness", { "Despiadado", "Crueldad" }), K(1, 1, "Cold Blood"),
	K(1, 2, "Seal Fate"), K(1, 3, "Vile Poisons", { "Venenos viles" }), K(1, 1, "Overkill", { "Exceso" }),
	K(1, 3, "Cut to the Chase", { "Al grano" }), K(1, 3, "Venomous Wounds", { "Heridas venenosas" }), K(1, 1, "Vendetta", { "Vendetta" }),
	K(3, 3, "Opportunity"), K(2, 2, "Precision"),
})
cata("ROGUE_COMBAT", "Icy Veins, Warcraft Tavern", "Combate 7/31/3", "Combate hasta Matanza con Bandido; Asesinato por Letalidad y Despiadado.",
	{ [1] = 7, [2] = 31, [3] = 3 }, { 2, 1, 3 }, {
	K(2, 3, "Improved Sinister Strike", { "Golpe siniestro mejorado" }), K(2, 3, "Precision"), K(2, 2, "Lightning Reflexes", { "Reflejos relámpago" }),
	K(2, 1, "Blade Flurry"), K(2, 1, "Adrenaline Rush"), K(2, 3, "Combat Potency", { "Potencia de combate" }),
	K(2, 2, "Bandit's Guile", { "Astucia del bandido" }), K(2, 3, "Restless Blades", { "Hojas inquietas" }),
	K(2, 1, "Killing Spree", { "Matanza" }), K(1, 3, "Lethality", { "Letalidad" }), K(1, 3, "Ruthlessness", { "Despiadado", "Crueldad" }),
})
cata("ROGUE_SUBTLETY", "Icy Veins, Overgear", "Sutileza 7/2/32", "Sutileza hasta Danza de las Sombras con Hemorragia; Asesinato por Letalidad.",
	{ [1] = 7, [2] = 2, [3] = 32 }, { 3, 1, 2 }, {
	K(3, 3, "Opportunity"), K(3, 3, "Relentless Strikes"), K(3, 1, "Hemorrhage"), K(3, 3, "Honor Among Thieves", { "Honor entre ladrones" }),
	K(3, 1, "Premeditation"), K(3, 1, "Preparation"), K(3, 3, "Sanguinary Vein", { "Vena sanguinaria" }),
	K(3, 1, "Shadow Dance", { "Danza de las Sombras" }), K(1, 3, "Lethality", { "Letalidad" }), K(2, 2, "Precision"),
})

cata("PRIEST_DISCIPLINE", "Icy Veins, Warcraft Tavern", "Disciplina 32/9/0", "Disciplina hasta Barrera de palabra de poder con Supresión de dolor; Sagrado por Furia divina y Sanación potenciada.",
	{ [1] = 32, [2] = 9, [3] = 0 }, { 1, 2 }, {
	K(1, 3, "Improved Power Word: Shield", { "Palabra de poder: escudo mejorada" }), K(1, 2, "Twin Disciplines", { "Disciplinas gemelas" }),
	K(1, 3, "Mental Agility"), K(1, 1, "Power Infusion"), K(1, 1, "Inner Focus"), K(1, 2, "Borrowed Time", { "Tiempo prestado" }),
	K(1, 3, "Rapture", { "Éxtasis" }), K(1, 1, "Pain Suppression", { "Supresión de dolor" }), K(1, 2, "Grace", { "Gracia" }),
	K(1, 1, "Power Word: Barrier", { "Palabra de poder: barrera" }), K(2, 2, "Divine Fury"), K(2, 3, "Empowered Healing", { "Sanación potenciada" }),
})
cata("PRIEST_HOLY", "Icy Veins (39 de 41 puntos obligatorios)", "Sagrado 9/32/0", "Sagrado hasta Espíritu guardián con Pozo de luz y Chakra; Disciplina por Agilidad mental.",
	{ [1] = 9, [2] = 32, [3] = 0 }, { 2, 1 }, {
	K(2, 3, "Improved Renew"), K(2, 2, "Empowered Healing", { "Sanación potenciada" }), K(2, 2, "Divine Fury"),
	K(2, 1, "Surge of Light", { "Oleada de luz" }), K(2, 2, "Inspiration"), K(2, 1, "Chakra", { "Chakra" }),
	K(2, 2, "Serendipity", { "Serendipia" }), K(2, 1, "Circle of Healing", { "Círculo de sanación" }), K(2, 1, "Lightwell", { "Pozo de luz" }),
	K(2, 1, "Guardian Spirit", { "Espíritu guardián" }), K(1, 3, "Mental Agility"), K(1, 2, "Twin Disciplines", { "Disciplinas gemelas" }),
})
cata("PRIEST_SHADOW", "Icy Veins (casi todo obligatorio), Overgear", "Sombra 8/0/33", "Sombra hasta Dispersión y Forma de las Sombras; Disciplina por Disciplinas gemelas y Agilidad mental.",
	{ [1] = 8, [2] = 0, [3] = 33 }, { 3, 1 }, {
	K(3, 3, "Darkness"), K(3, 2, "Improved Mind Blast"), K(3, 2, "Twisted Faith", { "Fe retorcida" }), K(3, 1, "Shadowform"),
	K(3, 1, "Vampiric Embrace", { "Abrazo vampírico" }), K(3, 3, "Masochism", { "Masoquismo" }), K(3, 2, "Shadowy Apparition", { "Aparición sombría" }),
	K(3, 1, "Vampiric Touch", { "Toque vampírico" }), K(3, 2, "Pain and Suffering", { "Dolor y sufrimiento" }),
	K(3, 1, "Dispersion", { "Dispersión" }), K(1, 2, "Twin Disciplines", { "Disciplinas gemelas" }), K(1, 3, "Mental Agility"),
})

cata("SHAMAN_ELEMENTAL", "Warcraft Tavern (casi sin variación; Restauración por Foco totémico)", "Elemental 33/0/8", "Elemental hasta Terremoto con Flujo de lava y Fulminación; Restauración por Foco totémico.",
	{ [1] = 33, [2] = 0, [3] = 8 }, { 1, 3 }, {
	K(1, 3, "Acuity", { "Agudeza" }), K(1, 3, "Convection"), K(1, 3, "Concussion"), K(1, 3, "Call of Flame", { "Llamada de llamas" }),
	K(1, 1, "Elemental Focus", { "Foco elemental" }), K(1, 2, "Reverberation", { "Reverberación" }), K(1, 1, "Elemental Mastery"),
	K(1, 3, "Lava Flows", { "Flujo de lava" }), K(1, 2, "Fulmination", { "Fulminación" }), K(1, 1, "Earthquake", { "Terremoto" }),
	K(3, 2, "Totemic Focus", { "Foco totémico" }),
})
cata("SHAMAN_ENHANCEMENT", "Icy Veins, Warcraft Tavern", "Mejora 2/32/7", "Mejora hasta Lobo feral con Arma vorágine; Elemental por Precisión elemental.",
	{ [1] = 2, [2] = 32, [3] = 7 }, { 2, 1, 3 }, {
	K(2, 3, "Elemental Weapons"), K(2, 3, "Focused Strikes", { "Golpes concentrados" }), K(2, 3, "Flurry"),
	K(2, 1, "Stormstrike"), K(2, 1, "Lava Lash", { "Latigazo de lava" }), K(2, 3, "Static Shock", { "Choque estático" }),
	K(2, 3, "Maelstrom Weapon", { "Arma vorágine" }), K(2, 2, "Improved Lava Lash", { "Latigazo de lava mejorado" }),
	K(2, 1, "Feral Spirit", { "Espíritu feral", "Lobo feral" }), K(1, 3, "Elemental Precision"), K(3, 2, "Totemic Focus", { "Foco totémico" }),
})
cata("SHAMAN_RESTORATION", "Icy Veins, Warcraft Tavern", "Restauración 7/0/34", "Restauración hasta Tótem de enlace de espíritu con Mareas vivas; Elemental por Agudeza.",
	{ [1] = 7, [2] = 0, [3] = 34 }, { 3, 1 }, {
	K(3, 3, "Ancestral Resolve", { "Resolución ancestral" }), K(3, 3, "Tidal Focus"), K(3, 3, "Spark of Life", { "Chispa de vida" }),
	K(3, 1, "Nature's Swiftness"), K(3, 3, "Tidal Waves", { "Olas de marea" }), K(3, 1, "Mana Tide Totem"),
	K(3, 1, "Riptide", { "Mareas vivas" }), K(3, 2, "Telluric Currents", { "Corrientes telúricas" }), K(3, 1, "Earth Shield", { "Escudo de tierra" }),
	K(3, 1, "Spirit Link Totem", { "Tótem de enlace de espíritu" }), K(1, 3, "Acuity", { "Agudeza" }),
})

cata("MAGE_ARCANE", "Icy Veins, Overgear", "Arcano 33/0/8", "Arcano hasta Poder arcano con Andanada de misiles; Escarcha por Escarcha temprana y Hielo perforante.",
	{ [1] = 33, [2] = 0, [3] = 8 }, { 1, 3 }, {
	K(1, 3, "Arcane Concentration"), K(1, 2, "Improved Counterspell", { "Contrahechizo mejorado" }), K(1, 2, "Netherwind Presence", { "Presencia de viento abisal" }),
	K(1, 1, "Presence of Mind"), K(1, 2, "Missile Barrage", { "Andanada de misiles" }), K(1, 3, "Torment the Weak", { "Atormentar al débil" }),
	K(1, 1, "Arcane Power"), K(1, 2, "Arcane Tactics", { "Tácticas arcanas" }), K(1, 2, "Arcane Flows", { "Flujos arcanos" }),
	K(3, 3, "Piercing Ice"), K(3, 2, "Early Frost", { "Escarcha temprana" }),
})
cata("MAGE_FIRE", "Icy Veins, Overgear", "Fuego 3/33/5", "Fuego hasta Combustión con Bomba viva y Racha de calor; Arcano por Concentración arcana.",
	{ [1] = 3, [2] = 33, [3] = 5 }, { 2, 1, 3 }, {
	K(2, 3, "Master of Elements", { "Maestro de los elementos" }), K(2, 3, "Burning Soul", { "Alma ardiente" }), K(2, 3, "Ignite"),
	K(2, 3, "Fire Power"), K(2, 1, "Hot Streak", { "Racha de calor" }), K(2, 2, "Improved Hot Streak", { "Racha de calor mejorada" }),
	K(2, 3, "Critical Mass"), K(2, 1, "Living Bomb", { "Bomba viva" }), K(2, 1, "Combustion"), K(1, 3, "Arcane Concentration"),
	K(3, 3, "Piercing Ice"),
})
cata("MAGE_FROST", "Icy Veins, Overgear", "Escarcha 2/0/39", "Escarcha hasta Congelación profunda con Dedos de Escarcha y Congelación cerebral.",
	{ [1] = 2, [2] = 0, [3] = 39 }, { 3, 1 }, {
	K(3, 2, "Early Frost", { "Escarcha temprana" }), K(3, 3, "Piercing Ice"), K(3, 1, "Icy Veins", { "Venas gélidas" }),
	K(3, 3, "Shatter"), K(3, 3, "Fingers of Frost", { "Dedos de Escarcha" }), K(3, 3, "Brain Freeze", { "Congelación cerebral" }),
	K(3, 1, "Ice Barrier"), K(3, 1, "Deep Freeze", { "Congelación profunda" }), K(1, 2, "Arcane Concentration"),
})

cata("WARLOCK_AFFLICTION", "Icy Veins, Overgear", "Aflicción 31/7/3", "Aflicción hasta Embrujar; Demonología por Abrazo demoníaco y algo de Destrucción.",
	{ [1] = 31, [2] = 7, [3] = 3 }, { 1, 2, 3 }, {
	K(1, 3, "Doom and Gloom", { "Fatalidad y pesimismo" }), K(1, 2, "Improved Corruption"), K(1, 2, "Jinx", { "Gafe" }),
	K(1, 2, "Soul Siphon"), K(1, 2, "Siphon Life"), K(1, 1, "Eradication", { "Erradicación" }), K(1, 3, "Shadow Embrace", { "Abrazo de las Sombras" }),
	K(1, 2, "Pandemic", { "Pandemia" }), K(1, 2, "Everlasting Affliction", { "Aflicción eterna" }), K(1, 1, "Haunt", { "Embrujar" }),
	K(2, 3, "Demonic Embrace"), K(3, 3, "Bane"),
})
cata("WARLOCK_DEMONOLOGY", "Icy Veins, Overgear", "Demonología 3/31/7", "Demonología hasta Metamorfosis; Destrucción por Perdición.",
	{ [1] = 3, [2] = 31, [3] = 7 }, { 2, 3, 1 }, {
	K(2, 3, "Demonic Embrace"), K(2, 2, "Dark Arts", { "Artes oscuras" }), K(2, 3, "Mana Feed", { "Alimentación de maná" }),
	K(2, 2, "Demonic Pact", { "Pacto demoníaco" }), K(2, 2, "Molten Core", { "Núcleo fundido" }), K(2, 2, "Decimation", { "Decimación" }),
	K(2, 1, "Hand of Gul'dan", { "Mano de Gul'dan" }), K(2, 2, "Impending Doom", { "Fatalidad inminente" }),
	K(2, 1, "Metamorphosis", { "Metamorfosis" }), K(3, 3, "Bane"), K(1, 2, "Doom and Gloom", { "Fatalidad y pesimismo" }),
})
cata("WARLOCK_DESTRUCTION", "Icy Veins, Overgear", "Destrucción 0/7/34", "Destrucción hasta Descarga de caos con Corriente regresiva; Demonología por Abrazo demoníaco.",
	{ [1] = 0, [2] = 7, [3] = 34 }, { 3, 2 }, {
	K(3, 3, "Bane"), K(3, 2, "Shadow and Flame", { "Sombra y llama" }), K(3, 1, "Conflagrate"), K(3, 3, "Improved Soul Fire", { "Fuego de alma mejorado" }),
	K(3, 3, "Backdraft", { "Corriente regresiva" }), K(3, 2, "Burning Embers", { "Brasas ardientes" }), K(3, 2, "Empowered Imp", { "Diablillo potenciado" }),
	K(3, 1, "Chaos Bolt", { "Descarga de caos" }), K(2, 3, "Demonic Embrace"), K(2, 2, "Dark Arts", { "Artes oscuras" }),
})

cata("DRUID_BALANCE", "Warcraft Tavern (Lluvia lunar, Bendición de la arboleda, Perseverancia)", "Equilibrio 33/0/8", "Equilibrio hasta Lluvia de estrellas con Euforia y Lluvia lunar; Restauración por Corazón de lo salvaje y Perseverancia.",
	{ [1] = 33, [2] = 0, [3] = 8 }, { 1, 3 }, {
	K(1, 3, "Nature's Grace"), K(1, 3, "Starlight Wrath"), K(1, 1, "Moonkin Form"), K(1, 2, "Balance of Power", { "Equilibrio de poder" }),
	K(1, 3, "Lunar Shower", { "Lluvia lunar" }), K(1, 2, "Euphoria", { "Euforia" }), K(1, 2, "Earth and Moon", { "Tierra y luna" }),
	K(1, 2, "Blessing of the Grove", { "Bendición de la arboleda" }), K(1, 1, "Starfall", { "Lluvia de estrellas", "Caída de estrellas" }),
	K(3, 3, "Heart of the Wild"), K(3, 2, "Perseverance", { "Perseverancia" }),
})
cata("DRUID_FERAL", "Icy Veins, Overgear", "Feral (gato) 2/31/8", "Combate feral hasta Rabiar con Destrozar; Restauración por Corazón de lo salvaje.",
	{ [1] = 2, [2] = 31, [3] = 8 }, { 2, 3, 1 }, {
	K(2, 3, "Feral Swiftness", { "Presteza feral" }), K(2, 3, "Predatory Strikes"), K(2, 2, "Primal Fury"), K(2, 2, "Infected Wounds", { "Heridas infectadas" }),
	K(2, 3, "Leader of the Pack"), K(2, 3, "Fury Swipes", { "Zarpazos furiosos" }), K(2, 3, "Primal Madness", { "Locura primigenia" }),
	K(2, 2, "Rend and Tear", { "Desgarrar y rasgar" }), K(2, 1, "Berserk", { "Rabiar" }), K(3, 3, "Heart of the Wild"),
	K(3, 2, "Furor"),
})
cata("DRUID_GUARDIAN", "Warcraft Tavern (Combate feral entero y el resto en Restauración)", "Oso 0/32/9", "Combate feral hasta Rabiar con Pellejo grueso y Protector de la manada; Restauración por Corazón de lo salvaje.",
	{ [1] = 0, [2] = 32, [3] = 9 }, { 2, 3 }, {
	K(2, 3, "Thick Hide"), K(2, 2, "Feral Swiftness", { "Presteza feral" }), K(2, 2, "Natural Reaction", { "Reacción natural" }),
	K(2, 1, "Leader of the Pack"), K(2, 3, "Brutal Impact", { "Impacto brutal" }), K(2, 2, "Pulverize", { "Pulverizar" }),
	K(2, 1, "Survival Instincts", { "Instintos de supervivencia" }), K(2, 3, "Fury Swipes", { "Zarpazos furiosos" }),
	K(2, 1, "Berserk", { "Rabiar" }), K(3, 3, "Heart of the Wild"),
})
cata("DRUID_RESTORATION", "Warcraft Tavern, Icy Veins", "Restauración 8/0/33", "Restauración hasta Árbol de vida con Crecimiento salvaje; Equilibrio por Gracia de la naturaleza.",
	{ [1] = 8, [2] = 0, [3] = 33 }, { 3, 1 }, {
	K(3, 3, "Heart of the Wild"), K(3, 3, "Perseverance", { "Perseverancia" }), K(3, 3, "Naturalist", { "Naturalista" }),
	K(3, 3, "Living Seed", { "Semilla viviente" }), K(3, 1, "Swiftmend"), K(3, 3, "Gift of the Earthmother", { "Don de la Madre Tierra" }),
	K(3, 1, "Wild Growth", { "Crecimiento salvaje" }), K(3, 1, "Tree of Life", { "Árbol de vida" }), K(3, 2, "Efflorescence", { "Eflorescencia" }),
	K(1, 3, "Nature's Grace"), K(1, 2, "Moonglow", { "Brillo lunar" }),
})

cata("DEATHKNIGHT_BLOOD", "Icy Veins (Escudo de huesos, Presencia de sangre mejorada)", "Sangre 32/6/3", "Sangre hasta Arma de runas danzante con Escudo de huesos; algo de Escarcha y Profano.",
	{ [1] = 32, [2] = 6, [3] = 3 }, { 1, 2, 3 }, {
	K(1, 3, "Blade Barrier", { "Barrera de hojas" }), K(1, 3, "Bladed Armor", { "Armadura afilada" }), K(1, 1, "Bone Shield", { "Escudo de huesos" }),
	K(1, 2, "Improved Blood Presence", { "Presencia de sangre mejorada" }), K(1, 1, "Vampiric Blood", { "Sangre vampírica" }),
	K(1, 3, "Will of the Necropolis", { "Voluntad de la Necrópolis" }), K(1, 2, "Blood Parasite", { "Parásito de sangre" }),
	K(1, 1, "Rune Tap", { "Transfusión de runa" }), K(1, 1, "Dancing Rune Weapon", { "Arma de runas danzante" }),
	K(2, 3, "Runic Power Mastery", { "Maestría en poder rúnico" }), K(3, 3, "Unholy Command", { "Mando profano" }),
})
cata("DEATHKNIGHT_FROST", "wowtbc.gg (Masterfrost), Icy Veins", "Escarcha 2/32/7", "Escarcha hasta Pilar de Escarcha con Máquina de matar; Profano por Epidemia.",
	{ [1] = 2, [2] = 32, [3] = 7 }, { 2, 3, 1 }, {
	K(2, 3, "Runic Power Mastery", { "Maestría en poder rúnico" }), K(2, 3, "Icy Reach", { "Alcance gélido" }), K(2, 3, "Nerves of Cold Steel", { "Nervios de acero frío" }),
	K(2, 3, "Annihilation", { "Aniquilación" }), K(2, 1, "Improved Icy Talons", { "Garras gélidas mejoradas" }),
	K(2, 3, "Killing Machine", { "Máquina de matar" }), K(2, 3, "Merciless Combat", { "Combate despiadado" }), K(2, 2, "Rime", { "Escarcha blanca" }),
	K(2, 1, "Pillar of Frost", { "Pilar de Escarcha" }), K(3, 3, "Epidemic", { "Epidemia" }),
})
cata("DEATHKNIGHT_UNHOLY", "Overgear (7/1/33, igual al subir), Warcraft Tavern (una sola build estándar)", "Profano 7/1/33", "Profano hasta Invocar gárgola con Transformación oscura; Sangre por Carnicería y Barrera de hojas.",
	{ [1] = 7, [2] = 1, [3] = 33 }, { 3, 1, 2 }, {
	K(3, 3, "Epidemic", { "Epidemia" }), K(3, 3, "Virulence", { "Virulencia" }), K(3, 3, "Morbidity", { "Morbosidad" }),
	K(3, 2, "Runic Corruption", { "Corrupción rúnica" }), K(3, 1, "Unholy Frenzy", { "Frenesí profano" }),
	K(3, 1, "Dark Transformation", { "Transformación oscura" }), K(3, 3, "Ebon Plaguebringer", { "Portador de la Peste de ébano" }),
	K(3, 3, "Sudden Doom", { "Fatalidad repentina" }), K(3, 1, "Summon Gargoyle", { "Invocar gárgola" }),
	K(1, 3, "Butchery", { "Carnicería" }), K(1, 2, "Blade Barrier", { "Barrera de hojas" }), K(2, 1, "Runic Power Mastery", { "Maestría en poder rúnico" }),
})

-- (1.1.0) Fecha de los planes (ver ns.SetTalentDates en Talents.lua)
for _, flavor in ipairs({ V, B, W, C }) do ns.SetTalentDates(flavor, "2026-11-18") end
