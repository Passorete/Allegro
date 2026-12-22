-- GearAdvisor - Data/Rotations.lua
-- Rotación de cada especialización en Forever (y Classic Era) y macros hechas a partir de ella.
-- Prioridades de las guías de Forever (Icy Veins, Mobalytics, Warcraft Tavern, wowtbc.gg, Rankedboost)
-- con los cambios de Forever: Ataque victorioso y Maestría táctica (guerrero), Golpe sagrado (paladín),
-- Peste devoradora, Penitencia y Rezo de alivio (sacerdote), Ráfaga de lava y Mareas Vivas (chamán),
-- Lanza de hielo y Explosión Arcana (mago), Mutilar (pícaro), Lacerar (druida y cazador).
--
-- Los hechizos se escriben con el nombre que da tu cliente (por su ID); si el ID no existe en tu
-- versión, se usa el nombre en español o en inglés según el idioma del juego.
-- Truco de las macros "botón principal": cada /cast que no se puede lanzar (en reutilización o sin
-- proc) se salta y se prueba el siguiente, así que la línea de arriba es la de más prioridad.
local _, TS = ...; local ns = TS.GA

local function S(id, en, es) return { id = id, en = en, es = es } end

ns.ROTATION_SPELLS = {
	WARRIOR = {
		bs = S(6673, "Battle Shout", "Grito de batalla"), charge = S(100, "Charge", "Cargar"), rend = S(772, "Rend", "Desgarrar"),
		hs = S(78, "Heroic Strike", "Golpe heroico"), tc = S(6343, "Thunder Clap", "Atronar"), op = S(7384, "Overpower", "Abrumar"),
		exe = S(5308, "Execute", "Ejecutar"), ms = S(12294, "Mortal Strike", "Golpe mortal"), bt = S(23881, "Bloodthirst", "Sed de sangre"),
		ww = S(1680, "Whirlwind", "Torbellino"), cleave = S(845, "Cleave", "Rajar"), sunder = S(7386, "Sunder Armor", "Hender armadura"),
		rev = S(6572, "Revenge", "Revancha"), sb = S(2565, "Shield Block", "Bloqueo con escudo"), sslam = S(23922, "Shield Slam", "Embate con escudo"),
		demo = S(1160, "Demoralizing Shout", "Grito desmoralizador"), br = S(2687, "Bloodrage", "Ira sangrienta"),
		reck = S(1719, "Recklessness", "Temeridad"), dw = S(12292, "Death Wish", "Deseo de muerte"),
		sweep = S(12328, "Sweeping Strikes", "Golpes de barrido"), battle = S(2457, "Battle Stance", "Actitud de batalla"),
		vr = S(34428, "Victory Rush", "Ataque victorioso"), lstand = S(12975, "Last Stand", "Último recurso"),
		swall = S(871, "Shield Wall", "Muro de escudo"), brage = S(18499, "Berserker Rage", "Ira rabiosa"),
		taunt = S(355, "Taunt", "Provocar"), defstance = S(71, "Defensive Stance", "Actitud defensiva"),
		mock = S(694, "Mocking Blow", "Golpe burlón"), cshout = S(1161, "Challenging Shout", "Grito desafiante"),
		bash = S(72, "Shield Bash", "Golpe con escudo"), pummel = S(6552, "Pummel", "Zurrar"),
		conc = S(12809, "Concussion Blow", "Golpe conmocionador"), disarm = S(676, "Disarm", "Desarmar"),
		shootbow = S(2480, "Shoot Bow", "Disparar arco"), shootgun = S(7918, "Shoot Gun", "Disparar arma de fuego"),
		shootxbow = S(7919, "Shoot Crossbow", "Disparar ballesta"), throw = S(2764, "Throw", "Lanzar"),
	},
	PALADIN = {
		sor = S(21084, "Seal of Righteousness", "Sello de rectitud"), soc = S(20375, "Seal of Command", "Sello de orden"),
		judge = S(20271, "Judgement", "Sentencia"), cons = S(26573, "Consecration", "Consagración"),
		hshield = S(20925, "Holy Shield", "Escudo sagrado"), hshock = S(20473, "Holy Shock", "Choque sagrado"),
		exo = S(879, "Exorcism", "Exorcismo"), how = S(24275, "Hammer of Wrath", "Martillo de cólera"),
		hl = S(635, "Holy Light", "Luz sagrada"), fol = S(19750, "Flash of Light", "Destello de luz"),
		df = S(20216, "Divine Favor", "Favor divino"), rf = S(25780, "Righteous Fury", "Furia recta"),
		hstrike = S(nil, "Holy Strike", "Golpe sagrado"), loh = S(633, "Lay on Hands", "Imposición de manos"),
	},
	HUNTER = {
		mark = S(1130, "Hunter's Mark", "Marca del cazador"), ss = S(1978, "Serpent Sting", "Picadura de serpiente"),
		arc = S(3044, "Arcane Shot", "Disparo arcano"), multi = S(2643, "Multi-Shot", "Disparo múltiple"),
		aimed = S(19434, "Aimed Shot", "Disparo apuntado"), auto = S(75, "Auto Shot", "Disparo automático"),
		raptor = S(2973, "Raptor Strike", "Golpe de raptor"), mong = S(1495, "Mongoose Bite", "Mordedura de mangosta"),
		wclip = S(2974, "Wing Clip", "Cortar alas"), rapid = S(3045, "Rapid Fire", "Fuego rápido"),
		bw = S(19574, "Bestial Wrath", "Cólera de las bestias"), lacer = S(nil, "Lacerate", "Lacerar"),
		counter = S(19306, "Counterattack", "Contraataque"),
	},
	ROGUE = {
		ss = S(1752, "Sinister Strike", "Golpe siniestro"), evis = S(2098, "Eviscerate", "Eviscerar"),
		snd = S(5171, "Slice and Dice", "Hacer picadillo"), bstab = S(53, "Backstab", "Puñalada"),
		cheap = S(1833, "Cheap Shot", "Golpe bajo"), amb = S(8676, "Ambush", "Emboscada"), garrote = S(703, "Garrote", "Garrote"),
		rupture = S(1943, "Rupture", "Ruptura"), ar = S(13750, "Adrenaline Rush", "Subidón de adrenalina"),
		bf = S(13877, "Blade Flurry", "Aluvión de acero"), hemo = S(16511, "Hemorrhage", "Hemorragia"),
		cb = S(14177, "Cold Blood", "Sangre fría"), mut = S(1329, "Mutilate", "Mutilar"),
	},
	PRIEST = {
		swp = S(589, "Shadow Word: Pain", "Palabra de las Sombras: dolor"), mb = S(8092, "Mind Blast", "Explosión mental"),
		mf = S(15407, "Mind Flay", "Tortura mental"), smite = S(585, "Smite", "Castigo"),
		pws = S(17, "Power Word: Shield", "Palabra de poder: escudo"), renew = S(139, "Renew", "Renovar"),
		fh = S(2061, "Flash Heal", "Sanación relámpago"), gh = S(2060, "Greater Heal", "Sanación superior"),
		hf = S(14914, "Holy Fire", "Fuego sagrado"), ifocus = S(14751, "Inner Focus", "Enfoque interno"),
		dp = S(2944, "Devouring Plague", "Peste devoradora"), swd = S(32379, "Shadow Word: Death", "Palabra de las Sombras: muerte"),
		penance = S(47540, "Penance", "Penitencia"), pom = S(33076, "Prayer of Mending", "Rezo de alivio"),
		wand = S(5019, "Shoot", "Disparar"),
	},
	SHAMAN = {
		lb = S(403, "Lightning Bolt", "Descarga de relámpagos"), cl = S(421, "Chain Lightning", "Cadena de relámpagos"),
		es = S(8042, "Earth Shock", "Choque de tierra"), fs = S(8050, "Flame Shock", "Choque de llamas"),
		sstrike = S(17364, "Stormstrike", "Ataque de tormenta"), lshield = S(324, "Lightning Shield", "Escudo de relámpagos"),
		hw = S(331, "Healing Wave", "Ola de sanación"), lhw = S(8004, "Lesser Healing Wave", "Ola de sanación inferior"),
		ch = S(1064, "Chain Heal", "Sanación en cadena"), soe = S(8075, "Strength of Earth Totem", "Tótem de Fuerza de la tierra"),
		searing = S(3599, "Searing Totem", "Tótem abrasador"), msp = S(5675, "Mana Spring Totem", "Tótem Fuente de maná"),
		em = S(16166, "Elemental Mastery", "Dominio elemental"), ns = S(16188, "Nature's Swiftness", "Presteza de la naturaleza"),
		lava = S(51505, "Lava Burst", "Ráfaga de lava"), riptide = S(61295, "Riptide", "Mareas Vivas"),
	},
	MAGE = {
		fb = S(116, "Frostbolt", "Descarga de Escarcha"), fireball = S(133, "Fireball", "Bola de Fuego"),
		fblast = S(2136, "Fire Blast", "Lanzallamas"), am = S(5143, "Arcane Missiles", "Proyectiles Arcanos"),
		ae = S(1449, "Arcane Explosion", "Deflagración Arcana"), bliz = S(10, "Blizzard", "Ventisca"),
		fstrike = S(2120, "Flamestrike", "Fogonazo"), nova = S(122, "Frost Nova", "Nova de Escarcha"),
		coc = S(120, "Cone of Cold", "Cono de frío"), scorch = S(2948, "Scorch", "Agostar"),
		pyro = S(11366, "Pyroblast", "Piroexplosión"), comb = S(11129, "Combustion", "Combustión"),
		ap = S(12042, "Arcane Power", "Poder Arcano"), pom = S(12043, "Presence of Mind", "Presencia mental"),
		ilance = S(30455, "Ice Lance", "Lanza de hielo"), ablast = S(30451, "Arcane Blast", "Explosión Arcana"),
		ibarrier = S(11426, "Ice Barrier", "Barrera de hielo"),
	},
	WARLOCK = {
		sb = S(686, "Shadow Bolt", "Descarga de las Sombras"), imm = S(348, "Immolate", "Inmolar"),
		corr = S(172, "Corruption", "Corrupción"), coa = S(980, "Curse of Agony", "Maldición de agonía"),
		coe = S(1490, "Curse of the Elements", "Maldición de los elementos"), lt = S(1454, "Life Tap", "Transfusión de vida"),
		dl = S(689, "Drain Life", "Drenar vida"), ds = S(1120, "Drain Soul", "Drenar alma"),
		sl = S(18265, "Siphon Life", "Succionar vida"), sburn = S(17877, "Shadowburn", "Quemadura de las Sombras"),
		conf = S(17962, "Conflagrate", "Conflagrar"), hell = S(1949, "Hellfire", "Fuego infernal"),
		rof = S(5740, "Rain of Fire", "Lluvia de fuego"), dc = S(6789, "Death Coil", "Espiral de la muerte"),
		searing = S(5676, "Searing Pain", "Dolor abrasador"),
	},
	DRUID = {
		wrath = S(5176, "Wrath", "Cólera"), mf = S(8921, "Moonfire", "Fuego lunar"), sf = S(2912, "Starfire", "Fuego estelar"),
		is = S(5570, "Insect Swarm", "Enjambre de insectos"), ff = S(770, "Faerie Fire", "Fuego feérico"),
		fff = S(16857, "Faerie Fire (Feral)", "Fuego feérico (feral)"), hurricane = S(16914, "Hurricane", "Huracán"),
		rejuv = S(774, "Rejuvenation", "Rejuvenecimiento"), regrowth = S(8936, "Regrowth", "Recrecimiento"),
		ht = S(5185, "Healing Touch", "Toque de sanación"), swift = S(18562, "Swiftmend", "Alivio presto"),
		ns = S(17116, "Nature's Swiftness", "Presteza de la naturaleza"), maul = S(6807, "Maul", "Magullar"),
		swipe = S(779, "Swipe", "Flagelo"), droar = S(99, "Demoralizing Roar", "Rugido desmoralizador"),
		claw = S(1082, "Claw", "Zarpa"), rake = S(1822, "Rake", "Arañazo"), rip = S(1079, "Rip", "Destripar"),
		fbite = S(22568, "Ferocious Bite", "Mordedura feroz"), shred = S(5221, "Shred", "Triturar"),
		pounce = S(9005, "Pounce", "Abalanzarse"), tf = S(5217, "Tiger's Fury", "Furia del tigre"),
		lacer = S(33745, "Lacerate", "Lacerar"), wg = S(48438, "Wild Growth", "Crecimiento salvaje"),
	},
}

