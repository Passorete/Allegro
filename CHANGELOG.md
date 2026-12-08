# Changelog / Novedades

## 1.1.1 (2026-12-08)

**English**

- **Dungeon Guide arrow inside dungeons (beta):** the arrow now works in the nine new WoW Forever dungeons and in every
  dungeon where the game doesn't name your room. Where the game gives your position inside (as in Krol'dok
  Stronghold, the same coordinates TomTom and OpenMap read), the arrow follows the drawn route from where you
  really are, turns the way you walk, warns you when you leave the route, and the route map shows you on the
  dungeon's plan. Where it doesn't, the arrow follows the route from the entrance, then from the last boss you
  killed, moving along it by the distance you walk (north is up there); the route map still shows you there,
  with the game's own player arrow laid over the dungeon's plan (as OpenMap does), and the game's own waypoint
  marker is placed on the next point of the route: the game shows on screen where it really is and, where it lets
  addons read its distance, the arrow knows how far along the route you are and turns red when you walk away
  (your own waypoint comes back when you leave; option in Dungeon Guide). `/dg pos` shows what the game gives.
  Room names are matched more loosely (accents, articles, an extra word).
- **Fix:** dungeon entrances turned from map coordinates into world ones had north and west swapped.
- **Guide resets with the instance:** when the dungeon is reset (by you, by the leader or on its own), the guide
  starts over: from the game's reset message, from a new instance copy, or when a boss you killed fights again.
  The route map has a "Reset" button too.
- **Route map opens on its own:** entering a dungeon opens the route map in its own small window, whether Allegro
  runs as a single window or as separate windows, and it closes when you leave. The mini guide's "Map" button
  opens that same window.
- **More dungeon data:** drawn routes and boss spots for Maraudon, both sides of Stratholme, Dire Maul North,
  Zul'Gurub, Ruins of Ahn'Qiraj and Ahn'Qiraj Temple, with route fixes in Dire Maul and Blackrock Depths.
  The 19 classic dungeons now list their quests (level, faction and quest giver) in the Entrance step.
- **Route map lines:** detours to bosses off the main line (Zul'Farrak, Krol'dok…) are now drawn as solid lines in
  their boss's colour instead of a faint grey dash, and any guide boss still away from every line gets a dashed
  link to the route.

**Español**

