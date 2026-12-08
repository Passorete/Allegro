-- GearAdvisor - Data/TalentsMists.lua
-- Mists of Pandaria: los talentos son una elección por fila (niveles 15, 30, 45, 60, 75, 90),
-- iguales para toda la clase. Por especialización se recomienda una por fila para banda.
--   T("nombre en inglés", { "nombres en español" }, "motivo")
-- Verificado por búsqueda (nov 2026): guerrero furia y paladín reprensión con los registros de
-- Archon; pícaro combate (filas 1 y 6) con Method. El resto es la elección habitual de las guías
-- (Icy Veins, Wowhead, Overgear) sin comprobar fila a fila: la ventana avisa si no la encuentra.
local _, TS = ...; local ns = TS.GA
if ns.FLAVOR ~= "MISTS" then return end -- solo en Mists (no ocupa memoria en las demás versiones)

local function T(en, es, why) return { en, es, why } end

function ns.AddTierPlan(flavor, spec, src, title, note, tiers)
	ns.TALENT_PLANS[flavor] = ns.TALENT_PLANS[flavor] or {}
	ns.TALENT_PLANS[flavor][spec] = { src = src, plans = { LEVELING = { title = title, note = note, tiers = tiers } } }
	for _, t in pairs(tiers) do
		if t[2] and not ns.TALENT_ES[t[1]] then ns.TALENT_ES[t[1]] = t[2] end
	end
end
local add = function(...) ns.AddTierPlan("MISTS", ...) end

-- Guerrero
local WAR_DPS = {
	T("Juggernaut", { "Gigante" }, "Cargar más a menudo"),
	T("Enraged Regeneration", { "Regeneración enfurecida" }, "Curación de emergencia"),
	T("Disrupting Shout", { "Grito perturbador" }, "Interrupción en área"),
	T("Dragon Roar", { "Rugido de dragón" }, "Un objetivo (Filotormenta para muchos)"),
	T("Vigilance", { "Vigilancia" }, "Protege a un aliado"),
	T("Storm Bolt", { "Descarga de tormenta" }, "La más usada según los registros"),
}
add("WARRIOR_FURY", "Archon (registros de banda), Overgear", "Furia · banda", "Lo más usado en los registros de banda de Mists.", WAR_DPS)
add("WARRIOR_ARMS", "Archon (guerreros), boostmatch, accountshark", "Armas · banda", "Igual que Furia; Filotormenta en combates con muchos objetivos.", WAR_DPS)
add("WARRIOR_PROTECTION", "accountshark, gladiatorboost, onlyfarms", "Protección · banda", "Salvaguarda en la fila 5 y Rugido de dragón en la 4.", {
	T("Juggernaut", { "Gigante" }), T("Impending Victory", { "Victoria inminente" }, "Curación con daño"),
	T("Disrupting Shout", { "Grito perturbador" }), T("Dragon Roar", { "Rugido de dragón" }),
	T("Safeguard", { "Salvaguarda", "Salvaguardia" }), T("Storm Bolt", { "Descarga de tormenta" }, "Control a un objetivo"),
})

-- Paladín
add("PALADIN_RETRIBUTION", "Archon (Execution Sentence 97 %, Sanctified Wrath 92 %), wowtbc.gg", "Reprensión · banda", "Lo más elegido en los registros de banda.", {
	T("Speed of Light", { "Velocidad de la Luz" }), T("Fist of Justice", { "Puño de la justicia" }),
	T("Sacred Shield", { "Escudo sagrado" }, "o Sanador desinteresado"), T("Clemency", { "Clemencia" }),
	T("Sanctified Wrath", { "Cólera santificada" }), T("Execution Sentence", { "Sentencia de ejecución" }),
})
add("PALADIN_HOLY", "accountshark, gladiatorboost, onlyfarms (Vengador sagrado para sanar)", "Sagrado · banda", "Llama eterna y Vengador sagrado.", {
	T("Speed of Light", { "Velocidad de la Luz" }), T("Fist of Justice", { "Puño de la justicia" }),
	T("Eternal Flame", { "Llama eterna" }), T("Unbreakable Spirit", { "Espíritu inquebrantable" }),
	T("Holy Avenger", { "Vengador sagrado" }), T("Light's Hammer", { "Martillo de la Luz" }),
})
add("PALADIN_PROTECTION", "accountshark, gladiatorboost (Vengador sagrado para tanque)", "Protección · banda", "Escudo sagrado y Vengador sagrado.", {
	T("Pursuit of Justice", { "Búsqueda de justicia" }), T("Fist of Justice", { "Puño de la justicia" }),
	T("Sacred Shield", { "Escudo sagrado" }), T("Unbreakable Spirit", { "Espíritu inquebrantable" }),
	T("Holy Avenger", { "Vengador sagrado" }), T("Execution Sentence", { "Sentencia de ejecución" }),
})