-- Plantillas comunes
local TRINKETS = "\n/use 13\n/use 14"

local R = {}
ns.ROTATIONS = { FOREVER = R, VANILLA = R }

-- single / aoe: { clave del hechizo, cuándo };  tips: texto;  macros: { clave, título, para qué, cuerpo, principal }
-- En el cuerpo, {clave} se cambia por el nombre del hechizo en tu cliente.

---------------------------------------------------------------------------
-- Guerrero
---------------------------------------------------------------------------
R.WARRIOR_ARMS = {
	single = { { "vr", "tras matar (cura un 10 % en Forever)" }, { "exe", "con el enemigo por debajo del 20 %" },
		{ "op", "en cuanto se ilumine (tras una esquiva)" }, { "ms", "cada vez que esté listo" },
		{ "rend", "al empezar, si el enemigo va a durar" }, { "hs", "solo para gastar ira sobrante" } },
	aoe = { { "sweep", "antes de juntar enemigos" }, { "tc", "en Batalla, para frenarlos" }, { "cleave", "para gastar la ira" } },
	tips = "Maestría táctica guarda 10 de ira al cambiar de actitud: cambia a Batalla para Abrumar sin miedo. Grito de batalla siempre puesto.",
	macros = {
		{ "arms", "Armas: botón principal", "Una tecla para todo: Ataque victorioso, Ejecutar, Abrumar o Golpe mortal, lo primero que se pueda.",
			"#showtooltip\n/startattack\n/cast {vr}\n/cast {exe}\n/cast {op}\n/cast {ms}", "ms" },
		{ "opdance", "Abrumar con cambio de actitud", "Si no estás en Batalla, cambia; si estás, Abrumar.",
			"#showtooltip {op}\n/cast [nostance:1] {battle}; {op}", "op" },
		{ "dump", "Golpe heroico / Rajar (Mayús)", "Gasta la ira sobrante en el siguiente golpe; con Mayús, Rajar a dos enemigos.",
			"#showtooltip\n/cast [mod:shift] {cleave}; {hs}", "hs" },
	},
}
R.WARRIOR_FURY = {
	single = { { "vr", "tras matar" }, { "exe", "por debajo del 20 %" }, { "bt", "cada vez que esté listo" },
		{ "ww", "cada vez que esté listo (en Rabioso)" }, { "hs", "con más de 50 de ira" } },
	aoe = { { "ww", "cada vez que esté listo" }, { "cleave", "en lugar de Golpe heroico" }, { "demo", "si te pegan varios" } },
	tips = "Ira sangrienta al empezar el combate para tener ira. Grito de batalla siempre puesto. Deseo de muerte y Temeridad juntos con tus abalorios.",
	macros = {
		{ "fury", "Furia: botón principal", "Ataque victorioso, Ejecutar, Sed de sangre o Torbellino, lo primero que se pueda.",
			"#showtooltip\n/startattack\n/cast {vr}\n/cast {exe}\n/cast {bt}\n/cast {ww}", "bt" },
		{ "burst", "Ráfaga", "Deseo de muerte, Temeridad (en Rabioso) y los dos abalorios a la vez.",
			"#showtooltip {dw}\n/cast {dw}\n/cast [stance:3] {reck}" .. TRINKETS, "dw" },
		{ "dump", "Golpe heroico / Rajar (Mayús)", "Gasta la ira sobrante sin gastar tiempo global; con Mayús, Rajar.",
			"#showtooltip\n/cast [mod:shift] {cleave}; {hs}", "hs" },
	},
}
-- Atraer con el arma a distancia que lleves: cada /cast que no corresponde a tu arma falla y se
-- prueba el siguiente (solo se dejan los que sabes usar)
local PULL_SHOT = { "pullshot", "Atraer desde lejos", "Dispara con tu arma a distancia (arco, arma de fuego, ballesta o arrojadiza) para traer al enemigo sin cambiar de actitud.",
	"#showtooltip\n/cast {shootbow}\n/cast {shootgun}\n/cast {shootxbow}\n/cast {throw}" }

