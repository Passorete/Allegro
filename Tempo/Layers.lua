-- Allegro - Tempo/Layers.lua
-- Cambiador de capas (1.4.1; en la 1.5.0, el mismo recorrido que los cambiadores por invitación de
-- grupo). En WoW Forever, Classic Era y TBC Anniversary el mundo está partido en capas; te pasas a
-- otra uniéndote al grupo de un jugador que esté en ella: el juego te mueve a su capa y, al salir
-- del grupo, te quedas allí.
--  * Pedir: un clic en la barra (o /capa) pregunta a los jugadores con Allegro de tu zona (canal
--    oculto del addon) y, si nadie responde en unos segundos, a tu hermandad. Quien te oye y puede
--    ayudarte se ofrece; Allegro elige uno (mejor si tiene tus mismas preferencias de idioma y
--    región), te invita, Allegro acepta, mira si el juego te ha movido y sale del grupo. Si nadie
--    de Allegro responde, deja «inv layer» escrito en la caja del chat para el canal público
--    «layer» (lo envías tú con Intro: el juego no deja a los addons escribir ahí) y acepta la
--    invitación que llegue. En vuelo espera a que aterrices; si el juego te devuelve a tu capa al
--    salir del grupo, lo avisa y explica cómo quedarte.
--  * Ser anfitrión: invitas a quien te lo pide con Allegro, solo si vas solo, fuera de combate, de
--    colas y de mazmorras, en la misma zona y como mucho 5 veces cada 10 minutos; botín libre
--    mientras dura la visita; despides al que se queda o muere. Tras un cambio tuyo eres
--    anfitrión 4 minutos aunque lo tengas apagado. Opcional: también a quien pide capa en el
--    canal «layer».
--  * Forever no deja a los addons saber en qué capa estás (desde el 20 de noviembre de 2026):
--    Allegro avisa cuando el juego te mueve, lleva la cuenta de los ~10 cambios por zona y hora y
--    cuenta atrás el reinicio del mundo. En Classic Era y TBC lee la capa de los enemigos y deja
--    pedir una capa concreta.
--  * Panel (clic derecho en la barra o /capa panel): qué está pasando, quién te ha oído y quién te
--    invita, qué hacer si nadie responde y los botones de hermandad, canal layer y anfitrión.
-- Escrito desde cero para Allegro: no usa código ni el protocolo de otros addons de capas.
local _, TS = ...; local ns = TS.Tempo
local API = TS.API

local LY = {}
ns.Layers = LY

LY.PREFIX = "AllegroCapa"
LY.PROTO = "1"
LY.CHANNELS = { "AllegroCapas", "AllegroCapas2", "AllegroCapas3" }
LY.PUBLIC = "layer"
LY.ZONE_CAP, LY.HOUR = 10, 3600
LY.HOST_MAX, LY.HOST_WINDOW = 5, 600
LY.REFUSED_FOR = 900          -- tras una negativa del juego, la zona se da por llena ~15 min
LY.SKIP_FOR = 900             -- anfitrión que estaba en tu capa o en otra zona: no se repite en 15 min
LY.COMBAT_GAP = 6             -- Forever no cambia de capa en combate ni justo después
LY.LEAVE_AFTER = 3
LY.WAIT_INVITE, LY.SAME_AFTER, LY.GIVE_UP = 8, 3, 15
LY.ASK_EVERY, LY.ASK_TRIES, LY.PUBLIC_AFTER, LY.ASK_FOR = 10, 3, 6, 75
LY.GUEST_JOIN, LY.GUEST_STAY = 30, 40
LY.GUILD_AFTER = 3            -- la hermandad, al final: si nadie de tu zona responde en 3 s
LY.PICK_WAIT = 1              -- tras la primera oferta, 1 s por si llega una con tus preferencias
LY.FAVOR_FOR = 240            -- tras tu cambio eres anfitrión 4 min aunque lo tengas apagado
LY.BACK_WINDOW = 60           -- si el juego te devuelve a tu capa, pasa en el primer minuto
LY.LOG_MAX = 6
LY.COZY_FIRE = 7353           -- «Fuego acogedor» (hoguera): el anfitrión no se mueve de ahí
-- Otros addons que ya invitan y aceptan para cambiar de capa: con uno de ellos, Allegro no hace nada
LY.OTHERS = { "LayerSwap", "LayerAnarchy", "AutoLayer", "LayerETA", "LayerWeaver", "BuloLayerForever",
	"ForeverLayers", "ForeverLayerHop", "LayerHopForAutoLayer", "VoidLayer", "LayerHop", "ChangeLayer",
	"LayerMe", "LayerHelper", "LayerWalker", "AbattisLayerSwap", "Meshly" }
local SUPPORTED = { FOREVER = true, VANILLA = true, TBC = true }

local es, en = TS.LOCALES.es, TS.LOCALES.en
for k, v in pairs({
	LY_LAYER = "Capa %s", LY_HIDDEN = "Capa oculta", LY_UNKNOWN = "Capa ?", LY_NO_LAYERS = "Sin capas aquí",
	LY_ZONE_COUNT = "zona %d/%d",
	-- textos cortos de la barra (caben en ella) y, para el chat, la explicación entera
	LY_ST_ASKING = "Buscando anfitrión...", LY_ST_WAIT = "Te invita %s...", LY_ST_JOINED = "Con %s: esperando",
	LY_ST_MOVED = "¡Capa cambiada!", LY_ST_MOVED_CHAT = "Te has cambiado de capa gracias a %s.",
	LY_ST_SAME = "%s: tu misma capa", LY_ST_OTHERZONE = "%s: otra zona",
	LY_ST_REFUSED = "El juego no te movió",
	LY_ST_REFUSED_CHAT = "El juego no te ha movido: has llegado al límite de cambios de esta zona. Prueba en otra zona o en un rato.",
	LY_ST_NOBODY = "Nadie ha respondido", LY_ST_NOBODY_CHAT = "Nadie ha respondido. Prueba otra vez en un rato o en otra zona.",
	LY_ST_PUBLIC = "Pulsa Intro: canal layer",
	LY_ST_PUBLIC_CHAT = "Te he dejado «inv layer» escrito para el canal layer: pulsa Intro para enviarlo.",
	LY_ST_BUSYCHAT = "Vacía la caja del chat", LY_ST_STOPPED = "Búsqueda parada",
	LY_ST_HOSTING = "Invitando a %s", LY_ST_HELPED = "Has ayudado a %s",
	LY_NO_GROUP_S = "Sal del grupo", LY_NO_INSTANCE_S = "Sin capas aquí", LY_NO_COMBAT_S = "Espera: combate",
	LY_NO_DEAD_S = "Resucita primero", LY_NO_TAXI_S = "Espera a aterrizar", LY_NO_ZONE_S = "Zona desconocida",
	LY_CAPPED_S = "Zona llena: ~%d min", LY_OFF_S = "Apagado",
	LY_NO_GROUP = "Sal del grupo primero: el cambio funciona uniéndote al grupo de otro jugador.",
	LY_NO_INSTANCE = "Dentro de mazmorras, bandas y campos de batalla no hay capas.",
	LY_NO_COMBAT = "Espera unos segundos fuera de combate.", LY_NO_DEAD = "Resucita primero.",
	LY_NO_TAXI = "Espera a aterrizar.", LY_NO_ZONE = "No sé en qué zona estás.",
	LY_CAPPED = "El juego ya te ha movido mucho en esta zona en la última hora: otro cambio solo traería al anfitrión a tu capa. Prueba en otra zona o espera ~%d min.",
	LY_REFRESH = "Reinicio en %s",
	LY_CONFLICT = "Tienes %s: el cambiador de capas de Allegro se queda apagado para no pelearse por las mismas invitaciones.",
	LY_UNSUPPORTED = "Tu versión del juego no tiene capas: el cambiador funciona en WoW Forever, Classic Era y TBC Anniversary.",
	LY_OFF = "El cambiador de capas está apagado (Opciones > Capas).",
	LY_HOST_ON = "Anfitrión activado: invitas a quien te lo pida con Allegro para cambiarle de capa.",
	LY_HOST_OFF = "Anfitrión desactivado.",
	LY_TT_TITLE = "Cambiador de capas",
	LY_TT_CLICK = "Clic: cambiar de capa (otra vez: parar)", LY_TT_RIGHT = "Clic derecho: panel (hermandad, anfitrión...)",
	LY_TT_DRAG = "Mayús + arrastrar: mover la barra",
	LY_TT_HOST = "Anfitrión: %s", LY_YES = "sí", LY_NO = "no",
	LY_TT_FOREVER = "WoW Forever no deja a los addons ver en qué capa estás: Allegro te avisa cuando el juego te mueve.",
	LY_TT_ZONE = "Cambios en esta zona en la última hora: %d de unos %d", LY_TT_FREE = "Se libera uno en ~%d min",
	LY_TT_SEEN = "Capas vistas en esta zona: %s",
	LY_HELP = "|cffE9B520/capa|r: cambiar de capa · |cffE9B520/capa parar|r · |cffE9B520/capa hermandad|r: pedir solo a tu hermandad · |cffE9B520/capa canal|r: pedir en el canal layer · |cffE9B520/capa B|r: pedir la capa B (Classic) · |cffE9B520/capa panel|r · |cffE9B520/capa anfitrion|r: pausar o seguir · |cffE9B520/capa despedir|r: echar a tu invitado · |cffE9B520/capa barra|r · |cffE9B520/capa estado|r · |cffE9B520/capa opciones|r",
	SH_LAYERS = "Capas", TAB_LAYERS = "Capas",
	SH_LAYERS_DESC = "Cambia de capa con un clic pidiendo invitación a otros jugadores, y ayuda a los demás siendo anfitrión.",
	OPT_LAYERS = "Cambiador de capas",
	OPT_LAYERS_NOTE = "Pulsa la barra (o /capa): Allegro pide invitación a los jugadores con Allegro de tu zona y luego a tu hermandad, la acepta, el juego te mueve y sale del grupo. Clic derecho en la barra: panel.",
	OPT_LY_ON = "Activar el cambiador de capas", OPT_LY_BAR = "Mostrar la barra de capas",
	OPT_LY_HOST = "Ser anfitrión",
	OPT_LY_HOST_D = "Invitas a quien te lo pida con Allegro: si vas solo, sin combate, colas ni mazmorras; hasta 5 cada 10 min.",
	OPT_LY_LEAVE = "Salir del grupo del anfitrión al cambiar", OPT_LY_LEAVE_D = "La capa nueva se queda al salir del grupo.",
	OPT_LY_PUBLIC = "Si nadie de Allegro responde, preparar «inv layer» para el canal layer",
	OPT_LY_PUBLICHOST = "Invitar también a quien pida capa en el canal layer",
	OPT_LY_PUBLICHOST_D = "Como hacen los anfitriones de AutoLayer. Allegro entra en el canal layer sin mostrarlo en el chat.",
	OPT_LY_SOUND = "Sonido al cambiar de capa",
}) do es[k] = v end
for k, v in pairs({
	LY_LAYER = "Layer %s", LY_HIDDEN = "Layer hidden", LY_UNKNOWN = "Layer ?", LY_NO_LAYERS = "No layers here",
	LY_ZONE_COUNT = "zone %d/%d",
	LY_ST_ASKING = "Looking for a host...", LY_ST_WAIT = "%s is inviting...", LY_ST_JOINED = "With %s: waiting",
	LY_ST_MOVED = "Layer changed!", LY_ST_MOVED_CHAT = "You changed layer thanks to %s.",
	LY_ST_SAME = "%s: same layer", LY_ST_OTHERZONE = "%s: other zone",
	LY_ST_REFUSED = "The game didn't move you",
	LY_ST_REFUSED_CHAT = "The game didn't move you: you've hit this zone's swap limit. Try another zone or later.",
	LY_ST_NOBODY = "Nobody answered", LY_ST_NOBODY_CHAT = "Nobody answered. Try again in a while or in another zone.",
	LY_ST_PUBLIC = "Press Enter: layer channel",
	LY_ST_PUBLIC_CHAT = "I typed «inv layer» for the layer channel: press Enter to send it.",
	LY_ST_BUSYCHAT = "Clear the chat box", LY_ST_STOPPED = "Search stopped",
	LY_ST_HOSTING = "Inviting %s", LY_ST_HELPED = "You helped %s",
	LY_NO_GROUP_S = "Leave your group", LY_NO_INSTANCE_S = "No layers here", LY_NO_COMBAT_S = "Wait: combat",
	LY_NO_DEAD_S = "Resurrect first", LY_NO_TAXI_S = "Wait until you land", LY_NO_ZONE_S = "Unknown zone",
	LY_CAPPED_S = "Zone full: ~%d min", LY_OFF_S = "Off",
	LY_NO_GROUP = "Leave your group first: a swap works by joining another player's group.",
	LY_NO_INSTANCE = "There are no layers in dungeons, raids or battlegrounds.",
	LY_NO_COMBAT = "Wait a few seconds out of combat.", LY_NO_DEAD = "Resurrect first.",
	LY_NO_TAXI = "Wait until you land.", LY_NO_ZONE = "I can't tell which zone you're in.",
	LY_CAPPED = "The game has moved you a lot in this zone in the last hour: another swap would only pull the host to your layer. Try another zone or wait ~%d min.",
	LY_REFRESH = "Refresh in %s",
	LY_CONFLICT = "You have %s: Allegro's layer swapper stays off so the two don't fight over the same invites.",
	LY_UNSUPPORTED = "Your game version has no layers: the swapper works in WoW Forever, Classic Era and TBC Anniversary.",
	LY_OFF = "The layer swapper is off (Options > Layers).",
	LY_HOST_ON = "Host on: you invite players who ask through Allegro so they change layer.",
	LY_HOST_OFF = "Host off.",
	LY_TT_TITLE = "Layer swapper",
	LY_TT_CLICK = "Click: change layer (again: stop)", LY_TT_RIGHT = "Right-click: panel (guild, host...)",
	LY_TT_DRAG = "Shift + drag: move the bar",
	LY_TT_HOST = "Host: %s", LY_YES = "yes", LY_NO = "no",
	LY_TT_FOREVER = "WoW Forever doesn't let add-ons see your layer: Allegro tells you when the game moves you.",
	LY_TT_ZONE = "Moves in this zone in the last hour: %d of about %d", LY_TT_FREE = "One frees up in ~%d min",
	LY_TT_SEEN = "Layers seen in this zone: %s",
	LY_HELP = "|cffE9B520/capa|r: change layer · |cffE9B520/capa stop|r · |cffE9B520/capa guild|r: ask only your guild · |cffE9B520/capa channel|r: ask in the layer channel · |cffE9B520/capa B|r: ask for layer B (Classic) · |cffE9B520/capa panel|r · |cffE9B520/capa host|r: pause or resume · |cffE9B520/capa kick|r: remove your guest · |cffE9B520/capa bar|r · |cffE9B520/capa status|r · |cffE9B520/capa options|r",
	SH_LAYERS = "Layers", TAB_LAYERS = "Layers",
	SH_LAYERS_DESC = "Change layer with one click by asking other players for an invite, and help others as a host.",
	OPT_LAYERS = "Layer swapper",
	OPT_LAYERS_NOTE = "Click the bar (or /capa): Allegro asks Allegro players in your zone and then your guild for an invite, accepts it, the game moves you and it leaves the group. Right-click the bar: panel.",
	OPT_LY_ON = "Turn on the layer swapper", OPT_LY_BAR = "Show the layer bar",
	OPT_LY_HOST = "Be a host",
	OPT_LY_HOST_D = "You invite players who ask through Allegro: solo, out of combat, queues and dungeons; up to 5 per 10 min.",
	OPT_LY_LEAVE = "Leave the host's group after the swap", OPT_LY_LEAVE_D = "The new layer stays when you leave the group.",
	OPT_LY_PUBLIC = "If no Allegro player answers, type «inv layer» for the layer channel",
	OPT_LY_PUBLICHOST = "Also invite players asking for a layer in the layer channel",
	OPT_LY_PUBLICHOST_D = "Like AutoLayer hosts do. Allegro joins the layer channel without showing it in chat.",
	OPT_LY_SOUND = "Sound when your layer changes",
}) do en[k] = v end

