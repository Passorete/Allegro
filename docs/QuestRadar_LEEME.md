# Quest Radar

Módulo de Allegro que hace las misiones más fáciles de seguir de un vistazo. Funciona en todas las
versiones del juego que admite la suite y solo usa información del propio juego y de tu registro de
misiones. Instalación y versiones: ver el `README.md` de Allegro. En el juego, **/qr** abre las opciones.

## Qué hace

**Iconos sobre los enemigos**
- ⚔ Rojo, **Matar**: solo hay que derrotarlo.
- 👜 Naranja, **Botín**: suelta un objeto que necesitas.
- ⚙ Azul, **Usar**: hay que interactuar con él.
- 💬 Verde, **Hablar**: hay que hablar con él.
- Al lado del icono aparece un número con cuántos te faltan.
- En las versiones en las que el juego pone las misiones en el tooltip de los enemigos (TBC y posteriores,
  Retail) se usan esas líneas. En Classic Era y Forever se compara el nombre del enemigo con tus objetivos de
  "matar" (*Lobo joven matado: 2/6*); los de botín no dicen qué enemigo suelta el objeto, así que ahí no sale icono.

**Brillo en cofres, cajas y objetos**
- Un aura brillante con un haz de luz sobre los objetos con los que puedes interactuar, y un aviso en pantalla.
- Desde la 2.0.0 el aviso en pantalla sale solo con objetos útiles: de misión, cofres y arcas, y los puntos de
  recolección de tus profesiones (hierbas si tienes Herboristería, menas si tienes Minería).
- Tres modos: **Solo misiones**, **Todos** o **Ninguno**. Puedes ajustar la distancia de detección.
- Los objetos que ya has visto quedan marcados en el minimapa hasta que los recoges.

**Minimapa y mapa del mundo**
- Las zonas de tus objetivos con la misma forma que marca el juego (en las versiones que las tienen) e iconos
  de tus misiones en el minimapa.
- En el mapa del mundo puedes añadir las zonas de color de tus misiones (por defecto el mapa queda como el del juego).

**Rastreador de misiones**
- Muestra **todas** las misiones del registro, no solo 5, agrupadas por zona y con su progreso.
- Sigue automáticamente las misiones que aceptas (modo "Solo las que sigo").
- **Clic:** abre el registro, el mapa o pone la flecha (lo eliges en opciones).
- **Mayús + clic:** enlaza la misión en el chat.
- **Clic derecho:** enfocar (el resto se vuelve translúcido), flecha hasta el objetivo, mostrar en el mapa,
  compartir con el grupo y abandonar.

**Flecha de navegación**
- Apunta al objetivo, dice la distancia y se pone verde cuando vas en la buena dirección.
- Clic derecho para quitarla.

**Grupo**
- Si tus compañeros también usan Quest Radar, ves su progreso en el rastreador y en los tooltips (*Ana: 5/8*).
- Avisos al chat del grupo cuando avanzas, completas o entregas una misión (desactivado por defecto).

**Tooltips**
- Al pasar el ratón por un enemigo de misión: tu objetivo (si el juego no lo pone) y cómo va tu grupo.

**Mi diario** (`/qr diario`)
- Guarda cada misión que aceptas, terminas, entregas o abandonas, y cada nivel que subes. Todo queda ordenado por días.

**Versión**
- Quest Radar comprueba si está hecho para tu versión del juego y te avisa si el juego se ha actualizado.
- También avisa si alguien de tu grupo o hermandad tiene una versión más nueva.

**Extras**
- Avisos en pantalla del progreso, de misión lista y de llegada a la zona de un objetivo.
- Botón para usar el objeto de la misión más cercana.
- Aceptar y entregar misiones automáticamente (desactivado por defecto).
- Se marca la recompensa que más oro vale al venderla.

## Comandos

| Comando | Qué hace |
|---|---|
| `/qr` | Abre o cierra las opciones |
| `/qr diario` | Mi diario |
| `/qr historial` | Historial de todas las misiones completadas (también las anteriores al addon) |
| `/qr rastreador` | Muestra u oculta el rastreador |
| `/qr flecha` | Quita la flecha |
| `/qr version` | Comprueba la versión |
| `/qr test` | Muestra avisos de prueba |
| `/qr objects quest` · `useful` · `all` · `none` | Brillo de objetos: misión · útiles (misión, cofres y recolección) · todos · ninguno (también `/qr objetos misiones`...) |
| `/qr reset` | Vuelve a las opciones por defecto |

El botón del minimapa:
- **Clic:** menú (diario, rastreador, flecha...).
- **Mayús + clic:** opciones.
- **Clic derecho:** cambia el brillo de objetos.

## Notas

- El juego solo deja a los addons ver un objeto interactuable a la vez (el más cercano). Por eso el brillo sale en uno, y los que ya has visto se marcan en el minimapa.
- Dentro de mazmorras y bandas, Midnight oculta parte de la información a los addons, así que allí algunos iconos pueden no aparecer.
- El juego no deja a los addons conectarse a internet. Por eso las versiones nuevas solo se detectan cuando alguien de tu grupo o hermandad ya la tiene.
- Para desinstalarlo, primero pon el brillo de objetos en **Ninguno** (o usa `/qr reset`). Así se restauran los ajustes de interacción del juego.