R.WARRIOR_PROTECTION = {
	single = { { "sslam", "cada vez que esté listo" }, { "rev", "siempre que se ilumine (tras bloquear, esquivar o parar)" },
		{ "sunder", "hasta 5 cargas y para mantener la amenaza" }, { "sb", "contra enemigos que pegan fuerte (activa Revancha)" },
		{ "hs", "solo con ira de sobra" } },
	aoe = { { "tc", "para frenarlos y generar amenaza" }, { "demo", "en cuanto se junten" }, { "cleave", "para gastar la ira" },
		{ "sunder", "una a cada uno (cambia de objetivo con Tab)" } },
	tips = "Empieza con Ira sangrienta y Embate con escudo. Último recurso y Muro de escudo cuando te bajen de golpe.",
	macros = {
		{ "tank", "Tanque: botón principal", "Embate con escudo si está listo; si no, Revancha; si no, Hender armadura.",
			"#showtooltip\n/startattack\n/cast {sslam}\n/cast {rev}\n/cast {sunder}", "sunder" },
		{ "sbrev", "Bloqueo con escudo + Revancha", "Mantiene el bloqueo puesto y aprovecha la Revancha que te da.",
			"#showtooltip {rev}\n/cast {sb}\n/cast {rev}", "sb" },
		{ "pull", "Inicio de pull", "Ira sangrienta y Embate con escudo para empezar con amenaza.",
			"#showtooltip {sslam}\n/cast {br}\n/startattack\n/cast {sslam}", "br" },
		{ "panic", "Emergencia", "Último recurso y Muro de escudo de una vez.",
			"#showtooltip {swall}\n/cast {lstand}\n/cast {swall}", "swall" },
		{ "taunt", "Provocar (cambia a Defensiva)", "Fuera de Defensiva, cambia de actitud; en Defensiva, provoca al enemigo bajo el ratón o a tu objetivo. Con Mayús, Grito desafiante.",
			"#showtooltip {taunt}\n/cast [mod:shift] {cshout}; [nostance:2] {defstance}; [@mouseover,harm,nodead][] {taunt}", "taunt" },
		{ "kick", "Interrumpir", "Golpe con escudo al enemigo bajo el ratón o a tu objetivo (Zurrar si estás en Rabioso).",
			"#showtooltip\n/cast [stance:3,@mouseover,harm,nodead][stance:3] {pummel}; [@mouseover,harm,nodead][] {bash}", nil },
		{ "dump", "Golpe heroico / Rajar (Mayús)", "Ira sobrante al siguiente golpe; con Mayús, Rajar a dos.",
			"#showtooltip\n/cast [mod:shift] {cleave}; {hs}", "hs" },
		PULL_SHOT,
	},
}
table.insert(R.WARRIOR_ARMS.macros, PULL_SHOT)
table.insert(R.WARRIOR_FURY.macros, PULL_SHOT)