- **Flecha de la guía dentro de las mazmorras (beta):** la flecha funciona ya en las nueve mazmorras nuevas de WoW
  Forever y en cualquier mazmorra en la que el juego no nombra tu sala. Donde el juego da tu posición dentro (como
  en Bastión Krol'dok, las mismas coordenadas que leen TomTom y OpenMap), la flecha sigue el recorrido dibujado
  desde donde estás de verdad, gira hacia donde andas, avisa si te sales del camino y el mapa de ruta te pinta en
  el plano de la mazmorra. Donde no la da, sigue el recorrido desde la entrada y luego desde el último jefe que
  mataste, avanzando por él lo que caminas (ahí con el norte arriba); aun así el mapa de ruta te enseña con la
  flecha del propio juego encima del plano de la mazmorra (como OpenMap), y el marcador del propio juego se pone
  en el siguiente punto del recorrido: el juego enseña en pantalla dónde queda de verdad y, donde deja leer su
  distancia, la flecha sabe por dónde del camino vas y se pone roja si te alejas (tu marcador vuelve al salir;
  opción en Dungeon Guide). `/dg pos` enseña qué da el juego. Los
  nombres de las salas se reconocen aunque cambien acentos, artículos o alguna palabra.
- **Arreglo:** las entradas de mazmorra que se pasaban de coordenadas del mapa a las del mundo tenían el norte y
  el oeste cambiados.
- **La guía se reinicia con la instancia:** si la mazmorra se reinicia (tú, el líder o sola), la guía empieza de
  cero: por el aviso del juego, porque la instancia es otra copia o porque un jefe que mataste vuelve a pelear. El
  mapa de ruta tiene también un botón «Reiniciar».
- **El mapa de ruta se abre solo:** al entrar en una mazmorra se abre el mapa de ruta en su propia ventanita,
  tanto con la ventana única como con ventanas sueltas, y se cierra al salir. El botón «Mapa» de la mini guía
  abre esa misma ventana.
- **Más datos de mazmorras:** recorrido dibujado y sitio de los jefes en Maraudon, los dos lados de Stratholme,
  La Masacre Norte, Zul'Gurub, Ruinas de Ahn'Qiraj y Templo de Ahn'Qiraj, con el recorrido corregido en La
  Masacre y Profundidades de Roca Negra. Las 19 mazmorras clásicas enseñan sus misiones (nivel, facción y quién
  las da) en el paso «Entrada».
- **Líneas del mapa de ruta:** los desvíos a jefes que quedan fuera de la línea principal (Zul'Farrak,
  Krol'dok…) se pintan enteros y del color de su jefe en vez de un discontinuo gris casi invisible, y el jefe de la
  guía que aún quede lejos de toda línea lleva un trazo discontinuo hasta el recorrido.

## 1.1.0 (2026-12-08)

**English**

- **GearAdvisor:** damage stat weights for the 20 WoW Forever damage specs now come from MythicSim simulations (crit,
  haste, Intellect, spell power and spell schools); hit and expertise keep their caps.
- **GearAdvisor:** Stamina reviewed for all 28 Forever specs after the December 1 hotfix (15 health per point).
- **Talents:** each build shows its source and the date it was last reviewed.
- **Daily data update:** checks the network first and falls back to MythicSim, ForeverDB and Method when Icy Veins
  can't be read.

**Español**

- **GearAdvisor:** los pesos de daño de las 20 especializaciones de daño de WoW Forever salen ahora de las simulaciones
  de MythicSim (crítico, celeridad, Intelecto, poder con hechizos y escuelas); golpe y pericia conservan sus topes.
- **GearAdvisor:** Aguante revisado en las 28 especializaciones de Forever tras el hotfix del 1 de diciembre (15 de vida
  por punto).
- **Talentos:** cada build enseña su fuente y la fecha en que se revisó.
- **Actualización diaria de datos:** comprueba la red al empezar y usa MythicSim, ForeverDB y Method cuando Icy Veins no
  se puede leer.

## 1.0.0 (2026-12-07)

**English**

First release of **Allegro**, the all-in-one leveling companion:

- **GearAdvisor:** upgrade card in tooltips, upgrade arrows on bags, vendor and loot, item comparer, gear
  grade, stat priority, talents, rotation and macros, boss loot and wishlist.
- **Quest Radar:** quest tracker, arrow, quest mob icons, glowing objects, minimap, party progress, journal
  and automation.
- **Metronome:** smallest safe pull, resting on the move, bag prediction, XP per hour and party readiness.
- **Dungeon Guide** (WoW Forever and Retail): step-by-step guide, arrow, route map with zoom, mini guide,
  minimap path and loot per boss.
- Single window with sidebar (`/allegro`), minimap button and addon compartment entry.
- Game versions: WoW Forever, Retail, MoP Classic, Cataclysm Classic, WotLK Classic, TBC Classic /
  Anniversary and Classic Era.

**Español**

Primera versión de **Allegro**, el compañero de subida todo en uno:

- **GearAdvisor:** tarjeta de mejora en los tooltips, flechas de mejora en bolsas, vendedor y botín,
  comparador, nota del equipo, prioridad de estadísticas, talentos, rotación y macros, botín de jefes y
  lista de deseos.
- **Quest Radar:** rastreador, flecha, iconos sobre los enemigos de misión, brillo en objetos, minimapa,
  progreso del grupo, diario y automatización.
- **Metronome:** pull mínimo, regenerar por el camino, predicción de bolsas, experiencia por hora y
  quién del grupo está listo.
- **Guía de mazmorras** (WoW Forever y Retail): guía paso a paso, flecha, mapa de ruta con zoom, mini guía,
  camino en el minimapa y botín de cada jefe.
- Ventana única con barra lateral (`/allegro`), botón del minimapa y entrada en el compartimento de addons.
- Versiones del juego: WoW Forever, Retail, MoP Classic, Cataclysm Classic, WotLK Classic, TBC Classic /
  Anniversary y Classic Era.
