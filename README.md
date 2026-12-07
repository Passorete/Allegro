# Tempo Suite 5.2.0 — GearAdvisor + Quest Radar + Tempo Engine + Dungeon Guide

Un solo addon para subir de nivel sin tiempos muertos: **GearAdvisor** (equipo), **Quest Radar**
(misiones y navegación) y **Tempo Engine** (ritmo: pull mínimo, viajar regenerando y bolsas),
funcionando juntos. No necesita ningún otro addon ni usa datos de otros
addons: todo sale del propio juego y de lo que trae Tempo Suite.

| Módulo | Qué hace | Qué gana al ir junto |
|---|---|---|
| **GearAdvisor** | Tarjeta del tooltip (MEJORA/PEOR…), nota S–F, puntuación de equipo e inspección, prioridad de estadísticas, plan por ranura, lista de deseos, avisos de botín, jefes y botín, macros, profesiones. `/ga` | Evalúa las **recompensas de las misiones** y Quest Radar resalta las que te mejoran. |
| **Quest Radar** | Rastreador, flecha, iconos sobre enemigos, brillo en objetos, minimapa y mapa, grupo, diario, avisos, automático. `/qr` | Llega a **todas las versiones** (Classic Era, TBC, WotLK, Cata, MoP, Retail); en Classic los iconos sobre enemigos salen por su nombre. |
| **Tempo Engine** | — | **Pull mínimo (MVP)**, **viaje y combate intercalados (CTI)**, **predicción de bolsas**, listos del grupo y eficiencia de la sesión. `/tempo` |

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

## Novedades 5.2.0: zoom en el mapa de ruta, flecha que sigue la caminata y camino en el minimapa

**Mapa de ruta con zoom** (página Guía de mazmorras > Mapa de ruta, y `/dg ruta`):

- Rueda del ratón: acerca o aleja hacia el punto que señalas (de x1 a x4). Botones **+** y **−** a la
  izquierda del mapa.
- Arrastrar con el botón izquierdo mueve el mapa; clic derecho vuelve a x1.
- Botón **Seguirme** (el del ojo): mantiene centrado lo que toca. Es tu posición si el juego la da;
  si no, tu sala o el siguiente jefe. Se apaga al arrastrar el mapa y vuelve a encenderse al cambiar de
  paso o de mazmorra.
- El zoom se recuerda entre sesiones.

**Flecha nueva, grande y con panel** (de diseño propio):

- Arriba, la flecha sobre un disco oscuro (verde si vas de frente, amarilla de lado, roja de espaldas).
- Debajo, el jefe o la entrada que toca y la distancia en grande.
- El tiempo estimado a pie, con tu velocidad de carrera actual (montura incluida).
- La indicación que toca (*"Ahora: 35 m hacia el noroeste"*), la siguiente (*"Luego: 100 m hacia el
  oeste"*) y una barra con lo que llevas del tramo.
- Mayús + rueda sobre la flecha cambia su tamaño (del 60 % al 160 %). Se arrastra entera.

**Caminata por el recorrido.** Dentro de la mazmorra el juego oculta tu posición. Hasta ahora la flecha
apuntaba en línea recta desde tu sala al jefe, aunque hubiera paredes por medio. Ahora sigue el
recorrido que se dibuja en el mapa de ruta:

- Busca el punto del camino más cercano al centro de tu sala, sin volver atrás de los jefes ya hechos.
- Apunta a un punto 40 m más adelante por el camino.
- Cuenta los metros que quedan por el camino y da las indicaciones paso a paso.
- Si el camino cambia de planta antes del jefe, avisa de la escalera y de los metros que faltan hasta
  ella.
- Sin sala conocida, calcula lo mismo desde el último jefe hecho (o desde la entrada).
- Si el juego da tu posición, las indicaciones salen de donde estás.
- La mini guía muestra la misma indicación (*"jefe a ~250 m, ahora 35 m hacia el noroeste"*).

**Camino en el minimapa** (opción *Dibujar en el minimapa el camino a seguir*, `/dg minimapa`):

- Fuera de la mazmorra, una línea dorada hasta la entrada. Su marca se queda en el borde si está más
  lejos de lo que se ve.
- Dentro, si el juego da tu posición, lo que queda del tramo con sus curvas.
- Gira con el minimapa si lo tienes girando; vale para minimapa redondo o cuadrado.
- Dentro de las mazmorras el juego normalmente **no** da tu posición. Entonces el minimapa no dibuja nada
  (no hay dónde ponerte) y el camino se sigue con la flecha por salas y con el mapa de ruta.

**Arreglado:** con recorridos de muchos puntos cortos, las indicaciones juntaban casi todo en el primer
rumbo. Por ejemplo, decían *"35 m hacia el este"* cuando el camino iba al noroeste. Ahora se agrupan por
rumbo neto.

**Simulador:**

- Dibuja las líneas del juego (`Line`) y recorta como `SetClipsChildren`.
- Calcula los niveles de marco como el juego.
- El render ya muestra las texturas teñidas.
- Pruebas nuevas:
  - zoom, arrastre, rueda y *Seguirme*;
  - caminata en L y con cambio de planta;
  - indicaciones de un recorrido en zigzag;
  - panel de la flecha y mini guía;
  - línea del minimapa recortada al borde y girada.

## Novedades 5.1.2: valores secretos en combate e instancias

En Forever, en combate y dentro de las mazmorras, el juego da algunos datos como *valores secretos*: se
pueden mostrar pero un addon no puede compararlos, operarlos ni pasarlos a texto. La guía de mazmorras
los usaba directamente y fallaba:

- *"Core.lua:160: attempt to compare a secret number value"*: la velocidad del jugador, que sirve para
  guardar la entrada exacta de la mazmorra.
- *"attempt to perform string conversion on a secret string value"* (en eventos): el GUID y el nombre de
  tu objetivo al cambiar de objetivo.

Ahora todo lo que la guía lee del juego sobre unidades, el registro de combate, los encuentros, la
posición y la orientación se comprueba antes. Si es secreto, se trata como "no disponible" y se sigue
sin fallar. Las flechas de Quest Radar y de la guía, el minimapa y el mapa de ruta hacen lo mismo con la
orientación.

El simulador tiene ahora valores secretos de verdad (fallan al compararlos, operarlos o pasarlos a texto,
y `type()` dice su tipo como en el juego). La prueba de fuerza bruta dispara todos los eventos en combate
con nombres, GUID, vida, velocidad, posición, registro de combate, chat y encuentros secretos, y falla si
cualquier parte del addon da error. Con el código anterior reproduce exactamente los dos fallos.

## Novedades 5.1.1: las barras de acción ya no se bloquean

Arreglado el aviso *"El juego ha bloqueado una acción del addon: MultiBarRightButton1:SetShown()"* (y
`...ButtonContainer1:SetShown()`), que dejaba las barras de acción, o toda la interfaz, a medias.

- **Causa**: al soltar un objeto en *Comparar* el addon vaciaba el cursor, y al crear una macro te la ponía
  en el cursor. Cada vez que cambia el cursor, el juego enseña u oculta los botones vacíos de las barras, y
  como ese cambio salía del addon, los datos de las barras quedaban marcados como suyos. La siguiente vez
  que la barra se actualizaba en combate, el juego la bloqueaba.
- **Ahora** el addon no toca nunca el cursor:
  - En *Comparar* el objeto se queda en el ratón; devuélvelo a la bolsa con un clic. *Ctrl+Alt+clic* en
    cualquier objeto lo compara sin cogerlo.
  - *Crear* guarda la macro de personaje; arrástrala a la barra desde `/macro`.
  - El clic derecho en una casilla de *Comparar* la vacía aunque lleves un objeto en el ratón.
- Si el aviso vuelve a salir, el mensaje del chat recuerda escribir `/reload` al salir de combate para
  recuperar las barras.
- El simulador falla si alguna parte del addon vuelve a coger, soltar o vaciar el cursor.

## Novedades 5.1.0: guía de mazmorras completa

La página **Guía de mazmorras** de la ventana única tiene ahora tres pestañas: **Guía**, **Mapa de ruta**
y **Botín**. Todo lo que antes estaba repartido en ventanas sueltas se hace desde ahí.

- **Guía**: tarjeta del paso actual con la indicación, la táctica del jefe (en verde) y el peligro de la
  sala, con desplazamiento si el texto es largo. Botones *Anterior*, *Siguiente*, *Anunciar* y
  *Reiniciar*, y los botones de cada ala. Debajo, la lista de pasos: hechos, el actual, peligros,
  objetos de tu lista de deseos, mejoras para ti y distancia de cada tramo. Clic en un paso para ir a él.
- **Botín**: los objetos de cada jefe de la ruta con su probabilidad y lo que te mejoran según
  GearAdvisor (*+12 %* o *hueco vacío*); los que te sirven salen primero. Clic añade o quita de la lista
  de deseos; Mayús+clic enlaza el objeto. Los objetos que el juego aún no conoce se piden al servidor y
  la lista se completa sola. Fuentes: el diario de encuentros, las tablas de botín (Classic, TBC y
  ahora también Forever) o, si no hay más, los nombres de referencia de la guía.
- **Lista de mazmorras**: cada fila muestra cuántas mejoras para ti hay en su botín, los pasos que ya
  llevas hechos y tu mejor tiempo. La cabecera muestra nivel, zona, si estás dentro y el cronómetro.
- `/dg`, `/dg ruta` y `/dg botin` abren la pestaña que toca en la ventana única (si la usas).
- **Mazmorras de Forever**: las 9 (Sala de los Thanes, Ruinas de Lordaeron, Excavación: Los Humedales,
  Ciudad de Dalaran, La Ciudad Sumergida, Bastión Krol'dok, Prisión de Alcaz, Bastión Fauces Negras y
  Terraza del Modelador) tienen consejos, misiones por facción (quién las da y dónde), llaves, táctica
  por jefe, botín destacado y peligros por sala. La táctica sale también en el tooltip, el mapa de
  ruta, la mini guía y el aviso al grupo. La entrada de la guía lista las misiones de tu facción.
- **Mini guía**: de camino muestra la sala y la escalera; al llegar al jefe, el peligro.
- **Corregido**: el aviso del juego *"TempoSuite se ha bloqueado de una acción disponible solo para la
  interfaz de Blizzard"*. La causa era reasignar una tabla global de Blizzard (las ventanas de
  confirmación) al cargar; ahora solo se añade la entrada propia. El simulador detecta cualquier
  escritura en globales del juego. *Decir* en los anuncios de Quest Radar solo se usa dentro de
  instancias (fuera, el juego lo bloquea a los addons); fuera se anuncia al grupo. Si vuelve a salir
  un bloqueo, queda apuntado en `/tempo errores` con el evento y la zona.

