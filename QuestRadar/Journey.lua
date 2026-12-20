-- Quest Radar · diario de viaje
--   Guarda cada misión aceptada, terminada, entregada o abandonada y cada nivel subido.
local _, TS = ...; local ns = TS.QR
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local JR = ns:NewModule("Journey")
local UI, C, QD

local MAX_ENTRIES = 3000
local win, tabs, panes = nil, nil, {}

---------------------------------------------------------------------------
-- Registro del diario
---------------------------------------------------------------------------
local turnedIn = {}      -- questID -> momento (para distinguir entregar de abandonar)
local prevQuests         -- questID -> título, del registro anterior
local OnQuestData        -- (definida con el historial, más abajo)

-- títulos de misiones ya vistas (la tabla puede no existir tras /qr reset o con datos antiguos)
local function QuestNames()
    local db = ns.db
    if type(db.questNames) ~= "table" then db.questNames = {} end
    return db.questNames
end

function JR:Record(kind, questID, title, extra)
    local list = ns.char.journey
    local e = { t = time(), e = kind, q = questID, n = title, l = UnitLevel("player") }
    if extra then for k, v in pairs(extra) do e[k] = v end end
    list[#list + 1] = e
    while #list > MAX_ENTRIES do table.remove(list, 1) end
    local st = ns.char.stats
    st[kind] = (st[kind] or 0) + 1
    ns:Fire("JOURNEY_UPDATED")
end

local function OnQuestsUpdated()
    local now = {}
    for _, q in ipairs(QD.list) do
        if not q.isWorld and not q.isHidden then now[q.id] = q.title end
    end
    if prevQuests then
        for id, title in pairs(prevQuests) do
            if not now[id] then
                C_Timer.After(1, function()
                    if turnedIn[id] then return end
                    -- sigue en el registro (por ejemplo, bajo una cabecera plegada)
                    if C_QuestLog and C_QuestLog.IsOnQuest then
                        local ok, on = pcall(C_QuestLog.IsOnQuest, id)
                        if ok and on then return end
                    end
                    JR:Record("abandon", id, title)
                end)
            end
        end
    end
    prevQuests = now
end

function JR:OnLogin()
    UI, C, QD = ns.UI, ns.UI.C, ns.QuestData
    -- apuntes con el formato antiguo ({ kind, id }): al de ahora ({ e, q })
    for _, e in ipairs(ns.char.journey) do
        if type(e) == "table" then
            if e.e == nil then e.e = e.kind or "accept" end
            if e.q == nil then e.q = e.id end
            if type(e.t) ~= "number" then e.t = 0 end
        end
    end
    ns:Listen("QUESTS_UPDATED", OnQuestsUpdated)
    ns:On("QUEST_ACCEPTED", function(_, a, b)
        local id = b or a
        if not id then return end
        C_Timer.After(0.6, function()
            local q = QD:GetQuest(id)
            if q and (q.isWorld or q.isTask) then return end
            JR:Record("accept", id, q and q.title, { z = GetRealZoneText and GetRealZoneText() })
        end)
    end)
    ns:On("QUEST_TURNED_IN", function(_, id, xp, money)
        if not id then return end
        turnedIn[id] = GetTime()
        local q = QD.quests[id]
        local title = (q and q.title) or (prevQuests and prevQuests[id])
        if q and (q.isWorld or q.isTask) then return end
        if title then QuestNames()[id] = title end
        JR:Record("turnin", id, title, { x = ns.Safe(xp), m = ns.Safe(money) })
    end)
    ns:Listen("QUEST_READY", function(q) JR:Record("ready", q.id, q.title) end)
    ns:On("PLAYER_LEVEL_UP", function(_, level)
        JR:Record("level", nil, nil, { l = level, z = GetRealZoneText and GetRealZoneText() })
    end)
    ns:On("QUEST_DATA_LOAD_RESULT", function(...) OnQuestData(...) end)
    ns:Listen("JOURNEY_UPDATED", function()
        if win and win:IsShown() and tabs.current == "journey" then panes.journey:Update() end
        local pages = TS.JournalPages
        if pages then pages.RefreshIfShown("JOURNAL") end
    end)
end

---------------------------------------------------------------------------
-- Utilidades de texto
---------------------------------------------------------------------------
local MONTHS = { "enero", "febrero", "marzo", "abril", "mayo", "junio", "julio", "agosto",
    "septiembre", "octubre", "noviembre", "diciembre" }
local MONTHS_EN = { "January", "February", "March", "April", "May", "June", "July", "August",
    "September", "October", "November", "December" }
local function DayLabel(t)
    local d = date("*t", t)
    local today = date("*t")
    if d.year == today.year and d.yday == today.yday then return Tr("Hoy") end
    local y = date("*t", time() - 86400)
    if d.year == y.year and d.yday == y.yday then return Tr("Ayer") end
    if TS.lang == "en" then -- 2.0.0: «December 20» (y el año si no es este)
        return MONTHS_EN[d.month] .. " " .. d.day .. (d.year ~= today.year and (", " .. d.year) or "")
    end
    return d.day .. " de " .. MONTHS[d.month] .. (d.year ~= today.year and (" de " .. d.year) or "")
end

local function Money(copper)
    if not copper or copper <= 0 then return nil end
    local g, s, c = math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100
    local o, p = "o", "p"
    if TS.lang == "en" then o, p = "g", "s" end -- 2.0.0: oro y plata en inglés
    if g > 0 then return g .. o .. " " .. s .. p end
    if s > 0 then return s .. p .. " " .. c .. "c" end
    return c .. "c"
end

local ENTRY = {
    accept = { icon = "quest", text = "Aceptada", color = { 0.95, 0.95, 0.97 } },
    ready = { icon = "i_check", text = "Terminada", color = { 0.3, 0.85, 0.45 } },
    turnin = { icon = "turnin", text = "Entregada", color = { 0.91, 0.71, 0.13 } },
    abandon = { icon = "abandon", text = "Abandonada", color = { 0.6, 0.62, 0.68 } },
    level = { icon = "levelup", text = "Nivel", color = { 0.3, 0.85, 0.45 } },
}

local function QuestTitle(id)
    local q = id and QD.quests[id]
    return q and q.title or "?"
end

-- Entradas del diario, de la más reciente a la más antigua, con una cabecera { day = texto, t = momento }
-- al empezar cada día. filter: "ALL", "QUESTS" o "LEVELS"; search: parte del nombre de la misión o de la zona
function JR:Entries(filter, search, dayLabel)
    filter = filter or "ALL"
    search = search and search ~= "" and search:lower() or nil
    local items, lastDay = {}, nil
    local src = ns.char.journey
    for i = #src, 1, -1 do
        local e = src[i]
        local show = filter == "ALL" or (filter == "LEVELS" and e.e == "level") or (filter == "QUESTS" and e.e ~= "level")
        if show and search then
            local n = (e.n or (e.q and QuestNames()[e.q]) or ""):lower()
            show = n:find(search, 1, true) ~= nil or (e.z and e.z:lower():find(search, 1, true) ~= nil)
                or (e.q and tostring(e.q) == search) or false
        end
        if show then
            local day = (dayLabel or DayLabel)(e.t)
            if day ~= lastDay then
                items[#items + 1] = { day = day, t = e.t }
                lastDay = day
            end
            items[#items + 1] = e
        end
    end
    return items
end

-- Lo de hoy: misiones entregadas, experiencia y dinero de misiones, niveles
function JR:Today()
    local t = date("*t", time())
    local start = time({ year = t.year, month = t.month, day = t.day, hour = 0 })
    local out = { turnin = 0, xp = 0, money = 0, level = 0 }
    local src = ns.char.journey
    for i = #src, 1, -1 do
        local e = src[i]
        if (e.t or 0) < start then break end
        if e.e == "turnin" then
            out.turnin = out.turnin + 1
            out.xp = out.xp + (tonumber(e.x) or 0)
            out.money = out.money + (tonumber(e.m) or 0)
        elseif e.e == "level" then
            out.level = out.level + 1
        end
    end
    return out
end

JR.QuestTitle = function(id) return QuestTitle(id) end
JR.QuestNames = QuestNames

---------------------------------------------------------------------------
-- Pestaña: diario
---------------------------------------------------------------------------
local function BuildJourney(p)
    local cards = {}
    local defs = {
        { "turnin", Tr("Entregadas"), "turnin" },
        { "accept", Tr("Aceptadas"), "quest" },
        { "abandon", Tr("Abandonadas"), "abandon" },
        { "level", Tr("Niveles subidos"), "levelup" },
    }
    for i, d in ipairs(defs) do
        local c = CreateFrame("Frame", nil, p, "BackdropTemplate")
        UI.Backdrop(c, C.panel, C.border)
        c:SetSize(10, 52)
        c.icon = c:CreateTexture(nil, "ARTWORK")
        c.icon:SetTexture(ns.MEDIA .. d[3])
        c.icon:SetSize(26, 26)
        c.icon:SetPoint("LEFT", 12, 0)
        c.num = UI.Font(c, 18, C.text)
        c.num:SetPoint("TOPLEFT", c.icon, "TOPRIGHT", 10, 4)
        c.label = UI.Font(c, 10, C.muted)
        c.label:SetPoint("TOPLEFT", c.num, "BOTTOMLEFT", 0, -2)
        c.label:SetText(d[2])
        c.key = d[1]
        cards[i] = c
    end
    p:SetScript("OnSizeChanged", function(self, w)
        local cw = (w - 40 - 3 * 10) / 4
        for i, c in ipairs(cards) do
            c:ClearAllPoints()
            c:SetPoint("TOPLEFT", 20 + (i - 1) * (cw + 10), -14)
            c:SetWidth(cw)
        end
    end)

    local filter = "ALL"
    local seg = UI.Segmented(p, Tr("Mostrar"), nil, {
        { value = "ALL", text = Tr("Todo") },
        { value = "QUESTS", text = Tr("Misiones") },
        { value = "LEVELS", text = Tr("Niveles") },
    }, function() return filter end, function(v) filter = v p:Update() end)
    seg:SetPoint("TOPLEFT", 10, -76)
    seg:SetPoint("TOPRIGHT", -10, -76)

    local list = UI.List(p, 26, function(row)
        row.icon = row:CreateTexture(nil, "ARTWORK")
        row.icon:SetSize(18, 18)
        row.icon:SetPoint("LEFT", 16, 0)
        row.time = UI.Font(row, 11, C.muted)
        row.time:SetPoint("LEFT", 42, 0)
        row.text = UI.Font(row, 12, C.text)
        row.text:SetPoint("LEFT", 86, 0)
        row.text:SetPoint("RIGHT", -120, 0)
        row.text:SetWordWrap(false)
        row.right = UI.Font(row, 11, C.accent)
        row.right:SetPoint("RIGHT", -12, 0)
        row.right:SetJustifyH("RIGHT")
        row.day = UI.Font(row, 11, C.accent)
        row.day:SetPoint("BOTTOMLEFT", 14, 4)
        row.line = UI.Solid(row, "ARTWORK", C.border)
        row.line:SetHeight(1)
        row.line:SetPoint("LEFT", row.day, "RIGHT", 8, 0)
        row.line:SetPoint("RIGHT", -12, 0)
        row:SetScript("OnEnter", function(self)
            local e = self.item
            if not e or e.day or not e.q then return end
            TS.Wowhead:Hover("quest", e.q, e.n)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(e.n or QuestTitle(e.q), 1, 0.82, 0)
            GameTooltip:AddLine(date(Tr("%d/%m/%Y %H:%M"), e.t) .. Tr("  ·  nivel ") .. (e.l or "?"), 0.8, 0.8, 0.8)
            if e.z then GameTooltip:AddLine(e.z, 0.6, 0.62, 0.68) end
            if QD.quests[e.q] then GameTooltip:AddLine(Tr("Clic: flecha hasta el objetivo"), 0.45, 0.8, 1) end
            GameTooltip:AddLine(TS.L.WH_CTRL, 0.45, 0.8, 1)
            GameTooltip:Show()
        end)
        row:SetScript("OnLeave", function() TS.Wowhead:Hover(nil) GameTooltip:Hide() end)
        row:SetScript("OnClick", function(self)
            local e = self.item
            if not (e and e.q) then return end
            if TS.Wowhead:CtrlClick("quest", e.q, e.n) then return end
            if QD.quests[e.q] then ns.Arrow:PointToQuest(e.q) end
        end)
    end, function(row, e)
        local isDay = e.day ~= nil
        row.day:SetShown(isDay)
        row.line:SetShown(isDay)
        row.icon:SetShown(not isDay)
        row.time:SetShown(not isDay)
        row.text:SetShown(not isDay)
        row.right:SetShown(not isDay)
        row.hl:SetShown(not isDay)
        if isDay then
            row.day:SetText(TS.Upper(e.day))
            return
        end
        local d = ENTRY[e.e] or ENTRY.accept
        row.icon:SetTexture(ns.MEDIA .. d.icon)
        row.time:SetText(date("%H:%M", e.t))
        local text
        if e.e == "level" then
            text = Tr("¡Has subido al nivel ") .. (e.l or "?") .. "!" .. (e.z and ("  ·  " .. e.z) or "")
        else
            text = Tr(d.text) .. ": " .. (e.n or QuestTitle(e.q))
        end
        row.text:SetText(text)
        row.text:SetTextColor(unpack(d.color))
        local right = {}
        if e.x and e.x > 0 then right[#right + 1] = "+" .. ns.Short(e.x) .. Tr(" PX") end
        local m = Money(e.m)
        if m then right[#right + 1] = m end
        row.right:SetText(table.concat(right, "  "))
    end)
    list:SetPoint("TOPLEFT", 10, -134)
    list:SetPoint("BOTTOMRIGHT", -10, 10)
    list.empty:SetText(Tr("Aún no hay nada en tu diario. ¡Acepta una misión!"))

    function p:Update()
        local st = ns.char.stats
        for _, c in ipairs(cards) do c.num:SetText(st[c.key] or 0) end
        list:SetItems(JR:Entries(filter), true)
    end
end

---------------------------------------------------------------------------
-- Historial de misiones completadas (retroactivo)
--   El juego recuerda todas las misiones que ha completado el personaje, también las de antes
--   de instalar el addon. Las que entregaste con el addon llevan fecha, nivel y recompensa;
--   del resto solo se conoce que están hechas (el juego no guarda cuándo).
---------------------------------------------------------------------------
local titleFailed = {}   -- misiones sin título (marcas internas del juego): no se muestran

local function CompletedIDs()
    local ids = {}
    if C_QuestLog and C_QuestLog.GetAllCompletedQuestIDs then
        local ok, list = pcall(C_QuestLog.GetAllCompletedQuestIDs)
        if ok and type(list) == "table" then for _, id in ipairs(list) do ids[id] = true end end
    elseif GetQuestsCompleted then
        local ok, list = pcall(GetQuestsCompleted)
        if ok and type(list) == "table" then for id in pairs(list) do ids[id] = true end end
    end
    return ids
end

-- Título de una misión: memoria del addon > juego (si aún no lo tiene, se le pide)
local function HistoryTitle(id)
    local cache = QuestNames()
    if cache[id] then return cache[id] end
    local t = TS.API.GetQuestTitle(id)
    if type(t) == "string" and t ~= "" then
        cache[id] = t
        return t
    end
    if not titleFailed[id] and C_QuestLog and C_QuestLog.RequestLoadQuestByID then
        pcall(C_QuestLog.RequestLoadQuestByID, id)
    end
    return nil
end
JR.HistoryTitle = HistoryTitle

-- Lista del historial: primero las entregadas con el addon (más recientes arriba) y después
-- las anteriores, de la más nueva a la más antigua según su número de misión.
-- Devuelve filas, total completadas, con fecha
function JR:History(search)
    local done = CompletedIDs()
    local dated, seen = {}, {}
    local src = ns.char.journey
    for i = #src, 1, -1 do
        local e = src[i]
        if e.e == "turnin" and e.q and not seen[e.q] then
            seen[e.q] = true
            if e.n then QuestNames()[e.q] = QuestNames()[e.q] or e.n end
            dated[#dated + 1] = { q = e.q, n = e.n, t = e.t, l = e.l, x = e.x, m = e.m }
        end
    end
    local old = {}
    for id in pairs(done) do
        if not seen[id] and not titleFailed[id] then old[#old + 1] = { q = id } end
    end
    table.sort(old, function(a, b) return a.q > b.q end)
    local total = #dated + #old
    search = search and search ~= "" and search:lower() or nil
    local function match(r)
        if not search then return true end
        if tostring(r.q) == search then return true end
        local n = r.n or QuestNames()[r.q]
        return n and n:lower():find(search, 1, true) ~= nil
    end
    local rows = {}
    if #dated > 0 then
        local first = true
        for _, r in ipairs(dated) do
            if match(r) then
                if first then rows[#rows + 1] = { day = Tr("Entregadas con el addon"), key = "with" } first = false end
                rows[#rows + 1] = r
            end
        end
    end
    local first = true
    for _, r in ipairs(old) do
        if match(r) then
            if first then rows[#rows + 1] = { day = Tr("Antes de instalar el addon"), key = "before" } first = false end
            rows[#rows + 1] = r
        end
    end
    return rows, total, #dated
end

local function BuildHistory(p)
    local search = ""
    p.summary = UI.Font(p, 12, C.text)
    p.summary:SetPoint("TOPLEFT", 20, -18)
    p.note = UI.Font(p, 10, C.muted)
    p.note:SetPoint("TOPLEFT", 20, -38)
    p.note:SetPoint("RIGHT", -230, 0)
    p.note:SetJustifyH("LEFT")
    p.note:SetWordWrap(false)
    p.note:SetText(Tr("El juego no guarda cuándo completaste las misiones antiguas: solo que están hechas."))
    local box = UI.EditBox(p, 200, Tr("Buscar por nombre o número"), function(text)
        search = text or ""
        p:Update()
    end)
    box:SetPoint("TOPRIGHT", -16, -16)

    local list = UI.List(p, 24, function(row)
        row.icon = row:CreateTexture(nil, "ARTWORK")
        row.icon:SetSize(16, 16)
        row.icon:SetPoint("LEFT", 16, 0)
        row.icon:SetTexture(ns.MEDIA .. "turnin")
        row.text = UI.Font(row, 12, C.text)
        row.text:SetPoint("LEFT", 42, 0)
        row.text:SetPoint("RIGHT", -230, 0)
        row.text:SetWordWrap(false)
        row.right = UI.Font(row, 11, C.muted)
        row.right:SetPoint("RIGHT", -12, 0)
        row.right:SetJustifyH("RIGHT")
        row.day = UI.Font(row, 11, C.accent)
        row.day:SetPoint("BOTTOMLEFT", 14, 4)
        row.line = UI.Solid(row, "ARTWORK", C.border)
        row.line:SetHeight(1)
        row.line:SetPoint("LEFT", row.day, "RIGHT", 8, 0)
        row.line:SetPoint("RIGHT", -12, 0)
        row:SetScript("OnEnter", function(self)
            local e = self.item
            if not e or e.day then return end
            TS.Wowhead:Hover("quest", e.q, e.n or QuestNames()[e.q])
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(e.n or QuestNames()[e.q] or (Tr("Misión n.º ") .. e.q), 1, 0.82, 0)
            GameTooltip:AddLine(Tr("Misión n.º ") .. e.q, 0.6, 0.62, 0.68)
            if e.t then
                GameTooltip:AddLine(date(Tr("%d/%m/%Y %H:%M"), e.t) .. Tr("  ·  nivel ") .. (e.l or "?"), 0.8, 0.8, 0.8)
            else
                GameTooltip:AddLine(Tr("Completada antes de instalar el addon (sin fecha)"), 0.8, 0.8, 0.8)
            end
            GameTooltip:AddLine(Tr("Clic: ver en Wowhead"), 0.45, 0.8, 1)
            GameTooltip:Show()
        end)
        row:SetScript("OnLeave", function() TS.Wowhead:Hover(nil) GameTooltip:Hide() end)
        row:SetScript("OnClick", function(self)
            local e = self.item
            if e and e.q and not e.day then TS.Wowhead:Open("quest", e.q, e.n or QuestNames()[e.q]) end
        end)
    end, function(row, e)
        local isDay = e.day ~= nil
        row.day:SetShown(isDay)
        row.line:SetShown(isDay)
        row.icon:SetShown(not isDay)
        row.text:SetShown(not isDay)
        row.right:SetShown(not isDay)
        row.hl:SetShown(not isDay)
        if isDay then
            row.day:SetText(TS.Upper(e.day))
            return
        end
        local title = e.n or HistoryTitle(e.q)
        row.text:SetText(title or (Tr("Misión n.º ") .. e.q .. Tr("  (cargando el nombre…)")))
        if title then row.text:SetTextColor(unpack(C.text)) else row.text:SetTextColor(unpack(C.muted)) end
        local right = {}
        if e.t then right[#right + 1] = date("%d/%m/%Y", e.t) end
        if e.l then right[#right + 1] = Tr("nivel ") .. e.l end
        if e.x and e.x > 0 then right[#right + 1] = "+" .. ns.Short(e.x) .. Tr(" PX") end
        row.right:SetText(table.concat(right, "  ·  "))
    end)
    list:SetPoint("TOPLEFT", 10, -60)
    list:SetPoint("BOTTOMRIGHT", -10, 10)
    list.empty:SetText(Tr("No hay misiones completadas que mostrar."))

    function p:Update(keepScroll)
        local rows, total, dated = JR:History(search)
        p.summary:SetText(string.format(Tr("%d misiones completadas  ·  %d con fecha  ·  %d anteriores al addon"),
            total, dated, total - dated))
        list:SetItems(rows, not keepScroll)
    end
end

-- Los nombres llegan del servidor poco a poco: se refresca la lista (como mucho 2 veces por segundo)
local historyRefresh = false
local function historyShown()
    local pages = TS.JournalPages
    return (win and win:IsShown() and tabs.current == "history") or (pages and pages.Shown("HISTORY"))
end
OnQuestData = function(_, id, success)
    if success == false and id then titleFailed[id] = true end
    if historyRefresh or not historyShown() then return end
    historyRefresh = true
    C_Timer.After(0.5, function()
        historyRefresh = false
        if win and win:IsShown() and tabs.current == "history" then panes.history:Update(true) end
        local pages = TS.JournalPages
        if pages then pages.RefreshIfShown("HISTORY", true) end
    end)
end

---------------------------------------------------------------------------
-- Ventana
---------------------------------------------------------------------------
local function Build()
    win = UI.Window("QuestRadarJourney", Tr("Diario de misiones"), 760, 540)
    local area = CreateFrame("Frame", nil, win)
    area:SetPoint("TOPLEFT", 1, -88)
    area:SetPoint("BOTTOMRIGHT", -1, 1)
    local f = CreateFrame("Frame", nil, area)
    f:SetAllPoints()
    f:Hide()
    panes.journey = f
    BuildJourney(f)
    local h = CreateFrame("Frame", nil, area)
    h:SetAllPoints()
    h:Hide()
    panes.history = h
    BuildHistory(h)
    tabs = UI.Tabs(win, {
        { key = "journey", text = Tr("Mi diario"), icon = ns.MEDIA .. "i_journey" },
        { key = "history", text = Tr("Historial completo"), icon = ns.MEDIA .. "i_check" },
    }, function(key)
        for k, pane in pairs(panes) do pane:SetShown(k == key) end
        panes[key]:Update()
        TS:Send("SUITE_WINDOW_TAB", "QuestRadarJourney", win)
    end)
    tabs:SetPoint("TOPLEFT", 0, -53)
    tabs:SetPoint("TOPRIGHT", 0, -53)
    local line = UI.Solid(win, "ARTWORK", C.border)
    line:SetPoint("TOPLEFT", 1, -87)
    line:SetPoint("TOPRIGHT", -1, -87)
    line:SetHeight(1)
    win:Hide()
end

-- Pestaña abierta ("journey" o "history"): la ventana única la usa para saber en qué página está
function ns:JourneyTab() return tabs and tabs.current end

-- Con la ventana única encendida abre (o cierra) su página Diario o Historial; si no, la ventana suelta
function ns:OpenJourney(tab)
    tab = (tab == "history") and "history" or "journey"
    if TS.Shell and TS.Shell:Route(tab == "history" and "HISTORY" or "JOURNAL", true) then return end
    if not win then Build() end
    if win:IsShown() and tabs.current == tab then
        win:Hide()
        return
    end
    win:Show()
    tabs:Select(tab)
end

TS.DefineGlobal("QuestRadar_ToggleJourney", function() ns:OpenJourney("journey") end)
TS.DefineGlobal("QuestRadar_ToggleTracker", function() ns:Set("tracker.enabled", not ns.db.tracker.enabled) end)
