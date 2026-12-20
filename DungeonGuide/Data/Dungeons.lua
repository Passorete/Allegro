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
--   bosses   = jefes en orden recomendado { name (inglés), rare, optional, note, tactic, loot }
--              note = dónde está (si falta se usa la del mapa); tactic = cómo se hace el combate
--   quests   = misiones { name, side ("A" Alianza, "H" Horda, nil las dos), from = quién y dónde, text }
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
		id = "hallofthanes", mapIDs = { 3065 }, only = "FOREVER", match = { "thane" },
		names = { "Hall of Thanes", "Sala de los Thanes", "Salón de los Thanes" },
		level = { 13, 18 }, zone = "Forjaz - Antigua Forjaz, bajo la Sala del Trono",
		entrance = { zone = { "Ironforge", "Forjaz" }, map = 1455, x = 31.0, y = 48.0 },
		tips = {
			"Desde la Sala del Trono baja por el pasillo de la izquierda hasta el fondo de la Antigua Forjaz.",
			"La puerta del norte solo se abre con Saqueo muerto: ve por el ala este hasta la cueva de los Hierro Negro.",
			"Infurnus aparece en el juego como Magmatus.",
			"Dentro hay un Ghostly Attendant que da la misión An Ancient Grudge.",
			"Recoge las Dwarven Heirlooms que veas por el camino: piden 8 para Important Heirlooms.",
			"Una limpieza completa suele llevar unos 35 minutos.",
		},
		quests = {
			{ name = "An Ancient Grudge", from = "Ghostly Attendant, dentro de la mazmorra" },
			{ name = "Important Heirlooms", from = "Thom Filch, Forjaz 32.5, 44.7", text = "8 Dwarven Heirlooms" },
			{ name = "The Restless Dead", side = "A", from = "Afadra Dunwall, Forjaz 33.2, 48.0" },
			{ name = "Old Ironforge Incursion", side = "A", from = "Earthseer Farsen, Dun Morogh 64.8, 58.4", text = "la cabeza de Durgen Dirgehammer" },
		},
		bosses = {
			{ name = "Faldrim Anvilmar", tactic = "Maldición de Anvilmar: -20 % de velocidad de ataque y de lanzamiento. Quítala si puedes y no alargues el combate.",
				loot = { "Spiritwraith Drape", "Aetherwisp Bracers", "Ephemeral Choker" } },
			{ name = "Infurnus",
				loot = { "Fang of Magmatus", "Kindlegem Girdle", "Flamefist Grips" } },
			{ name = "Plunder", tactic = "Gólem: su muerte abre la puerta del norte hacia el último jefe.",
				loot = { "Golemguard Chest", "Treads of the Protector Golem", "Golemheart Stave" } },
			{ name = "Durgen Dirgehammer", tactic = "Último jefe. Su cabeza es para Old Ironforge Incursion (Alianza).",
				loot = { "Robes of the Disgraced Thane", "Direhammer Leggings", "Durgen's Crescent Axe" } },
		},
		dangers = {
			{ text = "Pasillos estrechos con grupos que se enlazan: tira los grupos de uno en uno." },
		},
	},
	{
		id = "ruinsoflordaeron", mapIDs = { 2999 }, only = "FOREVER", match = { "lordaeron" },
		names = { "Ruins of Lordaeron", "Ruinas de Lordaeron" },
		level = { 15, 22 }, zone = "Claros de Tirisfal - patio del castillo de Lordaeron",
		entrance = { zone = { "Tirisfal Glades", "Claros de Tirisfal" }, map = 1420, x = 71.6, y = 11.4 },
		tips = {
			"El portal está en la superficie, en el lado este del patio del castillo: no hace falta bajar a Entrañas.",
			"El Carnicero aparece en el juego como El barón: suelta la Abominable Head, que empieza Unending Torment (Horda, nivel 15).",
			"Alianza: guarda las insignias ensangrentadas que caen dentro (10 para Bloodied Insignia).",
		},
		quests = {
			{ name = "Abominable Creatures", from = "Captain Truman", text = "la cabeza de El barón" },
			{ name = "Unending Torment", side = "H", from = "Master Apothecary Faranell, Entrañas 48.8, 69.5", text = "cadena que empieza con la Abominable Head" },
			{ name = "A Frightened Request", side = "H", from = "Tabitha Heartweaver, Bosque de Argénteos 44.5, 42.9" },
			{ name = "Bloodied Insignia", side = "A", from = "General Marcus Jonathan, Ventormenta", text = "10 insignias" },
		},
		bosses = {
			{ name = "Witherfang", tactic = "Araña: Veneno sanguijuela (disípalo) y crías de araña; mátalas con área.",
				loot = { "Witherbite Bracers", "Segmented Spider Leg", "Atrophic Girdle" } },
			{ name = "The Butcher", tactic = "Explosión mental, Noqueo (empuja y aturde) y Pisotón. Llegan Fallen Berserkers: el tanque los recoge. Suelta la Abominable Head.",
				loot = { "Leftover Abomination Skin", "Meathook Slicer", "Abomination Bones" } },
			{ name = "Viktor the Vile", tactic = "Veneno sanguijuela y un Skeletal Mage que lanza Maldición de agonía: mata primero al mago.",
				loot = { "Vileblood Scimitar", "Bloodied Chestwraps", "Vilewalkers" } },
			{ name = "The Abandoned", tactic = "Además de Drenar vida lanza Nova de escarcha y Gélido (ralentiza): los cuerpo a cuerpo, atentos.",
				loot = { "Rotmender's Leggings", "Scepter of the Abandoned", "Grip of Fear" } },
			{ name = "Bjork", tactic = "Golpe poderoso lanza al tanque: espalda a una pared. Escudo antimagia 3 s (no gastes hechizos) y necrófagos de refuerzo.",
				loot = { "Bonerust Leggings", "Tuskwrap Belt", "Corpse Chopper" } },
			{ name = "Rath'mael", tactic = "Escudo de fuego y Fogonazo.",
				loot = { "Coldspire Staff", "Mirror of Rath'mael", "Rotmender's Treads" } },
			{ name = "Lordaeron Captain", rare = true },
		},
		dangers = {
			{ text = "Muchos no-muertos lanzadores: interrumpe y no te separes del grupo." },
			{ at = "The Abandoned", text = "Su Drenar vida cura mucho si nadie lo interrumpe." },
			{ at = "Rath'mael", text = "Fogonazo: los lanzadores a distancia, repartidos y listos para moverse." },
		},
	},
	{
		id = "excavationsite", mapIDs = { 2998 }, only = "FOREVER", match = { "excavaci", "humedal", "wetland" },
		names = { "Excavation Site: Wetlands", "Excavación: Los Humedales", "Yacimiento: Los Humedales" },
		level = { 24, 29 }, zone = "Los Humedales - junto a Dun Algaz (sube a la izquierda de la Roca Thelgen)",
		entrance = { zone = { "Wetlands", "Los Humedales" }, map = 1437, x = 53.9, y = 65.4 },
		tips = {
			"La piedra de encuentro está abajo; el portal está arriba del camino sinuoso que sube a la izquierda de la Roca Thelgen.",
			"Horror de las Tierras Altas solo hace falta para Horrors in the Highland: suelta la Horrible Rootcore.",
			"El grupo de buscar grupo la pone en 26-33; Blizzard la anuncia para 24-29.",
		},
		quests = {
			{ name = "Prehistoric Prism", from = "Prospector Whelgar, Los Humedales 38.8, 52.3" },
			{ name = "Horrors in the Highland", side = "A", from = "Rethiel the Greenwarden, Los Humedales 56.3, 40.4", text = "Horrible Rootcore de Highland Horror" },
			{ name = "Highland Hides", side = "A", from = "James Halloran, Menethil" },
			{ name = "Open the Maw", side = "H", from = "Deathstalker Agent, Los Humedales 51.5, 59.3" },
			{ name = "Changing Tastes", side = "H", from = "Borstan, Orgrimmar" },
			{ name = "Titan Relic (cadena)", text = "cadenas de reliquias titánicas para las dos facciones" },
		},
		bosses = {
			{ name = "Saltspine", loot = { "Supple Bellyskin Leggings", "Glinteye Slippers", "Saltscale Girdle" } },
			{ name = "Shadetooth", loot = { "Raptorclaw Greaves", "Raptor's Gaze", "Garb of Florid Feathers" } },
			{ name = "Highland Horror", optional = true, tactic = "Solo para la misión de la Alianza Horrors in the Highland (Horrible Rootcore)." },
			{ name = "Relic Guardian",
				loot = { "Ring of Power Regulation", "Reliquary Mantle", "Golemsight Long Gun" } },
		},
	},
	{
		id = "dalaran", mapIDs = { 2959 }, only = "FOREVER", match = { "dalaran" },
		names = { "City of Dalaran", "Ciudad de Dalaran" },
		level = { 28, 35 }, zone = "Montañas de Alterac - alcantarillas de Dalaran (noroeste, junto al lago Lordamere)",
		entrance = { zone = { "Alterac Mountains", "Montañas de Alterac" }, map = 1416, x = 8.8, y = 59.6 },
		tips = {
			"Hace falta la Llave de las alcantarillas de Dalaran: basta con que la lleve un jugador para abrir la reja a todo el grupo.",
			"Alianza: cadena desde Costasur (Archimaga Modera). Horda: cadena desde Molino Tarren; su entrada está en el Bosque de Argénteos 69.6, 46.1.",
			"Jefe secreto Lyn the Ignored: mata a Arugal en el Castillo de Colmillo Oscuro y pulsa el libro de su mesa (Black Tome). Úsalo en el Ambermill Leyline Focus (Bosque de Argénteos 63.4, 64.3) para obtener el Tome of Dalaran y úsalo en la sala sin salida de las alcantarillas. El tomo no se gasta.",
			"Mata los restos arcanos por el camino: Starving Arcane pide 8 de cada tipo.",
		},
		quests = {
			{ name = "Heart of Disruption", from = "Image of Archmage Modera, Bosque de Argénteos 68.6, 45.2" },
			{ name = "Opportunistic Education" },
			{ name = "Starving Arcane", text = "8 restos de cada tipo" },
			{ name = "A Green Sample", side = "A", from = "Shylamiir, Ventormenta" },
			{ name = "Power Overwhelming", side = "A", from = "High Sorcerer Andromath, Ventormenta", text = "Mana Elemental" },
			{ name = "Source of Power", side = "H", from = "Doctor Martin Felben, Entrañas", text = "6 Cracked Sentry Cores" },
			{ name = "The Grave Knight", side = "H", from = "Melisara, Molino Tarren", text = "Atrexis the Grave Knight" },
		},
		bosses = {
			{ name = "Atrexis the Grave Knight", loot = { "Bonebinder's Signet", "Gravespike Repeater", "Graveweave Bindings" } },
			{ name = "Lyn the Ignored", optional = true,
				loot = { "Tendonscraper Dagger", "Bonepile Gaze", "Cartilage Shapers" } },
			{ name = "Arcane Anomaly",
				loot = { "Runemender's Seal", "Ephemeral Grips", "Mana-Warped Chain Shirt" } },
			{ name = "Mana Devourer", loot = { "Spine of the Devourer", "Manascale Treads", "Slitherwrap Girdle" } },
			{ name = "Fel Ancient", loot = { "Blightleaf Rope", "Felbough Arm", "Garb of Fallen Felbark" } },
			{ name = "Mana Elemental", tactic = "Lo piden en Power Overwhelming (Alianza).",
				loot = { "Drape of Shifting Energy", "Violet Sorcerer's Robes", "Wand of Mana Concentration" } },
			{ name = "Unstable Sentinel", tactic = "Suelta Cracked Sentry Cores para Source of Power (Horda).",
				loot = { "Guardian's Dualblade", "Refractory Scaleguards", "Unstable Crystalline Shoulderpads" } },
			{ name = "Shade of the Archmage",
				loot = { "Violet Sorcerer's Mantle", "Ponderous Orb", "Archmagister's Faceted Pendant" } },
		},
		dangers = {
			{ text = "Muchos magos: interrumpe Polimorfia y Bola de fuego; los elementales arcanos pegan fuerte." },
		},
	},
	{
		id = "drownedcity", mapIDs = { 2970 }, only = "FOREVER", match = { "drowned", "sumergid", "ahogad", "anegad" },
		names = { "The Drowned City", "La Ciudad Sumergida", "La Ciudad Anegada" },
		level = { 35, 40 }, zone = "Vega de Tuercespina - cueva submarina al oeste del Arrecife Vil",
		entrance = { zone = { "Stranglethorn Vale", "Vega de Tuercespina" }, map = 1434, x = 21.4, y = 27.9 },
		tips = {
			"La entrada es una cueva bajo el agua: lleva algo para respirar o nada directo sin pararte.",
			"Las dos Perlas brillantes (tras Var'Taka y tras Alzapavor) bajan la barrera hacia el resto de la ciudad.",
			"Pega fuerte incluso tras el ajuste del 9 de noviembre: lleva tanque y sanador de nivel 40 o cerca.",
			"Mata a los piratas Saltseer al pasar: piden 10 Voodoo-Infused Artifacts y 3 Coroners.",
			"Haz las cuatro tablillas según pasas junto a ellas; separarse para buscarlas hace perder tiempo.",
			"Los enemigos tardan 2 horas en reaparecer: un wipe tras limpiar mucho no te hace empezar de cero.",
		},
		quests = {
			{ name = "Shady Saltseers", from = "Krazek, Bahía del Botín 27.0, 77.2", text = "10 Voodoo-Infused Artifacts" },
			{ name = "The Saltseer Captain", from = "Krazek, Bahía del Botín 27.0, 77.2", text = "3 Saltseer Coroners y Captain Dreadrise" },
			{ name = "Ancient Gurubashi Idol", from = "Mazu'kon, Mulgore 32.5, 20.7", text = "ídolo que suelta Deathless Marrow" },
			{ name = "Ancient Gurubashi Secrets", from = "Archmage Timear, Dalaran" },
			{ name = "The Only Good Brinescale...", side = "H", from = "Commander Aggro'gosh, Grom'gol 32.2, 28.8", text = "mata a Var'Taka" },
			{ name = "The Drowned City", side = "H", from = "Kin'weelay", text = "calcos de las cuatro tablillas" },
			{ name = "Take Two With Water", side = "A", from = "Loremaster Dibbs, Costasur 50.5, 57.1" },
			{ name = "Magics of the Drowned City", side = "A", from = "Loremaster Dibbs, Costasur 50.5, 57.1", text = "5 I'lalai Fetishes" },
		},
		bosses = {
			{ name = "Zul'Alai", loot = { "Oathbound Bracers", "Berserker Shackles" } },
			{ name = "Gill", rare = true, loot = { "Gill's Gills" } },
			{ name = "Var'Taka", tactic = "Lo pide The Only Good Brinescale... (Horda). Tras él hay una de las dos Perlas brillantes.",
				loot = { "Harpoon of Command", "Brinebelly Leggings" } },
			{ name = "Primeval Elemental", optional = true },
			{ name = "Pyromancer Braxton", rare = true },
			{ name = "Captain Dreadrise", tactic = "Desde el 16 de noviembre se le puede aturdir. Cuenta para The Saltseer Captain.",
				loot = { "Frosty Blunderbuss", "Dreadfrost Saber" } },
			{ name = "Deathless Guardians", tactic = "Deathless Marrow: Sorcerer (interrumpe Bola de fuego), Watcher (Carga) y Guardian (Golpe con escudo). Mata primero al Sorcerer.",
				loot = { "Knucklebone Ring", "Viscera Spaulders", "Bloodspine Staff", "Ancient Gurubashi Idol" } },
			{ name = "Min'loth the Serpent",
				loot = { "Serpentbane Crown", "Maw of Min'loth", "Ritual-Binder's Gloves" } },
		},
		dangers = {
			{ text = "Grupos de lanzadores y nagas que pegan fuerte: tirones pequeños." },
			{ at = "Deathless Guardians", text = "Tres enemigos a la vez: decide antes quién controla a quién." },
		},
	},
	{
		id = "kroldok", mapIDs = { 3039 }, only = "FOREVER", match = { "kroldok" },
		names = { "Krol'dok Stronghold", "Bastión Krol'dok", "Fortaleza Krol'dok" },
		level = { 40, 45 }, zone = "Riverglades (zona nueva entre Crestagrana, las Estepas Ardientes y el Pantano de las Penas)",
		entrance = { zone = { "Riverglades" }, near = { 1433, 1428, 1435, 1418 }, x = 37.5, y = 37.5 },
		tips = {
			"La entrada es la cueva a la izquierda de la piedra de encuentro (hacia 37.5, 38.3 de Riverglades).",
			"En el puente: primero al noroeste hasta Nar'gurk; luego vuelve y cruza hacia el noreste.",
			"Lleva 4 Thick Leather y 12 Iron Bars: Key Ingredients te da la Krol'dok Compound Key, una llave que conservas y que abre con Abrir.",
			"Mata a los sectarios del Martillo Crepuscular: sueltan las orejas (15) y los brazaletes (8) de dos misiones; los brazaletes caen bastante menos.",
			"Placa para tanques: Nar'gurk suelta piezas del conjunto Krol'dok Battlegear (5 piezas, bonus de Defensa a las 3).",
			"La primera vez que entres por la puerta el addon guardará la entrada exacta.",
		},
		quests = {
			{ name = "Eye of Mugg", side = "A", from = "Demar Brant, Farholde Keep 66.7, 81.0", text = "a elegir Rock on Stick, Bigger Rock on Bigger Stick o Stick No Rock" },
			{ name = "Eye of Mugg", side = "H", from = "Krom'rosh, Rog'mar 59.4, 45.7", text = "a elegir Rock on Stick, Bigger Rock on Bigger Stick o Stick No Rock" },
			{ name = "Tome of Twilight", side = "A", from = "Ashe Amberhall, Farholde Keep 66.7, 81.1", text = "mata a Nar'gurk; Twilight Initiate's Belt o Torn Cultist Cloak" },
			{ name = "Tome of Twilight", side = "H", from = "Tran'gul, Rog'mar 59.5, 44.0", text = "mata a Nar'gurk; Indoctrinated Choker o Convert's Bindings" },
			{ name = "Key Ingredients", side = "A", from = "Alphonse Dumas, 64.4, 82.0", text = "4 Thick Leather + 12 Iron Bars: Krol'dok Compound Key" },
			{ name = "Key Ingredients", side = "H", from = "Kreza Darkthorn, Rog'mar 59.9, 46.0", text = "4 Thick Leather + 12 Iron Bars: Krol'dok Compound Key" },
			{ name = "Krol'dok Moulding", side = "A", text = "empieza con un objeto que suelta Tunk" },
			{ name = "A Token of Vengeance", from = "Da'grosh, 33.4, 38.0", text = "15 Cultist Ears" },
			{ name = "Twilight Mementos", from = "Sergeant Riftan, 30.7, 49.0", text = "8 Twilight Bangles" },
			{ name = "Vengeance of the Highborne", from = "Ranath Nightstride, Dalaran (Runeweaver Lounge 17.9, 66.0)", text = "mata a Zalfan Moonshadow" },
		},
		bosses = {
			{ name = "Slavecrusher Grox", loot = { "Chain of Binding", "Slavecrusher Scepter" } },
			{ name = "Twilight Commander Zarmok",
				loot = { "Shadecaster's Leggings", "Shadowlight Athame" } },
			{ name = "Handler Ashka", optional = true, loot = { "War Handler's Gaze" } },
			{ name = "Tunk", optional = true, tactic = "Suelta el objeto que empieza Krol'dok Moulding (Alianza)." },
			{ name = "Zalfan Moonshadow", optional = true, tactic = "Lo pide Vengeance of the Highborne (Dalaran)." },
			{ name = "Nar'gurk", tactic = "Suelta el Tome of Twilight y piezas del conjunto Krol'dok Battlegear (placa de tanque).",
				loot = { "Krol'dok Warplate Helmet", "Krol'dok Warplate Chest" } },
			{ name = "Bossman Toof", optional = true, loot = { "Big-Belly Belt", "Band of Bossman" } },
			{ name = "Overseer Mugg", tactic = "Suelta el Eye of Mugg (misión de las dos facciones).",
				loot = { "Mugg's Jabber" } },
		},
		dangers = {
			{ at = "Nar'gurk", text = "El jugador con la mente controlada ataca al grupo: bájalo a media vida, sin matarlo." },
			{ at = "Overseer Mugg", text = "Salto a tres jugadores: nadie junto a otro." },
		},
	},
	{
		id = "alcazprison", mapIDs = { 2994 }, only = "FOREVER", match = { "alcaz" },
		names = { "Alcaz Prison", "Prisión de Alcaz" },
		level = { 48, 53 }, zone = "Marjal Revolcafango - sótano de la isla de Alcaz (noreste)",
		entrance = { zone = { "Dustwallow Marsh", "Marjal Revolcafango" }, map = 1445, x = 75.0, y = 14.0 },
		tips = {
			"La llave de Sobrestante Wrex (Overseer's Keyring) abre la puerta cerrada hacia Katerina.",
			"Zarla Ober es Rugellama disfrazada: el combate empieza al hablar con ella.",
			"Habla con Mason Connery en la sala de Rugellama antes de ir a por El Interrogador, o perderás su misión (The Man in the Iron Chains).",
			"El Interrogador suelta la Ornate Shackle Key.",
		},
		quests = {
			{ name = "A Bit of Wet Work", text = "las dos facciones" },
			{ name = "The Secret Prison", side = "A", from = "Sully McCleary, Theramore" },
			{ name = "The Dragon's Journal", side = "A", from = "Sully McCleary, Theramore", text = "Zarla's Journal de Rugellama" },
			{ name = "A Little Payback", side = "H", from = "Sergeant Ulka, Marjal Revolcafango 70.4, 19.0" },
			{ name = "No Orc Left Behind", side = "H", from = "Sergeant Ulka, Marjal Revolcafango 70.4, 19.0", text = "Commander Folkar está en las celdas" },
			{ name = "The Honor of the Kor'kron", side = "H", from = "Sergeant Ulka, Marjal Revolcafango 70.4, 19.0" },
			{ name = "The Man in the Iron Chains", from = "Mason Connery, dentro de la prisión", text = "habla con él antes de matar a El Interrogador" },
		},
		bosses = {
			{ name = "Tidemistress Ca'zass", tactic = "Sus Strashaz Enchantresses también lanzan Descarga de escarcha en salva. Sal de la Ventisca. Su cabeza sirve para misiones.",
				loot = { "Tidesong Wand", "Seascale Bracers", "Cloak of the Tidemistress" } },
			{ name = "Overseer Wrex", tactic = "Golpe mortal: -50 % de sanación recibida en el tanque. Suelta la Overseer's Keyring.",
				loot = { "Alcaz Willcrusher", "Grips of Control", "Wrex's Pinky Ring" } },
			{ name = "Katerina the Cleaner", tactic = "Dos Alcaz Chaplains la curan: contrólalos o mátalos e interrumpe. Aliento de llamas frontal y miedo.",
				loot = { "Katerina's Shanker", "Cutthroat Chestguard", "Sentimental Locket" } },
			{ name = "Commander Folkar", optional = true, tactic = "Prisionero en las celdas para No Orc Left Behind (Horda)." },
			{ name = "Blazeroar", tactic = "Al 20 % se convierte en dragón: fuego frontal y casi inmune al fuego (los magos de fuego, cambiad de escuela). Suelta Zarla's Journal.",
				loot = { "Zarla's Snack Pouch", "Beastbond Robe", "Defias Enforcer's Legguards" } },
			{ name = "The Questioner", tactic = "Desgarrar (sangrado) e interrumpe Drenar vida. Suelta la Ornate Shackle Key.",
				loot = { "Defias Enforcer's Shoulderpads", "Girdle of Extracted Answers", "Fingerbreaker Stamp" } },
		},
		dangers = {
			{ at = "Overseer Wrex", text = "Si no vacías las tres celdas, sus guardias entran en el combate." },
			{ at = "Blazeroar", text = "Fase de dragón al 20 %: todos fuera del frontal." },
			{ at = "The Questioner", text = "No lo mates sin haber hablado con Mason Connery." },
		},
	},
	{
		id = "blackmaw", mapIDs = { 2974 }, only = "FOREVER", match = { "blackmaw", "faucesnegr", "fauce" },
		names = { "Blackmaw Hold", "Bastión Fauces Negras", "Fortaleza Fauces Negras" },
		level = { 55, 60 }, zone = "Azshara - túnel hacia Cuna del Invierno (piedra de encuentro en 39.6, 34.0)",
		entrance = { zone = { "Azshara", "Azshara" }, map = 1447, x = 38.7, y = 33.4 },
		tips = {
			"El túnel empieza en Azshara junto a la piedra de encuentro (la cueva con cabeza de oso); el portal está más adentro.",
			"Bajo tierra el mapa no cambia de planta solo: usa los botones de planta del mapa de ruta.",
			"Blackmaw Reclamation pide reputación Neutral con los Fauces de Madera.",
		},
		quests = {
			{ name = "Claws That Rend, Tusks That Gore", from = "Ogtinc, Azshara 42.4, 42.6", text = "Claws of the Great Bear y Tusks of the Unbroken" },
			{ name = "Blackmaw Reclamation", from = "Gatekeeper Rageroar, Ursolan 42.4, 20.2", text = "Neutral con los Fauces de Madera" },
			{ name = "Blackmaw Magic", side = "A", from = "Archmage Timear" },
			{ name = "Blackmaw Magic", side = "H", from = "Muln Earthfury" },
			{ name = "Blackmaw Pouches", from = "Ekkal" },
		},
		bosses = {
			{ name = "Withermaw", tactic = "Gusanos de carne: área. Rugido intimidante paraliza al tanque y asusta al resto: ten un segundo tanque preparado. Suelta Claws of the Great Bear.",
				loot = { "Cloak of the Fleshborer", "Bloodfur Bulwark", "Withering Grips" } },
			{ name = "Impaan the Imprisoner", optional = true, tactic = "Interrumpe Invocar. Es casi inmune mientras vivan los diablillos: mátalos con área.",
				loot = { "Flameslash Crescent", "Robes of Dark Summons", "Impish Chain Hood" } },
			{ name = "Bonesnout the Unbroken", tactic = "Carga contra los jugadores. Suelta Tusks of the Unbroken.",
				loot = { "Tuskblade Halberd", "Lucky Shovelnose Tuft", "Spike Crested Bracers" } },
			{ name = "Moontouched Wanderer", rare = true },
			{ name = "Blackmaw Behemoth", tactic = "Mata primero a Clawbert: lo cura del todo. En la fase 2 se enfurece: Rugido atronador aturde, los de distancia fuera y esquivad el giro.",
				loot = { "Behemoth Bones", "Trousers of the Ebon Giant", "Blackmaw Chain Belt" } },
			{ name = "Varrox Bleakhoof", tactic = "Crimson Wrest atrae a los jugadores hacia él; miedo. Interrumpe Descarga de sombras en salva y apártate de los orbes que explotan. Suelta su cabeza.",
				loot = { "Scalding Flamehoof", "Bleak Eye Shoulderplates", "Horns of Varrox" } },
			{ name = "Gortek the Apprentice", rare = true },
			{ name = "Elder Shaman Bloodmane", tactic = "Invoca lobos (Espíritus feroces): purga sus beneficios. Suelta el Blackmaw Ritual Totem.",
				loot = { "Bloody Claws of Attack", "Shamanic Wristguards", "Veilpiercer Girdle" } },
			{ name = "Unbound Spirit", tactic = "Protege al fúrbolg que canaliza mientras caen los tres Profane Totems e interrumpe Bola de fuego.",
				loot = { "Flamebreak Talisman", "Cowl of Dark Ambition", "Burnished Pridescales" } },
		},
		dangers = {
			{ at = "Withermaw", text = "Rugido intimidante: segundo tanque preparado." },
			{ at = "Blackmaw Behemoth", text = "Si Clawbert sigue vivo, el Behemoth vuelve a vida completa." },
			{ at = "Unbound Spirit", text = "Protege al fúrbolg que canaliza." },
		},
	},
	{
		id = "shaperterrace", mapIDs = { 3001 }, only = "FOREVER", match = { "shaper", "terraza", "bancal", "modelador" },
		names = { "Shaper's Terrace", "Terraza del Modelador", "Bancal del Modelador" },
		level = { 58, 60 }, zone = "Cráter de Un'Goro - norte (escaleras desde 48.4, 8.6)",
		entrance = { zone = { "Un'Goro Crater", "Cráter de Un'Goro" }, map = 1449, x = 48.1, y = 6.1 },
		tips = {
			"Nanaya solo aparece con los cuatro Paneles de archivo llenos: 15 Cristales de poder de Un'Goro de cada color (rojo, azul, verde y amarillo).",
			"Cada color invoca además un jefe opcional: rojo Cinder, amarillo Bolt, azul Snowtalon y verde Vitrix.",
			"Guarda los Cristales de poder que encuentres en Un'Goro antes de entrar.",
			"Nanaya suelta Freya's Sigil: llévaselo a Pix Xizzix en Bahía del Botín.",
		},
		bosses = {
			{ name = "Titanosaur", tactic = "Contra su miedo: Custodia de miedo o Tótem de temblor. Nadie detrás: barre con la cola.",
				loot = { "Titanosaur Scale Pendant", "Gargantuan Wristguards", "Deeproar Cord" } },
			{ name = "Cinder", optional = true, tactic = "Cono de fuego frontal: el tanque lo gira.",
				loot = { "Cinderedge Crescent", "Heartflame Gauntlets" } },
			{ name = "Ravasaur Hunters",
				loot = { "Talon of Tor'Rel", "Frostfang Mail Vest", "Raptorscale Bulwark" } },
			{ name = "Direhorn Matriarch", tactic = "Perforar (sangrado). Carga contra los jugadores que están lejos.",
				loot = { "Tooth of the Matriarch", "Scaleguard Scimitar", "Regal Direhorn Drape" } },
			{ name = "Thunderhoof", tactic = "Atronar golpea a todos los que tiene cerca.",
				loot = { "Hammer of Thundering Hooves", "Dinofrill Casque", "Deep Jungle Rifle" } },
			{ name = "Venomridge", tactic = "Además de la salva de veneno, pisotón: limpia los venenos.",
				loot = { "Venomvessel Ring", "Spiderchitin Wrap", "Octoclaw Chain Boots" } },
			{ name = "Bolt", optional = true,
				loot = { "Sparklance Wand", "Bolt's Charged Eyeball" } },
			{ name = "Snowtalon", optional = true, tactic = "Nova de escarcha: los cuerpo a cuerpo, listos para salir.",
				loot = { "Albinofur Grips" } },
			{ name = "Vitrix", optional = true, tactic = "Choque de veneno: separaos.",
				loot = { "Crownroar Chestplate" } },
			{ name = "Nanaya", tactic = "Suelta Freya's Sigil: llévaselo a Pix Xizzix en Bahía del Botín.",
				loot = { "Nanaya's Control Spire", "Legplates of Reinforced Crystal", "Leggings of Curation" } },
			{ name = "King Op", rare = true },
		},
		dangers = {
			{ at = "Titanosaur", text = "Miedo en área: ten preparada la protección contra el miedo." },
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

-- 2.0.0: con Allegro en inglés, los textos (consejos, notas, tácticas, peligros, misiones, alas y rótulos de las
-- entradas) se traducen una vez al cargar con Locales/DungeonGuideData_en.lua. Los nombres no se tocan: sirven
-- para reconocer mazmorras, jefes y misiones del juego.
local TEXT_FIELDS = { zone = true, tips = "list", note = true, tactic = true, text = true, from = true,
	names = false, match = false, loot = "list", at = false, entrance = false, mapIDs = false, level = false }
TS:Listen("SUITE_LOADED", function()
	if TS.lang ~= "en" then return end
	for _, d in ipairs(ns.StaticDungeons) do
		TS.TranslateFields(d, TEXT_FIELDS)
		for _, w in ipairs(d.wings or {}) do
			if w.name then w.name = TS.TData(w.name) end
		end
	end
	for _, g in pairs(ns.Geo or {}) do
		for _, e in ipairs(g.entrances or {}) do
			if e.label then e.label = TS.TData(e.label) end
		end
	end
end, "DG")
