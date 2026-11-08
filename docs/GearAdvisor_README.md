# GearAdvisor 2.3: asesor de equipo para World of Warcraft

Pasa el ratón por cualquier objeto y GearAdvisor te dice **si es mejor o peor** que lo que llevas, **cuánto**
y **qué estadísticas suma y cuáles resta**, según tu raza, clase y especialización. Además trae un
**glosario de jefes y botín con probabilidades**, una **guía de macros** de tu clase y
**recomendaciones de profesiones**.

## El tooltip (lo principal): tarjeta visual

Al pasar el ratón por un objeto aparece una **tarjeta** pegada debajo del tooltip del juego (o encima si no cabe),
del mismo ancho y con el **borde y una franja del color del veredicto**:

```
┃ [✓] MEJORA  +6,2%                                   Furia
┃ ██████████░░░░░░░░░░░░░░░░░░░░░░░░░░░░    vs [icono]  ilvl +5
┃ + +10 Fuerza            − -12 P. ataque
┃ + +1,0% Crítico
┃ + +6 Aguante
┃ ─────────────────────────────────────────────────────────
┃ [calavera] Ragnaros · Núcleo de Magma                  15%
┃ [!] Rompe el conjunto (4 -> 3 piezas)
```

- **Veredicto grande con icono**: MEJORA (verde), PEOR (rojo), SIMILAR (amarillo), ¡NUEVO! (ranura vacía),
  DEPENDE (naranja: abalorio o efecto especial, con el % sin el efecto), EQUIPADO (azul) y NO USABLE.
- **Barra de mejora**: cuanto más llena, mayor la diferencia (llena = 25 % o más). Ticks cada 25 %.
- **vs [icono]**: el objeto que se quitaría y la diferencia de nivel de objeto (ilvl +5 / -3).
- **Lo que suma (+ verde) y lo que resta (− rojo)** en dos columnas. En gris: estadísticas que no te sirven o que
  ya tienes por encima del tope ("sobra").
- **De qué jefe cae** con su probabilidad, y **un solo aviso** (el más importante).
- `~` delante del % = estimación (pesos provisionales o estadísticas leídas del texto).
- Con **Mayús**: tus otras especializaciones.
- En **Opciones** (engranaje) puedes desactivar la tarjeta y ver la misma información en líneas dentro del tooltip.
- `Vista previa del tooltip.png` (junto al zip) muestra cómo se ve: es una aproximación dibujada fuera del juego.

## La ventana (`/ga`)

| Pestaña | Qué muestra |
|---|---|
| **Equipo** | Tus ranuras con icono, nivel de objeto y estado (mejora en bolsas, pieza débil, vacía), tu nota (S-F y 0-10), tu prioridad de estadísticas con barras (topes con tu valor), mejoras de tus bolsas (clic derecho para equipar) y 3-4 consejos. |
| **Jefes** | Instancias → jefes → botín. En cada objeto: probabilidad, y si es mejora para ti (+%). "Mejoras para ti" junta lo mejor de toda la instancia. Filtro "Solo para mí", búsqueda y dificultades. |
| **Macros** | Macros útiles de tu clase (interrumpir al ratón, sanar al ratón, carga inteligente...) escritas con los nombres de hechizo **de tu cliente**. Botón **Crear** (macro de personaje `GA-...`). |
| **Profesiones** | Tus profesiones y las parejas recomendadas para tu clase y versión (o el bono de cada profesión en WotLK/Cata/MoP, y para qué sirve cada una en Retail). |

Clic en la especialización de la cabecera para ver otra especialización de tu clase (clic derecho: volver a la tuya).
El engranaje abre las opciones: tooltip, mostrar de qué jefe cae, otras especializaciones, botón del minimapa e idioma.

## Planificar tu equipo (novedades 2.2)

- **Plan por ranura** (pestaña Jefes → *Para ti* → *Plan por ranura*, o `/ga plan`): para cada hueco, las 5 mejores
  piezas que puedes conseguir **a tu nivel** (mazmorras de tu rango y, al máximo, bandas y heroicas), con jefe,
  instancia, probabilidad y cuánto te mejora. En la pestaña **Equipo**, haz clic en una ranura para ir directo a su plan.
- **Lista de deseos** (*Para ti* → *Lista de deseos*): clic derecho en cualquier objeto de la pestaña Jefes, o
  `/ga deseo <enlace>`. El tooltip lo marca con una estrella y te dice de dónde cae.
- **Avisos de botín**: al abrir el botín de un enemigo o en una tirada de grupo, una ventanita te avisa si cae una
  **mejora para ti**, una mejora para **otra de tus especializaciones** o algo de **tu lista de deseos** (también queda
  en el chat). Solo informa: nunca tira ni recoge por ti. Se mueve arrastrándola y se desactiva en Opciones.
