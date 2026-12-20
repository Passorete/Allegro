-- Quest Radar · ventana de opciones, botón del minimapa y entrada en el menú del juego
local _, TS = ...; local ns = TS.QR
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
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
            p:Add(UI.Toggle(p, Tr("Iconos sobre enemigos"), Tr("Un icono encima de los enemigos de tus misiones."),
                G("plates.enabled"), S("plates.enabled")))
            p:Add(UI.Section(p, Tr("Qué significa cada icono")), 8)
            p:Add(UI.Legend(p, { "kill", "loot", "interact", "talk" }))
            p:Add(UI.Note(p, Tr("Matar: solo hay que derrotarlo.   Botín: suelta un objeto que necesitas."), ns.KindIcon("loot")))
            p:Add(UI.Section(p, Tr("Aspecto")), 8)
            p:Add(UI.Segmented(p, Tr("Posición"), nil, {
                { value = "TOP", text = Tr("Arriba") },
                { value = "LEFT", text = Tr("Izquierda") },
                { value = "RIGHT", text = Tr("Derecha") },
            }, G("plates.position"), S("plates.position")))
            p:Add(UI.Slider(p, Tr("Tamaño"), 16, 48, 1, G("plates.size"), S("plates.size"),
                function(v) return v .. " px" end))
            p:Add(UI.Toggle(p, Tr("Mostrar cuántos faltan"), Tr("Un número junto al icono (ej. 5 lobos más)."),
                G("plates.showCount"), S("plates.showCount")))
            p:Add(UI.Toggle(p, Tr("Animación"), Tr("El icono flota y su brillo late. Apagado, se queda quieto."),
                G("plates.animate"), S("plates.animate")))
            p:Add(UI.Toggle(p, Tr("Activar placas de enemigos"), Tr("Los iconos van en las placas de nombre. Esto las enciende por ti."),
                G("plates.autoEnemyPlates"), S("plates.autoEnemyPlates")))
            p:Add(UI.Slider(p, Tr("Distancia de los iconos"), 0, 60, 1, G("plates.distance"), S("plates.distance"),
                function(v) return v == 0 and Tr("Máxima") or (v .. " m") end))
            p:Add(UI.Note(p, Tr("A qué distancia salen los iconos de misión sobre los enemigos. El juego tiene un máximo (41 m en Classic, 60 m en Retail).")))
        end,
    },
    {
        key = "objects", title = "Objetos", icon = "treasure",
        intro = "Objetos de misión, cofres y las hierbas y minerales de tu profesión brillan y avisan al acercarte.",
        build = function(p)
            p:Add(UI.Segmented(p, Tr("Brillo en objetos"), Tr("Elige qué objetos se iluminan."), {
                { value = "QUEST", text = Tr("Solo misiones"), icon = ns.KindIcon("quest") },
                { value = "USEFUL", text = Tr("Útiles"), icon = ns.KindIcon("treasure") },
                { value = "ALL", text = Tr("Todos"), icon = ns.KindIcon("object") },
                { value = "NONE", text = Tr("Ninguno") },
            }, G("objects.mode"), S("objects.mode")))
            p:Add(UI.Note(p, Tr("Útiles: objetos de misión, cofres y arcas, y las hierbas y minerales que puedes recoger con tu profesión (con el nivel que piden; en rojo si aún no llegas).")))
            p:Add(UI.Section(p, Tr("Colores")), 8)
            p:Add(UI.Legend(p, { "quest", "treasure", "herb", "ore", "object" }))
            p:Add(UI.Section(p, Tr("Opciones")), 8)
            p:Add(UI.Toggle(p, Tr("Detección mejorada"), Tr("Detecta objetos a tu alrededor, no solo delante de ti."),
                G("objects.boost"), S("objects.boost")))
            p:Add(UI.Toggle(p, Tr("Aviso en pantalla"), Tr("Un aviso y un sonido al encontrar algo útil. Nunca por objetos cualquiera (sillas, buzones, puertas...)."),
                G("objects.alert"), S("objects.alert")))
            p:Add(UI.Toggle(p, Tr("Avisar de objetos de misión"), nil, G("objects.alertQuest"), S("objects.alertQuest")))
            p:Add(UI.Toggle(p, Tr("Avisar de cofres y arcas"), nil, G("objects.alertChest"), S("objects.alertChest")))
            p:Add(UI.Toggle(p, Tr("Avisar de hierbas y minerales de tu profesión"), Tr("Solo los que puedes recoger con tu nivel de Herboristería o Minería."),
                G("objects.alertGather"), S("objects.alertGather")))
            p:Add(UI.Slider(p, Tr("Distancia de detección"), 5, 60, 1, G("objects.range"), S("objects.range"),
                function(v) return v .. " m" end))
            p:Add(UI.Note(p, Tr("El juego tiene un máximo propio: si al subirlo no notas cambio, has llegado a ese límite.")))
            p:Add(UI.Toggle(p, Tr("Recordar en el minimapa"), Tr("El juego solo ilumina el objeto más cercano. Los que ya has visto se quedan marcados en el minimapa hasta que los recojas."),
                G("objects.remember"), S("objects.remember")))
            p:Add(UI.Toggle(p, Tr("Haz de luz"), Tr("Una columna de luz para verlos desde lejos."),
                G("objects.beam"), S("objects.beam")))
            p:Add(UI.Toggle(p, Tr("Sonido"), Tr("Suena al encontrar un objeto."),
                G("objects.sound"), S("objects.sound")))
            p:Add(UI.Slider(p, Tr("Tamaño del brillo"), 0.6, 1.6, 0.1, G("objects.scale"), S("objects.scale"),
                function(v) return math.floor(v * 100 + 0.5) .. "%" end))
            p:Add(UI.Note(p, Tr("Consejo: asigna una tecla a \"Interactuar con el objetivo\" (Opciones > Atajos de teclado) para abrir el objeto que brilla sin apuntar con el ratón."), ns.MEDIA .. "logo"), 8)
        end,
    },
    {
        key = "minimap", title = "Minimapa", icon = "area",
        intro = "Marca en el minimapa dónde están tus objetivos y qué hay que hacer.",
        build = function(p)
            p:Add(UI.Toggle(p, Tr("Mostrar en el minimapa"), nil, G("minimap.enabled"), S("minimap.enabled")))
            p:Add(UI.Section(p, "Iconos"), 8)
            p:Add(UI.Legend(p, { "kill", "loot", "interact", "talk", "area", "turnin" }))
            p:Add(UI.Section(p, Tr("Qué mostrar")), 8)
            p:Add(UI.Toggle(p, Tr("Zonas de misión"), Tr("Zonas de color donde están los objetivos."),
                G("minimap.areas"), S("minimap.areas")))
            p:Add(UI.Toggle(p, Tr("Forma real de la zona"), Tr("Usa la misma forma que marca el juego. Si no, un círculo."),
                G("minimap.realShapes"), S("minimap.realShapes")))
            p:Add(UI.Segmented(p, Tr("Zonas en el mapa del mundo (M)"), Tr("Por defecto el mapa queda como el del juego. Aquí puedes añadir zonas de color."), {
                { value = "ALL", text = Tr("Todas") },
                { value = "TRACKED", text = Tr("Las que sigo") },
                { value = "NONE", text = Tr("Ninguna") },
            }, G("minimap.worldMapMode"), S("minimap.worldMapMode")))
            p:Add(UI.Toggle(p, Tr("Iconos de objetivos"), Tr("Pasa el ratón por encima para ver qué falta. Clic para seguirla."),
                G("minimap.icons"), S("minimap.icons")))
            p:Add(UI.Toggle(p, Tr("Misiones de mundo"), nil, G("minimap.worldQuests"), S("minimap.worldQuests")))
            p:Add(UI.Toggle(p, Tr("Iconos en el borde"), Tr("Si están lejos, se quedan en el borde señalando la dirección."),
                G("minimap.edge"), S("minimap.edge")))
            p:Add(UI.Section(p, Tr("Tamaño")), 8)
            p:Add(UI.Slider(p, Tr("Tamaño de los círculos"), 25, 120, 5, G("minimap.areaSize"), S("minimap.areaSize"),
                function(v) return v .. " m" end))
            p:Add(UI.Slider(p, Tr("Intensidad de las zonas"), 0.2, 1, 0.05, G("minimap.areaAlpha"), S("minimap.areaAlpha"),
                function(v) return math.floor(v * 100 + 0.5) .. "%" end))
            p:Add(UI.Slider(p, Tr("Tamaño de los iconos"), 12, 30, 1, G("minimap.iconSize"), S("minimap.iconSize"),
                function(v) return v .. " px" end))
        end,
    },
    {
        key = "tracker", title = "Rastreador", iconPath = ns.MEDIA .. "i_journey",
        intro = "Tu lista de misiones en pantalla, con todas las del registro.",
        build = function(p)
            p:Add(UI.Toggle(p, Tr("Rastreador de Quest Radar"), Tr("Muestra tus misiones y su progreso en pantalla."),
                G("tracker.enabled"), S("tracker.enabled")))
            p:Add(UI.Segmented(p, Tr("Qué misiones"), nil, {
                { value = "ALL", text = Tr("Todas") },
                { value = "TRACKED", text = Tr("Solo las que sigo") },
            }, G("tracker.mode"), S("tracker.mode")))
            p:Add(UI.Toggle(p, Tr("Seguir al aceptar"), Tr("Las misiones nuevas se siguen solas."),
                G("tracker.autoTrack"), S("tracker.autoTrack")))
            p:Add(UI.Toggle(p, Tr("Ocultar el rastreador del juego"), Tr("Para no ver la lista dos veces."),
                G("tracker.hideBlizzard"), S("tracker.hideBlizzard")))
            p:Add(UI.Segmented(p, Tr("Clic en una misión"), Tr("Clic derecho siempre abre el menú (enfocar, flecha, compartir...)."), {
                { value = "LOG", text = Tr("Abrir registro") },
                { value = "MAP", text = Tr("Ver en el mapa") },
                { value = "ARROW", text = Tr("Poner flecha") },
            }, G("tracker.leftClick"), S("tracker.leftClick")))
            p:Add(UI.Section(p, Tr("Contenido")), 8)
            p:Add(UI.Toggle(p, Tr("Nivel de la misión"), Tr("Ej: [12] Problemas en el bosque, con el color de dificultad."),
                G("tracker.levels"), S("tracker.levels")))
            p:Add(UI.Toggle(p, Tr("Ocultar objetivos hechos"), nil, G("tracker.hideDone"), S("tracker.hideDone")))
            p:Add(UI.Toggle(p, Tr("Progreso del grupo"), Tr("Debajo de cada objetivo, cómo van tus compañeros (si usan Quest Radar)."),
                G("tracker.party"), S("tracker.party")))
            p:Add(UI.Section(p, Tr("Tamaño")), 8)
            p:Add(UI.Slider(p, Tr("Ancho"), 180, 400, 10, G("tracker.width"), S("tracker.width"), function(v) return v .. " px" end))
            p:Add(UI.Slider(p, Tr("Alto máximo"), 150, 800, 10, G("tracker.maxHeight"), S("tracker.maxHeight"), function(v) return v .. " px" end))
            p:Add(UI.Slider(p, "Escala", 0.7, 1.5, 0.05, G("tracker.scale"), S("tracker.scale"),
                function(v) return math.floor(v * 100 + 0.5) .. "%" end))
            p:Add(UI.Toggle(p, Tr("Bloquear posición"), Tr("Muévelo arrastrando su título."), G("tracker.locked"), S("tracker.locked")))
            p:Add(UI.Section(p, "Flecha"), 8)
            p:Add(UI.Slider(p, Tr("Tamaño de la flecha"), 0.6, 1.6, 0.05, G("arrow.scale"), S("arrow.scale"),
                function(v) return math.floor(v * 100 + 0.5) .. "%" end))
            local row = CreateFrame("Frame", nil, p)
            row:SetHeight(40)
            local b1 = UI.Button(row, Tr("Mi diario"), 120, function() ns:OpenJourney() end, true)
            b1:SetPoint("LEFT", 10, 0)
            p:Add(row, 10)
        end,
    },
    {
        key = "toasts", title = "Avisos", icon = "quest",
        intro = "Notificaciones claras cuando avanzas o terminas una misión.",
        build = function(p)
            p:Add(UI.Toggle(p, Tr("Progreso de objetivos"), Tr("Ej: Lobos 5/8, con barra de progreso."),
                G("toasts.progress"), S("toasts.progress")))
            p:Add(UI.Toggle(p, Tr("Misión lista"), Tr("Aviso y sonido cuando ya puedes entregarla."),
                G("toasts.ready"), S("toasts.ready")))
            p:Add(UI.Toggle(p, Tr("Nueva misión"), Tr("Al aceptar una misión."), G("toasts.accepted"), S("toasts.accepted")))
            p:Add(UI.Toggle(p, Tr("Misión entregada"), Tr("Con la experiencia ganada."), G("toasts.turnedIn"), S("toasts.turnedIn")))
            p:Add(UI.Toggle(p, Tr("Al llegar a la zona"), Tr("Te avisa cuando entras en la zona de un objetivo."),
                G("toasts.zone"), S("toasts.zone")))
            p:Add(UI.Toggle(p, Tr("Sonidos"), nil, G("toasts.sounds"), S("toasts.sounds")))

            local row = CreateFrame("Frame", nil, p)
            row:SetHeight(40)
            local test = UI.Button(row, Tr("Probar avisos"), 140, function() ns.Toasts:Demo() end, true)
            test:SetPoint("LEFT", 10, 0)
            local move
            move = UI.Button(row, Tr("Mover avisos"), 140, function()
                ns.Toasts:SetUnlocked(not ns.Toasts.unlocked)
            end)
            move:SetPoint("LEFT", test, "RIGHT", 10, 0)
            ns:Listen("TOASTS_UNLOCK", function(on) move.text:SetText(on and Tr("Bloquear") or Tr("Mover avisos")) end)
            p:Add(row, 10)
        end,
    },
    {
        key = "announce", title = "Grupo", icon = "talk",
        intro = "Cuenta a tu grupo cómo vas con las misiones, por el chat.",
        build = function(p)
            p:Add(UI.Toggle(p, Tr("Avisar al grupo"), Tr("Escribe en el chat del grupo cuando avanzas o terminas algo."),
                G("announce.enabled"), S("announce.enabled")))
            p:Add(UI.Segmented(p, "Canal", Tr("Automático usa el chat de grupo, banda o mazmorra según dónde estés."), {
                { value = "AUTO", text = Tr("Automático") },
                { value = "PARTY", text = Tr("Solo grupo") },
                { value = "SAY", text = Tr("Decir (en instancias; fuera, al grupo)") },
            }, G("announce.channel"), S("announce.channel")))
            p:Add(UI.Section(p, Tr("Qué avisar")), 8)
            p:Add(UI.Segmented(p, Tr("Objetivos"), nil, {
                { value = "ALL", text = Tr("Cada avance") },
                { value = "DONE", text = Tr("Solo al terminarlos") },
                { value = "NONE", text = Tr("Nunca") },
            }, G("announce.progress"), S("announce.progress")))
            p:Add(UI.Toggle(p, Tr("Misión completada"), Tr("Cuando ya puedes entregarla."), G("announce.ready"), S("announce.ready")))
            p:Add(UI.Toggle(p, Tr("Misión entregada"), nil, G("announce.turnedIn"), S("announce.turnedIn")))
            p:Add(UI.Toggle(p, Tr("Misión aceptada"), nil, G("announce.accepted"), S("announce.accepted")))
            p:Add(UI.Section(p, Tr("Formato")), 8)
            p:Add(UI.Toggle(p, Tr("Nombre de la misión"), Tr("Añade el nombre al final: Lobos 5/8 (Problemas en el bosque)."),
                G("announce.questName"), S("announce.questName")))
            p:Add(UI.Toggle(p, Tr("Etiqueta [Quest Radar]"), Tr("Al principio del mensaje."), G("announce.prefix"), S("announce.prefix")))
            p:Add(UI.Toggle(p, Tr("Verlo en mi chat si voy solo"), Tr("Si no estás en grupo, el aviso solo lo ves tú."),
                G("announce.soloEcho"), S("announce.soloEcho")))
            local row = CreateFrame("Frame", nil, p)
            row:SetHeight(40)
            local test = UI.Button(row, Tr("Enviar prueba"), 140, function() ns.Announce:Test() end, true)
            test:SetPoint("LEFT", 10, 0)
            p:Add(row, 10)
            p:Add(UI.Section(p, Tr("Progreso del grupo")), 8)
            p:Add(UI.Toggle(p, Tr("Compartir mi progreso"), Tr("Tus compañeros con Quest Radar ven cómo vas, y tú a ellos. No escribe nada en el chat."),
                G("party.enabled"), S("party.enabled")))
            p:Add(UI.Toggle(p, Tr("Verlo en los tooltips"), Tr("Al pasar el ratón por un enemigo de misión: Ana 3/8, Luis hecho."),
                G("tooltips.party"), S("tooltips.party")))
        end,
    },
    {
        key = "auto", title = "Automático", icon = "turnin",
        intro = "Ahorra clics al hablar con los personajes.",
        build = function(p)
            p:Add(UI.Toggle(p, Tr("Aceptar misiones"), Tr("Acepta las misiones al hablar con quien las da."),
                G("auto.accept"), S("auto.accept")))
            p:Add(UI.Toggle(p, Tr("Entregar misiones"), Tr("Entrega las misiones terminadas (si solo hay una recompensa)."),
                G("auto.turnIn"), S("auto.turnIn")))
            p:Add(UI.Note(p, Tr("Mantén pulsado Mayús (Shift) al hablar con alguien para hacerlo a mano."), ns.KindIcon("talk")))
            p:Add(UI.Section(p, Tr("Recompensas")), 8)
            p:Add(UI.Toggle(p, Tr("Marcar la más valiosa"), Tr("Brilla la recompensa que más oro vale al venderla."),
                G("auto.bestReward"), S("auto.bestReward")))
            p:Add(UI.Toggle(p, Tr("Elegirla sola"), Tr("Con la entrega automática, coge la más valiosa sin preguntar."),
                G("auto.pickBest"), S("auto.pickBest")))
            p:Add(UI.Section(p, Tr("Objeto de misión")), 8)
            p:Add(UI.Toggle(p, Tr("Botón de objeto de misión"), Tr("Aparece un botón para usar el objeto de la misión más cercana."),
                G("item.enabled"), S("item.enabled")))
            p:Add(UI.Note(p, Tr("Muévelo con Mayús + arrastrar. Ponle una tecla en Atajos de teclado > Quest Radar.")))
        end,
    },
    {
        key = "about", title = "Versión", iconPath = ns.MEDIA .. "logo",
        intro = "Comprueba si Allegro está al día con tu versión del juego.",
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
            p:Add(UI.Toggle(p, Tr("Avisar de versiones nuevas"), Tr("Si el juego se actualiza o alguien de tu grupo o hermandad tiene una versión más nueva de Allegro."),
                function() return TS.db.suite.versionCheck ~= false end, function(v) TS.db.suite.versionCheck = v end), 8)
            p:Add(UI.Toggle(p, Tr("Información en los tooltips"), Tr("Al pasar el ratón por un enemigo de misión: tu objetivo (si el juego no lo pone) y cómo va tu grupo."),
                G("tooltips.enabled"), S("tooltips.enabled")))
            p:Add(UI.Note(p, Tr("El juego no deja a los addons conectarse a internet. Por eso las versiones nuevas de Allegro solo se detectan cuando alguien de tu grupo o hermandad ya la tiene.")), 8)
            p:Add(UI.Section(p, Tr("Comandos")), 8)
            p:Add(UI.Note(p, Tr("/qr  opciones\n/qr journal  ·  /qr history\n/qr tracker  ·  /qr arrow (quitar la flecha)\n/qr objects quest | useful | all | none\n/qr version  ·  /qr test  ·  /qr reset")))
        end,
    },
}

