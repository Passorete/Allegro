# Tempo Suite 3.4.7 — GearAdvisor + Quest Radar + Tempo Engine + Guías

Un solo addon para subir de nivel sin tiempos muertos: **GearAdvisor** (equipo), **Quest Radar**
(misiones y navegación), **Tempo Engine** (ritmo: pull mínimo, viajar regenerando y bolsas) y
**guías de subida de nivel**, funcionando juntos. No necesita ningún otro addon ni usa datos de otros
addons: todo sale del propio juego y de lo que trae Tempo Suite.

| Módulo | Qué hace | Qué gana al ir junto |
|---|---|---|
| **GearAdvisor** | Tarjeta del tooltip (MEJORA/PEOR…), nota S–F, puntuación de equipo e inspección, prioridad de estadísticas, plan por ranura, lista de deseos, avisos de botín, jefes y botín, macros, profesiones. `/ga` | Evalúa las **recompensas de las misiones** y Quest Radar resalta las que te mejoran. |
| **Quest Radar** | Rastreador, flecha, iconos sobre enemigos, brillo en objetos, minimapa y mapa, grupo, diario, avisos, automático. `/qr` | Llega a **todas las versiones** (Classic Era, TBC, WotLK, Cata, MoP, Retail); en Classic los iconos sobre enemigos salen por su nombre. |
| **Tempo Engine** | — | **Pull mínimo (MVP)**, **viaje y combate intercalados (CTI)**, **predicción de bolsas**, listos del grupo y eficiencia de la sesión. `/tempo` |
| **Guías** | — | **Guías paso a paso** con la flecha de Quest Radar, botón para seleccionar al objetivo, botón del objeto y ayuda para aceptar y entregar. `/tempo guia` |

## Instalación

1. Cierra el juego.
2. Borra la carpeta `TempoSuite` antigua (si la tenías) y copia la nueva en
   `World of Warcraft\<versión>\Interface\AddOns\`
   (`_retail_`, `_classic_`, `_anniversary_`, `_classic_era_` o la carpeta de Forever).
   La ruta final debe ser `...\Interface\AddOns\TempoSuite\TempoSuite.toc`. Tus opciones se conservan.
3. **No necesita ningún otro addon.**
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

Cada cliente carga su TOC; `TempoSuite.toc` es el TOC multi-interfaz y sirve de respaldo. Si sale
"desactualizado" tras un parche, marca *Cargar addons desactualizados* o pon en `## Interface:` el número
de `/dump select(4, GetBuildInfo())`.

## Novedades 3.4.7: flecha paso a paso

- En los pasos con varios sitios (hablar con tres PNJ, matar en dos campamentos...), la flecha pasa al
  siguiente sitio en cuanto lo de ese sitio está hecho, sin tener que llegar a cada punto.

## Novedades 3.4.6: guías al día

- Guías actualizadas a la última versión publicada (10-11-2026) y elegidas con las mismas listas que usa
  el original en cada versión del juego. En Forever se añaden la **Guía de mazmorras 1-20/1-22** y la
  Guía de Supervivencia; también se actualizan, entre otras, Forever Alianza 11-20 y Skyborne.
- `tools/import_guides.py` vuelve a importarlas desde el repositorio público cuando haya versión nueva.

## Novedades 3.4.5: importar guías

- **Menú ≡ de la guía > Importar guía…** (o `/tempo guia importar`): pega el texto de una guía por pasos
  (con `#name` y `step`) o el archivo `.lua` entero de una guía; se toma lo que va entre `[[ ]]`, aunque
  traiga varias. Se guarda en la cuenta, sale en *Elegir guía* en todos los personajes a los que les sirve
  y se carga sola si es para el tuyo. Los colores con nombre del texto se pasan a los de la suite.
  "Borrar importadas" las quita.

## Novedades 3.4.4: botón "Seleccionar" en tu idioma

- Las guías nombran a los PNJ en inglés ("Deathguard Dillinger") y el juego en español los llama de otra
  forma ("Guardia de la Muerte Dillinger"), así que el botón no encontraba a nadie. Ahora usa también el
  nombre en color del texto del paso y el nombre propio (*Dillinger*). Además **aprende** el nombre real en
  cuanto lo ves (ratón encima, seleccionado, placa o al hablar con él), lo guarda y el botón lo usa siempre.