---------------------------------------------------------------------------
-- Paladín
---------------------------------------------------------------------------
R.PALADIN_RETRIBUTION = {
	single = { { "judge", "cada vez que esté lista (y vuelve a poner el sello)" }, { "exo", "contra no-muertos y demonios" },
		{ "how", "con el enemigo por debajo del 20 %" }, { "hstrike", "cada vez que esté listo (Forever)" } },
	aoe = { { "cons", "si te sobra maná" }, { "hstrike", "sigue usándolo" } },
	tips = "Sello de orden con un arma lenta de dos manos; si no lo tienes, Sello de rectitud. Sentencia no gasta tiempo global: júzgalo y vuelve a sellar.",
	macros = {
		{ "ret", "Reprensión: botón principal", "Exorcismo, Martillo de cólera o Golpe sagrado, lo primero que se pueda.",
			"#showtooltip\n/startattack\n/cast {exo}\n/cast {how}\n/cast {hstrike}", "hstrike" },
		{ "judgeseal", "Sentencia y sello", "Juzga el sello y pone otro al momento (Sello de orden o, si no lo tienes, de rectitud).",
			"#showtooltip {judge}\n/cast {judge}\n/cast {soc}\n/cast {sor}", "judge" },
	},
}
R.PALADIN_PROTECTION = {
	single = { { "rf", "siempre puesta para tanquear" }, { "hshield", "cada vez que esté listo" },
		{ "judge", "cada vez que esté lista, y vuelve a sellar" }, { "hstrike", "para amenaza extra" } },
	aoe = { { "cons", "lo primero al juntar enemigos" }, { "hshield", "cada vez que esté listo" } },
	tips = "Furia recta siempre. El Baluarte del templario (talento de Forever) es tu botón de emergencia.",
	macros = {
		{ "tank", "Tanque: botón principal", "Sentencia (sin tiempo global) y Escudo sagrado o Golpe sagrado.",
			"#showtooltip {hshield}\n/startattack\n/cast {judge}\n/cast {hshield}\n/cast {hstrike}", "hshield" },
		{ "judgesor", "Sentencia y sello", "Juzga y vuelve a poner Sello de rectitud al momento.",
			"#showtooltip {judge}\n/cast {judge}\n/cast {sor}", "judge" },
	},
}
R.PALADIN_HOLY = {
	single = { { "fol", "para casi todo (barato)" }, { "hl", "para golpes grandes" }, { "hshock", "en emergencias" },
		{ "df", "antes de una Luz sagrada importante" } },
	aoe = { { "cons", "solo si te sobra maná" } },
	tips = "Destello de luz es tu cura eficiente; guarda Luz sagrada para cuando el tanque baja mucho. Imposición de manos para salvar a alguien.",
	macros = {
		{ "dfhl", "Favor divino + Luz sagrada", "Crítico seguro en la Luz sagrada al aliado bajo el ratón.",
			"#showtooltip {hl}\n/cast {df}\n/cast [@mouseover,help,nodead][] {hl}", "df" },
		{ "shock", "Choque sagrado al ratón", "Cura al aliado o daña al enemigo bajo el ratón.",
			"#showtooltip\n/cast [@mouseover,exists,nodead][] {hshock}", "hshock" },
	},
}

---------------------------------------------------------------------------
-- Cazador
---------------------------------------------------------------------------
local HUNTER_OPEN = { "open", "Abrir: marca, mascota y picadura", "Manda a la mascota, enciende el automático y pone Marca y luego Picadura (se reinicia al cambiar de objetivo).",
	"#showtooltip\n/petattack\n/cast !{auto}\n/castsequence reset=target {mark}, {ss}", "mark" }
local HUNTER_ARC = { "arc", "Disparo arcano sin cortar el automático", "Lanza Disparo arcano manteniendo el Disparo automático.",
	"#showtooltip {arc}\n/cast !{auto}\n/cast {arc}", "arc" }
local HUNTER_MELEE = { "melee", "Melé de emergencia", "Mordedura de mangosta si se ilumina; si no, Golpe de raptor.",
	"#showtooltip\n/startattack\n/cast {mong}\n/cast {raptor}", "raptor" }
