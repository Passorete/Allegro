-- Quest Radar · núcleo: base de datos, eventos, utilidades
local ADDON, TS = ...; local ns = TS.QR
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
if _G.QuestRadar == nil then _G.QuestRadar = ns end -- Allegro: respeta el addon suelto si también está cargado

ns.name = ADDON
-- Allegro: versión del componente Quest Radar (la que se compara con otros jugadores)
ns.version = "1.3.0"
ns.MEDIA = TS.MEDIA
ns.WHITE = "Interface\\Buttons\\WHITE8X8"
-- marca de "hecho" en verde para usar dentro de textos
ns.CHECK = "|T" .. ns.MEDIA .. "i_check:14:14:0:0:64:64:0:64:0:64:60:200:110|t"
ns.CHECK_SMALL = "|T" .. ns.MEDIA .. "i_check:11:11:0:0:64:64:0:64:0:64:120:122:130|t "

---------------------------------------------------------------------------
-- Tipos de acción: color, icono y texto corto
---------------------------------------------------------------------------
ns.KINDS = {
    kill     = { label = "Matar",            color = { 0.90, 0.28, 0.30 } },
    loot     = { label = "Botín",            color = { 0.94, 0.54, 0.14 } },
    interact = { label = "Usar",             color = { 0.24, 0.56, 0.94 } },
    talk     = { label = "Hablar",           color = { 0.18, 0.71, 0.39 } },
    turnin   = { label = "Entregar",         color = { 0.91, 0.71, 0.13 } },
    area     = { label = "Zona",             color = { 0.07, 0.66, 0.74 } },
    treasure = { label = "Cofre",            color = { 0.63, 0.36, 0.94 } },
    quest    = { label = "Objeto de misión", color = { 0.91, 0.71, 0.13 } },
    object   = { label = "Objeto",           color = { 0.55, 0.80, 1.00 } },
    -- Allegro: recompensa que te mejora (GearAdvisor)
    upgrade  = { label = "Mejora",           color = { 0.30, 0.90, 0.40 } },
    -- Allegro 2.0.0: puntos de recolección de tu profesión
    herb     = { label = "Hierba",           color = { 0.30, 0.78, 0.36 } },
    ore      = { label = "Mineral",          color = { 0.85, 0.56, 0.30 } },
}
-- Allegro: tipos que usan el icono de otro
local KIND_FILES = { object = "interact", upgrade = "levelup" }

local iconCache = {}
function ns.KindIcon(kind)
    local path = iconCache[kind or "quest"]
    if not path then
        local k = kind
        path = ns.MEDIA .. (KIND_FILES[k] or (ns.KINDS[k] and k) or "quest")
        iconCache[kind or "quest"] = path
    end
    return path
end

function ns.KindColor(kind)
    local k = ns.KINDS[kind] or ns.KINDS.quest
    return k.color[1], k.color[2], k.color[3]
end

