# Fuentes de datos de GearAdvisor

Datos recopilados el 7 de noviembre de 2026. En el juego, pasa el ratón por **Prioridad** (pestaña **Equipo**) para ver
la fuente de los pesos de tu especialización. Las prioridades son puntos de partida: simula tu personaje
(Raidbots/SimC) e importa tus pesos con `/ga importar` para afinarlos.

## Botín de jefes y probabilidades (versión 2.0)
- **AtlasLootClassic** (GPL-2.0), https://github.com/Hoizame/AtlasLootClassic, commit `8e99341` (12 may 2024):
  `data.lua` (mazmorras y bandas 1-60), `data-tbc.lua` (TBC normal/heroico y bandas), `droprate.lua` y
  `droprate_override.lua` (probabilidades de Wowhead Classic por PNJ). Convertidos a `Data/Loot_*.lua` con un script
  que lee los archivos como texto (no ejecuta su código). 308 jefes de Classic (2.135 objetos con %) y 120 de TBC.
- AtlasLoot no incluye probabilidades de TBC ni de WotLK: en TBC el addon muestra `~1/N` y lo que observa el jugador.
- **Retail, MoP Classic y Cata Classic**: Diario de encuentros del juego (`EJ_GetInstanceByIndex`,
  `EJ_GetEncounterInfoByIndex`, `C_EncounterJournal.GetLootInfoByIndex`), igual que lo usa el código oficial de
  Blizzard_EncounterJournal en cada rama. Blizzard no publica probabilidades por objeto: se muestra `~1/N`.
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

## GearScore e inspección (versión 2.3)
- TacoTip 0.9.8 (AcidBomb, MIT): fórmula y constantes de GearScore (`gearscore.lua`: SlotMOD por ranura, tablas A/B/C,
  escala 1,8618, tramos de 200/400/1000 por versión, Empuñadura de titán x0,5, cazadores x0,3164 / x5,3224) y posiciones
  de los textos en la hoja de personaje (72/270 px, 248/260 px) y de inspección (141/153 px). Revisado como texto;
  GearAdvisor lo implementa por su cuenta.
- Inspección con `NotifyInspect`, `CanInspect`, `CheckInteractDistance` (solo Classic), evento `INSPECT_READY`,
  `C_SpecializationInfo.GetInspectSpecialization` / `GetInspectSpecialization` y
  `C_SpecializationInfo.GetSpecializationInfo(pestaña, true, false, unidad)` para los talentos de Classic.
- Pawn: tabla pública `PawnCommon.Scales[nombre].Values`.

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
- Pesos SimC (Noxxic, cadenas Pawn): https://www.noxxic.com/wow/guide/destruction-warlock/stat-priority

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
- Sufijo `_Camelot` / `_Forever` y WOW_PROJECT_ID: https://github.com/Shtian/bff-wow/issues/3
- Carpeta `_forever_\Interface\AddOns`: https://www.icy-veins.com/wow-forever/news/get-wow-forever-ready-to-play-pre-install-your-addons-early/
- Estadísticas y topes (golpe, pericia, celeridad): https://www.warcrafttavern.com/forever/guides/stats/
- Furia: https://www.icy-veins.com/wow-forever/fury-warrior-melee-dps-pve-stat-priority
- Armas: https://www.icy-veins.com/wow-forever/arms-warrior-melee-dps-pve-stat-priority
- Protección (guerrero): https://www.icy-veins.com/wow-forever/protection-warrior-tank-pve-stat-priority
- Reprensión: https://www.icy-veins.com/wow-forever/retribution-paladin-melee-dps-pve-stat-priority
- Equilibrio: https://www.icy-veins.com/wow-forever/balance-druid-ranged-dps-pve-stat-priority
- Aflicción: https://www.icy-veins.com/wow-forever/affliction-warlock-ranged-dps-pve-stat-priority
- Mejora: https://www.icy-veins.com/wow-forever/enhancement-shaman-melee-dps-pve-stat-priority
- Paladín Protección (beta): https://wow.gg/guides/wow-forever-protection-paladin-beta
- Sacerdote Sombras (beta): https://wow.gg/guides/wow-forever-shadow-priest-beta
- Chamán (golpe 17 %): https://www.warcrafttavern.com/forever/guides/shaman/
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
