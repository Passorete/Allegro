-- DungeonGuide - Datos de referencia de las mazmorras clásicas.
--
-- El addon obtiene jefes, posiciones en el mapa y botín directamente del
-- Diario de encuentros del cliente (siempre exacto y en tu idioma). Estos
-- datos lo COMPLEMENTAN: consejos, zonas peligrosas, orden recomendado y,
-- si el cliente no tiene datos del Diario para una mazmorra, una lista de
-- jefes y botín destacado de referencia.
--
-- Formato:
--   mapIDs  = IDs de instancia (8º valor de GetInstanceInfo()).
--   names   = { inglés, español }
--   level   = { mín, máx } (orientativo; Forever puede ajustarlo)
--   zone    = dónde está la entrada
--   tips    = consejos generales (paso "Entrada")
--   bosses  = jefes en orden recomendado { name (inglés), rare, note, loot }
--   dangers = { at = "Jefe hacia el que vas" (nil = general), text = "..." }
--   wings   = alas con sus propios bosses/dangers (Monasterio, La Masacre...)
--
-- Puedes añadir mazmorras nuevas de Forever copiando una entrada.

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
			{ name = "Kresh", note = "Tortuga del río, opcional. Pega fuerte pero es lenta.", loot = { "Kresh's Back", "Worn Turtle Shell Shield" } },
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
			{ name = "Cookie", note = "Opcional, junto al barco.", loot = { "Cookie's Tenderizer", "Cookie's Stirring Rod" } },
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
			{ name = "Baron Aquanis", note = "Aparece al activar el orbe (misión)." },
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
}

-- Índices de búsqueda
ns.StaticByMapID = {}
ns.StaticByName = {}
for _, d in ipairs(ns.StaticDungeons) do
	for _, id in ipairs(d.mapIDs or {}) do ns.StaticByMapID[id] = d end
	for _, n in ipairs(d.names or {}) do ns.StaticByName[ns.Norm(n)] = d end
end
