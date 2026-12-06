# Fuentes de datos de Dungeon Guide

Datos recopilados el 20 de noviembre de 2026.

## Entradas, rutas y jefes de las mazmorras y bandas clásicas (`DungeonGuide/Data/Geo.lua`)
- Base de datos del mundo de AzerothCore (https://github.com/azerothcore/azerothcore-wotlk, carpeta
  `data/sql/base/db_world`), GPL-2.0 (texto en `DungeonGuide/Data/LICENSE.txt`):
  - `areatrigger_teleport`: el destino de la salida de cada mazmorra es la posición exacta de su entrada en el
    mundo (las mismas coordenadas que da `UnitPosition()`); el destino de la entrada es dónde apareces dentro.
  - `creature`, `creature_template` y `creature_template_movement`: posiciones de los enemigos (sin los que
    vuelan) e ID de PNJ de cada jefe.
  - `creature_addon`, `waypoint_data`, `script_waypoint` y `waypoints`: recorridos de patrullas y escoltas, que
    marcan pasillos, rampas y escaleras.
  - Posiciones de invocación de algunos jefes de evento (Majordomo Executus, Ragnaros, Gran sacerdotisa
    Arlokk, Tuten'kash, Avatar de Hakkar, Solakar Flamewreath) tomadas de los scripts de esas instancias.
- Cómo se calcula: `tools/build_dungeon_geo.py` (grafo de puntos caminables, camino más corto entre jefes,
  orden de la guía con los raros donde menos alargan el recorrido y simplificación de la línea).

## Plantas, rutas dibujadas, salas y encuentros (`DungeonGuide/Data/Maps.lua`, desde 4.5.0)
- Datos con licencia MIT (aviso de copyright y texto en `DungeonGuide/Data/LICENSE.txt`), sacados de las tablas
  del cliente de WoW Forever 1.60.1: `UiMapAssignment` (rectángulo de cada planta en el mundo), `UiMapArtTile`
  (las 12 texturas del mapa de cada planta), las texturas del minimapa de cada planta, `WMOAreaTable` (salas con
  nombre) y `DungeonEncounter` (encuentros de cada instancia, con su nombre en español), más el recorrido
  dibujado y la posición de cada jefe.
- `tools/build_dungeon_maps.lua <carpeta de origen>` deja solo inglés y español, empareja cada mazmorra con su id
  de Dungeon Guide, calcula en qué punto del recorrido (0-1) se llega a cada jefe y quita de las notas cualquier
  cita de fuentes externas. Los datos de origen se cargan en un entorno vacío (sin acceso a `io`/`os`).
- No se incluye ninguna imagen: los mapas se pintan con las texturas del propio juego por su número de archivo.
- Desde 4.6.0 lo pesado de cada mazmorra va como texto en el archivo y se convierte en tabla (en un entorno vacío)
  la primera vez que se abre esa mazmorra; el índice (plantas, niveles, instancia) y los encuentros se cargan al
  entrar al juego.

## Mazmorras nuevas de WoW Forever (`DungeonGuide/Data/Dungeons.lua`)
Jefes, niveles, consejos y entrada aproximada por consenso de guías de la comunidad (pueden cambiar entre parches;
la entrada exacta se guarda al entrar por primera vez):
- Warcraft Tavern: https://www.warcrafttavern.com/forever/guides/dungeons/ y las guías de cada mazmorra
  (Hall of Thanes, The Ruins of Lordaeron, Excavation Site: Wetlands, City of Dalaran).
- Icy Veins: https://www.icy-veins.com/wow-forever/hall-of-thanes-guide,
  https://www.icy-veins.com/wow-forever/city-of-dalaran-guide, https://www.icy-veins.com/wow-forever/excavation-site-wetlands-guide
- Method: https://www.method.gg/wow-forever/dungeons/hall-of-thanes, https://www.method.gg/wow-forever/dungeons/ruins-of-lordaeron,
  https://www.method.gg/wow-forever/dungeons/city-of-dalaran, https://www.method.gg/wow-forever/dungeons/excavation-site-wetlands
- Mobalytics: https://mobalytics.gg/wow-forever/guides/wow-forever-dungeons-raids
- wow.gg: https://wow.gg/guides/ruins-of-lordaeron, https://wow.gg/guides/city-of-dalaran, https://wow.gg/guides/excavation-site-wetlands
- Warcraft Wiki: https://warcraft.wiki.gg/wiki/Hall_of_Thanes_(instance)

## Tácticas, misiones, llaves y botín de las mazmorras de Forever (5.1.0, 6 de diciembre de 2026)
- ForeverDB (lo que ven sus usuarios en el juego): https://foreverdb.net/dungeons,
  https://foreverdb.net/dungeons/overview y la página de cada mazmorra, por ejemplo
  https://foreverdb.net/dungeon/3065-the-hall-of-thanes, https://foreverdb.net/dungeon/3039-kroldok-stronghold,
  https://foreverdb.net/dungeon/2970-the-drowned-city, https://foreverdb.net/dungeon/2974-blackmaw-hold,
  https://foreverdb.net/dungeon/2994-alcaz-prison y https://foreverdb.net/dungeon/3001-shapers-terrace.
- Bastión Krol'dok: https://foreverdb.net/guide/krol-dok-stronghold y
  https://foreverdb.net/article/krol-dok-stronghold-compound-key-quest (la llave y sus ingredientes).
- Botín de Zarmok (Shadowlight Athame): https://warcraft.wiki.gg/wiki/Shadowlight_Athame.
- Solo se añadió una táctica cuando alguna fuente la describe; las que repetían la nota de ubicación del mapa
  se quitaron. El reparto del botín de Grox, Toof y Ashka en Krol'dok se dedujo de los nombres de los objetos
  (las fuentes no lo atribuyen por jefe).