-- 1.5.0: recorrido por invitación de grupo, panel y anfitrión como los demás cambiadores
for k, v in pairs({
	LY_ST_FLIGHT = "En vuelo: pido al aterrizar",
	LY_ST_FLIGHT_CHAT = "Vas en vuelo: pediré la invitación en cuanto aterrices.",
	LY_ST_GUILD = "Preguntando a la hermandad", LY_ST_WANT = "Buscando la capa %s...",
	LY_ST_BACK = "Te devolvió a tu capa",
	LY_ST_BACK_CHAT = "El juego te ha devuelto a tu capa al salir del grupo. Suele pasar cuando el anfitrión tiene otras preferencias de idioma o región de juego. Para quedarte en la capa nueva, quédate en su grupo: botón «Quedarme en el grupo» del panel (clic derecho en la barra).",
	LY_ST_KICKED = "Has despedido a %s", LY_NO_GUEST = "No tienes ningún invitado de Allegro.",
	LY_NO_WANT_S = "Capa %s desconocida",
	LY_NO_WANT = "No conozco la capa %s de esta zona: Allegro apunta las capas en las que has estado.",
	LY_NO_WANT_HIDDEN = "Aquí no se puede pedir una capa concreta: el juego no deja a los addons ver las capas.",
	LY_NO_GUILD = "No estás en ninguna hermandad.", LY_NO_GUILD_S = "Sin hermandad",
	LY_HOST_PAUSED = "Anfitrión en pausa hasta que cierres sesión (para apagarlo siempre: Opciones > Capas).",
	LY_HOST_RESUMED = "Anfitrión activado otra vez.",
	LY_FAVOR = "Eres anfitrión 4 minutos para devolver el favor.",
	LY_STAY_ON = "Te quedarás en el grupo del anfitrión después de cambiar (sales tú cuando quieras).",
	LY_HOST_STATE_PAUSE = "en pausa", LY_HOST_STATE_FAVOR = "sí, %d min más",
	LY_P_SWAP = "Cambiar de capa", LY_P_STOP = "Parar", LY_P_GUILD = "Pedir a la hermandad",
	LY_P_PUBLIC = "Canal layer", LY_P_HOST_ON = "Anfitrión: sí", LY_P_HOST_OFF = "Anfitrión: no",
	LY_P_HOST_PAUSE = "Anfitrión: en pausa", LY_P_HOST_FAVOR = "Anfitrión: %d min", LY_P_KICK = "Despedir invitado",
	LY_P_OPTIONS = "Opciones", LY_P_STAY = "Quedarme en el grupo", LY_P_LAYERS = "Pedir una capa:",
	LY_P_LAST = "Última búsqueda",
	LY_P_IDLE = "Al pulsar «Cambiar de capa», Allegro pide invitación a los jugadores con Allegro de tu zona y luego a tu hermandad. Acepta la invitación, el juego te mueve a la capa del anfitrión y sales del grupo.",
	LY_P_NOBODY = "Si nadie responde: pide en el canal layer (Allegro deja el texto y tú pulsas Intro), pide a tu hermandad o prueba en otra zona.",
	LY_LOG_ASKED = "Preguntas a los jugadores con Allegro de tu zona.", LY_LOG_GUILD = "Preguntas a tu hermandad.",
	LY_LOG_WANT = "Pides la capa %s.", LY_LOG_PUBLIC = "«inv layer» preparado para el canal layer.",
	LY_LOG_HEARD = "Te han oído: %s", LY_LOG_CHOSE = "Eliges a %s: te invita.", LY_LOG_INVITE = "%s te invita: aceptada.",
	LY_LOG_JOINED = "Estás en el grupo de %s.", LY_LOG_MOVED = "El juego te ha movido a la capa de %s.",
	LY_LOG_SAME = "%s está en tu misma capa: buscas otro.", LY_LOG_OTHERZONE = "%s está en otra zona: buscas otro.",
	LY_LOG_LEFT = "Has salido del grupo.", LY_LOG_REFUSED = "El juego no te ha movido (zona llena).",
	LY_LOG_NOBODY = "Nadie ha respondido.", LY_LOG_BACK = "El juego te ha devuelto a tu capa.",
	LY_LOG_STOPPED = "Has parado la búsqueda.", LY_LOG_FLIGHT = "En vuelo: esperas a aterrizar.",
	LY_LOG_COMBAT = "Combate: el juego te moverá al terminar.", LY_LOG_LATE = "%s no te ha invitado: el siguiente.",
	OPT_LY_GUILDLAST = "Preguntar a la hermandad al final",
	OPT_LY_GUILDLAST_D = "Primero a los jugadores con Allegro de tu zona y, si nadie responde en 3 segundos, a tu hermandad.",
	OPT_LY_NEAR = "No invitar a quien tienes al lado", OPT_LY_NEAR_D = "Si lo ves, ya está en tu capa: invitarle no le cambia.",
	OPT_LY_ELITE = "Pausar el anfitrión con un élite, raro, jefe o jugador enemigo en el objetivo",
	OPT_LY_ELITE_D = "Si el que pide ya ha gastado los cambios de su zona, el juego te lleva a su capa y perderías ese objetivo.",
	OPT_LY_RESET = "Restablecer", LY_RESET_DONE = "Opciones de capas restablecidas.",
}) do es[k] = v end
for k, v in pairs({
	LY_ST_FLIGHT = "In flight: asking on landing",
	LY_ST_FLIGHT_CHAT = "You're on a flight: I'll ask for an invite as soon as you land.",
	LY_ST_GUILD = "Asking your guild", LY_ST_WANT = "Looking for layer %s...",
	LY_ST_BACK = "Moved back to your layer",
	LY_ST_BACK_CHAT = "The game moved you back to your layer when you left the group. This usually happens when the host has different preferred play language or region settings. To keep the new layer, stay in their group: «Stay in the group» button in the panel (right-click the bar).",
	LY_ST_KICKED = "You removed %s", LY_NO_GUEST = "You have no Allegro guest.",
	LY_NO_WANT_S = "Unknown layer %s",
	LY_NO_WANT = "I don't know layer %s in this zone: Allegro notes the layers you've been on.",
	LY_NO_WANT_HIDDEN = "You can't ask for a specific layer here: the game doesn't let add-ons see layers.",
	LY_NO_GUILD = "You're not in a guild.", LY_NO_GUILD_S = "No guild",
	LY_HOST_PAUSED = "Host paused until you log out (to turn it off for good: Options > Layers).",
	LY_HOST_RESUMED = "Host on again.",
	LY_FAVOR = "You host for 4 minutes to return the favour.",
	LY_STAY_ON = "You'll stay in the host's group after the swap (leave whenever you like).",
	LY_HOST_STATE_PAUSE = "paused", LY_HOST_STATE_FAVOR = "yes, %d more min",
	LY_P_SWAP = "Change layer", LY_P_STOP = "Stop", LY_P_GUILD = "Ask your guild",
	LY_P_PUBLIC = "Layer channel", LY_P_HOST_ON = "Host: yes", LY_P_HOST_OFF = "Host: no",
	LY_P_HOST_PAUSE = "Host: paused", LY_P_HOST_FAVOR = "Host: %d min", LY_P_KICK = "Remove guest",
	LY_P_OPTIONS = "Options", LY_P_STAY = "Stay in the group", LY_P_LAYERS = "Ask for a layer:",
	LY_P_LAST = "Last search",
	LY_P_IDLE = "When you press «Change layer», Allegro asks Allegro players in your zone and then your guild for an invite. It accepts the invite, the game moves you to the host's layer and you leave the group.",
	LY_P_NOBODY = "If nobody answers: ask in the layer channel (Allegro types it and you press Enter), ask your guild or try another zone.",
	LY_LOG_ASKED = "You ask Allegro players in your zone.", LY_LOG_GUILD = "You ask your guild.",
	LY_LOG_WANT = "You ask for layer %s.", LY_LOG_PUBLIC = "«inv layer» typed for the layer channel.",
	LY_LOG_HEARD = "Heard you: %s", LY_LOG_CHOSE = "You pick %s: they invite you.", LY_LOG_INVITE = "%s invites you: accepted.",
	LY_LOG_JOINED = "You're in %s's group.", LY_LOG_MOVED = "The game moved you to %s's layer.",
	LY_LOG_SAME = "%s is on your layer: trying another.", LY_LOG_OTHERZONE = "%s is in another zone: trying another.",
	LY_LOG_LEFT = "You left the group.", LY_LOG_REFUSED = "The game didn't move you (zone full).",
	LY_LOG_NOBODY = "Nobody answered.", LY_LOG_BACK = "The game moved you back to your layer.",
	LY_LOG_STOPPED = "You stopped the search.", LY_LOG_FLIGHT = "In flight: waiting until you land.",
	LY_LOG_COMBAT = "Combat: the game moves you when it ends.", LY_LOG_LATE = "%s didn't invite you: next one.",
	OPT_LY_GUILDLAST = "Ask your guild last",
	OPT_LY_GUILDLAST_D = "First Allegro players in your zone and, if nobody answers within 3 seconds, your guild.",
	OPT_LY_NEAR = "Don't invite players standing next to you", OPT_LY_NEAR_D = "If you can see them, they're already on your layer: an invite won't move them.",
	OPT_LY_ELITE = "Pause hosting while targeting an elite, rare, boss or enemy player",
	OPT_LY_ELITE_D = "If the asker has used up their zone's swaps, the game takes you to their layer and you'd lose that target.",
	OPT_LY_RESET = "Reset", LY_RESET_DONE = "Layer options reset.",
}) do en[k] = v end