- Los nombres con "+" delante en la guía (".target +Coleman Farthing") ya no rompen el botón.

## Novedades 3.4.3: números de paso en el mapa

- **Números de paso en el minimapa y en el mapa del mundo**: el número de los próximos pasos de la guía en
  el sitio al que te manda cada uno (el actual, en dorado). Si varios van al mismo sitio se juntan ("6·9").
  Ratón encima: qué hay que hacer; clic: ir a ese paso. Se quitan en el menú ≡ de la guía o en `/tempo` > Guías.
- **Coordenadas de las guías** calculadas con los límites de cada mapa que da el juego (el mismo cálculo
  que usa el minimapa), con el método anterior solo de respaldo.
- Al entrar con una versión nueva, el chat dice "Tempo Suite 3.4.3 cargado": así sabes que el juego
  está usando la nueva.

## Novedades 3.4.2: tú decides dónde vas en la guía

- **Ir a un paso, volver atrás o reiniciar ya no te devuelve hacia delante.** El paso que eliges (clic en la
  lista, botón <, "Empezar la guía de nuevo") se queda a la vista aunque ya lo tengas hecho. Pone
  "ya hecho: marca o >": márcalo o pulsa > para seguir. Si lo completas mientras lo ves, avanza solo.
- Al ir a un paso anterior, los pasos que ya habías hecho después siguen hechos: al terminar vuelves a donde ibas.
- **Nueva opción "Saltar los pasos que ya tenías hechos"** (menú ≡ de la guía y `/tempo` > Guías). Desactivada,
  la guía va paso a paso desde donde tú digas: los pasos de misiones que ya entregaste no se saltan solos.

## Novedades 3.4.1: correcciones

- **Especialización** (GearAdvisor): en Classic Era, Hardcore, Anniversary y Forever se lee de tus talentos con
  la función actual del juego. Se recuerda la última vista, por si al entrar los talentos tardan en cargarse.
  Al hacer clic en el nombre de la especialización, en la ventana de GearAdvisor, eliges la tuya y queda
  **guardada** para ese personaje. Con clic derecho vuelve a detectarse sola. También con `/ga spec`.
- **Flecha de las guías**: los puntos con coordenadas del mundo (todas las guías de Forever y parte de las
  de TBC) se leían con la X y la Y cambiadas, y la flecha apuntaba a miles de metros. Ahora apunta al sitio
  del paso. Si el juego aún no sabe el nombre de una misión, la flecha usa el que da la guía en vez de un número.
- **Lista de pasos** debajo de la ventana de la guía: todos los pasos que te tocan, numerados, con los hechos
  en gris y el actual resaltado. La rueda del ratón la desplaza, al pasar el ratón ves el paso entero y con
  un clic vas a ese paso. Se quita desde el menú de la guía (≡ > Lista de pasos). "Paso X de Y" usa ahora la
  misma numeración.

## Novedades 3.4: independiente y más ligero

- **Sin rastro de otros addons**: fuera la base de datos externa de misiones y todo lo que dependía de
  ella, las integraciones con otros addons (flecha y escalas externas) y la fórmula de puntuación copiada.
  Cada función usa solo lo que da el juego.
- **Guías comprimidas**: se guardan en un formato propio que ocupa unas 3 veces menos (de 22 MB a 7 MB) y
  solo se descomprime la guía que eliges. Además, al entrar solo se guardan las guías de tu facción, raza y
  clase. Medido en el simulador, en la misma máquina: en TBC las guías se leen en la mitad de tiempo
  y el addon ocupa 4 MB tras cargar en vez de 9,8 MB; en Classic Era, 3,2 MB en vez de 5,2 MB.
- **Puntuación de equipo propia** (GearAdvisor): nivel de objeto × peso de la ranura × calidad, con el
  color de la calidad media de tu equipo. Sale en el tooltip de los objetos, al pasar el ratón por otros
  jugadores, en la hoja de personaje y con `/ga puntos`. Es una escala propia: los números cambian respecto
  a versiones anteriores.
- **Tooltips de Quest Radar nuevos**: en Classic, al pasar el ratón por un enemigo o un objeto de misión
  (cajas, carteles...) sale tu objetivo (*Lobo joven matado: 2/6*), y en grupo cómo van tus compañeros.
