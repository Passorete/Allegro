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
