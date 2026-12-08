# Allegro en CurseForge: textos para la página del proyecto

Textos listos para copiar en la página del proyecto de CurseForge. La descripción admite Markdown.

## Datos del proyecto

- **Nombre:** Allegro
- **Resumen (summary), inglés:** All-in-one leveling companion for WoW Forever: gear upgrades, quest tracker and arrow, dungeon routes, smallest safe pull and bag prediction.
- **Categorías sugeridas:** Quests & Leveling (principal), Map & Minimap, Bags & Inventory, Tooltip.
- **Versiones del juego:** WoW Forever, Retail, MoP Classic, Cataclysm Classic, WotLK Classic, TBC Classic / Anniversary, Classic Era.
- **Archivo a subir:** no hace falta subirlo a mano: lo sube GitHub Actions (ver «Publicar versiones nuevas» al final). Si alguna vez lo necesitas, `python3 tools/package.py` crea `dist/Allegro-<versión>.zip` con la carpeta `Allegro` dentro.
- **Licencia:** GNU General Public License version 2 (GPLv2), la misma de los datos incluidos de AtlasLootClassic y AzerothCore. El texto está en `LICENSE`.
- **Avatar:** CurseForge lo pide de 400 × 400 (sin WebP). Usa `allegro-logo-400.png`, el logo del addon redibujado a ese tamaño.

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

### Metronome: keep moving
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
- Lua errors are logged quietly instead of popping up; list them with `/allegro errores`.
- Source code and full documentation: https://github.com/Passorete/Allegro (if you download it there with *Code → Download ZIP*, rename the folder `Allegro-main` to `Allegro`).

### Credits

- Loot tables and Classic drop chances: [AtlasLootClassic](https://github.com/Hoizame/AtlasLootClassic) by Hoizame
  (GPL-2.0), whose drop chances come from Wowhead.
- Dungeon entrances, routes, bosses and quests: the [AzerothCore](https://github.com/azerothcore/azerothcore-wotlk)
  world database (GPL-2.0).
- Dungeon floors, drawn routes and rooms for WoW Forever: data by Checkov23 (Forever Dungeon Routes 1.5.6, MIT).
- WoW Forever dungeon bosses and loot: [ForeverDB](https://foreverdb.net).
- Stat priorities, talents and rotations: facts gathered from public class guides (Icy Veins, Wowhead, Method,
  Warcraft Tavern and others); each source, with its link and date, is listed in the GitHub repository (docs/GearAdvisor_SOURCES.md).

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

### Metronome: sin tiempos muertos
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
- Los errores de Lua se apuntan sin ventanas emergentes; se ven con `/allegro errores`.
- Código y documentación completa: https://github.com/Passorete/Allegro (si lo descargas de ahí con *Code → Download ZIP*, cambia el nombre de la carpeta `Allegro-main` a `Allegro`).

### Créditos

- Tablas de botín y probabilidades de Classic: [AtlasLootClassic](https://github.com/Hoizame/AtlasLootClassic),
  de Hoizame (GPL-2.0), que toma las probabilidades de Wowhead.
- Entradas, rutas, jefes y misiones de las mazmorras: base de datos del mundo de
  [AzerothCore](https://github.com/azerothcore/azerothcore-wotlk) (GPL-2.0).
- Plantas, rutas dibujadas y salas de las mazmorras de WoW Forever: datos de Checkov23 (Forever Dungeon Routes 1.5.6, MIT).
- Jefes y botín de las mazmorras de WoW Forever: [ForeverDB](https://foreverdb.net).
- Prioridad de estadísticas, talentos y rotaciones: datos sacados de guías de clase públicas (Icy Veins, Wowhead,
  Method, Warcraft Tavern y otras); cada fuente, con su enlace y fecha, está en el repositorio de GitHub (docs/GearAdvisor_SOURCES.md).

---

## Publicar versiones nuevas (automático)

La acción «Publicar versión» (`.github/workflows/release.yml`) crea el zip con `tools/package.py`, lo sube a CurseForge con `tools/cf_upload.py` y crea una release en GitHub con el mismo zip. En un repositorio público GitHub Actions no cuesta nada.

### Preparación (una sola vez)

1. **Crear el proyecto en CurseForge** (en https://authors.curseforge.com, con los textos de arriba). Su número, el *Project ID*, aparece en el recuadro «About Project» de la página del proyecto.
2. **Crear el token de API:** en https://authors.curseforge.com/#/settings/api-tokens pon un nombre (por ejemplo «GitHub Allegro»), pulsa *Generate token* y copia el token. No lo pegues en ningún chat.
3. **Guardar el token en GitHub:** en el repo, *Settings → Secrets and variables → Actions → pestaña Secrets → New repository secret*. Nombre `CF_API_KEY`, valor el token.
4. **Guardar el Project ID:** en la misma pantalla, *pestaña Variables → New repository variable*. Nombre `CURSEFORGE_PROJECT_ID`, valor solo el número.

### Cada versión nueva

1. Sube `VERSION` en `tools/build_toc.py` y ejecuta `python3 tools/build_toc.py` (actualiza la versión de todos los TOC).
2. Añade arriba en `CHANGELOG.md` una sección `## <versión> (fecha)` con las novedades: es lo que se verá en CurseForge.
3. Con eso ya en `main`, ve a *Actions → Publicar versión → Run workflow*. Crea la etiqueta `v<versión>`, el zip, la subida a CurseForge y la release de GitHub.

La release de GitHub se llama solo con la versión (por ejemplo «1.0.0»), lleva las novedades de `CHANGELOG.md` y un único archivo, `Allegro-<versión>.zip` con la carpeta `Allegro` dentro. Desde GitHub también se puede instalar con *Code → Download ZIP*, cambiando el nombre de la carpeta `Allegro-main` a `Allegro` (lo explica el README); ese zip no sirve para CurseForge, a donde solo va el de `tools/package.py`. Si desmarcas «Subir también a CurseForge» al lanzarlo, solo se crea la release de GitHub; sirve, por ejemplo, para la 1.0.0, que ya subiste a mano a CurseForge.

También vale subir una etiqueta desde git (`git tag v1.0.1 && git push origin v1.0.1`). Si la etiqueta lleva `alpha` o `beta` (por ejemplo `v1.1.0-beta1`), CurseForge la marca como alfa o beta.

Antes de subir nada, `tools/release_check.py` comprueba que la versión de los TOC, la de `tools/build_toc.py` y la etiqueta coinciden, y que `CHANGELOG.md` tiene las novedades de esa versión. Si falla, el error de la pestaña Actions dice qué falta.

Las versiones del juego se marcan solas con `tools/cf_upload.py`: para cada juego, todas las que tiene CurseForge entre la más baja y la más alta de los TOC (por ejemplo, en Retail de 11.0.7 a 12.1.7), y en WoW Forever todas. Al añadir una interfaz nueva en `tools/build_toc.py`, la siguiente versión ya la marca.