local function Cfg() return ns.db.layers end
local function L() return TS.L end
local function Now() return API.Now() end
local function Clock() return (_G.time and _G.time()) or math.floor(Now()) end
local function Str(v) v = API.Clean(v) return type(v) == "string" and v or nil end
local function Short(name) name = Str(name) return name and (name:match("^([^%-]+)") or name) or nil end
local function Key(name) local s = Short(name) return s and s:lower() or nil end
local function Me() return Key(API.Call(_G.UnitName, "player")) end

---------------------------------------------------------------------------
-- Estado
---------------------------------------------------------------------------
LY.ask = nil         -- búsqueda en marcha (quien pide)
LY.guest = nil       -- invitado al que estás cambiando de capa (anfitrión)
LY.offersMade = {}   -- clave -> { name, nonce, zone, at } ofertas que has hecho como anfitrión
LY.hostTimes = {}    -- momentos de tus invitaciones (límite de 5 cada 10 min)
LY.skip = {}         -- clave -> hasta cuándo no se usa ese anfitrión
LY.hidden = {}       -- canales que Allegro oculta del chat
LY.letters = {}      -- zona -> { [id de capa] = letra, n } (Classic Era y TBC)
LY.status = nil      -- { text, until }
LY.refreshAt = nil   -- reinicio del mundo anunciado
LY.lastCombat = -100
LY.channel = nil     -- nombre del canal oculto de Allegro en el que estás
LY.hostPaused = nil  -- anfitrión en pausa hasta cerrar sesión (panel o /capa anfitrion)
LY.favorUntil = nil  -- anfitrión tras tu propio cambio aunque esté apagado
LY.watch = nil       -- tras salir del grupo: ¿te devuelve el juego a tu capa?
LY.back = nil        -- el juego te devolvió a tu capa: aviso del panel
LY.log = {}          -- lo que pasó en la última búsqueda (panel)
LY.lastZoneAt = -100

function LY.Supported() return SUPPORTED[API.FLAVOR] == true end
-- Forever oculta la capa a los addons; Classic Era y TBC la dejan leer de los enemigos
function LY.CanSeeLayers() return API.FLAVOR == "VANILLA" or API.FLAVOR == "TBC" end
function LY.Active() return LY.Supported() and ns.db ~= nil and Cfg().enabled and not LY.conflict end
function LY.Favor()
	local left = LY.favorUntil and LY.favorUntil - Now()
	return left and left > 0 and left or nil
end
function LY.Hosting()
	if not LY.Active() then return false end
	if Cfg().host == true and not LY.hostPaused then return true end
	return LY.Favor() ~= nil
end

local function InGroup() return API.Clean(API.Call(_G.IsInGroup)) and true or false end
local function InInstance()
	local inside, kind = API.Call(_G.IsInInstance)
	inside, kind = API.Clean(inside), API.Clean(kind)
	return inside == true or (kind ~= nil and kind ~= "none")
end
local function Dead() return API.Clean(API.Call(_G.UnitIsDeadOrGhost, "player")) and true or false end
local function OnTaxi() return API.Clean(API.Call(_G.UnitOnTaxi, "player")) and true or false end
local function InGuild() return API.Clean(API.Call(_G.IsInGuild)) and true or false end

local function Queued()
	local get = _G.GetBattlefieldStatus
	if not get then return false end
	local n = tonumber(API.Clean(API.Call(_G.GetMaxBattlefieldID))) or _G.MAX_BATTLEFIELD_QUEUES or 3
	for i = 1, n do
		local st = API.Clean(API.Call(get, i))
		if st == "queued" or st == "confirm" or st == "active" then return true end
	end
	-- buscador de grupos: un grupo nuevo te sacaría de la cola o de la lista
	local LFG = _G.C_LFGList
	if LFG and LFG.HasActiveEntryInfo and API.Clean(API.Call(LFG.HasActiveEntryInfo)) then return true end
	if _G.GetLFGMode then
		for i = 1, 4 do
			local mode = API.Clean(API.Call(_G.GetLFGMode, i))
			if mode == "queued" or mode == "proposal" or mode == "rolecheck" then return true end
		end
	end
	return false
end
LY.Queued = Queued

-- El anfitrión no se arriesga a que el juego le lleve a otra capa con algo importante delante
local IMPORTANT = { elite = true, rare = true, rareelite = true, worldboss = true }
local function TargetBusy()
	if not API.Clean(API.Call(_G.UnitExists, "target")) or API.Clean(API.Call(_G.UnitIsDead, "target")) then return false end
	if IMPORTANT[API.Clean(API.Call(_G.UnitClassification, "target")) or ""] then return true end
	return API.Clean(API.Call(_G.UnitIsPlayer, "target")) and API.Clean(API.Call(_G.UnitCanAttack, "player", "target")) and true or false
end
LY.TargetBusy = TargetBusy

-- Junto a una hoguera: si el juego te lleva a otra capa, la hoguera se queda en la de antes
local function Cozy()
	local UA = _G.C_UnitAuras
	if UA and UA.GetPlayerAuraBySpellID then return API.Clean(API.Call(UA.GetPlayerAuraBySpellID, LY.COZY_FIRE)) ~= nil end
	return false
end

-- ¿Lo tienes a la vista? Entonces ya está en tu capa
local function Near(name)
	local want = Key(name)
	if not want then return false end
	for _, u in ipairs({ "target", "mouseover", "focus" }) do
		if API.Clean(API.Call(_G.UnitIsPlayer, u)) and Key(API.Call(_G.UnitName, u)) == want then return true end
	end
	local NP = _G.C_NamePlate
	local plates = NP and NP.GetNamePlates and API.Call(NP.GetNamePlates)
	if type(plates) == "table" then
		for _, plate in ipairs(plates) do
			local u = plate and plate.namePlateUnitToken
			if u and API.Clean(API.Call(_G.UnitIsPlayer, u)) and Key(API.Call(_G.UnitName, u)) == want then return true end
		end
	end
	return false
end
LY.Near = Near

-- Preferencias de idioma y región de juego de la cuenta («idioma.región»): fuera de un grupo, el
-- juego coloca a cada uno según ellas; con un anfitrión de otras preferencias, al salir del grupo
-- te puede devolver a tu capa
local prefAsked
local function Pref()
	local AS = _G.C_AccountServices
	if not (AS and AS.GetPreferredPlaySettings) then return nil end
	local loaded, lang, region = API.Call(AS.GetPreferredPlaySettings)
	loaded, lang, region = API.Clean(loaded), API.Clean(lang), API.Clean(region)
	if loaded and type(lang) == "number" and type(region) == "number" then
		return string.format("%d.%d", lang, region)
	end
	if not prefAsked and AS.RequestPreferredPlaySettings then
		prefAsked = true
		API.Call(AS.RequestPreferredPlaySettings)
	end
	return nil
end
LY.Pref = Pref

local function IsGuildMate(name)
	if not (InGuild() and _G.GetNumGuildMembers and _G.GetGuildRosterInfo) then return false end
	local want = Key(name)
	for i = 1, tonumber(API.Clean(API.Call(_G.GetNumGuildMembers))) or 0 do
		if Key(API.Call(_G.GetGuildRosterInfo, i)) == want then return true end
	end
	return false
end

---------------------------------------------------------------------------
-- Zona (mapa de tipo zona; los barrios y cuevas suben a su zona)
---------------------------------------------------------------------------
local function ZoneOf(map)
	local M = _G.C_Map
	local ZONE = (_G.Enum and _G.Enum.UIMapType and _G.Enum.UIMapType.Zone) or 3
	if not (M and M.GetMapInfo) then return map end
	local id = map
	for _ = 1, 10 do
		local info = API.Call(M.GetMapInfo, id)
		if type(info) ~= "table" then return map end
		local t = API.Clean(info.mapType)
		if t == ZONE then return id end
		if type(t) ~= "number" or t < ZONE then return map end
		id = API.Clean(info.parentMapID)
		if type(id) ~= "number" then return map end
	end
	return map
end

function LY.Zone(unit)
	local M = _G.C_Map
	local map = M and M.GetBestMapForUnit and API.Clean(API.Call(M.GetBestMapForUnit, unit or "player"))
	if type(map) ~= "number" then return nil end
	return ZoneOf(map)
end

---------------------------------------------------------------------------
-- Límite del juego: ~10 cambios por zona en una hora (Forever); se guarda por personaje
---------------------------------------------------------------------------
local function Moves() ns.char.layerMoves = ns.char.layerMoves or {} return ns.char.layerMoves end
local function Refusals() ns.char.layerRefused = ns.char.layerRefused or {} return ns.char.layerRefused end

local function Prune()
	local now, list = Clock(), Moves()
	for i = #list, 1, -1 do
		if type(list[i]) ~= "table" or now - (list[i].t or 0) >= LY.HOUR then table.remove(list, i) end
	end
	local ref = Refusals()
	for z, t in pairs(ref) do if now - t >= LY.REFUSED_FOR then ref[z] = nil end end
end

-- cambios en la zona en la última hora y cuándo se libera uno (segundos)
function LY.ZoneMoves(zone)
	Prune()
	local now, n, oldest = Clock(), 0, nil
	for _, m in ipairs(Moves()) do
		if m.z == zone then
			n = n + 1
			if not oldest or m.t < oldest then oldest = m.t end
		end
	end
	return n, oldest and (oldest + LY.HOUR - now) or nil
end

-- ¿Está la zona llena? Devuelve los minutos que faltan o nil
function LY.Capped(zone)
	if API.FLAVOR ~= "FOREVER" or not zone then return nil end
	local n, free = LY.ZoneMoves(zone)
	local ref = Refusals()[zone]
	local wait
	if n >= LY.ZONE_CAP and free then wait = free end
	if ref then
		local r = ref + LY.REFUSED_FOR - Clock()
		if r > 0 and (not wait or r > wait) then wait = r end
	end
	if wait then return math.max(1, math.ceil(wait / 60)) end
	return nil
end

