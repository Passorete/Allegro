-- GearAdvisor - Data/Professions.lua
-- Profesiones recomendadas según versión, clase y rol (resumen de las guías de Wowhead,
-- Icy Veins y Warcraft Tavern). Iconos y nombres se leen del juego por ID de hechizo.
local _, TS = ...; local ns = TS.GA

-- skill = ID de línea de habilidad (GetProfessionInfo), spell = hechizo de la profesión (nombre e icono)
ns.PROFESSIONS = {
	ALCHEMY = { skill = 171, spell = 2259, es = "Alquimia", en = "Alchemy" },
	BLACKSMITHING = { skill = 164, spell = 2018, es = "Herrería", en = "Blacksmithing" },
	ENCHANTING = { skill = 333, spell = 7411, es = "Encantamiento", en = "Enchanting" },
	ENGINEERING = { skill = 202, spell = 4036, es = "Ingeniería", en = "Engineering" },
	HERBALISM = { skill = 182, spell = 2366, es = "Herboristería", en = "Herbalism" },
	LEATHERWORKING = { skill = 165, spell = 2108, es = "Peletería", en = "Leatherworking" },
	MINING = { skill = 186, spell = 2575, es = "Minería", en = "Mining" },
	SKINNING = { skill = 393, spell = 8613, es = "Desuello", en = "Skinning" },
	TAILORING = { skill = 197, spell = 3908, es = "Sastrería", en = "Tailoring" },
	JEWELCRAFTING = { skill = 755, spell = 25229, es = "Joyería", en = "Jewelcrafting" },
	INSCRIPTION = { skill = 773, spell = 45357, es = "Inscripción", en = "Inscription" },
	COOKING = { skill = 185, spell = 2550, es = "Cocina", en = "Cooking", secondary = true },
	FIRSTAID = { skill = 129, spell = 3273, es = "Primeros auxilios", en = "First Aid", secondary = true },
	FISHING = { skill = 356, spell = 7620, es = "Pesca", en = "Fishing", secondary = true },
}

