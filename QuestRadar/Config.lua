-- Quest Radar · ventana de opciones, botón del minimapa y entrada en el menú del juego
local _, TS = ...; local ns = TS.QR
local CF = ns:NewModule("Config")
local UI = ns.UI
local C = UI.C

local frame, pages, tabs = nil, {}, {}

local function G(path) return function() return ns:Get(path) end end
local function S(path) return function(v) ns:Set(path, v) end end

---------------------------------------------------------------------------
-- Páginas
---------------------------------------------------------------------------
local PAGES = {
    {
        key = "plates", title = "Enemigos", icon = "kill",
        intro = "Muestra un icono encima de cada enemigo que necesitas para tus misiones.",
        build = function(p)
            p:Add(UI.Toggle(p, "Iconos sobre enemigos", "Un icono encima de los enemigos de tus misiones.",
                G("plates.enabled"), S("plates.enabled")))
            p:Add(UI.Section(p, "Qué significa cada icono"), 8)
            p:Add(UI.Legend(p, { "kill", "loot", "interact", "talk" }))
            p:Add(UI.Note(p, "Matar: solo hay que derrotarlo.   Botín: suelta un objeto que necesitas.", ns.KindIcon("loot")))
            p:Add(UI.Section(p, "Aspecto"), 8)
            p:Add(UI.Segmented(p, "Posición", nil, {
                { value = "TOP", text = "Arriba" },
                { value = "LEFT", text = "Izquierda" },
                { value = "RIGHT", text = "Derecha" },
            }, G("plates.position"), S("plates.position")))
            p:Add(UI.Slider(p, "Tamaño", 16, 48, 1, G("plates.size"), S("plates.size"),
                function(v) return v .. " px" end))
            p:Add(UI.Toggle(p, "Mostrar cuántos faltan", "Un número junto al icono (ej. 5 lobos más).",
                G("plates.showCount"), S("plates.showCount")))
            p:Add(UI.Toggle(p, "Animación", "El icono flota y su brillo late. Apagado, se queda quieto.",
                G("plates.animate"), S("plates.animate")))
            p:Add(UI.Toggle(p, "Activar placas de enemigos", "Los iconos van en las placas de nombre. Esto las enciende por ti.",
                G("plates.autoEnemyPlates"), S("plates.autoEnemyPlates")))
            p:Add(UI.Slider(p, "Distancia de los iconos", 0, 60, 1, G("plates.distance"), S("plates.distance"),
                function(v) return v == 0 and "Máxima" or (v .. " m") end))
            p:Add(UI.Note(p, "A qué distancia salen los iconos de misión sobre los enemigos. El juego tiene un máximo (41 m en Classic, 60 m en Retail)."))
            p:Add(UI.Section(p, "Ventana de enemigos de la zona"), 8)
            p:Add(UI.Toggle(p, "Mostrar la ventana", "Lista con los enemigos de tus misiones en esta zona. Pulsa uno para buscarlo (como una macro /target).",
                G("hunt.enabled"), S("hunt.enabled")))
            p:Add(UI.Toggle(p, "Marcar con calavera", "Al encontrarlo se le pone la calavera encima.",
                G("hunt.mark"), S("hunt.mark")))
            p:Add(UI.Toggle(p, "Icono grande encima", "Un icono que late sobre el enemigo que buscas, para no perderlo.",
                G("hunt.highlight"), S("hunt.highlight")))
            p:Add(UI.Toggle(p, "Resaltar élites, raros y únicos", "Les pone el icono grande aunque no los hayas buscado.",
                G("hunt.highlightSpecial"), S("hunt.highlightSpecial")))
            p:Add(UI.Toggle(p, "Aviso al verlo", "Un aviso con sonido cuando aparece un enemigo que buscas.",
                G("hunt.alert"), S("hunt.alert")))
            p:Add(UI.Toggle(p, "Bloquear posición", nil, G("hunt.locked"), S("hunt.locked")))
            p:Add(UI.Note(p, "Atajo: en Opciones > Atajos de teclado > Addons puedes poner una tecla para el primer enemigo de la lista, o usar una macro con /click QuestRadarHuntButton1."))
        end,
    },
    {
        key = "objects", title = "Objetos", icon = "treasure",
        intro = "Cofres, cajas y objetos con los que puedes interactuar brillan al acercarte.",
        build = function(p)
            p:Add(UI.Segmented(p, "Brillo en objetos", "Elige qué objetos se iluminan.", {
                { value = "QUEST", text = "Solo misiones", icon = ns.KindIcon("quest") },
                { value = "ALL", text = "Todos", icon = ns.KindIcon("treasure") },
                { value = "NONE", text = "Ninguno" },
            }, G("objects.mode"), S("objects.mode")))
            p:Add(UI.Section(p, "Colores"), 8)
            p:Add(UI.Legend(p, { "quest", "treasure", "object" }))
            p:Add(UI.Section(p, "Opciones"), 8)
            p:Add(UI.Toggle(p, "Detección mejorada", "Detecta objetos a tu alrededor, no solo delante de ti.",
                G("objects.boost"), S("objects.boost")))
            p:Add(UI.Toggle(p, "Aviso en pantalla", "Un aviso y un sonido al encontrar un cofre, una caja u otro objeto.",
                G("objects.alert"), S("objects.alert")))
            p:Add(UI.Slider(p, "Distancia de detección", 5, 60, 1, G("objects.range"), S("objects.range"),
                function(v) return v .. " m" end))
            p:Add(UI.Note(p, "El juego tiene un máximo propio: si al subirlo no notas cambio, has llegado a ese límite."))
            p:Add(UI.Toggle(p, "Recordar en el minimapa", "El juego solo ilumina el objeto más cercano. Los que ya has visto se quedan marcados en el minimapa hasta que los recojas.",
                G("objects.remember"), S("objects.remember")))
            p:Add(UI.Toggle(p, "Haz de luz", "Una columna de luz para verlos desde lejos.",
                G("objects.beam"), S("objects.beam")))
            p:Add(UI.Toggle(p, "Sonido", "Suena al encontrar un objeto.",
                G("objects.sound"), S("objects.sound")))
            p:Add(UI.Slider(p, "Tamaño del brillo", 0.6, 1.6, 0.1, G("objects.scale"), S("objects.scale"),
                function(v) return math.floor(v * 100 + 0.5) .. "%" end))
            p:Add(UI.Note(p, "Consejo: asigna una tecla a \"Interactuar con el objetivo\" (Opciones > Atajos de teclado) para abrir el objeto que brilla sin apuntar con el ratón.", ns.MEDIA .. "logo"), 8)
        end,
    },
    {
        key = "minimap", title = "Minimapa", icon = "area",
        intro = "Marca en el minimapa dónde están tus objetivos y qué hay que hacer.",
        build = function(p)
            p:Add(UI.Toggle(p, "Mostrar en el minimapa", nil, G("minimap.enabled"), S("minimap.enabled")))
            p:Add(UI.Section(p, "Iconos"), 8)
            p:Add(UI.Legend(p, { "kill", "loot", "interact", "talk", "area", "turnin" }))
            p:Add(UI.Section(p, "Qué mostrar"), 8)
            p:Add(UI.Toggle(p, "Zonas de misión", "Zonas de color donde están los objetivos.",
                G("minimap.areas"), S("minimap.areas")))
            p:Add(UI.Toggle(p, "Forma real de la zona", "Usa la misma forma que marca el juego. Si no, un círculo.",
                G("minimap.realShapes"), S("minimap.realShapes")))
            p:Add(UI.Segmented(p, "Zonas en el mapa del mundo (M)", "Por defecto el mapa solo muestra los iconos. Aquí puedes añadir zonas de color.", {
                { value = "ALL", text = "Todas" },
                { value = "TRACKED", text = "Las que sigo" },
                { value = "NONE", text = "Solo iconos" },
            }, G("minimap.worldMapMode"), S("minimap.worldMapMode")))
            p:Add(UI.Toggle(p, "Iconos de objetivos", "Pasa el ratón por encima para ver qué falta. Clic para seguirla.",
                G("minimap.icons"), S("minimap.icons")))
            p:Add(UI.Toggle(p, "Misiones de mundo", nil, G("minimap.worldQuests"), S("minimap.worldQuests")))
            p:Add(UI.Toggle(p, "Iconos en el borde", "Si están lejos, se quedan en el borde señalando la dirección.",
                G("minimap.edge"), S("minimap.edge")))
            p:Add(UI.Section(p, "Tamaño"), 8)
            p:Add(UI.Slider(p, "Tamaño de los círculos", 25, 120, 5, G("minimap.areaSize"), S("minimap.areaSize"),
                function(v) return v .. " m" end))
            p:Add(UI.Slider(p, "Intensidad de las zonas", 0.2, 1, 0.05, G("minimap.areaAlpha"), S("minimap.areaAlpha"),
                function(v) return math.floor(v * 100 + 0.5) .. "%" end))
            p:Add(UI.Slider(p, "Tamaño de los iconos", 12, 30, 1, G("minimap.iconSize"), S("minimap.iconSize"),
                function(v) return v .. " px" end))
        end,
    },
    {
        key = "notes", title = "Mapa", iconPath = ns.MEDIA .. "i_zone",
        intro = "Como Questie: quién da misiones, dónde se entregan y dónde están tus objetivos.",
        build = function(p)
            p.dbNote = p:Add(UI.Note(p, "", ns.MEDIA .. "logo"))
            function p.dbNote:Refresh()
                local DB = ns.Database
                local msg
                if DB.status == "ok" then
                    msg = "|cff4dd973Base de datos de Questie conectada.|r Las notas salen en el mapa del mundo (M) y en el minimapa."
                elseif DB.status == "loading" then
                    msg = "Preparando la base de datos de Questie..."
                elseif DB.status == "old" then
                    msg = "|cffff7366La base de datos de Questie instalada no es compatible.|r Actualiza QuestieDB."
                else
                    msg = "Para estas notas hace falta el addon |cffE9B520QuestieDB|r (viene con Questie). " ..
                        "Puedes dejar Questie desactivado: Quest Radar solo usa su base de datos."
                end
                self.text:SetText(msg)
                self:SetHeight(math.max(20, self.text:GetStringHeight() + 8))
            end
            p:Add(UI.Toggle(p, "Notas de misiones", "Activa o desactiva todas las notas de la base de datos.",
                G("mapNotes.enabled"), S("mapNotes.enabled")))
            p:Add(UI.Section(p, "Dónde mostrarlas"), 8)
            p:Add(UI.Toggle(p, "En el mapa del mundo", nil, G("mapNotes.worldMap"), S("mapNotes.worldMap")))
            p:Add(UI.Toggle(p, "En el minimapa", nil, G("mapNotes.minimap"), S("mapNotes.minimap")))
            p:Add(UI.Section(p, "Qué mostrar"), 8)
            p:Add(UI.Toggle(p, "Misiones disponibles  |T" .. ns.MEDIA .. "quest:16|t", "Quién te puede dar una misión ahora mismo.",
                G("mapNotes.available"), S("mapNotes.available")))
            p:Add(UI.Toggle(p, "Dónde entregar  |T" .. ns.MEDIA .. "turnin:16|t", "A quién entregar las misiones terminadas.",
                G("mapNotes.turnin"), S("mapNotes.turnin")))
            p:Add(UI.Toggle(p, "Objetivos", "Dónde están los enemigos, objetos y lugares que te faltan.",
                G("mapNotes.objectives"), S("mapNotes.objectives")))
            p:Add(UI.Toggle(p, "Rutas de los PNJ", "Líneas con el camino que recorren los personajes que se mueven.",
                G("mapNotes.waypoints"), S("mapNotes.waypoints")))
            p:Add(UI.Toggle(p, "Misiones de nivel bajo  |T" .. ns.MEDIA .. "available_low:16|t", "Las grises, que ya casi no dan experiencia.",
                G("mapNotes.lowLevel"), S("mapNotes.lowLevel")))
            p:Add(UI.Toggle(p, "Misiones de eventos  |T" .. ns.MEDIA .. "event:16|t", "Fiestas de temporada. Actívalo solo cuando haya un evento.",
                G("mapNotes.events"), S("mapNotes.events")))
            p:Add(UI.Section(p, "Aspecto"), 8)
            p:Add(UI.Slider(p, "Tamaño en el mapa del mundo", 10, 28, 1, G("mapNotes.iconSize"), S("mapNotes.iconSize"),
                function(v) return v .. " px" end))
            p:Add(UI.Slider(p, "Máximo en el minimapa", 10, 80, 5, G("mapNotes.maxMinimap"), S("mapNotes.maxMinimap"),
                function(v) return v .. " iconos" end))
            p:Add(UI.Slider(p, "Al enfocar una misión, el resto", 0, 1, 0.05, G("mapNotes.fadeOthers"), S("mapNotes.fadeOthers"),
                function(v) return math.floor(v * 100 + 0.5) .. "% visible" end))
            p:Add(UI.Note(p, "Pasa el ratón por una nota para ver qué es (con Mayús, más datos como la experiencia). Haz clic para poner una flecha hasta allí."), 6)
        end,
    },
    {
        key = "tracker", title = "Rastreador", iconPath = ns.MEDIA .. "i_journey",
        intro = "Tu lista de misiones en pantalla, con todas las del registro.",
        build = function(p)
            p:Add(UI.Toggle(p, "Rastreador de Quest Radar", "Muestra tus misiones y su progreso en pantalla.",
                G("tracker.enabled"), S("tracker.enabled")))
            p:Add(UI.Segmented(p, "Qué misiones", nil, {
                { value = "ALL", text = "Todas" },
                { value = "TRACKED", text = "Solo las que sigo" },
            }, G("tracker.mode"), S("tracker.mode")))
            p:Add(UI.Toggle(p, "Seguir al aceptar", "Las misiones nuevas se siguen solas.",
                G("tracker.autoTrack"), S("tracker.autoTrack")))
            p:Add(UI.Toggle(p, "Ocultar el rastreador del juego", "Para no ver la lista dos veces.",
                G("tracker.hideBlizzard"), S("tracker.hideBlizzard")))
            p:Add(UI.Segmented(p, "Clic en una misión", "Clic derecho siempre abre el menú (enfocar, flecha, compartir...).", {
                { value = "LOG", text = "Abrir registro" },
                { value = "MAP", text = "Ver en el mapa" },
                { value = "ARROW", text = "Poner flecha" },
            }, G("tracker.leftClick"), S("tracker.leftClick")))
            p:Add(UI.Section(p, "Contenido"), 8)
            p:Add(UI.Toggle(p, "Nivel de la misión", "Ej: [12] Problemas en el bosque, con el color de dificultad.",
                G("tracker.levels"), S("tracker.levels")))
            p:Add(UI.Toggle(p, "Ocultar objetivos hechos", nil, G("tracker.hideDone"), S("tracker.hideDone")))
            p:Add(UI.Toggle(p, "Progreso del grupo", "Debajo de cada objetivo, cómo van tus compañeros (si usan Quest Radar).",
                G("tracker.party"), S("tracker.party")))
            p:Add(UI.Section(p, "Tamaño"), 8)
            p:Add(UI.Slider(p, "Ancho", 180, 400, 10, G("tracker.width"), S("tracker.width"), function(v) return v .. " px" end))
            p:Add(UI.Slider(p, "Alto máximo", 150, 800, 10, G("tracker.maxHeight"), S("tracker.maxHeight"), function(v) return v .. " px" end))
            p:Add(UI.Slider(p, "Escala", 0.7, 1.5, 0.05, G("tracker.scale"), S("tracker.scale"),
                function(v) return math.floor(v * 100 + 0.5) .. "%" end))
            p:Add(UI.Toggle(p, "Bloquear posición", "Muévelo arrastrando su título.", G("tracker.locked"), S("tracker.locked")))
            p:Add(UI.Section(p, "Flecha"), 8)
            p:Add(UI.Toggle(p, "Usar TomTom si está instalado", "Si no, Quest Radar usa su propia flecha.",
                G("arrow.useTomTom"), S("arrow.useTomTom")))
            p:Add(UI.Slider(p, "Tamaño de la flecha", 0.6, 1.6, 0.05, G("arrow.scale"), S("arrow.scale"),
                function(v) return math.floor(v * 100 + 0.5) .. "%" end))
            local row = CreateFrame("Frame", nil, p)
            row:SetHeight(40)
            local b1 = UI.Button(row, "Mi diario", 120, function() ns:OpenJourney("journey") end, true)
            b1:SetPoint("LEFT", 10, 0)
            local b2 = UI.Button(row, "Misiones por zona", 150, function() ns:OpenJourney("zone") end)
            b2:SetPoint("LEFT", b1, "RIGHT", 10, 0)
            local b3 = UI.Button(row, "Buscar", 90, function() ns:OpenJourney("search") end)
            b3:SetPoint("LEFT", b2, "RIGHT", 10, 0)
            p:Add(row, 10)
        end,
    },
    {
        key = "toasts", title = "Avisos", icon = "quest",
        intro = "Notificaciones claras cuando avanzas o terminas una misión.",
        build = function(p)
            p:Add(UI.Toggle(p, "Progreso de objetivos", "Ej: Lobos 5/8, con barra de progreso.",
                G("toasts.progress"), S("toasts.progress")))
            p:Add(UI.Toggle(p, "Misión lista", "Aviso y sonido cuando ya puedes entregarla.",
                G("toasts.ready"), S("toasts.ready")))
            p:Add(UI.Toggle(p, "Nueva misión", "Al aceptar una misión.", G("toasts.accepted"), S("toasts.accepted")))
            p:Add(UI.Toggle(p, "Misión entregada", "Con la experiencia ganada.", G("toasts.turnedIn"), S("toasts.turnedIn")))
            p:Add(UI.Toggle(p, "Al llegar a la zona", "Te avisa cuando entras en la zona de un objetivo.",
                G("toasts.zone"), S("toasts.zone")))
            p:Add(UI.Toggle(p, "Sonidos", nil, G("toasts.sounds"), S("toasts.sounds")))

            local row = CreateFrame("Frame", nil, p)
            row:SetHeight(40)
            local test = UI.Button(row, "Probar avisos", 140, function() ns.Toasts:Demo() end, true)
            test:SetPoint("LEFT", 10, 0)
            local move
            move = UI.Button(row, "Mover avisos", 140, function()
                ns.Toasts:SetUnlocked(not ns.Toasts.unlocked)
            end)
            move:SetPoint("LEFT", test, "RIGHT", 10, 0)
            ns:Listen("TOASTS_UNLOCK", function(on) move.text:SetText(on and "Bloquear" or "Mover avisos") end)
            p:Add(row, 10)
        end,
    },
    {
        key = "announce", title = "Grupo", icon = "talk",
        intro = "Cuenta a tu grupo cómo vas con las misiones, por el chat.",
        build = function(p)
            p:Add(UI.Toggle(p, "Avisar al grupo", "Escribe en el chat del grupo cuando avanzas o terminas algo.",
                G("announce.enabled"), S("announce.enabled")))
            p:Add(UI.Segmented(p, "Canal", "Automático usa el chat de grupo, banda o mazmorra según dónde estés.", {
                { value = "AUTO", text = "Automático" },
                { value = "PARTY", text = "Solo grupo" },
                { value = "SAY", text = "Decir" },
            }, G("announce.channel"), S("announce.channel")))
            p:Add(UI.Section(p, "Qué avisar"), 8)
            p:Add(UI.Segmented(p, "Objetivos", nil, {
                { value = "ALL", text = "Cada avance" },
                { value = "DONE", text = "Solo al terminarlos" },
                { value = "NONE", text = "Nunca" },
            }, G("announce.progress"), S("announce.progress")))
            p:Add(UI.Toggle(p, "Misión completada", "Cuando ya puedes entregarla.", G("announce.ready"), S("announce.ready")))
            p:Add(UI.Toggle(p, "Misión entregada", nil, G("announce.turnedIn"), S("announce.turnedIn")))
            p:Add(UI.Toggle(p, "Misión aceptada", nil, G("announce.accepted"), S("announce.accepted")))
            p:Add(UI.Section(p, "Formato"), 8)
            p:Add(UI.Toggle(p, "Nombre de la misión", "Añade el nombre al final: Lobos 5/8 (Problemas en el bosque).",
                G("announce.questName"), S("announce.questName")))
            p:Add(UI.Toggle(p, "Etiqueta [Quest Radar]", "Al principio del mensaje.", G("announce.prefix"), S("announce.prefix")))
            p:Add(UI.Toggle(p, "Verlo en mi chat si voy solo", "Si no estás en grupo, el aviso solo lo ves tú.",
                G("announce.soloEcho"), S("announce.soloEcho")))
            local row = CreateFrame("Frame", nil, p)
            row:SetHeight(40)
            local test = UI.Button(row, "Enviar prueba", 140, function() ns.Announce:Test() end, true)
            test:SetPoint("LEFT", 10, 0)
            p:Add(row, 10)
            p:Add(UI.Section(p, "Progreso del grupo"), 8)
            p:Add(UI.Toggle(p, "Compartir mi progreso", "Tus compañeros con Quest Radar ven cómo vas, y tú a ellos. No escribe nada en el chat.",
                G("party.enabled"), S("party.enabled")))
            p:Add(UI.Toggle(p, "Verlo en los tooltips", "Al pasar el ratón por un enemigo de misión: Ana 3/8, Luis hecho.",
                G("tooltips.party"), S("tooltips.party")))
        end,
    },
    {
        key = "auto", title = "Automático", icon = "turnin",
        intro = "Ahorra clics al hablar con los personajes.",
        build = function(p)
            p:Add(UI.Toggle(p, "Aceptar misiones", "Acepta las misiones al hablar con quien las da.",
                G("auto.accept"), S("auto.accept")))
            p:Add(UI.Toggle(p, "Entregar misiones", "Entrega las misiones terminadas (si solo hay una recompensa).",
                G("auto.turnIn"), S("auto.turnIn")))
            p:Add(UI.Note(p, "Mantén pulsado Mayús (Shift) al hablar con alguien para hacerlo a mano.", ns.KindIcon("talk")))
            p:Add(UI.Section(p, "Recompensas"), 8)
            p:Add(UI.Toggle(p, "Marcar la más valiosa", "Brilla la recompensa que más oro vale al venderla.",
                G("auto.bestReward"), S("auto.bestReward")))
            p:Add(UI.Toggle(p, "Elegirla sola", "Con la entrega automática, coge la más valiosa sin preguntar.",
                G("auto.pickBest"), S("auto.pickBest")))
            p:Add(UI.Section(p, "Objeto de misión"), 8)
            p:Add(UI.Toggle(p, "Botón de objeto de misión", "Aparece un botón para usar el objeto de la misión más cercana.",
                G("item.enabled"), S("item.enabled")))
            p:Add(UI.Note(p, "Muévelo con Mayús + arrastrar. Ponle una tecla en Atajos de teclado > Quest Radar."))
            p:Add(UI.Section(p, "Otros"), 8)
            p:Add(UI.Toggle(p, "Botón en el minimapa", nil,
                function() return not ns.db.minimapButton.hide end,
                function(v) ns:Set("minimapButton.hide", not v) end))
        end,
    },
    {
        key = "about", title = "Versión", iconPath = ns.MEDIA .. "logo",
        intro = "Comprueba si Quest Radar está al día con tu versión del juego.",
        build = function(p)
            local status = p:Add(UI.Note(p, ""))
            function status:Refresh()
                local out = {}
                for _, l in ipairs(ns.Version:StatusLines()) do
                    out[#out + 1] = string.format("|cff%02x%02x%02x%s|r", l[2] * 255, l[3] * 255, l[4] * 255, l[1])
                end
                self.text:SetFont(STANDARD_TEXT_FONT, 12, "")
                self.text:SetSpacing(6)
                self.text:SetText(table.concat(out, "\n"))
                self:SetHeight(math.max(20, self.text:GetStringHeight() + 10))
            end
            p:Add(UI.Toggle(p, "Avisar de versiones nuevas", "Si el juego se actualiza o alguien de tu grupo o hermandad tiene una versión más nueva de Quest Radar.",
                function() return ns.db.versionCheck end, function(v) ns.db.versionCheck = v end), 8)
            p:Add(UI.Toggle(p, "Información en los tooltips", "Al pasar el ratón por un PNJ u objeto: qué misiones da, cuáles recoge y qué objetivo tuyo es. Con Mayús, más datos.",
                G("tooltips.enabled"), S("tooltips.enabled")))
            p:Add(UI.Note(p, "El juego no deja a los addons conectarse a internet. Por eso las versiones nuevas de Quest Radar solo se detectan cuando alguien de tu grupo o hermandad ya la tiene."), 8)
            p:Add(UI.Section(p, "Comandos"), 8)
            p:Add(UI.Note(p, "/qr  opciones\n/qr diario  ·  /qr zona  ·  /qr buscar <texto>\n/qr rastreador  ·  /qr flecha (quitar la flecha)\n/qr version  ·  /qr test  ·  /qr reset"))
        end,
    },
}

---------------------------------------------------------------------------
-- Ventana
---------------------------------------------------------------------------
local function SelectPage(key)
    for k, p in pairs(pages) do p:SetShown(k == key) end
    for _, t in ipairs(tabs) do
        local on = t.key == key
        t.bg:SetShown(on)
        t.bar:SetShown(on)
        t.text:SetTextColor(unpack(on and C.text or C.muted))
        t.icon:SetDesaturated(not on)
        t.icon:SetAlpha(on and 1 or 0.65)
        if t.plain then t.icon:SetVertexColor(unpack(on and C.accent or C.muted)) end
    end
    frame.current = key
    local page = pages[key]
    frame.intro:SetText(page.intro or "")
    page:Refresh()
    C_Timer.After(0, function() page:Layout() end)
end

local function Build()
    frame = CreateFrame("Frame", "QuestRadarConfig", UIParent, "BackdropTemplate")
    frame:SetSize(700, 580)
    frame:SetPoint("CENTER")
    frame:SetFrameStrata("DIALOG")
    frame:SetToplevel(true)
    frame:SetMovable(true)
    frame:SetClampedToScreen(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", frame.StartMoving)
    frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
    UI.Backdrop(frame, C.bg, C.border)
    tinsert(UISpecialFrames, "QuestRadarConfig")

    -- sombra
    local shadow = frame:CreateTexture(nil, "BACKGROUND", nil, -8)
    shadow:SetTexture(ns.MEDIA .. "glow")
    shadow:SetVertexColor(0, 0, 0, 0.6)
    shadow:SetPoint("TOPLEFT", -60, 60)
    shadow:SetPoint("BOTTOMRIGHT", 60, -60)

    -- barra lateral
    local side = CreateFrame("Frame", nil, frame)
    side:SetPoint("TOPLEFT", 1, -1)
    side:SetPoint("BOTTOMLEFT", 1, 1)
    side:SetWidth(176)
    local sbg = UI.Solid(side, "BACKGROUND", C.side)
    sbg:SetAllPoints()
    local sline = UI.Solid(side, "ARTWORK", C.border)
    sline:SetPoint("TOPRIGHT")
    sline:SetPoint("BOTTOMRIGHT")
    sline:SetWidth(1)

    -- logo y título
    local logo = side:CreateTexture(nil, "ARTWORK")
    logo:SetTexture(ns.MEDIA .. "logo")
    logo:SetSize(40, 40)
    logo:SetPoint("TOPLEFT", 16, -16)
    local title = UI.Font(side, 17, C.text)
    title:SetPoint("TOPLEFT", logo, "TOPRIGHT", 10, -3)
    title:SetText("Quest |cffE9B520Radar|r")
    local sub = UI.Font(side, 10, C.muted)
    sub:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -3)
    sub:SetText("Ayuda para tus misiones")

    -- pestañas
    for i, def in ipairs(PAGES) do
        local t = CreateFrame("Button", nil, side)
        t.key = def.key
        t:SetHeight(38)
        t:SetPoint("TOPLEFT", 8, -72 - (i - 1) * 41)
        t:SetPoint("TOPRIGHT", -8, -72 - (i - 1) * 41)
        t.bg = UI.Solid(t, "BACKGROUND", C.panel2)
        t.bg:SetAllPoints()
        t.bar = UI.Solid(t, "ARTWORK", C.accent)
        t.bar:SetPoint("TOPLEFT")
        t.bar:SetPoint("BOTTOMLEFT")
        t.bar:SetWidth(3)
        t.hl = UI.Solid(t, "HIGHLIGHT", { 1, 1, 1, 0.04 })
        t.hl:SetAllPoints()
        t.icon = t:CreateTexture(nil, "ARTWORK")
        t.icon:SetTexture(def.iconPath or ns.KindIcon(def.icon))
        t.icon:SetSize(def.iconPath and 20 or 24, def.iconPath and 20 or 24)
        t.icon:SetPoint("LEFT", 14, 0)
        t.text = UI.Font(t, 13, C.muted)
        t.text:SetPoint("LEFT", t.icon, "RIGHT", 10, 0)
        t.text:SetText(def.title)
        t.plain = def.iconPath and def.iconPath:find("\\i_") and true or false
        t:SetScript("OnClick", function() ns.PlaySound(ns.SOUNDS.click) SelectPage(def.key) end)
        tabs[i] = t
    end

    local ver = UI.Font(side, 10, C.muted)
    ver:SetPoint("BOTTOMLEFT", 16, 14)
    ver:SetText("v" .. ns.version .. "  ·  /qr")

    -- cabecera de contenido
    local head = CreateFrame("Frame", nil, frame)
    head:SetPoint("TOPLEFT", side, "TOPRIGHT", 0, 0)
    head:SetPoint("TOPRIGHT", -1, -1)
    head:SetHeight(64)
    frame.pageTitle = UI.Font(head, 18, C.text)
    frame.pageTitle:SetPoint("TOPLEFT", 24, -16)
    frame.intro = UI.Font(head, 11, C.muted)
    frame.intro:SetPoint("TOPLEFT", frame.pageTitle, "BOTTOMLEFT", 0, -5)
    frame.intro:SetPoint("RIGHT", -50, 0)
    local hline = UI.Solid(head, "ARTWORK", C.border)
    hline:SetPoint("BOTTOMLEFT", 24, 0)
    hline:SetPoint("BOTTOMRIGHT", -24, 0)
    hline:SetHeight(1)
    local close = UI.CloseButton(frame)
    close:SetPoint("TOPRIGHT", -10, -10)

    -- pie
    local foot = CreateFrame("Frame", nil, frame)
    foot:SetPoint("BOTTOMLEFT", side, "BOTTOMRIGHT", 0, 0)
    foot:SetPoint("BOTTOMRIGHT", -1, 1)
    foot:SetHeight(50)
    local fline = UI.Solid(foot, "ARTWORK", C.border)
    fline:SetPoint("TOPLEFT", 24, 0)
    fline:SetPoint("TOPRIGHT", -24, 0)
    fline:SetHeight(1)
    local reset = UI.Button(foot, "Restablecer todo", 140, function()
        StaticPopup_Show("TEMPOSUITE_QR_RESET")
    end)
    reset:SetPoint("RIGHT", -24, 0)
    local done = UI.Button(foot, "Listo", 90, function() frame:Hide() end, true)
    done:SetPoint("RIGHT", reset, "LEFT", -10, 0)

    -- área de páginas
    local area = CreateFrame("Frame", nil, frame)
    area:SetPoint("TOPLEFT", head, "BOTTOMLEFT", 10, -4)
    area:SetPoint("BOTTOMRIGHT", foot, "TOPRIGHT", -10, 4)

    for _, def in ipairs(PAGES) do
        local p = UI.Page(area)
        p.intro = def.intro
        p.title = def.title
        def.build(p)
        p:Hide()
        p:HookScript("OnShow", function(self)
            frame.pageTitle:SetText(self.title)
        end)
        pages[def.key] = p
    end

    frame:SetScript("OnShow", function()
        ns.PlaySound(SOUNDKIT and SOUNDKIT.IG_CHARACTER_INFO_TAB)
        SelectPage(frame.current or "plates")
    end)

    ns:Listen("CONFIG", function()
        if frame:IsShown() and frame.current then pages[frame.current]:Refresh() end
    end)
    frame:Hide()
end

StaticPopupDialogs["TEMPOSUITE_QR_RESET"] = {
    text = "¿Volver a las opciones por defecto de Quest Radar?",
    button1 = YES or "Sí",
    button2 = NO or "No",
    OnAccept = function() ns:ResetSettings() end,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
}

function ns:ToggleConfig(page)
    if not frame then Build() end
    if page and pages[page] then
        frame.current = page
        if frame:IsShown() then SelectPage(page) return end
        frame:Show()
        return
    end
    frame:SetShown(not frame:IsShown())
end

---------------------------------------------------------------------------
-- Botón del minimapa (arrastrable alrededor del borde)
---------------------------------------------------------------------------
local mbtn
local function PlaceMinimapButton()
    local a = math.rad(ns.db.minimapButton.angle or 215)
    local r = (Minimap:GetWidth() / 2) + 6
    mbtn:ClearAllPoints()
    mbtn:SetPoint("CENTER", Minimap, "CENTER", math.cos(a) * r, math.sin(a) * r)
end

local function CreateMinimapButton()
    mbtn = CreateFrame("Button", "QuestRadarMinimapButton", Minimap)
    mbtn:SetSize(32, 32)
    mbtn:SetFrameStrata("MEDIUM")
    mbtn:SetFrameLevel(Minimap:GetFrameLevel() + 10)
    mbtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    mbtn:RegisterForDrag("LeftButton")

    local bg = mbtn:CreateTexture(nil, "BACKGROUND")
    bg:SetTexture(ns.MEDIA .. "circle")
    bg:SetVertexColor(0.05, 0.05, 0.07, 0.9)
    bg:SetSize(26, 26)
    bg:SetPoint("CENTER")
    local icon = mbtn:CreateTexture(nil, "ARTWORK")
    icon:SetTexture(ns.MEDIA .. "logo")
    icon:SetSize(26, 26)
    icon:SetPoint("CENTER")
    local hl = mbtn:CreateTexture(nil, "HIGHLIGHT")
    hl:SetTexture(ns.MEDIA .. "glow")
    hl:SetBlendMode("ADD")
    hl:SetVertexColor(0.91, 0.71, 0.13, 0.6)
    hl:SetSize(44, 44)
    hl:SetPoint("CENTER")

    mbtn:SetScript("OnClick", function(self, button)
        if button == "RightButton" then
            ns.Objects:CycleMode()
            return
        end
        if IsShiftKeyDown() then ns:ToggleConfig() return end
        local hasDB = ns.Database and ns.Database.lib ~= nil
        UI.ShowMenu(self, {
            { text = "Quest Radar", isTitle = true },
            { text = "Opciones", icon = ns.MEDIA .. "logo", func = function() ns:ToggleConfig() end },
            -- Tempo Suite: acceso al panel de la suite y a GearAdvisor
            { text = "Tempo Suite", icon = ns.MEDIA .. "levelup", func = function() TS:OpenPanel() end },
            { text = "Mi diario", icon = ns.MEDIA .. "i_journey", func = function() ns:OpenJourney("journey") end },
            { text = "Misiones por zona", icon = ns.MEDIA .. "i_zone", disabled = not hasDB,
              func = function() ns:OpenJourney("zone") end },
            { text = "Buscar", icon = ns.MEDIA .. "i_search", disabled = not hasDB,
              func = function() ns:OpenJourney("search") end },
            { text = "Rastreador", checked = ns.db.tracker.enabled,
              func = function() ns:Set("tracker.enabled", not ns.db.tracker.enabled) end },
            { text = "Notas en el mapa", checked = ns.db.mapNotes.enabled, disabled = not hasDB,
              func = function() ns:Set("mapNotes.enabled", not ns.db.mapNotes.enabled) end },
            { text = "Quitar la flecha", disabled = not ns.Arrow:GetTarget(), func = function() ns.Arrow:Clear() end },
        }, "cursor")
    end)
    mbtn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:SetText("Quest |cffE9B520Radar|r")
        GameTooltip:AddLine("Clic: menú (diario, por zona, buscar...)", 0.85, 0.85, 0.85)
        GameTooltip:AddLine("Mayús + clic: opciones", 0.85, 0.85, 0.85)
        local modes = { QUEST = "solo misiones", ALL = "todos", NONE = "ninguno" }
        GameTooltip:AddLine("Clic derecho: brillo de objetos (" .. (modes[ns.db.objects.mode] or "") .. ")", 0.85, 0.85, 0.85)
        GameTooltip:AddLine("Arrastrar: mover", 0.6, 0.62, 0.68)
        GameTooltip:Show()
    end)
    mbtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    mbtn:SetScript("OnDragStart", function(self)
        self:SetScript("OnUpdate", function()
            local mx, my = Minimap:GetCenter()
            local cx, cy = GetCursorPosition()
            local scale = Minimap:GetEffectiveScale()
            local ang = math.deg(math.atan2(cy / scale - my, cx / scale - mx))
            ns.db.minimapButton.angle = ang
            PlaceMinimapButton()
        end)
    end)
    mbtn:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
    PlaceMinimapButton()
    mbtn:SetShown(not ns.db.minimapButton.hide)