- **Estado de cada pieza** en la pestaña Equipo: *Reparar (15%)*, *Sin encantar* y *Gema vacía*, además de las
  mejoras que ya tienes en las bolsas.

## GearScore e inspección de jugadores (novedades 2.3)

- **GearScore** clásico (misma fórmula que TacoTip/GearScore, con los tramos de color de cada versión: 200 en
  Classic/Forever, 400 en TBC, 1000 en el resto) y **nivel de objeto medio**.
- **Al pasar el ratón por otro jugador**: su GearScore (con color), nivel de objeto medio, especialización
  (en Classic con los puntos de talento, p. ej. *Furia (17/0/44)*) y la **diferencia con tu GearScore**.
  Los datos se piden inspeccionando, solo fuera de combate, a distancia de inspección y como mucho una vez cada
  2 s (en Classic se comprueba la distancia antes para que no salga "Fuera de alcance"). Se guardan 10 minutos.
- **Hoja de personaje y ventana de inspección**: GearScore, nivel de objeto y tu nota (S-F).
- **GearScore del objeto** en la tarjeta del tooltip, junto a tu especialización.
- **Pawn**: si tienes Pawn instalado, `/ga pawn` lista sus escalas y `/ga pawn <número>` importa una como
  pesos de GearAdvisor para tu especialización.
- Todo se puede desactivar en Opciones (engranaje). `/ga gs` muestra tu GearScore en el chat.

## Probabilidades de botín: de dónde salen

| Versión | Datos | Probabilidad |
|---|---|---|
| Classic Era, Hardcore, **WoW Forever** | Tablas de AtlasLootClassic (308 jefes de mazmorras y bandas 1-60) | **% real por muerte** (Wowhead Classic, recopilado por AtlasLoot) |
| TBC Anniversary | Tablas de TBC (120 jefes, normal y heroico) + las de Classic | `~1/N` (1 de N objetos de la tabla; AtlasLoot no trae % de TBC) |
| Retail, MoP Classic, Cata Classic | **Diario de encuentros del propio juego** (siempre al día con cada parche) | `~1/N` (Blizzard no publica la probabilidad) |
| Cualquier versión con tablas | Lo que **tú** ves caer al despojar jefes | `x/y` (veces visto / muertes) |

El addon **aprende solo**: si en Forever (o tras un parche) un jefe suelta algo que no está en las tablas, o
matas a un jefe nuevo (por ejemplo de una banda nueva de Forever), lo apunta y aparece en **Descubierto por ti**.
Los nombres de los jefes se aprenden en tu idioma al verlos.

## Versiones compatibles

| Versión | TOC | Interfaz |
|---|---|---|
| **World of Warcraft: Forever** 1.60.x | `GearAdvisor_Camelot.toc` / `GearAdvisor_Forever.toc` | 16001 |
| Retail - Midnight 12.1.5 | `GearAdvisor_Mainline.toc` | 120105 |
| Mists of Pandaria Classic | `GearAdvisor_Mists.toc` | 50504 / 50505 |
| Cataclysm Classic | `GearAdvisor_Cata.toc` | 40402 |
| Wrath of the Lich King Classic | `GearAdvisor_Wrath.toc` | 30404 |
| Burning Crusade Classic / Anniversary | `GearAdvisor_TBC.toc` | 20505 / 20506 |
| Classic Era / Hardcore | `GearAdvisor_Vanilla.toc` | 11508 / 11509 |

Cada cliente carga solo su TOC y sus datos (las tablas de botín de Classic/TBC no se cargan en Retail).
Si el addon sale como desactualizado tras un parche, marca "Cargar addons desactualizados" o pon en
`## Interface:` el número de `/dump select(4, GetBuildInfo())`.

## Instalación