## Novedades 5.0.0: interfaz reconstruida y datos para mejorar la suite

Toda la ventana única está rehecha con un kit de interfaz propio (`Core/UI/Kit.lua`). Cada sección es
ahora una página dibujada dentro de la ventana, no una ventana antigua encajada y recortada. No se ha
perdido nada: el simulador compara cada comando, atajo, página y opción con una foto tomada antes de la
reconstrucción (`tools/sim/parity`) y falla si algo desaparece.

- **Equipo**: nota y sus partes, ranuras con su estado, prioridad de estadísticas con topes y fuentes,
  mejoras de las bolsas y consejos. La especialización se elige en un desplegable.
- **Talentos**: siguiente punto, árboles, aprender, hoja de ruta y plan al chat. Las columnas se reparten
  a lo ancho de la página.
- **Comparar**: la comparación y la lista de candidatos en una sola página. Se pueden arrastrar objetos o
  hacer clic con uno en el cursor (desde 5.1.1 el objeto se queda en el ratón: devuélvelo a la bolsa con un
  clic), y el clic derecho vacía la casilla. Nuevo: *Cambiar de lado*, *Lo que
  llevas* (pone a la izquierda lo que tienes puesto en esa ranura) y *Vaciar*.
- **Profesiones**, **Rotación y macros** y **Botín de jefes**: dibujadas directamente en su página.
- **Diario**: nuevo buscador (misión o zona) y nueva tarjeta *Entregadas hoy*, además de los filtros de
  siempre. **Historial**: con buscador.
- **Guía de mazmorras**: la lista (buscar, mostrar todas, nivel, distancia a la entrada) junto al mapa
  de ruta, que en la página es más grande (495 × 330). En los clientes sin guía de mazmorras la página ya
  no sale en la barra lateral (antes salía y no funcionaba).
- **Opciones**: una sola página con todo lo que se puede ajustar. Reúne Tempo y HUD, Ruta y bolsas,
  Sinergias, Módulos, cada sección de Quest Radar, GearAdvisor y la Guía de mazmorras.
  - El **buscador** encuentra cualquier opción en cualquier sección. Un clic en un resultado lleva hasta
    la opción y la resalta.
  - `/tempo opciones` abre la última sección que usaste. `/tempo ruta`, `/qr opciones` y `/ga opciones`
    van a su sección.
  - Las opciones de GearAdvisor y de la guía de mazmorras ya no viven solo en una ventanita o en el panel
    del juego.
- **Datos para mejorar** (página nueva, `/tempo datos`): la suite apunta, solo en tu ordenador, lo que
  sirve para afinarla:
  - equipo que te pones aunque lo puntuemos peor, y recompensas que eliges distintas de la recomendada;
  - botín, visitas a mazmorras (con jefes, muertes y salidas a reparar), subidas de nivel y combates
    medios por nivel;
  - líneas de objetos que no sabe leer, datos que faltan, errores y rendimiento.

  *Copiar lo nuevo* da un bloque de texto para pegar en el chat; `tools/ingest.py` lo resume.
  - `/tempo datos exportar` copia lo nuevo y `/tempo datos todo` copia todo.
  - `/tempo datos borrar` lo vacía. `/tempo datos on` y `/tempo datos off` encienden o apagan la recogida.
  - `/tempo nota <texto>` (o su atajo) apunta una nota con tu posición.
  - Hay dos atajos nuevos: *Añadir una nota* y *Abrir los datos para mejorar*.
- Títulos en mayúsculas con las tildes bien puestas (antes salía "PREDICCIóN").
- Con *Ventanas sueltas* (o la ventana única apagada en Módulos) todo vuelve a sus ventanas de siempre.

## Novedades 4.9.3: Agilidad y poder de ataque, como dice el cliente

- **Cazador**: la Agilidad vale lo que da (2 de poder de ataque a distancia, 1 cuerpo a cuerpo, crítico y armadura), y
  el poder de ataque a distancia vuelve a valer lo que el arma (14 de poder de ataque = 1 de DPS). La Agilidad sube un
  5 % (Bestias), un 26 % (Puntería) y un 51 % (Supervivencia) frente al resto. La Fuerza vuelve a contar un poco (cuerpo
  a cuerpo) y un objeto de poder de ataque vale lo de los dos.
- **Pícaro y druida feral**: la Agilidad cuenta también la armadura que da (2 por punto).
- **Brujo**: el Aguante vuelve al valor de la referencia (0,1 por punto); no hay prueba de cuánto vale por Transfusión
  de vida.

## Novedades 4.9.2: pesos de Forever iguales a la escala de referencia corregida

- **Cada peso de Forever, igual a la escala de referencia del 60 corregida** con los datos del cliente (a menos de un
  0,5 %, a los niveles 20, 28, 40, 50 y 60). Solo quedan distintos los fallos demostrados de esa escala: resistencias,
  habilidad con armas, varita de magos y Sombras, y armadura de los tanques. Las guías ya no mueven los números; lo que
  dicen sigue en la nota de **Prioridad**, como "Según las guías".
- **Guerrero protección**: la Defensa pasa delante del Aguante (2,52 frente a 2,10 por punto) y la esquiva, la parada y
  la Agilidad cuentan más. **Guardián**: Aguante delante de la Defensa.
- **Mismo cálculo a todos los niveles**: sin Intelecto ni Espíritu extra al subir y sin el perfil de subida de los
  sacerdotes. El guardián valora la armadura al subir con la fórmula de su nivel.
- **Varita**: sigue contando para magos y Sombras (5-10 % de su daño en el simulador del cliente); ya no para brujos ni
  sacerdotes sanadores, que no tienen ese dato.

## Novedades 4.9.1: pesos de Forever afinados contra una escala de referencia corregida

- **Cada peso de Forever, comprobado** a los niveles 20, 28, 40, 50 y 60 contra una escala de referencia del 60 corregida
  con los datos del cliente (índices por 1 %, lo que da cada estadística, topes de golpe y pericia). Lo que es criterio de
  las guías queda entre x0,67 y x1,5 de esa escala; lo que queda fuera tiene una razón demostrada (resistencias,
  varita, habilidad con armas y armadura de los tanques, que la referencia calcula mal).
- **Paladín Reprensión**: la Fuerza pasa delante del poder con hechizos (2,2 a 1,45, Fuerza 2). Según el simulador del cliente, su
  daño sale del arma: ataques 48 %, Sello de orden 29 %, Golpe sagrado 18 %.
- **Lanzadores**: el poder con hechizos de "solo daño" cuenta igual que el de daño y sanación (antes 0); los sanadores ya
  no lo valoran. Equilibrio y Elemental reparten sus escuelas como el simulador (Naturaleza 81 % y 86 %).
- **15 de vida por Aguante (1 de diciembre)**: resistencias a 0,078 de Aguante por punto, armadura de los tanques ajustada y
  sin Aguante extra al subir (las guías de subida lo ponen el último). Solo en Forever.
- **Paladín protección**: como el guerrero, se valora como tanque desde el nivel 1; su armadura al subir vale lo mismo que
  la del guerrero (antes la mitad, un fallo).
- Notas de prioridad del juego actualizadas (Reprensión, cazadores y druida feral).

## Novedades 4.9.0: pesos equilibrados en todas las especializaciones de Forever

- **Todas las clases y especializaciones de Forever**: cada peso de criterio queda a medio camino (media geométrica) entre
  el de las guías y una escala de referencia del 60 corregida con los datos del cliente de Forever. Lo que sale de la
  mecánica no cambia: golpe, pericia, armadura de los tanques, resistencias y la Agilidad de guerrero, paladín y chamán.
- Se mantiene lo que da cada estadística: Fuerza = 2 de poder de ataque (1 en el pícaro) y, en pícaro y cazador, la
  Agilidad sube con el poder de ataque que da. El simulador lo comprueba en todas las especializaciones.
- Lo que más notarás: más Aguante en los de cuerpo a cuerpo, más Intelecto y Espíritu en lanzadores y sanadores, más
  maná en el cazador, algo menos de DPS del arma, y más esquiva, parada y bloqueo en los tanques. El Aguante sigue siendo
  lo primero del guerrero protección (hombreras de +9 Agilidad frente a +8 Fuerza: -10,3 % a nivel 28 y -6,5 % al 40).

## Novedades 4.8.4: el guerrero protección, tanque desde el nivel 1

- **Guerrero protección**: se valora como tanque desde el nivel 1 (antes, al subir, la Fuerza iba delante del Aguante
  hasta el nivel 40). Usa la escala de tanque del 60 con los % de tu nivel y la armadura de la fórmula; el Aguante sigue
  siendo lo primero, como en las guías. Ejemplos de tus capturas: las hombreras de +9 Agilidad frente a las de +8 Fuerza
  son un 9 % peores a nivel 28 (antes 27,7 %); el escudo de +8 Aguante frente al de +7 Fuerza es un 12,3 % mejor al 40.
- El paladín protección no cambia.

## Novedades 4.8.3: la Agilidad de cada nivel, con los datos del cliente de Forever

- **Agilidad por 1 % de crítico de cada nivel**, de la tabla del propio cliente de Forever: al guerrero le hacen falta
  9,8 de Agilidad a nivel 28, 13,2 al 40 y 20 al 60 (y la tabla de paladín, chamán, druida, pícaro y cazador). Antes, sin
  el dato del juego, se usaba la del 60 a cualquier nivel. Sirve también al comparar a otro nivel que el tuyo.
