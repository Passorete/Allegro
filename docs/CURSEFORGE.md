# Allegro en CurseForge: textos para la página del proyecto

Textos listos para copiar en la página del proyecto de CurseForge. La descripción admite Markdown.

## Datos del proyecto

- **Nombre:** Allegro
- **Resumen (summary), inglés:** All-in-one leveling companion for WoW Forever: gear upgrades, quest tracker and arrow, dungeon routes, smallest safe pull and bag prediction.
- **Categorías sugeridas:** Quests & Leveling (principal), Map & Minimap, Bags & Inventory, Tooltip.
- **Versiones del juego:** WoW Forever, Retail, MoP Classic, Cataclysm Classic, WotLK Classic, TBC Classic / Anniversary, Classic Era.
- **Archivo a subir:** `dist/Allegro-1.0.0.zip` (se crea con `python3 tools/package.py`; dentro va la carpeta `Allegro`).
- **Licencia:** por decidir. Parte de los datos incluidos son GPL-2.0 (tablas de botín y rutas de AzerothCore), así que la opción más sencilla es GPL-2.0 para todo el addon.
- **Logo:** `Media/logo.tga` mide 64 × 64; CurseForge pide una imagen más grande para el avatar del proyecto.

---

## Description (English)

**Allegro** is an all-in-one leveling companion, built first for **WoW Forever**. Four parts work together in one addon, with one window and one minimap button. It needs no other addon.

### GearAdvisor: is it an upgrade?
- A card in every item tooltip: score, upgrade or downgrade in %, and why.
- Green upgrade arrows on bag, vendor and loot items; a gold arrow for the best upgrade per slot.
- Item comparer (Ctrl+Alt+click any item), gear grade from S to F, item level and a per-slot plan.
- Stat priority per spec and per level, recommended talents, rotation and macros, professions.
- Boss loot tables, a wishlist and an alert when a drop is an upgrade.

### Quest Radar: quests without the guesswork
- Its own quest tracker, highlighting quests whose reward is an upgrade for you.
- An arrow to the next objective, icons over quest mobs, glowing quest objects and minimap icons.
- Party quest progress, a quest journal and the history of completed quests.
- Optional automatic accept, turn-in and reward choice.

### Tempo Engine: keep moving
- Learns from your fights how much health and mana the next pull needs and marks it on the HUD bars (Safe, Normal, Bold or Auto profile). A sound tells you when you are ready.
- Tells you when to stop resting and regenerate on the way to your next objective.
- Predicts when your bags will be full and lists what to sell.
- XP per hour, time to level, session efficiency, and party members' readiness.

### Dungeon Guide (WoW Forever and Retail)
- Step-by-step guide for each dungeon with boss tactics and dangers.
- A large arrow with distance, walking time and turn-by-turn directions.
- Route map with floors, rooms, bosses and zoom; in Forever it follows the drawn path from your room, because the game hides your position inside instances.
- Mini guide, path on the minimap, loot per boss and dungeon suggestions for your level.

### Good to know
- Main command: `/allegro`. Also `/ga`, `/qr` and `/dg`.
- Interface in Spanish by default. The core, the HUD and GearAdvisor can be switched to English with `/ga idioma en`; Quest Radar and Dungeon Guide are Spanish only for now.
- Allegro used to be called **Tempo Suite**. To keep your settings, rename `TempoSuite.lua` to `Allegro.lua` in your `WTF` SavedVariables folders (account and each character).
- Lua errors are logged quietly instead of popping up; list them with `/allegro errores`.
- Source code and full documentation: https://github.com/Passorete/TempoSuite

---

## Descripción (español)

**Allegro** es un compañero de subida de nivel todo en uno, pensado sobre todo para **WoW Forever**. Junta cuatro partes que trabajan juntas en un solo addon, con una sola ventana y un solo botón en el minimapa. No necesita ningún otro addon.

### GearAdvisor: ¿me mejora o no?
- Una tarjeta en el tooltip de cada objeto: puntuación, cuánto mejora o empeora en % y por qué.
- Flechas verdes de mejora en las bolsas, el vendedor y el botín; flecha dorada para la mejor mejora de cada ranura.
- Comparador (Ctrl+Alt+clic en cualquier objeto), nota del equipo de S a F, nivel de objeto y plan por ranura.
- Prioridad de estadísticas por especialización y nivel, talentos recomendados, rotación y macros, profesiones.
- Botín de cada jefe, lista de deseos y aviso cuando cae algo que te mejora.

### Quest Radar: misiones sin perder tiempo
- Rastreador propio que resalta las misiones cuya recompensa te mejora.
- Flecha al siguiente objetivo, iconos sobre los enemigos de misión, brillo en los objetos y misiones en el minimapa.
- Progreso del grupo, diario de misiones e historial de completadas.
- Aceptar, entregar y elegir recompensa automáticamente, si quieres.

### Tempo Engine: sin tiempos muertos
- Aprende de tus combates cuánta vida y maná necesitas para el siguiente pull y lo marca en las barras del HUD (perfil Prudente, Normal, Atrevido o Auto). Un sonido te avisa cuando estás listo.
- Te dice cuándo dejar de descansar y regenerar por el camino hasta el siguiente objetivo.
- Predice cuándo se llenarán las bolsas y qué vender.
- Experiencia por hora, tiempo hasta el siguiente nivel, eficiencia de la sesión y quién del grupo está listo.

### Guía de mazmorras (WoW Forever y Retail)
- Guía paso a paso de cada mazmorra con la táctica de cada jefe y los peligros.
- Flecha grande con distancia, tiempo a pie e indicaciones paso a paso.
- Mapa de ruta con plantas, salas, jefes y zoom; en Forever sigue el recorrido dibujado desde tu sala, porque el juego oculta tu posición dentro de las instancias.
- Mini guía, camino en el minimapa, botín de cada jefe y mazmorras recomendadas para tu nivel.

### Conviene saber
- Comando principal: `/allegro`. También `/ga`, `/qr` y `/dg`.
- La interfaz está en español. El núcleo, el HUD y GearAdvisor se pueden pasar a inglés con `/ga idioma en`; Quest Radar y la guía de mazmorras, de momento, solo en español.
- Allegro se llamaba **Tempo Suite**. Para conservar tus opciones, cambia el nombre de `TempoSuite.lua` a `Allegro.lua` en las carpetas SavedVariables de `WTF` (la de la cuenta y la de cada personaje).
- Los errores de Lua se apuntan sin ventanas emergentes; se ven con `/allegro errores`.
- Código y documentación completa: https://github.com/Passorete/TempoSuite
