-- GearAdvisor - Data/Macros.lua
-- Guía de macros por clase. Los hechizos se indican por ID: el addon escribe la macro con el
-- nombre que da el propio cliente (C_Spell.GetSpellName), así sale en tu idioma y en tu versión.
-- Una macro solo se muestra si todos sus hechizos existen en esta versión del juego.
-- Campos: { clave, { hechizos }, cuerpo (%1, %2... = hechizos), título es, descripción es,
--           título en, descripción en, solo = versiones (opcional) }
local _, TS = ...; local ns = TS.GA

local MO_HARM = "#showtooltip\n/cast [@mouseover,harm,nodead][] %1"
local MO_HELP = "#showtooltip\n/cast [@mouseover,help,nodead][] %1"
local MO_DEAD = "#showtooltip\n/cast [@mouseover,help,dead][] %1"
local CLASSIC_ERA = { VANILLA = true, FOREVER = true, TBC = true, WRATH = true }
local OLD_STANCES = { VANILLA = true, FOREVER = true, TBC = true, WRATH = true, CATA = true }

ns.MACROS = {
	WARRIOR = {
		{ "charge", { 100, 20252, 2457 }, "#showtooltip\n/cast [stance:1] %1; [stance:3] %2; %3",
			"Carga inteligente", "Carga en Batalla, Interceptar en Rabioso; si no, cambia a Batalla.",
			"Smart charge", "Charge in Battle, Intercept in Berserker; otherwise switch to Battle.", OLD_STANCES },
		{ "kick", { 6552, 72 }, "#showtooltip\n/cast [stance:3,@mouseover,harm,nodead][stance:3] %1; [@mouseover,harm,nodead][] %2",
			"Interrumpir", "Zurrar en Rabioso y Golpe con escudo en las demás actitudes (ratón o objetivo).",
			"Interrupt", "Pummel in Berserker, Shield Bash otherwise (mouseover or target).", CLASSIC_ERA },
		{ "pummel", { 6552 }, MO_HARM, "Interrumpir", "Zurrar al objetivo bajo el ratón.", "Interrupt", "Pummel your mouseover target.",
			{ CATA = true, MISTS = true, RETAIL = true } },
		{ "taunt", { 355 }, MO_HARM, "Provocar", "Provoca al enemigo bajo el ratón sin cambiar de objetivo.",
			"Taunt", "Taunt your mouseover enemy without retargeting." },
		{ "hs", { 78 }, "#showtooltip\n/startattack\n/cast %1", "Ataque + golpe", "Inicia el ataque automático y encola el golpe.",
			"Attack + strike", "Starts auto-attack and queues the strike.", CLASSIC_ERA },
	},
	PALADIN = {
		{ "fol", { 19750 }, MO_HELP, "Sanar al ratón", "Destello de luz al aliado bajo el ratón (o a tu objetivo).",
			"Mouseover heal", "Flash heal your mouseover ally (or target)." },
		{ "wog", { 85673 }, MO_HELP, "Palabra al ratón", "Palabra de gloria al aliado bajo el ratón.",
			"Mouseover Word", "Word of Glory on your mouseover ally." },
		{ "hoj", { 853 }, MO_HARM, "Aturdir al ratón", "Martillo de justicia al enemigo bajo el ratón.",
			"Mouseover stun", "Hammer of Justice on your mouseover enemy." },
		{ "rebuke", { 96231 }, MO_HARM, "Interrumpir", "Reprender al enemigo bajo el ratón.", "Interrupt", "Rebuke your mouseover enemy." },
		{ "freedom", { 1044 }, MO_HELP, "Libertad al ratón", "Bendición de libertad al aliado bajo el ratón.",
			"Mouseover freedom", "Blessing of Freedom on your mouseover ally." },
	},
	HUNTER = {
		{ "petattack", { 1130 }, "#showtooltip\n/cast %1\n/petattack", "Marcar y atacar", "Marca al objetivo y manda atacar a tu mascota.",
			"Mark and attack", "Marks the target and sends your pet in.", { VANILLA = true, FOREVER = true, TBC = true, WRATH = true, CATA = true, MISTS = true } },
		{ "petattack2", { 257284 }, "#showtooltip\n/cast %1\n/petattack", "Marcar y atacar", "Marca al objetivo y manda atacar a tu mascota.",
			"Mark and attack", "Marks the target and sends your pet in.", { RETAIL = true } },
		{ "md", { 34477 }, "#showtooltip\n/cast [@focus,help,nodead][@pet,exists,nodead][] %1", "Redirección",
			"Redirige la amenaza al foco (tanque) o, si no hay, a tu mascota.", "Misdirection", "Misdirects to your focus (tank) or your pet." },
		{ "counter", { 147362 }, MO_HARM, "Interrumpir", "Disparo de contraataque al enemigo bajo el ratón.", "Interrupt", "Counter Shot your mouseover enemy." },
		{ "conc", { 5116 }, MO_HARM, "Frenar al ratón", "Disparo de conmoción al enemigo bajo el ratón.", "Mouseover slow", "Concussive Shot on your mouseover enemy." },
	},
	ROGUE = {
		{ "opener", { 1833, 1752 }, "#showtooltip\n/cast [stealth] %1; %2", "Apertura", "En sigilo abre con Golpe bajo; fuera, Golpe siniestro.",
			"Opener", "Cheap Shot from stealth, Sinister Strike otherwise.", OLD_STANCES },
		{ "kick", { 1766 }, MO_HARM, "Interrumpir", "Patada al enemigo bajo el ratón.", "Interrupt", "Kick your mouseover enemy." },
		{ "sap", { 6770 }, MO_HARM, "Aturdir al ratón", "Porrazo al enemigo bajo el ratón sin perder tu objetivo.", "Mouseover sap", "Sap your mouseover enemy, keep your target." },
		{ "tricks", { 57934 }, "#showtooltip\n/cast [@mouseover,help,nodead][@focus,help,nodead][] %1", "Secretos del oficio",
			"Al aliado bajo el ratón o a tu foco (tanque).", "Tricks of the Trade", "On your mouseover ally or your focus (tank)." },
	},
	PRIEST = {
		{ "flash", { 2061 }, MO_HELP, "Sanar al ratón", "Sanación relámpago al aliado bajo el ratón.", "Mouseover heal", "Flash Heal your mouseover ally." },
		{ "shield", { 17 }, MO_HELP, "Escudo al ratón", "Palabra de poder: escudo al aliado bajo el ratón.", "Mouseover shield", "Power Word: Shield on your mouseover ally." },
		{ "renew", { 139 }, MO_HELP, "Renovar al ratón", "Renovar al aliado bajo el ratón.", "Mouseover renew", "Renew on your mouseover ally." },
		{ "dispel", { 527 }, "#showtooltip\n/cast [@mouseover,exists,nodead][] %1", "Disipar al ratón", "Disipa al aliado (o enemigo) bajo el ratón.",
			"Mouseover dispel", "Dispel your mouseover unit." },
		{ "swp", { 589 }, MO_HARM, "Dolor al ratón", "Palabra de las Sombras: dolor al enemigo bajo el ratón.", "Mouseover DoT", "Shadow Word: Pain on your mouseover enemy." },
	},
	SHAMAN = {
		{ "shock", { 8042 }, MO_HARM, "Interrumpir", "Choque de tierra al enemigo bajo el ratón (interrumpe).", "Interrupt", "Earth Shock your mouseover enemy (interrupts).",
			{ VANILLA = true, FOREVER = true, TBC = true } },
		{ "shear", { 57994 }, MO_HARM, "Interrumpir", "Corte de viento al enemigo bajo el ratón.", "Interrupt", "Wind Shear your mouseover enemy." },
		{ "heal", { 8004 }, MO_HELP, "Sanar al ratón", "Sanación rápida al aliado bajo el ratón.", "Mouseover heal", "Quick heal on your mouseover ally." },
		{ "chain", { 1064 }, MO_HELP, "Cadena al ratón", "Sanación en cadena empezando por el aliado bajo el ratón.", "Mouseover Chain Heal", "Chain Heal starting on your mouseover ally." },
		{ "purge", { 370 }, MO_HARM, "Purgar al ratón", "Purgar al enemigo bajo el ratón.", "Mouseover purge", "Purge your mouseover enemy." },
	},
	MAGE = {
		{ "poly", { 118 }, MO_HARM, "Oveja al ratón", "Polimorfia al enemigo bajo el ratón sin perder tu objetivo.", "Mouseover sheep", "Polymorph your mouseover enemy, keep your target." },
		{ "cs", { 2139 }, MO_HARM, "Interrumpir", "Contrahechizo al enemigo bajo el ratón.", "Interrupt", "Counterspell your mouseover enemy." },
		{ "block", { 45438 }, "#showtooltip\n/cancelaura %1\n/cast %1", "Bloque de hielo", "Púlsalo otra vez para salir antes del bloque.",
			"Ice Block", "Press again to leave the block early." },
		{ "decurse", { 475 }, MO_HELP, "Maldiciones al ratón", "Quita maldiciones al aliado bajo el ratón.", "Mouseover decurse", "Remove curses from your mouseover ally." },
	},
	WARLOCK = {
		{ "attack", { 686 }, "#showtooltip\n/petattack\n/cast %1", "Mascota + ataque", "Manda atacar a tu demonio y lanza el hechizo.",
			"Pet + attack", "Sends your demon in and casts." },
		{ "corr", { 172 }, MO_HARM, "Corrupción al ratón", "Corrupción al enemigo bajo el ratón (aplica a varios sin cambiar de objetivo).",
			"Mouseover Corruption", "Corruption on your mouseover enemy (multi-DoT without retargeting)." },
		{ "agony", { 980 }, MO_HARM, "Agonía al ratón", "Agonía al enemigo bajo el ratón.", "Mouseover Agony", "Agony on your mouseover enemy." },
		{ "fear", { 5782 }, MO_HARM, "Miedo al ratón", "Miedo al enemigo bajo el ratón.", "Mouseover fear", "Fear your mouseover enemy." },
		{ "banish", { 710 }, MO_HARM, "Desterrar al ratón", "Desterrar al enemigo bajo el ratón.", "Mouseover banish", "Banish your mouseover enemy." },
	},
	DRUID = {
		{ "rejuv", { 774 }, MO_HELP, "Rejuvenecer al ratón", "Rejuvenecimiento al aliado bajo el ratón.", "Mouseover Rejuvenation", "Rejuvenation on your mouseover ally." },
		{ "regrowth", { 8936 }, MO_HELP, "Recrecimiento al ratón", "Recrecimiento al aliado bajo el ratón.", "Mouseover Regrowth", "Regrowth on your mouseover ally." },
		{ "innervate", { 29166 }, MO_HELP, "Estimular", "Estimular al aliado bajo el ratón (o a ti si no hay).", "Innervate", "Innervate your mouseover ally (or yourself)." },
		{ "rebirth", { 20484 }, MO_DEAD, "Resurrección en combate", "Renacer al aliado muerto bajo el ratón.", "Battle res", "Rebirth your dead mouseover ally." },
		{ "roots", { 339 }, MO_HARM, "Raíces al ratón", "Raíces enredadoras al enemigo bajo el ratón.", "Mouseover roots", "Entangling Roots on your mouseover enemy." },
	},
	DEATHKNIGHT = {
		{ "freeze", { 47528 }, MO_HARM, "Interrumpir", "Helada mental al enemigo bajo el ratón.", "Interrupt", "Mind Freeze your mouseover enemy." },
		{ "grip", { 49576 }, MO_HARM, "Atracción al ratón", "Atracción letal al enemigo bajo el ratón.", "Mouseover grip", "Death Grip your mouseover enemy." },
		{ "raise", { 61999 }, MO_DEAD, "Resurrección en combate", "Reanimar aliado al aliado muerto bajo el ratón.", "Battle res", "Raise Ally on your dead mouseover ally." },
	},
	MONK = {
		{ "spear", { 116705 }, MO_HARM, "Interrumpir", "Golpe de mano de lanza al enemigo bajo el ratón.", "Interrupt", "Spear Hand Strike your mouseover enemy." },
		{ "para", { 115078 }, MO_HARM, "Parálisis al ratón", "Parálisis al enemigo bajo el ratón.", "Mouseover Paralysis", "Paralysis on your mouseover enemy." },
		{ "vivify", { 116670 }, MO_HELP, "Sanar al ratón", "Vivificar al aliado bajo el ratón.", "Mouseover heal", "Vivify your mouseover ally." },
	},
	DEMONHUNTER = {
		{ "disrupt", { 183752 }, MO_HARM, "Interrumpir", "Interrumpir al enemigo bajo el ratón.", "Interrupt", "Disrupt your mouseover enemy." },
		{ "imprison", { 217832 }, MO_HARM, "Encarcelar al ratón", "Encarcelar al enemigo bajo el ratón.", "Mouseover Imprison", "Imprison your mouseover enemy." },
	},
	EVOKER = {
		{ "quell", { 351338 }, MO_HARM, "Interrumpir", "Sofocar al enemigo bajo el ratón.", "Interrupt", "Quell your mouseover enemy." },
		{ "flame", { 361469 }, "#showtooltip\n/cast [@mouseover,exists,nodead][] %1", "Llama al ratón", "Llama viva al aliado (sana) o enemigo (daña) bajo el ratón.",
			"Mouseover flame", "Living Flame on your mouseover unit (heals allies, hits enemies)." },
	},
}
