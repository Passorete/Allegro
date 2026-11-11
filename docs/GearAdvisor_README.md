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

Clic en la especialización de la cabecera para elegir la tuya: queda guardada para ese personaje (clic derecho: volver a detectarla por tus talentos).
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

## Puntuación de equipo e inspección de jugadores

- **Puntuación de equipo** propia: cada objeto vale su nivel de objeto por el peso de su ranura y por su
  calidad, y la del equipo es la suma (en cazadores, el arma a distancia pesa como una de dos manos). El
  número sale con el color de la calidad media de tu equipo. También el **nivel de objeto medio**.
- **Al pasar el ratón por otro jugador**: su puntuación, nivel de objeto medio, especialización
  (en Classic con los puntos de talento, p. ej. *Furia (17/0/44)*) y la **diferencia con la tuya**.
  Los datos se piden inspeccionando, solo fuera de combate, a distancia de inspección y como mucho una vez cada
  2 s (en Classic se comprueba la distancia antes para que no salga "Fuera de alcance"). Se guardan 10 minutos.
- **Hoja de personaje y ventana de inspección**: puntuación, nivel de objeto y tu nota (S-F).
- **Puntuación del objeto** en la tarjeta del tooltip, junto a tu especialización.
- Todo se puede desactivar en Opciones (engranaje). `/ga puntos` muestra tu puntuación en el chat.

## Probabilidades de botín: de dónde salen

| Versión | Datos | Probabilidad |
|---|---|---|
| Classic Era, Hardcore, **WoW Forever** | Tablas incluidas (308 jefes de mazmorras y bandas 1-60) | **% real por muerte** (Wowhead Classic) |
| TBC Anniversary | Tablas de TBC (120 jefes, normal y heroico) + las de Classic | `~1/N` (1 de N objetos de la tabla; las tablas no traen % de TBC) |
| Retail, MoP Classic, Cata Classic | **Diario de encuentros del propio juego** (siempre al día con cada parche) | `~1/N` (Blizzard no publica la probabilidad) |
| Cualquier versión con tablas | Lo que **tú** ves caer al despojar jefes | `x/y` (veces visto / muertes) |

El addon **aprende solo**: si en Forever (o tras un parche) un jefe suelta algo que no está en las tablas, o
matas a un jefe nuevo (por ejemplo de una banda nueva de Forever), lo apunta y aparece en **Descubierto por ti**.
Los nombres de los jefes se aprenden en tu idioma al verlos.

## Versiones e instalación

GearAdvisor va dentro de Tempo Suite: ver el `README.md` de la suite (versiones compatibles e instalación).
Cada cliente carga solo sus datos (las tablas de botín de Classic/TBC no se cargan en Retail).

## Comandos

| Comando | Acción |
|---|---|
| `/ga` | Abrir/cerrar la ventana |
| `/ga jefes` · `/ga macros` · `/ga profesiones` · `/ga equipo` | Abrir esa pestaña |
| `/ga plan` | Lo mejor que puedes conseguir para cada ranura |
| `/ga puntos` | Tu puntuación de equipo |
| `/ga deseo <enlace>` (o `/ga deseo` para verla) | Añadir o quitar un objeto de tu lista de deseos |
| `/ga nota` | Nota de tu equipo en el chat |
| `/ga spec <n/auto>` · `/ga rol <tanque/dps/auto>` | Fijar especialización (se guarda) o rol (Classic) |
| `/ga importar <cadena de pesos>` | Importar los pesos de la simulación de tu personaje, p. ej. de Raidbots (lo más fiable) |
| `/ga comparar <enlace>` · `/ga calibrar` | Comparar un objeto · recalibrar niveles de objeto con el Diario |
| `/ga idioma <es/en>` · `/ga reset` · `/ga debug` | Idioma, restablecer, depuración |

## Cómo calcula (fiabilidad)

- **Datos de objetos del propio juego**: estadísticas, nivel, ranuras y gemas por la API (`C_Item.GetItemStats`,
  `C_Item.GetItemNumSockets`...); en Classic Era, Forever y TBC también las líneas "Equipar:" del tooltip (inglés y español),
  ignorando las condicionales ("contra no-muertos", "durante 10 s"...).
- **Pesos** de las guías (Wowhead, Icy Veins, Method, Archon, Noxxic): al pasar el ratón por "Prioridad" ves la fuente.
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
  Core/Score.lua         Puntuación de equipo por objeto y total, nivel de objeto medio
  Core/Inspect.lua       Tooltip de jugadores y hoja de personaje/inspección
  Core/Core.lua          Eventos y comandos
  Data/*.lua             Estadísticas, especializaciones, pesos, topes, macros, profesiones
  Data/Loot_Classic.lua  Botín de Classic (GPL-2.0, ver Data/LICENSE.txt) - generado
  Data/Loot_TBC.lua      Botín de TBC (GPL-2.0, ver Data/LICENSE.txt) - generado
  UI/Widgets.lua         Componentes visuales propios (iguales en todas las versiones)
  UI/Tooltip.lua         Tooltip
  UI/MainFrame.lua       Ventana, cabecera y pestaña Equipo
  UI/BossesTab.lua       Pestaña Jefes
  UI/GuidesTab.lua       Pestañas Macros y Profesiones
  UI/LootAlert.lua       Avisos de botín (mejoras y lista de deseos)
  UI/Minimap.lua         Minimapa y panel de opciones
```

## Licencia de los datos de botín

`Data/Loot_Classic.lua` y `Data/Loot_TBC.lua` tienen licencia **GPL-2.0**: su origen y el texto completo de la
licencia están en `GearAdvisor/Data/LICENSE.txt`.
