# Tempo Suite 3.0 — GearAdvisor + Quest Radar + Tempo Engine

Un solo addon para subir de nivel sin tiempos muertos: **GearAdvisor** (equipo), **Quest Radar**
(misiones y navegación) y el nuevo **Tempo Engine** (ritmo: pull mínimo, viajar regenerando y
bolsas), funcionando juntos y con todas las funciones originales de los dos addons.

| Módulo | Qué conserva | Qué gana al ir junto |
|---|---|---|
| **GearAdvisor** 2.3 | Tarjeta del tooltip (MEJORA/PEOR…), nota S–F, GearScore e inspección, prioridad de estadísticas, plan por ranura, lista de deseos, avisos de botín, Pawn, jefes y botín, macros, profesiones. `/ga` | Evalúa las **recompensas de las misiones** y Quest Radar resalta las que te mejoran. |
| **Quest Radar** 1.3 | Rastreador, flecha, iconos sobre enemigos, brillo en objetos, minimapa y mapa, notas de QuestieDB, grupo, diario, misiones por zona, buscador, avisos, automático. `/qr` | Llega a **todas las versiones** de GearAdvisor (Classic Era, TBC, WotLK, Cata, MoP); en Classic los iconos sobre enemigos salen de QuestieDB. |
| **Tempo Engine** (nuevo) | — | **Pull mínimo (MVP)**, **viaje y combate intercalados (CTI)**, **predicción de bolsas**, listos del grupo y eficiencia de la sesión. `/tempo` |

## Instalación

1. Cierra el juego.
2. Copia la carpeta `TempoSuite` en `World of Warcraft\<versión>\Interface\AddOns\`
   (`_retail_`, `_classic_`, `_anniversary_`, `_classic_era_` o la carpeta de Forever).
   La ruta final debe ser `...\Interface\AddOns\TempoSuite\TempoSuite.toc`.
3. Recomendado en Classic y Forever: deja también la carpeta **QuestieDB** (viene con Questie).
   Da las notas del mapa, el buscador, las misiones por zona y, en Classic, los iconos sobre enemigos.
4. **Si ya usabas GearAdvisor o Quest Radar sueltos**, déjalos activados la primera vez que entres
   con cada personaje: Tempo Suite copia tus opciones, lista de deseos, botín aprendido y el diario.
   Después aparece una ventana para desactivarlos (solo para ese personaje) y recargar.
   Mientras sigan activos, esa parte la hace el addon suelto y Tempo Suite no la duplica.
5. En el juego: `/tempo` (suite y HUD), `/ga` (equipo), `/qr` (misiones).

### Versiones compatibles

| Versión | TOC | Interfaz |
|---|---|---|
| Retail (Midnight) | `TempoSuite_Mainline.toc` | 120107, 120105 (y 110007) |
| Mists of Pandaria Classic | `TempoSuite_Mists.toc` | 50505, 50504 |
| Cataclysm Classic | `TempoSuite_Cata.toc` | 40402 |
| Wrath of the Lich King Classic | `TempoSuite_Wrath.toc` | 30404, 30403 |
| Burning Crusade Classic / Anniversary | `TempoSuite_TBC.toc` | 20506, 20505 |
| Classic Era / Hardcore | `TempoSuite_Vanilla.toc` | 11509, 11508, 11506 |
| World of Warcraft: Forever | `TempoSuite_Camelot.toc` / `_Forever.toc` | 16001 |
| Cualquier otra | `TempoSuite.toc` (multi-interfaz, todas las anteriores) | — |

Cada cliente carga su TOC; `TempoSuite.toc` es el TOC multi-interfaz de la especificación
(incluye 110007, 11506 y 30403) y sirve de respaldo. Si sale "desactualizado" tras un parche, marca
*Cargar addons desactualizados* o pon en `## Interface:` el número de `/dump select(4, GetBuildInfo())`.

## Tempo Engine