-- who: ALL, CLOTH (tela), PLATE (placas), LEATHER_MAIL (cuero/malla), LEVELING (subiendo de nivel)
-- Cada entrada: { profesión 1, profesión 2, who, texto es, texto en }
local CLASSIC = {
	{ "ENGINEERING", "MINING", "ALL", "La más útil en JcJ y muy buena en banda: explosivos, gafas y artilugios.",
		"Best for PvP and great in raids: explosives, goggles and gadgets." },
	{ "ALCHEMY", "HERBALISM", "ALL", "Frascos y pociones de banda casi a precio de coste.", "Raid flasks and potions almost at cost." },
	{ "TAILORING", "ENCHANTING", "CLOTH", "Túnicas BoP de sastre muy fuertes antes de banda; desencanta lo que sobra.",
		"Strong BoP tailoring robes before raiding; disenchant what you don't need." },
	{ "BLACKSMITHING", "MINING", "PLATE", "Casco BoP de herrero entre lo mejor antes de banda para guerreros y paladines.",
		"BoP blacksmith helm among the best pre-raid pieces for warriors and paladins." },
	{ "SKINNING", "MINING", "LEVELING", "Las que más oro dan mientras subes de nivel; cámbialas al llegar al máximo.",
		"Best gold while levelling; swap them at max level." },
}
local TBC = {
	{ "ENGINEERING", "MINING", "ALL", "Gafas BoP con ranura meta entre lo mejor antes de banda y la mejor utilidad en JcJ.",
		"BoP goggles with a meta socket are top pre-raid picks, plus the best PvP utility." },
	{ "TAILORING", "ENCHANTING", "CLOTH", "Conjuntos BoP de especialización de sastre y encantamientos para tus propios anillos.",
		"BoP tailoring specialization sets and enchants for your own rings." },
	{ "LEATHERWORKING", "SKINNING", "LEATHER_MAIL", "Tambores para tu grupo (solo los usan los peleteros) y piezas propias.",
		"Drums for your group (only leatherworkers can use them) and your own gear." },
	{ "ALCHEMY", "HERBALISM", "ALL", "Piedra de alquimista (pociones más fuertes) y frascos baratos.", "Alchemist's Stone (stronger potions) and cheap flasks." },
	{ "JEWELCRAFTING", "MINING", "ALL", "Gemas a precio de coste para todas tus ranuras.", "Gems at cost for all your sockets." },
	{ "SKINNING", "MINING", "LEVELING", "Las que más oro dan mientras subes de nivel.", "Best gold while levelling." },
}
-- WotLK, Cata y MoP: cada profesión de fabricación da un bono parecido; se muestra el de cada una
local PERKS = {
	JEWELCRAFTING = { "Gemas exclusivas más fuertes.", "Stronger jewelcrafter-only gems." },
	BLACKSMITHING = { "Dos ranuras extra (brazales y guantes).", "Two extra sockets (bracers and gloves)." },
	ENCHANTING = { "Encantamientos propios para tus anillos.", "Enchants for your own rings." },
	ENGINEERING = { "Accesorio de guantes y utilidades.", "Glove tinker and utilities." },
	INSCRIPTION = { "Inscripción propia de hombros.", "Own shoulder inscription." },
	LEATHERWORKING = { "Forro de brazales propio.", "Own bracer fur lining." },
	TAILORING = { "Bordado de capa propio.", "Own cloak embroidery." },
	ALCHEMY = { "Frascos más fuertes y duraderos.", "Stronger, longer flasks." },
	HERBALISM = { "Sangre de vida: sanación y celeridad.", "Lifeblood: healing and haste." },
	MINING = { "Dureza: más aguante.", "Toughness: extra stamina." },
	SKINNING = { "Maestro en anatomía: más crítico.", "Master of Anatomy: extra crit." },
}
local RETAIL = {
	ALCHEMY = { "Pociones y frascos para ti y para vender.", "Potions and phials for you and to sell." },
	BLACKSMITHING = { "Armas y placas fabricadas con adornos.", "Crafted weapons and plate with embellishments." },
	ENCHANTING = { "Encantamientos y desencantar.", "Enchants and disenchanting." },
	ENGINEERING = { "Utilidades, gafas y accesorios de banda.", "Utilities, goggles and raid gadgets." },
	INSCRIPTION = { "Runas, contratos y piezas de Inscripción.", "Runes, contracts and inscription gear." },
	JEWELCRAFTING = { "Gemas y joyas para todas las ranuras.", "Gems and jewellery for all sockets." },
	LEATHERWORKING = { "Cuero y malla fabricados, refuerzos de armadura.", "Crafted leather/mail and armor kits." },
	TAILORING = { "Tela fabricada, bolsas e hilos de hechizo.", "Crafted cloth, bags and spellthreads." },
	HERBALISM = { "Recolección: oro constante.", "Gathering: steady gold." },
	MINING = { "Recolección: oro constante.", "Gathering: steady gold." },
	SKINNING = { "Recolección: oro constante.", "Gathering: steady gold." },
}

ns.PROF_GUIDE = {
	VANILLA = { picks = CLASSIC, secondary = { "FIRSTAID", "COOKING", "FISHING" },
		secText = { "Primeros auxilios es imprescindible (vendas); Cocina para comida con estadísticas.", "First Aid is a must (bandages); Cooking for stat food." } },
	TBC = { picks = TBC, secondary = { "FIRSTAID", "COOKING", "FISHING" },
		secText = { "Vendas y comida con estadísticas para cada banda.", "Bandages and stat food for every raid." } },
	WRATH = { perks = PERKS, secondary = { "COOKING", "FIRSTAID", "FISHING" },
		tip = { "Para rendir al máximo, elige dos de fabricación: los bonos son parecidos.", "For max performance pick two crafting professions: bonuses are similar." } },
	RETAIL = { perks = RETAIL, secondary = { "COOKING", "FISHING" },
		tip = { "Las profesiones ya no dan estadísticas: elige por oro o por lo que fabriques.", "Professions no longer give stats: pick for gold or what you want to craft." } },
}
ns.PROF_GUIDE.FOREVER = ns.PROF_GUIDE.VANILLA
ns.PROF_GUIDE.CATA = ns.PROF_GUIDE.WRATH
ns.PROF_GUIDE.MISTS = ns.PROF_GUIDE.WRATH
