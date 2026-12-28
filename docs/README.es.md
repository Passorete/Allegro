# Allegro

*[English](../README.md) · Español*

**Descarga:** botón verde **Code** → **Download ZIP**, y después **cambia el nombre de la carpeta `Allegro-main` a `Allegro`**
(ver [Instalación](#instalación)). También en [CurseForge](https://www.curseforge.com/wow/addons/allegro) y en las [releases](https://github.com/Passorete/Allegro/releases/latest), listo para usar.

**Allegro** es un compañero de subida de nivel para World of Warcraft, pensado sobre todo para
**WoW Forever**. Junta en un solo addon cuatro partes que trabajan juntas:

| Parte | Qué hace | Comando |
|---|---|---|
| **GearAdvisor** | Te dice si un objeto te mejora: tarjeta en el tooltip, flechas de mejora en bolsas, vendedor y botín, comparador, nota S–F de tu equipo, prioridad de estadísticas por especialización y nivel, plan por ranura, lista de deseos, talentos recomendados, rotación y macros, profesiones, jefes y botín. | `/ga` |
| **Quest Radar** | Misiones: rastreador propio, flecha al objetivo, iconos sobre los enemigos de misión, brillo en los objetos, minimapa, progreso del grupo, diario e historial, entrega y elección de recompensa automáticas. | `/qr` |
| **Metronome** | Ritmo: aprende de tus combates cuánta vida y maná necesitas para el siguiente pull, te dice cuándo salir regenerando por el camino, predice cuándo se llenan las bolsas y qué vender, y mide la experiencia por hora. | `/allegro` |
| **Dungeon Guide** | Guía paso a paso de cada mazmorra (Forever y Retail): flecha grande con distancia y tiempo, mapa de ruta con plantas, salas, jefes y zoom, mini guía, camino en el minimapa y botín de cada jefe. | `/dg` |

Todo se abre desde una **ventana única** con barra lateral (`/allegro`) o desde el botón del minimapa.
No necesita ningún otro addon ni usa datos de otros addons: lo que no sale del propio juego lo trae Allegro.

## Instalación

1. **Descarga:** botón verde **Code** → **Download ZIP**, y descomprímelo.
2. **Cambia el nombre** de la carpeta `Allegro-main` a **`Allegro`**. El juego solo la carga con ese nombre.
3. **Cópiala** en `World of Warcraft\<versión>\Interface\AddOns\` (la carpeta de Forever, `_retail_`,
   `_classic_`, `_anniversary_` o `_classic_era_`). La ruta final debe ser
   `...\Interface\AddOns\Allegro\Allegro.toc`.

El zip de [CurseForge](https://www.curseforge.com/wow/addons/allegro) o de las [releases](https://github.com/Passorete/Allegro/releases/latest)
(`Allegro-<versión>.zip`) ya trae la carpeta `Allegro`: sáltate el paso 2.
En el juego: `/allegro` (ventana y HUD), `/ga` (equipo), `/qr` (misiones), `/dg` (mazmorras).

Para crear el zip que se sube a CurseForge: `python3 tools/package.py` (deja `dist/Allegro-<versión>.zip`
con la carpeta `Allegro` dentro y sin `tools/`).

### Versiones compatibles

| Versión | TOC | Interfaz | Guía de mazmorras |
|---|---|---|---|
| World of Warcraft: Forever | `Allegro_Forever.toc` / `Allegro_Camelot.toc` | 16001 | Sí |
| Retail (Midnight) | `Allegro_Mainline.toc` | 120107, 120105 (y 110007) | Sí |
| Mists of Pandaria Classic | `Allegro_Mists.toc` | 50505, 50504 | No |
| Cataclysm Classic | `Allegro_Cata.toc` | 40402 | No |
| Wrath of the Lich King Classic | `Allegro_Wrath.toc` | 38000, 30404, 30403 | No |
| Burning Crusade Classic / Anniversary | `Allegro_TBC.toc` | 20506, 20505 | No |
| Classic Era / Hardcore | `Allegro_Vanilla.toc` | 11509, 11508, 11506 | No |
| Cualquier otra | `Allegro.toc` (multi-interfaz) | todas las anteriores | No |

Cada cliente carga su TOC; `Allegro.toc` sirve de respaldo. Si sale "desactualizado" tras un parche, marca
*Cargar addons desactualizados* o pon en `## Interface:` el número de `/dump select(4, GetBuildInfo())`.

Novedades: [CHANGELOG.md](../CHANGELOG.md).

  se quitan (vuelven los pesos de GearAdvisor).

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

## Metronome

El HUD de Metronome (se mueve arrastrándolo; clic: opciones; clic derecho: menú) muestra:

```
[logo] METRONOME                                   86% eficiencia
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

**Pull mínimo (MVP).** Metronome aprende de cada combate cuánta vida y maná te cuesta un pull normal, con su
variación. El umbral es la media + un margen (*Prudente*, *Normal*, *Atrevido*; *Auto* = Prudente en
Hardcore). Las líneas blancas de las barras marcan lo que necesitas; cuando lo alcanzas suena el aviso de
"listo". Con menos de 3 combates usa un umbral prudente fijo. La velocidad de regeneración se mide sola
(parado, moviéndote y comiendo/bebiendo) para calcular cuánto te falta.

**Viaje y combate intercalados (CTI).** Con la flecha de Quest Radar puesta, Metronome calcula si,
regenerando por el camino, llegas al objetivo con lo justo para el siguiente pull:
*"Sal ya: 40 s de viaje y llegas con 78 % de maná"* o *"Regenera 6 s más y sal"*. Además mira los
enemigos con icono de Quest Radar que tienes delante, en la dirección de la flecha: *"En ruta: Lobo joven
(faltan 5) · atácalo sin desviarte"*, o *"Peligro en ruta"* si es élite o tiene 3+ niveles más.

**Predicción de bolsas.** Mide a qué ritmo ocupas huecos (sin contar ciudades) y por combate, y avisa
antes de que se llenen (*"llenas en ~6 min"*). El tooltip del HUD lista qué vender o tirar: basura gris y
equipo que GearAdvisor dice que no mejora a ninguna de tus especializaciones (nunca objetos de misión
ni de tu lista de deseos).

**Grupo.** Los compañeros con Allegro comparten en segundo plano si están listos para el pull, su vida,
maná y cuánto les falta (*"Grupo: 2/3 listos · Luis 8 s"*). El progreso de misiones del grupo sigue
llegando por Quest Radar.

**Planificador de viaje.** Con la flecha de Quest Radar puesta, compara ir andando (o montado) con volar
desde los puntos de vuelo que ya conoces y con la piedra de hogar, y si algo es claramente más rápido lo
dice en el HUD y en el chat: *"Vuela de Villadorada a Ventormenta · ahorras ~3 min"*. Los puntos de vuelo
se apuntan al abrir el mapa de vuelos, la posada al vincular la piedra y la velocidad de vuelo se aprende
en cada vuelo. Al abrir el maestro de vuelo te recuerda adónde volar. No cuenta barcos ni zepelines.

**Reabastecer y entrenar.** En el vendedor compra la comida, la bebida y la munición que ya llevas hasta
tener las que digas (20 y 1000 por defecto; nunca compra nada nuevo). En el instructor de tu clase aprende
los hechizos que puedas pagar (nunca en los de profesiones) y al subir a un nivel par te lo recuerda.
Se puede guardar siempre un mínimo de oro. Mayús al abrir el vendedor o el instructor: no hace nada.

**Botón de enemigo de misión y raros.** Un botón (con atajo de teclado) selecciona al enemigo con icono de
Quest Radar más a mano y le pone una marca de banda. Los raros cercanos dan un aviso en pantalla y un sonido.

**Polestar.** Si tienes [Polestar](https://www.curseforge.com/wow/addons/polestar-guides) instalado y la
flecha de Quest Radar no tiene objetivo, Metronome usa el destino de Polestar (por su interfaz pública,
`Polestar.Nav.API`) para "Sal ya", los enemigos en ruta y lo demás. Se apaga en Opciones > Ruta y bolsas.

## Subida y comodidad (1.3)

**Página Subida** (`/allegro subida`, en la barra lateral justo debajo de Inicio):

- **Para subir:** experiencia que falta, cuántos enemigos o misiones son (medias de tu nivel, o la fórmula
  clásica mientras aprende) y el tiempo a tu ritmo. El tooltip del HUD lo dice también.
- **Misiones listas para entregar (1.6):** suma la experiencia de las que ya puedes entregar y avisa en el chat, una
  vez por nivel, cuando con ellas subes. También en `/allegro left`. Se apaga en Opciones > Subida y comodidad.
- **Tooltip de los enemigos:** cuánta experiencia dan y cuántos como ellos te faltan; "gris" si ya no dan nada.
  En las versiones clásicas sale desde el primer enemigo (fórmula); en Retail, Cata y MoP cuando lo has matado una vez.
- **Dónde subir:** zonas para tu nivel (de tu facción o neutrales) y mazmorras para tu nivel; avisa cuando la
  zona en la que estás ya da poca experiencia. Rangos de las zonas clásicas, de TBC y de WotLK; las zonas nuevas
  de WoW Forever aún no salen.
- **Historial de niveles:** tiempo jugado en cada nivel, enemigos, misiones y muertes.
- **Al subir de nivel:** resumen del nivel que acabas y próximos pasos: puntos de talento sin gastar, montura
  (nivel 40 y 60 en Classic y Forever), mazmorra nueva para tu nivel y zona si la tuya se queda pequeña.
  Captura de pantalla y anuncio al grupo opcionales (modo avanzado).
- **Avisos:** misiones grises con el diario casi lleno (`/allegro grises`, y botón para abandonarlas con
  confirmación), habilidad con el arma baja y mascota de cazador descontenta.
- **Rangos viejos en las barras (1.7; Forever, Classic Era, TBC y Wrath):** cuando ya sabes un rango más alto de un
  hechizo y en tus barras sigue el viejo. Sale aquí, en el chat al aprenderlo y con `/allegro rangos`. No toca tus barras,
  y si llevas los dos rangos a la vez entiende que es a propósito. Se apaga en Opciones > Subida y comodidad.
- **Reutilizaciones de profesión (1.8; Forever, Classic Era, TBC y Wrath):** cuando una transmutación, el Paño lunar u
  otra de 10 horas o más vuelve a estar lista, en cualquiera de tus personajes. Sale aquí, en el chat y con
  `/allegro fabricar`. Se apunta al usarla. Se apaga en Opciones > Subida y comodidad.
- **Legado (WoW Forever, 1.4):** dónde gastar los 16 puntos de legado del personaje según lo que vas a hacer
  (subir, mazmorras y banda, profesiones o JcJ), ventaja a ventaja y en el orden de compra. El nombre, el icono y
  el tooltip de cada ventaja salen del juego. Mientras subes elige sola «Para subir»; al nivel máximo, «Mazmorras
  y banda».

**Comodidad** (Opciones > Subida y comodidad; Mayús al hablar o saquear: no hace nada): salta la charla de
vendedores, maestros de vuelo, instructores y bancos con una sola opción y sin misiones, desmonta en el
maestro de vuelo o cuando el juego dice que estás montado, botín rápido con el despojo automático, y, si lo
activas, rechaza duelos y acepta invitaciones de amigos y de la hermandad.

## Cambiador de capas (1.4.1; recorrido completo por invitación de grupo en la 1.4.2)

En WoW Forever, Classic Era y TBC Anniversary el mundo está partido en capas. Para pasar a otra te unes al grupo
de un jugador que esté en ella: el juego te mueve a su capa y, al salir del grupo, te quedas allí.

- **Barra de capas** (arriba a la derecha, bajo el minimapa; Mayús + arrastrar para moverla): clic para cambiar
  de capa, otra vez para parar, clic derecho para abrir el panel (punto verde = eres anfitrión). También
  `/layer` (o `/capa`, `/allegro layer`) y dos atajos de teclado (cambiar de capa y panel).
- **Cómo pide:** pregunta a los jugadores con Allegro de tu zona (por un canal oculto del addon) y, si nadie
  responde en 3 segundos, a tu hermandad. Los anfitriones que pueden ayudarte responden; Allegro elige uno (mejor
  si tiene tus mismas preferencias de idioma y región de juego), el anfitrión te invita, Allegro acepta, espera
  a que el juego te mueva (en combate espera a que termine) y sale del grupo. Si el anfitrión estaba en tu misma
  capa o en otra zona, prueba con otro. En vuelo espera a que aterrices para pedir.
- **Devuelto a tu capa:** si el juego te devuelve a tu capa de antes al salir del grupo (anfitrión con otras
  preferencias de idioma o región), Allegro lo avisa y te ofrece «Quedarme en el grupo».
- **Panel** (clic derecho en la barra o `/layer panel`): qué está pasando, quién te ha oído, quién te invita, qué
  hacer si nadie responde y botones para cambiar o parar, pedir a la hermandad, anfitrión, despedir
  a tu invitado y opciones. En Classic Era y TBC, las capas en las que has estado: clic en una (o `/layer B`) para
  pedir solo esa.
- **Solo por invitación (1.5.0):** como LayerSwap; ya no hay modo del canal público «layer» (ni «inv layer» ni
  invitar a quien pide ahí). Solo acepta invitaciones de quien se ha ofrecido con Allegro o de tu hermandad.
- **Anfitrión** (activado por defecto): invitas a quien te lo pide con Allegro, solo si vas solo, fuera de
  combate, de mazmorras y de colas, en su misma zona y como mucho 5 veces cada 10 minutos. Mientras dura la
  visita el botín queda libre (lo que matas es tuyo) y, si el invitado no se va en 40 segundos o muere, sale del
  grupo. Tras tu propio cambio eres anfitrión 4 minutos aunque lo tengas apagado. El botón del panel y
  `/layer host` lo pausan hasta cerrar sesión. Se pausa junto a una hoguera y, si quieres, con un élite,
  raro, jefe o jugador enemigo en el objetivo; no invita a quien tienes al lado (ya está en tu capa).
- **WoW Forever** no deja a los addons ver en qué capa estás (desde el 20 de noviembre de 2026): la barra dice
  «Capa oculta», avisa cuando el juego te mueve, cuenta tus cambios en la zona (el juego mueve unas 10 veces por
  zona y hora; después movería al anfitrión hacia ti, así que Allegro no pide más ahí) y cuenta atrás el
  reinicio del mundo. No se cambia en combate, muerto, volando ni en los 6 segundos tras un combate.
- **Classic Era y TBC:** la capa se lee de los enemigos de alrededor (letras A, B, C... por zona).
- Si tienes otro addon de capas (LayerSwap, AutoLayer, Layer Anarchy...), el de Allegro se queda apagado para no
  pelearse por las mismas invitaciones. Escrito desde cero: no usa código ni el protocolo de otros addons.
- Opciones > Capas: activar, barra, salir del grupo al cambiar, hermandad al final, sonido, anfitrión, no invitar
  a quien tienes al lado, pausar con élites y Restablecer. `/layer status`, `/layer guild`, `/layer panel`,
  `/layer host`, `/layer kick`, `/layer bar`, `/layer options`.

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
| `/allegro` | Ventana única de Allegro (abre o cierra) |
| `/allegro gear · compare · talents · journal · history · dungeons · bosses · professions · macros` | Abre esa página |
| `/allegro settings` · `/allegro route · synergies · modules · quests · gearadvisor` | Opciones (con buscador) · esa sección |
| `/allegro data [export·all·clear·on·off]` · `/allegro note <texto>` | Datos para mejorar la suite · apuntar una nota con tu posición |
| `/allegro menu` · `/allegro hud` · `/allegro lock` | Menú rápido · mostrar/ocultar el HUD · fijar su posición |
| `/allegro stats` · `/allegro reset` | Eficiencia de la sesión · ponerla a cero |
| `/allegro bags` · `/allegro learn` | Predicción de bolsas · olvidar lo aprendido de tus combates |
| `/allegro modules` · `/allegro version` · `/allegro debug` | Estado de los módulos · versiones · depuración y coste de eventos |
| `/allegro errors` · `/allegro errors clear` | Fallos internos apuntados (sin ventana de error del juego) · vaciarlos |
| `/allegro perf [s]` · `/allegro perf stop` | Lo que gasta cada módulo (CPU y memoria) · acabar antes |
| `/allegro ga …` · `/allegro qr …` | Igual que `/ga …` y `/qr …` |
| `/layer` (o `/allegro layer`) · `/layer stop` | Cambiar de capa (otra vez: parar) · parar la búsqueda |
| `/layer guild` · `/layer B` · `/layer panel` | Pedir solo a tu hermandad · pedir la capa B (Classic Era y TBC) · panel de capas |
| `/layer host` · `/layer kick` · `/layer bar` · `/layer status` · `/layer options` | Pausar o seguir como anfitrión · despedir a tu invitado · barra de capas · estado y cambios en la zona · opciones |
| `/ga …` | Todos los comandos de GearAdvisor (ver `docs/GearAdvisor_README.md`) |
| `/qr …` | Todos los comandos de Quest Radar (ver `docs/QuestRadar_LEEME.md`) |
| `/qr objects quest · useful · all · none` | Brillo y avisos de objetos: solo misión · útiles (misión, cofres y recolección de tu profesión) · todos · ninguno |
| `/dg` · `/dg list` · `/dg route` | Guía de mazmorras · lista (elige destino) · mapa de la ruta por dentro |
| `/dg suggest [nivel]` · `/dg go` | Mazmorras para tu nivel · elige la primera y abre su mapa |
| `/dg mini` · `/dg arrow` | Mini guía (jefe, consejo, peligro y hacia dónde queda) · mostrar u ocultar la flecha |
| `/dg minimap` · `/dg locator` | Camino en el minimapa · localizador de tu posición dentro de la mazmorra (Forever) |
| `/dg entrance` · `/dg entrance forget` | Guarda tu posición como entrada de la mazmorra elegida · la olvida |

**Comandos en inglés (1.5.0):** los nombres de arriba son los principales; los antiguos en español
(`/capa`, `/allegro errores`, `/dg lista`, `/qr objetos`...) siguen funcionando.

Atajos de teclado (Opciones del juego > Atajos > AddOns): los de Quest Radar, los de la guía de
mazmorras y *Abrir Allegro*, *Mostrar u ocultar el panel de Metronome*, *Comparar lo señalado*, *Wowhead*,
*Añadir una nota* y *Abrir los datos para mejorar*. El compartimento de addons del minimapa
(Retail) abre el menú de la suite.

## Arquitectura

```
Allegro/
  Allegro.toc, Allegro_<versión>.toc         TOC multi-interfaz y por versión (tools/build_toc.py)
  Bindings.xml                               Atajos de Quest Radar y de Metronome
  Core/TempoAPI.lua     Capa de compatibilidad multiversión (global TempoAPI)
  Core/Init.lua         Espacio de nombres, módulos, variables guardadas y migración
  Core/Locales.lua      Textos del núcleo y de Metronome (es/en)
  Core/Events.lua       Motor de eventos combinado + máquina de estados
  Core/Hub.lua          /allegro, compartimento, aviso de addons sueltos duplicados
  Core/Shell.lua        Ventana única: barra lateral, páginas, alias de las claves antiguas, ventanas sueltas
  Core/ShellHome.lua    Página de Inicio
  Core/Data.lua         Datos para mejorar (recogida y bloque para copiar)
  Core/UI/Kit.lua       Kit de interfaz de las páginas (botones, listas, tarjetas, casillas, buscadores…)
  Core/UI/DataPage.lua  Página Datos para mejorar
  Core/UI/Pages/        Equipo, Comparar, Diario e Historial, Guía de mazmorras y Opciones
  GearAdvisor/          Módulo TS.GA (Core, Data, Locales, UI)
  QuestRadar/           Módulo TS.QR
  DungeonGuide/         Módulo TS.DG (Forever y Retail): guía, flecha (Arrow, Nav), mapa de ruta (RouteMap),
                        datos (Data/Dungeons.lua y Data/Geo.lua, este generado con tools/build_dungeon_geo.py)
  Tempo/                Metronome: Bridge, Engine, Pull (MVP), Interleave (CTI), Bags, Rewards, Party, HUD, Options
  Media/                Iconos
  docs/                 Guías de GearAdvisor y Quest Radar y fuentes de datos
  tools/                Generador de TOC, paquete y simulador (no hace falta para jugar)
```

- **Un espacio de nombres por módulo.** Cada archivo empieza con `local _, TS = ...; local ns = TS.GA`
  (o `TS.QR`), así los nombres de cada módulo (`ns:On`, `ns:Fire`, `ns.UI`…) no chocan.
- **Motor de eventos combinado.** Un solo marco recibe los eventos del juego y los reparte por orden de
  registro a cada módulo, protegido con `pcall`. Encima, una máquina de estados publica
  `COMBAT_START`/`COMBAT_END`, `INVENTORY_CHANGED`, `BAGS_CHANGED`, `QUESTLOG_CHANGED`, `QUEST_ACCEPTED`…
- **Orden de carga:** núcleo → datos (estadísticas, pesos y botín de GearAdvisor, registro de misiones de
  Quest Radar) → lógica → interfaz. El último archivo (`Core/Hub.lua`) lanza `SUITE_READY`.
- **Variables guardadas:** `AllegroDB` (cuenta) y `AllegroCharDB` (personaje), con una sección por
  módulo (`ga`, `qr`, `tempo`).
- **Módulos activables:** en Opciones > Módulos (requiere `/reload`).
- **Páginas de la ventana única:** cada una se registra con `TS.Shell:Register` (clave, grupo, icono,
  `build`, `refresh`, `available`, `popout`). Las ventanas de siempre siguen existiendo para *Ventanas
  sueltas*; el contenido complejo (Talentos, mapa de ruta) es el mismo y se pone en la página o en su
  ventana.

## Cómo se ha probado

Sin acceso al juego, con un simulador de la API (`tools/sim`, Lua 5.1):

```
lua5.1 tools/sim/run.lua <RETAIL|MISTS|WRATH|TBC|VANILLA|FOREVER|LEGACY> [full|conflict|migrate]
```

Carga cada TOC en orden, lanza el arranque y recorre: comandos `/allegro`, `/ga`, `/qr`; todas las ventanas
y pestañas; registro de misiones, ventana de misión y entrega; tooltips de objetos y de enemigos; cuatro
combates con regeneración; flecha y consejo de ruta; un enemigo de misión en una placa de nombre; bolsas
llenándose; mensajes de grupo; addons sueltos activos a la vez y migración de datos (también el borrado de
los datos de las guías). Mide el tiempo de carga y la memoria. Las 7 versiones y los 3
escenarios terminan sin errores. Además comprueba la paridad con una foto de referencia
(`tools/sim/parity/<VERSIÓN>.txt`: comandos, atajos, páginas y opciones) y puede dibujar cada página a
imagen (`tools/sim/render.sh FOREVER <carpeta> [PÁGINAS]`). **No sustituye a probarlo en el juego.**

## Limitaciones

- Quest Radar está en español; Metronome y GearAdvisor, en español o inglés.
- En Classic Era y Forever el juego no dice qué enemigo suelta un objeto de misión: esos objetivos no
  llevan icono sobre el enemigo (los de "matar" sí, por su nombre).
- Metronome no conoce la posición de los enemigos (el juego no la da a los addons): "en ruta" significa que su
  placa está delante de ti en pantalla mientras miras hacia la flecha.
- Las recompensas de misiones que aún no has visto (ni en el registro ni al hablar con quien las da) no se
  conocen.
- En Retail (Midnight), en combate y dentro de instancias el juego oculta parte de la información
  (valores secretos): Metronome deja de calcular hasta que vuelve a poder leerla.

## Licencia

Allegro se publica con la licencia GNU General Public License, versión 2 (GPL-2.0); el texto está en `LICENSE`.

Algunos datos que trae Allegro tienen su propia licencia, que hay que respetar al compartir el addon:

- **Tablas de botín de Classic y TBC** (`GearAdvisor/Data/Loot_*.lua`): GPL-2.0. Origen y texto de la
  licencia en `GearAdvisor/Data/LICENSE.txt`.
- **Entradas, rutas y jefes de las mazmorras y misiones de las clásicas** (`DungeonGuide/Data/Geo.lua` y
  `DungeonGuide/Data/Quests.lua`, generados con `tools/build_dungeon_geo.py` y `tools/build_dungeon_quests.py` a partir de la base de datos del mundo de AzerothCore): GPL-2.0. Origen y
  texto de la licencia en `DungeonGuide/Data/LICENSE.txt`.
- **Plantas, rutas dibujadas, salas y encuentros de las mazmorras** (`DungeonGuide/Data/Maps.lua`, generado
  con `tools/build_dungeon_maps.lua`): MIT. Aviso de copyright y texto de la licencia en
  `DungeonGuide/Data/LICENSE.txt`. No incluye imágenes: las texturas se cargan del propio juego.

## Créditos

- Tablas de botín y probabilidades de Classic: [AtlasLootClassic](https://github.com/Hoizame/AtlasLootClassic),
  de Hoizame (GPL-2.0), que toma las probabilidades de Wowhead.
- Entradas, rutas, jefes y misiones de las mazmorras: base de datos del mundo de
  [AzerothCore](https://github.com/azerothcore/azerothcore-wotlk) (GPL-2.0).
- Plantas, rutas dibujadas y salas de las mazmorras de WoW Forever: datos de Checkov23 (Forever Dungeon Routes 1.5.6, MIT).
- Jefes y botín de las mazmorras, orden de estadísticas, builds de talentos y árbol de legado de WoW Forever:
  [ForeverDB](https://foreverdb.net).
- Pesos simulados de WoW Forever: [MythicSim](https://mythicsim.com).
- Prioridad de estadísticas, talentos y rotaciones: datos sacados de guías de clase públicas (Wowhead,
  Method, Warcraft Tavern y otras); cada fuente, con su enlace y fecha, está en `docs/GearAdvisor_SOURCES.md`.
  Desde la 1.4, en WoW Forever los pesos, las builds de talentos y las de legado son un consenso de MythicSim,
  Method, ForeverDB y Wowhead (a mano; cuenta doble) que hace `tools/consensus/update.py`.