-- Cazador (mismo árbol para las tres)
local HUNTER = function(t4)
	return {
		T("Posthaste", { "Presteza" }), T("Binding Shot", { "Disparo vinculante" }),
		T("Aspect of the Iron Hawk", { "Aspecto del halcón de hierro" }), t4,
		T("A Murder of Crows", { "Bandada de cuervos", "Asesinato de cuervos" }), T("Glaive Toss", { "Lanzamiento de guja" }),
	}
end
add("HUNTER_BEASTMASTERY", "onlyfarms, accountshark (elección habitual)", "Bestias · banda", "Bestia feroz en la fila 4.",
	HUNTER(T("Dire Beast", { "Bestia feroz" })))
add("HUNTER_MARKSMANSHIP", "onlyfarms, accountshark (elección habitual)", "Puntería · banda", "Emoción de la caza en la fila 4.",
	HUNTER(T("Thrill of the Hunt", { "Emoción de la caza" })))
add("HUNTER_SURVIVAL", "onlyfarms, accountshark (elección habitual)", "Supervivencia · banda", "Emoción de la caza en la fila 4.",
	HUNTER(T("Thrill of the Hunt", { "Emoción de la caza" })))

-- Pícaro
local ROGUE = {
	T("Shadow Focus", { "Foco de las Sombras" }, "Method: lo mejor en banda"), T("Combat Readiness", { "Preparación de combate" }),
	T("Leeching Poison", { "Veneno sanguijuela" }), T("Shadowstep", { "Paso de las Sombras" }),
	T("Prey on the Weak", { "Cazar a los débiles" }), T("Anticipation", { "Anticipación" }, "Method: lo mejor en banda"),
}
add("ROGUE_COMBAT", "Method (Foco de las Sombras y Anticipación), zockify", "Combate · banda", "Foco de las Sombras y Anticipación; Marcado para morir si hay que reventar adds.", ROGUE)
add("ROGUE_ASSASSINATION", "Method, zockify (elección habitual)", "Asesinato · banda", "Como Combate.", ROGUE)
add("ROGUE_SUBTLETY", "zockify, onlyfarms (elección habitual)", "Sutileza · banda", "Subterfugio en la fila 1.", {
	T("Subterfuge", { "Subterfugio" }), T("Combat Readiness", { "Preparación de combate" }),
	T("Leeching Poison", { "Veneno sanguijuela" }), T("Shadowstep", { "Paso de las Sombras" }),
	T("Prey on the Weak", { "Cazar a los débiles" }), T("Anticipation", { "Anticipación" }),
})

-- Sacerdote
add("PRIEST_SHADOW", "Icy Veins, Overgear (elección habitual)", "Sombra · banda", "Dominamentes, Giro del destino y Halo.", {
	T("Void Tendrils", { "Zarcillos del vacío" }), T("Body and Soul", { "Cuerpo y alma" }),
	T("Mindbender", { "Dominamentes" }), T("Spectral Guise", { "Disfraz espectral" }),
	T("Twist of Fate", { "Giro del destino" }), T("Halo", { "Halo" }),
})
add("PRIEST_DISCIPLINE", "Icy Veins, Overgear (elección habitual)", "Disciplina · banda", "Palabra de poder: Consuelo, Infusión de poder y Halo.", {
	T("Void Tendrils", { "Zarcillos del vacío" }), T("Body and Soul", { "Cuerpo y alma" }),
	T("Solace and Insanity", { "Consuelo y locura", "Palabra de poder: Consuelo" }), T("Angelic Bulwark", { "Baluarte angélico" }),
	T("Power Infusion", { "Infusión de poder" }), T("Halo", { "Halo" }),
})
add("PRIEST_HOLY", "Icy Veins, Overgear (elección habitual)", "Sagrado · banda", "Introspección divina y Cascada.", {
	T("Void Tendrils", { "Zarcillos del vacío" }), T("Angelic Feather", { "Pluma angelical" }),
	T("Solace and Insanity", { "Consuelo y locura", "Palabra de poder: Consuelo" }), T("Angelic Bulwark", { "Baluarte angélico" }),
	T("Divine Insight", { "Perspicacia divina" }), T("Cascade", { "Cascada" }),
})

