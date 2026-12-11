-- GearAdvisor - Data/Talents.lua
-- Talentos recomendados por especialización (consenso de varias guías, no de una sola web).
-- Cada plan es una lista de prioridad: el addon recorre la lista y propone el primer talento que
-- aún no tienes al rango indicado y que ya puedes coger (fila desbloqueada y requisitos cumplidos).
-- Así el orden se adapta al árbol real del juego aunque cambie una fila o un requisito.
--   { árbol, rango, nombre en inglés, { nombres en español }, motivo }
-- El motivo dice POR QUÉ está en el plan, sin cifras: lo que da cada rango lo lee el addon del propio
-- juego (descripción del rango que tienes y del siguiente), así siempre está al día con los parches.
-- Árboles del guerrero: 1 = Armas, 2 = Furia, 3 = Protección.
local _, TS = ...; local ns = TS.GA

ns.TALENT_PLANS = ns.TALENT_PLANS or {}

---------------------------------------------------------------------------
-- WoW Forever · Guerrero protección (nov 2026)
-- Consenso de: Icy Veins (subida), Method (banda y mazmorra), Mobalytics (KallTorak, Subtle,
-- Kargoz), Foreverspec, timesaver.gg, kami-labs, Brokenmeta, Conquest Capped, Leprestore,
-- wowforeverbislist, WoW Forever Compass, AlterTime y Foreverhispano.
--   - 10-14: Especialización en escudos 5/5 (todas las guías de subida).
--   - Vanguardia hacia el 25 y Golpe conmocionador hacia el 30-33 (Icy Veins, Mobalytics).
--   - Bastión en los 35-39 y Embate con escudo al 40 (Foreverspec, KallTorak, kami-labs).
--   - Del 41 al 60, Furia: Crueldad, Cólera desenfrenada y Enfurecer (Foreverspec, KallTorak,
--     Mobalytics; también la versión de mazmorra de Method y Conquest Capped).
--   - Banda al 60: Protección hasta Embate con escudo y el resto en Armas por Heridas profundas
--     y Empalar (Method y Conquest Capped 17/2/32); se saltan Atronar y Hender armadura mejorados.
---------------------------------------------------------------------------
local P, F, A = 3, 2, 1

local PROT_CORE_LEVELING = {
	{ P, 5, "Shield Specialization", { "Especialización en escudos", "Especialización con escudos" }, "Ira al bloquear: tu motor de ira" },
	{ P, 3, "Improved Revenge", { "Revancha mejorada", "Venganza mejorada" }, "Revancha pega más fuerte" },
	{ P, 3, "Improved Thunder Clap", { "Atronar mejorado" }, "Atronar más barato y fuerte: amenaza en grupo" },
	{ P, 2, "Improved Bloodrage", { "Ira sangrienta mejorada" }, "Más ira al empezar el combate" },
	{ P, 1, "Vanguard", { "Vanguardia" }, "Cargar sin salir de Actitud defensiva" },
	{ P, 3, "Defiance", { "Desafío" }, "Más amenaza en Actitud defensiva" },
	{ P, 1, "Concussion Blow", { "Golpe conmocionador" }, "Aturdimiento de un objetivo" },
	{ P, 1, "Shield Slam", { "Embate con escudo", "Golpe con escudo" }, "Tu mejor golpe; escala con el Valor de bloqueo" },
	{ P, 5, "Bastion", { "Bastión" }, "Más daño con escudo" },
}

-- Relleno de Protección: antes de Embate con escudo completa los puntos que faltan para llegar;
-- después va detrás de la cola de Furia o de Armas
local PROT_DEF = {
	{ P, 5, "Toughness", { "Dureza" }, "Más armadura" },
	{ P, 5, "Anticipation", { "Anticipación" }, "Más Defensa" },
	{ P, 2, "Master of Defense", { "Maestro de defensa", "Maestro de la defensa" }, "Ira al esquivar o parar con escudo" },
}

local FURY_TAIL = {
	{ F, 5, "Cruelty", { "Crueldad" }, "Más crítico", after = "Shield Slam" },
	{ F, 5, "Unbridled Wrath", { "Cólera desenfrenada", "Cólera desatada", "Ira desenfrenada", "Ira desatada" }, "Ira extra con los golpes blancos", after = "Shield Slam" },
	{ F, 5, "Enrage", { "Enfurecer", "Enrage" }, "Más daño tras recibir críticos (ideal en mazmorras)", after = "Shield Slam" },
}

local PROT_FILL = {
	{ P, 2, "Improved Shield Wall", { "Muro de escudo mejorado" }, "Muro de escudo dura más" },
	{ P, 3, "Improved Sunder Armor", { "Hender armadura mejorado" }, "Hender armadura más barato" },
	{ P, 1, "Last Stand", { "Último recurso" }, "Vida extra de emergencia" },
	{ P, 1, "Focused Rage", { "Ira concentrada" }, "Habilidades ofensivas cuestan menos ira" },
}

local ARMS_RAID = {
	{ A, 3, "Deep Wounds", { "Heridas profundas" }, "Sangrado con cada crítico (con los bufos de banda)", after = "Shield Slam" },
	{ A, 2, "Impale", { "Empalar" }, "Críticos de habilidades más fuertes", after = "Shield Slam" },
	{ A, 5, "Deflection", { "Desviación", "Desvío" }, "Más parada", after = "Shield Slam" },
	{ A, 3, "Improved Rend", { "Desgarrar mejorado" }, "Necesario para Heridas profundas", after = "Shield Slam" },
	{ A, 3, "Improved Heroic Strike", { "Golpe heroico mejorado" }, "Golpe heroico más barato", after = "Shield Slam" },
}

-- Las mismas entradas de relleno, pero solo hasta tener Embate con escudo (después ceden el sitio a Furia/Armas)
local PROT_DEF_FIRST = {}
for i, e in ipairs(PROT_DEF) do
	PROT_DEF_FIRST[i] = { e[1], e[2], e[3], e[4], e[5], before = "Shield Slam" }
end