El HUD de Tempo (se mueve arrastrándolo; clic: opciones; clic derecho: menú) muestra:

```
[logo] TEMPO                                       86% eficiencia
Regenerando maná · listo en 8 s
[Vida 72% ==============-----|----]  70%      (la marca | es el umbral)
[Maná 41% ========-----------|----]  60%
[flecha]  Regenera 3 s más y sal (25 s de viaje)
[matar]   En ruta: Lobo joven (faltan 5) · atácalo cuando estés listo
[bolsa]   14 huecos libres · llenas en ~12 min
[grupo]   Grupo: 2/3 listos · Luis 8 s
Eficiencia 86% · regenerando 3:20 · parado 1:05 · 42:10
```
(Esquema del texto; en el juego las líneas llevan los iconos de Quest Radar y solo salen las que aplican.)

**Pull mínimo (MVP).** Tempo aprende de cada combate (`PLAYER_REGEN_DISABLED` → `PLAYER_REGEN_ENABLED`)
cuánta vida y maná te cuesta un pull normal, con su variación. El umbral es la media + un margen
(*Prudente*, *Normal*, *Atrevido*; *Auto* = Prudente en Hardcore). Las líneas blancas de las barras
marcan lo que necesitas; cuando lo alcanzas suena el aviso de "listo" (como una comprobación de banda).
Con menos de 3 combates usa un umbral prudente fijo. La velocidad de regeneración se mide sola
(parado, moviéndote y comiendo/bebiendo) para calcular cuánto te falta.

**Viaje y combate intercalados (CTI).** Con la flecha de Quest Radar puesta, Tempo calcula si,
regenerando por el camino, llegas al objetivo con lo justo para el siguiente pull:
*"Sal ya: 40 s de viaje y llegas con 78 % de maná"* o *"Regenera 6 s más y sal"*. Además mira los
enemigos con icono de Quest Radar que tienes delante, en la dirección de la flecha: *"En ruta: Lobo joven
(faltan 5) · atácalo sin desviarte"*, o *"Peligro en ruta"* si es élite o tiene 3+ niveles más.

**Predicción de bolsas.** Mide a qué ritmo ocupas huecos (sin contar ciudades) y por combate, y avisa
antes de que se llenen (*"llenas en ~6 min"*). El tooltip del HUD lista qué vender o tirar: basura gris y
equipo que GearAdvisor dice que no mejora a ninguna de tus especializaciones (nunca objetos de misión
ni de tu lista de deseos).

**Grupo.** Los compañeros con Tempo Suite comparten en segundo plano si están listos para el pull, su vida,
maná y cuánto les falta (*"Grupo: 2/3 listos · Luis 8 s"*). El progreso de misiones del grupo sigue
llegando por Quest Radar.

## Sinergias GearAdvisor × Quest Radar

- **Rastreador:** las misiones cuya recompensa te mejora llevan fondo verde y `+6%` (icono de subida).
  Estrella dorada si la recompensa está en tu lista de deseos; azul si mejora otra de tus especializaciones.
- **Tooltips:** al pasar el ratón por la misión en el rastreador, por quien la da o por su nota en el mapa
  ves qué recompensa te mejora, cuánto y cuánto sube tu GearScore.
- **Al entregar:** la marca "Más valiosa" de Quest Radar pasa a "Mejora +6 %" sobre la recompensa que
  más te mejora (si tienes la entrega automática con elección, la elige).
- **Al aceptar** una misión con mejora, aviso en pantalla.
- Las recompensas se leen del registro de misiones (fuera de combate, sin tocar el registro si lo tienes
  abierto) y de la ventana de misión, y se recuerdan (en Classic, para todos tus personajes).

## Comandos