- **Menos trabajo en cada momento**: el minimapa ya no crea texto en cada fotograma para saber si te has
  movido, la guía guarda los puntos de cada paso en vez de recalcularlos cada medio segundo y solo mira
  tus auras cuando un paso las necesita (en combate cambian sin parar), y el HUD de Tempo solo recoloca
  sus filas cuando cambian.
- **Flecha**: si el juego sabe dónde está el siguiente paso de una misión en otra zona (Retail), la flecha
  y "Mostrar en el mapa" van allí.
- Tus opciones antiguas se limpian solas: las escalas que se habían copiado automáticamente de otro addon
  se quitan (vuelven los pesos de GearAdvisor) y tu progreso en las guías se conserva.

## Guías de subida de nivel

- **Ventana de la guía**: los pasos que tocan ahora, con el progreso, la distancia al siguiente punto,
  casillas para marcar a mano y pasos "mientras tanto" (lo que puedes ir haciendo por el camino).
- **Lista de pasos** debajo: todos los pasos numerados; clic para ir a uno, rueda para desplazarla.
- **Avanza sola**: al aceptar, completar o entregar misiones, conseguir objetos, subir de nivel, llegar a un
  punto, aprender un hechizo, coger un vuelo, fijar la piedra de hogar, hablar con el vendedor o el
  instructor… Los pasos que no son para tu raza, clase, facción o versión del juego no salen.
- **Flecha** al siguiente punto (la de Quest Radar).
- **Botón "Seleccionar"** con los enemigos o PNJ del paso y **botón del objeto** que el paso te pide usar.
  Se pueden poner en una tecla (Atajos > AddOns).
- **Ayuda con las misiones**: acepta y entrega solo las misiones del paso actual (con varias recompensas a
  elegir, eliges tú; Tempo te marca la mejor). Mantén **Mayús** para hacerlo a mano.
- **Al acabar una guía** carga la siguiente. Recomienda una al empezar según tu raza y nivel.
| WoW Forever | Speedrun 1-22, Guía de mazmorras 1-22 y Guía de Supervivencia 1-23 de Forever |
  comercio (SSF) y las mazmorras que quieres hacer.

| Versión | Guías incluidas |
|---|---|
| Classic Era / Hardcore / Anniversary | Speedrun 1-22 (Alianza y Horda) y Guía de Supervivencia 1-23 |
| Burning Crusade Classic / Anniversary | Las anteriores y las de TBC 1-30 (con elfos de sangre y draenei) |
| WoW Forever | Speedrun 1-22 de Forever, Guía de mazmorras 1-22 de Forever y Guía de Supervivencia 1-23 |
| Wrath, Cata, Mists, Retail | Ninguna (el motor está, pero no se incluyen guías) |

En español cuando el juego está en español. Comandos: `/tempo guia` (mostrar u ocultar),
`/tempo guia elegir`, `/tempo guia saltar`, `/tempo guia atras`, `/tempo guia reiniciar`, `/tempo guia importar`.

## Flechas de mejora y comparador (GearAdvisor)

- **Flecha verde** sobre los objetos de las **bolsas**, del **vendedor** y de la **ventana de botín** que
  mejoran lo que llevas para tu especialización (la flecha es más grande con mejoras de un 10 % o más).
  Usa la misma puntuación que la tarjeta del tooltip de GearAdvisor: pesos por especialización, topes de
  golpe, armadura de tu clase, ranuras dobles (anillos, abalorios) y armas de una o dos manos.
- **Flecha dorada**: la mejor mejora de cada ranura entre todo lo que llevas en las bolsas.
- **Ventana Comparar**: Ctrl+Alt+clic en cualquier objeto (bolsas, chat, botín…) o `/ga comparar`.
  Pone a la izquierda lo que llevas en esa ranura y muestra cada estadística, la diferencia, su peso y lo
  que aporta, con la puntuación total y el porcentaje de mejora. Puedes arrastrar objetos a las casillas.
- **Gemas (TBC a MoP)**: el tooltip dice qué gemas poner y si compensa respetar los colores para
  llevarse el bono de huecos o poner la mejor gema en todos. La puntuación del objeto ya cuenta así sus
  huecos (valores aproximados de calidad "rara"; las mixtas se calculan como media gema de cada color).
