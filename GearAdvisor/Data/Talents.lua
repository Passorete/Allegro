-- GearAdvisor - Data/Talents.lua
-- Talentos recomendados por especialización (consenso de varias guías, no de una sola web).
-- Cada plan es una lista de prioridad: el addon recorre la lista y propone el primer talento que
-- aún no tienes al rango indicado y que ya puedes coger (fila desbloqueada y requisitos cumplidos).
-- Así el orden se adapta al árbol real del juego aunque cambie una fila o un requisito.
--   { árbol, rango, nombre en inglés, { nombres en español }, motivo }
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
	{ P, 5, "Shield Specialization", { "Especialización en escudos", "Especialización con escudos" }, "+5 de ira al bloquear: tu motor de ira" },
	{ P, 3, "Improved Revenge", { "Revancha mejorada", "Venganza mejorada" }, "Revancha hace un 60 % más de daño" },
	{ P, 3, "Improved Thunder Clap", { "Atronar mejorado" }, "Atronar más barato y fuerte: amenaza en grupo" },
	{ P, 2, "Improved Bloodrage", { "Ira sangrienta mejorada" }, "Más ira al empezar el combate" },
	{ P, 1, "Vanguard", { "Vanguardia" }, "Cargar sin salir de Actitud defensiva" },
	{ P, 3, "Defiance", { "Desafío" }, "Más amenaza en Actitud defensiva" },
	{ P, 1, "Concussion Blow", { "Golpe conmocionador" }, "Aturdimiento de un objetivo" },
	{ P, 1, "Shield Slam", { "Embate con escudo", "Golpe con escudo" }, "Tu mejor golpe; escala con el Valor de bloqueo" },
	{ P, 5, "Bastion", { "Bastión" }, "+10 % de daño con escudo" },
}

-- Relleno de Protección: antes de Embate con escudo completa los puntos que faltan para llegar;
-- después va detrás de la cola de Furia o de Armas
local PROT_DEF = {
	{ P, 5, "Toughness", { "Dureza" }, "Más armadura" },
	{ P, 5, "Anticipation", { "Anticipación" }, "+20 de Defensa (el doble que en Classic)" },
	{ P, 2, "Master of Defense", { "Maestro de defensa", "Maestro de la defensa" }, "Ira al esquivar o parar con escudo" },
}

local FURY_TAIL = {
	{ F, 5, "Cruelty", { "Crueldad" }, "+5 % de crítico", after = "Shield Slam" },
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
	{ A, 5, "Deflection", { "Desviación", "Desvío" }, "+5 % de parada", after = "Shield Slam" },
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