| Comando | Acción |
|---|---|
| `/tempo` | Ventana de Tempo Suite (Tempo, Ruta y bolsas, Sinergias, Módulos) |
| `/tempo menu` · `/tempo hud` · `/tempo bloquear` | Menú rápido · mostrar/ocultar el HUD · fijar su posición |
| `/tempo stats` · `/tempo reiniciar` | Eficiencia de la sesión · ponerla a cero |
| `/tempo bolsas` · `/tempo aprender` | Predicción de bolsas · olvidar lo aprendido de tus combates |
| `/tempo modulos` · `/tempo version` · `/tempo debug` | Estado de los módulos · versiones · depuración y coste de eventos |
| `/tempo ga …` · `/tempo qr …` | Igual que `/ga …` y `/qr …` |
| `/ga …` | Todos los comandos de GearAdvisor (ver `docs/GearAdvisor_README.md`) |
| `/qr …` | Todos los comandos de Quest Radar (ver `docs/QuestRadar_LEEME.md`) |
| `/qr enemigos` | Mostrar u ocultar la ventana de enemigos de la zona |

**Ventana de enemigos de la zona** (Quest Radar, necesita QuestieDB): lista todos los enemigos de tus
misiones que hay en la zona en la que estás, con los élites, raros y únicos arriba. Cada fila funciona
como una macro `/targetexact`: al pulsarla busca a ese enemigo. Si está cerca lo selecciona, le pone la
calavera y un icono grande que late sobre su placa, y avisa cuando aparece. En combate se puede pulsar,
pero la lista solo se actualiza al salir. Atajo para el primero de la lista: *Buscar el primer enemigo
de la lista*, o una macro con `/click QuestRadarHuntButton1`.

Atajos de teclado (Opciones del juego > Atajos > AddOns): los de Quest Radar (mismos nombres que el addon
suelto, así que tus teclas siguen valiendo) y *Abrir Tempo Suite* / *Mostrar u ocultar el panel de Tempo*.
El compartimento de addons del minimapa (Retail) abre el menú de la suite.

## Arquitectura

```
TempoSuite/
  TempoSuite.toc, TempoSuite_<versión>.toc   TOC multi-interfaz y por versión (tools/build_toc.py)
  Bindings.xml                               Atajos de Quest Radar y de Tempo
  Core/TempoAPI.lua     Capa de compatibilidad multiversión (global TempoAPI, especificación §3)
  Core/Init.lua         Espacio de nombres, módulos, variables guardadas y migración
  Core/Locales.lua      Textos del núcleo y de Tempo (es/en)
  Core/Events.lua       Motor de eventos combinado + máquina de estados (especificación §4)
  Core/Hub.lua          /tempo, compartimento, aviso de addons sueltos duplicados
  GearAdvisor/          GearAdvisor 2.3 (Core, Data, Locales, UI) como módulo TS.GA
  QuestRadar/           Quest Radar 1.3 como módulo TS.QR
  Tempo/                Bridge, Engine, Pull (MVP), Interleave (CTI), Bags, Rewards, Party, HUD, Options
  Media/                Iconos (de Quest Radar)
  docs/                 Guías, fuentes y créditos de los addons originales
  tools/                Generador de TOC y simulador de la API (no hace falta para jugar)
```

- **Un espacio de nombres por módulo.** Cada archivo de GearAdvisor y Quest Radar empieza con
  `local _, TS = ...; local ns = TS.GA` (o `TS.QR`): el resto del código original no cambia y los nombres
  de los dos addons (`ns:On`, `ns:Fire`, `ns.UI`…) no chocan.
- **Motor de eventos combinado.** Un solo marco recibe los eventos del juego y los reparte por orden de
  registro a cada módulo, protegido con `pcall` y con su propio gestor de errores. Encima, una máquina de
  estados publica `COMBAT_START`/`COMBAT_END` (con la vida y el maná al empezar y al acabar),
  `INVENTORY_CHANGED`, `BAGS_CHANGED`, `QUESTLOG_CHANGED`, `QUEST_ACCEPTED`… Los mensajes internos de
  cada módulo también llegan a los demás (`GA_…`, `QR_…`).
