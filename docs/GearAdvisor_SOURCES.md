# Fuentes de datos de GearAdvisor

> **Desde la 1.5.2 (22 dic 2026)** Icy Veins ya no es fuente de Allegro: no se consulta ni se nombra en el juego. Los
> enlaces suyos de abajo son el registro de dónde se contrastaron datos de versiones anteriores que siguen en el
> addon. La guía principal de Forever es Wowhead (se apunta a mano en `tools/consensus/wowhead.json`; cuenta doble),
> con Method, ForeverDB y MythicSim.

Datos recopilados el 7 de noviembre de 2026. En el juego, pasa el ratón por **Prioridad** (pestaña **Equipo**) para ver
la fuente de los pesos de tu especialización. Las prioridades son puntos de partida: simula tu personaje
(por ejemplo en Raidbots) e importa tus pesos con `/ga importar` para afinarlos.

## Botín de jefes y probabilidades (versión 2.0)
- Tablas de jefes, botín y probabilidades de AtlasLootClassic (https://github.com/Hoizame/AtlasLootClassic), que toma
  las probabilidades de Wowhead Classic; licencia GPL-2.0 (origen y texto de la licencia en `GearAdvisor/Data/LICENSE.txt`), convertidas a `Data/Loot_*.lua`: 308 jefes de Classic (2.135 objetos con %) y 120 de TBC.
- Las tablas no incluyen probabilidades de TBC ni de WotLK: en TBC el addon muestra `~1/N` y lo que observa el jugador.
- **Retail, MoP Classic y Cata Classic**: Diario de encuentros del juego (`EJ_GetInstanceByIndex`,
  `EJ_GetEncounterInfoByIndex`, `C_EncounterJournal.GetLootInfoByIndex`), igual que lo usa el código oficial de
  Blizzard_EncounterJournal en cada rama. Blizzard no publica probabilidades por objeto: se muestra `~1/N`.
- **Forever** (5.1.0): `Data/Loot_Forever.lua`, jefes y objetos de las 9 mazmorras nuevas según ForeverDB
  (https://foreverdb.net/dungeons y la página de cada mazmorra, noviembre-diciembre de 2026). La probabilidad solo
  figura donde ForeverDB da el reparto por jefe. Los jefes aún no tienen ID de PNJ conocido: el botín se muestra
  pero no se aprende de sus muertes.
- Botín observado: eventos `LOOT_OPENED` y `ENCOUNTER_END` (existen en todas las versiones según la documentación
  generada de la API).

## Macros
- Hechizos por ID (base de datos de Wowhead de cada versión); el nombre se lee en el juego con `C_Spell.GetSpellName`
  y la macro solo aparece si `C_Spell.DoesSpellExist` confirma que el hechizo existe en esa versión.
- Creación con `CreateMacro` / `EditMacro` / `GetNumMacros` (presentes en todas las ramas del código de Blizzard).

## Profesiones
- Tambores de TBC solo utilizables por peleteros: https://www.wowhead.com/tbc/tw/guide/professions/leatherworking-overview
- Guía de peletería TBC: https://icy-veins.com/tbc-classic/leatherworking-profession-and-leveling-1-375-guide
- Profesiones por clase en TBC (ejemplo): https://www.warcrafttavern.com/tbc/guides/pve-retribution-paladin-best-professions/
- Bonos de profesión de WotLK, Cata y MoP (ranuras de herrería, anillos de encantamiento, gemas de joyería, accesorios
  de ingeniería, hombros de inscripción, forro de peletería, bordado de sastrería, mixología, Sangre de vida, Dureza,
  Maestro en anatomía): guías de profesiones de Wowhead de cada expansión.
- Detección de tus profesiones: `GetProfessions`/`GetProfessionInfo` (Retail, Forever, MoP) y
  `GetNumSkillLines`/`GetSkillLineInfo` (Classic), según el código oficial de cada rama.

## Puntuación de equipo e inspección
- Puntuación propia de Allegro (`Core/Score.lua`): nivel de objeto x peso de la ranura x factor de calidad.
- Inspección con `NotifyInspect`, `CanInspect`, `CheckInteractDistance` (solo Classic), evento `INSPECT_READY`,
  `C_SpecializationInfo.GetInspectSpecialization` / `GetInspectSpecialization` y
  `C_SpecializationInfo.GetSpecializationInfo(pestaña, true, false, unidad)` para los talentos de Classic.

## Auditoría de la API (código de la interfaz de Blizzard)
- Réplica del código oficial: https://github.com/Gethe/wow-ui-source (ramas `live`, `forever`, `classic`,
  `classic_anniversary`, `classic_era`), incluida la documentación generada de la API (Blizzard_APIDocumentationGenerated).
- Comprobado en las cinco ramas: `C_Spell.GetSpellName/GetSpellTexture/DoesSpellExist`, `C_Map.GetAreaInfo`,
  `C_Item.GetItemQualityByID/GetItemQualityColor`, `C_EncounterJournal.GetLootInfoByIndex`, `GetDifficultyInfo`,
  `GetInstanceInfo`, `UnitGUID`, eventos `LOOT_OPENED`, `ENCOUNTER_END`, `UPDATE_MACROS`, y las plantillas
  `UIPanelCloseButton`, `UICheckButtonTemplate` e `InputBoxTemplate`. Las texturas de la interfaz que usa el addon
  (ReadyCheck, FriendsFrame\InformationIcon, UI-Classes-Circles, barras de desplazamiento) aparecen en el código de
  todas las ramas.

## Documentación de la API y del formato de addons
- Formato TOC, sufijos por versión e interfaz: https://warcraft.wiki.gg/wiki/TOC_format
- Versiones de cliente actuales: https://warcraft.wiki.gg/wiki/Template:LatestPatchInfo
- IDs de especialización (Devorador = 1480): https://warcraft.wiki.gg/wiki/SpecializationID
- Cambios de API de Midnight (valores secretos, tooltips): https://warcraft.wiki.gg/wiki/Patch_12.0.7/API_changes/notes
- Clientes MoP Classic: https://warcraft.wiki.gg/wiki/Public_client_builds
- API oficial en el juego: `/api` (Blizzard_APIDocumentation)

## Retail: Midnight 12.1.5 (Temporada 2)
- Parche 12.1.5 (13 oct 2026): https://blizzardwatch.com/2026/10/13/extra-long-maintenance-day-launch-world-warcraft-patch-12-15/
- Temporada 2 y tramos de mejora: https://www.method.gg/guides/all-midnight-season-2-upgrade-tracks-and-item-levels
- Niveles de objeto T2: https://www.icy-veins.com/wow/news/item-level-of-loot-in-midnight-season-2/
- Encantamientos de Midnight (vuelven cabeza/hombros; sin capa/muñecas): https://www.method.gg/guides/list-of-all-midnight-consumables-enchants-and-gems
- Talentos Apex: https://worldofwarcraft.blizzard.com/en-us/news/24230699
- Umbrales de rendimientos decrecientes: https://www.icy-veins.com/wow/havoc-demon-hunter-pve-dps-stat-priority
- Pesos simulados (Noxxic): https://www.noxxic.com/wow/guide/destruction-warlock/stat-priority

Prioridades por especialización (Wowhead / Icy Veins / Method / Archon / u.gg / SeeMeta / Murlok):
- Guerrero Protección: https://www.icy-veins.com/wow/protection-warrior-pve-tank-stat-priority
- Guerrero Furia: https://www.noxxic.com/wow/guide/fury-warrior/stat-priority
- Guerrero Armas: https://www.noxxic.com/wow/guide/arms-warrior/stat-priority
- Paladín Sagrado: https://www.icy-veins.com/wow/holy-paladin-pve-healing-stat-priority
- Paladín Protección: https://icy-veins.com/wow/protection-paladin-pve-tank-stat-priority
- Paladín Reprensión: https://www.icy-veins.com/wow/retribution-paladin-pve-dps-stat-priority
- Cazador Bestias: https://www.method.gg/guides/beast-mastery-hunter/stats-races-and-consumables
- Cazador Puntería: https://www.icy-veins.com/wow/marksmanship-hunter-pve-dps-stat-priority
- Cazador Supervivencia: https://www.icy-veins.com/wow/survival-hunter-pve-dps-stat-priority
- Pícaro Asesinato: https://www.icy-veins.com/wow/assassination-rogue-pve-dps-stat-priority
- Pícaro Forajido: https://seemeta.com/en/wow/rogue/outlaw/raid/bis
- Pícaro Sutileza: https://method.gg/guides/subtlety-rogue/stats-races-and-consumables
- Sacerdote Disciplina: https://www.archon.gg/wow/builds/discipline/priest/raid/overview/normal/beloren
- Sacerdote Sagrado: https://www.method.gg/guides/holy-priest/stats-races-and-consumables
- Sacerdote Sombras: https://seemeta.com/en/wow/priest/shadow
- Caballero de la Muerte Sangre: https://www.icy-veins.com/wow/blood-death-knight-pve-tank-stat-priority
- Caballero de la Muerte Escarcha: https://www.icy-veins.com/wow/frost-death-knight-pve-dps-stat-priority
- Caballero de la Muerte Profano: https://www.icy-veins.com/wow/unholy-death-knight-pve-dps-stat-priority
- Chamán Elemental: https://www.method.gg/guides/elemental-shaman/stats-races-and-consumables
- Chamán Mejora: https://icy-veins.com/wow/enhancement-shaman-pve-dps-stat-priority
- Chamán Restauración: https://www.icy-veins.com/restoration-shaman-wow-pve-healing-statistics-priority-reforging
- Mago Arcano: https://www.method.gg/guides/arcane-mage/stats-races-and-consumables
- Mago Fuego: https://www.archon.gg/wow/builds/fire/mage/raid/overview/heroic/sentinels
- Mago Escarcha: https://wow.gg/guides/mage-frost
- Brujo Aflicción: https://www.icy-veins.com/wow/affliction-warlock-pve-dps-statistics-priority
- Brujo Demonología: https://www.archon.gg/wow/builds/demonology/warlock/raid/overview/normal/nekzali
- Brujo Destrucción: https://www.wowhead.com/guide/classes/warlock/destruction/overview-pve-dps
- Monje Maestro cervecero: https://u.gg/wow/brewmaster/monk/talents/raid
- Monje Viajero del viento: https://www.wowhead.com/guide/classes/monk/windwalker/stat-priority-pve-dps
- Monje Tejedor de niebla: https://www.wowhead.com/guide/classes/monk/mistweaver/stat-priority-pve-healer
- Druida Equilibrio: https://www.wowhead.com/guide/classes/druid/balance/stat-priority-pve-dps
- Druida Feral: https://seemeta.com/en/wow/druid/feral
- Druida Guardián: https://www.wowhead.com/guide/classes/druid/guardian/overview-pve-tank
- Druida Restauración: https://u.gg/wow/restoration/druid/talents/raid
- Cazador de demonios Devastación: https://www.icy-veins.com/wow/havoc-demon-hunter-pve-dps-stat-priority
- Cazador de demonios Venganza: https://u.gg/wow/vengeance/demon_hunter/talents?hero=annihilator
- Cazador de demonios Devorador: https://www.wowhead.com/guide/classes/demon-hunter/devourer/stat-priority-pve-dps
- Evocador Devastación: https://www.archon.gg/wow/builds/devastation/evoker/raid/overview/normal/explorers
- Evocador Preservación: https://www.noxxic.com/wow/guide/preservation-evoker/stat-priority
- Evocador Aumento: https://astro.k.icy-veins.com/wow/augmentation-evoker-pve-dps-easy-mode
- Árboles de héroe de cazador de demonios en Midnight: https://www.warcrafttavern.com/wow/news/devourer-demon-hunter-in-world-of-warcraft-midnight/

## World of Warcraft: Forever (1.60.x)
- Qué es y fecha de salida (4 nov 2026): https://en.wikipedia.org/wiki/World_of_Warcraft:_Forever
- Interfaz 16001 para addons: https://wowforeverguides.com/addons/developers
- Revisión de prioridades (4.1.0, nov 2026):
  - Forever: Icy Veins (estadísticas de cada rama: guerrero y paladín protección, druida feral,
    pícaros y sanadores), MythicSim (cazador BM y SV, pícaro Combate, druida feral), Conquest
    Capped (pícaros), Mobalytics y wow.gg (tanques y sacerdote sagrado).
    https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-stat-priority ,
    https://www.icy-veins.com/wow-forever/feral-druid-melee-dps-and-tank-pve-stat-priority ,
    https://mythicsim.com/wow-forever/stat-priority/hunter ,
    https://conquestcapped.com/guides/wow-forever/wow-forever-combat-rogue-stat-priority/ ,
    https://www.icy-veins.com/wow-forever/restoration-druid-healer-pve-stat-priority ,
    https://www.icy-veins.com/wow-forever/restoration-shaman-healer-pve-stat-priority
  - MoP Classic: Method (Destrucción), Icy Veins y wow.gg (Fuego).
- Rotaciones y macros de Forever (3.20.0, nov 2026): prioridades por consenso de guías de Forever y de
  Classic Era, con las habilidades nuevas de Forever.
  - Icy Veins (Forever, guerrero protección): https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-rotation-cooldowns-abilities
  - Mobalytics (Forever, guías de clase y macros): https://mobalytics.gg/wow-forever/classes/protection-warrior-guide
  - Warcraft Tavern (Forever): https://www.warcrafttavern.com/forever/guides/protection-warrior/
  - wowtbc.gg (Forever): https://wowtbc.gg/warcraftforever/class-guides/protection-warrior/
  - Rankedboost (macros de Forever): https://rankedboost.com/world-of-warcraft/forever/macros/warrior/protection/
  - Cambios de clase de Forever: https://games.gg/world-of-warcraft/guides/wow-forever-every-class-new-ability-and-talent-change/ ,
    https://maxroll.gg/wow-forever/news/wow-forever-class-deep-dives-whats-changing-for-all-nine-classes ,
    https://talentsforever.com/abilities
- Talentos de Forever con el árbol moderno (3.19.0): panel de talentos oficial de Forever
  (`Interface/AddOns/Blizzard_PlayerSpells/Camelot/ClassTalents/Blizzard_ClassTalentsFrame.lua`, rama `forever`
  de https://github.com/Gethe/wow-ui-source) y la documentación de la API de esa rama
  (`Blizzard_APIDocumentationGenerated/SharedTraitsDocumentation.lua`, `ClassTalentsDocumentation.lua`,
  `SpecializationInfoDocumentation.lua`): `C_ClassTalents.GetActiveConfigID`, `C_Traits.GetConfigInfo`,
  `GetGroupDisplayInfoByTreeID`, `GetTreeNodes`, `GetNodeInfo`, `GetEntryInfo`, `GetDefinitionInfo`,
  `GetTreeCurrencyInfo`.
- Sufijo `_Camelot` / `_Forever` y WOW_PROJECT_ID: https://github.com/Shtian/bff-wow/issues/3
- Carpeta `_forever_\Interface\AddOns`: https://www.icy-veins.com/wow-forever/news/get-wow-forever-ready-to-play-pre-install-your-addons-early/
- Estadísticas y topes (golpe, pericia, celeridad): https://www.warcrafttavern.com/forever/guides/stats/
- Talentos de otras versiones (3.17.0, nov 2026):
  - Classic Era: Icy Veins, Warcraft Tavern, NoobToBoss, wowtbc.gg, wowx5, BlizzardWatch, Odealo, wowisclassic,
    boosting-ground, wowforeverbuilder.
  - TBC: Icy Veins, Warcraft Tavern, Not Too Late for Classic, Timeless Azeroth, wowtbc.gg, accountshark, lootxphub,
    boosting-ground, expcarry, wowtbcarena, sportskeeda.
  - WotLK: Icy Veins, Warcraft Tavern, Overgear, wowtbc.gg, realnibba (calculadora 3.3.5a), mmogah, GameRant.
  - Cata: Icy Veins, Warcraft Tavern, Overgear, Wowhead (solo Armas 31/7/3 y Profano 7/1/33 confirmados enteros).
  - Mists: Archon (registros de banda), Method, Overgear, accountshark, gladiatorboost, onlyfarms, zockify, wowtbc.gg.
  - Retail (árbol de héroe, 12.1.5): Icy Veins, Method, Maxroll, u.gg, Overgear, epiccarry, boostmatch, dving,
    skycoach, wowcarry.
  - Mejor raza: PC Gamer, progameguides, rankedboost, Dot Esports, mein-mmo, Warcraft Tavern, foros de Blizzard,
    Wowhead, aoeah, Sportskeeda, Skill Capped, ssegold, wowvendor.
- Todas las clases de Forever (3.16.0, nov 2026): repartos de talentos y talentos clave = mediana de las guías
  de cada especialización. Paladín: Method, Mobalytics, Conquest Capped, Leprestore, RankedBoost, wowforever.be,
  wowforeverbuilds, wowfdb, brokenmeta, overgear, Wowhead, wow-forever.gg. Pícaro: Method, Mobalytics, timesaver,
  wowhandbook, Conquest Capped, Leprestore, Neverff, wowforeverbuilds, epiccarry. Cazador: Method, Icy Veins,
  talentsforever, wowhandbook, mmoexp, wowvendor, wowforever.be. Sacerdote: Mobalytics, urgametips, elitistgaming,
  brokenmeta, damagemeters, Conquest Capped, Leprestore, foreverspec, Overgear, Icy Veins, Maxroll. Chamán: topbuilds,
  Leprestore, talentsforever, wowforeverguides, wowforevertalent. Mago: Mobalytics, epiccarry, classicwowforever,
  wowforevertierlist, wowforever.games. Brujo: Warcraft Tavern, wowforever.be, Neverff, Overgear, foreverspec, Method,
  wowvendor, timesaver, Icy Veins. Druida: wofwforever, topbuilds, Leprestore, Neverff. Guerrero armas/furia: Neverff,
  Conquest Capped, Leprestore, topbuilds, wowforever.be, MMOnster, wowvendor.
  - Estadísticas: paladín (Method, wowforeverbislist, MythicSim, wow.gg, Mobalytics, Conquest Capped, WoW Handbook,
    Sportskeeda), cazador (Mobalytics, MythicSim, WoW Handbook, WoW Vendor), sacerdote (Overgear, Icy Veins, Leprestore,
    Maxroll, Mobalytics).
  - Razas: Icy Veins, Timesaver, MMOExp, metammo, outputlag, wowforevertierlist (raciales); Hotspawn, foreverdb,
    wowforeverleveling, wowforeverguides, gamingcy, MMOnster, Skycoach, Leprestore y Odealo (mejor raza).
- Guerrero protección: consenso (3.15.0, nov 2026). Estadísticas al 60 (puesto de cada estadística en cada guía):
  - Method: https://www.method.gg/wow-forever/class-guides/protection-warrior/bis-gear-and-stats
  - Icy Veins: https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-stat-priority
  - wow.gg: https://wow.gg/guides/wow-forever-protection-warrior
  - Mobalytics (fin de juego y WIP): https://mobalytics.gg/wow-forever/classes/protection-warrior-guide-progress , https://mobalytics.gg/wow-forever/profile/anker64-bpe5s2/classes/wow-forever-protection-warrior-guide-wip
  - Conquest Capped (guía y BiS): https://conquestcapped.com/guides/wow-forever/wow-forever-protection-warrior-guide/
  - Foreverhispano (Anticipación +20): https://foreverhispano.com/clases-y-guias/?clase=Warrior&rama=protection
- Guerrero protección: talentos (3.15.0):
  - Icy Veins (subida: Especialización en escudos 10-14, Desafío 24, Vanguardia 25, Golpe conmocionador 33): https://www.icy-veins.com/wow-forever/protection-warrior-leveling
  - Foreverspec (Bastión 35-39, Embate 40, Crueldad 41-45, Cólera desenfrenada 46-50, Enfurecer 51-55; banda 0/10/41): https://foreverspec.com/classes/warrior/protection/
  - Mobalytics KallTorak (Protección hasta Embate y 20 en Furia), Subtle (3/16/32): https://mobalytics.gg/wow-forever/classes/protection-warrior-guide-kalltorak , https://mobalytics.gg/wow-forever/classes/protection-warrior-leveling-guide-subtle
  - Method (banda con Heridas profundas y Empalar; mazmorra con Enfurecer): https://www.method.gg/wow-forever/class-guides/protection-warrior/talents
  - Conquest Capped (banda 17/2/32, mazmorra 4/15/32): https://conquestcapped.com/guides/wow-forever/wow-forever-protection-warrior-guide/
  - timesaver.gg (10/10/31): https://timesaver.gg/tools/wow-forever/talent-calculator/warrior/protection
  - kami-labs (Revancha y Atronar mejorados tras Especialización en escudos): https://kami-labs.fr/en/wow-forever/build-guerrier-protection-leveling-wow-forever/
  - Brokenmeta (plantilla de nivel 20): https://brokenmeta.gg/en/wow-forever/guides/warrior/protection/
  - Leprestore (0/8/43 y 0/5/46): https://leprestore.com/guides/world-of-warcraft-forever/wow-forever-protection-warrior-guide-best-builds-race-professions/
  - wowforeverbislist (5/15/31): https://wowforeverbislist.com/preraid/warrior/protection/
  - Nombres en español (Revancha mejorada, Maestro de defensa, Bastión, Desafío): https://altertime.es/article/repaso-a-fondo-de-las-clases-sacerdote-y-guerrero-en-world-of-warcraft-forever , https://wowforevercompass.com/es/class-guides/warrior/protection/
- Guerrero protección (3.14.0, nov 2026):
  - Al 60 (Aguante > Defensa 440 > Pericia 6.5 % > Golpe 8 % > Pericia 14 %): https://mobalytics.gg/wow-forever/classes/protection-warrior-guide-progress
  - EP publicados (Pericia 20.17/1 %, Golpe 9.83/1 %, Crítico 7.06/1 %, Agilidad .57, Fuerza .54, Valor de bloqueo .52): https://wowforeverbislist.com/preraid/warrior/protection/
  - Subida 1-60 (daño del arma y Fuerza primero): https://mobalytics.gg/wow-forever/classes/ludideo-protection-warrior-guide-1-60-talents-rotations-and-more
  - Contraste: https://conquestcapped.com/guides/wow-forever/wow-forever-protection-warrior-guide/
- Topes confirmados tras el lanzamiento (revisión del 11 nov 2026): golpe 8 % cuerpo a cuerpo/a distancia
  con 300 de habilidad, 17 % con hechizos, 27 % para los golpes blancos con dos armas, pericia 6.5 %,
  defensa 440 (0,04 %/punto, base 300 a nivel 60):
  - https://mmonster.co/wow-forever/guides/stats
  - https://conquestcapped.com/guides/wow-forever/wow-forever-hit-cap/
- Habilidad de arma: sigue reduciendo los roces (glancing); menos puntos en el equipo y sin raciales de arma:
  https://wowforevertierlist.com/items/stats
- Furia: https://www.icy-veins.com/wow-forever/fury-warrior-melee-dps-pve-stat-priority
- Armas: https://www.icy-veins.com/wow-forever/arms-warrior-melee-dps-pve-stat-priority
- Protección (guerrero): https://mobalytics.gg/wow-forever/classes/protection-warrior-guide-progress
- Reprensión (golpe > pericia > poder con hechizos > fuerza = PA > intelecto > crítico; en 4.9.1 la Fuerza pasa delante
  del poder con hechizos por el simulador del cliente, ver la sección 4.9.1):
  https://www.method.gg/wow-forever/class-guides/retribution-paladin/bis-gear-and-stats
- Paladín Protección (aguante > defensa 440 > poder con hechizos > intelecto > fuerza):
  https://www.icy-veins.com/wow-forever/protection-paladin-tank-pve-stat-priority
- Paladín Sagrado: https://wow.gg/guides/wow-forever-holy-paladin
- Pícaro Combate (golpe 8 % de habilidades, blancos hasta 27 %; pericia ~ golpe por detrás):
  https://www.icy-veins.com/wow-forever/combat-rogue-melee-dps-pve-stat-priority
- Pícaro Sutileza: https://www.icy-veins.com/wow-forever/subtlety-rogue-melee-dps-pve-stat-priority
- Cazador (DPS del arma primero; la mascota hereda el 100 % del crítico):
  https://mobalytics.gg/wow-forever/classes/beast-mastery-leveling-guide
- Equilibrio: https://wow.gg/guides/wow-forever-balance-druid
- Feral (gato y oso; defensa 440 también para el oso):
  https://www.icy-veins.com/wow-forever/feral-druid-melee-dps-and-tank-pve-stat-priority
- Oso pre-banda: https://www.method.gg/wow-forever/class-guides/feral-tank-druid/bis-gear-and-stats
- Aflicción: https://www.icy-veins.com/wow-forever/affliction-warlock-ranged-dps-pve-stat-priority
- Demonología (simulación: golpe > PH ~ celeridad ~ crítico): https://mythicsim.com/wow-forever/stat-priority/demonology-warlock
- Sacerdote Sombras (los DoT ya critican): https://www.method.gg/wow-forever/class-guides/shadow-priest
- Disciplina/Sagrado (sanación > intelecto > MP5 > espíritu > crítico): https://www.warcrafttavern.com/forever/guides/discipline-priest/
- Elemental (PH > golpe 17 %, ~12 % del equipo por los talentos, > crítico):
  https://www.icy-veins.com/wow-forever/elemental-shaman-ranged-dps-pve-stat-priority
- Mejora (orden tras el arreglo en vivo del 12 nov 2026: Golpe > Fuerza > Intelecto > Crítico = Agilidad):
  https://www.method.gg/wow-forever/class-guides/enhancement-shaman/bis-gear-and-stats
- Hotfixes del 10-12 nov 2026 (Destreza mental 33/66/100 %, Martillo tormentoso al 100 % del daño del arma,
  rediseño de Devastar en Aflicción, vida de las mascotas del cazador 150 % -> 115 %):
  https://www.icy-veins.com/wow-forever/news/shaman-class-tuning-went-live-wow-forever-hotfixes-november-12th/
- Aflicción tras Devastar (crítico sube, celeridad al fondo): https://www.warcrafttavern.com/forever/guides/affliction-warlock/
- Chamán (golpe 17 %): https://www.warcrafttavern.com/forever/guides/shaman/
- Prioridades por especialización (recopilatorio): https://www.neverff.com/wow-forever/stats
- Cambios de talentos (talento dorado a 16 puntos, Weaponmaster...): https://games.gg/world-of-warcraft/guides/wow-forever-every-class-new-ability-and-talent-change/
- Raciales nuevas: https://www.method.gg/wow-forever/all-new-racial-abilities-in-world-of-warcraft-forever
- Revisión final de raciales: https://www.gamespot.com/articles/wow-forever-just-got-a-major-racial-ability-shakeup-just-before-launch/
- Raza Skyborne: https://www.icy-veins.com/wow/news/meet-wow-forevers-new-race-everything-we-know-about-the-skyborne/

## Classic: TBC Anniversary, MoP Classic y anteriores
- TBC Anniversary (fases, parche 2.5.6): https://warcraft.wiki.gg/wiki/Patch_2.5.6
- Fases de TBC Anniversary: https://www.warcrafttavern.com/tbc/guides/phases/
- Fases de MoP Classic: https://www.warcrafttavern.com/mop/guides/content-phases/
- Guías por especialización de cada versión (prioridades y topes clásicos):
  - https://www.icy-veins.com/tbc-classic/fury-warrior-dps-pve-stat-priority
  - https://www.icy-veins.com/wotlk-classic/fury-warrior-dps-pve-stat-priority
  - https://icy-veins.com/cataclysm-classic/fury-warrior-pve-stat-priority
  - https://www.icy-veins.com/mists-of-pandaria-classic/arms-warrior-pve-stat-priority
  - https://www.warcrafttavern.com/mop/guides/pve-elemental-shaman-stat-priority-reforging/

## Pesos de subida de nivel (4.4.0, 24 de noviembre de 2026)
- Prioridades al 60 de Forever: Icy Veins (páginas de prioridad de estadísticas de Forever de cada especialización,
  p. ej. https://www.icy-veins.com/wow-forever/arms-warrior-melee-dps-pve-stat-priority,
  https://www.icy-veins.com/wow-forever/affliction-warlock-ranged-dps-pve-stat-priority,
  https://www.icy-veins.com/wow-forever/survival-hunter-melee-dps-pve-stat-priority,
  https://www.icy-veins.com/wow-forever/combat-rogue-melee-dps-pve-stat-priority,
  https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-stat-priority).
- Subida de nivel: Warcraft Tavern (https://www.warcrafttavern.com/forever/guides/warrior-leveling/,
  https://www.warcrafttavern.com/forever/guides/rogue-leveling/, https://www.warcrafttavern.com/forever/guides/hunter-leveling/,
  https://www.warcrafttavern.com/forever/guides/priest-leveling/, https://www.warcrafttavern.com/forever/guides/paladin-leveling/),
  Icy Veins (https://www.icy-veins.com/wow-forever/protection-warrior-leveling) y Mobalytics (guías de subida de cada clase).
- Ira normalizada por velocidad del arma (la Fuerza no da ira): https://www.icy-veins.com/wow-forever/news/wow-forever-just-reworked-warrior-rage-and-players-cant-stop-talking-about-it/
- Agilidad por 1 % de crítico (20; 29 el pícaro, 53 el cazador, estimación): https://rankedboost.com/world-of-warcraft/forever/stats/agility/
  (desde 4.8.3, en Forever, la tabla del cliente de cada nivel: ver la sección de 4.8.3)
- Raciales tras el último repaso: https://www.icy-veins.com/wow-forever/news/final-racial-tuning-ahead-of-launch-wow-forever-beta-development-notes-october-26th/
  y https://www.wowhead.com/forever/news/more-racial-ability-tuning-on-wow-forever-383602
- Escalado por nivel de los % (crítico, golpe, pericia, celeridad): cálculo propio a partir de las fórmulas del juego
  (el valor de un 1 % es proporcional al daño total, que crece con el nivel), factor (nivel/60)^1,5 con mínimo 0,3.

## Golpe al subir y tanques que suben (4.8.0, 4 de diciembre de 2026)
- Golpe y pericia mientras subes (Classic Era y Forever): contra monstruos de tu nivel fallas un 5 % cuerpo a
  cuerpo y a distancia y un 4 % con hechizos, y te esquivan un 5 % (y paran otro 5 % si les atacas de frente,
  como en solitario). Hasta ese tope, 1 % de golpe convierte un fallo en un golpe normal: vale casi lo mismo que
  1 % de crítico (cuerpo a cuerpo) y algo más con hechizos. Antes se dejaban a la mitad sin tope; ahora se
  quedan al 80 % y se aplica el tope real (5 % / 4 %; pericia 5 % + paradas hasta 10 % a medio valor), así que
  el golpe que pasa del tope casi no suma. Fórmulas: las de Classic (miss 5 % contra el mismo nivel, 4 % con
  hechizos; esquiva y parada base 5 %).
- Tanques que suben (guerrero y paladín protección): el perfil de subida (pegar en solitario: Fuerza > Aguante,
  consenso de las guías de subida) se mezcla con el de tanque del nivel máximo según el nivel: 0 % a nivel 20,
  40 % a nivel 40, 60 % a nivel 50 y 78 % a nivel 59, porque las mazmorras de subida se tanquean. A nivel 40 la
  Fuerza sigue algo por delante del Aguante (1,1 a 1).
- Armadura del tanque comprobada con la reducción de daño de Classic: reducción = A / (A + K), con
  K = 400 + 85 × nivel del atacante. Vida efectiva = vida × (A + K) / K, así que 1 de armadura la sube un
  1/(A + K) y 1 de Aguante un 10/vida. Con un tanque típico de cada nivel: nivel 20 (900 de vida, 800 de
  armadura) 0,031 de Aguante por punto; nivel 30 0,035; nivel 40 (2.400 / 2.000, K = 3.800) 0,041; nivel 50
  0,043; nivel 59 0,044. Desde 4.8.1 el tanque que sube usa 0,040 en todos los niveles (el valor del 60, ~0,06-0,07,
  está calculado contra jefes de nivel 63 y ya no se mezcla). (En 4.8.0 esta nota usaba por error 1/K.)
- Agilidad por 1 % de crítico al subir (4.8.1): si el juego lo dice (GetCritChanceFromAgility y tu Agilidad), se
  usa la conversión real de tu personaje a tu nivel; si no, la del 60 (20 para guerrero, paladín, chamán y
  druida; 29 el pícaro; 53 el cazador).
- Tanques que suben (4.8.2): la mezcla con el perfil de tanque empieza antes (14 % a nivel 20, 43 % a nivel 30,
  71 % a nivel 40, todo desde el 50): quien sube con talentos de protección tanquea mazmorras. A nivel 30 la Fuerza
  sigue por delante del Aguante (guías de subida).
- Poder de ataque del guerrero protección al 60 (4.8.2): 0,36 (antes 0,2), para que 1 de Fuerza valga 2 de poder de
  ataque más 0,05 de valor de bloqueo (regla de Classic) en todos los niveles.
- Resistencias (4.8.2): se leen de los objetos (RESISTANCE1..6_NAME de GetItemStats) y valen, por la fórmula de
  Classic (cada punto quita de media 0,75 / (5 × nivel del atacante) del daño de su escuela), con un 10 % del daño
  recibido de esa escuela y una vida de ~60 × nivel: 0,10 × 0,15 × 60 / 10 = 0,09 de lo que vale 1 de Aguante
  mientras subes (no depende del nivel) y ~0,04 al 60. No salen en las listas de prioridad.
- Armadura del guerrero Furia (4.8.2): 0,01, igual que Armas (antes no contaba).
- Valor de 1 % de crítico en Fuerza según el nivel (modelo de golpes blancos con arma de dos manos a 3,5 s: daño
  del arma + poder de ataque / 14 × 3,5; 2 de poder de ataque = +0,5 por golpe): nivel 28 (~30 DPS, ~250 PA) ≈ 3,2;
  nivel 40 (~40 DPS, ~350 PA) ≈ 4,5; nivel 60 (~65 DPS, ~1.500 PA) ≈ 12. Crece con el nivel: por eso los % se
  escalan con (nivel/60)^1,5.
- Coherencia de los pesos del guerrero que se comprueba en el simulador: Fuerza = 2 de poder de ataque (más su
  parte de valor de bloqueo); 1 % de pericia de Forever = 4 puntos de pericia. (La regla "crítico del tanque por
  punto de Fuerza al menos el de Armas" de 4.8.1 se retiró en 4.8.3: no está demostrada. Con un arma de una mano
  el daño total es menor y 1 % de crítico vale menos Fuerza; el daño fijo de Revancha o Embate con escudo empuja
  al revés, y sin una simulación de combate no se sabe cuál pesa más.)
- Pericia de Forever: el texto de los objetos da %, no puntos (1 % = 4 puntos de pericia). Quita esquivas y, de
  frente, paradas: por cada 1 % vale casi lo que 1 % de golpe hasta su tope.
- Agilidad del guerrero y del paladín: no les da poder de ataque (solo crítico, esquiva y armadura), así que vale
  lo que da: 20 de Agilidad = 1 % de crítico.

## Agilidad de cada nivel, % del tanque y Defensa al subir (4.8.3, 5 de diciembre de 2026)
- Agilidad por 1 % de crítico de los niveles 1 a 60 en Forever: tabla PlayerExpectedStat del cliente (build
  1.60.1.71139), publicada en https://foreverdb.net/stats/warrior (y /paladin, /shaman, /druid, /rogue, /hunter).
  Guerrero: 4,0 al nivel 1, 9,8 al 28, 10,4 al 30, 13,2 al 40, 16,4 al 50 y 20,0 al 60. Al 60: paladín 19,8, chamán
  19,7, druida 20,0, pícaro 29,0 y cazador 52,9. La suite la usa en Forever para cualquier nivel (también al comparar a
  otro nivel que el tuyo); en las demás versiones el cliente no la trae y sigue midiéndose con el juego o con la del 60.
- Lo que da cada punto (misma fuente, cliente de Forever): Fuerza = 2 de poder de ataque y 1 de valor de bloqueo por
  cada 20 (guerrero, paladín, chamán); Agilidad = crítico, 2 de armadura y esquiva, sin poder de ataque cuerpo a cuerpo
  para guerrero, paladín y chamán (el guerrero y el pícaro sacan 2 de poder de ataque a distancia; el pícaro y el
  cazador, 1 cuerpo a cuerpo; el druida, 1 en forma felina). La esquiva por Agilidad no está en el cliente: se toma
  igual que la del crítico (Classic: 20 = 1 % las dos al 60 para guerrero y paladín).
- Defensa (cliente de Forever): cada punto por encima del máximo de tu nivel da 0,04 % de esquiva, parada y bloqueo y
  quita 0,04 % de golpe y de crítico al enemigo. Mientras subes, el tanque la valora así: 0,04 × (3 × esquiva + parada
  + bloqueo), con el fallo y el crítico de menos valiendo como la esquiva. Antes arrastraba la prima del 60
  (inmunidad a críticos contra jefes de nivel 63), que mientras subes no aplica.
- Tanques que suben: su perfil de subida trae los % de un nivel 60 que pega en solitario y ahora se escalan con el nivel
  como los de los demás: los de daño (crítico, golpe, pericia) según el daño total, y la esquiva, la parada y el bloqueo
  según la vida (1 % menos de golpes recibidos = 1 % más de vida efectiva = vida / 1.000 de Aguante). Comprobación con
  60 de vida por nivel: 1 % de esquiva vale 1,36 de Aguante a nivel 28 (fórmula 1,68) y 2,04 al 40 (fórmula 2,40); 1 % de
  crítico del protección vale 2,8 de Fuerza a nivel 28 (modelo de golpes blancos con arma de una mano: ~2,7). Antes
  usaban los % del 60 a cualquier nivel y, con la Agilidad de cada nivel, unas hombreras de +9 Agilidad salían mejores
  que unas de +8 Fuerza +2 Agilidad +1 Aguante para el protección de nivel 28 (+2 %); ahora salen un 27,7 % peores.
- Índices en el cliente de Forever (para comprobar escalas de otras fuentes): 14 de índice de crítico = 1 %, 10 de
  golpe, 12 de esquiva, 15 de parada y 5 de bloqueo, en todos los niveles (son los de nivel 60 de TBC).
- Guerrero Armas y Furia subiendo: con la tabla del cliente la Agilidad vale un poco más que el Aguante de subida (al 30,
  0,90 frente a 0,65 en poder de ataque), así que el orden pasa a ser Fuerza > Agilidad ≈ Aguante. Las guías de subida
  ponían Fuerza > Aguante > Agilidad; no se pudo volver a consultar Icy Veins (su página pide JavaScript a los
  lectores automáticos), así que se sigue lo que dicen los datos del cliente.

## Guerrero protección como tanque desde el nivel 1 (4.8.4, 5 de diciembre de 2026)
- Decisión de criterio (elegida por el usuario entre tres opciones): el guerrero protección usa su escala de tanque del 60
  desde el nivel 1, con los % de su nivel (crítico, golpe y pericia según el daño; esquiva, parada y bloqueo según la vida;
  Defensa de 0,04 % por punto) y la armadura de la fórmula de reducción (0,04 de Aguante por punto). El Aguante del 60 sigue
  siendo el de las guías (2,1; el primero en la lista). Del perfil de subida (Fuerza delante del Aguante) ya no queda nada
  más que esa armadura. El paladín protección sigue mezclando su perfil de subida como en 4.8.2.
- Resultado con los casos de las capturas: hombreras de +9 Agilidad frente a +8 Fuerza +2 Agilidad +1 Aguante, -9,0 % a
  nivel 28 y -5,9 % al 40; escudo de +8 Aguante frente a +7 Fuerza al 40, +12,3 % (+19,3 % frente al escudo sin encantar);
  peto de malla frente a peto de tela con +3 de Aguante y +9 de resistencia al Fuego, -26,3 %.
- Las otras dos opciones: dejar el perfil de subida de las guías (hombreras al 28, -27,7 %) o, además, bajar el Aguante del
  60 a la relación Fuerza/Aguante de los EP de referencia (0,58 en vez de 0,36), que deja de poner el Aguante el primero
  de la lista del 60.

## Consenso de fuentes: pesos, talentos y legado de Forever (1.4.0, 10 de diciembre de 2026)
Decisión del usuario (10 dic 2026): los pesos, las builds de talentos y los puntos de legado de WoW Forever salen de
varias fuentes y Allegro hace el consenso en un valor o una build única. `python3 tools/consensus/update.py --repo .`
lee las fuentes y escribe `GearAdvisor/Data/Consensus.lua` (solo hechos: órdenes de estadísticas, builds y legado),
`tools/consensus/snapshot.json` (para comparar con la vez anterior y conservar lo de una fuente que un día no
responde) y un informe; `tools/icyveins/update.py` lo ejecuta al final. Nunca guarda texto de las guías.
- **Fuentes que se pueden leer desde la nube** (comprobado el 10 dic 2026):
  - MythicSim (https://mythicsim.com/wow-forever/stat-priority): pesos medidos de las 20 especializaciones de daño
    (`Data/SimWeights.lua`) y el reparto de su build de referencia.
  - Method (https://www.method.gg/wow-forever/class-guides): orden de estadísticas con empates y topes de 27 guías,
    builds de talentos (cadena de exportación del juego, decodificada con `/dfc/ForeverTalentsData-<versión>.json`)
    y 7 builds de legado (https://www.method.gg/wow-forever/the-best-way-to-spend-your-legacy-points-in-wow-forever-best-legacy-talent-builds).
  - ForeverDB.net (https://foreverdb.net/class/<Clase>/<especialización> y `?ht=talents`): orden de estadísticas,
    builds recomendadas por nivel y nombres en español de los talentos; https://foreverdb.net/legacy da el árbol de
    legado del cliente (3 árboles, 21 ventajas, 69 rangos, hasta 16 puntos por personaje; 65 desafíos de legado dan
    un punto cada uno a la cuenta). Usar sus datos exige un enlace visible: la ventana de talentos y la tarjeta de
    legado lo nombran. Su API es de pago: no se usa.
  - Icy Veins entra como una fuente más cuando `tools/icyveins/update.py` puede leerlo (copia en
    `tools/data/icyveins/snapshot.json`; lo que ese script rellena con MythicSim no cuenta dos veces). Hoy está tras
    un reto de Cloudflare. Wowhead, Mobalytics, Warcraft Tavern y warcraft.wiki.gg tampoco se pueden leer desde la nube.
- **Pesos** (`Data/Weights.lua`, después de MythicSim y del hotfix del Aguante): cada guía da un orden, no números. Su
  opinión es el cambio mínimo de los pesos para cumplir su orden (regresión isotónica en escala logarítmica, por punto
  de presupuesto de objeto: 1 % de crítico = 14, 1 % de celeridad = 10, Aguante 2/3, poder de ataque 0,5, poder con
  hechizos 0,86, MP5 2,5…). Peso final = media geométrica: el número de antes (MythicSim o la escala de referencia)
  cuenta doble y cada guía que nombra la estadística, una vez; como mucho ×0,5–×2. No se tocan la estadística de
  referencia de cada especialización ni la mecánica (Fuerza = 2 de poder de ataque, Agilidad de pícaro, cazador y
  felino recalculada, golpe y pericia >= crítico en su relación), y quedan fuera golpe, pericia, Defensa, DPS del arma,
  armadura, penetración, esquiva, parada y bloqueo (topes y tabla de ataque). En los tanques la Fuerza y el poder de
  ataque tampoco entran. Lo que más cambia (10 dic): Reprensión crítico −21 %, Agilidad +19 %, poder con hechizos −18 %;
  Mejora Agilidad +25 %, crítico −15 %; Fuego celeridad 0,2 → 0,4 (tope ×2); Destrucción Fuego +41 %; Aguante de
  Aflicción +27 % y de Demonología +37 %; Sagrado (sacerdote) crítico −18 %; pícaros, felino y guardián sin cambios.
  La ventana de cada especialización dice con qué guías y de qué fecha.
- **Talentos** (`Data/Talents.lua`, al final): builds de nivel 60 (sin las de JcJ; las de subir de nivel solo si no hay
  otras) de Method, ForeverDB.net e Icy Veins, más el reparto de la build de referencia de MythicSim. Reparto = mediana
  por árbol entre fuentes. Talentos: primero los que llevan al menos la mitad de las fuentes (con su rango más
  repetido), luego el resto por apoyo, punto a punto y siempre con los puntos que pide el juego: Forever usa los rasgos
  del cliente y un talento pide N puntos gastados en su árbol sin contar los suyos (así lo comprueba también la
  calculadora de Method). Cada talento dice cuántas fuentes lo llevan; se conservan los nombres en español y el motivo
  del plan anterior cuando coincide. El plan hecho a mano queda en `p.hand` para las pruebas del simulador. Guerrero
  protección: el consenso va a su plan de banda y el de subida sigue a mano. Disciplina solo tiene ForeverDB (Method no
  tiene guía); Equilibrio, ForeverDB y MythicSim (la build de Method tiene 44 puntos y no cuenta).
- **Legado** (página Subida, `Core/UI/Pages/Leveling.lua`): por objetivo (subir, mazmorras y banda, profesiones, JcJ),
  una build por fuente; apoyo de cada ventaja = rango medio entre fuentes; los 16 puntos se reparten de uno en uno sin
  saltarse requisitos (puntos gastados en el árbol y ventaja previa al máximo) y en el orden de compra de las guías.
  Con una sola fuente sale su build tal cual: hoy, las de Method «Pure Leveling», «Dungeons & Raiding», «Professions &
  Gathering» y «Battlegrounds PVP». El nombre, el icono y el tooltip de cada ventaja salen del juego (hechizo de cada
  ventaja); sin probar todavía en el juego.

## Pesos de daño de MythicSim y hotfix del Aguante en todas las especializaciones (1.1.0, 8 de diciembre de 2026)
- **Hotfix del 1 de diciembre** (https://foreverdb.net/article/december-1-hotfixes-stamina-health-food-potions-creature-damage):
  cada punto de Aguante por encima de 20 da 15 de vida (antes 10) y, al 60 con equipo de mazmorra, se tiene ~35 % más de
  vida (subiendo, ~25 %). La escala de referencia es de Classic (10 de vida por Aguante), así que en las 28
  especializaciones un punto de Aguante es ahora 15 / (10 x 1,35) = 1,11 veces más parte de tu vida (subiendo,
  15 / (10 x 1,25) = 1,2). La esquiva, la parada, el bloqueo, la Defensa y la armadura quitan un % del daño: valen igual.
  - Quien no tanquea (25): Aguante x1,11 al 60 y x1,2 subiendo. Sus resistencias, que salen del Aguante, vuelven a lo que
    valían antes del hotfix (en 4.9.1 ya se calcularon con 15 de vida por Aguante).
  - Tanques (3, el Aguante es su estadística de referencia): todo lo demás x0,9, salvo la armadura (fórmula de reducción,
    ya con 15 de vida desde 4.9.1). El guerrero protección queda Defensa 2,27 > Aguante 2,10; el guardián, Aguante 1,10 >
    Defensa 0,89; el paladín protección, Aguante 2,10 > Pericia > Defensa.
  - Los arreglos de clase del 1 de diciembre (Escarcha de fuego, Calentamiento, Dedos de Escarcha, Tótem viento furioso,
    súcubo) cambian cuánto daño haces, no qué estadística vale más: no tocan los pesos.
- **MythicSim** (https://mythicsim.com/wow-forever/stat-priority/<especialización>, decisión del usuario): primera fuente
  que *mide* los pesos con los datos del cliente de Forever (motor en Rust, 10.000 iteraciones, jefe de banda de ~2
  minutos, equipo de referencia del 60). Publica 23 especializaciones; se usan las 20 de daño (sin los tanques). Los
  números están en `GearAdvisor/Data/SimWeights.lua`, generados con `python3 tools/mythicsim/update.py` (solo cifras, con
  fecha y versión del cliente: 1.60.1.70707, fijado el 8 dic 2026).
  - De la simulación: crítico, celeridad, Intelecto (como mínimo el de antes, porque la simulación corta no gasta el maná:
    mide MP5 y Espíritu a 0), poder con hechizos de Reprensión y Mejora, y daño por escuela.
  - Igual que antes: golpe y pericia (topes y tabla de ataque; si el crítico sube, suben con él en la misma relación que
    ya tenía cada especialización), supervivencia, maná, arma y la estadística de referencia.
  - Paso a la escala de Allegro con una estadística que valen igual las dos: poder con hechizos (lanzadores), Fuerza
    (guerrero, Reprensión), poder de ataque (pícaro, Mejora), poder de ataque a distancia (cazador) o feral (felino). En
    Forever el índice de golpe y crítico sirve para golpes y hechizos: el crítico de Mejora suma los dos.
  - La Agilidad del pícaro, el cazador y el felino se recalcula con lo que da (con el crítico nuevo).
  - Lo que más cambia: Reprensión (Celeridad 27 de Fuerza por 1 %, poder con hechizos 1,93 de Fuerza por punto: antes 2 y
    0,5); Escarcha, Elemental, Equilibrio y Demonología ponen la Celeridad por delante del Crítico; Fuego casi no quiere
    Celeridad (0,7 de poder con hechizos por 1 %); cazadores y felino valoran mucho más el crítico; Arcano, el Intelecto
    (0,95). Las comprobaciones del simulador que daban por hecho lo contrario (Reprensión con la Fuerza delante, la
    Celeridad de Escarcha detrás del Crítico) se cambiaron a lo medido.
  - Aviso: MythicSim usa el cliente 1.60.1.70707. Los ajustes de clase del 4 y 7 de diciembre (pícaro, druida, paladín,
    sacerdote, chamán, cazador; https://foreverdb.net/article/december-7-hotfixes-talent-refund-class-tuning-live-badlands-buzzards)
    pueden no estar todavía en sus números. La tarea diaria vuelve a leerlo cada día y lo actualiza si cambia.
- **Fecha y fuente de cada build de talentos**: cada plan lleva `date` (la última vez que se revisó su reparto y sus
  talentos, sacada del historial del repo) además de `src`. La ventana de talentos las enseña bajo los árboles, y
  «Plan al chat» también. Se ponen con `ns.SetTalentDates` al final de cada `Data/Talents*.lua`.
- **Fuentes de respaldo de la tarea diaria**: desde el 8 dic 2026 www.icy-veins.com responde con un reto de Cloudflare a
  los programas (403 con `cf-mitigated: challenge`), también desde WebFetch. `tools/icyveins/update.py` comprueba la red
  al empezar (`--check-network`) y avisa la primera línea del informe; si Icy Veins no se puede leer, toma el orden de
  estadísticas de MythicSim, conserva talentos y mazmorras y da los enlaces de ForeverDB y Method para revisarlos. Wowhead
  (403 de CloudFront) y Mobalytics (Cloudflare) también bloquean a los programas.

## Lo que da la Agilidad y el poder de ataque, revisados (4.9.3, 5 de diciembre de 2026)
- Fuente de lo que da cada estadística: las páginas de estadísticas del cliente, https://foreverdb.net/stats/<clase>
  (warrior, paladin, hunter, rogue, priest, shaman, mage, warlock, druid). Además de lo de 4.9.1, la Agilidad da 2 de
  armadura en todas las clases; ahora también cuenta en el pícaro, el cazador y el druida feral (antes solo en las de
  placas y el oso).
- Cazador: la Fuerza vuelve a su valor de la escala (Bestias y Puntería 0,05, Supervivencia 0,3; en 4.9.1-4.9.2, 0).
  Según el cliente da 1 de poder de ataque cuerpo a cuerpo; la escala la valoraba y no había prueba para quitarla. Un
  objeto de poder de ataque da cuerpo a cuerpo y a distancia, así que vale lo de los dos (PA = PA a distancia + Fuerza).
- Cazador: la Agilidad sale de lo que da (2 de PA a distancia + 1 de cuerpo a cuerpo + crítico (52,9 por 1 %) +
  2 de armadura), y no al revés. Sacar el PA a distancia de la Agilidad de la escala lo dejaba por debajo de lo que vale
  el arma (cliente: 14 de poder de ataque = 1 de DPS en cada golpe; Supervivencia, PA a distancia x14 / DPS a
  distancia = 0,60), cuando la escala lo tiene exactamente a 14 (Bestias 1,00; Puntería 1,18; Supervivencia 1,28). Con
  eso la Agilidad del cazador vale un 5 % (Bestias), un 26 % (Puntería) y un 51 % (Supervivencia) más frente al resto.
  El pícaro conserva la Agilidad de la escala: su poder de ataque sale de ella y cumple lo del arma (1,29-1,30).
  Pruebas nuevas en el simulador: PA a distancia x14 >= DPS a distancia (cazador) y PA x14 >= DPS (pícaro).
- Brujo: sin mínimo de Aguante por Transfusión de vida. Da una cantidad fija de maná por uso y el Aguante solo da
  margen, así que no hay equivalencia demostrable: Aguante al valor de la escala (0,1 por punto; antes 0,26-0,29, y
  con él sus resistencias).
- Comprobación frente a la escala de referencia sin corregir (28 especializaciones): al nivel 60 hay 239 pesos
  distintos; 195 tienen su corrección demostrada (índices del cliente, identidades del cliente, topes, escuelas del
  simulador, sin Parada, y el reescalado de toda la especialización cuando cambia su estadística de referencia) y
  44 son los errores de la escala de 4.9.2. Ninguno queda sin causa. A los niveles 20-50, 282-283 distintos (los %
  de cada nivel), con el mismo resultado. Con la corregida, todos a menos de un 0,5 %.
- Correcciones al texto de 4.9.2: la Transfusión de vida ya no forma parte de las correcciones; y el escudo de las
  capturas da -43,8 % para Armas al 40 (no -45,1 %, que era el peto antes de contar las resistencias; el peto queda
  en -47,6 %). Furia: escudo -43,8 %, peto -46,0 %.

## Pesos de Forever iguales a la escala de referencia corregida (4.9.2, 5 de diciembre de 2026)
- Decisión del usuario: cada peso de Forever que no tenga un error demostrado de la escala de referencia toma su valor
  (antes, banda x0,67-x1,5 con las guías). Las guías ya no mueven los números; sus listas siguen en las notas del juego,
  marcadas como "Según las guías". No hay otra fuente medible: el simulador del cliente no publica pesos.
- Comprobado peso a peso en las 28 especializaciones a los niveles 20, 28, 40, 50 y 60: todos a menos de un 0,5 % de la
  escala corregida (con los % de cada nivel), salvo las 44 diferencias demostradas de abajo.
- Correcciones de la escala que se mantienen (sección 4.9.1): índices del cliente, lo que da cada estadística, mínimo
  del golpe y la pericia por la tabla de ataque, Transfusión de vida del brujo, escuelas por el simulador, sin Parada
  donde no existe y el poder con hechizos de "solo daño".
- Las 44 diferencias que quedan, todas errores demostrados de la escala:
  - Resistencias (28, una por especialización): de 0,04 a 0,4 de Aguante por punto sin relación con la vida ni el
    daño; aquí, fórmula de reducción (0,078 subiendo y 0,077 al 60 con 15 de vida por Aguante).
  - Habilidad con armas (7: Armas, Furia, Reprensión, los tres pícaros y Mejora): la escala no la cuenta, y reduce los
    golpes de refilón y los fallos.
  - Varita (4: los tres magos y Sombras): la escala no la cuenta, y en el simulador del cliente es el 5-10 % del daño
    de los magos (https://foreverdb.net/class/Mage/pve) y el 3-8 % del de Sombras
    (https://foreverdb.net/class/Priest/pve). Los brujos y los sacerdotes sanadores no tienen ese dato: su varita ya
    no cuenta (antes 1 y 0,5).
  - Armadura de los tres tanques (3): fórmula de reducción. Guerrero y paladín al 60, 0,064 y 0,047 de Aguante por
    punto (fórmula 0,040-0,069 contra nivel 63; la escala, 0,02); guardián 0,139 (fórmula 0,058-0,214).
  - Agilidad del guerrero y el paladín protección (2): crítico + esquiva + 2 de armadura; con la armadura de la fórmula
    sale exactamente la diferencia (guerrero al 60: 0,74 + 2 x (0,064 - 0,02) = 0,83).
- Cambios en el cálculo por nivel (solo Forever), para que cada nivel siga la misma escala:
  - Sin Intelecto ni Espíritu extra al subir (lanzadores, sanadores, cazador, paladín y chamán).
  - Sin perfil de subida propio de los sacerdotes (Espíritu >= 0,6 y varita >= 3).
  - Armadura del guardián subiendo: fórmula contra monstruos de tu nivel, 2,8 x 78 x nivel / (15 x (225 x nivel + 400))
    de Aguante por punto (~0,06; antes la del 60).
- Lo que más cambia: el guerrero protección pone la Defensa delante del Aguante (2,52 frente a 2,10 por punto) y valora
  más esquiva, parada y Agilidad; el guardián, al revés (Aguante 1,10 > Defensa 0,99). Reprensión: Pericia > Golpe >
  Fuerza = poder de ataque > Crítico > Intelecto > poder con hechizos. Más Intelecto y Espíritu en sanadores y más maná
  en el cazador. Con las capturas del guerrero: Armas y Furia dan exactamente lo de la escala corregida con nivel
  (hombreras -44,1 % y -45,6 % al 28; escudo -45,1 % al 40); Protección, hombreras -12,0 % al 28 y -7,0 % al 40
  (-11,0 y -6,2), por la armadura de la fórmula.

## Escala de referencia corregida y banda de criterio (4.9.1, 5 de diciembre de 2026)
- Objetivo: que cada peso de Forever coincida con una escala de referencia de nivel 60 corregida, o que cada diferencia que
  quede tenga una razón demostrada. Se compara peso a peso a los niveles 20, 28, 40, 50 y 60 (con los % de cada nivel).
- Correcciones demostradas de la escala de referencia antes de comparar:
  - Índices de Forever por 1 % (cliente): crítico 14, golpe 10, esquiva 12, parada 15, bloqueo 5; pericia 10 por 1 %.
  - Lo que da cada estadística (cliente): Fuerza = 2 de poder de ataque (1 en el pícaro, 0 en el cazador); Agilidad por
    1 % de crítico de cada clase y la armadura que da; el poder de ataque feral; el poder con hechizos de "daño y
    sanación" vale como daño y como sanación, y el de "solo daño" vale lo mismo que el poder con hechizos para los
    lanzadores de daño (antes 0) y nada para los sanadores (antes 0,33, sin fuente).
  - Tabla de ataque: por debajo del tope, 1 % de golpe vale al menos lo que 1 % de crítico (y la pericia, al menos lo que
    el golpe en cuerpo a cuerpo); el Aguante del brujo, al menos lo que da su Transfusión de vida.
  - Escuelas según el reparto del simulador del cliente (combate de 180 s, nivel 60): Equilibrio, Cólera 66 %, Fuego
    lunar 19 % y Enjambre de insectos 15 % (Naturaleza 0,81, Arcano 0,19); Elemental, Descarga de relámpagos 74 %,
    Sobrecarga 11 % y Choque de llamas 14 % (Naturaleza 0,86, Fuego 0,14, Escarcha 0); Arcano, sin Fuego ni Escarcha.
  - Sin parada para magos, sacerdotes, brujos, druidas y chamanes (no la tienen).
- Paladín Reprensión: el simulador del cliente reparte su daño al 60 en ataques automáticos 48 %, Sello de orden 29 % y
  Golpe sagrado 18 %, todo sobre el arma. Su poder con hechizos baja de 2,2 a 1,45 (Fuerza 2) y queda detrás de la
  Fuerza, en contra de la lista de Method. Fuente: https://foreverdb.net/class/Paladin/pve
- 1 de diciembre de 2026: 15 de vida por cada punto de Aguante por encima de 20 (antes 10), la vida de un personaje que
  sube aumenta un 25 % y el daño de los enemigos de fuera un 20 %
  (https://foreverdb.net/article/december-1-hotfixes-stamina-health-food-potions-creature-damage). Con eso:
  - Resistencias: 0,078 de Aguante por punto mientras subes y 0,077 al 60 contra jefes de nivel 63 (antes 0,09 y 0,04;
    el 0,04 bajaba al tener más vida, cuando la cuenta dice lo contrario).
  - Armadura de los tanques: 0,9 de la de 4.9.0 (al 60, y el guerrero protección al subir: 0,035 de Aguante por punto a
    nivel 40); el paladín protección al subir, 0,035 como el guerrero (antes 0,017, un fallo).
  - Sin el Aguante extra (+0,25) de los que no son tanque al subir: las guías de subida del cliente
    (https://foreverdb.net/class/Warrior/pve y las de cada clase) ponen el Aguante el último.
  - Solo en Forever: las demás versiones conservan 10 de vida por Aguante, sus resistencias y el Aguante extra al subir.
- Paladín protección, tanque desde el nivel 1 (como el guerrero desde 4.8.4): con el perfil de subida mezclado, a nivel 40
  su esquiva, parada, Defensa y poder con hechizos quedaban fuera de la escala de referencia. El Aguante sigue primero.
- Lanzadores y sanadores: la Agilidad (armadura y esquiva) ya no se toca al subir como si les diera crítico físico.
- Lo que no se puede medir en el cliente (criterio de las guías) queda **entre x0,67 y x1,5** de la escala de referencia
  corregida: se lleva a x0,70 o x1,45 lo que se salía, y lo que valía 0 entra a x0,70. Ejemplos: Espíritu de sanadores y
  lanzadores, MP5 del cazador y del brujo, esquiva y parada de quien no tanquea, Celeridad de los tanques.
- Diferencias que quedan, todas errores demostrados de la escala de referencia (46, iguales a los niveles 20, 28, 40, 50
  y 60; ninguna sin explicar):
  - Resistencias (las 28 especializaciones): la referencia da de 0,04 a 0,4 de Aguante por punto según la especialización, sin relación con la
    vida ni con el daño recibido; aquí salen de la fórmula de reducción.
  - Varita y habilidad con armas (16): la referencia no las cuenta. La varita es el 5-10 % del daño de los magos y el
    3,7 % del sacerdote sombras en el simulador del cliente (https://foreverdb.net/class/Mage/pve,
    https://foreverdb.net/class/Priest/pve); la habilidad con armas reduce los golpes de refilón (glancing).
  - Armadura de los dos tanques de placas (2): la fórmula de reducción contra nivel 63 da 0,040-0,069 de Aguante por
    punto; la referencia, 0,02.
- Comprobación con las capturas del guerrero protección (hombreras de +9 Agilidad frente a +8 Fuerza +2 Agilidad +1
  Aguante): -10,4 % al 28 (referencia corregida -11,0), -6,2 % al 40 (-6,2) y +0,2 % al 60 (-1,6).

## Equilibrio de todas las especializaciones de Forever (4.9.0, 5 de diciembre de 2026)
- Petición del usuario: aplicar a todas las clases y especializaciones de Forever, de manera equilibrada, la revisión que
  se hizo con el guerrero. Cada peso que es criterio queda en la **media geométrica** entre el de las guías (Icy Veins y el
  consenso de la sección del 60) y una escala de referencia de nivel 60 de Classic corregida con los datos del cliente de
  Forever (índice por 1 %: crítico 14, golpe 10, esquiva 12, parada 15, bloqueo 5; Agilidad por 1 % de crítico de cada
  clase). Las dos escalas se comparan con la misma estadística de referencia, que no se toca: Fuerza o Agilidad (la mayor)
  en los de cuerpo a cuerpo y a distancia, poder con hechizos en los lanzadores, sanación en los sanadores y Aguante en
  los tanques.
- No se equilibra lo que sale de la mecánica: golpe y pericia (tabla de ataque y topes: por debajo del tope, 1 % de golpe
  vale al menos lo que 1 % de crítico), la armadura de los tanques (fórmula de reducción), las resistencias, la Agilidad
  de guerrero, paladín y chamán (se calcula con su crítico, esquiva y armadura; al chamán tampoco le da poder de ataque,
  según el cliente) y la Defensa del guerrero protección (equilibrada pasaba por delante del Aguante, que las guías ponen
  lo primero).
- Identidades que se mantienen tras equilibrar: Fuerza = 2 de poder de ataque (guerrero, paladín, chamán y druida);
  Fuerza = poder de ataque en el pícaro; poder de ataque feral = poder de ataque en el druida. Donde la Agilidad da poder
  de ataque (cliente, nivel 60: pícaro 1 y 29 de Agilidad por 1 % de crítico; cazador 2 a distancia, 1 cuerpo a cuerpo y
  52,9; druida felino 1 y 20), la Agilidad cambia con lo que vale lo que da, conservando la prima de las guías: pícaro
  1,85 a 2,10-2,13; cazador Puntería 2,4 a 2,62 y Supervivencia 2,6 a 2,92 (Bestias, feral y guardián no cambian de forma
  apreciable). El simulador comprueba estas identidades en todas las especializaciones.
- Cambios más visibles: el Aguante de los de daño cuerpo a cuerpo sube de 0,1-0,2 a 0,24-0,4 (vida en mazmorra); el
  Intelecto y el Espíritu de lanzadores y sanadores suben algo (Espíritu de los sacerdotes 0,6-0,8 a 0,93-1,07); el maná
  del cazador cuenta más (Intelecto 0,35 a 0,8); el DPS del arma de los de cuerpo a cuerpo baja un 10-15 %; los tanques
  valoran más esquiva, parada y bloqueo (guerrero 7/6,5/2,5 a 11,1/10,9/3,9; paladín 8/7/6 a 11,9/11,5/7,1) y el guardián
  algo menos (esquiva 11 a 7,4, Agilidad 1 a 0,73, coherente con la armadura de la Agilidad, que el oso no multiplica).
- Lo que queda distinto de la escala de referencia es, por construcción, la mitad del camino en escala logarítmica (un
  peso que era x3 queda en x1,7), salvo lo mecánico de arriba. Comprobación con los casos de las capturas del guerrero
  protección (hombreras de +9 Agilidad frente a +8 Fuerza +2 Agilidad +1 Aguante): -10,3 % al 28 (referencia con nivel
  -11,0), -6,5 % al 40 (-6,2) y -0,2 % al 60 (-1,6); escudo de +8 Aguante frente a +7 Fuerza al 40, +9,7 % (+6,3).

## Consenso de prioridades al nivel 60 (4.4.1, 24 de noviembre de 2026) — Icy Veins como fuente principal
Regla: si Icy Veins publica la lista de Forever, manda Icy Veins; las demás guías solo desempatan. Si Icy Veins aún
no la publica (solo guía de subida), consenso de Method, Wowhead, Mobalytics, wow.gg, Warcraft Tavern, Conquest
Capped y MythicSim. Tope de golpe: 8 % cuerpo a cuerpo/distancia, 17 % hechizos.

| Especialización | Fuente | Prioridad | Allegro |
|---|---|---|---|
| Guerrero Armas | Icy Veins | DPS del arma > Golpe > Pericia > Crítico > Fuerza | igual |
| Guerrero Furia | Icy Veins | (Golpe) > Pericia > Crítico > Fuerza | igual |
| Guerrero Protección | Icy Veins | Defensa: Aguante; ataque: Pericia > Golpe > Agilidad > Fuerza | igual |
| Paladín Reprensión | Icy Veins (Choque Sagrado) | DPS del arma > Golpe > Poder con hechizos > Crítico | 4.9.1: Golpe > Pericia > Fuerza = PA > Poder con hechizos (simulador del cliente) |
| Paladín Protección | Icy Veins + Timesaver | Aguante > Poder con hechizos > Intelecto > Fuerza | ajustado en 4.4.1 |
| Paladín Sagrado | Wowhead | Sanación > Intelecto > Crítico > Espíritu | igual |
| Cazador Supervivencia | Icy Veins | Golpe > Crítico > Agilidad > PA > daño del arma | ajustado en 4.4.1 |
| Cazador Bestias | Icy Veins (subida) + Mobalytics | daño del arma y Agilidad > Golpe > Intelecto > Aguante | igual |
| Pícaro Combate | Icy Veins | Golpe > Agilidad > daño del arma > Crítico > Celeridad | igual (Pericia tras el golpe, de otras guías) |
| Pícaro Asesinato | Icy Veins | Golpe hasta el tope > Agilidad | igual |
| Sacerdote Sombras | Method, Wowhead, Conquest Capped | Golpe > Daño Sombras ~ Crítico > Intelecto > Espíritu | ajustado en 4.4.1 |
| Chamán Elemental | Method, Wowhead, Mobalytics, MythicSim | Golpe > Poder ~ Crítico (Celeridad) > Intelecto > MP5 | ajustado en 4.4.1 |
| Chamán Mejora | Icy Veins + Method (tras el parche del 12 nov) | DPS del arma > Golpe > Fuerza > Intelecto > Crítico = Agilidad | igual |
| Mago Arcano | Icy Veins | Golpe (17 %) > Poder > Crítico > Intelecto > MP5 > Espíritu | igual |
| Mago Escarcha | Wowhead (Timesaver) | Golpe > Crítico > Daño > Intelecto > Espíritu | igual |
| Brujo Aflicción / Demonología | Icy Veins | Golpe > Poder > Crítico > Celeridad | igual |
| Brujo Destrucción | Icy Veins | Crítico e Intelecto centrales (Ruina) | igual |
| Druida Equilibrio | Icy Veins (+ wow.gg) | Golpe (17 %) > Crítico > Poder > Intelecto | igual |
| Druida Restauración | Icy Veins | Sanación > Intelecto > Espíritu > MP5 | igual |
| Druida Feral | Icy Veins | DPS del arma muy potente (sobre todo tanque) | igual |

Fuentes: páginas de prioridad de Forever de Icy Veins (https://www.icy-veins.com/wow-forever/…-pve-stat-priority),
Method (https://www.method.gg/wow-forever/class-guides/shadow-priest, …/enhancement-shaman), Wowhead
(https://www.wowhead.com/forever/guide/classes/priest/shadow/stat-priority-pve-dps, …/shaman/elemental/…,
…/mage/frost/…, …/paladin/holy/…), Mobalytics (https://mobalytics.gg/wow-forever/classes/beast-mastery-hunter-guide-progress,
https://mobalytics.gg/wow-forever/profile/tiqqle-wwhr2p/classes/elemental-shaman-guide-talents-rotation-stats-and-more),
Conquest Capped (https://conquestcapped.com/guides/wow-forever/), MythicSim (https://mythicsim.com/wow-forever/stat-priority/elemental-shaman),
Timesaver (https://timesaver.gg/tools/wow-forever/bis/paladin/protection), Icy Veins (parche del chamán del 12 nov:
https://www.icy-veins.com/wow-forever/news/shaman-class-tuning-went-live-wow-forever-hotfixes-november-12th/).