---------------------------------------------------------------------------
-- Valores por defecto
---------------------------------------------------------------------------
ns.defaults = {
    plates = {
        enabled = true,
        position = "TOP",       -- TOP | LEFT | RIGHT
        size = 26,
        showCount = true,
        animate = false,
        autoEnemyPlates = true,
        distance = 0,           -- Allegro: yardas a las que salen los iconos (0 = el máximo del juego)
    },
    objects = {
        mode = "USEFUL",        -- QUEST | USEFUL (misión, cofres y recolección de tu profesión) | ALL | NONE
        boost = true,           -- detección mejorada (CVars de interacción)
        beam = true,
        sound = true,
        scale = 1.0,
        range = 40,             -- yardas de detección (el juego pone un máximo)
        alert = true,           -- Allegro: aviso en pantalla al encontrar un objeto
        -- Allegro 2.0.0: el aviso solo sale por objetos de misión, cofres y recolección de tu profesión
        alertQuest = true,
        alertChest = true,
        alertGather = true,
        remember = true,        -- recordar objetos vistos y marcarlos en el minimapa
    },
    minimap = {
        enabled = true,
        areas = true,
        icons = true,
        worldQuests = true,
        edge = true,
        areaSize = 55,          -- yardas
        iconSize = 18,
        areaAlpha = 0.55,
        realShapes = true,      -- forma real de la zona (la del juego)
        worldMapMode = "NONE",  -- ALL | TRACKED | NONE: zonas en el mapa del mundo (NONE: el mapa del juego tal cual)
    },
    toasts = {
        progress = true,
        ready = true,
        accepted = true,
        turnedIn = true,
        zone = true,
        sounds = true,
        point = { "TOP", "TOP", 0, -150 },
    },
    auto = {
        accept = false,
        turnIn = false,
        bestReward = true,
        pickBest = false,
    },
    announce = {
        enabled = false,
        channel = "AUTO",       -- AUTO (grupo/banda/estancia) | PARTY | SAY
        progress = "ALL",       -- ALL | DONE | NONE
        ready = true,
        turnedIn = true,
        accepted = false,
        questName = true,
        prefix = true,
        soloEcho = false,
    },
    item = {
        enabled = true,
        point = { "CENTER", "CENTER", 0, -220 },
        size = 44,
    },
    tracker = {
        enabled = true,
        mode = "ALL",           -- ALL: todas las del registro | TRACKED: solo las que sigo
        autoTrack = true,       -- seguir al aceptar
        hideBlizzard = true,    -- ocultar el rastreador del juego
        leftClick = "LOG",      -- LOG | MAP | ARROW
        hideDone = false,       -- ocultar objetivos ya hechos
        party = true,           -- progreso del grupo debajo de cada objetivo
        levels = true,          -- [nivel] delante del nombre
        width = 250,
        maxHeight = 440,
        scale = 1.0,
        collapsed = false,
        locked = false,
        point = { "TOPRIGHT", "TOPRIGHT", -90, -250 },
    },
    arrow = {
        scale = 1.0,
        arrive = 8,
        locked = false,
        point = { "TOP", "TOP", 0, -120 },
    },
    tooltips = {
        enabled = true,         -- información de misiones en PNJ y objetos
        party = true,           -- progreso de tu grupo
    },
    party = { enabled = true }, -- compartir progreso con el grupo (otros con Quest Radar)
    versionCheck = true,
    minimapButton = { hide = false, angle = 215 },
    savedCVars = {},
}

local function CopyDefaults(src, dst)
    for k, v in pairs(src) do
        if type(v) == "table" then
            if type(dst[k]) ~= "table" then dst[k] = {} end
            -- las posiciones se copian enteras solo si no existen
            if k == "point" then
                if #dst[k] == 0 then for i, x in ipairs(v) do dst[k][i] = x end end
            else
                CopyDefaults(v, dst[k])
            end
        elseif dst[k] == nil then
            dst[k] = v
        end
    end
end

---------------------------------------------------------------------------
-- Valores "secretos" (Midnight): nunca los comparamos ni indexamos
---------------------------------------------------------------------------
local issecretvalue = _G.issecretvalue
function ns.Safe(v)
    if issecretvalue and issecretvalue(v) then return nil end
    return v
end
function ns.IsSecret(v)
    return (issecretvalue and issecretvalue(v)) and true or false
end

---------------------------------------------------------------------------
-- Eventos del juego
---------------------------------------------------------------------------
-- Allegro: los eventos llegan por el motor de eventos combinado del núcleo
function ns:On(event, fn)
    TS.Events:Register(event, fn, "QR")
end
-- Los fallos van al registro de la suite (/allegro errores), sin ventana de error del juego
TS.Events:SetErrorHandler("QR", function(err, event) TS.ReportError("QR", err, event) end)

---------------------------------------------------------------------------
-- Mensajes internos entre módulos
---------------------------------------------------------------------------
local listeners = {}
function ns:Listen(msg, fn)
    listeners[msg] = listeners[msg] or {}
    table.insert(listeners[msg], fn)
end
function ns:Fire(msg, ...)
    local list = listeners[msg]
    if list then
        for i = 1, #list do
            local ok, err = pcall(list[i], ...)
            if not ok then TS.ReportError("QR", err, msg) end
        end
    end
    -- Allegro: los demás módulos también se enteran ("QR_QUESTS_UPDATED", "QR_QUEST_READY"...)
    TS:Send("QR_" .. msg, ...)
