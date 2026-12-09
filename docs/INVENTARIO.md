# Inventario de funciones de Allegro

Lista de lo que la suite hace. Sirve de control para la reconstrucción 5.0: nada de esta lista puede
desaparecer. Se puede cambiar de sitio, de aspecto o de nombre (con el alias antiguo funcionando), pero no
perderse.

La parte que se puede comprobar sola está en `tools/sim/parity.lua`. Ejecuta cada subcomando de `/allegro`,
`/ga`, `/qr` y `/dg` y cada atajo de teclado de `Bindings.xml`. Después compara las páginas de la ventana
única y las opciones guardadas con la foto tomada antes de reconstruir (`tools/sim/parity/<VERSIÓN>.txt`).
Si falta algo, `lua5.1 tools/sim/run.lua <VERSIÓN> full` falla y dice qué falta.

## Núcleo (`/allegro`)

- Ventana única con barra lateral. Páginas: Inicio, Equipo, Talentos, Comparar (con candidatos),
  Profesiones, Rotación y macros, Diario, Historial, Guía de mazmorras, Botín de jefes, Opciones y Datos
  para mejorar. Búsqueda en la barra lateral, escala, ventanas sueltas, posición guardada.
- Opciones (5.0): una página con todas las secciones (Metronome y HUD, Ruta y bolsas, Sinergias, Módulos,
  cada sección de Quest Radar, GearAdvisor, Guía de mazmorras) y buscador de opciones. Las claves de
  antes (TEMPO, ROUTE, SYNERGY, MODULES, QR_OPTIONS, GA_OPTIONS) llevan a su sección.
- Inicio: saludo y retrato, nota de equipo, mejoras, talentos, misiones, experiencia por hora.
- Botón único en el minimapa (arrastrable; clic abre la ventana, clic derecho abre el menú rápido) y la
  entrada en el compartimento de addons.
- Menú rápido, `/allegro menu`.
- Módulos activables y aviso cuando GearAdvisor o Quest Radar sueltos también están cargados (los
  desactiva y recarga). Migración de sus datos.
- Modo sencillo o avanzado; idioma (es/en).
- Registro de errores propio (sin la ventana de error del juego): `/allegro errores`, `/allegro errores borrar`.
- Medición de rendimiento: `/allegro rendimiento [s]`, `/allegro rendimiento parar`.
- Diagnóstico: `/allegro diag`. Depuración y coste de eventos: `/allegro debug`.
- Versiones: `/allegro version`. Aviso de versión nueva entre jugadores con la suite.
- Enlaces de Wowhead: `/allegro wowhead [nombre o enlace]` y el atajo sobre lo que señalas.
- Aviso cuando el juego bloquea una acción del addon.
- Atajos: abrir la suite, mostrar el HUD, comparar lo señalado, Wowhead de lo señalado, nota rápida,
  datos para mejorar.
- Datos para mejorar (nuevo en 5.0): página propia y `/allegro datos [exportar|todo|borrar|on|off]`. Apunta
  cambios de equipo (y si te pones algo que puntuamos peor), botín, misiones y la recompensa elegida frente
  a la recomendada, visitas a mazmorras (con jefes, muertes y salidas a reparar), subidas de nivel, medias
  de combate por nivel, líneas de objetos que no se saben leer, datos que faltan, errores y rendimiento.
  Notas con tu posición: `/allegro nota <texto>` o el atajo. Se copia como un bloque de texto para pegarlo
  en el chat; `tools/ingest.py` lo resume.

## Metronome

- HUD: estado (combate, listo, regenerando), barras de vida y maná con el umbral, eficiencia de la sesión.
  Arrastrable y bloqueable (`/allegro hud`, `/allegro bloquear`).
- Pull mínimo aprendido de tus combates, con perfiles Prudente, Normal, Atrevido y Auto. Sonido de "listo".
  `/allegro aprender` olvida lo aprendido.
- Viaje y combate intercalados: "Sal ya" o "Regenera N s más". Enemigos de misión en ruta y peligro.
- Predicción de bolsas y lista de qué vender: `/allegro bolsas`.
- Vendedor automático (gris y reparar) y aviso de durabilidad.
- Experiencia por hora y tiempo hasta el siguiente nivel.
- Estado del grupo: compañeros listos, su vida, su maná y cuánto les falta.
- Estadísticas de la sesión: `/allegro stats`, `/allegro reiniciar`.
- Subida (1.3): página Subida (`/allegro subida`), `/allegro falta`, `/allegro zonas [nivel]`,
  `/allegro grises [abandonar]`; experiencia y cuántos faltan en el tooltip de los enemigos; historial de
  niveles; resumen y próximos pasos al subir; captura y anuncio opcionales; avisos de misiones grises, arma
  baja y mascota descontenta.
- Comodidad (1.3): saltar charlas de una opción (vendedor, vuelo, instructor, banco), desmontar, botín rápido,
  rechazar duelos y aceptar invitaciones de amigos y hermandad.
- Opciones: Metronome, Ruta y bolsas, Sinergias, Subida y comodidad, Módulos (en la página Opciones). También en el panel de opciones
  del juego.

## GearAdvisor (`/ga`)