1. Descomprime `GearAdvisor.zip` y copia la carpeta `GearAdvisor` en `World of Warcraft\<versión>\Interface\AddOns\`
   (`_retail_`, `_classic_`, `_anniversary_`, `_classic_era_` o la carpeta de Forever).
2. La ruta final debe ser `...\Interface\AddOns\GearAdvisor\GearAdvisor.toc`.
3. Entra al juego y escribe `/ga`.

## Comandos

| Comando | Acción |
|---|---|
| `/ga` | Abrir/cerrar la ventana |
| `/ga jefes` · `/ga macros` · `/ga profesiones` · `/ga equipo` | Abrir esa pestaña |
| `/ga plan` | Lo mejor que puedes conseguir para cada ranura |
| `/ga gs` · `/ga pawn [número]` | Tu GearScore · importar una escala de Pawn |
| `/ga deseo <enlace>` (o `/ga deseo` para verla) | Añadir o quitar un objeto de tu lista de deseos |
| `/ga nota` | Nota de tu equipo en el chat |
| `/ga spec <n/auto>` · `/ga rol <tanque/dps/auto>` | Forzar especialización o rol (Classic) |
| `/ga importar <cadena Pawn>` | Importar tus pesos de Raidbots/SimulationCraft (lo más fiable) |
| `/ga comparar <enlace>` · `/ga calibrar` | Comparar un objeto · recalibrar niveles de objeto con el Diario |
| `/ga idioma <es/en>` · `/ga reset` · `/ga debug` | Idioma, restablecer, depuración |

## Cómo calcula (fiabilidad)

- **Datos de objetos del propio juego**: estadísticas, nivel, ranuras y gemas por la API (`C_Item.GetItemStats`,
  `C_Item.GetItemNumSockets`...); en Classic Era, Forever y TBC también las líneas "Equipar:" del tooltip (inglés y español),
  ignorando las condicionales ("contra no-muertos", "durante 10 s"...).
- **Pesos** de las guías (Wowhead, Icy Veins, Method, Archon, Noxxic/SimC): al pasar el ratón por "Prioridad" ves la fuente.
- **Topes reales** con tus valores del juego: golpe (y habilidad de arma en Classic Era/Forever), pericia, defensa,
  esquiva/parada de tanques; por encima del tope casi no puntúa.
- **Retail**: rendimientos decrecientes medidos con `GetCombatRatingBonusForCombatRatingValue`; en combate se usa el último
  cálculo (los valores secretos de Midnight no se pueden leer).
- **Diario de encuentros** (Retail/MoP/Cata): calibra cada temporada los niveles de objeto de la nota (`/ga calibrar`).
- Conjuntos (setID oficial), abalorios con efecto ("depende de su efecto"), requisitos en rojo, armas y escudos por clase.

## Limitaciones

- Los efectos especiales (abalorios, procs, bonus de conjunto) no se pueden valorar sin simular: el addon lo avisa.
- En Retail/MoP/Cata y TBC la probabilidad es una estimación (`~1/N`): el juego no la publica.
- WoW Forever es nuevo: sus pesos son provisionales y el botín de sus bandas nuevas se va aprendiendo al jugar.
- Las macros con `@focus` no funcionan en Classic Era (el juego desactiva el foco); el addon solo muestra las que existen en tu versión.

## Estructura

```
GearAdvisor/
  *.toc                  TOC por versión
  Core/Init.lua          Versión y capa de compatibilidad de la API
  Core/Items.lua         Lectura de objetos (API + tooltip)
  Core/Character.lua     Clase, raza, especialización, topes y rendimientos decrecientes
  Core/Scoring.lua       Puntuación y comparación con lo equipado
  Core/Grader.lua        Nota del equipo
  Core/Priority.lua      Prioridad de estadísticas
  Core/Journal.lua       Calibración con el Diario de encuentros
  Core/Loot.lua          Glosario de jefes: tablas, Diario de encuentros y botín observado
  Core/Guides.lua        Macros (crear) y profesiones (detectar y recomendar)
  Core/Plan.lua          Plan por ranura, lista de deseos y cola de peticiones de objetos
  Core/GearScore.lua     GearScore por objeto y total, nivel de objeto medio
  Core/Inspect.lua       Tooltip de jugadores, hoja de personaje/inspección e importación de Pawn
  Core/Core.lua          Eventos y comandos
  Data/*.lua             Estadísticas, especializaciones, pesos, topes, macros, profesiones
  Data/Loot_Classic.lua  Botín de Classic (AtlasLootClassic, GPL-2.0) - generado
  Data/Loot_TBC.lua      Botín de TBC (AtlasLootClassic, GPL-2.0) - generado
  UI/Widgets.lua         Componentes visuales propios (iguales en todas las versiones)
  UI/Tooltip.lua         Tooltip
  UI/MainFrame.lua       Ventana, cabecera y pestaña Equipo
  UI/BossesTab.lua       Pestaña Jefes
  UI/GuidesTab.lua       Pestañas Macros y Profesiones
  UI/LootAlert.lua       Avisos de botín (mejoras y lista de deseos)
  UI/Minimap.lua         Minimapa y panel de opciones
```

## Licencia de los datos de botín

`Data/Loot_Classic.lua` y `Data/Loot_TBC.lua` se generan a partir de AtlasLootClassic
(https://github.com/Hoizame/AtlasLootClassic), con licencia **GPL-2.0**. Si publicas el addon, distribúyelo con una
licencia compatible con la GPL-2.0 (o elimina esos dos archivos).

## Créditos

Las funciones de GearScore, inspección y hoja de personaje están inspiradas en **TacoTip** (AcidBomb, licencia MIT,
https://www.curseforge.com/wow/addons/tacotip-gearscore). La fórmula de GearScore es la de GearScore/GearScoreLite
(Mirrikat45). El código de GearAdvisor es una implementación propia; no incluye librerías ni archivos de TacoTip.

