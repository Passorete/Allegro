# Quest Radar

Addon para World of Warcraft (Retail · Midnight 12.1 y WoW Forever) que hace las misiones más fáciles de seguir de un vistazo.

## Instalación

1. Cierra el juego.
2. Copia la carpeta `QuestRadar` en:
   `World of Warcraft\_retail_\Interface\AddOns\` (o la carpeta `Interface\AddOns` de tu versión del juego, como WoW Forever)
3. **Recomendado en WoW Forever:** deja también la carpeta `QuestieDB` (viene con Questie). Quest Radar usa su base de datos para las notas del mapa, el buscador y las misiones por zona.
   No hace falta tener **Questie** activado. Si lo tienes activado a la vez, verás los iconos del mapa repetidos.
4. Abre el juego. En la pantalla de personajes, en **AddOns**, comprueba que **Quest Radar** (y **QuestieDB**) están activados.
5. En el juego escribe **/qr** para abrir las opciones.

## Qué hace

**Iconos sobre los enemigos**
- ⚔ Rojo, **Matar**: solo hay que derrotarlo.
- 👜 Naranja, **Botín**: suelta un objeto que necesitas.
- ⚙ Azul, **Usar**: hay que interactuar con él.
- 💬 Verde, **Hablar**: hay que hablar con él.
- Al lado del icono aparece un número con cuántos te faltan.

**Brillo en cofres, cajas y objetos**
- Un aura brillante con un haz de luz sobre los objetos con los que puedes interactuar.
- Tres modos: **Solo misiones**, **Todos** o **Ninguno**. Puedes ajustar la distancia de detección.
- Los objetos que ya has visto quedan marcados en el minimapa hasta que los recoges.

**Minimapa y mapa del mundo**
- Las zonas de tus objetivos con la misma forma que marca el juego.
- **Notas como Questie** (con QuestieDB):
  - ❗ dorado: quién te puede dar una misión ahora mismo. Gris si es de nivel bajo, azul si es repetible y rosa si es de un evento.
  - ❓ dorado: dónde entregar las misiones terminadas.
  - Iconos de matar, botín o usar donde están los enemigos y objetos que te faltan.
  - Líneas con la ruta que recorren los PNJ que se mueven.
- Pasa el ratón por una nota para ver qué es. Con **Mayús**, ves más datos: nivel, ID y experiencia.
- Haz clic en una nota para poner una flecha hasta allí.

**Rastreador de misiones**
- Muestra **todas** las misiones del registro, no solo 5, agrupadas por zona y con su progreso.
- Sigue automáticamente las misiones que aceptas (modo "Solo las que sigo").
- **Clic:** abre el registro, el mapa o pone la flecha (lo eliges en opciones).
- **Mayús + clic:** enlaza la misión en el chat.
- **Clic derecho:** abre un menú con estas opciones:
  - Enfocar (el resto de iconos se vuelven translúcidos).
  - Flecha hasta el objetivo (la propia, o la de TomTom si lo tienes).
  - Mostrar en el mapa.
  - Compartir con el grupo.
  - Abandonar.

**Flecha de navegación**
- Apunta al objetivo, dice la distancia y se pone verde cuando vas en la buena dirección.
- Clic derecho para quitarla.

**Grupo**
- Si tus compañeros también usan Quest Radar, ves su progreso en el rastreador y en los tooltips (*Ana: 5/8*).
- Avisos al chat del grupo cuando avanzas, completas o entregas una misión (desactivado por defecto).

**Tooltips**
- Al pasar el ratón por un PNJ o un objeto ves qué misiones da, cuáles se le entregan y qué objetivo tuyo es.

**Mi diario** (`/qr diario`)
- Guarda cada misión que aceptas, terminas, entregas o abandonas, y cada nivel que subes. Todo queda ordenado por días.

**Misiones por zona** (`/qr zona`)
- Todas las misiones de cada zona, separadas en: en tu registro, disponibles, más adelante, completadas y no disponibles.
- Una barra muestra cuántas has completado.

**Buscar** (`/qr buscar lobo`)
- Busca misiones, personajes y objetos por nombre o número en la base de datos.
- Ves dónde empiezan, dónde se entregan y quién suelta cada objeto.
- Puedes poner una flecha hasta el sitio.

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
| `/qr zona` | Misiones por zona |
| `/qr buscar <texto>` | Buscar en la base de datos |
| `/qr rastreador` | Muestra u oculta el rastreador |
| `/qr flecha` | Quita la flecha |
| `/qr version` | Comprueba la versión |
| `/qr test` | Muestra avisos de prueba |
| `/qr objetos misiones` · `todos` · `ninguno` | Cambia el brillo de objetos |
| `/qr reset` | Vuelve a las opciones por defecto |

El botón del minimapa:
- **Clic:** menú con el diario, misiones por zona y buscar.
- **Mayús + clic:** opciones.
- **Clic derecho:** cambia el brillo de objetos.

## Notas

- El juego solo deja a los addons ver un objeto interactuable a la vez (el más cercano). Por eso el brillo sale en uno, y los que ya has visto se marcan en el minimapa.
- Dentro de mazmorras y bandas, Midnight oculta parte de la información a los addons, así que allí algunos iconos pueden no aparecer.
- El juego no deja a los addons conectarse a internet. Por eso las versiones nuevas solo se detectan cuando alguien de tu grupo o hermandad ya la tiene.
- Para desinstalarlo, primero pon el brillo de objetos en **Ninguno** (o usa `/qr reset`). Así se restauran los ajustes de interacción del juego.

## Créditos

Las notas del mapa, el buscador y las misiones por zona usan la base de datos de **Questie** (addon QuestieDB, licencia GPL-3.0, https://github.com/Questie/Questie). La lista de misiones ocultas (`Data/QuestFilter.lua`) se ha extraído de Questie. Gracias a todo su equipo.