- **Tus pesos**: `/ga importar <cadena>` acepta la cadena de pesos que exportan las webs de simulación de
  personajes (`( Nombre: v1: "Escala": Fuerza=1.2, ... )`) o una lista `Estadística=valor`.
- **Objeto base**: las comparaciones usan siempre el objeto sin encantamientos ni gemas puestas.
- **Otras especializaciones**: el tooltip las enseña manteniendo Mayús (opción de GearAdvisor).
- Se desactivan en `/ga` > engranaje ("Flechas de mejora en bolsas", "Qué gemas poner").
- Las flechas salen en las bolsas del juego (no en bolsas de otros addons).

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

**Pull mínimo (MVP).** Tempo aprende de cada combate cuánta vida y maná te cuesta un pull normal, con su
variación. El umbral es la media + un margen (*Prudente*, *Normal*, *Atrevido*; *Auto* = Prudente en
Hardcore). Las líneas blancas de las barras marcan lo que necesitas; cuando lo alcanzas suena el aviso de
"listo". Con menos de 3 combates usa un umbral prudente fijo. La velocidad de regeneración se mide sola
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
- **Tooltips:** al pasar el ratón por la misión en el rastreador o por quien la da ves qué recompensa te
  mejora, cuánto y cuánto sube tu puntuación de equipo.
- **Al entregar:** la marca "Más valiosa" de Quest Radar pasa a "Mejora +6 %" sobre la recompensa que
  más te mejora (si tienes la entrega automática con elección, la elige).
- **Al aceptar** una misión con mejora, aviso en pantalla.
- Las recompensas se leen del registro de misiones (fuera de combate, sin tocar el registro si lo tienes
  abierto) y de la ventana de misión, y se recuerdan (en Classic, para todos tus personajes).

## Comandos

| Comando | Acción |
|---|---|
| `/tempo` | Ventana de Tempo Suite (Tempo, Ruta y bolsas, Sinergias, Guías, Módulos) |
| `/tempo menu` · `/tempo hud` · `/tempo bloquear` | Menú rápido · mostrar/ocultar el HUD · fijar su posición |
| `/tempo stats` · `/tempo reiniciar` | Eficiencia de la sesión · ponerla a cero |
| `/tempo bolsas` · `/tempo aprender` | Predicción de bolsas · olvidar lo aprendido de tus combates |
| `/tempo guia …` | Guías (ver arriba) |
| `/tempo modulos` · `/tempo version` · `/tempo debug` | Estado de los módulos · versiones · depuración y coste de eventos |
| `/tempo ga …` · `/tempo qr …` | Igual que `/ga …` y `/qr …` |
| `/ga …` | Todos los comandos de GearAdvisor (ver `docs/GearAdvisor_README.md`) |
| `/qr …` | Todos los comandos de Quest Radar (ver `docs/QuestRadar_LEEME.md`) |

Atajos de teclado (Opciones del juego > Atajos > AddOns): los de Quest Radar, los de las guías y
*Abrir Tempo Suite* / *Mostrar u ocultar el panel de Tempo*. El compartimento de addons del minimapa
(Retail) abre el menú de la suite.

## Arquitectura

```
TempoSuite/
  TempoSuite.toc, TempoSuite_<versión>.toc   TOC multi-interfaz y por versión (tools/build_toc.py)
  Bindings.xml                               Atajos de Quest Radar, de las guías y de Tempo
  Core/TempoAPI.lua     Capa de compatibilidad multiversión (global TempoAPI)
  Core/Init.lua         Espacio de nombres, módulos, variables guardadas y migración
  Core/Locales.lua      Textos del núcleo y de Tempo (es/en)
  Core/Events.lua       Motor de eventos combinado + máquina de estados
  Core/Hub.lua          /tempo, compartimento, aviso de addons sueltos duplicados
  GearAdvisor/          Módulo TS.GA (Core, Data, Locales, UI)
  QuestRadar/           Módulo TS.QR
  Tempo/                Bridge, Engine, Pull (MVP), Interleave (CTI), Bags, Rewards, Party, HUD, Options
  Guides/               Guide (registro y filtros), Pack (descompresor), Zones, Parser, Engine (pasos,
                        flecha, misiones), Window (ventana y selector) y Content/ (guías comprimidas)
  Media/                Iconos
  docs/                 Guías de GearAdvisor y Quest Radar y fuentes de datos
  tools/                Generador de TOC, compresor de guías, paquete y simulador (no hace falta para jugar)
```