-- Chamán
add("SHAMAN_ELEMENTAL", "Icy Veins, Overgear (elección habitual)", "Elemental · banda", "Maestría elemental y Explosión elemental.", {
	T("Astral Shift", { "Cambio astral" }), T("Windwalk Totem", { "Tótem de caminaviento" }), T("Call of the Elements", { "Llamada de los elementos" }),
	T("Elemental Mastery", { "Maestría elemental" }), T("Ancestral Guidance", { "Guía ancestral" }), T("Elemental Blast", { "Explosión elemental" }),
})
add("SHAMAN_ENHANCEMENT", "Icy Veins, Overgear (elección habitual)", "Mejora · banda", "Maestría elemental y Explosión elemental.", {
	T("Astral Shift", { "Cambio astral" }), T("Windwalk Totem", { "Tótem de caminaviento" }), T("Call of the Elements", { "Llamada de los elementos" }),
	T("Elemental Mastery", { "Maestría elemental" }), T("Ancestral Guidance", { "Guía ancestral" }), T("Elemental Blast", { "Explosión elemental" }),
})
add("SHAMAN_RESTORATION", "Icy Veins, Overgear (elección habitual)", "Restauración · banda", "Tótem de marea de sanación y Furia desatada.", {
	T("Astral Shift", { "Cambio astral" }), T("Windwalk Totem", { "Tótem de caminaviento" }), T("Totemic Persistence", { "Persistencia totémica" }),
	T("Echo of the Elements", { "Eco de los elementos" }), T("Healing Tide Totem", { "Tótem de marea de sanación" }),
	T("Unleashed Fury", { "Furia desatada" }),
})

-- Mago
local MAGE = function(t5)
	return {
		T("Ice Floes", { "Témpanos de hielo" }), T("Ice Barrier", { "Barrera de hielo" }), T("Ice Ward", { "Guarda de hielo" }),
		T("Greater Invisibility", { "Invisibilidad mayor" }), t5, T("Rune of Power", { "Runa de poder" }),
	}
end
add("MAGE_ARCANE", "Icy Veins, Overgear (elección habitual)", "Arcano · banda", "Tempestad abisal y Runa de poder.", MAGE(T("Nether Tempest", { "Tempestad abisal" })))
add("MAGE_FIRE", "Icy Veins, Overgear (elección habitual)", "Fuego · banda", "Bomba viva y Runa de poder.", MAGE(T("Living Bomb", { "Bomba viva" })))
add("MAGE_FROST", "Icy Veins, Overgear (elección habitual)", "Escarcha · banda", "Bomba de Escarcha y Runa de poder.", MAGE(T("Frost Bomb", { "Bomba de Escarcha" })))

-- Brujo
local LOCK = function(t5)
	return {
		T("Soul Leech", { "Sanguijuela de alma" }), T("Mortal Coil", { "Espiral mortal" }), T("Dark Bargain", { "Trato oscuro" }),
		T("Burning Rush", { "Acometida ardiente" }), t5, T("Kil'jaeden's Cunning", { "Astucia de Kil'jaeden" }),
	}
end
add("WARLOCK_AFFLICTION", "Icy Veins, Overgear (elección habitual)", "Aflicción · banda", "Grimorio de sacrificio.", LOCK(T("Grimoire of Sacrifice", { "Grimorio de sacrificio" })))
add("WARLOCK_DEMONOLOGY", "Icy Veins, Overgear (elección habitual)", "Demonología · banda", "Grimorio de servicio.", LOCK(T("Grimoire of Service", { "Grimorio de servicio" })))
add("WARLOCK_DESTRUCTION", "Icy Veins, Overgear (elección habitual)", "Destrucción · banda", "Grimorio de sacrificio.", LOCK(T("Grimoire of Sacrifice", { "Grimorio de sacrificio" })))

-- Druida
add("DRUID_BALANCE", "Icy Veins, Overgear (elección habitual)", "Equilibrio · banda", "Encarnación y Sueño de Cenarius.", {
	T("Feline Swiftness", { "Presteza felina" }), T("Ysera's Gift", { "Don de Ysera" }), T("Typhoon", { "Tifón" }),
	T("Incarnation", { "Encarnación" }), T("Ursol's Vortex", { "Vórtice de Ursol" }), T("Dream of Cenarius", { "Sueño de Cenarius" }),
})
add("DRUID_FERAL", "Icy Veins, Overgear (elección habitual)", "Feral · banda", "Alma del bosque y Sueño de Cenarius.", {
	T("Feline Swiftness", { "Presteza felina" }), T("Ysera's Gift", { "Don de Ysera" }), T("Typhoon", { "Tifón" }),
	T("Soul of the Forest", { "Alma del bosque" }), T("Mighty Bash", { "Golpe poderoso" }), T("Dream of Cenarius", { "Sueño de Cenarius" }),
})
add("DRUID_GUARDIAN", "Icy Veins, Overgear (elección habitual)", "Guardián · banda", "Renovación, Alma del bosque y Sueño de Cenarius.", {
	T("Wild Charge", { "Carga salvaje" }), T("Renewal", { "Renovación" }), T("Typhoon", { "Tifón" }),
	T("Soul of the Forest", { "Alma del bosque" }), T("Mighty Bash", { "Golpe poderoso" }), T("Dream of Cenarius", { "Sueño de Cenarius" }),
})
add("DRUID_RESTORATION", "Icy Veins, Overgear (elección habitual)", "Restauración · banda", "Alma del bosque y Vigilia de la naturaleza.", {
	T("Feline Swiftness", { "Presteza felina" }), T("Cenarion Ward", { "Guarda de Cenarius" }), T("Typhoon", { "Tifón" }),
	T("Soul of the Forest", { "Alma del bosque" }), T("Ursol's Vortex", { "Vórtice de Ursol" }), T("Nature's Vigil", { "Vigilia de la naturaleza" }),
})