end

-- Ejecuta fn una sola vez tras "delay" segundos aunque se pida muchas veces.
local pending = {}
function ns:Debounce(key, delay, fn)
    if pending[key] then return end
    pending[key] = true
    C_Timer.After(delay, function()
        pending[key] = nil
        fn()
    end)
end

---------------------------------------------------------------------------
-- Configuración: ns:Get("plates.size") / ns:Set("plates.size", 30)
---------------------------------------------------------------------------
function ns:Get(path)
    local node = self.db
    for part in path:gmatch("[^%.]+") do
        if type(node) ~= "table" then return nil end
        node = node[part]
    end
    return node
end

function ns:Set(path, value)
    local node = self.db
    local parts = {}
    for part in path:gmatch("[^%.]+") do parts[#parts + 1] = part end
    for i = 1, #parts - 1 do
        node[parts[i]] = node[parts[i]] or {}
        node = node[parts[i]]
    end
    local last = parts[#parts]
    node[last] = value
    self:Fire("CONFIG", parts[1], last, value)
    self:Fire("CONFIG_" .. parts[1]:upper(), last, value)
end

---------------------------------------------------------------------------
-- CVars: se guardan los valores originales para poder restaurarlos
---------------------------------------------------------------------------
local function CVarExists(name)
    local ok, v = pcall(C_CVar.GetCVar, name)
    return ok and v ~= nil
end

function ns:SetCVar(name, value)
    if not CVarExists(name) then return false end
    if self.db.savedCVars[name] == nil then
        self.db.savedCVars[name] = C_CVar.GetCVar(name)
    end
    if InCombatLockdown() then
        self.cvarQueue = self.cvarQueue or {}
        self.cvarQueue[name] = value
        return false
    end
    local current = C_CVar.GetCVar(name)
    if tostring(current) ~= tostring(value) then
        pcall(C_CVar.SetCVar, name, tostring(value))
    end
    return true
end

function ns:RestoreCVar(name)
    local old = self.db.savedCVars[name]
    if old == nil or not CVarExists(name) then return end
    if InCombatLockdown() then
        self.cvarQueue = self.cvarQueue or {}
        self.cvarQueue[name] = old   -- sustituye cualquier cambio pendiente
        self.db.savedCVars[name] = nil
        return
    end
    if self.cvarQueue then self.cvarQueue[name] = nil end
    pcall(C_CVar.SetCVar, name, tostring(old))
    self.db.savedCVars[name] = nil
end

ns:On("PLAYER_REGEN_ENABLED", function()
    if not ns.cvarQueue then return end
    for name, value in pairs(ns.cvarQueue) do pcall(C_CVar.SetCVar, name, tostring(value)) end
    ns.cvarQueue = nil
end)

---------------------------------------------------------------------------
-- Utilidades varias
---------------------------------------------------------------------------
function ns:Print(msg)
    print("|cffE9B520Quest Radar|r: " .. tostring(msg))
end

function ns.PlaySound(kit)
    if not kit then return end
    pcall(PlaySound, kit, "Master")
end

ns.SOUNDS = {
    progress = SOUNDKIT and SOUNDKIT.U_CHAT_SCROLL_BUTTON,
    objective = SOUNDKIT and SOUNDKIT.IG_QUEST_LIST_OPEN,
    ready = SOUNDKIT and SOUNDKIT.IG_QUEST_LIST_COMPLETE,
    object = SOUNDKIT and SOUNDKIT.MAP_PING,
    zone = SOUNDKIT and SOUNDKIT.UI_MAP_WAYPOINT_SUPER_TRACK_ON,
    click = SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON,
    clickOff = SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_OFF,
}

function ns.Round(v) return math.floor(v + 0.5) end

-- "1234" -> "1,2k"
function ns.Short(n)
    if not n then return "" end
    local function fmt(v, suffix)
        v = math.floor(v * 10 + 0.5) / 10
        local s = (v == math.floor(v)) and string.format("%d", v) or string.format("%.1f", v)
        return (s:gsub("%.", ",")) .. suffix
    end
    if n >= 1000000 then return fmt(n / 1000000, "M") end
    if n >= 1000 then return fmt(n / 1000, "k") end
    return tostring(n)
end

---------------------------------------------------------------------------
-- Módulos
---------------------------------------------------------------------------
ns.modules = {}
function ns:NewModule(name)
    local m = { name = name }
    self.modules[#self.modules + 1] = m
    self[name] = m
    return m
end

-- Datos de cada personaje: misiones seguidas, zonas plegadas y diario de viaje
ns.charDefaults = { tracked = {}, collapsed = {}, journey = {}, stats = {} }

ns:On("ADDON_LOADED", function(_, addon)
    if addon ~= ADDON then return end
    -- Allegro: AllegroDB.qr y AllegroCharDB.qr (copiadas de QuestRadarDB la primera vez)
    local db, char = TS:ModuleDB("qr")
    CopyDefaults(ns.defaults, db)
    ns.db = db
    CopyDefaults(ns.charDefaults, char)
    ns.char = char
    -- migración 1.1: iconos quietos por defecto y nueva opción de zonas en el mapa
    if not db.v11 then
        db.v11 = true
        db.plates.animate = false
        db.minimap.worldMap = nil
    end
    -- Allegro 3.0.2: menos notas en el minimapa (las cercanas primero y sin amontonar)
    if not db.ts302 then
        db.ts302 = true
        -- (ya no hay notas en el minimapa)
    end
    -- Allegro 3.0.3: en el mapa del mundo (M) solo los iconos, sin zonas
    if not db.ts303 then
        db.ts303 = true
        db.minimap.worldMapMode = "NONE"
    end
    -- Allegro 3.0.5: todos los objetos brillan y avisan, y más distancia de aviso
    if not db.ts305 then
        db.ts305 = true
        if db.objects.mode == "QUEST" then db.objects.mode = "ALL" end
        if (db.objects.range or 0) < 40 then db.objects.range = 40 end
    end
    -- Allegro 2.0.0: los objetos cualquiera (sillas, buzones, puertas...) ya no brillan por defecto: solo los de
    -- misión, los cofres y los puntos de recolección de tu profesión («Todos» se puede volver a elegir)
    if not db.ts200 then
        db.ts200 = true
        if db.objects.mode == "ALL" then db.objects.mode = "USEFUL" end
    end
    -- Allegro 3.4: fuera las opciones de cosas que ya no existen (notas del mapa, ventana de
    -- enemigos y las de la flecha que ya no se usan)
    if not db.ts340 then
        db.ts340 = true
        db.mapNotes, db.hunt = nil, nil
        if type(db.arrow) == "table" then
            for k in pairs(db.arrow) do
                if ns.defaults.arrow[k] == nil then db.arrow[k] = nil end
            end
        end
    end
    for _, m in ipairs(ns.modules) do
        if m.OnInit then
            local ok, err = pcall(m.OnInit, m)
            if not ok then TS.ReportError("QR", err, "OnInit") end
        end
    end
end)

ns:On("PLAYER_LOGIN", function()
    ns.playerName = UnitName("player")
    for _, m in ipairs(ns.modules) do
        if m.OnLogin then
            local ok, err = pcall(m.OnLogin, m)
            if not ok then TS.ReportError("QR", err, "OnLogin") end
        end
    end
end)

function ns:ResetSettings()
    -- restaurar CVars antes de borrar
    for name in pairs(self.db.savedCVars) do self:RestoreCVar(name) end
    local db = self.db
    local welcomed, v11 = db.welcomed, db.v11
    wipe(db)
    CopyDefaults(ns.defaults, db)
    db.welcomed, db.v11 = welcomed, v11
    self.db = db
    self:Fire("CONFIG", "all")
    for _, section in ipairs({ "PLATES", "OBJECTS", "MINIMAP", "TOASTS", "ANNOUNCE", "AUTO", "ITEM", "MINIMAPBUTTON",
        "TRACKER", "ARROW", "TOOLTIPS", "PARTY" }) do
        self:Fire("CONFIG_" .. section)
    end
end

---------------------------------------------------------------------------
-- Comandos: /qr  /questradar  /radar
---------------------------------------------------------------------------
-- Allegro: si el addon suelto Quest Radar también está cargado, /qr sigue siendo suyo
local standaloneSlash = SlashCmdList.QUESTRADAR
local slash
SLASH_QUESTRADAR1 = "/qr"
SLASH_QUESTRADAR2 = "/questradar"
SLASH_QUESTRADAR3 = "/radar"
SlashCmdList.QUESTRADAR = function(msg)
    if not TS:IsActive("QR") then
        if standaloneSlash then return standaloneSlash(msg) end
        return TS:ModuleOffMessage("QR")
    end
    slash(msg)
end
slash = function(msg)
    msg = (msg or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
    -- 2.0.0: comandos en inglés; los de español siguen valiendo
    if msg == "" or msg == "options" or msg == "config" or msg == "opciones" then
        ns:ToggleConfig()
    elseif msg == "reset" then
        ns:ResetSettings()
        ns:Print(Tr("Opciones restablecidas."))
    elseif msg == "test" or msg == "prueba" then
        if ns.Toasts then ns.Toasts:Demo() end
    elseif msg == "history" or msg == "historial" or msg == "completadas" then
        ns:OpenJourney("history")
    elseif msg == "journal" or msg == "journey" or msg == "diario" then
        ns:OpenJourney()
    elseif msg == "tracker" or msg == "rastreador" then
        ns:Set("tracker.enabled", not ns.db.tracker.enabled)
    elseif msg == "arrow" or msg == "flecha" then
        if ns.Arrow then ns.Arrow:Clear() end
    elseif msg == "version" or msg == "versión" then
        if ns.Version then ns.Version:Report() end
    elseif msg:match("^objects") or msg:match("^objetos") then
        local arg = msg:match("^%S+%s+(%S+)")
        local map = { quest = "QUEST", quests = "QUEST", useful = "USEFUL", all = "ALL", none = "NONE",
            misiones = "QUEST", utiles = "USEFUL", ["útiles"] = "USEFUL", todos = "ALL", ninguno = "NONE" }
        if map[arg] then
            ns:Set("objects.mode", map[arg])
            ns:Print(Tr("Brillo en objetos: ") .. (ns.Objects and ns.Objects.ModeText and ns.Objects.ModeText(map[arg]) or arg))
        else
            ns:Print(Tr("Uso: /qr objects quest | useful | all | none"))
        end
    else
        ns:Print(Tr("Comandos: /qr (opciones), /qr journal, /qr history, /qr tracker, /qr arrow (quitar la flecha), /qr version, /qr test, /qr objects quest|useful|all|none, /qr reset"))
    end
end

ns.Slash = slash

-- Botón en el compartimento de addons (minimapa). Allegro tiene su propia entrada; estas
-- funciones globales se mantienen por compatibilidad sin pisar las del addon suelto.
TS.DefineGlobal("QuestRadar_OnCompartmentClick", function()
    ns:ToggleConfig()
end)
TS.DefineGlobal("QuestRadar_OnCompartmentEnter", function(_, button)
    GameTooltip:SetOwner(button or UIParent, "ANCHOR_LEFT")
    GameTooltip:SetText("Quest Radar")
    GameTooltip:AddLine(Tr("Clic: abrir opciones"), 0.8, 0.8, 0.8)
    GameTooltip:Show()
end)
TS.DefineGlobal("QuestRadar_OnCompartmentLeave", function()
    GameTooltip:Hide()
end)

-- Textos de atajos de teclado (Bindings.xml): se vuelven a poner cuando se sabe el idioma de Allegro
local function Bindings()
    BINDING_HEADER_QUESTRADAR = "Quest Radar"
    _G["BINDING_NAME_CLICK QuestRadarItemButton:LeftButton"] = Tr("Usar objeto de misión")
    BINDING_NAME_QUESTRADAR_TOGGLE = Tr("Abrir / cerrar opciones")
    BINDING_NAME_QUESTRADAR_OBJECTS = Tr("Cambiar brillo de objetos")
    BINDING_NAME_QUESTRADAR_JOURNEY = Tr("Abrir diario y misiones por zona")
    BINDING_NAME_QUESTRADAR_TRACKER = Tr("Mostrar / ocultar el rastreador")
end
Bindings()
TS:Listen("SUITE_LOADED", Bindings, "CORE")
