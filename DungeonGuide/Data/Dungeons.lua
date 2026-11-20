-- DungeonGuide - Datos de referencia de las mazmorras y bandas.
--
-- En los clientes con Diario de encuentros (Retail) el addon saca de él los
-- jefes, sus posiciones y el botín. Forever y Classic no tienen Diario: ahí
-- mandan estos datos y los de Data/Geo.lua (entradas en el mapa del mundo,
-- rutas dentro de cada mazmorra e ID de PNJ de cada jefe).
--
-- Formato:
--   mapIDs   = IDs de instancia (8º valor de GetInstanceInfo()).
--   names    = { inglés, español, otros nombres posibles... }
--   level    = { mín, máx } (orientativo; Forever puede ajustarlo)
--   zone     = dónde está la entrada
--   raid     = true en las bandas
--   only     = "FOREVER": solo existe en ese cliente
--   match    = trozos del nombre de la instancia para reconocerla al entrar
--              (mazmorras nuevas cuyo ID de instancia aún no conocemos)
--   entrance = entrada aproximada en coordenadas de zona (%), para las que no
--              están en Data/Geo.lua: { zone = { "inglés", "español" }, map = uiMapID, x, y }
--              La primera vez que entras por la puerta el addon guarda la posición exacta.
--   tips     = consejos generales (paso "Entrada")
--   bosses   = jefes en orden recomendado { name (inglés), rare, optional, note, loot }
--   dangers  = { at = "Jefe hacia el que vas" (nil = general), text = "..." }
--   wings    = alas con sus propios bosses/dangers (Monasterio, La Masacre...)

local _, TS = ...; local ns = TS.DG