- **Un espacio de nombres por módulo.** Cada archivo empieza con `local _, TS = ...; local ns = TS.GA`
  (o `TS.QR`), así los nombres de cada módulo (`ns:On`, `ns:Fire`, `ns.UI`…) no chocan.
- **Motor de eventos combinado.** Un solo marco recibe los eventos del juego y los reparte por orden de
  registro a cada módulo, protegido con `pcall`. Encima, una máquina de estados publica
  `COMBAT_START`/`COMBAT_END`, `INVENTORY_CHANGED`, `BAGS_CHANGED`, `QUESTLOG_CHANGED`, `QUEST_ACCEPTED`…
- **Orden de carga:** núcleo → datos (estadísticas, pesos y botín de GearAdvisor, registro de misiones de
  Quest Radar) → lógica → interfaz. El último archivo (`Core/Hub.lua`) lanza `SUITE_READY`.
- **Variables guardadas:** `TempoSuiteDB` (cuenta) y `TempoSuiteCharDB` (personaje), con una sección por
  módulo (`ga`, `qr`, `tempo`, `guide`).
- **Módulos activables:** en `/tempo` > Módulos (requiere `/reload`).
- **Guías comprimidas** (`tools/guidepack.py`): cada guía guarda su cabecera en texto normal y sus pasos
  comprimidos (LZ77 con caracteres imprimibles). `python3 tools/guidepack.py unpack` las devuelve a texto
  normal para editarlas y `pack` las vuelve a comprimir; `check` comprueba que la ida y vuelta es exacta.

## Cómo se ha probado

Sin acceso al juego, con un simulador de la API (`tools/sim`, Lua 5.1):

```
lua5.1 tools/sim/run.lua <RETAIL|MISTS|WRATH|TBC|VANILLA|FOREVER|LEGACY> [full|conflict|migrate]
```

Carga cada TOC en orden, lanza el arranque y recorre: comandos `/tempo`, `/ga`, `/qr`; todas las ventanas
y pestañas; registro de misiones, ventana de misión y entrega; tooltips de objetos y de enemigos; cuatro
combates con regeneración; flecha y consejo de ruta; un enemigo de misión en una placa de nombre; bolsas
llenándose; mensajes de grupo; addons sueltos activos a la vez y migración de datos. También descomprime
y lee **todas las guías** (las 132 de TBC, con sus 20.455 pasos, igual que antes de comprimirlas), recorre una
guía de prueba de principio a fin y mide el tiempo de carga y la memoria. Las 7 versiones y los 3
escenarios terminan sin errores. **No sustituye a probarlo en el juego.**

## Limitaciones

- Quest Radar está en español; Tempo y GearAdvisor, en español o inglés.
- En Classic Era y Forever el juego no dice qué enemigo suelta un objeto de misión: esos objetivos no
  llevan icono sobre el enemigo (los de "matar" sí, por su nombre).
- Tempo no conoce la posición de los enemigos (el juego no la da a los addons): "en ruta" significa que su
  placa está delante de ti en pantalla mientras miras hacia la flecha.
- Las recompensas de misiones que aún no has visto (ni en el registro ni al hablar con quien las da) no se
  conocen.
- En Retail (Midnight), en combate y dentro de instancias el juego oculta parte de la información
  (valores secretos): Tempo deja de calcular hasta que vuelve a poder leerla.

## Licencias de los datos incluidos

Algunos datos que trae Tempo Suite tienen su propia licencia, que hay que respetar al compartir el addon:

- **Guías** (`Guides/Content/`): Creative Commons BY-NC-SA 4.0 — uso **no comercial** y, si las cambias,
  compártelas con la misma licencia. Autoría, cambios y texto de la licencia en `Guides/Content/LICENSE.txt`.
- **Tablas de botín de Classic y TBC** (`GearAdvisor/Data/Loot_*.lua`): GPL-2.0. Origen y texto de la
  licencia en `GearAdvisor/Data/LICENSE.txt`.
