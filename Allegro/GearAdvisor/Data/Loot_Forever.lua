-- GearAdvisor - Data/Loot_Forever.lua
-- Jefes y botín de las mazmorras nuevas de WoW Forever (no existen en Classic Era).
-- Fuente: ForeverDB (foreverdb.net), lo que sus usuarios vieron despojar en el juego (noviembre de 2026).
-- La probabilidad (%) solo figura donde ForeverDB da el reparto por jefe; sin ella el addon reparte a partes
-- iguales. Estos jefes aún no tienen ID de PNJ conocido (0): el botín se muestra, pero el addon no
-- aprende de sus muertes. Los nombres, iconos y estadísticas de los objetos se leen del propio juego.
-- Formato: { nombre, áreaID, instanciaID, tipo, nivel mín., nivel máx., { { jefe, npcID, "objeto:probabilidad% ..." }, ... } }
local _, TS = ...; local ns = TS.GA
if not ns.RegisterLootSet then return end
ns.RegisterLootSet("FOREVER", {
	{ "Hall of Thanes", 0, 3065, "D", 13, 18, {
		{ "Faldrim Anvilmar", 0, "271097:39 271096:30 270227:30" },
		{ "Infurnus", 0, "271095:45 270230:36 270231:18" },
		{ "Plunder", 0, "271098:52 270229:29 270228:19" },
		{ "Durgen Dirgehammer", 0, "270261:50 270260:30 270256:20" },
	} },
	{ "Ruins of Lordaeron", 0, 2999, "D", 15, 22, {
		{ "Witherfang", 0, "271202:44 271203:30 271201:22" },
		{ "The Butcher", 0, "271206:52 271204:31 271205:17" },
		{ "Viktor the Vile", 0, "271218:46 271212:38 271211:15" },
		{ "The Abandoned", 0, "271207:38 271216:35 271208:27" },
		{ "Bjork", 0, "271209:41 271210:33 271217:26" },
		{ "Rath'mael", 0, "271215:36 271213:32 271214:32" },
	} },
	{ "Excavation Site: Wetlands", 0, 2998, "D", 24, 29, {
		{ "Saltspine", 0, "273022:50 273024:40 273023:10" },
		{ "Shadetooth", 0, "273025:58 273027:32 273026:11" },
		{ "Relic Guardian", 0, "273030:42 273028:37 273029:21" },
	} },
	{ "City of Dalaran", 0, 2959, "D", 28, 35, {
		{ "Atrexis the Grave Knight", 0, "273032:47 273033:26 273036:26" },
		{ "Lyn the Ignored", 0, "273053 273055 273054" },
		{ "Arcane Anomaly", 0, "273031:39 273034:33 273035:28" },
		{ "Mana Devourer", 0, "273040:41 273042:35 273041:24" },
		{ "Fel Ancient", 0, "273039:47 273037:37 273038:16" },
		{ "Mana Elemental", 0, "273045:39 273044:33 273043:28" },
		{ "Unstable Sentinel", 0, "273046:56 273048:33 273047:11" },
		{ "Shade of the Archmage", 0, "273051:44 273052:28 273049:28" },
	} },
	{ "The Drowned City", 0, 2970, "D", 35, 40, {
		{ "Zul'Alai", 0, "274599 274600" },
		{ "Var'Taka", 0, "274601 274602" },
		{ "Captain Dreadrise", 0, "274604 274603" },
		{ "Deathless Guardians", 0, "274614 274607 274606" },
		{ "Min'loth the Serpent", 0, "274609 274608 274610" },
		{ "Gill", 0, "286646" },
	} },
	{ "Krol'dok Stronghold", 0, 3039, "D", 40, 45, {
		{ "Slavecrusher Grox", 0, "274997 274995" },
		{ "Twilight Commander Zarmok", 0, "274999 274998" },
		{ "Handler Ashka", 0, "275002" },
		{ "Nar'gurk", 0, "275006 275005" },
		{ "Bossman Toof", 0, "286429 286428" },
		{ "Overseer Mugg", 0, "275007" },
	} },
	{ "Alcaz Prison", 0, 2994, "D", 48, 53, {
		{ "Tidemistress Ca'zass", 0, "276735 276736 276737" },
		{ "Overseer Wrex", 0, "276732 276733 276734" },
		{ "Katerina the Cleaner", 0, "276738 276739 276740" },
		{ "Blazeroar", 0, "276744 276745 276746" },
		{ "The Questioner", 0, "276741 276742 276743" },
	} },
	{ "Blackmaw Hold", 0, 2974, "D", 55, 60, {
		{ "Withermaw", 0, "280062 280063 280064" },
		{ "Impaan the Imprisoner", 0, "280056 280057 280058" },
		{ "Bonesnout the Unbroken", 0, "280059 280060 280061" },
		{ "Blackmaw Behemoth", 0, "280065 280066 280067" },
		{ "Varrox Bleakhoof", 0, "280074 280075 280076" },
		{ "Elder Shaman Bloodmane", 0, "280068 280069 280070" },
		{ "Unbound Spirit", 0, "280071 280072 280073" },
	} },
	{ "Shaper's Terrace", 0, 3001, "D", 58, 60, {
		{ "Titanosaur", 0, "280009 280010 280011" },
		{ "Ravasaur Hunters", 0, "280012 280013 280014" },
		{ "Direhorn Matriarch", 0, "280021 280022 280045" },
		{ "Thunderhoof", 0, "280018 280019 280020" },
		{ "Venomridge", 0, "280015 280016 280017" },
		{ "Cinder", 0, "280029 280028" },
		{ "Bolt", 0, "280031 280032" },
		{ "Snowtalon", 0, "280026" },
		{ "Vitrix", 0, "280027" },
		{ "Nanaya", 0, "280023 280024 280025" },
	} },
})