function LY.RecordMove(zone)
	if not zone then return end
	local list = Moves()
	list[#list + 1] = { z = zone, t = Clock() }
	while #list > 60 do table.remove(list, 1) end
	Refusals()[zone] = nil
end

---------------------------------------------------------------------------
-- Capa visible (Classic Era y TBC): sale del GUID de los enemigos de alrededor
-- Creature-0-<servidor>-<instancia>-<id de la zona en esta capa>-<PNJ>-<aparición>
---------------------------------------------------------------------------
LY.layer = nil       -- { zone, id, letter }
local pendingRead = {}

local function LetterFor(zone, id)
	local z = LY.letters[zone]
	if not z then z = { n = 0 } LY.letters[zone] = z end
	if not z[id] then
		z.n = z.n + 1
		z[id] = z.n <= 26 and string.char(64 + z.n) or tostring(z.n)
	end
	return z[id]
end

function LY.ReadGUID(guid)
	if not (LY.CanSeeLayers() and type(guid) == "string") or InInstance() then return end
	local kind, id = guid:match("^(%a+)%-0%-%d+%-%d+%-(%d+)%-%d+%-")
	if (kind ~= "Creature" and kind ~= "Vehicle") or not id then return end
	local zone = LY.Zone()
	if not zone then return end
	local cur = LY.layer
	if cur and cur.zone == zone and cur.id == id then
		pendingRead = {}
		return
	end
	-- dos lecturas que coinciden antes de dar la capa por buena (un enemigo de la capa de antes puede seguir a la vista)
	if pendingRead.zone ~= zone then pendingRead = { zone = zone } end
	pendingRead[id] = (pendingRead[id] or 0) + 1
	if cur and cur.zone == zone and pendingRead[id] < 2 then return end
	local before = cur and cur.zone == zone and cur.id
	LY.layer = { zone = zone, id = id, letter = LetterFor(zone, id) }
	pendingRead = { zone = zone }
	if before and LY.ask and (LY.ask.phase == "joined" or LY.ask.phase == "joining") then LY.ask.readMoved = true end
	LY.Refresh()
end

local function ReadUnit(_, unit)
	unit = Str(unit)
	if unit then LY.ReadGUID(Str(API.Call(_G.UnitGUID, unit))) end
end

function LY.LayerLabel()
	local T = L()
	if InInstance() then return T.LY_NO_LAYERS end
	if not LY.CanSeeLayers() then return T.LY_HIDDEN end
	local cur, zone = LY.layer, LY.Zone()
	if cur and cur.zone == zone then return string.format(T.LY_LAYER, cur.letter) end
	return T.LY_UNKNOWN
end

---------------------------------------------------------------------------
-- Mensajes del addon y canales
---------------------------------------------------------------------------
local function Send(msg, chatType, target)
	local send = API.SendAddonMessage
	if not send then return false end
	local CI = _G.C_ChatInfo
	if CI and CI.InChatMessagingLockdown and API.Clean(API.Call(CI.InChatMessagingLockdown)) then return false end
	local ok, res = pcall(send, LY.PREFIX, msg, chatType, target)
	if not ok or res == false then return false end
	if type(res) == "number" then return res == 0 end
	return true
end

local function ChannelId(name)
	local id = API.Clean(API.Call(_G.GetChannelName, name))
	if type(id) == "number" and id > 0 then return id end
	return nil
end
LY.ChannelId = ChannelId

local function HideChannel(name)
	for i = 1, (_G.NUM_CHAT_WINDOWS or 10) do
		local f = _G["ChatFrame" .. i]
		if f then
			if _G.ChatFrame_RemoveChannel then API.Call(_G.ChatFrame_RemoveChannel, f, name)
			elseif f.RemoveChannel then API.Call(f.RemoveChannel, f, name) end
		end
	end
end

local function JoinChannel(name, hide)
	if hide then LY.hidden[name:lower()] = true end
	if ChannelId(name) then
		if hide then HideChannel(name) end
		return true
	end
	local CI = _G.C_ChatInfo
	if CI and CI.GetNumActiveChannels then
		local used = tonumber(API.Clean(API.Call(CI.GetNumActiveChannels)))
		local K = _G.Constants and _G.Constants.ChatFrameConstants
		local cap = (K and K.MaxChatChannels) or 20
		if used and used >= cap - 2 then return false end -- deja sitio para los canales del jugador
	end
	local join = _G.JoinTemporaryChannel or _G.JoinChannelByName
	if not join then return false end
	return pcall(join, name)
end

-- Canal oculto de Allegro: el primero que no falle de la lista
local function JoinOwn(i)
	if not LY.Active() then return end
	i = i or 1
	local name = LY.CHANNELS[i]
	if not name then return end
	for _, other in ipairs(LY.CHANNELS) do
		if other ~= name and ChannelId(other) and LY.hidden[other:lower()] then
			LY.channel = other
			return
		end
	end
	if not JoinChannel(name, true) then return end
	API.After(6, function()
		if ChannelId(name) then
			LY.channel = name
			HideChannel(name)
		elseif LY.CHANNELS[i + 1] then
			JoinOwn(i + 1)
		end
	end)
end
LY.JoinOwn = JoinOwn

-- Oculta del chat los avisos y mensajes de los canales de Allegro (y del canal layer si lo abrió Allegro)
local function Filter(_, _, ...)
	local base = Str((select(9, ...)))
	return base ~= nil and LY.hidden[base:lower()] == true
end

---------------------------------------------------------------------------
-- Estado visible
---------------------------------------------------------------------------
local tick
local function Wake() if tick then tick:Show() end end

-- text: corto, para la barra · chat: explicación entera al chat (o nada)
function LY.SetStatus(text, seconds, chat)
	LY.status = { text = text, untilAt = Now() + (seconds or 8) }
	if chat then TS.Print("|cffE9B520" .. (L().SH_LAYERS) .. ":|r " .. chat) end
	Wake()
	LY.Refresh()
end

-- Lo que pasa en la búsqueda, para el panel (la última se queda hasta la siguiente).
-- key: línea que se actualiza en su sitio (p. ej. quién te ha oído)
function LY.Log(text, key)
	local log = LY.log
	if key then
		for _, e in ipairs(log) do
			if e.key == key then
				e.text = text
				LY.RefreshPanel()
				return
			end
		end
	end
	log[#log + 1] = { text = text, key = key }
	while #log > LY.LOG_MAX do table.remove(log, 1) end
	LY.RefreshPanel()
end

local function Clock2(s)
	s = math.max(0, math.floor(s + 0.5))
	return string.format("%d:%02d", math.floor(s / 60), s % 60)
end

-- Texto corto de la barra
function LY.BarText()
	local T = L()
	if LY.conflict then return string.format("%s: %s", T.SH_LAYERS, LY.conflict) end
	local now = Now()
	if LY.status and (LY.ask or LY.status.untilAt > now) then return LY.status.text end
	if LY.refreshAt and LY.refreshAt > now then return string.format(T.LY_REFRESH, Clock2(LY.refreshAt - now)) end
	local parts = { LY.LayerLabel() }
	local zone = LY.Zone()
	if zone and API.FLAVOR == "FOREVER" and not InInstance() then
		parts[#parts + 1] = string.format(T.LY_ZONE_COUNT, (LY.ZoneMoves(zone)), LY.ZONE_CAP)
	end
	return table.concat(parts, " · ") -- el punto verde del icono dice si eres anfitrión
end

---------------------------------------------------------------------------
-- Pedir un cambio
---------------------------------------------------------------------------
-- true, zona · o false, texto corto (barra), explicación (chat), motivo
function LY.CanAsk()
	local T = L()
	if not LY.Supported() then return false, T.LY_OFF_S, T.LY_UNSUPPORTED, "off" end
	if LY.conflict then return false, LY.conflict, string.format(T.LY_CONFLICT, LY.conflict), "conflict" end
	if not Cfg().enabled then return false, T.LY_OFF_S, T.LY_OFF, "off" end
	if InGroup() then return false, T.LY_NO_GROUP_S, T.LY_NO_GROUP, "group" end
	if InInstance() then return false, T.LY_NO_INSTANCE_S, T.LY_NO_INSTANCE, "instance" end
	if API.InCombat() or Now() - LY.lastCombat < LY.COMBAT_GAP then return false, T.LY_NO_COMBAT_S, T.LY_NO_COMBAT, "combat" end
	if Dead() then return false, T.LY_NO_DEAD_S, T.LY_NO_DEAD, "dead" end
	if OnTaxi() then return false, T.LY_NO_TAXI_S, T.LY_NO_TAXI, "taxi" end
	local zone = LY.Zone()
	if not zone then return false, T.LY_NO_ZONE_S, T.LY_NO_ZONE, "zone" end
	local wait = LY.Capped(zone)
	if wait then return false, string.format(T.LY_CAPPED_S, wait), string.format(T.LY_CAPPED, wait), "capped" end
	return true, zone
end

local function LeaveGroup()
	local leave = (_G.C_PartyInfo and _G.C_PartyInfo.LeaveParty) or _G.LeaveParty
	if leave then pcall(leave) end
end

-- Q:<protocolo>:<zona>:<tu capa o 0>:<búsqueda>[:<capa pedida o 0>[:<preferencias>]]
local function AskMsg(a)
	local layer = (LY.layer and LY.layer.zone == a.zone and LY.layer.id) or "0"
	local parts = { "Q", LY.PROTO, a.zone, layer, a.nonce, a.want and a.want.id or "0" }
	if a.pref then parts[#parts + 1] = a.pref end
	return table.concat(parts, ":")
end

local function AskGuildNow(a)
	if not (InGuild() and Send(AskMsg(a), "GUILD")) then return false end
	if not a.guildAsked then LY.Log(L().LY_LOG_GUILD) end
	a.guildAsked = true
	return true
end

-- Primero los jugadores con Allegro de tu zona; la hermandad, al final (o a la vez, según la opción)
local function SendAsk(a)
	local sent = false
	if a.mode ~= "guild" and LY.channel then
		local id = ChannelId(LY.channel)
		if id and Send(AskMsg(a), "CHANNEL", id) then
			sent = true
			if not a.zoneAsked then LY.Log(L().LY_LOG_ASKED) end
			a.zoneAsked = true
		end
	end
	if a.mode == "guild" or a.guildAsked or not Cfg().guildLast or not sent then
		if AskGuildNow(a) then sent = true end
	end
	a.lastAsk, a.asked = Now(), (a.asked or 0) + 1
	return sent
end

local function StartAsk(a)
	local T = L()
	a.phase, a.started = "asking", Now()
	if a.want then
		LY.Log(string.format(T.LY_LOG_WANT, a.want.letter))
		LY.SetStatus(string.format(T.LY_ST_WANT, a.want.letter))
	else
		LY.SetStatus(a.mode == "guild" and T.LY_ST_GUILD or T.LY_ST_ASKING)
	end
	if a.mode == "public" then
		LY.PrefillPublic()
	elseif not SendAsk(a) and a.mode ~= "guild" and not a.want then
		LY.PrefillPublic()
	end
	Wake()
end

-- mode: nil (todo), "public" (solo el canal layer) o "guild" (solo la hermandad)
-- want: { id, letter } capa concreta (Classic Era y TBC)
function LY.Ask(mode, want)
	if mode == true then mode = "public" end
	local T = L()
	local ok, zoneOrWhy, why, code = LY.CanAsk()
	if not ok and code ~= "taxi" then
		LY.SetStatus(zoneOrWhy, 8, why)
		return false
	end
	if mode == "guild" and not InGuild() then
		LY.SetStatus(T.LY_NO_GUILD_S, 8, T.LY_NO_GUILD)
		return false
	end
	local a = { phase = "asking", zone = ok and zoneOrWhy or nil, started = Now(), nonce = tostring(math.random(100000, 999999)),
		offers = {}, offered = {}, heard = {}, mode = mode, want = want, pref = Pref() }
	LY.ask, LY.log, LY.lastEnd, LY.back, LY.watch = a, {}, nil, nil, nil
	if not ok then
		-- en vuelo: se pide al aterrizar
		a.phase = "flight"
		LY.Log(T.LY_LOG_FLIGHT)
		LY.SetStatus(T.LY_ST_FLIGHT, 8, T.LY_ST_FLIGHT_CHAT)
		Wake()
		return true
	end
	StartAsk(a)
	return true
end

-- Pedir solo a la hermandad (o sumarla a la búsqueda en marcha)
function LY.AskGuild()
	local T = L()
	if not InGuild() then
		LY.SetStatus(T.LY_NO_GUILD_S, 8, T.LY_NO_GUILD)
		return false
	end
	local a = LY.ask
	if a then
		if (a.phase == "asking" or a.phase == "waiting") and not a.want then AskGuildNow(a) end
		return true
	end
	return LY.Ask("guild")
end

-- Capa concreta por su letra (Classic Era y TBC): «/capa B»; un número es su letra (2 = B)
function LY.AskLayer(label)
	local T = L()
	label = tostring(label or ""):upper()
	local n = tonumber(label)
	if n and n >= 1 and n <= 26 then label = string.char(64 + n) end
	local zone = LY.Zone()
	local seen = zone and LY.letters[zone]
	local id
	if seen and LY.CanSeeLayers() then
		for k, v in pairs(seen) do
			if k ~= "n" and v == label then id = k end
		end
	end
	if not id then
		local why = LY.CanSeeLayers() and string.format(T.LY_NO_WANT, label) or T.LY_NO_WANT_HIDDEN
		LY.SetStatus(string.format(T.LY_NO_WANT_S, label), 8, why)
		return false
	end
	if LY.layer and LY.layer.zone == zone and LY.layer.id == id then
		LY.SetStatus(string.format(T.LY_LAYER, label), 8)
		return false
	end
	if LY.ask then LY.Stop() end
	return LY.Ask(nil, { id = id, letter = label })
end

-- logText: qué apuntar en el panel (por defecto, «has parado la búsqueda»)
function LY.Stop(text, chat, logText, why)
	local a = LY.ask
	if not a then return end
	local T = L()
	LY.ask = nil
	LY.lastEnd = why or "stopped"
	LY.Log(logText or T.LY_LOG_STOPPED)
	-- en el grupo del anfitrión solo por el cambio: se sale
	if (a.phase == "joining" or a.phase == "joined" or a.phase == "moved") and InGroup() then
		LeaveGroup()
		LY.Log(T.LY_LOG_LEFT)
	end
	LY.SetStatus(text or T.LY_ST_STOPPED, 8, chat)
end

function LY.Toggle()
	if LY.ask then LY.Stop() else LY.Ask() end
end

-- Deja «inv layer» escrito para el canal público layer: lo envía el jugador con Intro
local pendingPrefill
function LY.PrefillPublic()
	local a = LY.ask
	if not a then return false end
	a.prefilled = true
	local id = ChannelId(LY.PUBLIC)
	if not id then
		if pendingPrefill then return false end
		JoinChannel(LY.PUBLIC, true) -- lo abre Allegro: sin el ruido del canal en el chat
		pendingPrefill = true
		API.After(2, function()
			pendingPrefill = nil
			if LY.ask == a and ChannelId(LY.PUBLIC) then LY.PrefillPublic() end
		end)
		return false
	end
	local get = (_G.ChatFrameUtil and _G.ChatFrameUtil.GetActiveWindow) or _G.ChatEdit_GetActiveWindow
	local box = get and API.Call(get)
	local typed = box and box.GetText and Str(API.Call(box.GetText, box))
	if typed and typed ~= "" then
		LY.SetStatus(L().LY_ST_BUSYCHAT, 12)
		return false
	end
	local open = (_G.ChatFrameUtil and _G.ChatFrameUtil.OpenChat) or _G.ChatFrame_OpenChat
	if not open or not pcall(open, "/" .. id .. " inv layer", _G.DEFAULT_CHAT_FRAME) then return false end
	a.prefilledAt = Now()
	LY.Log(L().LY_LOG_PUBLIC)
	LY.SetStatus(L().LY_ST_PUBLIC, 20, L().LY_ST_PUBLIC_CHAT)
	return true
end

local function LeaderUnit()
	for i = 1, 4 do
		local u = "party" .. i
		if API.Clean(API.Call(_G.UnitIsGroupLeader, u)) then return u end
	end
	if API.Clean(API.Call(_G.UnitExists, "party1")) then return "party1" end
	return nil
end

local function SkipHost(name)
	local k = Key(name)
	if k then LY.skip[k] = Now() + LY.SKIP_FOR end
end

local function Skipped(name)
	local k = Key(name)
	local t = k and LY.skip[k]
	return t ~= nil and t > Now()
end

-- Fuera del grupo del anfitrión que no valía: se sigue buscando
local function Retry(a, text, logText)
	LeaveGroup()
	if logText then LY.Log(logText) end
	a.phase, a.host, a.hostKey, a.joinedAt, a.apartSeen, a.transfer, a.readMoved = "asking", nil, nil, nil, nil, nil, nil
	a.combatSeen = nil
	a.lastAsk = Now() - LY.ASK_EVERY + 2 -- vuelve a preguntar enseguida si no quedan ofertas
	LY.SetStatus(text)
end

local function Moved(a)
	local T = L()
	a.phase, a.movedAt = "moved", Now()
	LY.RecordMove(a.zone)
	LY.lastEnd = "moved"
	local who = Short(a.host) or "?"
	LY.Log(string.format(T.LY_LOG_MOVED, who))
	local chat = string.format(T.LY_ST_MOVED_CHAT, who)
	-- devuelves el favor: anfitrión unos minutos aunque lo tengas apagado
	if not (Cfg().host and not LY.hostPaused) then
		LY.favorUntil = Now() + LY.FAVOR_FOR
		chat = chat .. " " .. T.LY_FAVOR
	end
	LY.SetStatus(T.LY_ST_MOVED, 12, chat)
	if Cfg().sound and _G.PlaySound then
		local kit = _G.SOUNDKIT and _G.SOUNDKIT.READY_CHECK
		API.Call(_G.PlaySound, kit or 8960)
	end
	if not Cfg().autoLeave then LY.ask = nil end
end

local SHARDING
local function Apart(unit)
	if not _G.UnitPhaseReason then return nil end
	if SHARDING == nil then SHARDING = (_G.Enum and _G.Enum.PhaseReason and _G.Enum.PhaseReason.Sharding) or 1 end
	local r = API.Clean(API.Call(_G.UnitPhaseReason, unit))
	return r == SHARDING
end
LY.Apart = Apart

-- La mejor oferta: primero la de alguien con tus mismas preferencias de idioma y región
local function PickOffer(a, now)
	if #a.offers == 0 then return nil end
	local best
	if a.pref then
		for i, o in ipairs(a.offers) do
			if o.pref == a.pref then best = i break end
		end
	end
	a.pickAt = a.pickAt or (a.picked and now or now + LY.PICK_WAIT)
	if not best and now < a.pickAt then return nil end
	a.pickAt, a.picked = nil, true
	return table.remove(a.offers, best or 1)
end

local function StepAsk(a, now)
	local T = L()
	if a.phase == "flight" then
		if OnTaxi() then
			a.landedAt = nil
			return
		end
		a.landedAt = a.landedAt or now
		if now - a.landedAt < 2 then return end
		local ok, zoneOrWhy, why = LY.CanAsk()
		if not ok then
			LY.ask = nil
			LY.SetStatus(zoneOrWhy, 8, why)
			return
		end
		a.zone = zoneOrWhy
		return StartAsk(a)
	elseif a.phase == "asking" then
		if InGroup() then return end
		local o = PickOffer(a, now)
		if o then
			a.phase, a.host, a.hostKey, a.waitUntil = "waiting", o.name, Key(o.name), now + LY.WAIT_INVITE
			Send("Y:" .. a.nonce, "WHISPER", o.name)
			LY.Log(string.format(T.LY_LOG_CHOSE, Short(o.name) or "?"))
			LY.SetStatus(string.format(T.LY_ST_WAIT, Short(o.name) or "?"))
			return
		end
		if #a.offers > 0 then return end -- un segundo por si llega una oferta mejor
		if a.mode ~= "public" and now - (a.lastAsk or a.started) >= LY.ASK_EVERY and (a.asked or 0) < LY.ASK_TRIES then
			SendAsk(a)
		end
		-- la hermandad, al final: si nadie de tu zona ha respondido
		if not a.mode and not a.guildAsked and not a.want and Cfg().guildLast and now - a.started >= LY.GUILD_AFTER and #a.heard == 0 then
			if AskGuildNow(a) then LY.SetStatus(T.LY_ST_GUILD) end
		end
		if not a.prefilled and not a.want and a.mode ~= "guild" and Cfg().public and now - a.started >= LY.PUBLIC_AFTER then
			LY.PrefillPublic()
		end
		if now - a.started >= LY.ASK_FOR then LY.Stop(T.LY_ST_NOBODY, T.LY_ST_NOBODY_CHAT, T.LY_LOG_NOBODY, "nobody") end
	elseif a.phase == "waiting" then
		if now > a.waitUntil then
			a.phase = "asking"
			LY.Log(string.format(T.LY_LOG_LATE, Short(a.host) or "?"))
			a.host, a.hostKey = nil, nil
			LY.SetStatus(T.LY_ST_ASKING)
		end
	elseif a.phase == "joining" then
		if InGroup() then
			a.phase, a.joinedAt = "joined", now
			LY.Log(string.format(T.LY_LOG_JOINED, Short(a.host) or "?"))
			LY.SetStatus(string.format(T.LY_ST_JOINED, Short(a.host) or "?"))
		elseif now - a.joinAt > 10 then
			a.phase = "asking"
		end
	elseif a.phase == "joined" then
		if not InGroup() then
			if a.transfer or a.readMoved then return Moved(a) end
			a.phase = "asking"
			return
		end
		if a.transfer or a.readMoved then return Moved(a) end
		local unit = LeaderUnit()
		local t = now - a.joinedAt
		if not unit then
			if t > 5 then Retry(a, T.LY_ST_ASKING) end
			return
		end
		local hz = LY.Zone(unit)
		if hz and a.zone and hz ~= a.zone then
			SkipHost(a.host)
			return Retry(a, string.format(T.LY_ST_OTHERZONE, Short(a.host) or "?"), string.format(T.LY_LOG_OTHERZONE, Short(a.host) or "?"))
		end
		local apart = Apart(unit)
		if apart == nil then
			-- cliente sin UnitPhaseReason: el cambio llega en unos segundos
			if t >= 5 then return Moved(a) end
			return
		end
		if apart then
			a.apartSeen = true
			-- en combate el juego no te mueve: se espera a que termine sin darlo por perdido
			if API.InCombat() or now - LY.lastCombat < LY.COMBAT_GAP then
				a.joinedAt = math.max(a.joinedAt, now - (LY.GIVE_UP - LY.COMBAT_GAP))
				if not a.combatSeen then
					a.combatSeen = true
					LY.Log(T.LY_LOG_COMBAT)
					LY.SetStatus(T.LY_NO_COMBAT_S)
				end
				return
			end
			if t >= LY.GIVE_UP then
				Refusals()[a.zone] = Clock()
				LY.Stop(T.LY_ST_REFUSED, T.LY_ST_REFUSED_CHAT, T.LY_LOG_REFUSED, "refused") -- sale del grupo
			end
			return
		end
		-- ya no está en otra capa: si antes lo estaba, el juego te ha movido; si nunca, estabais juntos
		if a.apartSeen then return Moved(a) end
		if t >= LY.SAME_AFTER then
			SkipHost(a.host)
			return Retry(a, string.format(T.LY_ST_SAME, Short(a.host) or "?"), string.format(T.LY_LOG_SAME, Short(a.host) or "?"))
		end
	elseif a.phase == "moved" then
		if now - a.movedAt >= LY.LEAVE_AFTER then
			if InGroup() then
				LeaveGroup()
				LY.Log(T.LY_LOG_LEFT)
			end
			LY.ask = nil
			-- el primer minuto fuera del grupo: ¿te devuelve el juego a tu capa?
			LY.watch = { host = a.host, untilAt = now + LY.BACK_WINDOW }
			LY.Refresh()
		end
	end
end

-- El juego te devolvió a tu capa al salir del grupo (preferencias de idioma o región distintas)
local function MovedBack(w)
	local T = L()
	LY.watch = nil
	LY.back = { host = w.host, at = Now() }
	LY.lastEnd = "back"
	SkipHost(w.host)
	LY.Log(T.LY_LOG_BACK)
	LY.SetStatus(T.LY_ST_BACK, 20, T.LY_ST_BACK_CHAT)
end

-- Quedarse en el grupo del anfitrión la próxima vez (no salir al cambiar)
function LY.StayInGroup()
	Cfg().autoLeave = false
	LY.back = nil
	TS:Send("TEMPO_CONFIG", "layers", "autoLeave", false)
	TS.Print("|cffE9B520" .. L().SH_LAYERS .. ":|r " .. L().LY_STAY_ON)
	LY.Refresh()
end

---------------------------------------------------------------------------
-- Ser anfitrión
---------------------------------------------------------------------------
-- want: capa pedida (Classic Era y TBC; "0" = cualquiera)
function LY.CanHost(zone, layer, public, want)
	local cfg = Cfg()
	if not LY.Hosting() then return false, "off" end
	if public and not cfg.publicHost then return false, "off" end
	if LY.ask or LY.guest then return false, "busy" end
	if InGroup() or InInstance() or API.InCombat() or Dead() or Queued() then return false, "busy" end
	local now = Now()
	if now - LY.lastCombat < LY.COMBAT_GAP then return false, "busy" end
	if LY.refreshAt and LY.refreshAt - now < 30 then return false, "refresh" end
	if cfg.pauseElite and TargetBusy() then return false, "target" end
	if Cozy() then return false, "campfire" end
	local here = LY.Zone()
	if zone and here ~= zone then return false, "zone" end
	local mine = LY.layer and LY.layer.zone == here and LY.layer.id or nil
	if layer and layer ~= "0" and mine == layer then return false, "same" end
	if want and want ~= "0" and want ~= mine then return false, "want" end
	for i = #LY.hostTimes, 1, -1 do
		if now - LY.hostTimes[i] >= LY.HOST_WINDOW then table.remove(LY.hostTimes, i) end
	end
	if #LY.hostTimes >= LY.HOST_MAX then return false, "limit" end
	return true
end

function LY.Invite(name)
	local invite = (_G.C_PartyInfo and _G.C_PartyInfo.InviteUnit) or _G.InviteUnit
	if not invite or not pcall(invite, name) then return false end
	local now = Now()
	LY.guest = { name = name, key = Key(name), invitedAt = now }
	LY.hostTimes[#LY.hostTimes + 1] = now
	LY.SetStatus(string.format(L().LY_ST_HOSTING, Short(name) or "?"), 10)
	return true
end

local function GuestUnit(g)
	for i = 1, 4 do
		local u = "party" .. i
		if Key(API.Call(_G.UnitName, u)) == g.key then return u end
	end
	return nil
end

local function GuestInGroup(g)
	local short = Short(g.name)
	if short and API.Clean(API.Call(_G.UnitInParty, short)) then return true end
	return GuestUnit(g) ~= nil
end

-- Mientras dura la visita, lo que mates es tuyo
local function FreeForAll()
	if not API.Clean(API.Call(_G.UnitIsGroupLeader, "player")) then return end
	if _G.GetLootMethod and API.Clean(API.Call(_G.GetLootMethod)) == "freeforall" then return end
	if _G.SetLootMethod then API.Call(_G.SetLootMethod, "freeforall") end
end

local function Uninvite(g)
	local kick = (_G.C_PartyInfo and _G.C_PartyInfo.UninviteUnit) or _G.UninviteUnit
	if kick then pcall(kick, Short(g.name)) end
end

-- Despedir al invitado de Allegro (/capa despedir o el botón del panel)
function LY.Kick()
	local g = LY.guest
	if not g then
		TS.Print("|cffE9B520" .. L().SH_LAYERS .. ":|r " .. L().LY_NO_GUEST)
		return false
	end
	LY.guest = nil
	if InGroup() and GuestInGroup(g) then Uninvite(g) end
	LY.SetStatus(string.format(L().LY_ST_KICKED, Short(g.name) or "?"), 8)
	return true
end

local function StepGuest(g, now)
	if not g.joinedAt then
		if InGroup() and GuestInGroup(g) then
			g.joinedAt = now
			FreeForAll()
		elseif now - g.invitedAt > LY.GUEST_JOIN then
			LY.guest = nil
		end
		return
	end
	if not GuestInGroup(g) then
		LY.guest = nil
		LY.SetStatus(string.format(L().LY_ST_HELPED, Short(g.name) or "?"), 8)
		return
	end
	-- un invitado muerto o fantasma no se cambia de capa: fuera
	local u = GuestUnit(g)
	local dead = u and API.Clean(API.Call(_G.UnitIsDeadOrGhost, u))
	if dead or now - g.joinedAt > LY.GUEST_STAY then
		Uninvite(g)
		LY.guest = nil
	end
end

---------------------------------------------------------------------------
-- Mensajes recibidos
--   Q:<protocolo>:<zona>:<capa o 0>:<búsqueda>[:<capa pedida o 0>[:<preferencias>]]
--                                                pide (canal oculto o hermandad)
--   O:<búsqueda>:<zona>[:<preferencias>]          el anfitrión se ofrece (susurro)
--   Y:<búsqueda>                                 «invítame» (susurro al elegido)
---------------------------------------------------------------------------
local function HeardLine(a)
	local names, n = {}, #a.heard
	for i = 1, math.min(n, 5) do names[i] = a.heard[i] end
	local s = table.concat(names, ", ")
	if n > 5 then s = s .. string.format(" +%d", n - 5) end
	return string.format(L().LY_LOG_HEARD, s)
end

function LY.OnAddon(_, prefix, text, channel, sender)
	if Str(prefix) ~= LY.PREFIX then return end
	text, sender, channel = Str(text), Str(sender), Str(channel)
	if not (text and sender) or not LY.Active() then return end
	local key = Key(sender)
	if key == Me() then return end
	local now = Now()
	local kind, rest = text:match("^(%a):(.*)$")
	if kind == "Q" and (channel == "CHANNEL" or channel == "GUILD") then
		local proto, zone, layer, nonce, extra = rest:match("^(%d+):(%d+):(%w+):(%d+)(.*)$")
		local want = extra and extra:match("^:(%w+)") or "0"
		zone = tonumber(zone)
		if proto ~= LY.PROTO or not zone or not LY.CanHost(zone, layer, nil, want) then return end
		-- lo tienes a la vista: ya está en tu capa
		if Cfg().skipNear and Near(sender) then return end
		local made = LY.offersMade[key]
		if made and made.nonce == nonce and now - made.at < 20 then return end
		LY.offersMade[key] = { name = sender, nonce = nonce, zone = zone, at = now }
		local reply = "O:" .. nonce .. ":" .. zone
		local pref = Pref()
		if pref then reply = reply .. ":" .. pref end
		Send(reply, "WHISPER", sender)
	elseif kind == "O" and channel == "WHISPER" then
		local a = LY.ask
		local nonce, pref = rest:match("^(%d+)"), rest:match("^%d+:%d+:([%d%.]+)$")
		if not (a and nonce == a.nonce) or a.offered[key] or Skipped(sender) then return end
		a.offered[key] = true
		a.offers[#a.offers + 1] = { name = sender, at = now, pref = pref }
		a.heard[#a.heard + 1] = Short(sender) or "?"
		LY.Log(HeardLine(a), "heard")
		Wake()
	elseif kind == "Y" and channel == "WHISPER" then
		local made = LY.offersMade[key]
		if not (made and made.nonce == rest and now - made.at < 20) then return end
		LY.offersMade[key] = nil
		if LY.CanHost(made.zone, nil) then
			LY.Invite(sender)
			Wake()
		end
	end
end

-- ¿Pide capa en el canal layer? (sin números: con números pide una capa concreta de otros addons)
local BLOCKED = { "what layer", "which layer", "wts", "wtb", "lfm", "lfg", "guild", "raid", "enchant", "auto inv", "autoinv", "pst" }
function LY.IsPublicAsk(text)
	local s = Str(text)
	if not s then return false end
	s = s:lower()
	if s:find("%d") or not s:find("%f[%a]layers?%f[%A]") then return false end
	for _, b in ipairs(BLOCKED) do if s:find(b, 1, true) then return false end end
	return true
end

local function OnChannel(_, text, sender, _, _, _, _, _, _, base)
	base = Str(base)
	if not base or base:lower() ~= LY.PUBLIC then return end
	sender = Str(sender)
	local key = Key(sender)
	if not key then return end
	if key == Me() then
		local a = LY.ask
		if a and Str(text) and Str(text):lower():find("layer", 1, true) then a.publicAt = Now() end
		return
	end
	if LY.IsPublicAsk(text) and LY.CanHost(nil, nil, true) and not (Cfg().skipNear and Near(sender)) then
		LY.Invite(sender)
		Wake()
	end
end

local function OnInvite(_, name)
	local a = LY.ask
	name = Str(name)
	if not (a and name) or not LY.Active() then return end
	if a.phase ~= "asking" and a.phase ~= "waiting" then return end
	local key, now = Key(name), Now()
	local publicRecent = (a.publicAt and now - a.publicAt < 60) or (a.prefilledAt and now - a.prefilledAt < 90)
	local trusted = key == a.hostKey or a.offered[key]
	-- capa concreta: solo quien se ha ofrecido (está en esa capa)
	if not a.want and not trusted then trusted = publicRecent or IsGuildMate(name) end
	if not trusted or Skipped(name) then return end
	API.Call(_G.AcceptGroup)
	-- con el mando, cerrar la ventana del juego desde un addon bloquea acciones protegidas: la cierra el juego
	local pad = _G.C_GamePad and _G.C_GamePad.IsEnabled and API.Clean(API.Call(_G.C_GamePad.IsEnabled))
	if _G.StaticPopup_Hide and not pad then API.Call(_G.StaticPopup_Hide, "PARTY_INVITE") end
	a.phase, a.host, a.hostKey, a.joinAt = "joining", name, key, now
	LY.Log(string.format(L().LY_LOG_INVITE, Short(name) or "?"))
	Wake()
end

---------------------------------------------------------------------------
-- El juego te mueve de capa o anuncia un reinicio del mundo (Forever)
---------------------------------------------------------------------------
local function OnTransferSoon()
	local left = tonumber(API.Clean(API.Call(_G.GetEvictionTimeRemaining)))
	if left and left > 0 then
		LY.refreshAt = Now() + left
		Wake()
	end
end

local function OnTransferCancelled()
	LY.refreshAt = nil
	LY.Refresh()
end

local function OnTransfer()
	if LY.refreshAt then
		-- el reinicio del mundo: no cuenta para el límite de la zona
		LY.refreshAt = nil
		LY.Refresh()
		return
	end
	local a = LY.ask
	if a and (a.phase == "joined" or a.phase == "joining") then
		a.transfer = true
		Wake()
		return
	end
	-- recién salido del grupo del anfitrión: ¿te devuelve a tu capa? (se mira en unos segundos,
	-- por si solo has cruzado a otra zona)
	local w = LY.watch
	if not a and w and Now() < w.untilAt then
		w.transferAt = Now()
		Wake()
	end
end

---------------------------------------------------------------------------
-- Bucle (solo mientras hay algo en marcha)
---------------------------------------------------------------------------
local function StepWatch(w, now)
	if w.transferAt then
		if now - w.transferAt < 3 then return end
		if math.abs(LY.lastZoneAt - w.transferAt) <= 5 then
			w.transferAt = nil -- cruzaste a otra zona: no es una vuelta
		else
			return MovedBack(w)
		end
	end
	if now > w.untilAt then LY.watch = nil end
end

function LY.Step()
	local now = Now()
	if LY.ask then StepAsk(LY.ask, now) end
	if LY.guest then StepGuest(LY.guest, now) end
	if LY.watch then StepWatch(LY.watch, now) end
	for k, t in pairs(LY.skip) do if t <= now then LY.skip[k] = nil end end
	for k, o in pairs(LY.offersMade) do if now - o.at > 30 then LY.offersMade[k] = nil end end
	if LY.refreshAt and LY.refreshAt <= now then LY.refreshAt = nil end
	if LY.favorUntil and LY.favorUntil <= now then LY.favorUntil = nil end
	LY.Refresh()
	local busy = LY.ask or LY.guest or LY.watch or LY.refreshAt or LY.favorUntil or (LY.status and LY.status.untilAt > now)
	if not busy and tick then tick:Hide() end
end

---------------------------------------------------------------------------
-- Barra
---------------------------------------------------------------------------
local bar

-- Anfitrión: sí / no / en pausa / sí, unos minutos (devolviendo el favor)
function LY.HostState()
	local T = L()
	local favor = LY.Favor()
	if Cfg().host and not LY.hostPaused then return T.LY_YES, T.LY_P_HOST_ON end
	if favor then
		local m = math.max(1, math.ceil(favor / 60))
		return string.format(T.LY_HOST_STATE_FAVOR, m), string.format(T.LY_P_HOST_FAVOR, m)
	end
	if Cfg().host then return T.LY_HOST_STATE_PAUSE, T.LY_P_HOST_PAUSE end
	return T.LY_NO, T.LY_P_HOST_OFF
end

local function Tooltip(self)
	local T = L()
	local tip = _G.GameTooltip
	if not tip then return end
	tip:SetOwner(self, "ANCHOR_BOTTOM")
	tip:AddLine(T.LY_TT_TITLE, 0.91, 0.71, 0.13)
	if LY.conflict then
		tip:AddLine(string.format(T.LY_CONFLICT, LY.conflict), 1, 0.45, 0.4, true)
	else
		tip:AddLine(LY.BarText(), 1, 1, 1, true)
		if API.FLAVOR == "FOREVER" then tip:AddLine(T.LY_TT_FOREVER, 0.6, 0.62, 0.69, true) end
		local zone = LY.Zone()
		if zone and API.FLAVOR == "FOREVER" then
			local n, free = LY.ZoneMoves(zone)
			tip:AddLine(string.format(T.LY_TT_ZONE, n, LY.ZONE_CAP), 0.8, 0.8, 0.8, true)
			if n > 0 and free then tip:AddLine(string.format(T.LY_TT_FREE, math.max(1, math.ceil(free / 60))), 0.6, 0.62, 0.69) end
		end
		local seen = zone and LY.letters[zone]
		if seen and seen.n > 1 then
			local list = {}
			for id, letter in pairs(seen) do if id ~= "n" then list[#list + 1] = letter end end
			table.sort(list)
			tip:AddLine(string.format(T.LY_TT_SEEN, table.concat(list, ", ")), 0.6, 0.62, 0.69)
		end
		tip:AddLine(string.format(T.LY_TT_HOST, (LY.HostState())), 0.8, 0.8, 0.8)
		tip:AddLine(" ")
		tip:AddLine(T.LY_TT_CLICK, 0.6, 0.62, 0.69)
		tip:AddLine(T.LY_TT_RIGHT, 0.6, 0.62, 0.69)
		tip:AddLine(T.LY_TT_DRAG, 0.6, 0.62, 0.69)
	end
	tip:Show()
end

local function CreateBar()
	local cfg = Cfg()
	local Th = TS.Theme
	bar = CreateFrame("Button", "AllegroLayerBar", UIParent, "BackdropTemplate")
	bar:SetSize(200, 24)
	bar:SetMovable(true)
	bar:SetClampedToScreen(true)
	bar:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	bar:RegisterForDrag("LeftButton")
	if bar.SetBackdrop then
		bar:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
		bar:SetBackdropColor(0.047, 0.051, 0.067, 0.85)
		bar:SetBackdropBorderColor(0.173, 0.184, 0.227, 1)
	end
	bar.icon = bar:CreateTexture(nil, "ARTWORK")
	bar.icon:SetSize(18, 18)
	bar.icon:SetPoint("LEFT", 4, 0)
	bar.icon:SetTexture(TS.MEDIA .. "party")
	bar.dot = bar:CreateTexture(nil, "OVERLAY")
	bar.dot:SetSize(6, 6)
	bar.dot:SetPoint("BOTTOMRIGHT", bar.icon, "BOTTOMRIGHT", 2, -2)
	bar.dot:SetColorTexture(0.34, 0.88, 0.42, 1)
	if Th and Th.Font then
		bar.text = Th.Font(bar, 11, Th.C.text)
	else
		bar.text = bar:CreateFontString(nil, "OVERLAY")
		bar.text:SetFont(STANDARD_TEXT_FONT, 11, "")
	end
	bar.text:SetPoint("LEFT", bar.icon, "RIGHT", 6, 0)
	bar.text:SetPoint("RIGHT", -6, 0)
	bar.text:SetJustifyH("LEFT")
	bar.text:SetWordWrap(false)
	if Th and Th.Fit then Th.Fit(bar.text, 8) end
	local hl = bar:CreateTexture(nil, "HIGHLIGHT")
	hl:SetTexture("Interface\\Buttons\\WHITE8X8")
	hl:SetVertexColor(1, 1, 1, 0.06)
	hl:SetAllPoints()
	bar:SetScript("OnClick", function(_, button)
		if button == "RightButton" then LY.TogglePanel() else LY.Toggle() end
	end)
	bar:SetScript("OnDragStart", function(self)
		if IsShiftKeyDown() then self:StartMoving() end
	end)
	bar:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		local p, _, rp, x, y = self:GetPoint(1)
		Cfg().point = { p, rp, math.floor((x or 0) + 0.5), math.floor((y or 0) + 0.5) }
		LY.PlacePanel()
	end)
	bar:SetScript("OnEnter", Tooltip)
	bar:SetScript("OnLeave", function() if _G.GameTooltip then _G.GameTooltip:Hide() end end)
	local pt = cfg.point or {}
	bar:ClearAllPoints()
	bar:SetPoint(pt[1] or "TOPRIGHT", UIParent, pt[2] or "TOPRIGHT", pt[3] or -15, pt[4] or -210)
end
LY.CreateBar = function() if not bar then CreateBar() end return bar end

function LY.Refresh()
	LY.RefreshPanel()
	if not bar then return end
	local cfg = Cfg()
	local show = LY.Supported() and cfg.enabled and cfg.bar
	if not show then bar:Hide() return end
	bar:Show()
	bar.text:SetText(LY.BarText())
	if LY.conflict then
		bar.text:SetTextColor(1, 0.45, 0.4)
	elseif LY.ask then
		bar.text:SetTextColor(1, 0.86, 0.42)
	else
		bar.text:SetTextColor(0.95, 0.95, 0.97)
	end
	if LY.ask then bar.icon:SetVertexColor(1, 0.86, 0.42) else bar.icon:SetVertexColor(1, 1, 1) end
	if LY.Hosting() then bar.dot:Show() else bar.dot:Hide() end
	local tip = _G.GameTooltip
	if tip and tip.IsOwned and tip:IsOwned(bar) and tip:IsShown() then Tooltip(bar) end
end
LY.Bar = function() return bar end

---------------------------------------------------------------------------
-- Panel (clic derecho en la barra, /capa panel o su atajo): qué pasa, quién te ha oído y quién te
-- invita, qué hacer si nadie responde, y los botones de hermandad, canal layer y anfitrión
---------------------------------------------------------------------------
local panel
local PW, PAD, BW, BH, GAP = 300, 12, 134, 24, 8

-- Explicación del momento (varias líneas)
function LY.PanelDetail()
	local T = L()
	if not LY.Supported() then return T.LY_UNSUPPORTED end
	if LY.conflict then return string.format(T.LY_CONFLICT, LY.conflict) end
	if not Cfg().enabled then return T.LY_OFF end
	local a = LY.ask
	if a then
		if a.phase == "flight" then return T.LY_ST_FLIGHT_CHAT end
		if a.phase == "asking" or a.phase == "waiting" then return T.LY_P_NOBODY end
		return nil
	end
	if LY.back then return T.LY_ST_BACK_CHAT end
	if LY.lastEnd == "nobody" then return T.LY_P_NOBODY end
	if LY.lastEnd == "refused" then return T.LY_ST_REFUSED_CHAT end
	local lines = { T.LY_P_IDLE }
	local zone = LY.Zone()
	local wait = zone and LY.Capped(zone)
	if wait then lines[1] = string.format(T.LY_CAPPED, wait) end
	if zone and API.FLAVOR == "FOREVER" and not InInstance() then
		local n, free = LY.ZoneMoves(zone)
		local s = string.format(T.LY_TT_ZONE, n, LY.ZONE_CAP)
		if n > 0 and free then s = s .. ". " .. string.format(T.LY_TT_FREE, math.max(1, math.ceil(free / 60))) end
		lines[#lines + 1] = s
	end
	return table.concat(lines, "\n")
end

local function PanelText(size, color)
	local fs = TS.Kit.Text(panel, { size = size, color = color, wrap = true })
	fs:SetWidth(PW - 2 * PAD)
	return fs
end

local function PanelButton(text, onClick, kind, width)
	return TS.Kit.Button(panel, { text = text, kind = kind, width = width or BW, height = BH, size = "sm", onClick = onClick })
end

-- Debajo de la barra (o encima, si la barra está en la mitad de abajo de la pantalla)
function LY.PlacePanel()
	if not panel then return end
	panel:ClearAllPoints()
	if bar and bar:IsShown() then
		local below = true
		local top, h = bar:GetTop(), UIParent and UIParent:GetHeight()
		if top and h and h > 0 and top < h / 2 then below = false end
		if below then panel:SetPoint("TOPRIGHT", bar, "BOTTOMRIGHT", 0, -4)
		else panel:SetPoint("BOTTOMRIGHT", bar, "TOPRIGHT", 0, 4) end
	else
		panel:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -15, -240)
	end
end

local function CreatePanel()
	local K, C = TS.Kit, TS.Theme.C
	local T = L()
	panel = K.Box(UIParent, { name = "AllegroLayerPanel" })
	panel:SetSize(PW, 200)
	panel:SetFrameStrata("MEDIUM")
	panel:SetClampedToScreen(true)
	panel:EnableMouse(true)
	panel.title = K.Text(panel, { size = "md", color = C.accent2, text = T.LY_TT_TITLE, fit = 9 })
	panel.title:SetPoint("TOPLEFT", PAD, -10)
	panel.title:SetSize(PW - 2 * PAD - 30, 16)
	panel.close = K.Button(panel, { text = "X", kind = "ghost", width = 24, height = 20, onClick = function() panel:Hide() end })
	panel.close:SetPoint("TOPRIGHT", -6, -6)
	panel.status = PanelText("md", C.text)
	panel.detail = PanelText("sm", C.muted)
	panel.logTitle = K.Text(panel, { size = "sm", color = C.accent2, text = T.LY_P_LAST, fit = 8 })
	panel.logTitle:SetSize(PW - 2 * PAD, 14)
	panel.lines = {}
	for i = 1, LY.LOG_MAX do panel.lines[i] = PanelText("sm", C.text) end
	panel.layersLabel = K.Text(panel, { size = "sm", color = C.muted, text = T.LY_P_LAYERS, fit = 8 })
	panel.layersLabel:SetSize(PW - 2 * PAD, 14)
	panel.layerBtns = {}
	for i = 1, 8 do
		panel.layerBtns[i] = K.Button(panel, { text = "?", width = 28, height = 20, size = "sm",
			onClick = function(self) if self.letter then LY.AskLayer(self.letter) end end })
	end
	panel.stay = PanelButton(T.LY_P_STAY, function() LY.StayInGroup() end, "primary", PW - 2 * PAD)
	panel.swap = PanelButton(T.LY_P_SWAP, function() LY.Toggle() end, "primary")
	panel.guild = PanelButton(T.LY_P_GUILD, function() LY.AskGuild() end)
	panel.public = PanelButton(T.LY_P_PUBLIC, function() LY.Slash("canal") end)
	panel.host = PanelButton(T.LY_P_HOST_ON, function() LY.ToggleHost() end)
	panel.kick = PanelButton(T.LY_P_KICK, function() LY.Kick() end)
	panel.options = PanelButton(T.LY_P_OPTIONS, function() LY.Slash("opciones") end)
	if _G.UISpecialFrames then table.insert(_G.UISpecialFrames, "AllegroLayerPanel") end -- Esc lo cierra
	panel:SetScript("OnShow", function() LY.RefreshPanel() end)
	panel:Hide()
end

function LY.RefreshPanel()
	if not (panel and panel:IsShown()) then return end
	local T = L()
	local y = 34
	local function put(f, h, x)
		f:ClearAllPoints()
		f:SetPoint("TOPLEFT", panel, "TOPLEFT", x or PAD, -y)
		f:Show()
		if h then y = y + h end
	end
	-- alto de un texto de varias líneas: se mide con algo menos de ancho, por si la letra del
	-- jugador es más ancha (mejor una línea de aire que un texto encima de otro)
	local inner = PW - 2 * PAD
	local function text(fs, s, gap)
		if not s or s == "" then fs:Hide() return end
		fs:SetHeight(0)
		fs:SetWidth(math.floor(inner * 0.88))
		fs:SetText(s)
		local h = math.ceil((fs:GetStringHeight() or 12) * 1.1) + 2
		fs:SetWidth(inner)
		fs:SetHeight(h)
		put(fs, h + (gap or 4))
	end
	text(panel.status, LY.BarText(), 4)
	text(panel.detail, LY.PanelDetail(), 8)
	-- la última búsqueda: quién te ha oído, quién te invita, qué hizo el juego
	local log = LY.log
	if #log > 0 then
		put(panel.logTitle, 16)
		for i = 1, LY.LOG_MAX do
			if log[i] then text(panel.lines[i], "· " .. log[i].text, 2) else panel.lines[i]:Hide() end
		end
		y = y + 6
	else
		panel.logTitle:Hide()
		for i = 1, LY.LOG_MAX do panel.lines[i]:Hide() end
	end
	-- capas vistas en la zona (Classic Era y TBC): clic para pedir esa
	local zone = LY.Zone()
	local seen = LY.CanSeeLayers() and zone and LY.letters[zone]
	local letters = {}
	if seen and seen.n > 1 then
		for id, letter in pairs(seen) do if id ~= "n" then letters[#letters + 1] = letter end end
		table.sort(letters)
	end
	if #letters > 0 then
		put(panel.layersLabel, 18)
		local cur = LY.layer and LY.layer.zone == zone and LY.layer.letter
		for i, b in ipairs(panel.layerBtns) do
			local letter = letters[i]
			if letter then
				b.letter = letter
				b:SetLabel(letter)
				b:SetKind(letter == cur and "primary" or "secondary")
				b:SetDisabled(letter == cur or LY.ask ~= nil)
				put(b, nil, PAD + (i - 1) * 34)
			else
				b:Hide()
			end
		end
		y = y + 20 + GAP
	else
		panel.layersLabel:Hide()
		for _, b in ipairs(panel.layerBtns) do b:Hide() end
	end
	-- el juego te devolvió a tu capa: quedarte en el grupo la próxima vez
	if LY.back and Cfg().autoLeave then put(panel.stay, BH + GAP) else panel.stay:Hide() end
	-- botones
	panel.swap:SetLabel(LY.ask and T.LY_P_STOP or T.LY_P_SWAP)
	panel.swap:SetKind(LY.ask and "danger" or "primary")
	panel.swap:SetDisabled(not LY.Active())
	panel.guild:SetDisabled(not (LY.Active() and InGuild()) or (LY.ask ~= nil and (LY.ask.guildAsked or LY.ask.want ~= nil)))
	panel.public:SetDisabled(not LY.Active() or (LY.ask ~= nil and LY.ask.want ~= nil))
	local _, hostLabel = LY.HostState()
	panel.host:SetLabel(hostLabel)
	panel.host:SetKind(LY.Hosting() and "secondary" or "ghost")
	panel.host:SetDisabled(not LY.Active())
	panel.kick:SetDisabled(LY.guest == nil)
	put(panel.swap, nil)
	put(panel.guild, BH + 6, PAD + BW + GAP)
	put(panel.public, nil)
	put(panel.host, BH + 6, PAD + BW + GAP)
	put(panel.kick, nil)
	put(panel.options, BH, PAD + BW + GAP)
	panel:SetHeight(y + PAD)
end

function LY.Panel() return panel end

function LY.TogglePanel(show)
	if not LY.Supported() then
		TS.Print("|cffE9B520" .. L().SH_LAYERS .. ":|r " .. L().LY_UNSUPPORTED)
		return
	end
	if not panel then CreatePanel() end
	if show == nil then show = not panel:IsShown() end
	if show then
		LY.PlacePanel()
		panel:Show()
		LY.RefreshPanel()
	else
		panel:Hide()
	end
end

---------------------------------------------------------------------------
-- Opciones y comandos
---------------------------------------------------------------------------
function LY.SetHost(on)
	Cfg().host = on and true or false
	if on then LY.hostPaused = nil end
	TS.Print("|cffE9B520" .. L().SH_LAYERS .. ":|r " .. (on and L().LY_HOST_ON or L().LY_HOST_OFF))
	TS:Send("TEMPO_CONFIG", "layers", "host", Cfg().host)
	LY.Refresh()
end

-- Botón del panel y /capa anfitrion: pausa hasta cerrar sesión (la opción lo apaga para siempre)
function LY.ToggleHost()
	if not Cfg().host then return LY.SetHost(true) end
	LY.hostPaused = (not LY.hostPaused) or nil
	if LY.hostPaused then LY.favorUntil = nil end
	TS.Print("|cffE9B520" .. L().SH_LAYERS .. ":|r " .. (LY.hostPaused and L().LY_HOST_PAUSED or L().LY_HOST_RESUMED))
	LY.Refresh()
end

function LY.StatusLines()
	local T = L()
	local out = { LY.BarText() }
	if not LY.Supported() then return { T.LY_UNSUPPORTED } end
	if LY.conflict then out[#out + 1] = string.format(T.LY_CONFLICT, LY.conflict) end
	local zone = LY.Zone()
	if zone and API.FLAVOR == "FOREVER" then
		local n, free = LY.ZoneMoves(zone)
		out[#out + 1] = string.format(T.LY_TT_ZONE, n, LY.ZONE_CAP)
		if n > 0 and free then out[#out + 1] = string.format(T.LY_TT_FREE, math.max(1, math.ceil(free / 60))) end
	end
	out[#out + 1] = string.format(T.LY_TT_HOST, (LY.HostState()))
	for _, e in ipairs(LY.log) do out[#out + 1] = "· " .. e.text end
	return out
end

function LY.Slash(msg)
	local T = L()
	local raw = (msg or ""):gsub("^%s+", ""):gsub("%s+$", "")
	msg = string.lower(raw)
	if not LY.Supported() then
		TS.Print("|cffE9B520" .. T.SH_LAYERS .. ":|r " .. T.LY_UNSUPPORTED)
		return
	end
	if msg == "" or msg == "cambiar" or msg == "swap" then
		LY.Toggle()
	elseif msg == "parar" or msg == "stop" then
		LY.Stop()
	elseif msg == "hermandad" or msg == "guild" then
		LY.AskGuild()
	elseif msg == "canal" or msg == "channel" or msg == "layer" then
		if LY.ask then LY.PrefillPublic() else LY.Ask("public") end
	elseif msg == "anfitrion" or msg == "anfitrión" or msg == "host" then
		LY.ToggleHost()
	elseif msg == "despedir" or msg == "expulsar" or msg == "kick" then
		LY.Kick()
	elseif msg == "panel" then
		LY.TogglePanel()
	elseif msg == "barra" or msg == "bar" or msg == "mini" then
		Cfg().bar = not Cfg().bar
		if Cfg().bar then LY.CreateBar() end
		LY.Refresh()
	elseif msg == "estado" or msg == "status" then
		for _, line in ipairs(LY.StatusLines()) do TS.Print("|cffE9B520" .. T.SH_LAYERS .. ":|r " .. line) end
	elseif msg == "opciones" or msg == "options" or msg == "ajustes" then
		if TS.Shell and TS.Shell:Enabled() then TS.Shell:Open("LAYERS") else TS:OpenPanel("layers") end
	elseif msg:match("^%a$") or msg:match("^%d%d?$") then
		LY.AskLayer(raw)
	else
		TS.Print(T.LY_HELP)
	end
end

SLASH_ALLEGROCAPA1 = "/capa"
SlashCmdList["ALLEGROCAPA"] = function(msg) LY.Slash(msg) end

-- Opciones de capas como vienen (la posición de la barra se queda)
function LY.ResetOptions()
	local cfg, def = Cfg(), ns.DEFAULTS and ns.DEFAULTS.layers
	if not def then return end
	for k, v in pairs(def) do
		if k ~= "point" and cfg[k] ~= v then
			cfg[k] = v
			TS:Send("TEMPO_CONFIG", "layers", k, v)
		end
	end
	LY.hostPaused = nil
	TS.Print("|cffE9B520" .. L().SH_LAYERS .. ":|r " .. L().LY_RESET_DONE)
	LY.Refresh()
end

---------------------------------------------------------------------------
-- Arranque
---------------------------------------------------------------------------
local function FindConflict()
	for _, name in ipairs(LY.OTHERS) do
		if API.AddOnLoaded and API.AddOnLoaded(name) then return name end
	end
	return nil
end

local function OnConfig(section, key, value)
	if section ~= "layers" then return end
	if key == "enabled" and value then JoinOwn() end
	if key == "publicHost" and value and LY.Active() then JoinChannel(LY.PUBLIC, true) end
	if key == "bar" and value then LY.CreateBar() end
	if key == "host" and value then LY.hostPaused = nil end
	LY.Refresh()
end

function LY:OnLogin()
	if not LY.Supported() then return end
	LY.conflict = FindConflict()
	if LY.conflict and Cfg().enabled then
		API.After(10, function() TS.Print("|cffE9B520" .. L().SH_LAYERS .. ":|r " .. string.format(L().LY_CONFLICT, LY.conflict)) end)
	end
	tick = CreateFrame("Frame")
	tick:Hide()
	local acc = 0
	tick:SetScript("OnUpdate", function(_, elapsed)
		acc = acc + (elapsed or 0)
		if acc < 0.5 then return end
		acc = 0
		LY.Step()
	end)
	local E = TS.Events
	if API.RegisterAddonMessagePrefix then pcall(API.RegisterAddonMessagePrefix, LY.PREFIX) end
	E:Register("CHAT_MSG_ADDON", LY.OnAddon, "TEMPO")
	E:Register("PARTY_INVITE_REQUEST", OnInvite, "TEMPO")
	E:Register("CHAT_MSG_CHANNEL", OnChannel, "TEMPO")
	E:Register("GROUP_ROSTER_UPDATE", Wake, "TEMPO")
	E:Register("GROUP_JOINED", Wake, "TEMPO")
	E:Register("GROUP_LEFT", Wake, "TEMPO")
	E:Register("PLAYER_REGEN_ENABLED", function() LY.lastCombat = Now() end, "TEMPO")
	E:Register("PLAYER_REGEN_DISABLED", function() LY.lastCombat = Now() end, "TEMPO")
	E:Register("ZONE_CHANGED_NEW_AREA", function()
		pendingRead = {}
		LY.lastZoneAt = Now()
		LY.Refresh()
	end, "TEMPO")
	E:Register("PLAYER_ENTERING_WORLD", function() LY.lastZoneAt = Now() end, "TEMPO")
	E:Register("SHARD_TRANSFER_IMMINENT", OnTransferSoon, "TEMPO")
	E:Register("SHARD_TRANSFER_CANCELLED", OnTransferCancelled, "TEMPO")
	E:Register("SHARD_TRANSFER", OnTransfer, "TEMPO")
	if LY.CanSeeLayers() then
		E:Register("PLAYER_TARGET_CHANGED", function() ReadUnit(nil, "target") end, "TEMPO")
		E:Register("UPDATE_MOUSEOVER_UNIT", function() ReadUnit(nil, "mouseover") end, "TEMPO")
		E:Register("NAME_PLATE_UNIT_ADDED", ReadUnit, "TEMPO")
	end
	E:Register("CHAT_MSG_CHANNEL_NOTICE", function(_, kind, _, _, _, _, _, _, _, base)
		base = Str(base)
		if base and LY.hidden[base:lower()] and (Str(kind) == "YOU_JOINED" or Str(kind) == "YOU_CHANGED") then
			API.After(0, function() HideChannel(base) end)
		end
	end, "TEMPO")
	local add = (_G.ChatFrameUtil and _G.ChatFrameUtil.AddMessageEventFilter) or _G.ChatFrame_AddMessageEventFilter
	if add then
		pcall(add, "CHAT_MSG_CHANNEL", Filter)
		pcall(add, "CHAT_MSG_CHANNEL_NOTICE", Filter)
		pcall(add, "CHAT_MSG_CHANNEL_NOTICE_USER", Filter)
	end
	TS:Listen("TEMPO_CONFIG", OnConfig, "TEMPO")
	-- después de General y Comercio, para no quitarles su número
	API.After(10, function()
		JoinOwn()
		if Cfg().publicHost and LY.Active() then JoinChannel(LY.PUBLIC, true) end
	end)
	if Cfg().bar and Cfg().enabled then LY.CreateBar() end
	Pref() -- el juego tarda en tener las preferencias de idioma y región: se piden ya
	LY.Refresh()
end