- **Orden de carga (especificación §5):** núcleo → bases de datos (estadísticas, pesos y botín de
  GearAdvisor — `Data/Loot_*.lua` intactos —, registro de misiones y QuestieDB de Quest Radar) → lógica →
  integraciones de la interfaz. El último archivo (`Core/Hub.lua`) lanza `SUITE_READY` cuando todos los
  módulos han hecho su arranque.
- **Variables guardadas:** `TempoSuiteDB` (cuenta) y `TempoSuiteCharDB` (personaje), con una sección por
  módulo (`ga`, `qr`, `tempo`). Se copian de `GearAdvisorDB`, `QuestRadarDB`… la primera vez.
- **Módulos activables:** en `/tempo` > Módulos (requiere `/reload`). Si el addon suelto está activo, el
  módulo equivalente se apaga solo (sus eventos se silencian) y `/ga` o `/qr` siguen yendo al addon suelto.
- **Dependencias opcionales:** QuestieDB (notas, buscador, misiones por zona y, en Classic, iconos de
  enemigos), TomTom (flecha alternativa) y Pawn (importar escalas). HereBeDragons no hace falta: Quest Radar
  calcula distancias y rumbos con `C_Map`. Los datos de botín de AtlasLoot ya van dentro de GearAdvisor.

## Cómo se ha probado

Sin acceso al juego, con un simulador de la API escrito para esta fusión (`tools/sim`, Lua 5.1):

```
lua5.1 tools/sim/run.lua <RETAIL|MISTS|WRATH|TBC|VANILLA|FOREVER|LEGACY> [full|conflict|migrate]
```

Carga cada TOC en orden, lanza el arranque y recorre: comandos `/tempo`, `/ga`, `/qr`; todas las ventanas
y pestañas; registro de misiones, ventana de misión y entrega (recompensa marcada como mejora y resaltada
en el rastreador); tooltips de objetos; cuatro combates con regeneración (MVP aprende y avisa); flecha y
consejo de ruta; un enemigo de misión en una placa de nombre (con el tooltip moderno o, en Classic, con
QuestieDB); bolsas llenándose; mensajes de grupo; addons sueltos activos a la vez y migración de datos.
Las 7 versiones y los 3 escenarios terminan sin errores. **No sustituye a probarlo en el juego.**

## Limitaciones

- Todo lo de GearAdvisor y Quest Radar sigue igual (ver sus guías en `docs/`), incluidas sus limitaciones.
- Quest Radar está en español; Tempo y GearAdvisor, en español o inglés.
- Tempo no conoce la posición de los enemigos (el juego no la da a los addons): "en ruta" significa que su
  placa está delante de ti en pantalla mientras miras hacia la flecha.
- El consejo de ruta usa la flecha propia de Quest Radar; con la de TomTom no hay distancia que leer.
- Las recompensas de misiones que aún no has visto (ni en el registro ni al hablar con quien las da) no se
  conocen, así que las notas del mapa solo lo indican para las misiones ya vistas.
- En Retail (Midnight), en combate y dentro de instancias el juego oculta parte de la información
  (valores secretos): Tempo deja de calcular hasta que vuelve a poder leerla.

## Créditos y licencias

- **GearAdvisor** y **Quest Radar**: ver `docs/` (guías, fuentes de datos y créditos originales).
- Los datos de botín (`GearAdvisor/Data/Loot_*.lua`) proceden de **AtlasLootClassic** (GPL-2.0) y la lista
  de misiones ocultas (`QuestRadar/Data/QuestFilter.lua`) de **Questie** (GPL-3.0). Antes de publicar
  Tempo Suite, revisa que la licencia que elijas sea compatible con las dos (o retira esos archivos).
- Funciones de GearScore inspiradas en TacoTip (MIT); fórmula de GearScore/GearScoreLite.