- Tarjeta en el tooltip de cada objeto: puntuación, mejora o empeora en %, motivo, otras especializaciones
  (con Mayús), gemas recomendadas y aviso de encantamiento.
- Flechas de mejora en bolsas, vendedor y botín. Flecha dorada para la mejor mejora de cada ranura.
- Ventana de equipo: nota (`/ga nota`), mejoras (`/ga equipo`), nivel de objeto (`/ga ilvl`), puntos
  (`/ga puntos`), plan por ranura (`/ga plan`).
- Comparar (`/ga comparar [enlace]`, Ctrl+Alt+clic, arrastrar objetos) y candidatos (`/ga candidato`,
  atajo de comparar lo señalado).
- Lista de deseos: `/ga deseo <enlace>`.
- Jefes y botín de mazmorras y bandas: `/ga jefes`. Calibración del diario: `/ga calibrar`.
- Talentos recomendados con su descripción por rango: `/ga talentos`, `/ga talentos chat`, `/ga talentos
  diag`, plan de subida o de banda.
- Rotación y macros hechas a partir de ella: `/ga macros`.
- Profesiones: `/ga profesiones`.
- Prioridad de estadísticas por especialización y nivel, con notas de las guías.
- Especialización, rol e idioma: `/ga spec <n>|auto`, `/ga rol tanque|dps|auto`, `/ga idioma es|en`.
- Pesos propios importados: `/ga importar <cadena>`. Restablecer: `/ga reset`.
- Panel de la casa de subastas con comparador.
- Aviso de botín que te mejora.
- Inspección de otros jugadores (puntuación de su equipo).
- Botón propio del minimapa (opcional).

## Quest Radar (`/qr`)

- Iconos sobre las placas de nombre de los enemigos de misión, y brillo en los objetos de misión
  (`/qr objetos misiones|todos|ninguno`, atajo).
- Iconos en el minimapa, avisos en pantalla (toasts) y anuncios al grupo.
- Rastreador propio (`/qr rastreador`, atajo) con las mejoras de equipo de las recompensas.
- Flecha hacia el objetivo (`/qr flecha` la quita).
- Diario y misiones por zona (`/qr diario`, atajo), historial de completadas, también las antiguas
  (`/qr historial`).
- Automatización: aceptar, entregar y elegir recompensa.
- Botón de objeto de misión con atajo.
- Tooltips de misión, progreso del grupo, versión (`/qr version`), prueba de avisos (`/qr test`).
- Opciones por secciones: placas, objetos, minimapa, avisos, anuncios, automatización, objeto,
  botón del minimapa, rastreador, flecha, tooltips, grupo. `/qr reset`.

## Dungeon Guide (`/dg`, Forever y Retail)

- Guía paso a paso de la mazmorra (`/dg`, `/dg sig`, `/dg ant`, `/dg reiniciar`, `/dg quitar`) y anuncio
  al grupo (`/dg decir`).
- Lista de mazmorras y sugerencias por nivel (`/dg lista`, `/dg sugerir [nivel]`, `/dg ir`).
- Flecha grande con panel (distancia, tiempo a pie, "Ahora/Luego" y avance del tramo; Mayús + rueda: tamaño)
  hasta la entrada y dentro de la mazmorra por el recorrido dibujado desde tu sala (`/dg flecha`).
- Camino a seguir en el minimapa: hasta la entrada y, dentro, si el juego da tu posición (`/dg minimapa`). Waypoint nativo
  (`/dg waypoint`). Entrada guardada a mano (`/dg entrada`, `/dg entrada borrar`).
- Ruta en el mapa del mundo (`/dg mapa`) y mapa de la ruta por dentro con plantas, salas y jefes
  (`/dg ruta`), con zoom (rueda, + y −, arrastrar, clic derecho: x1) y botón *Seguirme*.
- Mini guía: jefe que toca, consejo, peligro y hacia dónde queda (`/dg mini`).
- Avisos de peligro y sonido (`/dg avisos`, `/dg sonido`, `/dg peligro <texto>`), editor del mapa
  (`/dg editor`).
- Botín de la mazmorra y lista de deseos (`/dg botin`, `/dg deseos`).
- Página Guía de mazmorras de la ventana única con pestañas Guía (paso, táctica, peligro, lista de pasos,
  anterior/siguiente, anunciar, reiniciar), Mapa de ruta y Botín (objetos por jefe con probabilidad y
  mejora para ti; clic: lista de deseos). Lista con mejoras, pasos hechos y mejor tiempo.
- Compartir marcas (`/dg exportar`, `/dg importar`). Opciones (`/dg opciones`).
- Atajos: abrir, paso siguiente y anterior, anunciar, lista, botín, mapa, mini guía.

## Sinergias entre módulos

- Rastreador: misiones cuya recompensa te mejora (verde, %), lista de deseos (estrella), otras
  especializaciones (azul).
- Al entregar, marca "Mejora +N %" y elección automática. Aviso al aceptar una misión con mejora.
- Metronome usa la flecha de Quest Radar para el viaje y sus iconos para los enemigos en ruta; GearAdvisor
  decide qué es basura en la predicción de bolsas.