R.HUNTER_BEASTMASTERY = {
	single = { { "mark", "al empezar" }, { "ss", "si el enemigo va a durar" }, { "arc", "cada vez que esté listo" },
		{ "multi", "cada vez que esté listo (cuidado con enemigos dormidos)" }, { "auto", "siempre activo" } },
	aoe = { { "multi", "cada vez que esté listo" } },
	tips = "Deja que la mascota coja la amenaza antes de disparar. Cólera de las bestias y Fuego rápido juntos en los jefes.",
	macros = { HUNTER_OPEN, HUNTER_ARC,
		{ "burst", "Ráfaga", "Cólera de las bestias, Fuego rápido y abalorios a la vez.", "#showtooltip {bw}\n/cast {bw}\n/cast {rapid}" .. TRINKETS, "rapid" },
		HUNTER_MELEE },
}
R.HUNTER_MARKSMANSHIP = {
	single = { { "aimed", "al empezar el combate (en Forever es básico)" }, { "mark", "al empezar" }, { "ss", "si el enemigo va a durar" },
		{ "arc", "cada vez que esté listo" }, { "multi", "cada vez que esté listo" } },
	aoe = { { "multi", "cada vez que esté listo" } },
	tips = "Abre con Disparo apuntado mientras la mascota se acerca. Fuego rápido en los jefes.",
	macros = { HUNTER_OPEN,
		{ "aimopen", "Apertura con Disparo apuntado", "Fuera de combate, Disparo apuntado; en combate, Disparo arcano.",
			"#showtooltip\n/petattack\n/cast [nocombat] {aimed}; {arc}", "aimed" },
		HUNTER_ARC, HUNTER_MELEE },
}
R.HUNTER_SURVIVAL = {
	single = { { "mark", "al empezar" }, { "ss", "si el enemigo va a durar" }, { "lacer", "en melé, para el sangrado (Forever)" },
		{ "mong", "siempre que se ilumine" }, { "raptor", "en melé, en cada golpe" }, { "arc", "a distancia" } },
	aoe = { { "multi", "cada vez que esté listo" } },
	tips = "En Forever el Supervivencia lucha cuerpo a cuerpo: Lacerar, Mordedura de mangosta y Golpe de raptor, con la mascota al lado.",
	macros = { HUNTER_OPEN,
		{ "surv", "Supervivencia: melé", "Mordedura de mangosta si se ilumina; si no, Golpe de raptor.",
			"#showtooltip\n/startattack\n/cast {mong}\n/cast {raptor}", "raptor" },
		{ "lacer", "Lacerar + raptor", "Lacerar y encola Golpe de raptor en el mismo botón.",
			"#showtooltip {lacer}\n/startattack\n/cast {raptor}\n/cast {lacer}", "lacer" },
		HUNTER_ARC },
}

---------------------------------------------------------------------------
-- Pícaro
---------------------------------------------------------------------------
R.ROGUE_COMBAT = {
	single = { { "snd", "con 1-2 puntos de combo, siempre puesto" }, { "ss", "para generar puntos" },
		{ "evis", "a 5 puntos" }, { "rupture", "en jefes, a 5 puntos" } },
	aoe = { { "bf", "con dos o más enemigos" } },
	tips = "Hacer picadillo nunca debe caerse. Aluvión de acero y Subidón de adrenalina juntos.",
	macros = {
		{ "ssbuild", "Generar puntos", "Activa el ataque y Golpe siniestro.", "#showtooltip\n/startattack\n/cast {ss}", "ss" },
		{ "burst", "Ráfaga", "Aluvión de acero, Subidón de adrenalina y abalorios.", "#showtooltip {ar}\n/cast {bf}\n/cast {ar}" .. TRINKETS, "ar" },
		{ "cbevis", "Sangre fría + Eviscerar", "Eviscerar crítico seguro.", "#showtooltip {evis}\n/cast {cb}\n/cast {evis}", "evis" },
	},
}
R.ROGUE_ASSASSINATION = {
	single = { { "snd", "con pocos puntos, siempre puesto" }, { "mut", "para generar puntos (Forever, con dagas)" },
		{ "evis", "a 4-5 puntos" }, { "cb", "antes de un Eviscerar a 5 puntos" } },
	aoe = { { "snd", "y cambia de objetivo" } },
	tips = "Con dagas, abre con Emboscada o Garrote desde sigilo. Venenos en las dos armas.",
	macros = {
		{ "mutbuild", "Generar puntos", "Desde sigilo, Emboscada; fuera, Mutilar.", "#showtooltip\n/startattack\n/cast [stealth] {amb}; {mut}", "mut" },
		{ "cbevis", "Sangre fría + Eviscerar", "Eviscerar crítico seguro.", "#showtooltip {evis}\n/cast {cb}\n/cast {evis}", "evis" },
	},
}
R.ROGUE_SUBTLETY = {
	single = { { "amb", "para abrir desde sigilo" }, { "hemo", "para generar puntos" }, { "snd", "siempre puesto" },
		{ "evis", "a 5 puntos" } },
	aoe = { { "snd", "y cambia de objetivo" } },
	tips = "Abre con Emboscada (dagas) o Golpe bajo para controlar. Hemorragia es tu generador.",
	macros = {
		{ "hemobuild", "Generar puntos", "Desde sigilo, Emboscada; fuera, Hemorragia.", "#showtooltip\n/startattack\n/cast [stealth] {amb}; {hemo}", "hemo" },
		{ "cbevis", "Sangre fría + Eviscerar", "Eviscerar crítico seguro.", "#showtooltip {evis}\n/cast {cb}\n/cast {evis}", "evis" },
	},
}

---------------------------------------------------------------------------
-- Sacerdote
---------------------------------------------------------------------------
local PRIEST_WAND = { "wand", "Varita sin cortar", "Dispara con la varita sin apagarla si ya está disparando.", "#showtooltip {wand}\n/cast !{wand}", "wand" }
R.PRIEST_SHADOW = {
	single = { { "swp", "siempre puesto" }, { "dp", "siempre puesta (Forever, desde el 20)" }, { "mb", "cada vez que esté lista" },
		{ "swd", "para rematar" }, { "mf", "de relleno" } },
	aoe = { { "swp", "a cada enemigo (macro al ratón)" } },
	tips = "Subiendo: escudo, dolor, peste y varita para ahorrar maná. Forma de las Sombras en cuanto la tengas.",
	macros = {
		{ "dots", "DoTs en una tecla", "Dolor y luego Peste devoradora; se reinicia al cambiar de objetivo.",
			"#showtooltip\n/castsequence reset=target {swp}, {dp}", "swp" },
		{ "mbmf", "Explosión o Tortura", "Explosión mental si está lista; si no, Tortura mental.", "#showtooltip\n/cast {mb}\n/cast {mf}", "mb" },
		PRIEST_WAND },
}
R.PRIEST_DISCIPLINE = {
	single = { { "pws", "antes de que peguen" }, { "penance", "cura o daño, cada vez que esté lista (Forever)" },
		{ "renew", "en el tanque" }, { "fh", "para curas rápidas" } },
	aoe = { { "pom", "en el tanque, salta solo (Forever)" } },
	tips = "Subiendo solo: escudo, Dolor, Penitencia al enemigo y varita.",
	macros = {
		{ "penance", "Penitencia al ratón", "Cura al aliado o daña al enemigo bajo el ratón.",
			"#showtooltip\n/cast [@mouseover,exists,nodead][] {penance}", "penance" },
		{ "pom", "Rezo de alivio al ratón", "Rezo de alivio al aliado bajo el ratón.", "#showtooltip\n/cast [@mouseover,help,nodead][] {pom}", "pom" },
		PRIEST_WAND },
}
R.PRIEST_HOLY = {
	single = { { "renew", "en el tanque" }, { "pom", "cada vez que esté listo (Forever)" }, { "fh", "cuando hay prisa" },
		{ "gh", "para golpes grandes" } },
	aoe = { { "pom", "cada vez que esté listo" } },
	tips = "Enfoque interno antes de una Sanación superior grande. Subiendo solo: Fuego sagrado, Castigo y varita.",
	macros = {
		{ "ifgh", "Enfoque interno + Sanación superior", "Sanación superior gratis al aliado bajo el ratón.",
			"#showtooltip {gh}\n/cast {ifocus}\n/cast [@mouseover,help,nodead][] {gh}", "gh" },
		{ "pom", "Rezo de alivio al ratón", "Rezo de alivio al aliado bajo el ratón.", "#showtooltip\n/cast [@mouseover,help,nodead][] {pom}", "pom" },
		PRIEST_WAND },
}