end

---------------------------------------------------------------------------
-- Entrada en Opciones > AddOns del juego
---------------------------------------------------------------------------
local function RegisterBlizzardPanel()
    if not (Settings and Settings.RegisterCanvasLayoutCategory) then return end
    local p = CreateFrame("Frame")
    local logo = p:CreateTexture(nil, "ARTWORK")
    logo:SetTexture(ns.MEDIA .. "logo")
    logo:SetSize(64, 64)
    logo:SetPoint("TOPLEFT", 20, -20)
    local t = UI.Font(p, 22, C.text)
    t:SetPoint("TOPLEFT", logo, "TOPRIGHT", 14, -8)
    t:SetText("Quest |cffE9B520Radar|r")
    local d = UI.Font(p, 12, C.muted)
    d:SetPoint("TOPLEFT", t, "BOTTOMLEFT", 0, -6)
    d:SetText("Iconos en enemigos, brillo en objetos, zonas en el minimapa y avisos.")
    local b = UI.Button(p, "Abrir opciones", 160, function()
        if SettingsPanel and SettingsPanel:IsShown() then HideUIPanel(SettingsPanel) end
        ns:ToggleConfig()
    end, true)
    b:SetPoint("TOPLEFT", logo, "BOTTOMLEFT", 0, -20)
    local hint = UI.Font(p, 11, C.muted)
    hint:SetPoint("TOPLEFT", b, "BOTTOMLEFT", 0, -10)
    hint:SetText("También con /qr o desde el botón del minimapa.")
    local ok, category = pcall(Settings.RegisterCanvasLayoutCategory, p, "Quest Radar")
    if ok and category then pcall(Settings.RegisterAddOnCategory, category) end
end

function CF:OnLogin()
    CreateMinimapButton()
    RegisterBlizzardPanel()
    ns:Listen("CONFIG_MINIMAPBUTTON", function()
        mbtn:SetShown(not ns.db.minimapButton.hide)
        PlaceMinimapButton()
    end)
    C_Timer.After(1.5, function()
        if not ns.db.welcomed then
            ns.db.welcomed = true
            ns:Print("¡Listo! Escribe |cffE9B520/qr|r para abrir las opciones.")
        end
    end)
end