ns.StaticDungeons = {
	---------------------------------------------------------------------
	{
		id = "ragefire", mapIDs = { 389 },
		names = { "Ragefire Chasm", "Sima Ígnea" },
		level = { 13, 18 }, zone = "Orgrimmar - Hendidura de las Sombras",
		tips = {
			"Mazmorra corta. La entrada está en la Hendidura de las Sombras de Orgrimmar.",
			"No te acerques a los bordes de lava: caer hace mucho daño y es fácil traer más grupos.",
		},
		bosses = {
			{ name = "Oggleflint", note = "Jefe trogg sencillo al inicio." },
			{ name = "Taragaman the Hungerer", note = "Golpea fuerte en área (Fuego infernal). El tanque debe apartarlo del grupo.", loot = { "Cursed Felblade", "Crystalline Cuffs", "Feline Mantle" } },
			{ name = "Jergosh the Invoker", note = "Lanza Maldición de debilidad e Inmolar: interrumpe y disipa.", loot = { "Robe of Evocation", "Cavedweller Bracers" } },
			{ name = "Bazzalan", note = "Pícaro sátiro, aplica veneno: cura y quita venenos.", loot = { "Salamander Scale Pants", "Barbaric Linen Vest" } },
		},
		dangers = {
			{ at = "Taragaman the Hungerer", text = "Pasarela estrecha junto a la lava: tira los grupos de uno en uno." },
			{ at = "Jergosh the Invoker", text = "Cultistas de la Hoja Ardiente en grupos con lanzadores: controla a los brujos." },
		},
	},
	---------------------------------------------------------------------
	{
		id = "wailing", mapIDs = { 43 },
		names = { "Wailing Caverns", "Cuevas de los Lamentos" },
		level = { 17, 24 }, zone = "Los Baldíos - Oasis Bruma Lóbrega",
		tips = {
			"La entrada a la cueva está en la boca del monstruo sobre el oasis; el portal está dentro, bajando.",
			"Para que aparezca Mutanus debes matar a los 4 Señores del Colmillo y luego escoltar al Discípulo de Naralex.",
		},
		bosses = {
			{ name = "Lady Anacondra", note = "Duerme a un jugador (Sueño): ten preparado un disipador.", loot = { "Belt of the Fang", "Snakeskin Bag", "Serpent's Shoulders" } },
			{ name = "Lord Cobrahn", note = "Se transforma en serpiente a poca vida y envenena.", loot = { "Leggings of the Fang", "Cobrahn's Grasp" } },
			{ name = "Kresh", optional = true, note = "Tortuga del río, opcional. Pega fuerte pero es lenta.", loot = { "Kresh's Back", "Worn Turtle Shell Shield" } },
			{ name = "Lord Pythas", note = "Cura y aturde con Golpe de trueno: interrumpe sus sanaciones.", loot = { "Armor of the Fang", "Stinging Viper" } },
			{ name = "Skum", note = "Se cura y huye: rodéalo para que no escape al agua.", loot = { "Glowing Lizardscale Cloak", "Tail Spike" } },
			{ name = "Lord Serpentis", note = "Último Señor del Colmillo. Usa Sueño y curación.", loot = { "Footpads of the Fang", "Savage Trodders", "Venomstrike" } },
			{ name = "Verdan the Everliving", note = "Golpe de área que derriba: sepárate del tanque.", loot = { "Living Root", "Sporid Cape", "Seedcloud Buckler" } },
			{ name = "Mutanus the Devourer", note = "Aparece al final de la escolta. Asusta y duerme.", loot = { "Slime-encrusted Pads", "Deviate Hide Pack", "Mutant Scale Breastplate" } },
		},
		dangers = {
			{ text = "Druidas del Colmillo en casi todos los grupos: duermen y se curan. Interrumpe siempre." },
			{ at = "Kresh", text = "Zona de agua profunda con tortugas y cocodrilos: no tires grupos nadando." },
			{ at = "Mutanus the Devourer", text = "Escolta del Discípulo: llegarán oleadas de raptores y dracos desviados por varios lados." },
		},
	},
	---------------------------------------------------------------------
	{
		id = "deadmines", mapIDs = { 36 },
		names = { "The Deadmines", "Las Minas de la Muerte" },
		level = { 17, 26 }, zone = "Páramos de Poniente - Arroyo de la Luna",
		tips = {
			"La entrada está en la casa en ruinas de Arroyo de la Luna; baja por el túnel de la mina.",
			"El cañón de los Defias derriba la gran puerta tras Gilnid: aléjate de ella cuando suene.",
		},
		bosses = {
			{ name = "Rhahk'Zor", note = "Ogro de un solo golpe fuerte. Fácil.", loot = { "Rhahk'Zor's Hammer" } },
			{ name = "Miner Johnson", rare = true, note = "Raro (no siempre aparece).", loot = { "Miner's Revenge" } },
			{ name = "Sneed's Shredder", note = "Al destruir la trituradora sale Sneed: mátalo también.", loot = { "Buzzer Blade", "Gold-plated Buckler", "Shredder Operating Manual" } },
			{ name = "Gilnid", note = "En la fundición. Llama a los fundidores cercanos.", loot = { "Smelting Pants", "Silver-thread Cuffs" } },
			{ name = "Mr. Smite", note = "Aturde al grupo y cambia de arma dos veces.", loot = { "Smite's Reaver", "Thief's Blade", "Smite's Mighty Hammer" } },
			{ name = "Captain Greenskin", note = "En la cubierta del barco, con dos piratas.", loot = { "Emberstone Staff", "Lavishly Jeweled Ring" } },
			{ name = "Edwin VanCleef", note = "A poca vida llama a guardias Defias: tenlos controlados.", loot = { "Cruel Barb", "Cape of the Brotherhood", "Blackened Defias Armor" } },
			{ name = "Cookie", optional = true, note = "Opcional, en la cocina del barco.", loot = { "Cookie's Tenderizer", "Cookie's Stirring Rod" } },
		},
		dangers = {
			{ text = "Mineros y kobolds huyen a poca vida y traen más enemigos. Remátalos." },
			{ at = "Gilnid", text = "Fundición goblin: muchos goblins ingenieros y patrullas por las pasarelas." },
			{ at = "Mr. Smite", text = "Sala de los mástiles: los Defias Evocadores lanzan Escudo de fuego/Bola de fuego en grupo. Controla uno." },
			{ at = "Edwin VanCleef", text = "Rampa al barco con piratas en cubierta: tira de uno en uno o te caen varios grupos." },
		},
	},
	---------------------------------------------------------------------
	{
		id = "shadowfang", mapIDs = { 33 },
		names = { "Shadowfang Keep", "Castillo de Colmillo Oscuro" },
		level = { 22, 30 }, zone = "Bosque de Argénteos - sobre el Lago Lordamere",
		tips = {
			"Libera al prisionero de la entrada: abrirá la puerta del patio.",
			"Arugal se teletransporta por las salas superiores; los jefes de lobos están en las murallas.",
		},
		bosses = {
			{ name = "Rethilgore", note = "Huargen guardián de las celdas." },
			{ name = "Razorclaw the Butcher", note = "En la cocina. Golpea fuerte.", loot = { "Butcher's Cleaver", "Butcher's Slicer" } },
			{ name = "Baron Silverlaine", note = "Maldición de debilidad: disipa.", loot = { "Silverlaine's Family Seal", "Baron's Scepter" } },
			{ name = "Commander Springvale", note = "Paladín: interrumpe su Sagrada Luz.", loot = { "Commander's Crest", "Haunting Blade" } },
			{ name = "Deathsworn Captain", rare = true, note = "Raro en el patio inferior.", loot = { "Ebon Vise", "Haunting Blade" } },
			{ name = "Odo the Blindwatcher", note = "Aullido que asusta: no muevas al grupo hacia otros grupos.", loot = { "Odo's Ley Staff", "Mantle of Woe" } },
			{ name = "Fenrus the Devourer", note = "Lobo con mucha vida.", loot = { "Fenrus' Hide" } },
			{ name = "Wolf Master Nandos", note = "Llama a lobos al iniciar.", loot = { "Belt of Arugal", "Wolfmaster Cape" } },
			{ name = "Archmage Arugal", note = "Se teletransporta y convierte en huargen a un jugador.", loot = { "Meteor Shard" } },
		},
		dangers = {
			{ at = "Baron Silverlaine", text = "Patio y escaleras: patrulla el Corcel Sombrío; espera a que pase." },
			{ at = "Odo the Blindwatcher", text = "Murallas: Odo asusta y te puede lanzar a otros grupos. Lucha lejos del borde." },
			{ at = "Wolf Master Nandos", text = "Muchos huargos sueltos en la muralla: tira despacio." },
			{ at = "Archmage Arugal", text = "Arugal lanza Descarga de las Sombras al aparecer en las escaleras. No corras por delante." },
		},
	},
	---------------------------------------------------------------------
	{
		id = "blackfathom", mapIDs = { 48 },
		names = { "Blackfathom Deeps", "Cavernas de Brazanegra" },
		level = { 24, 32 }, zone = "Vallefresno - Costa de Zoram",
		tips = {
			"La entrada está bajo el agua en la costa de Zoram: vigila la barra de respiración.",
			"En la última sala hay que encender 4 braseros; cada uno invoca una oleada de enemigos.",
		},
		bosses = {
			{ name = "Ghamoo-ra", note = "Tortuga gigante: mucha armadura.", loot = { "Tortoise Armor" } },
			{ name = "Lady Sarevess", note = "Naga cazadora: ralentiza, mantén al sanador lejos.", loot = { "Naga Battle Gloves", "Strike of the Hydra" } },
			{ name = "Gelihast", note = "Murloc con red. En una cueva lateral.", loot = { "Algae Fang" } },
			{ name = "Lorgus Jett", rare = true, note = "Raro, cambia de sitio." },
			{ name = "Baron Aquanis", optional = true, note = "Aparece al activar la Piedra de las profundidades (misión de la Horda)." },
			{ name = "Twilight Lord Kelris", note = "Duerme a un jugador: disipa.", loot = { "Rod of the Sleepwalker" } },
			{ name = "Old Serra'kis", note = "Tiburón en la sala inundada: todo bajo el agua.", loot = { "Tidal Charm" } },
			{ name = "Aku'mai", note = "Jefe final, enfurece a poca vida.", loot = { "Fire Rib" } },
		},
		dangers = {
			{ text = "Mucho combate bajo el agua: no te alejes y sube a respirar entre grupos." },
			{ at = "Twilight Lord Kelris", text = "Sacerdotes del Crepúsculo en grupos grandes; hay patrullas en los puentes." },
			{ at = "Aku'mai", text = "Sala de braseros: cada brasero invoca oleadas. Enciende uno, limpia, y después el siguiente." },
		},
	},
	---------------------------------------------------------------------
	{
		id = "stockade", mapIDs = { 34 },
		names = { "The Stockade", "Las Mazmorras" },
		level = { 24, 31 }, zone = "Ventormenta - Barrio de los Magos (canal)",
		tips = { "Pasillos cortos con celdas a ambos lados: los presos atacan al pasar." },
		bosses = {
			{ name = "Targorr the Dread", note = "Enfurece a poca vida." },
			{ name = "Kam Deepfury", note = "Enano con escudo." },
			{ name = "Hamhock", note = "Lanza Cadena de relámpagos y Sed de sangre." },
			{ name = "Bazil Thredd", note = "Jefe de la revuelta, en el ala final." },
			{ name = "Dextren Ward", note = "Asusta: no sueltes al grupo hacia las celdas." },
			{ name = "Bruegal Ironknuckle", rare = true, note = "Raro.", loot = { "Iron Knuckles" } },
		},
		dangers = {
			{ text = "Los presos de las celdas se unen al combate: lucha en el centro del pasillo." },
			{ at = "Dextren Ward", text = "Dextren asusta y puedes acabar dentro de otro grupo de presos." },
		},
	},
	---------------------------------------------------------------------
	{
		id = "gnomeregan", mapIDs = { 90 },
		names = { "Gnomeregan", "Gnomeregan" },
		level = { 29, 38 }, zone = "Dun Morogh - oeste (entrada exterior por el elevador)",
		tips = {
			"La puerta trasera (Cámara de Ingeniería) requiere la llave del taller; la principal está en Dun Morogh.",
			"Ante Thermaplugg pulsa los botones de las paredes para cerrar las rejillas de bombas.",
		},
		bosses = {
			{ name = "Grubbis", note = "Evento: llegan oleadas de troggs al hablar con el gnomo. Con Chomper." },
			{ name = "Viscous Fallout", note = "Baba radiactiva: mucho daño de naturaleza." },
			{ name = "Electrocutioner 6000", note = "Cadena de relámpagos: separaos.", loot = { "Electrocutioner Leg", "Spidertank Oilrag" } },
			{ name = "Crowd Pummeler 9-60", note = "Golpe de área que derriba.", loot = { "Manual Crowd Pummeler" } },
			{ name = "Dark Iron Ambassador", rare = true, note = "Raro con elementales de fuego." },
			{ name = "Mekgineer Thermaplugg", note = "Salen bombas de las rejillas: pulsa los botones.", loot = { "Electromagnetic Gigaflux Reactivator", "Thermaplugg's Central Core", "Gnomebot Operating Boots", "Triprunner Dungarees" } },
		},
		dangers = {
			{ text = "Zona irradiada: los saqueadores irradiados dejan enfermedad. Cura y quita enfermedades." },
			{ at = "Viscous Fallout", text = "Los agentes Hierro Negro colocan bombas: mátalos rápido." },
			{ at = "Crowd Pummeler 9-60", text = "Sala Limpia y Plaza del Mecánico: patrullas de mecanotanques. Espera a que pasen." },
			{ at = "Mekgineer Thermaplugg", text = "Bombas andantes: si llegan al grupo explotan. Uno pulsa botones, el resto mata bombas." },
		},
	},
	---------------------------------------------------------------------
	{
		id = "razorfenkraul", mapIDs = { 47 },
		names = { "Razorfen Kraul", "Horado Rajacieno" },
		level = { 30, 40 }, zone = "Los Baldíos (sur) - Horado Rajacieno",
		tips = { "Túneles de espinas con caminos que se cruzan: sigue los números del mapa para no repetir zonas." },
		bosses = {
			{ name = "Roogug", note = "Geomántico con tótem." },
			{ name = "Aggem Thorncurse", note = "Invoca jabalíes." },
			{ name = "Death Speaker Jargba", note = "Controla mentes: no la dejes castear." },
			{ name = "Overlord Ramtusk", note = "Golpe de trueno." },
			{ name = "Agathelos the Raging", note = "Jabalí que se enfurece: lucha lejos de otros grupos." },
			{ name = "Blind Hunter", rare = true, note = "Raro en la sala de murciélagos." },
			{ name = "Charlga Razorflank", note = "Jefa final: interrumpe sus curaciones." },
		},
		dangers = {
			{ text = "Geománticos y tejedores de espinas: interrumpe y mata primero a los lanzadores." },
			{ at = "Agathelos the Raging", text = "Muchos jabalíes pequeños sueltos alrededor de Agathelos: tira desde lejos." },
			{ at = "Blind Hunter", text = "Sala de murciélagos: enjambres que se suman al combate." },
		},
	},
	---------------------------------------------------------------------
	{
		id = "scarlet", mapIDs = { 189 },
		names = { "Scarlet Monastery", "Monasterio Escarlata" },
		level = { 28, 45 }, zone = "Claros de Tirisfal - noreste",
		tips = { "Cuatro alas por orden de nivel: Cementerio, Biblioteca, Armería y Catedral." },
		wings = {
			{
				name = "Cementerio",
				bosses = {
					{ name = "Interrogator Vishas", note = "Tortura con Palabra de las Sombras." },
					{ name = "Bloodmage Thalnos", note = "Mago no-muerto: mucho daño de fuego.", loot = { "Bloodmage Mantle" } },
					{ name = "Ironspine", rare = true, note = "Raro." },
					{ name = "Azshir the Sleepless", rare = true, note = "Raro." },
					{ name = "Fallen Champion", rare = true, note = "Raro." },
				},
				dangers = { { text = "Espíritus y zombis en las criptas: pocas patrullas, puedes tirar grupos dobles con cuidado." } },
			},
			{
				name = "Biblioteca",
				bosses = {
					{ name = "Houndmaster Loksey", note = "Con sus perros: control en el tanque." },
					{ name = "Arcanist Doan", note = "Usa Detonación arcana tras un escudo: ¡aléjate cuando lo grite!", loot = { "Illusionary Rod", "Mantle of Doan", "Robe of Doan" } },
				},
				dangers = { { at = "Arcanist Doan", text = "Pasillos largos con muchos monjes y magos escarlata. Patrullas." } },
			},
			{
				name = "Armería",
				bosses = {
					{ name = "Herod", note = "Torbellino: salid de cuerpo a cuerpo. Al morir llegan oleadas de reclutas.", loot = { "Ravager", "Herod's Shoulder", "Scarlet Leggings" } },
				},
				dangers = { { at = "Herod", text = "Tras matar a Herod llegan muchos Reclutas Escarlata: quedaos agrupados." } },
			},
			{
				name = "Catedral",
				bosses = {
					{ name = "High Inquisitor Fairbanks", rare = true, note = "Oculto en la sala tras la catedral (versión antigua)." },
					{ name = "Scarlet Commander Mograine", note = "Al morir, Whitemane lo resucita: mata primero a Whitemane.", loot = { "Mograine's Might" } },
					{ name = "High Inquisitor Whitemane", note = "Duerme al grupo y resucita a Mograine.", loot = { "Whitemane's Chapeau", "Hand of Righteousness", "Triune Amulet" } },
				},
				dangers = { { at = "Scarlet Commander Mograine", text = "La nave de la catedral se agrupa al tirar: limpia los lados antes de Mograine." } },
			},
		},
	},
	---------------------------------------------------------------------
	{
		id = "razorfendowns", mapIDs = { 129 },
		names = { "Razorfen Downs", "Zahúrda Rajacieno" },
		level = { 37, 46 }, zone = "Los Baldíos (frontera con Las Mil Agujas)",
		tips = { "Tocar el gong invoca a Tuten'kash con oleadas. Escoltar a Belnistrasz trae oleadas al ídolo." },
		bosses = {
			{ name = "Tuten'kash", note = "Aparece tras el gong. Araña con veneno." },
			{ name = "Mordresh Fire Eye", note = "Lanzador de fuego: interrumpe." },
			{ name = "Glutton", note = "Enfurece y se cura comiendo." },
			{ name = "Ragglesnout", rare = true, note = "Raro." },
			{ name = "Amnennar the Coldbringer", note = "Nova de escarcha e invoca copias: matadlas rápido.", loot = { "Coldrage Dagger", "Icemetal Barbute" } },
		},
		dangers = {
			{ at = "Tuten'kash", text = "El gong invoca 3 oleadas de arañas antes del jefe." },
			{ at = "Glutton", text = "Evento del ídolo (Belnistrasz): oleadas de cerdos no-muertos durante unos minutos. Defiende al PNJ." },
			{ at = "Amnennar the Coldbringer", text = "Nigromantes con esqueletos en los túneles finales." },
		},
	},
	---------------------------------------------------------------------
	{
		id = "uldaman", mapIDs = { 70 },
		names = { "Uldaman", "Uldaman" },
		level = { 41, 51 }, zone = "Tierras Inhóspitas - norte",
		tips = { "Necesitas el Disco de Norgannon / la vara de Staff of Prehistoria para acceder a Archaedas en la cámara final." },
		bosses = {
			{ name = "Revelosh", note = "Troggs y elementales." },
			{ name = "The Lost Dwarves", note = "Baelog, Eric y Olaf a la vez." },
			{ name = "Ironaya", note = "Pisotón que derriba." },
			{ name = "Obsidian Sentinel", note = "Al bajar de vida crea fragmentos: matadlos." },
			{ name = "Ancient Stone Keeper", note = "Evitad la tormenta de arena." },
			{ name = "Galgann Firehammer", note = "Lanza fuego: dispersaos." },
			{ name = "Grimlok", note = "Troggs con él." },
			{ name = "Archaedas", note = "Despierta guardianes y vigilantes: el grupo a por los adds.", loot = { "The Rockpounder" } },
		},
		dangers = {
			{ text = "Excavación con muchos troggs: patrullas en las rampas." },
			{ at = "Archaedas", text = "Durante el combate despiertan Guardianes de la Tierra y Vigilantes de la Cámara: no os separéis." },
		},
	},
	---------------------------------------------------------------------
	{
		id = "zulfarrak", mapIDs = { 209 },
		names = { "Zul'Farrak", "Zul'Farrak" },
		level = { 44, 54 }, zone = "Tanaris - noroeste",
		tips = {
			"Evento de la pirámide: al liberar a los prisioneros llegan oleadas enormes por las escaleras.",
			"Gahz'rilla se invoca con el Mazo de Zul'Farrak en el estanque.",
		},
		bosses = {
			{ name = "Antu'sul", note = "Invoca basiliscos.", loot = { "Sang'thraze the Deflector" } },
			{ name = "Theka the Martyr", note = "Se vuelve inmune un tiempo." },
			{ name = "Witch Doctor Zum'rah", note = "Levanta zombis de las tumbas." },
			{ name = "Nekrum Gutchewer", note = "Con Sezz'ziz en la pirámide." },
			{ name = "Sergeant Bly", note = "Evento de las escaleras." },
			{ name = "Hydromancer Velratha", note = "En el estanque." },
			{ name = "Gahz'rilla", note = "Congela y golpea.", loot = { "Gahz'rilla Fang", "Gahz'rilla Scale Armor" } },
			{ name = "Chief Ukorz Sandscalp", note = "Con Ruuzlu.", loot = { "Jang'thraze the Protector", "Ripsaw" } },
		},
		dangers = {
			{ at = "Witch Doctor Zum'rah", text = "Las tumbas sueltan zombis al acercarte: no corras entre ellas." },
			{ at = "Sergeant Bly", text = "Evento de la pirámide: oleadas grandes de trolls. Quedaos arriba en la escalera." },
		},
	},
	---------------------------------------------------------------------
	{
		id = "maraudon", mapIDs = { 349 },
		names = { "Maraudon", "Maraudon" },
		level = { 46, 55 }, zone = "Desolace - Valle de los Centauros (sur)",
		tips = { "Tres zonas: camino morado, camino naranja y el interior (Tumba de Zaetar)." },
		bosses = {
			{ name = "Noxxion", note = "Camino morado. Se divide en adds." },
			{ name = "Razorlash", note = "Camino morado." },
			{ name = "Lord Vyletongue", note = "Camino morado: se vuelve invisible." },
			{ name = "Celebras the Cursed", note = "Camino naranja: enredo de raíces." },
			{ name = "Landslide", note = "Invoca rocas y derriba." },
			{ name = "Tinkerer Gizlock", note = "Goblin con bombas." },
			{ name = "Rotgrip", note = "Cocodrilo en el agua." },
			{ name = "Princess Theradras", note = "Derriba hacia atrás: lucha con la espalda a una pared.", loot = { "Blackstone Ring", "Eye of Theradras", "Charstone Dirk" } },
		},
		dangers = {
			{ text = "Enredaderas y elementales en el exterior; no saltes al lago sin necesidad." },
			{ at = "Princess Theradras", text = "Golpe que derriba: lucha contra una pared para no caer al agua." },
		},
	},
	---------------------------------------------------------------------
	{
		id = "sunkentemple", mapIDs = { 109 },
		names = { "Temple of Atal'Hakkar", "El Templo de Atal'Hakkar" },
		level = { 50, 60 }, zone = "Pantano de las Penas - el templo hundido",
		tips = { "Activa las estatuas del balcón en el orden correcto para que aparezca Atal'alarion." },
		bosses = {
			{ name = "Atal'alarion", note = "Evento de estatuas." },
			{ name = "Dreamscythe", note = "Dragón: aliento en cono, no te pongas delante." },
			{ name = "Weaver", note = "Dragón: aliento en cono." },
			{ name = "Jammal'an the Prophet", note = "Hechiza a un jugador: controladlo/disipadlo." },
			{ name = "Ogom the Wretched", note = "Junto a Jammal'an." },
			{ name = "Morphaz", note = "Dragón." },
			{ name = "Hazzas", note = "Dragón." },
			{ name = "Avatar of Hakkar", note = "Evento: apaga las llamas con el huevo." },
			{ name = "Shade of Eranikus", note = "Jefe final: duerme y golpea fuerte." },
		},
		dangers = {
			{ at = "Dreamscythe", text = "Grupos de dragonantes en las terrazas: alientos y miedo." },
			{ at = "Avatar of Hakkar", text = "Evento del Avatar: llegan sangradores; usa el huevo en las llamas." },
		},
	},
	---------------------------------------------------------------------
	{
		id = "brd", mapIDs = { 230 },
		names = { "Blackrock Depths", "Profundidades de Roca Negra" },
		level = { 52, 60 }, zone = "Montaña Roca Negra (entre Las Estepas Ardientes y la Garganta de Fuego)",
		tips = {
			"Mazmorra enorme: sigue la ruta numerada y usa el mapa por plantas.",
			"En el Tugurio (Grim Guzzler) no ataques a los clientes o se volverá todo el bar contra ti.",
		},
		bosses = {
			{ name = "Lord Roccor", note = "Elemental de tierra." },
			{ name = "High Interrogator Gerstahn", note = "Sacerdotisa de las Sombras." },
			{ name = "Ring of Law", note = "Arena: aparecen jefes aleatorios." },
			{ name = "Houndmaster Grebmar", note = "Con perros." },
			{ name = "Pyromancer Loregrain", note = "Fuego." },
			{ name = "Lord Incendius", note = "Elemental de fuego, en la Forja Negra." },
			{ name = "Warder Stilgiss", note = "Con Verek." },
			{ name = "Fineous Darkvire", note = "Ingeniero." },
			{ name = "Bael'Gar", note = "Gigante de lava." },
			{ name = "General Angerforge", note = "A poca vida llama refuerzos." },
			{ name = "Golem Lord Argelmach", note = "Activa gólems cercanos: limpia la sala antes." },
			{ name = "Hurley Blackbreath", note = "En el Tugurio (evento del barril)." },
			{ name = "Phalanx", note = "En el Tugurio." },
			{ name = "Plugger Spazzring", note = "Tabernero." },
			{ name = "Ambassador Flamelash", note = "Invoca elementales." },
			{ name = "The Seven", note = "Siete espíritus en el Salón de los Siete." },
			{ name = "Magmus", note = "Gólem de la entrada al palacio: hay lanzallamas." },
			{ name = "Emperor Dagran Thaurissan", note = "Con la princesa Moira: no mates a Moira si haces la misión.", loot = { "Ironfoe" } },
		},
		dangers = {
			{ text = "Patrullas de Hierro Negro y guardias Yunquerrabia por todas partes." },
			{ at = "Ring of Law", text = "El Anillo de la Ley se cierra al entrar: no podrás salir hasta acabar." },
			{ at = "Hurley Blackbreath", text = "Tugurio: no ataques a los clientes ni a los guardias." },
			{ at = "Magmus", text = "Lanzallamas en el pasillo del palacio mientras luchas con Magmus." },
		},
	},
	---------------------------------------------------------------------
	{
		id = "brs", mapIDs = { 229 },
		names = { "Blackrock Spire", "Cumbre de Roca Negra" },
		level = { 55, 60 }, zone = "Montaña Roca Negra",
		tips = { "Cumbre inferior para 5 y cumbre superior (Sello de Ascensión) para grupos grandes en Classic." },
		wings = {
			{
				name = "Cumbre inferior",
				bosses = {
					{ name = "Highlord Omokk", note = "Ogro. Lucha lejos de los grupos de ogros." },
					{ name = "Shadow Hunter Vosh'gajin", note = "Maldiciones: disipa." },
					{ name = "War Master Voone", note = "Lanza hachas." },
					{ name = "Mother Smolderweb", note = "Araña: envenena." },
					{ name = "Urok Doomhowl", note = "Evento del desafío." },
					{ name = "Quartermaster Zigris", note = "Cazador." },
					{ name = "Halycon", note = "Huargo." },
					{ name = "Gizrul the Slavener", note = "Aparece tras Halycon." },
					{ name = "Overlord Wyrmthalak", note = "Llama refuerzos a poca vida." },
				},
				dangers = { { text = "Ogros Espiral de Roca y dragonantes: muchas patrullas en los puentes." } },
			},
			{
				name = "Cumbre superior",
				bosses = {
					{ name = "Pyroguard Emberseer", note = "Usa las runas de los incarceradores." },
					{ name = "Solakar Flamewreath", note = "Evento de los huevos." },
					{ name = "Warchief Rend Blackhand", note = "Tras el guantelete de oleadas, con Gyth.", loot = { "Dal'Rend's Sacred Charge", "Dal'Rend's Tribal Guardian" } },
					{ name = "The Beast", note = "Asusta: luchad contra una pared." },
					{ name = "General Drakkisath", note = "Con dos Guardias Cromáticos.", loot = { "Piezas del conjunto de mazmorra (T0)" } },
				},
				dangers = {
					{ at = "Warchief Rend Blackhand", text = "Guantelete de Rend: oleadas de orcos y dragonantes sin descanso." },
					{ at = "General Drakkisath", text = "Guardias Cromáticos de élite: hay que controlarlos/apartarlos." },
				},
			},
		},
	},
	---------------------------------------------------------------------
	{
		id = "diremaul", mapIDs = { 429 },
		names = { "Dire Maul", "La Masacre" },
		level = { 55, 60 }, zone = "Feralas - centro",
		tips = { "Tres alas: Este (Pusillin), Oeste (pilones) y Norte (ogros, evento del tributo)." },
		wings = {
			{
				name = "Este",
				bosses = {
					{ name = "Pusillin", note = "Persíguelo para conseguir la llave." },
					{ name = "Zevrim Thornhoof", note = "Sacrifica a un jugador." },
					{ name = "Hydrospawn", note = "Elemental de agua." },
					{ name = "Lethtendris", note = "Elfa con su mascota." },
					{ name = "Alzzin the Wildshaper", note = "Cambia de forma." },
				},
				dangers = { { text = "Torbellinos de enredadera y sátiros: lanzadores en los grupos." } },
			},
			{
				name = "Oeste",
				bosses = {
					{ name = "Tendris Warpwood", note = "Árbol con raíces." },
					{ name = "Illyanna Ravenoak", note = "Cazadora con mascota." },
					{ name = "Magister Kalendris", note = "Controla mentes." },
					{ name = "Immol'thar", note = "Destruye los 5 pilones para liberarlo." },
					{ name = "Prince Tortheldrin", note = "Torbellino." },
				},
				dangers = { { at = "Immol'thar", text = "Pilones: al destruirlos aparecen aberraciones arcanas. Cuidado con Inmol'thar al bajar las barreras." } },
			},
			{
				name = "Norte",
				bosses = {
					{ name = "Guard Mol'dar" }, { name = "Stomper Kreeg", note = "Si no lo matas, te da cerveza." },
					{ name = "Guard Fengus" }, { name = "Guard Slip'kik" },
					{ name = "Captain Kromcrush" }, { name = "Cho'Rush the Observer" },
					{ name = "King Gordok", note = "Matarlo sin tocar a los guardias da el cofre del tributo." },
				},
				dangers = { { text = "Run de tributo: no mates a los guardias si quieres el cofre." } },
			},
		},
	},
	---------------------------------------------------------------------
	{
		id = "scholomance", mapIDs = { 289 },
		names = { "Scholomance", "Scholomance" },
		level = { 58, 60 }, zone = "Tierras de la Peste del Oeste - Isla de Caer Darrow",
		tips = { "Necesitas la Llave esqueleto para entrar en la Scholomance clásica." },
		bosses = {
			{ name = "Kirtonos the Herald", note = "Se invoca con la sangre inocente en el balcón." },
			{ name = "Jandice Barov", note = "Crea copias: busca la de verdad." },
			{ name = "Rattlegore", note = "Esqueleto gigante." },
			{ name = "Marduk Blackpool", note = "Caballero de la muerte." },
			{ name = "Vectus", note = "Con estudiantes en el Laboratorio." },
			{ name = "Ras Frostwhisper", note = "Lich: Nova de escarcha." },
			{ name = "Instructor Malicia" },
			{ name = "Doctor Theolen Krastinov", note = "El Carnicero." },
			{ name = "Lorekeeper Polkelt" },
			{ name = "The Ravenian" },
			{ name = "Lord Alexei Barov" },
			{ name = "Lady Illucia Barov" },
			{ name = "Darkmaster Gandling", note = "Teleporta jugadores a las salas: salid juntos.", loot = { "Headmaster's Charge" } },
		},
		dangers = {
			{ at = "Rattlegore", text = "Sala de los reanimadores: los cadáveres se levantan si tardas." },
			{ at = "Darkmaster Gandling", text = "Gandling teleporta a una sala cerrada con enemigos: sobrevive y vuelve." },
		},
	},
	---------------------------------------------------------------------
	{
		id = "stratholme", mapIDs = { 329 },
		names = { "Stratholme", "Stratholme" },
		level = { 58, 60 }, zone = "Tierras de la Peste del Este - norte",
		tips = { "Lado vivo (puerta principal, Escarlatas) y lado muerto (puerta de servicio, Baron)." },
		wings = {
			{
				name = "Lado vivo",
				bosses = {
					{ name = "Timmy the Cruel", note = "Aparece al limpiar la plaza." },
					{ name = "Malor the Zealous" },
					{ name = "Cannon Master Willey", note = "Llama a fusileros." },
					{ name = "Archivist Galford", note = "Prende fuego a la biblioteca." },
					{ name = "Balnazzar", note = "Se revela tras Dathrohan; controla mentes." },
				},
				dangers = { { text = "Ratas y abominaciones por las calles; los Cruzados Escarlata se agrupan mucho." } },
			},
			{
				name = "Lado muerto",
				bosses = {
					{ name = "Magistrate Barthilas", note = "Si tardas, huye y se cierra la puerta." },
					{ name = "Nerub'enkan" },
					{ name = "Baroness Anastari", note = "Posee a un jugador." },
					{ name = "Maleki the Pallid" },
					{ name = "Ramstein the Gorger", note = "Tras él llegan oleadas de abominaciones." },
					{ name = "Baron Rivendare", note = "Jefe final.", loot = { "Deathcharger's Reins" } },
				},
				dangers = {
					{ at = "Ramstein the Gorger", text = "Al morir Ramstein llegan oleadas de no-muertos: quedaos en la puerta." },
					{ at = "Baron Rivendare", text = "Los zigurats abren la puerta; enjambres de ratas en las calles." },
				},
			},
		},

	},
	---------------------------------------------------------------------
	-- Mazmorras nuevas de WoW Forever (datos de la comunidad; el orden y
	-- algunos nombres pueden cambiar entre parches)
	---------------------------------------------------------------------
	{
		id = "hallofthanes", only = "FOREVER", match = { "thane" },
		names = { "Hall of Thanes", "Sala de los Thanes", "Salón de los Thanes" },
		level = { 13, 18 }, zone = "Forjaz - Antigua Forjaz, bajo la Sala del Trono",
		entrance = { zone = { "Ironforge", "Forjaz" }, map = 1455, x = 31.0, y = 48.0 },
		tips = {
			"Desde la Sala del Trono baja por el pasillo de la izquierda hasta el fondo de la Antigua Forjaz.",
			"Mazmorra corta para niveles bajos: ideal para la primera misión de grupo en Dun Morogh.",
		},
		bosses = {
			{ name = "Faldrim Anvilmar", note = "Primer jefe: enano guardián, tanquéalo de espaldas al grupo." },
			{ name = "Magmatus", note = "Elemental de fuego: salid de los charcos de lava." },
			{ name = "Plunder", note = "Saqueador: no dejéis que se lleve a nadie lejos del grupo." },
			{ name = "Durgen Dirgehammer", note = "Jefe final: interrumpe sus cánticos." },
		},
		dangers = {
			{ text = "Pasillos estrechos con grupos que se enlazan: tira los grupos de uno en uno." },
		},
	},
	{
		id = "ruinsoflordaeron", only = "FOREVER", match = { "lordaeron" },
		names = { "Ruins of Lordaeron", "Ruinas de Lordaeron" },
		level = { 15, 20 }, zone = "Claros de Tirisfal - patio del castillo de Lordaeron",
		entrance = { zone = { "Tirisfal Glades", "Claros de Tirisfal" }, map = 1420, x = 71.6, y = 11.4 },
		tips = {
			"El portal está en la superficie, en el lado este del patio del castillo: no hace falta bajar a Entrañas.",
		},
		bosses = {
			{ name = "Witherfang", note = "Bestia: aplica sangrados, cura al tanque." },
			{ name = "The Baron", note = "Llama a sus siervos: controladlos." },
			{ name = "Lordaeron Captain", rare = true, note = "Raro, no siempre aparece." },
			{ name = "Viktor the Vile", note = "Lanza enfermedades: disipad si podéis." },
			{ name = "The Abandoned", note = "Golpe de área: separaos del tanque." },
			{ name = "Bjork", note = "Pega fuerte: el tanque usa defensivos." },
			{ name = "Rath'mael", note = "Jefe final." },
		},
		dangers = {
			{ text = "Muchos no-muertos lanzadores: interrumpe y no te separes del grupo." },
		},
	},
	{
		id = "excavationsite", only = "FOREVER", match = { "excavaci", "humedal", "wetland" },
		names = { "Excavation Site: Wetlands", "Excavación: Los Humedales", "Yacimiento: Los Humedales" },
		level = { 24, 29 }, zone = "Los Humedales - junto a Dun Algaz (sube a la izquierda de la Roca Thelgen)",
		entrance = { zone = { "Wetlands", "Los Humedales" }, map = 1437, x = 53.9, y = 65.4 },
		tips = {
			"La piedra de encuentro está abajo; el portal está arriba del camino sinuoso que sube a la izquierda de la Roca Thelgen.",
		},
		bosses = {
			{ name = "Saltspine", note = "Múrloc o crustáceo de agua salada: atención a sus aturdimientos." },
			{ name = "Shadetooth", note = "Bestia de las sombras: cura al tanque." },
			{ name = "Highland Horror", note = "Golpe de área: separaos." },
			{ name = "Relic Guardian", note = "Jefe final: guardián de la reliquia." },
		},
	},
	{
		id = "dalaran", only = "FOREVER", match = { "dalaran" },
		names = { "City of Dalaran", "Ciudad de Dalaran" },
		level = { 28, 33 }, zone = "Montañas de Alterac - alcantarillas de Dalaran (noroeste, junto al lago Lordamere)",
		entrance = { zone = { "Alterac Mountains", "Montañas de Alterac" }, map = 1416, x = 8.8, y = 59.6 },
		tips = {
			"Hace falta la Llave de las alcantarillas de Dalaran: basta con que la lleve un jugador para abrir la reja a todo el grupo.",
			"Alianza: cadena desde Costasur (Archimaga Modera). Horda: cadena desde Molino Tarren.",
			"Jefe secreto Lyn the Ignored: necesita el Tomo de Dalaran del Castillo de Colmillo Oscuro.",
		},
		bosses = {
			{ name = "Atrexis the Grave Knight", note = "Caballero no-muerto: el tanque de espaldas al grupo." },
			{ name = "Arcane Anomaly", note = "Explosiones arcanas: separaos." },
			{ name = "Fel Ancient", note = "Ancestro vil: salid del fuego vil." },
			{ name = "Mana Devourer", note = "Quema maná: los sanadores, lejos." },
			{ name = "Mana Elemental", note = "Interrumpe sus descargas." },
			{ name = "Unstable Sentinel", note = "Explota a poca vida: alejaos." },
			{ name = "Lyn the Ignored", rare = true, note = "Secreto: requiere el Tomo de Dalaran." },
			{ name = "Shade of the Archmage", note = "Jefe final." },
		},
		dangers = {
			{ text = "Muchos magos: interrumpe Polimorfia y Bola de fuego; los elementales arcanos pegan fuerte." },
		},
	},
	{
		id = "drownedcity", only = "FOREVER", match = { "drowned", "sumergid", "ahogad", "anegad" },
		names = { "The Drowned City", "La Ciudad Sumergida", "La Ciudad Anegada" },
		level = { 35, 40 }, zone = "Vega de Tuercespina - cueva submarina al oeste del Arrecife Vil",
		entrance = { zone = { "Stranglethorn Vale", "Vega de Tuercespina" }, map = 1434, x = 21.4, y = 27.9 },
		tips = {
			"La entrada es una cueva bajo el agua: lleva algo para respirar o nada directo sin pararte.",
		},
		bosses = {
			{ name = "Zul'Alai", note = "Trol: interrumpe sus maleficios." },
			{ name = "Var'Taka", note = "Golpe de área: separaos." },
			{ name = "Umbra", rare = true, note = "Raro." },
			{ name = "Captain Dreadrise", note = "Pirata no-muerto con tripulación: controla a los adds." },
			{ name = "Deathless Marrow", note = "Resucita: rematadlo rápido." },
			{ name = "Gill", rare = true, note = "Raro." },
			{ name = "Primeval Elemental", note = "Elemental de agua: salid de las mareas." },
			{ name = "Min'loth the Serpent", note = "Serpiente: veneno, cura al grupo." },
			{ name = "Zin'aka", note = "Jefe final." },
		},
	},
	{
		id = "kroldok", only = "FOREVER", match = { "kroldok" },
		names = { "Krol'dok Stronghold", "Bastión Krol'dok", "Fortaleza Krol'dok" },
		level = { 40, 45 }, zone = "Riverglades (zona nueva entre Crestagrana, las Estepas Ardientes y el Pantano de las Penas)",
		entrance = { zone = { "Riverglades" }, near = { 1433, 1428, 1435, 1418 }, x = 37.5, y = 37.5 },
		tips = {
			"Datos aún poco fiables: la primera vez que entres por la puerta el addon guardará la entrada exacta.",
		},
		bosses = {
			{ name = "Slavecrusher Grox", note = "Orden aproximado." },
			{ name = "Twilight Commander Zarmok" },
			{ name = "War Handler Ashka" },
			{ name = "Nar'gurk" },
			{ name = "Bossman Toof" },
			{ name = "Overlord Mugg", note = "Jefe final (por confirmar)." },
		},
	},
	{
		id = "alcazprison", only = "FOREVER", match = { "alcaz" },
		names = { "Alcaz Prison", "Prisión de Alcaz" },
		level = { 48, 53 }, zone = "Marjal Revolcafango - sótano de la isla de Alcaz (noreste)",
		entrance = { zone = { "Dustwallow Marsh", "Marjal Revolcafango" }, map = 1445, x = 75.0, y = 14.0 },
		tips = {
			"Overseer Wrex lleva la llave del resto de la prisión: es el primero.",
			"Zarla Ober es Blazeroar disfrazada: el combate final empieza al hablar con ella.",
		},
		bosses = {
			{ name = "Overseer Wrex", note = "Suelta la llave de las celdas." },
			{ name = "The Questioner", note = "Interrogador: interrumpe sus miedos." },
			{ name = "Tidemistress Ca'zass", note = "Naga: salid de las mareas." },
			{ name = "Katerina the Cleaner", note = "Golpes rápidos: el tanque con defensivos." },
			{ name = "Blazeroar", note = "Jefe final (disfrazada de Zarla Ober). Fuego en área." },
		},
	},
	{
		id = "blackmaw", only = "FOREVER", match = { "blackmaw", "faucesnegr", "fauce" },
		names = { "Blackmaw Hold", "Bastión Fauces Negras", "Fortaleza Fauces Negras" },
		level = { 55, 60 }, zone = "Azshara - túnel hacia Cuna del Invierno (piedra de encuentro en 39.6, 34.0)",
		entrance = { zone = { "Azshara", "Azshara" }, map = 1447, x = 38.7, y = 33.4 },
		tips = {
			"El túnel empieza en Azshara junto a la piedra de encuentro; el portal está más adentro.",
		},
		bosses = {
			{ name = "Withermaw" },
			{ name = "Impaan the Imprisoner", note = "Encierra a jugadores: liberadlos." },
			{ name = "Moontouched Wanderer", rare = true, note = "Raro." },
			{ name = "Elder Shaman Bloodmane", note = "Interrumpe sus curaciones y quita los tótems." },
			{ name = "Bonesnout the Unbroken", note = "Carga: no os pongáis detrás del sanador." },
			{ name = "Varrox Bleakhoof" },
			{ name = "Blackmaw Behemoth", note = "Golpe de área: separaos." },
			{ name = "Unbound Spirit", note = "Jefe final." },
		},
	},
	{
		id = "shaperterrace", only = "FOREVER", match = { "shaper", "terraza", "bancal", "modelador" },
		names = { "Shaper's Terrace", "Terraza del Modelador", "Bancal del Modelador" },
		level = { 58, 60 }, zone = "Cráter de Un'Goro - norte (escaleras desde 48.4, 8.6)",
		entrance = { zone = { "Un'Goro Crater", "Cráter de Un'Goro" }, map = 1449, x = 48.1, y = 6.1 },
		tips = {
			"Usa los cristales de poder de Un'Goro en algunos encuentros: guarda los que encuentres.",
		},
		bosses = {
			{ name = "Bolt", note = "Elemental del rayo: separaos." },
			{ name = "Cinder", note = "Elemental del fuego: salid del fuego." },
			{ name = "Snowtalon", note = "Escarcha: ralentiza, cura al tanque." },
			{ name = "Nanaya", note = "Jefe final." },
		},
	},
	---------------------------------------------------------------------
	-- Bandas clásicas
	---------------------------------------------------------------------
	{
		id = "moltencore", mapIDs = { 409 }, raid = true,
		names = { "Molten Core", "Núcleo de Magma" },
		level = { 60, 60 }, zone = "Montaña Roca Negra (portal en las Profundidades o con Lothos Riftwaker)",
		tips = {
			"Con la sintonización, Lothos Riftwaker (en la cadena de la Montaña Roca Negra) te lleva directo.",
			"Hay que apagar las 7 runas con Quintaesencia acuática para que aparezca Majordomo.",
			"Resistencia al fuego recomendada (sobre todo el tanque para Ragnaros).",
		},
		bosses = {
			{ name = "Lucifron", note = "Disipa la maldición y la Perdición inminente." },
			{ name = "Magmadar", note = "Miedo en área: Tótem de tremor o Furia de rabia." },
			{ name = "Gehennas", note = "Disipa la maldición de reducir curaciones." },
			{ name = "Garr", note = "Desterrad o tanquead los adds lejos: explotan al morir." },
			{ name = "Shazzrah", note = "Se teletransporta y quema maná: maldición de los magos." },
			{ name = "Baron Geddon", note = "Bomba viviente: aléjate del grupo." },
			{ name = "Golemagg the Incinerator", note = "Dos perros que no se pueden matar: tanques aparte." },
			{ name = "Sulfuron Harbinger", note = "Interrumpe a los sacerdotes que lo curan." },
			{ name = "Majordomo Executus", note = "Escudos de reflejo: para el daño mágico cuando los tengan." },
			{ name = "Ragnaros", note = "Golpe de Sulfuron derriba: cuerpo a cuerpo con resistencia al fuego." },
		},
	},
	{
		id = "onyxia", mapIDs = { 249 }, raid = true,
		names = { "Onyxia's Lair", "Guarida de Onyxia" },
		level = { 60, 60 }, zone = "Marjal Revolcafango - Guarida de Onyxia (sureste)",
		tips = { "Hace falta el Amuleto de Fuego de Drakefire (sintonización)." },
		bosses = {
			{ name = "Onyxia", note = "Fase 2 en el aire: alejaos de su frente (Aliento profundo). Fase 3: miedo y crías." },
		},
		dangers = {
			{ at = "Onyxia", text = "Los huevos de los lados sueltan crías si los pisas: no os acerquéis a las paredes." },
		},
	},
	{
		id = "zulgurub", mapIDs = { 309 }, raid = true,
		names = { "Zul'Gurub", "Zul'Gurub" },
		level = { 60, 60 }, zone = "Vega de Tuercespina - noreste",
		tips = { "Banda de 20. Mata a los sumos sacerdotes antes de Hakkar: cada uno le quita un poder." },
		bosses = {
			{ name = "High Priestess Jeklik", note = "Murciélagos y bombas de fuego: tanque cerca de la pared." },
			{ name = "High Priest Venoxis", note = "Nubes de veneno: salid y disipad." },
			{ name = "High Priestess Mar'li", note = "Arañas: matad las crías antes de que crezcan." },
			{ name = "Bloodlord Mandokir", note = "Si te mira, deja de moverte y de atacar." },
			{ name = "Edge of Madness", optional = true, note = "Opcional: se invoca con el Cebo de Barro (uno de cuatro jefes)." },
			{ name = "High Priest Thekal", note = "Matad a los tres a la vez o resucitan." },
			{ name = "Gahz'ranka", optional = true, note = "Opcional: se pesca con el Cebo de Pesca de Gahz'ranka." },
			{ name = "High Priestess Arlokk", note = "Pantera invisible: estad juntos." },
			{ name = "Jin'do the Hexxer", optional = true, note = "Opcional: matad los tótems de maleficio." },
			{ name = "Hakkar", note = "Jefe final: Sangre envenenada para cancelar su drenaje." },
		},
	},
	{
		id = "blackwinglair", mapIDs = { 469 }, raid = true,
		names = { "Blackwing Lair", "Guarida Alanegra" },
		level = { 60, 60 }, zone = "Montaña Roca Negra - por la Cumbre de Roca Negra",
		tips = { "Se entra por lo alto de la Cumbre de Roca Negra (sintonización: Sello de Ascensión / misión)." },
		bosses = {
			{ name = "Razorgore the Untamed", note = "Controla a Razorgore y destruye los huevos." },
			{ name = "Vaelastrasz the Corrupt", note = "Daño muy alto: rotación de tanques." },
			{ name = "Broodlord Lashlayer", note = "Las trampas suprimen: desactivadlas antes." },
			{ name = "Firemaw", note = "Resistencia al fuego y cambiad de sitio para quitar la pila." },
			{ name = "Ebonroc", note = "Sombra de Ebonroc: cambiad de tanque." },
			{ name = "Flamegor", note = "Enfurece: Disparo tranquilizante." },
			{ name = "Chromaggus", note = "Alientos aleatorios: tapad la línea de visión." },
			{ name = "Nefarian", note = "Llamadas de clase: adaptad la posición." },
		},
	},
	{
		id = "aq20", mapIDs = { 509 }, raid = true,
		names = { "Ruins of Ahn'Qiraj", "Ruinas de Ahn'Qiraj" },
		level = { 60, 60 }, zone = "Silithus - puertas de Ahn'Qiraj (sur)",
		bosses = {
			{ name = "Kurinnaxx", note = "Arena movediza: cambiad de tanque con la herida." },
			{ name = "General Rajaxx", note = "Oleadas de tropas antes del general." },
			{ name = "Moam", note = "Quemad su maná o se convierte en piedra con adds." },
			{ name = "Buru the Gorger", note = "Persigue a un jugador: romped huevos junto a él." },
			{ name = "Ayamiss the Hunter", note = "En el aire al principio: daño a distancia." },
			{ name = "Ossirian the Unscarred", note = "Usad los cristales para cambiar su debilidad." },
		},
	},
	{
		id = "aq40", mapIDs = { 531 }, raid = true,
		names = { "Temple of Ahn'Qiraj", "Templo de Ahn'Qiraj" },
		level = { 60, 60 }, zone = "Silithus - Templo de Ahn'Qiraj (sur)",
		bosses = {
			{ name = "The Prophet Skeram", note = "Copias: matad las ilusiones y controlad las mentes." },
			{ name = "Silithid Royalty", optional = true, note = "Opcional: tres bichos; el último en morir deja su efecto." },
			{ name = "Battleguard Sartura", note = "Torbellino: aturdid a los guardias." },
			{ name = "Fankriss the Unyielding", note = "Matad las larvas antes de que lleguen." },
			{ name = "Viscidus", optional = true, note = "Opcional: congelar y romper con golpes cuerpo a cuerpo." },
			{ name = "Princess Huhuran", note = "Resistencia a la naturaleza; enfurece al 30 %." },
			{ name = "Twin Emperors", note = "Vek'lor (magia) y Vek'nilash (físico): cambian de sitio." },
			{ name = "Ouro", optional = true, note = "Opcional: salid de los barridos y de la arena." },
			{ name = "C'Thun", note = "Jefe final: separaos (rayo ocular en cadena)." },
		},
	},
	{
		id = "naxxramas", mapIDs = { 533 }, raid = true,
		names = { "Naxxramas", "Naxxramas" },
		level = { 60, 60 }, zone = "Tierras de la Peste del Este - Bosque de la Plaga (necrópolis flotante)",
		entrance = { zone = { "Eastern Plaguelands", "Tierras de la Peste del Este" }, map = 1423, x = 36.5, y = 23.5 },
		tips = { "Se entra por la aguja de teletransporte del centro del Bosque de la Plaga (sintonización en la Capilla de la Esperanza de la Luz)." },
		wings = {
			{
				name = "Arácnido",
				bosses = {
					{ name = "Anub'Rekhan", note = "Enjambre de langostas: corred en círculo." },
					{ name = "Grand Widow Faerlina", note = "Sacrificad adoradores para quitarle el enfurecer." },
					{ name = "Maexxna", note = "Envoltura en la pared: liberad a los envueltos." },
				},
			},
			{
				name = "Peste",
				bosses = {
					{ name = "Noth the Plaguebringer", note = "Disipad la maldición; fase de esqueletos." },
					{ name = "Heigan the Unclean", note = "La danza: seguid las zonas seguras." },
					{ name = "Loatheb", note = "Solo se puede curar un momento: esporas por turnos." },
				},
			},
			{
				name = "Militar",
				bosses = {
					{ name = "Instructor Razuvious", note = "Lo tanquean los aprendices con control mental." },
					{ name = "Gothik the Harvester", note = "Dos lados: vivos y muertos." },
					{ name = "The Four Horsemen", note = "Cuatro jinetes: rotación de tanques por las marcas." },
				},
			},
			{
				name = "Ensamblaje",
				bosses = {
					{ name = "Patchwerk", note = "Golpes de odio: tres tanques con mucha vida." },
					{ name = "Grobbulus", note = "Inyección mutante: sal del grupo." },
					{ name = "Gluth", note = "Retrasad a los zombis." },
					{ name = "Thaddius", note = "Cambio de polaridad: + con + y - con -." },
				},
			},
			{
				name = "Guarida de Escarcha",
				bosses = {
					{ name = "Sapphiron", note = "Bloque de hielo: esconderse tras los bloques." },
					{ name = "Kel'Thuzad", note = "Jefe final: interrumpid la Descarga de Escarcha." },
				},
			},
		},
	},
}

-- Índices de búsqueda
-- Las mazmorras exclusivas de un cliente solo se listan en ese cliente
do
	local list = {}
	for _, d in ipairs(ns.StaticDungeons) do
		if not d.only or d.only == TS.FLAVOR then table.insert(list, d) end
	end
	ns.StaticDungeons = list
end
ns.StaticByMapID = {}
ns.StaticByName = {}
ns.StaticByID = {}
for _, d in ipairs(ns.StaticDungeons) do
	ns.StaticByID[d.id] = d
	for _, id in ipairs(d.mapIDs or {}) do ns.StaticByMapID[id] = d end
	for _, n in ipairs(d.names or {}) do ns.StaticByName[ns.Norm(n)] = d end
end