-- La página Opciones de la ventana única construye estas mismas secciones
ns.ConfigPages = PAGES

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
    frame.intro:SetText(Tr(page.intro or ""))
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
    TS:Send("SUITE_WINDOW", "QuestRadarConfig", frame)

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
    sub:SetText(Tr("Ayuda para tus misiones"))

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
        t.text:SetText(Tr(def.title))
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
    local reset = UI.Button(foot, Tr("Restablecer todo"), 140, function() ns:ConfirmReset() end)
    reset:SetPoint("RIGHT", -24, 0)
    local done = UI.Button(foot, Tr("Listo"), 90, function() frame:Hide() end, true)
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
            frame.pageTitle:SetText(Tr(self.title))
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

-- 2.0.0: textos en el idioma de Allegro al enseñarlo
function ns:ConfirmReset()
    local d = StaticPopupDialogs["ALLEGRO_QR_RESET"]
    d.text, d.button1, d.button2 = Tr("¿Volver a las opciones por defecto de Quest Radar?"), Tr("Sí"), "No"
    StaticPopup_Show("ALLEGRO_QR_RESET")
end

StaticPopupDialogs["ALLEGRO_QR_RESET"] = {
    text = "¿Volver a las opciones por defecto de Quest Radar?",
    button1 = YES or "Sí",
    button2 = NO or "No",
    OnAccept = function() ns:ResetSettings() end,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
}