local function concat(...)
	local out = {}
	for _, list in ipairs({ ... }) do
		for _, e in ipairs(list) do out[#out + 1] = e end
	end
	return out
end

local function without(list, names)
	local skip, out = {}, {}
	for _, n in ipairs(names) do skip[n] = true end
	for _, e in ipairs(list) do if not skip[e[3]] then out[#out + 1] = e end end
	return out
end

ns.TALENT_PLANS.FOREVER = {
	WARRIOR_PROTECTION = {
		trees = { "Armas", "Furia", "Protección" },
		fill = P, -- si nada de la lista se puede coger aún: cualquier talento libre de Protección
		src = "Consenso de 14 guías de Forever (Icy Veins, Method, Mobalytics, Foreverspec, Conquest Capped...)",
		plans = {
			LEVELING = {
				title = "Subida y mazmorras",
				note = "Protección hasta Embate con escudo (nivel 40) y después Furia por Crueldad, Cólera desenfrenada y Enfurecer.",
				list = concat(PROT_CORE_LEVELING, PROT_DEF_FIRST, FURY_TAIL, PROT_DEF, PROT_FILL),
			},
			RAID = {
				title = "Banda (nivel 60)",
				note = "Protección hasta Embate con escudo y Armas por Heridas profundas y Empalar; sin Atronar ni Hender armadura mejorados.",
				list = concat(without(PROT_CORE_LEVELING, { "Improved Thunder Clap" }), PROT_DEF_FIRST, ARMS_RAID,
					PROT_DEF, without(PROT_FILL, { "Improved Sunder Armor" })),
			},
		},
	},
}

---------------------------------------------------------------------------
-- WoW Forever · resto de especializaciones: planes de REPARTO + TALENTOS CLAVE
-- Las guías de Forever coinciden en el reparto final (p. ej. 12/8/31) y en los talentos clave,
-- pero casi ninguna publica el orden punto a punto. El addon llena primero el árbol principal
-- hasta su cifra, luego el segundo y luego el tercero; dentro de cada árbol propone el siguiente
-- talento clave que puedas coger y, si aún no hay ninguno, relleno de ese árbol para abrir filas.
-- Reparto = mediana de las guías consultadas (nov 2026); fuentes en docs/GearAdvisor_SOURCES.md.
--   { árbol, rango, nombre en inglés, { nombres en español }, motivo }
---------------------------------------------------------------------------
local function split(title, note, points, order, keys)
	return { title = title, note = note, split = points, order = order, list = keys }
end

local function add(spec, src, plan)
	ns.TALENT_PLANS.FOREVER[spec] = { src = src, fill = plan.order[1], plans = { LEVELING = plan } }
end

-- Guerrero: 1 Armas, 2 Furia, 3 Protección
add("WARRIOR_ARMS", "Neverff, Conquest Capped, Leprestore, topbuilds (31-32 en Armas)",
	split("Armas 31/20/0", "Armas hasta Golpe mortal y el resto en Furia (Crueldad, Cólera desenfrenada).",
		{ [1] = 31, [2] = 20, [3] = 0 }, { 1, 2 }, {
		{ 1, 3, "Improved Heroic Strike", { "Golpe heroico mejorado" }, "Golpe heroico más barato" },
		{ 1, 5, "Deflection", { "Desviación", "Desvío" }, "Más parada" },
		{ 1, 3, "Improved Rend", { "Desgarrar mejorado" }, "Abre Heridas profundas" },
		{ 1, 2, "Improved Overpower", { "Abrumar mejorado" }, "Más crítico con Abrumar" },
		{ 1, 3, "Deep Wounds", { "Heridas profundas" }, "Sangrado con cada crítico" },
		{ 1, 2, "Impale", { "Empalar" }, "Críticos más fuertes" },
		{ 1, 5, "Weaponmaster", { "Maestro de armas", "Maestro armero" }, "Las cuatro especializaciones de arma en una" },
		{ 1, 5, "Two-Handed Weapon Specialization", { "Especialización en armas de dos manos" }, "+daño con armas de dos manos" },
		{ 1, 1, "Sweeping Strikes", { "Golpes de barrido" }, "Daño a un segundo objetivo" },
		{ 1, 1, "Mortal Strike", { "Golpe mortal" }, "Tu golpe principal" },
		{ 2, 5, "Cruelty", { "Crueldad" }, "Más crítico" },
		{ 2, 5, "Unbridled Wrath", { "Cólera desenfrenada", "Cólera desatada", "Ira desenfrenada" }, "Ira extra" },
		{ 2, 5, "Booming Voice", { "Voz resonante", "Voz retumbante" }, "Gritos más amplios" },
	}))

add("WARRIOR_FURY", "wowforever.be, Leprestore, MMOnster, wowvendor (15-17 en Armas, 34-36 en Furia)",
	split("Furia 16/35/0", "Furia hasta Sed de sangre con doble empuñadura; Armas por Heridas profundas y Empalar.",
		{ [1] = 16, [2] = 35, [3] = 0 }, { 2, 1 }, {
		{ 2, 5, "Cruelty", { "Crueldad" }, "Más crítico" },
		{ 2, 5, "Unbridled Wrath", { "Cólera desenfrenada", "Cólera desatada", "Ira desenfrenada" }, "Ira extra" },
		{ 2, 5, "Furious Precision", { "Precisión furiosa" }, "Golpe para doble empuñadura" },
		{ 2, 5, "Dual Wield Specialization", { "Especialización en doble empuñadura", "Especialización con dos armas" }, "+daño de la mano izquierda" },
		{ 2, 5, "Enrage", { "Enfurecer", "Enrage" }, "Más daño tras recibir críticos" },
		{ 2, 1, "Death Wish", { "Deseo de la muerte" }, "+daño durante 30 s" },
		{ 2, 5, "Flurry", { "Ráfaga", "Aluvión" }, "Celeridad tras un crítico" },
		{ 2, 1, "Bloodthirst", { "Sed de sangre" }, "Tu golpe principal" },
		{ 1, 3, "Improved Heroic Strike", { "Golpe heroico mejorado" }, "Golpe heroico más barato" },
		{ 1, 3, "Improved Rend", { "Desgarrar mejorado" }, "Abre Heridas profundas" },
		{ 1, 3, "Deep Wounds", { "Heridas profundas" }, "Sangrado con cada crítico" },
		{ 1, 2, "Impale", { "Empalar" }, "Críticos más fuertes" },
	}))

-- Paladín: 1 Sagrado, 2 Protección, 3 Reprensión
add("PALADIN_RETRIBUTION", "Method, Mobalytics, Conquest Capped, Leprestore, RankedBoost, wowforever.be (12-16 / 4-8 / 31)",
	split("Reprensión 12/8/31", "Reprensión hasta Ira sin sello (nivel 40); después Sagrado 12 y Protección 8 (Precisión: más golpe).",
		{ [1] = 12, [2] = 8, [3] = 31 }, { 3, 1, 2 }, {
		{ 3, 5, "Benediction", { "Bendición" }, "Sellos y Sentencia más baratos" },
		{ 3, 5, "Improved Judgement", { "Sentencia mejorada" }, "Sentencia más frecuente" },
		{ 3, 1, "Seal of Command", { "Sello de orden", "Sello de mando" }, "Tu sello de daño (nivel 20-22)" },
		{ 3, 1, "Sacred Arbiter", { "Árbitro sagrado" }, "Hacia el nivel 28" },
		{ 3, 5, "Vengeance", { "Venganza" }, "+daño tras un crítico" },
		{ 3, 1, "Repentance", { "Arrepentimiento" }, "Control y paso a la última fila" },
		{ 3, 1, "Unsealed Wrath", { "Ira sin sello", "Cólera sin sellar" }, "Talento final de Reprensión" },
		{ 1, 5, "Divine Strength", { "Fuerza divina" }, "+Fuerza" },
		{ 1, 5, "Divine Intellect", { "Intelecto divino" }, "+Intelecto" },
		{ 1, 3, "Sanctified Judgement", { "Sentencia santificada" }, "Recupera maná con Sentencia" },
		{ 1, 1, "Holy Conduit", { "Conducto sagrado" }, "Último punto de Sagrado" },
		{ 2, 3, "Precision", { "Precisión" }, "Más probabilidad de golpe" },
	}))

add("PALADIN_PROTECTION", "Leprestore, wowforeverbuilds, wowfdb, brokenmeta, overgear (35-46 en Protección)",
	split("Protección 0/43/8", "Protección hasta Juramento de escudo (nivel 40) y el resto en Reprensión.",
		{ [1] = 0, [2] = 43, [3] = 8 }, { 2, 3 }, {
		{ 2, 2, "Shield Specialization", { "Especialización en escudos", "Especialización con escudos" }, "Más bloqueo" },
		{ 2, 3, "Precision", { "Precisión" }, "Más probabilidad de golpe" },
		{ 2, 1, "Templar's Bulwark", { "Baluarte del templario", "Baluarte templario" }, "Hacia el nivel 20" },
		{ 2, 3, "Improved Righteous Fury", { "Furia recta mejorada", "Furia justa mejorada" }, "Más amenaza" },
		{ 2, 1, "Swift Judgement", { "Sentencia rápida", "Sentencia veloz" }, "Sentencia más rápida" },
		{ 2, 1, "Holy Shield", { "Escudo sagrado" }, "Nivel 30-34: tu herramienta de tanque" },
		{ 2, 5, "Reckoning", { "Represalia", "Ajuste de cuentas" }, "Ataques extra al recibir críticos" },
		{ 2, 1, "Iron Creed", { "Credo de hierro" }, "Defensa de la build de banda" },
		{ 2, 1, "Shieldsworn", { "Juramento de escudo", "Juramentado del escudo" }, "Talento final (nivel 40)" },
		{ 3, 5, "Benediction", { "Bendición" }, "Sellos y Sentencia más baratos" },
		{ 3, 3, "Improved Judgement", { "Sentencia mejorada" }, "Sentencia más frecuente" },
	}))

add("PALADIN_HOLY", "Wowhead, wowforeverbuilds, Conquest Capped, Leprestore, wow-forever.gg (31-35 en Sagrado)",
	split("Sagrado 31/9/11", "Sagrado hasta Vigilia de la Luz; luego Reprensión y Protección para maná y supervivencia.",
		{ [1] = 31, [2] = 9, [3] = 11 }, { 1, 3, 2 }, {
		{ 1, 5, "Divine Intellect", { "Intelecto divino" }, "+Intelecto" },
		{ 1, 5, "Healing Light", { "Luz sanadora" }, "Más sanación de Luz sagrada" },
		{ 1, 5, "Illumination", { "Iluminación" }, "Maná al sanar con crítico" },
		{ 1, 1, "Divine Favor", { "Favor divino" }, "Crítico garantizado de emergencia" },
		{ 1, 5, "Holy Power", { "Poder sagrado" }, "Críticos de sanación más grandes" },
		{ 1, 2, "Boundless Light", { "Luz ilimitada", "Luz sin límites" }, "+crítico de Choque Sagrado" },
		{ 1, 1, "Holy Shock", { "Choque Sagrado" }, "Sanación instantánea" },
		{ 1, 2, "Infusion of Light", { "Infusión de luz" }, "Luz sagrada más rápida" },
		{ 1, 1, "Light's Vigil", { "Vigilia de la Luz" }, "Talento final de Sagrado" },
		{ 3, 5, "Benediction", { "Bendición" }, "Hechizos más baratos" },
		{ 2, 2, "Shield Specialization", { "Especialización en escudos" }, "Más bloqueo" },
	}))

-- Cazador: 1 Bestias, 2 Puntería, 3 Supervivencia
add("HUNTER_BEASTMASTERY", "Method, Icy Veins, talentsforever, wowhandbook, mmoexp (31-35 / 16-20 / 0)",
	split("Bestias 33/18/0", "Bestias hasta Cólera bestial (nivel 40) y después Puntería.",
		{ [1] = 33, [2] = 18, [3] = 0 }, { 1, 2 }, {
		{ 1, 5, "Improved Aspect of the Hawk", { "Aspecto del halcón mejorado" }, "Celeridad a distancia" },
		{ 1, 5, "Endurance Training", { "Entrenamiento de resistencia" }, "Más vida para tu mascota" },
		{ 1, 5, "Unleashed Fury", { "Furia desatada" }, "+daño de la mascota" },
		{ 1, 5, "Ferocity", { "Ferocidad" }, "+crítico de la mascota" },
		{ 1, 1, "Intimidation", { "Intimidación" }, "Aturdimiento de la mascota" },
		{ 1, 5, "Frenzy", { "Frenesí" }, "Celeridad de la mascota" },
		{ 1, 1, "Bestial Wrath", { "Cólera bestial" }, "Nivel 40" },
		{ 2, 5, "Lethal Attacks", { "Ataques letales", "Disparos letales" }, "+crítico" },
		{ 2, 5, "Careful Aim", { "Puntería cuidadosa", "Puntería precisa" }, "Más poder de ataque a distancia" },
		{ 2, 5, "Efficiency", { "Eficiencia" }, "Disparos más baratos" },
	}))

add("HUNTER_MARKSMANSHIP", "Method, wowhandbook, talentsforever, wowvendor (5/41/5 y 0/38/13)",
	split("Puntería 3/40/8", "Puntería hasta Aura de disparo certero; el resto en Supervivencia y Bestias.",
		{ [1] = 3, [2] = 40, [3] = 8 }, { 2, 3, 1 }, {
		{ 2, 5, "Lethal Attacks", { "Ataques letales", "Disparos letales" }, "+crítico" },
		{ 2, 5, "Careful Aim", { "Puntería cuidadosa", "Puntería precisa" }, "Más poder de ataque a distancia" },
		{ 2, 5, "Efficiency", { "Eficiencia" }, "Disparos más baratos" },
		{ 2, 1, "Aimed Shot", { "Disparo apuntado" }, "Tu disparo principal" },
		{ 2, 5, "Mortal Shots", { "Disparos mortales" }, "Críticos más fuertes" },
		{ 2, 5, "Ranged Weapon Specialization", { "Especialización en armas a distancia" }, "+daño a distancia" },
		{ 2, 1, "Trueshot Aura", { "Aura de disparo certero" }, "Poder de ataque para el grupo" },
		{ 3, 5, "Surefooted", { "Pies firmes", "Pie firme" }, "+golpe" },
		{ 1, 3, "Improved Aspect of the Hawk", { "Aspecto del halcón mejorado" }, "Celeridad a distancia" },
	}))

add("HUNTER_SURVIVAL", "wowforever.be, talentsforever, wowhandbook (5/11-13/33-35)",
	split("Supervivencia 5/12/34", "Supervivencia hasta su talento final; Puntería 12 y Bestias 5.",
		{ [1] = 5, [2] = 12, [3] = 34 }, { 3, 2, 1 }, {
		{ 3, 5, "Surefooted", { "Pies firmes", "Pie firme" }, "+golpe" },
		{ 3, 5, "Killer Instinct", { "Instinto asesino" }, "+crítico" },
		{ 3, 5, "Lightning Reflexes", { "Reflejos relámpago" }, "+Agilidad" },
		{ 3, 1, "Deterrence", { "Disuasión" }, "Defensiva" },
		{ 3, 1, "Counterattack", { "Contraataque" }, "Daño cuerpo a cuerpo" },
		{ 3, 1, "Wyvern Sting", { "Picadura de dracoleón", "Picadura de wyvern" }, "Talento final" },
		{ 2, 5, "Lethal Attacks", { "Ataques letales", "Disparos letales" }, "+crítico" },
		{ 2, 5, "Careful Aim", { "Puntería cuidadosa", "Puntería precisa" }, "Más poder de ataque a distancia" },
		{ 1, 5, "Improved Aspect of the Hawk", { "Aspecto del halcón mejorado" }, "Celeridad a distancia" },
	}))

-- Pícaro: 1 Asesinato, 2 Combate, 3 Sutileza
add("ROGUE_COMBAT", "Method, Mobalytics, timesaver, wowhandbook, Conquest Capped, Leprestore (16-18 / 33-35 / 0)",
	split("Combate 17/34/0", "Combate hasta Subidón de adrenalina (nivel 40-42); Asesinato hasta Sangre fría (último punto al 60).",
		{ [1] = 17, [2] = 34, [3] = 0 }, { 2, 1 }, {
		{ 2, 5, "Precision", { "Precisión" }, "+golpe" },
		{ 2, 5, "Deflection", { "Desviación", "Desvío" }, "+parada" },
		{ 2, 1, "Riposte", { "Estocada", "Riposte" }, "Hacia el nivel 22" },
		{ 2, 5, "Dual Wield Specialization", { "Especialización en doble empuñadura", "Especialización con dos armas" }, "+daño de la mano izquierda" },
		{ 2, 1, "Blade Flurry", { "Aluvión de acero", "Ráfaga de espadas" }, "Nivel 30-32" },
		{ 2, 5, "Weapon Expertise", { "Pericia con armas", "Maestro de armas" }, "+pericia con tus armas" },
		{ 2, 5, "Aggression", { "Agresión" }, "+daño de tus golpes" },
		{ 2, 1, "Adrenaline Rush", { "Subidón de adrenalina", "Adrenalina" }, "Nivel 40-42" },
		{ 1, 3, "Efficient Strikes", { "Golpes eficientes" }, "Golpes más baratos" },
		{ 1, 2, "Coup de Grace", { "Golpe de gracia" }, "Remates más fuertes" },
		{ 1, 5, "Malice", { "Malicia" }, "+crítico" },
		{ 1, 1, "Relentless Strikes", { "Golpes implacables" }, "Energía con los remates" },
		{ 1, 1, "Cold Blood", { "Sangre fría" }, "Último punto al 60" },
	}))

add("ROGUE_ASSASSINATION", "Neverff, wowforeverbuilds, wow-forever.gg, Leprestore, epiccarry (36-39 / 10-14 / 0-5)",
	split("Asesinato 36/13/2", "Asesinato hasta Mutilar con dagas; Combate por Precisión.",
		{ [1] = 36, [2] = 13, [3] = 2 }, { 1, 2, 3 }, {
		{ 1, 5, "Malice", { "Malicia" }, "+crítico" },
		{ 1, 1, "Relentless Strikes", { "Golpes implacables" }, "Energía con los remates" },
		{ 1, 2, "Murder", { "Asesinato", "Asesinar" }, "+daño a humanoides y gigantes (quítalo en banda si no hay)" },
		{ 1, 5, "Improved Poisons", { "Venenos mejorados" }, "Venenos más frecuentes" },
		{ 1, 1, "Cold Blood", { "Sangre fría" }, "Crítico garantizado" },
		{ 1, 3, "Seal Fate", { "Sellar destino" }, "Puntos de combo extra con críticos" },
		{ 1, 5, "Venom", { "Veneno", "Ponzoña" }, "+daño con venenos" },
		{ 1, 1, "Mutilate", { "Mutilar" }, "Talento final" },
		{ 2, 5, "Precision", { "Precisión" }, "+golpe" },
		{ 2, 5, "Deflection", { "Desviación", "Desvío" }, "+parada" },
	}))

add("ROGUE_SUBTLETY", "wowforeverbuilds, Neverff (12/8/31)",
	split("Sutileza 12/8/31", "Sutileza hasta su talento final con Hemorragia; Asesinato 12 y Combate 8.",
		{ [1] = 12, [2] = 8, [3] = 31 }, { 3, 1, 2 }, {
		{ 3, 5, "Opportunity", { "Oportunidad" }, "+daño por la espalda" },
		{ 3, 2, "Camouflage", { "Camuflaje" }, "Sigilo mejor" },
		{ 3, 1, "Premeditation", { "Premeditación" }, "Puntos de combo al empezar" },
		{ 3, 1, "Hemorrhage", { "Hemorragia" }, "Tu golpe principal" },
		{ 3, 1, "Preparation", { "Preparación" }, "Reinicia tus habilidades" },
		{ 1, 5, "Malice", { "Malicia" }, "+crítico" },
		{ 1, 1, "Relentless Strikes", { "Golpes implacables" }, "Energía con los remates" },
		{ 2, 5, "Precision", { "Precisión" }, "+golpe" },
	}))

-- Sacerdote: 1 Disciplina, 2 Sagrado, 3 Sombra
add("PRIEST_SHADOW", "Mobalytics, urgametips, elitistgaming, brokenmeta, damagemeters, Conquest Capped, Leprestore (14-17 / 0-3 / 33-37)",
	split("Sombra 15/0/36", "Sombra hasta Forma de las Sombras; Disciplina por Especialización en varitas, Meditación y Agilidad mental.",
		{ [1] = 15, [2] = 0, [3] = 36 }, { 3, 1 }, {
		{ 3, 5, "Spirit Tap", { "Golpe de espíritu", "Toque espiritual" }, "Regeneración al matar" },
		{ 3, 5, "Shadow Focus", { "Foco de las Sombras", "Concentración de las Sombras" }, "+golpe con Sombra" },
		{ 3, 5, "Improved Mind Blast", { "Explosión mental mejorada" }, "Explosión mental más rápida" },
		{ 3, 1, "Mind Flay", { "Tortura mental" }, "Tu relleno" },
		{ 3, 5, "Shadow Weaving", { "Tejido de las Sombras", "Tejesombras" }, "+daño de Sombra" },
		{ 3, 5, "Darkness", { "Oscuridad" }, "+daño de Sombra" },
		{ 3, 1, "Dark Inspiration", { "Inspiración oscura" }, "Talento de la build de banda" },
		{ 3, 1, "Shadowform", { "Forma de las Sombras" }, "Imprescindible" },
		{ 3, 1, "Early Demise", { "Muerte prematura", "Fin prematuro" }, "Talento de la build de banda" },
		{ 1, 5, "Wand Specialization", { "Especialización en varitas" }, "Varita al subir de nivel" },
		{ 1, 3, "Meditation", { "Meditación" }, "Maná en combate" },
		{ 1, 5, "Mental Agility", { "Agilidad mental" }, "Hechizos instantáneos más baratos" },
		{ 1, 1, "Inner Focus", { "Foco interno", "Enfoque interior" }, "Hechizo gratis con crítico" },
	}))

add("PRIEST_DISCIPLINE", "Mobalytics, foreverspec, wowvendor (31/20/0)",
	split("Disciplina 31/20/0", "Disciplina hasta Penitencia; Sagrado por Precisión sagrada y Sanación espiritual.",
		{ [1] = 31, [2] = 20, [3] = 0 }, { 1, 2 }, {
		{ 1, 5, "Wand Specialization", { "Especialización en varitas" }, "Varita al subir de nivel" },
		{ 1, 3, "Meditation", { "Meditación" }, "Maná en combate" },
		{ 1, 5, "Mental Agility", { "Agilidad mental" }, "Hechizos instantáneos más baratos" },
		{ 1, 5, "Power in Light", { "Poder en la Luz" }, "+sanación" },
		{ 1, 2, "Soul Warding", { "Guarda de alma", "Protección de alma" }, "Escudos mejores" },
		{ 1, 1, "Power Infusion", { "Infusión de poder" }, "Celeridad para un aliado" },
		{ 1, 2, "Renewed Hope", { "Esperanza renovada" }, "Crítico con tus escudos" },
		{ 1, 3, "Divine Aegis", { "Égida divina" }, "Escudo con tus críticos" },
		{ 1, 1, "Penance", { "Penitencia" }, "Talento final" },
		{ 2, 5, "Holy Precision", { "Precisión sagrada" }, "Hechizos sagrados más baratos" },
		{ 2, 5, "Spiritual Healing", { "Sanación espiritual" }, "+sanación" },
	}))

add("PRIEST_HOLY", "Overgear, Leprestore, Icy Veins (18-19 / 32-33 / 0)",
	split("Sagrado 18/33/0", "Sagrado hasta Espíritu redentor; Disciplina por Meditación y Agilidad mental.",
		{ [1] = 18, [2] = 33, [3] = 0 }, { 2, 1 }, {
		{ 2, 5, "Holy Specialization", { "Especialización en Sagrado" }, "+crítico sagrado" },
		{ 2, 5, "Divine Fury", { "Furia divina" }, "Hechizos más rápidos" },
		{ 2, 3, "Improved Renew", { "Renovar mejorado" }, "Renovar más fuerte" },
		{ 2, 5, "Spiritual Healing", { "Sanación espiritual" }, "+sanación" },
		{ 2, 5, "Spiritual Guidance", { "Guía espiritual" }, "Espíritu como poder con hechizos" },
		{ 2, 1, "Spirit of Redemption", { "Espíritu redentor", "Espíritu de redención" }, "Última fila" },
		{ 1, 5, "Wand Specialization", { "Especialización en varitas" }, "Varita al subir de nivel" },
		{ 1, 3, "Meditation", { "Meditación" }, "Maná en combate" },
		{ 1, 5, "Mental Agility", { "Agilidad mental" }, "Hechizos instantáneos más baratos" },
		{ 1, 1, "Inner Focus", { "Foco interno", "Enfoque interior" }, "Hechizo gratis con crítico" },
	}))

-- Chamán: 1 Elemental, 2 Mejora, 3 Restauración
add("SHAMAN_ELEMENTAL", "topbuilds, Leprestore, talentsforever, wowforeverguides (31-35 / 0-7 / 13-16)",
	split("Elemental 33/4/14", "Elemental hasta su talento final; Restauración hasta Maestría de las mareas (último punto al 60).",
		{ [1] = 33, [2] = 4, [3] = 14 }, { 1, 3, 2 }, {
		{ 1, 5, "Convection", { "Convección" }, "Hechizos más baratos" },
		{ 1, 5, "Concussion", { "Conmoción" }, "+daño de tus hechizos" },
		{ 1, 3, "Elemental Alacrity", { "Presteza elemental", "Celeridad elemental" }, "Hechizos más rápidos" },
		{ 1, 5, "Call of Thunder", { "Llamada del trueno" }, "+crítico con Relámpago" },
		{ 1, 1, "Elemental Fury", { "Furia elemental" }, "Críticos más fuertes" },
		{ 1, 1, "Elemental Mastery", { "Maestría elemental" }, "Crítico garantizado" },
		{ 1, 5, "Lightning Mastery", { "Maestría con relámpagos" }, "Relámpagos más rápidos" },
		{ 3, 5, "Tidal Focus", { "Foco de las mareas", "Concentración de las mareas" }, "Sanación más barata" },
		{ 3, 5, "Tidal Mastery", { "Maestría de las mareas" }, "+crítico (último punto al 60)" },
		{ 2, 3, "Ancestral Knowledge", { "Conocimiento ancestral" }, "+maná" },
	}))

add("SHAMAN_ENHANCEMENT", "wowforeverguides, wowforevertalent, Leprestore (0/38-41/10-13)",
	split("Mejora 0/38/13", "Mejora hasta Golpe de tormenta y Ráfaga; Restauración por Guía de la naturaleza (+golpe).",
		{ [1] = 0, [2] = 38, [3] = 13 }, { 2, 3 }, {
		{ 2, 5, "Ancestral Knowledge", { "Conocimiento ancestral" }, "+maná" },
		{ 2, 5, "Thundering Strikes", { "Golpes atronadores" }, "+crítico" },
		{ 2, 5, "Flurry", { "Ráfaga", "Aluvión" }, "Celeridad tras un crítico" },
		{ 2, 3, "Elemental Weapons", { "Armas elementales" }, "Armas imbuidas más fuertes" },
		{ 2, 1, "Stormstrike", { "Golpe de tormenta" }, "Tu golpe principal" },
		{ 2, 5, "Weapon Mastery", { "Maestría con armas" }, "+daño con armas" },
		{ 2, 5, "Unleashed Rage", { "Ira desatada" }, "Poder de ataque para el grupo" },
		{ 3, 3, "Nature's Guidance", { "Guía de la naturaleza" }, "+golpe" },
		{ 3, 5, "Tidal Focus", { "Foco de las mareas", "Concentración de las mareas" }, "Sanación más barata" },
	}))

add("SHAMAN_RESTORATION", "Leprestore, talentsforever, wowforeverguides (0/8-10/41-43)",
	split("Restauración 0/9/42", "Restauración hasta Tótem de marea de maná; Mejora por Conocimiento ancestral.",
		{ [1] = 0, [2] = 9, [3] = 42 }, { 3, 2 }, {
		{ 3, 5, "Tidal Focus", { "Foco de las mareas", "Concentración de las mareas" }, "Sanación más barata" },
		{ 3, 5, "Improved Healing Wave", { "Ola de sanación mejorada" }, "Ola de sanación más rápida" },
		{ 3, 3, "Healing Way", { "Camino de sanación", "Senda de sanación" }, "+sanación de Ola" },
		{ 3, 1, "Nature's Swiftness", { "Presteza de la naturaleza" }, "Hechizo instantáneo" },
		{ 3, 5, "Tidal Mastery", { "Maestría de las mareas" }, "+crítico" },
		{ 3, 5, "Purification", { "Purificación" }, "+sanación" },
		{ 3, 1, "Mana Tide Totem", { "Tótem de marea de maná" }, "Maná para el grupo" },
		{ 2, 5, "Ancestral Knowledge", { "Conocimiento ancestral" }, "+maná" },
	}))

-- Mago: 1 Arcano, 2 Fuego, 3 Escarcha
add("MAGE_FIRE", "Mobalytics, epiccarry (16/32/3)",
	split("Fuego 16/32/3", "Fuego hasta Combustión; Arcano por maná (Concentración arcana).",
		{ [1] = 16, [2] = 32, [3] = 3 }, { 2, 1, 3 }, {
		{ 2, 5, "Improved Fireball", { "Bola de Fuego mejorada" }, "Bola de Fuego más rápida" },
		{ 2, 5, "Ignite", { "Ignición", "Prender" }, "Daño extra con críticos" },
		{ 2, 3, "Incinerate", { "Incinerar" }, "+crítico" },
		{ 2, 1, "Pyroblast", { "Piroexplosión" }, "Gran golpe" },
		{ 2, 3, "Critical Mass", { "Masa crítica" }, "+crítico de Fuego" },
		{ 2, 5, "Fire Power", { "Poder de Fuego" }, "+daño de Fuego" },
		{ 2, 1, "Combustion", { "Combustión" }, "Tu cooldown" },
		{ 1, 5, "Arcane Subtlety", { "Sutileza arcana" }, "Menos amenaza" },
		{ 1, 5, "Arcane Focus", { "Foco arcano", "Concentración arcana" }, "+golpe" },
		{ 1, 5, "Arcane Concentration", { "Concentración arcana" }, "Hechizos gratis" },
		{ 1, 3, "Arcane Meditation", { "Meditación arcana" }, "Maná en combate" },
		{ 3, 3, "Elemental Precision", { "Precisión elemental" }, "+golpe de Fuego y Escarcha" },
	}))

add("MAGE_ARCANE", "classicwowforever, epiccarry, wowforevertierlist (32-38 / 10-16 / 3)",
	split("Arcano 35/13/3", "Arcano hasta Poder arcano y Andanada de misiles; el resto en Fuego.",
		{ [1] = 35, [2] = 13, [3] = 3 }, { 1, 2, 3 }, {
		{ 1, 5, "Arcane Focus", { "Foco arcano" }, "+golpe" },
		{ 1, 5, "Arcane Concentration", { "Concentración arcana" }, "Hechizos gratis" },
		{ 1, 3, "Arcane Meditation", { "Meditación arcana" }, "Maná en combate" },
		{ 1, 1, "Presence of Mind", { "Presencia mental" }, "Hechizo instantáneo" },
		{ 1, 5, "Arcane Mind", { "Mente arcana" }, "+Intelecto" },
		{ 1, 3, "Arcane Instability", { "Inestabilidad arcana" }, "+daño y crítico" },
		{ 1, 1, "Arcane Power", { "Poder arcano" }, "Tu cooldown" },
		{ 1, 1, "Missile Barrage", { "Andanada de misiles", "Aluvión de misiles" }, "Misiles arcanos gratis" },
		{ 2, 5, "Improved Fireball", { "Bola de Fuego mejorada" }, "Bola de Fuego más rápida" },
		{ 2, 5, "Ignite", { "Ignición", "Prender" }, "Daño extra con críticos" },
		{ 3, 3, "Elemental Precision", { "Precisión elemental" }, "+golpe" },
	}))

add("MAGE_FROST", "classicwowforever, Mobalytics (subida en Escarcha), wowforever.games (18/0/33)",
	split("Escarcha 18/0/33", "Escarcha hasta Barrera de hielo y Frío invernal; Arcano por maná y golpe.",
		{ [1] = 18, [2] = 0, [3] = 33 }, { 3, 1 }, {
		{ 3, 5, "Improved Frostbolt", { "Descarga de Escarcha mejorada" }, "Descarga de Escarcha más rápida" },
		{ 3, 3, "Elemental Precision", { "Precisión elemental" }, "+golpe" },
		{ 3, 5, "Ice Shards", { "Fragmentos de hielo" }, "Críticos de Escarcha más fuertes" },
		{ 3, 3, "Frostbite", { "Congelación" }, "Congela con tus ralentizaciones" },
		{ 3, 3, "Piercing Ice", { "Hielo perforante" }, "+daño de Escarcha" },
		{ 3, 1, "Cold Snap", { "Ola de frío", "Golpe de frío" }, "Reinicia Escarcha" },
		{ 3, 3, "Shatter", { "Hacer añicos", "Destrozar" }, "Crítico contra congelados" },
		{ 3, 1, "Ice Barrier", { "Barrera de hielo" }, "Escudo" },
		{ 3, 5, "Winter's Chill", { "Frío invernal" }, "+crítico de Escarcha del grupo" },
		{ 1, 5, "Arcane Focus", { "Foco arcano" }, "+golpe" },
		{ 1, 5, "Arcane Concentration", { "Concentración arcana" }, "Hechizos gratis" },
		{ 1, 3, "Arcane Meditation", { "Meditación arcana" }, "Maná en combate" },
	}))

-- Brujo: 1 Aflicción, 2 Demonología, 3 Destrucción
add("WARLOCK_AFFLICTION", "Warcraft Tavern, wowforever.be, Neverff, Overgear, foreverspec, Method (Devastar)",
	split("Aflicción 35/11/5 (Devastar)", "Aflicción hasta Devastar con Sifón de alma; Demonología 11 y Destrucción 5.",
		{ [1] = 35, [2] = 11, [3] = 5 }, { 1, 2, 3 }, {
		{ 1, 5, "Suppression", { "Supresión" }, "+golpe (primero al subir)" },
		{ 1, 5, "Improved Corruption", { "Corrupción mejorada" }, "Corrupción instantánea" },
		{ 1, 2, "Nightfall", { "Anochecer", "Caída de la noche" }, "Descarga de las Sombras gratis" },
		{ 1, 3, "Improved Curse of Agony", { "Maldición de agonía mejorada" }, "+daño" },
		{ 1, 1, "Siphon Life", { "Succionar vida" }, "DoT extra" },
		{ 1, 5, "Shadow Mastery", { "Maestría en las Sombras" }, "+daño de Sombra" },
		{ 1, 3, "Soul Siphon", { "Sifón de alma" }, "Acompaña a Devastar" },
		{ 1, 1, "Wrack", { "Devastar" }, "Tu relleno" },
		{ 2, 5, "Demonic Embrace", { "Abrazo demoníaco" }, "+Aguante" },
		{ 2, 3, "Fel Intellect", { "Intelecto vil" }, "+maná" },
		{ 3, 5, "Improved Shadow Bolt", { "Descarga de las Sombras mejorada" }, "+daño de Sombra" },
	}))

add("WARLOCK_DEMONOLOGY", "wowvendor, timesaver/Maxroll, talentsforever (1/32/18 y 15/36/0)",
	split("Demonología 8/34/9", "Demonología hasta su talento final; Aflicción y Destrucción por daño.",
		{ [1] = 8, [2] = 34, [3] = 9 }, { 2, 1, 3 }, {
		{ 2, 5, "Demonic Embrace", { "Abrazo demoníaco" }, "+Aguante" },
		{ 2, 5, "Unholy Power", { "Poder profano" }, "+daño del demonio" },
		{ 2, 2, "Demonic Energies", { "Energías demoníacas" }, "Recursos del demonio" },
		{ 2, 3, "Fel Vitality", { "Vitalidad vil" }, "+vida del demonio" },
		{ 2, 3, "Improved Sayaad", { "Sayaad mejorada", "Súcubo mejorada" }, "Súcubo más fuerte" },
		{ 2, 1, "Soul Link", { "Vínculo de alma" }, "Reparte el daño con tu demonio" },
		{ 2, 5, "Master Demonologist", { "Maestro demonólogo" }, "Bonus según tu demonio" },
		{ 1, 5, "Suppression", { "Supresión" }, "+golpe" },
		{ 1, 5, "Improved Corruption", { "Corrupción mejorada" }, "Corrupción instantánea" },
		{ 3, 5, "Improved Shadow Bolt", { "Descarga de las Sombras mejorada" }, "+daño de Sombra" },
	}))

add("WARLOCK_DESTRUCTION", "Icy Veins, wowvendor, timesaver/Maxroll (5/11/35)",
	split("Destrucción 5/11/35", "Destrucción hasta su talento final; Demonología 11 por Sacrificio demoníaco (más daño de Fuego con la súcubo).",
		{ [1] = 5, [2] = 11, [3] = 35 }, { 3, 2, 1 }, {
		{ 3, 5, "Improved Shadow Bolt", { "Descarga de las Sombras mejorada" }, "+daño de Sombra" },
		{ 3, 5, "Bane", { "Perdición" }, "Hechizos más rápidos" },
		{ 3, 5, "Devastation", { "Devastación" }, "+crítico de Destrucción" },
		{ 3, 3, "Improved Immolate", { "Inmolar mejorado" }, "+daño de Inmolar" },
		{ 3, 1, "Ruin", { "Ruina" }, "Críticos más fuertes" },
		{ 3, 1, "Conflagrate", { "Conflagrar" }, "Gran golpe de Fuego" },
		{ 3, 5, "Emberstorm", { "Tormenta de ascuas" }, "+daño de Fuego" },
		{ 2, 1, "Demonic Sacrifice", { "Sacrificio demoníaco" }, "Más daño de Fuego (sacrificando al súcubo)" },
		{ 2, 5, "Demonic Embrace", { "Abrazo demoníaco" }, "+Aguante" },
		{ 1, 5, "Suppression", { "Supresión" }, "+golpe" },
	}))

-- Druida: 1 Equilibrio, 2 Combate feral, 3 Restauración
-- Árbol de Equilibrio rehecho el 25 nov 2026 (hotfix de Forever): Cólera mejorada pasa a ser Cólera de la luz
-- estelar (también acorta Fuego estelar), Fuego lunar mejorado pasa a Luna y estrellas (Fuego estelar sin
-- retroceso), Fuego estelar mejorado baja a 2 puntos y Furia lunar se sustituye por Estado de ensueño (parte del
-- beneficio de Estimular al lanzarlo sobre otro). La Forma de lechúcico lunar da ahora +10 % de daño Arcano y
-- de Naturaleza. Las guías aún no han publicado la build nueva: mismo reparto con los talentos nuevos.
add("DRUID_BALANCE", "Hotfix del 25 nov 2026 (Blizzard); reparto de wofwforever, topbuilds, Leprestore (36-41 / 0 / 10-15)",
	split("Equilibrio 38/0/13", "Equilibrio hasta Forma de lechúcico lunar (+10 % de daño Arcano y de Naturaleza desde el 25 nov); Restauración por Furor y maná.",
		{ [1] = 38, [2] = 0, [3] = 13 }, { 1, 3 }, {
		{ 1, 5, "Starlight Wrath", { "Cólera de la luz estelar", "Ira de luz estelar", "Cólera mejorada" }, "Cólera y Fuego estelar más rápidos" },
		{ 1, 5, "Natural Weapons", { "Armas naturales" }, "Más daño" },
		{ 1, 3, "Nature's Grace", { "Gracia de la naturaleza" }, "Hechizos más rápidos tras un crítico" },
		{ 1, 2, "Moon and Stars", { "Luna y estrellas", "Fuego lunar mejorado" }, "Fuego estelar sin retroceso al recibir daño" },
		{ 1, 2, "Improved Starfire", { "Fuego estelar mejorado" }, "Aturdimiento con Fuego estelar (ahora solo 2 puntos)" },
		{ 1, 5, "Vengeance", { "Venganza" }, "Críticos más fuertes" },
		{ 1, 1, "Moonkin Form", { "Forma de lechúcico lunar" }, "Tu forma (y más daño Arcano y de Naturaleza)" },
		{ 1, 5, "Dreamstate", { "Estado de ensueño", "Ensoñación", "Estado de sueño" }, "Maná para ti al usar Estimular en otro (sustituye a Furia lunar)" },
		{ 3, 5, "Furor", { "Furor" }, "Recursos al cambiar de forma" },
		{ 3, 5, "Improved Mark of the Wild", { "Marca de lo Salvaje mejorada" }, "Más estadísticas" },
	}))

add("DRUID_FERAL", "wofwforever, Leprestore, topbuilds (0/35-41/10-16)",
	split("Feral (gato) 0/38/13", "Combate feral hasta Corazón de lo salvaje y Líder de la manada; Restauración por Furor.",
		{ [1] = 0, [2] = 38, [3] = 13 }, { 2, 3 }, {
		{ 2, 5, "Ferocity", { "Ferocidad" }, "Habilidades más baratas" },
		{ 2, 3, "Sharpened Claws", { "Garras afiladas" }, "+crítico" },
		{ 2, 2, "Blood Frenzy", { "Frenesí de sangre" }, "Puntos de combo extra" },
		{ 2, 3, "Predatory Strikes", { "Golpes depredadores" }, "+poder de ataque" },
		{ 2, 5, "Heart of the Wild", { "Corazón de lo salvaje" }, "+Fuerza o Aguante en forma" },
		{ 2, 1, "Leader of the Pack", { "Líder de la manada" }, "+crítico para el grupo" },
		{ 2, 2, "Primal Fury", { "Furia primigenia" }, "Recursos con los críticos" },
		{ 3, 5, "Furor", { "Furor" }, "Recursos al cambiar de forma" },
		{ 3, 5, "Improved Mark of the Wild", { "Marca de lo Salvaje mejorada" }, "+estadísticas" },
	}))

add("DRUID_GUARDIAN", "wofwforever, Leprestore (0/46/5)",
	split("Oso 0/46/5", "Combate feral casi entero (Piel gruesa, Carga feral, Líder de la manada) y 5 en Restauración por Furor.",
		{ [1] = 0, [2] = 46, [3] = 5 }, { 2, 3 }, {
		{ 2, 5, "Ferocity", { "Ferocidad" }, "Habilidades más baratas" },
		{ 2, 5, "Thick Hide", { "Piel gruesa" }, "+armadura" },
		{ 2, 1, "Feral Charge", { "Carga feral" }, "Acercarte al objetivo" },
		{ 2, 3, "Feral Instinct", { "Instinto feral" }, "+amenaza" },
		{ 2, 3, "Predatory Strikes", { "Golpes depredadores" }, "+poder de ataque" },
		{ 2, 5, "Heart of the Wild", { "Corazón de lo salvaje" }, "+Aguante en forma de oso" },
		{ 2, 1, "Leader of the Pack", { "Líder de la manada" }, "+crítico para el grupo" },
		{ 2, 2, "Primal Fury", { "Furia primigenia" }, "Ira con los críticos" },
		{ 3, 5, "Furor", { "Furor" }, "Ira al cambiar de forma" },
	}))

add("DRUID_RESTORATION", "Neverff, Leprestore (11/0/40)",
	split("Restauración 11/0/40", "Restauración hasta Alivio presto; Equilibrio por Gracia de la naturaleza.",
		{ [1] = 11, [2] = 0, [3] = 40 }, { 3, 1 }, {
		{ 3, 5, "Furor", { "Furor" }, "Recursos al cambiar de forma" },
		{ 3, 5, "Improved Healing Touch", { "Toque de sanación mejorado" }, "Toque de sanación más rápido" },
		{ 3, 3, "Reflection", { "Reflexión" }, "Maná en combate" },
		{ 3, 3, "Tranquil Spirit", { "Espíritu tranquilo" }, "Sanación más barata" },
		{ 3, 3, "Improved Rejuvenation", { "Rejuvenecimiento mejorado" }, "+sanación de Rejuvenecimiento" },
		{ 3, 1, "Nature's Swiftness", { "Presteza de la naturaleza" }, "Hechizo instantáneo" },
		{ 3, 5, "Gift of Nature", { "Don de la naturaleza" }, "+sanación" },
		{ 3, 5, "Improved Regrowth", { "Recrecimiento mejorado" }, "+crítico de Recrecimiento" },
		{ 3, 1, "Swiftmend", { "Alivio presto" }, "Talento final" },
		{ 1, 5, "Starlight Wrath", { "Cólera de la luz estelar", "Ira de luz estelar", "Cólera mejorada" }, "Cólera más rápida (antes Cólera mejorada)" },
		{ 1, 3, "Nature's Grace", { "Gracia de la naturaleza" }, "Hechizos más rápidos tras un crítico" },
	}))

---------------------------------------------------------------------------
-- Nombres en español compartidos: los planes de otras versiones solo dan el nombre en inglés
-- y reutilizan los alias de aquí (más los de ns.TALENT_ES_EXTRA)
---------------------------------------------------------------------------
ns.TALENT_ES = ns.TALENT_ES or {}
for _, plans in pairs(ns.TALENT_PLANS) do
	for _, spec in pairs(plans) do
		for _, plan in pairs(spec.plans) do
			for _, e in ipairs(plan.list) do
				if e[4] and not ns.TALENT_ES[e[3]] then ns.TALENT_ES[e[3]] = e[4] end
			end
		end
	end
end

-- Constructor común para los planes de reparto de otras versiones del juego
function ns.AddTalentPlan(flavor, spec, src, title, note, points, order, keys)
	-- Los nombres en español se comparten entre versiones; el plan solo se guarda para la de este cliente
	for _, e in ipairs(keys) do
		if e[4] and not ns.TALENT_ES[e[3]] then ns.TALENT_ES[e[3]] = e[4] end
	end
	if flavor ~= ns.FLAVOR then return end
	ns.TALENT_PLANS[flavor] = ns.TALENT_PLANS[flavor] or {}
	local plan = { title = title, note = note, split = points, order = order, list = keys }
	ns.TALENT_PLANS[flavor][spec] = { src = src, fill = order[1], plans = { LEVELING = plan } }
end

---------------------------------------------------------------------------
-- (1.1.0) Fecha de cada plan (AAAA-MM-DD): el día en que se revisó por última vez su reparto y sus talentos.
-- La ventana de talentos la enseña junto a la fuente. Quien cambie un plan (también la tarea diaria) pone aquí la
-- fecha del día. Primer valor: la fecha de todos los planes de esa versión; la tabla, las que son distintas.
---------------------------------------------------------------------------
function ns.SetTalentDates(flavor, default, dates)
	local plans = ns.TALENT_PLANS and ns.TALENT_PLANS[flavor]
	if not plans then return end
	for spec, p in pairs(plans) do p.date = (dates and dates[spec]) or default end
end

ns.SetTalentDates("FOREVER", "2026-11-18", {
	WARRIOR_PROTECTION = "2026-11-22", WARRIOR_ARMS = "2026-11-22", WARRIOR_FURY = "2026-11-22",
	PALADIN_RETRIBUTION = "2026-11-22", PALADIN_PROTECTION = "2026-11-22", WARLOCK_DESTRUCTION = "2026-11-22",
	DRUID_BALANCE = "2026-11-26",
})

---------------------------------------------------------------------------
-- (1.4.0) Builds de Forever por consenso de fuentes (Data/Consensus.lua; decisión del usuario del 10 dic 2026).
-- Reparto = mediana por árbol de Method, ForeverDB, Icy Veins (cuando se puede leer) y el reparto de la build de
-- referencia de MythicSim; talentos = los que llevan las builds de nivel 60 de al menos la mitad de las fuentes, con
-- su rango más repetido, hasta la cifra de cada árbol. Se quedan los nombres en español y el motivo del plan
-- anterior cuando el talento coincide, y cada motivo dice cuántas fuentes lo llevan. El guerrero protección conserva
-- su plan de subida y el consenso va a su plan de banda.
---------------------------------------------------------------------------
do
	local C = ns.CONSENSUS
	local plans = ns.TALENT_PLANS.FOREVER
	local NAMES = { method = "Method", foreverdb = "ForeverDB.net", icyveins = "Icy Veins" }
	if C and C.talents and plans then
		for spec, c in pairs(C.talents) do
			local p = plans[spec]
			if p and c.list and #c.list > 0 then
				local key = p.plans.RAID and "RAID" or "LEVELING"
				local old = p.plans[key] or {}
				local hand = {}
				for _, e in ipairs(old.list or {}) do hand[e[3]] = e end
				local n, parts = 0, {}
				for _, src in ipairs({ "method", "foreverdb", "icyveins" }) do
					local cnt = c.sources and c.sources[src]
					if cnt then
						n = n + 1
						parts[#parts + 1] = string.format("%s (%d %s)", NAMES[src], cnt, cnt == 1 and "build" or "builds")
					end
				end
				if c.mythicsim then parts[#parts + 1] = "MythicSim (reparto de " .. c.mythicsim .. ")" end
				local list = {}
				for _, e in ipairs(c.list) do
					local h, es, seen = hand[e[3]], {}, {}
					for _, src in ipairs({ h and h[4] or ns.TALENT_ES[e[3]] or {}, e[5] or {} }) do
						for _, name in ipairs(src) do
							if not seen[name] then seen[name] = true; es[#es + 1] = name end
						end
					end
					local why = string.format("%d de %d fuentes", e[4] or 0, n)
					list[#list + 1] = { e[1], e[2], e[3], es, (h and h[5]) and (h[5] .. " · " .. why) or ("Lo llevan " .. why) }
				end
				local split = { [1] = c.split[1], [2] = c.split[2], [3] = c.split[3] }
				local nums = table.concat(c.split, "/")
				local title, hits = (old.title or "Nivel 60"):gsub("%d+/%d+/%d+", nums)
				if hits == 0 then title = title .. " · " .. nums end
				local same = old.split and old.split[1] == split[1] and old.split[2] == split[2] and old.split[3] == split[3]
				p.hand = { [key] = old } -- el plan hecho a mano (las pruebas del simulador lo usan)
				p.plans[key] = { title = title, split = split, order = c.order, list = list,
					note = same and old.note or "Reparto y talentos de nivel 60 por consenso de las fuentes de abajo." }
				p.fill = c.order[1]
				p.src = "Consenso de " .. table.concat(parts, ", ")
				p.date = C.date
				p.consensus = true
			end
		end
	end
	if C then C.talents = nil end -- ya aplicados
end