- **Tanques que suben**: el crítico, el golpe y la pericia valen según tu daño, y la esquiva, la parada y el bloqueo
  según tu vida, también en el perfil de subida (antes usaba los % del 60 a cualquier nivel). La Defensa mientras subes
  vale lo que da (0,04 % de esquiva, parada, bloqueo, fallo y crítico por punto), sin la prima del 60 por la
  inmunidad a críticos contra jefes. Ejemplo de tus capturas, protección de nivel 28: las hombreras de +9 Agilidad
  frente a las de +8 Fuerza son un 27,7 % peores.
- **Guerrero Armas y Furia subiendo**: la Agilidad vale lo que da a tu nivel, algo más que el Aguante.
- Corregida una regla mal planteada de la 4.8.1 ("el crítico del protección por punto de Fuerza, al menos el de
  Armas"): no estaba demostrada y se ha retirado.

## Novedades 4.8.2: el protección que sube, valorado como el tanque que es

- **Guerrero y paladín protección subiendo**: se les valora antes como tanques (71 % del perfil de tanque a nivel
  40, todo desde el 50), porque quien sube con talentos de protección tanquea mazmorras. A nivel 40 la Fuerza vale
  0,7 veces el Aguante (antes 1,1). Ejemplo de tus capturas: el escudo de +8 Aguante en vez de +7 Fuerza pasa a ser
  una mejora pequeña (+4,6 %; +10,6 % frente al escudo sin encantar).
- **Resistencias**: ya se leen de los objetos y cuentan, por la fórmula del juego, unos 0,09 de Aguante por punto
  mientras subes (0,04 al 60). Un peto con +9 de resistencia al Fuego ya no vale igual que sin ella.
- Poder de ataque coherente con la Fuerza en el protección (1 de Fuerza = 2 de poder de ataque) y el guerrero Furia
  valora la armadura como el Armas.

## Novedades 4.8.1: armadura del tanque y Agilidad de tu nivel, con las fórmulas del juego

- **Armadura del tanque mientras subes**: 1 de armadura vale lo que dice la fórmula de reducción de daño, unos
  0,04 de Aguante (0,031 a nivel 20 y 0,044 a nivel 59). Antes, a nivel 40, salía 0,053 porque se mezclaba con el
  valor del 60, que está calculado contra jefes de nivel 63; y la nota de la 4.8.0 daba una cifra mal calculada.
- **Agilidad de tu nivel**: a niveles bajos hace falta menos Agilidad por cada 1 % de crítico. Si el juego lo
  dice (cuánto crítico te da tu Agilidad), la suite usa esa conversión exacta para tu personaje; si no, la del
  60 (20 de Agilidad por 1 %).
- Nuevas comprobaciones automáticas de coherencia: Fuerza = 2 de poder de ataque en el guerrero, armadura del
  tanque dentro de la fórmula y Agilidad con la conversión del juego.

## Novedades 4.8.0: pesos de estadísticas afinados mientras subes de nivel

Revisión de los pesos de Forever especialización a especialización, con los cálculos del juego. Cambia sobre
todo mientras subes (al nivel 60 los pesos no cambian):

- **Golpe y pericia al subir** (Forever y Classic Era): antes se dejaban a la mitad. Ahora valen casi lo que el
  crítico hasta el tope real contra monstruos de tu nivel, que ya se tiene en cuenta: 5 % de golpe cuerpo a
  cuerpo y a distancia, 4 % con hechizos, y pericia hasta el 5 % (esquivas) y el 10 % (paradas, a medio valor,
  porque en solitario atacas de frente). Lo que pasa del tope casi no suma.
- **Tanques que suben** (guerrero y paladín protección): el perfil de "pegar en solitario" se mezcla con el de
  tanque según subes (40 % a nivel 40, 60 % a nivel 50), porque las mazmorras se tanquean. Para un guerrero
  protección de nivel 40 la Fuerza pasa de valer 1,6 veces el Aguante a 1,1. Ejemplo: un escudo con +8 de Aguante
  en vez de +7 de Fuerza pasa de "−10 %" a "−3 %" (cambio lateral).
- Comprobado con las fórmulas del juego: la pericia de Forever (1 % = 4 puntos) y que la Agilidad no da poder de
  ataque al guerrero ni al paladín. (La cifra de la armadura que daba aquí estaba mal calculada: ver 4.8.1.)
  Fuentes y cálculos en `docs/GearAdvisor_SOURCES.md`.

## Novedades 4.7.0: mini guía y flecha dentro de las mazmorras

- **Mini guía** (`/dg mini`, atajo *Mini guía de la mazmorra*): una ventanita de 272×104 que se abre sola al entrar
  en una mazmorra (en lugar de la ventana grande; se cambia en las opciones de Dungeon Guide) y se cierra al salir.
  Lleva el jefe que toca con su número, cuántos llevas (p. ej. 2/5) y el tiempo, el consejo del jefe, el peligro
  que viene y, con plantas (Forever y Classic), la sala en la que estás y hacia dónde queda el jefe. Botones
  `<` `>`, *Mapa*, *Guía* y *Decir* (al grupo); ratón encima: el paso entero con su botín; arrastrar para moverla;
  clic derecho para ocultarla.
- **Flecha dentro de la mazmorra**: el juego oculta tu posición dentro de las instancias, pero dice el nombre de la
  sala en la que estás. La flecha sale ahora de esa sala hacia el siguiente jefe, con la distancia y el rumbo
  ("~40 m al noreste · desde la Sala X"); si el jefe está en otra planta, te manda a la escalera que lleva a ella
  ("Escalera hacia Máxima seguridad: ~30 m al sur"), y si está en tu sala, te lo dice. En los pasillos sin nombre
  usa la última sala. Gira con tu orientación si el juego la da; si no, es una brújula con el norte arriba. Donde
  el juego sí da la posición, sigue el camino paso a paso como antes.

## Novedades 4.6.0: revisión completa, menos memoria y funciones nuevas

- **Menos memoria al cargar** (medido en el simulador): Forever de 6,4 a 4,7 MB (−27 %), Retail −13 %, Mists,
  Classic Era, TBC y WotLK −12/13 %.
  - Los mapas de las mazmorras se guardan como texto y cada uno se convierte en tabla solo la primera vez que
    abres esa mazmorra.
  - Los planes de talentos y los pesos de estadísticas de otras versiones del juego ya no se quedan en memoria.
  - Los tramos de las rutas calculadas ocupan menos de la mitad.
  - Comprobado que los datos son idénticos a los de antes (los 233 tramos, las 41 mazmorras y las 88 plantas).
- **Fallos que ya no se pierden**: los de GearAdvisor, del motor de Tempo, de la ventana única y de la
  detección de jefes se tragaban en silencio; ahora van al registro (`/tempo errores`), sin ventana del juego.
- **Prueba de fuerza bruta** en el simulador: todos los eventos con datos vacíos o raros y con las funciones
  del juego sin responder. Encontró y quedan arreglados tres casos (placas de nombre y aviso de misión
  entregada sin datos); el resto del código aguanta.
- **Revisión del código**: luacheck sin un solo aviso, sin variables globales nuevas; las acciones que el juego
  bloquea en combate (macros, equipar, talentos, opciones de las placas, botón de objeto) siguen esperando a
  salir de combate.
- **Nuevo `/tempo rendimiento [segundos]`**: mide lo que gasta cada módulo mientras juegas (por defecto 30 s) y
  da un informe en el chat: CPU por módulo, lo que más gasta, memoria, mapas cargados y errores apuntados.
- **Mazmorra para tu nivel** en la página de inicio (Forever y Classic): la que mejor te va por nivel y
  distancia a la entrada; clic para elegirla (flecha a la entrada) y abrir su mapa de ruta. También
  `/dg sugerir [nivel]` (las cinco mejores) y `/dg ir` (elige la primera). Las mazmorras con alas cuentan con
  el rango de todas (Monasterio Escarlata 31-45 en Forever).
- **El mapa de ruta se abre solo** al entrar en una mazmorra con plantas (opción en Dungeon Guide) y tiene
  atajo de teclado propio (*Atajos de teclado > AddOns > Mapa de ruta de la mazmorra*).

## Novedades 4.5.0: mapas reales de las mazmorras y sin ventanas de error

- **Mapa de ruta con las plantas de verdad** (Forever y Classic, `/dg ruta`): cada mazmorra y banda se ve con
  el mapa del propio juego; si el cliente no lo tiene, con un dibujo hecho de las texturas de su minimapa
  (botón *Fondo* para cambiar). Encima va el recorrido: lo hecho en verde, el tramo hasta el jefe que toca en
  dorado y lo que falta en azul; los desvíos a jefes opcionales, discontinuos. Jefes numerados (clic: ir a ese
  paso), escaleras entre plantas (clic: ver la otra planta), notas con *i* y selector de planta abajo. Botón
  *+* para el mapa grande.
- **Sabe en qué sala estás**: el juego no da tu posición dentro, pero sí el nombre de la sala. El mapa la
  marca, pone "Estás en: …" y cambia solo a su planta.
- **Ala detectada sola** en el Monasterio Escarlata y La Masacre: por la planta del juego, por la sala o por
  la puerta por la que entraste.
- **Jefes reconocidos por su ID de encuentro**: cada encuentro terminado marca su jefe exacto (antes, en las
  mazmorras nuevas, contaba como "el que tocaba"). Se añaden los raros, opcionales y encuentros que faltaban
  (p. ej. Sacerdote oscuro Sezz'ziz en Zul'Farrak) en su sitio del recorrido, y las notas de cada jefe.
- **Mazmorras nuevas de Forever corregidas**: ID de instancia de las 9 (se reconocen al entrar sin aprender
  nada), jefes con su nombre del juego en español y en el orden del recorrido (Infurnus, que el juego llama
  Magmatus; los 11 encuentros del Bancal del Creador; Sobrestante Mugg en Krol'dok…) y consejos revisados.
- Rangos de nivel de la lista de mazmorras de Forever.
- **Fallos de Lua arreglados**: pasar el ratón por la tarjeta *Siguiente punto* de Talentos daba error, y
  restablecer los ajustes de Quest Radar también.
- **Registro de errores sin ventanas**: si algo de la suite falla, ya no salta la ventana de error del juego
  una y otra vez. Se apunta (una vez por error, con las veces que ha pasado), avisa una sola vez en el chat y
  los OnUpdate que fallan seguido se detienen solos. `/tempo errores` los enseña y `/tempo errores borrar`
  los limpia. Si te sigue saliendo una ventana de error, la ruta del texto
  (`Interface\AddOns\<carpeta>\...`) dice qué addon es.

## Novedades 4.4.2: al día con Forever 1.60.1.71139

- Revisadas todas las versiones del juego: ningún cliente ha cambiado su número de interfaz (Forever 1.60.1 =
  16001; Retail 12.1.5 = 120105; Mists 50504; TBC Anniversary 2.5.6 = 20506; Classic Era 1.15.9 = 11509).
- **Druida Equilibrio** (hotfix del 25 nov): plan de talentos con el árbol nuevo. Cólera de la luz estelar
  (antes Cólera mejorada), Luna y estrellas (antes Fuego lunar mejorado), Fuego estelar mejorado a 2 puntos y
  Estado de ensueño en lugar de Furia lunar. La Forma de lechúcico lunar da +10 % de daño Arcano y de
  Naturaleza. Si tenías 3 o más puntos en Fuego estelar mejorado, el juego te los ha devuelto: el addon te dirá
  dónde ponerlos.
- **Druida Restauración**: el plan usa el nombre nuevo de Cólera de la luz estelar.

## Novedades 4.4.1: consenso de prioridades con Icy Veins como fuente principal

- Icy Veins manda; Method, Wowhead, Mobalytics, wow.gg, Warcraft Tavern, Conquest Capped y MythicSim
  desempatan o cubren lo que Icy Veins aún no publica para el nivel 60. Tabla completa en
  `docs/GearAdvisor_SOURCES.md`.
- **Supervivencia**: Crítico por delante de Agilidad (Icy Veins; la mascota hereda tu crítico en Forever).
- **Sombras y Elemental**: Intelecto por delante de MP5 y Espíritu.
- **Paladín protección**: Aguante primero también al subir (Icy Veins) e Intelecto por delante de Fuerza.

## Novedades 4.4.0: pesos de subida de nivel revisados para todas las clases y especializaciones

Contrastado con las guías de Forever (Icy Veins, Warcraft Tavern, Mobalytics, Method, wow.gg) para las 27
especializaciones y con el último repaso de raciales de Blizzard:

- **Al nivel 60 no cambia nada**: las prioridades de las guías coinciden con las nuestras (Armas: DPS del arma >
  Golpe > Pericia > Crítico > Fuerza; Asfixia: Golpe > Poder con hechizos > Crítico > Celeridad; etc.).
- **Subiendo (Forever y Classic Era)**: el crítico, el golpe, la pericia, la celeridad y la habilidad con armas
  se miden en %, y un 1 % vale según tu daño total: a nivel 30 vale unas tres veces menos que al 60. Ahora se
  escalan con tu nivel y la Agilidad pierde la parte de crítico que daba. Resultado, como dicen las guías de
  subida: guerrero Fuerza > Aguante > Agilidad; pícaro Agilidad > poder de ataque > Fuerza > Aguante.
- **El maná manda al subir**: más Intelecto para lanzadores, sanadores, cazadores y paladines (y algo para el
  chamán de mejora). Los lanzadores también valoran más Aguante y Espíritu al subir (antes casi nada):
  Poder con hechizos > Intelecto > Aguante/Espíritu, como en las guías de subida.
- **Raciales**: ya estaban al día con el último repaso (sin especializaciones de arma, Espíritu humano 10 %,
  Enano +1 % de golpe, Rabiar 15 s...).
- Simulador: `SIM_PRIO_LEVEL=30` vuelca la prioridad de subida de cada especialización.

## Novedades 4.3.3: aviso de encantamiento en la comparación

- Si lo que llevas está encantado, la tarjeta lo dice: la comparación cuenta ese encantamiento y el objeto
  nuevo llega sin él (p. ej. un escudo con +50 de armadura frente a uno sin encantar).

## Novedades 4.3.2: Agilidad del tanque que sube y por qué un objeto es mejor o peor

- **Guerrero protección subiendo de nivel**: la Agilidad valía solo su crítico y su armadura; ahora cuenta
  también la esquiva que da (20 de Agilidad = 1 % de crítico y 1 % de esquiva, más 2 de armadura por punto).
  El Aguante sube un poco. **Paladín protección subiendo**: la Agilidad no contaba nada; ahora cuenta igual.
- La tarjeta del tooltip dice **lo que más pesa** en cada comparación («Lo que más pesa: −8 Fuerza ·
  pesos de subida de nivel»), para que se vea de dónde sale el porcentaje.

## Novedades 4.3.1: descripción de cada talento según tu rango

- Al pasar el ratón por un talento se ve **lo que te da el rango que tienes** («Ahora (2/5)») y **lo que te
  dará el siguiente punto** («Siguiente rango (3/5)»), con el texto del propio juego: siempre al día con los
  parches de Forever. Antes salía el motivo del plan escrito para el talento completo (p. ej. «+5 de ira»
  con solo 2/5) y con cifras de guías que podían estar desfasadas.
- La tarjeta del siguiente punto dice qué da **ese** punto («Con este punto: …»).
- Los motivos del plan ya no llevan cifras: explican por qué está el talento y las cifras salen del juego.
- **Lógica revisada**: la hoja de ruta respeta las flechas del árbol (no propone un talento antes de
  completar el que lo abre) y las elecciones entre dos talentos; la ventana se actualiza al poner un punto
  desde la ventana de talentos del juego. `/ga talentos diag` dice de dónde sale la descripción.

## Novedades 4.3.0: mazmorras con flecha y ruta en Forever, mazmorras nuevas, macros y talentos

**Guía de mazmorras** (Forever no tiene Diario de encuentros, y de ahí sacaba todo la versión anterior):

- **La flecha funciona**: fuera de la mazmorra apunta a la **entrada exacta** de las 19 mazmorras clásicas
  y de las bandas, con la distancia, y avisa si la entrada está en otro continente. En el mapa de la zona
  aparece un marcador en la entrada. Las mazmorras con varias puertas (Monasterio Escarlata, La Masacre,
  Maraudon, Gnomeregan, Uldaman) eligen la de tu ala o la más cercana.
- **Camino dentro de cada mazmorra**: ruta calculada jefe a jefe a partir de dónde están los enemigos y
  por dónde patrullan (no atraviesa paredes ni salta de planta), con los jefes en el orden de la guía y
  los raros u opcionales donde menos alargan el camino. Cada jefe dice cuántos metros faltan y por dónde
  ir: *"40 m hacia el norte, 25 m hacia el noroeste (sube 8 m)…"*.
- **Mapa de ruta** (`/dg ruta`, botón *Ruta* de la guía y página **Mazmorras** de la ventana única): esquema
  de la mazmorra con los tramos hechos, el actual resaltado y los que faltan, jefes numerados y la entrada.
- Dentro de la mazmorra el juego oculta tu posición a los addons: la flecha pasa a ser una **brújula** con el
  rumbo hacia el siguiente jefe (norte arriba) y los metros de camino. Si el juego sí la da, la flecha
  **sigue el camino** paso a paso.
- **Jefes derrotados en cualquier idioma**: se reconocen por su ID en el registro de combate y la guía avanza
  sola; los nombres de los jefes se aprenden en tu idioma al seleccionarlos.
- **Mazmorras nuevas de Forever**: Sala de los Thanes, Ruinas de Lordaeron, Excavación de Los Humedales,
  Ciudad de Dalaran, La Ciudad Sumergida, Bastión Krol'dok, Prisión de Alcaz, Bastión Fauces Negras y
  Terraza del Modelador, con sus jefes, consejos y entrada aproximada. **La primera vez que entras por la
  puerta se guarda la entrada exacta** y la instancia queda reconocida. `/dg entrada` guarda tu posición
  como entrada de la mazmorra elegida (`/dg entrada borrar` la olvida).
- **Bandas clásicas**: Núcleo de Magma, Guarida de Onyxia, Zul'Gurub, Guarida Alanegra, Ruinas y Templo de
  Ahn'Qiraj y Naxxramas (por alas), con ruta y jefes.

**Macros**:

- Solo llevan lo que **ya sabes lanzar**: las líneas y opciones con hechizos que aún no tienes se quitan
  (p. ej. el botón principal del tanque sin Embate con escudo a nivel 28) y se indica qué se añadirá.
- **Se completan solas** al aprender hechizos o talentos nuevos (las macros GA- que no hayas editado a mano).
- Crear la macro la guarda como macro de personaje; se arrastra a la barra desde `/macro` (desde 5.1.1 el addon
  ya no te la pone en el cursor: hacerlo bloqueaba las barras de acción en combate).
- Guerrero protección: *Provocar* (cambia a Defensiva si hace falta; con Mayús, Grito desafiante),
  *Interrumpir* (Golpe con escudo o Zurrar según la actitud) y, para todos los guerreros, *Atraer desde
  lejos* con el arma a distancia que lleves.

**Talentos**:

- **Hoja de ruta** nivel a nivel hasta el máximo (*"28-29 Ira sangrienta mejorada 2/2 · 30-32 Dureza…"*):
  al pasar el ratón por el siguiente punto, resumida abajo y en `/ga talentos chat`.
- Botón **Aprender**: pone el punto recomendado con un clic (pide confirmación, porque cambiar talentos
  cuesta oro en el entrenador).

## Novedades 4.2.0: el valor de cada objeto para todas tus especializaciones

- Debajo de la recomendación del tooltip hay ahora una fila por cada especialización de tu clase.
  Cada fila lleva el nombre a la izquierda y el veredicto a la derecha:
  - ▲ y % en verde si es mejora
  - ▼ y % en rojo si es peor
  - "=" si es casi igual
  - "nuevo" si ese hueco está vacío
  - "equipado"
  - "no le sirve"
- Tu especialización sale la primera, en dorado.
- Se ve siempre, sin Mayús ni modo avanzado, en la tarjeta y en el modo de líneas.
- Se apaga en Opciones de GearAdvisor > "Valor para cada especialización". Si lo apagas, vuelve la
  línea compacta "Otras:" con Mayús.

## Novedades 4.1.2: nivel de objeto bien detectado en Forever y Classic Era

- **Cada pieza**: en Forever y Classic Era se usa el nivel de la base de datos del juego (el que
  muestra Wowhead). Esas versiones no tienen mejoras ni escalado, y la función moderna de nivel
  "efectivo" podía dar otro número.
- **Media**: antes había tres cálculos distintos (Inicio, Equipo y el tooltip de puntuación) y el
  de Inicio usaba una función que no es de esas versiones y contaba los huecos vacíos como 0, así
  que mientras subes la media salía muy baja. Ahora los tres usan la misma: la media de lo que
  llevas puesto, con el arma de dos manos contando doble si la otra mano está vacía. En Inicio se
  indica aparte cuántos huecos tienes vacíos. En Retail, MoP, Cata, WotLK y TBC se sigue usando la
  media oficial del juego.
- **/ga ilvl**: lista cada pieza con el nivel que usa el addon y el de cada fuente del juego, y avisa
  si no coinciden.

## Novedades 4.1.1: textos más claros en la prioridad de estadísticas

- En Forever, el tooltip de tu especialización dice "Pesos de las guías de Forever (pueden cambiar
  con los parches)" en lugar de "Pesos provisionales... impórtalos con /ga importar", que confundía.
- Mientras subes de nivel, explica que ahora cuentan más el arma y tus atributos y que la prioridad
  "Al 60" se aplicará al llegar al nivel máximo.

## Novedades 4.1.0: prioridades de estadísticas revisadas en todas las clases

Se ha revisado el orden que ves de cada especialización (el que sale en el tooltip y en
GearAdvisor) en todas las versiones, comparándolo con las guías:

- **Forever**:
  - Tanques: el % de bloqueo salía el primero. Ahora: guerrero Aguante > Pericia > Defensa > Golpe;
    paladín Aguante > Defensa > Poder con hechizos > Golpe = Pericia.
  - Druida feral: el DPS del arma ahora cuenta, porque en Forever se suma a tu daño en forma
    (Icy Veins).
  - Celeridad: siempre detrás del Crítico (en Forever vale poco).
  - Golpe delante de Pericia en Furia, Armas, Combate y Asesinato. Sutileza valora el PA en
    bruto.
  - Cazadores: Golpe > Agilidad > Crítico > Pericia, que solo usa la mascota (MythicSim).
  - Sanadores, con las guías más recientes:
    - Sacerdote sagrado: Sanación > MP5 > Espíritu > Intelecto > Crítico.
    - Druida restauración: Sanación > Intelecto > Espíritu > MP5.
    - Chamán restauración: Sanación > Crítico ~ MP5 > Intelecto.
  - Mejora, Equilibrio, Sombras y Elemental, al orden de sus guías.
- **Classic Era**:
  - Tanques sin el % de bloqueo arriba (Defensa > Aguante > Golpe).
  - El oso ya no pone la Defensa por delante.
  - Puntería y Asesinato con el Golpe primero.
  - Sacerdote sagrado con el Crítico al final.
- **TBC**: Golpe antes que Pericia en guerreros, pícaros, Reprensión y Mejora. Más poder con
  hechizos para el paladín tanque.
- **TBC y WotLK**: los DPS ven primero el Golpe y la Pericia hasta el tope, como en las guías. El
  Poder de ataque ya no sale delante de Agilidad o Fuerza.
- **MoP**: Destrucción con la Maestría justo detrás del golpe (Method). En los lanzadores, el Golpe
  se muestra antes que la Pericia.
- Retail y Cataclysm ya coincidían con sus guías y no cambian.

## Novedades 4.0.0: rediseño visual completo

- **Un solo estilo para toda la suite**: pizarra oscura con acento dorado, tarjetas con degradado y
  franja de color, iconos con borde del color de la calidad, barras de progreso y botones con
  degradado. GearAdvisor (antes en azul), Quest Radar, Tempo y Dungeon Guide usan las mismas
  piezas.
- **Ventana**:
  - Cabecera con tu retrato redondo (anillo del color de tu clase), tu nombre en el color de tu
    clase y una barra de experiencia con la descansada en azul.
  - Barra lateral con iconos en recuadros y la sección elegida en dorado.
  - Banda con icono grande, título y descripción en cada página.
- **Inicio, rehecho**:
  - Tu personaje en grande: retrato, barra de experiencia (cuánto te falta, XP por hora y
    descansada) y tu nota del equipo en un recuadro de su color.
  - Seis fichas con números grandes y barras: experiencia por hora, tiempo aprovechado, bolsas,
    durabilidad, misiones listas y mejoras.
  - **Tu equipo en iconos**, con el borde del color de la calidad y brillo verde en los huecos para
    los que llevas una mejora en las bolsas.
  - Siguiente talento con su icono, tus tres árboles en barras y tu rotación en iconos.
  - Tus misiones con una barra de progreso cada una.
- **Talentos como árboles de verdad**: cada talento con su icono en su fila y columna, como en la
  ventana del juego. El borde dice su estado: dorado si está al máximo, verde si está empezado.
  La esquina muestra tu rango y el que pide el plan, y el siguiente punto brilla. Al pasar el
  ratón sale qué pide el plan y por qué.
- **Rotación en cadena de iconos** (numerados, con el nombre y cuándo usarlos), los enemigos
  múltiples con sus iconos y los consejos.

## Novedades 3.20.0: rotación de tu especialización y macros hechas a partir de ella

- Nueva sección **Personaje > Rotación y macros** (`/tempo macros`, `/ga macros`), con las 27
  especializaciones de Forever y Classic Era:
  - **Tu rotación**: prioridad para un objetivo (de más a menos importante, con cuándo usar cada
    cosa), qué hacer con varios enemigos y consejos. Los hechizos que aún no conoces salen en gris.
  - **Macros hechas a partir de la rotación**, primero, antes que las de utilidad de tu clase.
    Ejemplos:
    - Botón principal: una tecla que sigue la prioridad (en protección: Embate con escudo,
      Revancha, Hender armadura).
    - Bloqueo con escudo + Revancha.
    - Sentencia y sello sin perder tiempo.
    - DoTs en una tecla.
    - Ráfagas con abalorios.
    - Lanza de hielo tras la Nova.
    - Ventisca en el ratón.
    - Generadores con apertura desde sigilo.
    - Tótems en una tecla.
    - Magullar o Flagelo con Mayús.
- Tienen en cuenta lo nuevo de Forever: Ataque victorioso y Maestría táctica del guerrero, Golpe
  sagrado del paladín, Peste devoradora, Penitencia y Rezo de alivio del sacerdote, Ráfaga de lava y
  Mareas Vivas del chamán, Lanza de hielo y Explosión Arcana del mago, Mutilar del pícaro y Lacerar.
- Los nombres de los hechizos salen de tu cliente, así que la macro funciona tal cual en español.
  Si una no cabe en las 255 letras que admite el juego, se avisa y no se crea.
- En las demás versiones se mantienen las macros de utilidad de cada clase. En Retail se recuerda
  que el juego ya trae la rotación recomendada y el asistente de un botón.

## Novedades 3.19.0: cada cosa en su sección y talentos que funcionan en Forever

- **Talentos arreglados en Forever.** Forever no usa los talentos clásicos sino el árbol moderno
  (el mismo sistema que Retail: un árbol por clase con tres grupos). El addon leía un árbol vacío,
  creía que no habías gastado ningún punto y marcaba todos los talentos como "no está en tu árbol".
  Ahora lee el árbol moderno: puntos gastados por árbol, rango de cada talento, fila (por su
  posición) y puntos sin gastar. Los nombres se comparan sin tildes, artículos ni plurales.
  Si el juego aún no deja leer el árbol, lo dice en vez de inventarse puntos libres o decir
  "plan completo". `/ga talentos diag` enseña lo que lee, por si algún nombre no casa.
- **Talentos a pantalla completa**: arriba el siguiente punto (talento, árbol y por qué) y los
  puntos sin gastar; debajo tus tres árboles en columnas, con lo que llevas frente al reparto del
  plan y la lista de talentos de cada uno. Botones para el plan de subida/mazmorras, el de banda y
  mandarlo al chat.
- **Cada cosa en su sección**:
  - Personaje: Equipo, Talentos, Comparar, Profesiones y Macros.
  - Misiones: Diario e Historial.
  - Mazmorras: Guía de mazmorras y **Botín de jefes** (antes era una pestaña de GearAdvisor).
  - Ajustes: Tempo y HUD, Ruta y bolsas, Sinergias, Quest Radar, GearAdvisor y Módulos.
- **Las ventanas ya no se ven como ventanas dentro de otra**: sin su barra de título, su marco, su
  fondo ni sus pestañas (que ahora están en la barra lateral). Cada sección tiene título y una
  descripción de qué hace. La ventana es opaca: ya no se ve el rastreador por detrás.
- Si una ventana cambia de pestaña por su cuenta (`/ga jefes`, `/qr historial`, un botón), la barra
  lateral la sigue.
- **Inicio** con descripciones: cada tarjeta dice para qué sirve y cada dato explica qué significa al
  pasar el ratón. Textos más claros ("Subes de nivel en", "Progreso del nivel", "Tiempo
  aprovechado", "Raza ideal" solo de tu facción...) y "Tiempo de sesión" en lugar del estado del HUD.
- Nuevos atajos: `/tempo jefes`, `profesiones`, `macros`, `ruta`, `sinergias`, `gearadvisor`, `modulos`.

## Novedades 3.18.0: todo en una sola ventana

Un clic en el botón del minimapa (o `/tempo`, o el atajo "Abrir / cerrar Tempo Suite") abre la
**ventana única** de Tempo Suite, con barra lateral:

- **Inicio**: tu personaje de un vistazo en seis tarjetas (personaje y nota del equipo, ritmo y XP/h,
  bolsas y durabilidad, siguiente talento, misiones y estado de la versión) con botones a cada sección.
- **Personaje**: Equipo (GearAdvisor con sus pestañas), Comparar (comparar y candidatos uno al lado
  del otro) y Talentos.
- **Misiones**: Diario e Historial.  **Mazmorras**: lista y botín (Forever y Retail).
- **Ajustes**: Tempo y HUD, Quest Radar y Módulos.
- Contadores en la barra lateral: mejoras en las bolsas, candidatos, puntos de talento libres, misiones.
- Buscador de secciones (Intro abre la primera), escala del 65 al 130 %, se mueve arrastrando la
  cabecera, Esc la cierra y recuerda posición, tamaño y última sección.
- Da igual cómo abras algo (`/ga`, `/qr diario`, atajos, menús, otros módulos): aparece dentro de la
  ventana única en su sección. `/ga` dos veces la cierra, como antes.
- `/tempo equipo · comparar · talentos · diario · historial · mazmorras · misiones · ajustes`.
- Clic derecho en el minimapa: el menú rápido de siempre.
- ¿Prefieres las ventanas sueltas? Botón "Ventanas sueltas" en la cabecera, o Módulos > "Todo en una
  ventana". El HUD, el rastreador, el panel de la subasta y la guía dentro de la mazmorra siguen
  flotando, porque se usan mientras juegas.

## Novedades 3.17.0: talentos recomendados en todas las versiones del juego

`/ga talentos` ya funciona en las siete versiones:

- **Classic Era, TBC, WotLK y Cata** (árboles clásicos): reparto final y talentos clave de cada
  especialización (28 en Classic Era y TBC, 31 con el caballero de la muerte en WotLK y Cata), con la
  mediana de las guías encontradas (Icy Veins, Warcraft Tavern, Overgear, NoobToBoss, wowtbc.gg...).
  En Cata el árbol principal (31 puntos obligatorios) es seguro; los 10 restantes son orientativos.
- **Mists**: motor nuevo para su elección por fila (niveles 15 a 90). Dice qué elegir en cada fila y
  avisa si llevas otro talento. Furia y Reprensión salen de los registros de banda de Archon; pícaro
  combate, de Method; el resto, de la elección habitual de las guías (34 especializaciones).
- **Retail (Midnight 12.1.5)**: Blizzard ya trae sus builds recomendadas, así que aquí se recomienda
  el **árbol de héroe** para banda y para M+ de las 40 especializaciones (Icy Veins, Method, Maxroll,
  u.gg...). Donde las guías no se ponen de acuerdo, lo dice en vez de elegir uno.
- **Mejor raza por clase** también en Classic Era, TBC, WotLK, Cata y Mists (donde hay datos).
- Los nombres en español de los talentos se comparten entre versiones.

## Novedades 3.16.0: todas las clases de Forever por consenso de guías

- **Talentos recomendados para las 28 especializaciones de Forever** (`/ga talentos`). El guerrero
  protección tiene su plan punto a punto; las demás tienen el reparto final que da la mediana de las
  guías (p. ej. Reprensión 12/8/31, Combate 17/34/0, Sombra 15/0/36, Oso 0/46/5) y sus talentos
  clave. El addon llena primero el árbol principal, luego el segundo y luego el tercero; dentro de
  cada árbol propone el siguiente talento clave que puedas coger y, si aún no hay ninguno, relleno
  para abrir filas. La ventana muestra el reparto objetivo y lo que llevas en cada árbol.
- Los talentos se buscan en todos los árboles (Forever movió algunos de sitio) y los nombres de los
  árboles salen del propio juego.
- **Estadísticas por consenso**: paladín protección (Defensa 440 y Aguante arriba, Pericia = Golpe,
  más bloqueo) y sagrado (Crítico por delante del MP5), cazador (Golpe > Agilidad > Crítico),
  sacerdote sagrado (el crítico, lo último). Pesos de subida para paladín protección (Poder con
  hechizos > Aguante > Fuerza) y sacerdotes (Espíritu y varita).
- **Razas de Forever** tras el repaso del 27 de octubre: Humano +10 % de Espíritu y +1 % de crítico,
  Tauren +5 % de salud, Gnomo +5 % de recurso, Enano +1 % de golpe… El tooltip de "Prioridad" de
  GearAdvisor dice tu racial y la mejor raza de tu clase según el consenso de 10 guías.

## Novedades 3.15.0: guerrero protección por consenso de guías y talentos recomendados

**Estadísticas (consenso de 9 guías de Forever)**: Aguante > Pericia hasta 6.5 % > Defensa hasta 440 >
Golpe hasta 8 % > Armadura > Agilidad > Crítico > Fuerza > Valor de bloqueo > Pericia hasta 14 %.
Cambia respecto a la 3.14.0: el Aguante vuelve a mandar (1.º en 6 de 9 guías), la Defensa baja un
poco (Anticipación ya da +20) y la Armadura sube (2.º defensivo en 3 guías).

**Talentos recomendados** (`/ga talentos`, o en el menú del botón del minimapa):
- Lee tu árbol real del juego y te dice dónde va el siguiente punto; al subir de nivel con puntos
  libres lo avisa en el chat (se apaga en las opciones de GearAdvisor).
- Plan de subida y mazmorras (consenso de 14 guías): Especialización en escudos (10-14), Revancha
  mejorada, Ira sangrienta mejorada, Atronar mejorado, Desafío, Vanguardia (25), Dureza, Golpe
  conmocionador (30), Anticipación, Bastión (35-39), Embate con escudo (40) y después Furia: Crueldad
  (41-45), Cólera desenfrenada (46-50) y Enfurecer (51-55). Queda 0/15/36.
- Plan de banda al 60 (`/ga talentos banda`): Protección hasta Embate con escudo y Armas por Heridas
  profundas y Empalar, sin Atronar ni Hender armadura mejorados (como Method y Conquest Capped).
  Queda unos 17/0/34.
- No es un orden fijo: es una lista de prioridad. Si la fila de un talento aún no está abierta,
  propone lo siguiente del plan en ese árbol, así que se adapta aunque el juego cambie el árbol.
  Funciona con el cliente en español o en inglés. Si algún talento no aparece en tu árbol,
  `/ga talentos chat` lo dice.

## Novedades 3.14.0: guerrero protección en Forever

Pesos revisados con las guías de Forever (Mobalytics y wowforeverbislist, noviembre de 2026):

- **Al nivel 60**: Aguante y Defensa hasta 440 > Pericia hasta 6.5 % > Golpe hasta 8 % > Pericia hasta
  14 % > Agilidad > Fuerza = Valor de bloqueo. La Pericia pesa ahora más que el Golpe (antes al revés) y
  la Defensa hasta 440 sube de 1.6 a 2.0.
- **Pericia de tanque hasta el 14 %**: por encima del 6.5 % ya no quita esquivas, solo paradas, así que
  vale la mitad hasta el 14 % y casi nada después (antes valía la mitad sin límite).
- **Subiendo de nivel**: pesos propios, porque al subir el guerrero protección pega como un DPS con
  escudo: daño del arma y Fuerza > Aguante > Agilidad > Defensa y Valor de bloqueo. En GearAdvisor, el
  tooltip de "Prioridad" avisa de que se están usando los pesos de subida.

## Novedades 3.13.0: enlaces de Wowhead

- **Atajo "Wowhead"** (Opciones > Atajos > Tempo Suite): con el ratón sobre un objeto, misión, PNJ,
  hechizo o logro, abre una ventanita con su dirección de Wowhead ya seleccionada; Ctrl+C y la pegas en
  el navegador. La dirección va a la sección de tu versión del juego (en Forever,
  `wowhead.com/forever/…`) y en tu idioma (`/es/`).
- **Ctrl+clic** en el rastreador, el diario, la ventana de comparar, los candidatos y la subasta abre lo
  mismo. En el historial completo basta un clic, y el menú del rastreador tiene "Ver en Wowhead".
- `/tempo wowhead` (o `/tempo wh`): lo que tienes bajo el ratón; con un enlace del chat, ese enlace;
  con `npc 3143`, `mision 4641`, `objeto 2589`…, esa página; y con cualquier otro texto, una búsqueda.
- Con el atajo asignado, los tooltips recuerdan qué tecla pulsar (se apaga en Tempo > Módulos).
- Límite: el juego no deja a los addons conectarse a internet, así que no se puede abrir el navegador
  ni traer datos de Wowhead en directo: la dirección se copia a mano.

## Novedades 3.12.0: aviso de versiones de toda la suite

- **Versión del juego**: al entrar, Tempo Suite comprueba si está hecho para tu versión del juego (en
  Forever, la 1.60.1). Si el juego sube (por ejemplo, a la 1.60.2), avisa una vez en el chat. La lista
  de versiones sale de la misma lista que los TOC del paquete (`Core/Build.lua`, generado).
- **Cliente nuevo con la misma versión**: si Blizzard cambia la compilación del cliente sin cambiar el
  número de versión, también avisa.
- **Tempo Suite más nueva**: con tu grupo y tu hermandad se comparte ahora la versión de Tempo Suite
  (antes se compartía la de Quest Radar, que no cambiaba). Si alguien usa una más nueva, te avisa.
- `/tempo version` (o `/qr version`) dice todo esto. Se desactiva en `/qr` > Versión > "Avisar de
  versiones nuevas".
- Límite: los hotfixes de servidor no cambian nada en tu ordenador y ningún addon puede detectarlos;
  y el juego no deja a los addons conectarse a internet.

## Novedades 3.11.4: objetos que aún no puedes usar

Un objeto marcado en rojo ya no sale solo como "NO USABLE": la tarjeta dice si **es mejor o peor** y
**por qué** no puedes usarlo:

- **Más adelante**: armadura que tu clase aprende a nivel 40 (placas para guerrero y paladín, malla para
  cazador y chamán). La tarjeta sale como MEJORA o PEOR con su %, y el aviso "Aún no puedes llevarlo:
  tu clase aprende este tipo de armadura a nivel 40".
- **Por aprender**: un arma que tu clase puede usar pero aún no has entrenado (Classic Era, Forever, TBC
  y WotLK): "apréndelo con un maestro de armas de una capital".
- **Nunca**: tu clase no podrá usarlo (por ejemplo, placas para un mago o una daga para un paladín). Se
  indica igualmente cuánto sería para ti.
- Otros requisitos (profesión, reputación…): se muestra el texto del juego.

Los objetos "más adelante" y "por aprender" ya no salen en "para vender o tirar", y aparecen en el panel
de la subasta y en la lista de candidatos con su etiqueta (*nivel 40* o *aprender*).

## Novedades 3.11.3: panel de la subasta con páginas y los nuevos primero

- Orden: primero los objetos **nuevos** (van a una ranura vacía, o lo que llevas ahí no te aporta
  nada), del que más vale para ti al que menos; después el resto, del que **más % mejora** lo que
  llevas al que menos. A igualdad, el más barato.
- **Páginas** de 12 objetos (botones < > o la rueda del ratón), sin límite corto: hasta 2000 resultados.
  En la subasta clásica, las páginas de la propia subasta que vas pasando se suman a la misma lista
  hasta que haces una búsqueda nueva.
- Ya no salen objetos que no aportan nada a tu especialización.

## Novedades 3.11.2: Tempo lee la vida aunque el juego la oculte

- Los clientes basados en Midnight (también WoW Forever) pueden dar la vida y el maná como "valores
  secretos". Tempo prueba ahora varias fuentes en orden: `UnitHealth`, `UnitHealthPercent` y la barra
  de vida del retrato. Si ninguna se deja leer, el panel **sigue pintando las barras** (con las del
  propio juego) y dice "Vida oculta por el juego"; solo se pausa el aviso de cuándo atacar.
- `/tempo diag` dice qué fuente funciona y cuál no, y cuántos huecos libres ve en tus bolsas.
- Bolsas: con 0 huecos libres dice "¡Bolsas llenas! Vende o tira algo" en vez de "llenas en ~1 min".

## Novedades 3.11.1: la ventana de comparar vuelve a funcionar en Forever y Retail

- **Arreglo**: la ventana de comparar usaba una función antigua del juego (`GetItemInfo`) que ya no
  existe en los clientes modernos (WoW Forever y Retail). Al poner un objeto se producía un error: la
  ventana se quedaba en blanco y no se podía arrastrar nada. Ahora usa la del juego actual. Lo mismo en
  la lista de candidatos y en el panel de la casa de subastas.
- Las casillas vacías llevan un "+" y, sin objetos, la ventana explica cómo comparar: arrastrar desde
  las bolsas, coger el objeto y hacer clic en la casilla, o Ctrl+Alt+clic.
- El simulador ya no tiene las funciones antiguas en los perfiles de Forever y Retail, para que este
  tipo de fallo salga en las pruebas.

## Novedades 3.11.0: modo sencillo y Tempo que no se queda a cero

- **Modo sencillo (por defecto) y modo avanzado** (`/tempo` > Tempo > Modo). En sencillo el panel habla
  claro (*"¡Ya puedes atacar!"*, *"Espera: recuperando maná · 8 s"*), su tooltip explica qué hacer en
  frases, las opciones enseñan solo lo esencial y el tooltip de objetos de GearAdvisor quita la
  puntuación genérica y las otras especializaciones. En avanzado vuelve todo: números, eficiencia de
  la sesión y todas las opciones.
- **Estadísticas a 0**: el coste de cada combate se aprende ahora con la lectura de justo antes y la de
  justo después del combate (durante el combate el juego puede ocultar la vida y el maná). Los combates
  que se contaron sin datos se olvidan al entrar. Si una parte del cálculo falla, el resto sigue.
- Si el juego no deja leer tu vida, el panel lo dice (*"Sin lectura de vida"*) en vez de quedarse
  "en espera". `/tempo diag` escribe un diagnóstico para poder arreglarlo.
- El dinero se escribe siempre legible (*"57p 61c"*), y los picos, martillos, cuchillos de desollar y
  cañas de pescar ya no salen en "para vender o tirar".

## Novedades 3.10.0: comparador en la casa de subastas

Al abrir la casa de subastas aparece a su derecha el panel **Subasta: lo mejor para ti**. Cada vez que
buscas, lee los resultados y lista el equipo que puedes usar **de mejor a peor** para tu
especialización: porcentaje de mejora sobre lo que llevas (o su valor, si la ranura está vacía),
aviso si aún no tienes nivel y el precio más bajo. La ★ marca la mejor mejora. Clic en una fila: abre
el detalle estadística por estadística. Se desactiva en `/ga` > engranaje.

## Novedades 3.9.0: elegir entre varios objetos y un solo botón en el minimapa

- **Candidatos** (GearAdvisor): cada objeto que comparas se apunta en una lista ordenada **de mejor a
  peor** para tu especialización, con su valor y cuánto mejora lo que llevas. Sirve para elegir en la
  subasta o el vendedor, también cuando la ranura está vacía y todos salían como "¡NUEVO!".
  Se añaden con **Ctrl+Alt+clic**, con el atajo *Comparar el objeto bajo el ratón* (Atajos de
  teclado > AddOns) o con `/ga candidato` con el ratón sobre el objeto. Clic en una fila: detalle
  estadística por estadística; clic derecho: quitarla.
- **Ranura vacía**: la tarjeta del tooltip dice ahora *"valor para ti: 86"*; el número más alto es
  el mejor objeto.
- **Un solo botón en el minimapa**: el de Tempo Suite. Su menú abre GearAdvisor, comparar objetos,
  Quest Radar, el diario, el historial, la guía de mazmorras y Tempo. Clic derecho: opciones de
  Tempo. Se oculta en `/tempo` > Módulos. Desaparecen los botones propios de GearAdvisor y Quest Radar.

## Novedades 3.8.0: historial de misiones completadas, también las antiguas

En el diario de Quest Radar hay una pestaña nueva, **Historial completo** (`/qr historial`), con todas
las misiones que ha completado el personaje, **incluidas las de antes de instalar el addon** (el juego
las recuerda y el addon se las pide).

- Arriba, las entregadas con el addon: con fecha, nivel y experiencia.
- Debajo, las anteriores: solo nombre y número, porque el juego no guarda cuándo se completaron.
  Van de la más nueva a la más antigua según su número de misión.
- Buscador por nombre o número. Los nombres de las antiguas llegan del servidor según bajas por la
  lista y quedan memorizados.

## Novedades 3.7.0: Dungeon Guide dentro de la suite

**Dungeon Guide** (guía de mazmorras) pasa a ser el cuarto módulo, en WoW Forever y Retail:
flecha hasta la entrada, ruta jefe a jefe con avance automático, avisos de zonas peligrosas, ruta y
jefes sobre el mapa, ventana de botín con lista de deseos, cronómetro y compartir marcas.

- Comandos: `/dg` (guía), `/dg lista`, `/dg botin`, `/dg decir`, `/dg editor`… (los mismos del addon
  suelto; `/dg ayuda` los lista). También en el menú de la suite y en Atajos de teclado > AddOns.
- Sus datos se guardan en las variables de Tempo Suite. Si tienes el addon suelto **DungeonGuide**
  activado, la primera vez se copian sus datos y el módulo de la suite se aparta para no duplicarse:
  desactiva el suelto para usar el integrado.
- Se activa o desactiva en `/tempo` > Módulos. En Classic Era, TBC, WotLK, Cata y MoP no se carga
  (necesita el Diario de encuentros de los clientes modernos).
- Dentro de las mazmorras el juego no da tu posición a los addons: allí la flecha es una brújula del
  mapa y el avance es al matar cada jefe.

## Novedades 3.6.0: experiencia por hora, vendedor y durabilidad

- **Experiencia por hora** (panel de Tempo): *"12,4k XP/h · nivel 21 en 38:10"*. Cuenta bien las subidas
  de nivel, desaparece al nivel máximo y se pone a cero con las estadísticas de la sesión. El tooltip
  del panel añade la XP ganada, lo que falta y la XP descansada; `/tempo stats` también la dice.
- **Vendedor**: al abrir un vendedor, Tempo **vende la basura gris** (activado; se puede recomprar) y,
  si lo activas, **repara el equipo** con tu oro. Mantén Mayús al abrir el vendedor para que no haga nada.
- **Durabilidad**: aviso en el chat y línea en el panel cuando tu pieza más gastada baja del 25 %
  (ajustable).
- Opciones en `/tempo`: pestaña Tempo ("Experiencia por hora") y pestaña Ruta y bolsas
  ("Vendedor y durabilidad").
- Revisión del código con un analizador: fuera una definición duplicada y variables sin uso en Quest Radar.

## Novedades 3.5.2: al día con los hotfixes de Forever del 10-12 de noviembre

Los hotfixes de esa semana no traen cliente nuevo (la interfaz sigue siendo 16001, así que el addon
carga igual), pero dos cambian cómo conviene puntuar el equipo y ya están recogidos:

- **Mejora (chamán)**: llegó el arreglo anunciado. Destreza mental da menos poder de ataque por
  Intelecto (33/66/100 %) y la **Fuerza vuelve a ser la mejor**: el orden pasa a Golpe > Fuerza >
  Intelecto > Crítico = Agilidad (guía de Method del 12 de noviembre).
- **Aflicción (brujo)**: con el rediseño de Devastar, el crítico sube un poco (los DoT critican) y la
  celeridad cae al fondo (ni los DoT ni Devastar escalan con ella).
- El resto de hotfixes (vida de las mascotas del cazador, Martillo tormentoso, totems e imbuiciones a
  la vez, misiones y oficios) no cambian cómo se valoran los objetos.

## Novedades 3.5.1: recomendador de equipo afinado para Forever

Los pesos de estadísticas de GearAdvisor en WoW Forever estaban derivados de los de Classic Era con
una regla general. Ahora están **revisados especialización a especialización** con las guías publicadas
tras el lanzamiento (Icy Veins, Method, Mobalytics, Warcraft Tavern, wow.gg, MythicSim y neverff;
enlaces en `docs/GearAdvisor_SOURCES.md`). Lo que cambia al comparar objetos:

- **Golpe y pericia por delante del crítico** en todos los cuerpo a cuerpo, con sus topes (8 % de golpe
  con 300 de habilidad y 6,5 % de pericia). Con **dos armas**, el golpe por encima del 8 % ya no se
  da por desperdiciado: conserva la mitad de su valor hasta el 27 % (ataques automáticos) y el tope
  aparece explicado en la ventana.
- **Cazadores sin pericia**: sus disparos no se pueden esquivar, así que la pericia ya no suma puntos.
- **Reprensión**: el poder con hechizos pasa por delante de la fuerza (los sellos escalan con él) y el
  crítico baja al final, como dice la guía de Method.
- **Mejora**: intelecto y daño con hechizos suben (nota oficial de los desarrolladores; cuando llegue el
  arreglo anunciado de la fuerza, se reajustará).
- **Tanques**: aguante y Defensa 440 primero (guerrero y paladín); el **oso** también cuenta ahora con el
  tope de Defensa 440 para ser inmune a críticos, como en las guías de Forever.
- **Sombras**: el crítico sube porque los DoT ya pueden ser críticos; **Elemental** necesita menos golpe
  del equipo (los talentos dan 5 %); sanadores con Sanación > Intelecto > MP5 > Espíritu > Crítico.
- Limpieza: el golpe y el crítico "con hechizos" antiguos desaparecen de los pesos de Forever (están
  fusionados con el golpe y el crítico normales desde el cliente 1.60).

Si habías importado pesos tuyos con `/ga importar`, se respetan: estos cambios solo tocan los pesos
que trae el addon.

## Novedades 3.5.0: sin guías de subida de nivel

- **Fuera el módulo de guías**: la ventana de la guía, su lista de pasos, los números en el mapa, el
  importador, las guías incluidas y su licencia. Al entrar se borran sus datos guardados (guías importadas
  y progreso). El addon carga la mitad de archivos y ocupa menos memoria (en Classic Era, unos 2,4 MB tras
  cargar en vez de 3,3 MB).
- **Especialización** (GearAdvisor): en Classic Era, Hardcore, Anniversary y Forever se lee de tus talentos con
  la función actual del juego y se recuerda la última vista, por si al entrar los talentos tardan en
  cargarse. Clic en el nombre de la especialización (ventana de GearAdvisor): eliges la tuya y queda
  **guardada** para ese personaje; clic derecho, vuelve a detectarse sola. También con `/ga spec`.
- Al entrar con una versión nueva, el chat dice "Tempo Suite 3.5.0 cargado": así sabes que el juego usa la nueva.

## Novedades 3.4: independiente y más ligero

- **Sin rastro de otros addons**: fuera la base de datos externa de misiones y todo lo que dependía de
  ella, las integraciones con otros addons (flecha y escalas externas) y la fórmula de puntuación copiada.
  Cada función usa solo lo que da el juego.
- **Puntuación de equipo propia** (GearAdvisor): nivel de objeto × peso de la ranura × calidad, con el
  color de la calidad media de tu equipo. Sale en el tooltip de los objetos, al pasar el ratón por otros
  jugadores, en la hoja de personaje y con `/ga puntos`. Es una escala propia: los números cambian respecto
  a versiones anteriores.
- **Tooltips de Quest Radar nuevos**: en Classic, al pasar el ratón por un enemigo o un objeto de misión
  (cajas, carteles...) sale tu objetivo (*Lobo joven matado: 2/6*), y en grupo cómo van tus compañeros.
- **Menos trabajo en cada momento**: el minimapa ya no crea texto en cada fotograma para saber si te has
  movido y el HUD de Tempo solo recoloca sus filas cuando cambian.
- **Flecha**: si el juego sabe dónde está el siguiente paso de una misión en otra zona (Retail), la flecha
  y "Mostrar en el mapa" van allí.
- Tus opciones antiguas se limpian solas: las escalas que se habían copiado automáticamente de otro addon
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
| `/tempo` | Ventana única de Tempo Suite (abre o cierra) |
| `/tempo equipo · comparar · talentos · diario · historial · mazmorras · jefes · profesiones · macros` | Abre esa página |
| `/tempo opciones` · `/tempo ruta · sinergias · modulos · misiones · gearadvisor` | Opciones (con buscador) · esa sección |
| `/tempo datos [exportar·todo·borrar·on·off]` · `/tempo nota <texto>` | Datos para mejorar la suite · apuntar una nota con tu posición |
| `/tempo menu` · `/tempo hud` · `/tempo bloquear` | Menú rápido · mostrar/ocultar el HUD · fijar su posición |
| `/tempo stats` · `/tempo reiniciar` | Eficiencia de la sesión · ponerla a cero |
| `/tempo bolsas` · `/tempo aprender` | Predicción de bolsas · olvidar lo aprendido de tus combates |
| `/tempo modulos` · `/tempo version` · `/tempo debug` | Estado de los módulos · versiones · depuración y coste de eventos |
| `/tempo errores` · `/tempo errores borrar` | Fallos internos apuntados (sin ventana de error del juego) · vaciarlos |
| `/tempo rendimiento [s]` · `/tempo rendimiento parar` | Lo que gasta cada módulo (CPU y memoria) · acabar antes |
| `/tempo ga …` · `/tempo qr …` | Igual que `/ga …` y `/qr …` |
| `/ga …` | Todos los comandos de GearAdvisor (ver `docs/GearAdvisor_README.md`) |
| `/qr …` | Todos los comandos de Quest Radar (ver `docs/QuestRadar_LEEME.md`) |
| `/dg` · `/dg lista` · `/dg ruta` | Guía de mazmorras · lista (elige destino) · mapa de la ruta por dentro |
| `/dg sugerir [nivel]` · `/dg ir` | Mazmorras para tu nivel · elige la primera y abre su mapa |
| `/dg mini` · `/dg flecha` | Mini guía (jefe, consejo, peligro y hacia dónde queda) · mostrar u ocultar la flecha |
| `/dg minimapa` | Mostrar u ocultar el camino a seguir en el minimapa (donde el juego da tu posición) |
| `/dg entrada` · `/dg entrada borrar` | Guarda tu posición como entrada de la mazmorra elegida · la olvida |

Atajos de teclado (Opciones del juego > Atajos > AddOns): los de Quest Radar, los de la guía de
mazmorras y *Abrir Tempo Suite*, *Mostrar u ocultar el panel de Tempo*, *Comparar lo señalado*, *Wowhead*,
*Añadir una nota* y *Abrir los datos para mejorar*. El compartimento de addons del minimapa
(Retail) abre el menú de la suite.

## Arquitectura

```
TempoSuite/
  TempoSuite.toc, TempoSuite_<versión>.toc   TOC multi-interfaz y por versión (tools/build_toc.py)
  Bindings.xml                               Atajos de Quest Radar y de Tempo
  Core/TempoAPI.lua     Capa de compatibilidad multiversión (global TempoAPI)
  Core/Init.lua         Espacio de nombres, módulos, variables guardadas y migración
  Core/Locales.lua      Textos del núcleo y de Tempo (es/en)
  Core/Events.lua       Motor de eventos combinado + máquina de estados
  Core/Hub.lua          /tempo, compartimento, aviso de addons sueltos duplicados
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
  Tempo/                Bridge, Engine, Pull (MVP), Interleave (CTI), Bags, Rewards, Party, HUD, Options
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
- **Variables guardadas:** `TempoSuiteDB` (cuenta) y `TempoSuiteCharDB` (personaje), con una sección por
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

Carga cada TOC en orden, lanza el arranque y recorre: comandos `/tempo`, `/ga`, `/qr`; todas las ventanas
y pestañas; registro de misiones, ventana de misión y entrega; tooltips de objetos y de enemigos; cuatro
combates con regeneración; flecha y consejo de ruta; un enemigo de misión en una placa de nombre; bolsas
llenándose; mensajes de grupo; addons sueltos activos a la vez y migración de datos (también el borrado de
los datos de las guías). Mide el tiempo de carga y la memoria. Las 7 versiones y los 3
escenarios terminan sin errores. Además comprueba la paridad con la foto de antes de la 5.0
(`tools/sim/parity/<VERSIÓN>.txt`: comandos, atajos, páginas y opciones) y puede dibujar cada página a
imagen (`tools/sim/render.sh FOREVER <carpeta> [PÁGINAS]`). **No sustituye a probarlo en el juego.**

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

- **Tablas de botín de Classic y TBC** (`GearAdvisor/Data/Loot_*.lua`): GPL-2.0. Origen y texto de la
  licencia en `GearAdvisor/Data/LICENSE.txt`.
- **Entradas, rutas y jefes de las mazmorras** (`DungeonGuide/Data/Geo.lua`, generado con
  `tools/build_dungeon_geo.py` a partir de la base de datos del mundo de AzerothCore): GPL-2.0. Origen y
  texto de la licencia en `DungeonGuide/Data/LICENSE.txt`.
- **Plantas, rutas dibujadas, salas y encuentros de las mazmorras** (`DungeonGuide/Data/Maps.lua`, generado
  con `tools/build_dungeon_maps.lua`): MIT. Aviso de copyright y texto de la licencia en
  `DungeonGuide/Data/LICENSE.txt`. No incluye imágenes: las texturas se cargan del propio juego.