---------------------------------------------------------------------------
-- Chamán
---------------------------------------------------------------------------
local SHAMAN_TOTEMS = { "totems", "Tótems en una tecla", "Fuerza de la tierra, abrasador y Fuente de maná pulsando la misma tecla (se reinicia al salir de combate).",
	"#showtooltip\n/castsequence reset=combat {soe}, {searing}, {msp}", "searing" }
R.SHAMAN_ELEMENTAL = {
	single = { { "fs", "siempre puesto" }, { "lava", "cada vez que esté lista (Forever)" }, { "cl", "cada vez que esté lista" },
		{ "lb", "de relleno" }, { "es", "para interrumpir o rematar" } },
	aoe = { { "cl", "cada vez que esté lista" } },
	tips = "Choque de llamas antes de Ráfaga de lava. Dominio elemental con Ráfaga de lava o Cadena de relámpagos.",
	macros = {
		{ "ele", "Elemental: botón principal", "Ráfaga de lava si está lista; si no, Descarga de relámpagos.", "#showtooltip\n/cast {lava}\n/cast {lb}", "lb" },
		{ "emlava", "Dominio elemental + Ráfaga de lava", "Crítico seguro.", "#showtooltip {lava}\n/cast {em}\n/cast {lava}", "em" },
		SHAMAN_TOTEMS },
}
R.SHAMAN_ENHANCEMENT = {
	single = { { "sstrike", "cada vez que esté listo" }, { "fs", "si el enemigo va a durar" }, { "es", "cada vez que esté listo" },
		{ "lshield", "siempre puesto" } },
	aoe = { { "fs", "a varios" } },
	tips = "Arma Viento Furioso en la mano principal y tótem de Fuerza de la tierra.",
	macros = {
		{ "enh", "Mejora: botón principal", "Ataque de tormenta si está listo; si no, Choque de tierra.",
			"#showtooltip\n/startattack\n/cast {sstrike}\n/cast {es}", "sstrike" },
		SHAMAN_TOTEMS },
}
R.SHAMAN_RESTORATION = {
	single = { { "riptide", "en el tanque, cada vez que esté lista (Forever)" }, { "lhw", "para curas rápidas" },
		{ "hw", "para curas grandes" } },
	aoe = { { "ch", "cuando varios están heridos" } },
	tips = "Presteza de la naturaleza + Ola de sanación para salvar a alguien. Tótem Fuente de maná siempre.",
	macros = {
		{ "riptide", "Mareas Vivas al ratón", "Mareas Vivas al aliado bajo el ratón.", "#showtooltip\n/cast [@mouseover,help,nodead][] {riptide}", "riptide" },
		{ "nshw", "Presteza + Ola de sanación", "Ola de sanación instantánea al aliado bajo el ratón.",
			"#showtooltip {hw}\n/cast {ns}\n/cast [@mouseover,help,nodead][] {hw}", "ns" },
		SHAMAN_TOTEMS },
}

---------------------------------------------------------------------------
-- Mago
---------------------------------------------------------------------------
local MAGE_BLIZZ = { "bliz", "Ventisca en el ratón", "Ventisca donde apuntas con el ratón, sin tener que clicar el suelo.", "#showtooltip\n/cast [@cursor] {bliz}", "bliz" }
R.MAGE_FROST = {
	single = { { "fb", "de relleno" }, { "nova", "si se acercan" }, { "ilance", "con el enemigo congelado (Forever)" },
		{ "coc", "si están cerca" } },
	aoe = { { "bliz", "con enemigos juntos" }, { "nova", "para pararlos y alejarte" }, { "ae", "si están pegados a ti" } },
	tips = "Barrera de hielo antes del pull. Subiendo: junta enemigos, Nova, aléjate y Ventisca.",
	macros = {
		{ "shatter", "Nova y Lanza de hielo", "Nova de Escarcha y después dos Lanzas de hielo (se reinicia a los 8 s).",
			"#showtooltip\n/castsequence reset=8 {nova}, {ilance}, {ilance}", "nova" },
		MAGE_BLIZZ },
}
R.MAGE_FIRE = {
	single = { { "pyro", "para abrir, fuera de combate" }, { "fblast", "cada vez que esté listo" }, { "fireball", "de relleno" },
		{ "scorch", "en grupo, para acumular vulnerabilidad al fuego" } },
	aoe = { { "fstrike", "con enemigos juntos" }, { "ae", "si están pegados a ti" } },
	tips = "Combustión en los jefes. Lanzallamas como remate en movimiento.",
	macros = {
		{ "fire", "Fuego: botón principal", "Fuera de combate, Piroexplosión; en combate, Lanzallamas si está listo o Bola de Fuego.",
			"#showtooltip\n/cast [nocombat] {pyro}\n/cast {fblast}\n/cast {fireball}", "fireball" },
		{ "fstrike", "Fogonazo en el ratón", "Fogonazo donde apuntas con el ratón.", "#showtooltip\n/cast [@cursor] {fstrike}", "fstrike" },
	},
}
R.MAGE_ARCANE = {
	single = { { "ablast", "de relleno (Forever)" }, { "am", "cuando tengas que moverte o gastar acumulaciones" },
		{ "pom", "con Piroexplosión o Explosión Arcana" } },
	aoe = { { "ae", "pegado a los enemigos" }, { "bliz", "a distancia" } },
	tips = "Poder Arcano y Presencia mental juntos en los jefes; vigila el maná.",
	macros = {
		{ "burst", "Ráfaga arcana", "Presencia mental, Poder Arcano y abalorios a la vez.", "#showtooltip {ap}\n/cast {pom}\n/cast {ap}" .. TRINKETS, "ap" },
		MAGE_BLIZZ },
}