function ns:ToggleConfig(page)
    -- con la ventana única encendida: su página Opciones, en la sección de Quest Radar
    if TS.Shell and TS.Shell:Route("QR_OPTIONS", page == nil) then
        if page and TS.OptionsPage then TS.OptionsPage.Select("qr:" .. page) end
        return
    end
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
    d:SetText(Tr("Iconos en enemigos, brillo en objetos, zonas en el minimapa y avisos."))
    local b = UI.Button(p, Tr("Abrir opciones"), 160, function()
        if SettingsPanel and SettingsPanel:IsShown() then HideUIPanel(SettingsPanel) end
        ns:ToggleConfig()
    end, true)
    b:SetPoint("TOPLEFT", logo, "BOTTOMLEFT", 0, -20)
    local hint = UI.Font(p, 11, C.muted)
    hint:SetPoint("TOPLEFT", b, "BOTTOMLEFT", 0, -10)
    hint:SetText(Tr("También con /qr o desde el botón del minimapa."))
    local ok, category = pcall(Settings.RegisterCanvasLayoutCategory, p, "Quest Radar")
    if ok and category then pcall(Settings.RegisterAddOnCategory, category) end
end

function CF:OnLogin()
    -- (Allegro: un solo botón en el minimapa, el de la suite; ver Core/Hub.lua)
    RegisterBlizzardPanel()
    ns:Listen("CONFIG_MINIMAPBUTTON", function()
        -- El botón es el de la suite (Core/Hub.lua): solo se recoloca
        if TS.UpdateMinimapButton then TS:UpdateMinimapButton() end
    end)
    C_Timer.After(1.5, function()
        if not ns.db.welcomed then
            ns.db.welcomed = true
            ns:Print(Tr("¡Listo! Escribe |cffE9B520/qr|r para abrir las opciones."))
        end
    end)
end