-- Caballero de la muerte
add("DEATHKNIGHT_BLOOD", "Icy Veins, Overgear (elección habitual)", "Sangre · banda", "Purgatorio, Pacto de muerte y Golpe de sangre.", {
	T("Plague Leech", { "Sanguijuela de peste" }), T("Purgatory", { "Purgatorio" }), T("Asphyxiate", { "Asfixiar" }),
	T("Death Pact", { "Pacto de muerte" }), T("Blood Tap", { "Transfusión de sangre" }), T("Gorefiend's Grasp", { "Agarre de Sanguino" }),
})
add("DEATHKNIGHT_FROST", "Icy Veins, Overgear (elección habitual)", "Escarcha · banda", "Transfusión de sangre (dos manos) o Fortalecimiento rúnico (dos armas).", {
	T("Plague Leech", { "Sanguijuela de peste" }), T("Anti-Magic Zone", { "Zona antimagia" }), T("Asphyxiate", { "Asfixiar" }),
	T("Death Siphon", { "Sifón de muerte" }), T("Blood Tap", { "Transfusión de sangre" }), T("Gorefiend's Grasp", { "Agarre de Sanguino" }),
})
add("DEATHKNIGHT_UNHOLY", "Icy Veins, Overgear (elección habitual)", "Profano · banda", "Corrupción rúnica en la fila 5.", {
	T("Unholy Blight", { "Añublo profano" }), T("Anti-Magic Zone", { "Zona antimagia" }), T("Asphyxiate", { "Asfixiar" }),
	T("Death Siphon", { "Sifón de muerte" }), T("Runic Corruption", { "Corrupción rúnica" }), T("Gorefiend's Grasp", { "Agarre de Sanguino" }),
})

-- Monje
add("MONK_BREWMASTER", "Icy Veins, Overgear (elección habitual)", "Maestro cervecero · banda", "Ola de chi, Elaboración de chi y Mitigar daño.", {
	T("Tiger's Lust", { "Deseo del tigre" }), T("Chi Wave", { "Ola de chi" }), T("Chi Brew", { "Elaboración de chi" }),
	T("Leg Sweep", { "Barrido de pierna" }), T("Dampen Harm", { "Mitigar daño" }), T("Rushing Jade Wind", { "Viento de jade impetuoso" }),
})
add("MONK_WINDWALKER", "Icy Veins, Overgear (elección habitual)", "Viajero del viento · banda", "Elaboración de chi e Invocar a Xuen.", {
	T("Tiger's Lust", { "Deseo del tigre" }), T("Chi Wave", { "Ola de chi" }), T("Chi Brew", { "Elaboración de chi" }),
	T("Leg Sweep", { "Barrido de pierna" }), T("Diffuse Magic", { "Difuminar magia" }), T("Invoke Xuen, the White Tiger", { "Invocar a Xuen, el Tigre Blanco" }),
})
add("MONK_MISTWEAVER", "Icy Veins, Overgear (elección habitual)", "Tejedor de niebla · banda", "Elaboración de chi y Viento de jade impetuoso.", {
	T("Tiger's Lust", { "Deseo del tigre" }), T("Chi Burst", { "Ráfaga de chi" }), T("Chi Brew", { "Elaboración de chi" }),
	T("Leg Sweep", { "Barrido de pierna" }), T("Dampen Harm", { "Mitigar daño" }), T("Rushing Jade Wind", { "Viento de jade impetuoso" }),
})

-- (1.1.0) Fecha de los planes (ver ns.SetTalentDates en Talents.lua)
ns.SetTalentDates("MISTS", "2026-11-18")