---------------------------------------------------------------------------
-- Brujo
---------------------------------------------------------------------------
local LOCK_DOTS = { "dots", "DoTs en una tecla", "Corrupción y Agonía seguidas; se reinicia al cambiar de objetivo.",
	"#showtooltip\n/petattack\n/castsequence reset=target {corr}, {coa}", "corr" }
R.WARLOCK_AFFLICTION = {
	single = { { "corr", "siempre puesta" }, { "coa", "siempre puesta" }, { "sl", "si lo tienes" },
		{ "dl", "de relleno subiendo" }, { "sb", "de relleno en grupo" }, { "lt", "cuando falte maná" } },
	aoe = { { "corr", "a cada uno (macro al ratón)" }, { "hell", "si te los quita el tanque" } },
	tips = "Subiendo: DoTs, Drenar vida y Transfusión de vida para casi no parar. Drenar alma al final para fragmentos.",
	macros = { LOCK_DOTS,
		{ "drain", "Drenar vida o alma", "Con Mayús, Drenar alma (fragmento); si no, Drenar vida.", "#showtooltip\n/cast [mod:shift] {ds}; {dl}", "dl" },
	},
}
R.WARLOCK_DEMONOLOGY = {
	single = { { "corr", "siempre puesta" }, { "coa", "siempre puesta" }, { "sb", "de relleno" }, { "lt", "cuando falte maná" } },
	aoe = { { "rof", "a distancia" }, { "hell", "con el abisario tanqueando" } },
	tips = "Tu demonio hace el trabajo: abisario para subir, súcubo o guardia vil en grupo.",
	macros = { LOCK_DOTS,
		{ "sbpet", "Mascota + Descarga", "Manda atacar a tu demonio y lanza Descarga de las Sombras.", "#showtooltip {sb}\n/petattack\n/cast {sb}", "sb" },
	},
}
R.WARLOCK_DESTRUCTION = {
	single = { { "imm", "siempre puesto" }, { "conf", "cada vez que esté listo" }, { "sb", "de relleno" },
		{ "sburn", "para rematar" } },
	aoe = { { "rof", "a distancia" }, { "hell", "si están pegados a ti" } },
	tips = "Maldición de los elementos en grupo. Inmolar antes de Conflagrar.",
	macros = {
		{ "destro", "Destrucción: botón principal", "Conflagrar si se puede; si no, Descarga de las Sombras.", "#showtooltip\n/petattack\n/cast {conf}\n/cast {sb}", "sb" },
		{ "immcoe", "Inmolar y maldición", "Inmolar y Maldición de los elementos seguidas por objetivo.",
			"#showtooltip\n/castsequence reset=target {imm}, {coe}", "imm" },
	},
}

---------------------------------------------------------------------------
-- Druida
---------------------------------------------------------------------------
R.DRUID_FERAL = {
	single = { { "rake", "al empezar" }, { "shred", "de espaldas al enemigo; si no, Zarpa" }, { "rip", "a 5 puntos si va a durar" },
		{ "fbite", "a 5 puntos para rematar" }, { "tf", "antes de pegar" } },
	aoe = { { "swipe", "en forma de oso" }, { "lacer", "en oso, hasta 5 cargas (Forever)" }, { "droar", "en oso, a todos" } },
	tips = "Felino para subir y hacer daño; oso para tanquear: Lacerar, Magullar y Flagelo. Fuego feérico (feral) siempre puesto.",
	macros = {
		{ "cat", "Felino: abrir y generar", "En sigilo, Abalanzarse; si no, Zarpa.", "#showtooltip\n/startattack\n/cast [stealth] {pounce}; {claw}", "claw" },
		{ "bear", "Oso: Magullar / Flagelo (Mayús)", "Magullar en el siguiente golpe; con Mayús, Flagelo a todos.",
			"#showtooltip\n/startattack\n/cast [mod:shift] {swipe}; {maul}", "maul" },
		{ "lacer", "Oso: Lacerar + Magullar", "Lacerar y encola Magullar.", "#showtooltip {lacer}\n/startattack\n/cast {maul}\n/cast {lacer}", "lacer" },
	},
}
R.DRUID_BALANCE = {
	single = { { "mf", "siempre puesto" }, { "is", "siempre puesto" }, { "sf", "de relleno" }, { "wrath", "de relleno subiendo" } },
	aoe = { { "hurricane", "con enemigos juntos" } },
	tips = "Fuego feérico en jefes. Forma de lechúcico lunar en cuanto la tengas.",
	macros = {
		{ "dots", "DoTs en una tecla", "Fuego lunar y Enjambre de insectos seguidos; se reinicia al cambiar de objetivo.",
			"#showtooltip\n/castsequence reset=target {mf}, {is}", "mf" },
	},
}
R.DRUID_RESTORATION = {
	single = { { "rejuv", "en el tanque" }, { "regrowth", "para curas rápidas" }, { "swift", "en emergencias" },
		{ "ht", "para golpes grandes" } },
	aoe = { { "wg", "cuando varios están heridos (Forever)" } },
	tips = "Presteza de la naturaleza + Toque de sanación para salvar a alguien.",
	macros = {
		{ "swift", "Alivio presto al ratón", "Alivio presto al aliado bajo el ratón.", "#showtooltip\n/cast [@mouseover,help,nodead][] {swift}", "swift" },
		{ "nsht", "Presteza + Toque de sanación", "Toque de sanación instantáneo al aliado bajo el ratón.",
			"#showtooltip {ht}\n/cast {ns}\n/cast [@mouseover,help,nodead][] {ht}", "ns" },
	},
}

-- 2.0.0: con Allegro en inglés, los textos de los datos de GearAdvisor (cuándo usar cada paso, consejos y macros
-- de la rotación; títulos, notas, fuentes y motivos de los planes de talentos; notas de pesos, topes, niveles de
-- objeto y raciales) se traducen una vez al cargar con Locales/GearAdvisorData_en.lua. Los nombres de hechizos y
-- talentos no se tocan (van en los dos idiomas o los da el juego). Algunos textos se montan al cargar (consenso de
-- fuentes, «Reprensión 12/8/31»...): se traducen por trozos.
local HEADS = {
	["Aflicción"] = "Affliction", ["Arcano"] = "Arcane", ["Armas"] = "Arms", ["Asesinato"] = "Assassination",
	["Bestias"] = "Beast Mastery", ["Combate"] = "Combat", ["Demonología"] = "Demonology", ["Destrucción"] = "Destruction",
	["Disciplina"] = "Discipline", ["Elemental"] = "Elemental", ["Equilibrio"] = "Balance", ["Escarcha"] = "Frost",
	["Feral (gato)"] = "Feral (cat)", ["Fuego"] = "Fire", ["Furia"] = "Fury", ["Mejora"] = "Enhancement", ["Oso"] = "Bear",
	["Protección"] = "Protection", ["Puntería"] = "Marksmanship", ["Reprensión"] = "Retribution",
	["Restauración"] = "Restoration", ["Sagrado"] = "Holy", ["Sombra"] = "Shadow", ["Supervivencia"] = "Survival",
	["Sutileza"] = "Subtlety", ["Sangre"] = "Blood", ["Profano"] = "Unholy", ["Guardián"] = "Guardian",
	["Viajero del viento"] = "Windwalker", ["Tejedor de niebla"] = "Mistweaver", ["Maestro cervecero"] = "Brewmaster",
	["Feral"] = "Feral", ["banda"] = "raid", ["Nivel 60"] = "Level 60", ["Banda (nivel 60)"] = "Raid (level 60)",
	["Árbol de héroe"] = "Hero tree", ["(Devastar)"] = "(Wrack)", ["(SM/Ruina)"] = "(SM/Ruin)", ["(SD/Ruina)"] = "(SD/Ruin)",
}
local PREFIXES = { { "Notas de las guías: ", "Guide notes: " }, { "Según las guías: ", "According to the guides: " } }
local SUFFIXES = { { " Los 10 puntos fuera del árbol principal son orientativos.", " The 10 points outside the main tree are a guideline." } }
local function piece(s)
	local en = TS.EN[s] or HEADS[s]
	if en then return en end
	local head, nums, tail = s:match("^(.-) (%d+/%d+/%d+)(.*)$")
	head = head and (TS.EN[head] or HEADS[head])
	if head then
		tail = tail:gsub("^%s+", "")
		return head .. " " .. nums .. (tail ~= "" and (" " .. (piece(tail) or tail)) or "")
	end
	local a, b = s:match("^Lo llevan (%d+) de (%d+) fuentes$")
	if a then return "Taken by " .. a .. " of " .. b .. " sources" end
	a, b = s:match("^(%d+) de (%d+) fuentes$")
	if a then return a .. " of " .. b .. " sources" end
	local rest = s:match("^Consenso de (.*)$")
	if rest then return "Consensus of " .. (rest:gsub("%(reparto de (.-)%)", "(%1 split)")) end
	rest = s:match("^Consenso con (.*)$")
	if rest then return "Consensus with " .. rest end
	rest = s:match("^Pesos de daño: (.*)$")
	if rest then return "Damage weights: " .. rest end
	-- "Method 12.1.7 (dic 2026); antes Wowhead"
	local src, year, before = s:match("^(Method [%d%.]+) %(dic (%d+)%)(.*)$")
	if src then return src .. " (Dec " .. year .. ")" .. before:gsub("^; antes ", "; before that ") end
	return nil
end
local function tr(s)
	if type(s) ~= "string" or TS.lang ~= "en" then return s end
	local en = piece(s)
	if en then return en end
	for _, p in ipairs(PREFIXES) do
		if s:sub(1, #p[1]) == p[1] then return p[2] .. tr(s:sub(#p[1] + 1)) end
	end
	for _, p in ipairs(SUFFIXES) do
		if #s > #p[1] and s:sub(-#p[1]) == p[1] then return tr(s:sub(1, -#p[1] - 1)) .. p[2] end
	end
	if s:find(" · ", 1, true) then
		local out = {}
		for part in (s .. " · "):gmatch("(.-) · ") do out[#out + 1] = tr(part) end
		return table.concat(out, " · ")
	end
	return TS.TData(s)
end
ns.TrData = tr

TS:Listen("SUITE_LOADED", function()
	if TS.lang ~= "en" then return end
	TS.TranslateFields(ns.ROTATIONS, { tips = true, [2] = true, [3] = true }, tr)
	for _, specs in pairs(ns.TALENT_PLANS or {}) do
		for _, sp in pairs(specs) do
			if type(sp) == "table" then
				sp.src = tr(sp.src)
				for _, group in ipairs({ sp.plans or {}, sp.hand or {} }) do
					for _, plan in pairs(group) do
						plan.title, plan.note = tr(plan.title), tr(plan.note)
						for _, e in ipairs(plan.list or {}) do if type(e[5]) == "string" then e[5] = tr(e[5]) end end
						for _, e in pairs(plan.tiers or {}) do
							if type(e) == "table" and type(e[3]) == "string" then e[3] = tr(e[3]) end
						end
					end
				end
			end
		end
	end
	for _, specs in pairs(ns.SPEC_NOTES or {}) do
		for _, n in pairs(specs) do
			if type(n) == "table" then n.src, n.note = tr(n.src), tr(n.note) end
		end
	end
	TS.TranslateFields(ns.CAPS, { note = true }, tr)
	TS.TranslateFields(ns.ILVL, { note = true, [2] = true }, tr)
	TS.TranslateFields(ns.RACIALS, { text = true }, tr)
	for _, t in pairs(ns.BEST_RACE or {}) do
		for k, v in pairs(t) do t[k] = tr(v) end
	end
end, "GA")
