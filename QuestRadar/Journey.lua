-- Quest Radar · diario de viaje, misiones por zona y buscador
--   Diario: guarda cada misión aceptada, terminada, entregada o abandonada y cada nivel subido.
--   Por zona: todas las misiones de una zona, separadas en disponibles, en curso, hechas...
--   Buscar: busca misiones, personajes y objetos en la base de datos de Questie.
local _, TS = ...; local ns = TS.QR
local JR = ns:NewModule("Journey")
local UI, C, QD, DB

local MAX_ENTRIES = 3000
local win, tabs, panes = nil, nil, {}

---------------------------------------------------------------------------
-- Registro del diario
---------------------------------------------------------------------------
local turnedIn = {}      -- questID -> momento (para distinguir entregar de abandonar)
local prevQuests         -- questID -> título, del registro anterior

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
                    if DB and DB.ready and DB:IsCompleted(id) then return end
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
    UI, C, QD, DB = ns.UI, ns.UI.C, ns.QuestData, ns.Database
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
        if not title and DB and DB.ready then title = DB:QuestName(id) end
        if q and (q.isWorld or q.isTask) then return end
        JR:Record("turnin", id, title, { x = ns.Safe(xp), m = ns.Safe(money) })
    end)
    ns:Listen("QUEST_READY", function(q) JR:Record("ready", q.id, q.title) end)
    ns:On("PLAYER_LEVEL_UP", function(_, level)
        JR:Record("level", nil, nil, { l = level, z = GetRealZoneText and GetRealZoneText() })
    end)
    ns:Listen("JOURNEY_UPDATED", function()
        if win and win:IsShown() and tabs.current == "journey" then panes.journey:Update() end
    end)
end

---------------------------------------------------------------------------
-- Utilidades de texto
---------------------------------------------------------------------------
local MONTHS = { "enero", "febrero", "marzo", "abril", "mayo", "junio", "julio", "agosto",
    "septiembre", "octubre", "noviembre", "diciembre" }
local function DayLabel(t)
    local d = date("*t", t)
    local today = date("*t")
    if d.year == today.year and d.yday == today.yday then return "Hoy" end
    local y = date("*t", time() - 86400)
    if d.year == y.year and d.yday == y.yday then return "Ayer" end
    return d.day .. " de " .. MONTHS[d.month] .. (d.year ~= today.year and (" de " .. d.year) or "")
end

local function Money(copper)
    if not copper or copper <= 0 then return nil end
    local g, s, c = math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100
    if g > 0 then return g .. "o " .. s .. "p" end
    if s > 0 then return s .. "p " .. c .. "c" end
    return c .. "c"
end

local ENTRY = {
    accept = { icon = "quest", text = "Aceptada", color = { 0.95, 0.95, 0.97 } },
    ready = { icon = "i_check", text = "Terminada", color = { 0.3, 0.85, 0.45 } },
    turnin = { icon = "turnin", text = "Entregada", color = { 0.91, 0.71, 0.13 } },
    abandon = { icon = "abandon", text = "Abandonada", color = { 0.6, 0.62, 0.68 } },
    level = { icon = "levelup", text = "Nivel", color = { 0.3, 0.85, 0.45 } },
}

local REASONS = {
    level = "requiere más nivel", race = "no es para tu raza", class = "no es para tu clase",
    pre = "antes hay que hacer otra", chain = "ya no está disponible", event = "solo durante un evento",
    other = "tiene requisitos especiales", done = "ya la hiciste", active = "en tu registro",
}

local function QuestTitle(id)
    return (QD.quests[id] and QD.quests[id].title) or DB:QuestName(id)
end

local function Where(key)
    local spawns = DB:SourceSpawns(key)
    local m = DB:FirstPoint(spawns)
    local info = m and C_Map.GetMapInfo and C_Map.GetMapInfo(m)
    return info and info.name
end

local function NoDB(parent)
    local f = UI.Font(parent, 13, C.muted)
    f:SetPoint("TOPLEFT", 30, -40)
    f:SetPoint("RIGHT", -30, 0)
    f:SetWordWrap(true)
    f:SetText("Esta parte necesita la base de datos de Questie.\n\nInstala el addon |cffE9B520QuestieDB|r (viene junto a Questie) y actívalo. " ..
        "No hace falta tener Questie activado: Quest Radar solo usa su base de datos.")
    return f
end

---------------------------------------------------------------------------
-- Pestaña: diario
---------------------------------------------------------------------------
local function BuildJourney(p)
    local cards = {}
    local defs = {
        { "turnin", "Entregadas", "turnin" },
        { "accept", "Aceptadas", "quest" },
        { "abandon", "Abandonadas", "abandon" },
        { "level", "Niveles subidos", "levelup" },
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
    local seg = UI.Segmented(p, "Mostrar", nil, {
        { value = "ALL", text = "Todo" },
        { value = "QUESTS", text = "Misiones" },
        { value = "LEVELS", text = "Niveles" },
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
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(e.n or QuestTitle(e.q), 1, 0.82, 0)
            GameTooltip:AddLine(date("%d/%m/%Y %H:%M", e.t) .. "  ·  nivel " .. (e.l or "?"), 0.8, 0.8, 0.8)
            if e.z then GameTooltip:AddLine(e.z, 0.6, 0.62, 0.68) end
            if DB.ready then GameTooltip:AddLine("Clic: ver en el buscador", 0.45, 0.8, 1) end
            GameTooltip:Show()
        end)
        row:SetScript("OnLeave", function() GameTooltip:Hide() end)
        row:SetScript("OnClick", function(self)
            local e = self.item
            if e and e.q and DB.ready then ns:OpenJourney("search", tostring(e.q)) end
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
            row.day:SetText(e.day:upper())
            return
        end
        local d = ENTRY[e.e] or ENTRY.accept
        row.icon:SetTexture(ns.MEDIA .. d.icon)
        row.time:SetText(date("%H:%M", e.t))
        local text
        if e.e == "level" then
            text = "¡Has subido al nivel " .. (e.l or "?") .. "!" .. (e.z and ("  ·  " .. e.z) or "")
        else
            text = d.text .. ": " .. (e.n or (e.q and DB.ready and DB:QuestName(e.q)) or "?")
        end
        row.text:SetText(text)
        row.text:SetTextColor(unpack(d.color))
        local right = {}
        if e.x and e.x > 0 then right[#right + 1] = "+" .. ns.Short(e.x) .. " PX" end
        local m = Money(e.m)
        if m then right[#right + 1] = m end
        row.right:SetText(table.concat(right, "  "))
    end)
    list:SetPoint("TOPLEFT", 10, -134)
    list:SetPoint("BOTTOMRIGHT", -10, 10)
    list.empty:SetText("Aún no hay nada en tu diario. ¡Acepta una misión!")

    function p:Update()
        local st = ns.char.stats
        for _, c in ipairs(cards) do c.num:SetText(st[c.key] or 0) end
        local items, lastDay = {}, nil
        local src = ns.char.journey
        for i = #src, 1, -1 do
            local e = src[i]
            local show = filter == "ALL" or (filter == "LEVELS" and e.e == "level") or (filter == "QUESTS" and e.e ~= "level")
            if show then
                local day = DayLabel(e.t)
                if day ~= lastDay then
                    items[#items + 1] = { day = day }
                    lastDay = day
                end
                items[#items + 1] = e
            end
        end
        list:SetItems(items, true)
    end
end

---------------------------------------------------------------------------
-- Pestaña: misiones por zona
---------------------------------------------------------------------------
local GROUPS = {
    { key = "active", text = "En tu registro", icon = "interact" },
    { key = "available", text = "Disponibles", icon = "quest" },
    { key = "later", text = "Más adelante", icon = "available_low" },
    { key = "done", text = "Completadas", icon = "turnin" },
    { key = "closed", text = "No disponibles", icon = "abandon" },
}

local function ShowQuestTooltip(owner, id)
    GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
    local qLevel, req = DB:QuestLevel(id)
    GameTooltip:SetText((qLevel and qLevel > 0 and ("[" .. qLevel .. "] ") or "") .. QuestTitle(id), 1, 0.82, 0)
    local ok, why = DB:CheckQuest(id)
    if ok then
        GameTooltip:AddLine("Disponible", 0.3, 0.85, 0.45)
    elseif why then
        local txt = REASONS[why] or why
        if why == "level" and req then txt = "Requiere nivel " .. req end
        GameTooltip:AddLine(txt:sub(1, 1):upper() .. txt:sub(2), 0.85, 0.6, 0.3)
    end
    local s = DB:Starters(id)[1]
    if s then
        local where = Where(s)
        GameTooltip:AddLine("Empieza: " .. (DB:SourceName(s) or "?") .. (where and (" (" .. where .. ")") or ""), 0.9, 0.9, 0.9)
    elseif DB:StartItem(id) then
        GameTooltip:AddLine("Empieza con un objeto: " .. (DB:Item(DB:StartItem(id), "name") or "?"), 0.9, 0.9, 0.9)
    end
    local f = DB:Finishers(id)[1]
    if f then
        local where = Where(f)
        GameTooltip:AddLine("Entrega: " .. (DB:SourceName(f) or "?") .. (where and (" (" .. where .. ")") or ""), 0.9, 0.9, 0.9)
    end
    local xp = DB:QuestXP(id)
    if xp and xp > 0 then GameTooltip:AddLine("Experiencia: " .. ns.Short(xp) .. " PX", 0.55, 0.75, 1) end
    GameTooltip:AddLine("ID " .. id, 0.5, 0.5, 0.55)
    GameTooltip:AddLine(" ")
    GameTooltip:AddLine("Clic: flecha hasta quien la da   ·   Clic derecho: detalles", 0.45, 0.8, 1)
    GameTooltip:Show()
end

local function PointToStart(id)
    local q = QD.quests[id]
    if q then ns.Arrow:PointToQuest(id) return end
    local keys = DB:IsCompleted(id) and DB:Finishers(id) or DB:Starters(id)
    for _, key in ipairs(keys) do
        local m, x, y = DB:FirstPoint(DB:SourceSpawns(key))
        if m then
            ns.Arrow:SetTarget(m, x, y, DB:SourceName(key) or QuestTitle(id), id)
            return
        end
    end
    ns:Print("No se sabe dónde empieza esta misión.")
end

local function BuildZone(p)
    if not DB.lib then NoDB(p) p.Update = function() end return end
    local selected
    local zoneList = UI.List(p, 26, function(row)
        row.text = UI.Font(row, 12, C.text)
        row.text:SetPoint("LEFT", 12, 0)
        row.text:SetPoint("RIGHT", -40, 0)
        row.text:SetWordWrap(false)
        row.count = UI.Font(row, 11, C.muted)
        row.count:SetPoint("RIGHT", -6, 0)
        row.sel = UI.Solid(row, "BACKGROUND", C.panel2)
        row.sel:SetAllPoints()
        row.bar = UI.Solid(row, "ARTWORK", C.accent)
        row.bar:SetPoint("TOPLEFT")
        row.bar:SetPoint("BOTTOMLEFT")
        row.bar:SetWidth(3)
        row:SetScript("OnClick", function(self)
            selected = self.item.area
            ns.PlaySound(ns.SOUNDS.click)
            p:Update()
        end)
    end, function(row, z)
        row.text:SetText(z.name)
        row.count:SetText(z.count)
        local on = z.area == selected
        row.sel:SetShown(on)
        row.bar:SetShown(on)
        row.text:SetTextColor(unpack(on and C.text or C.muted))
    end)
    zoneList:SetPoint("TOPLEFT", 10, -10)
    zoneList:SetPoint("BOTTOMLEFT", 10, 10)
    zoneList:SetWidth(200)
    local sep = UI.Solid(p, "ARTWORK", C.border)
    sep:SetPoint("TOPLEFT", zoneList, "TOPRIGHT", 6, 0)
    sep:SetPoint("BOTTOMLEFT", zoneList, "BOTTOMRIGHT", 6, 0)
    sep:SetWidth(1)

    local head = UI.Font(p, 16, C.text)
    head:SetPoint("TOPLEFT", zoneList, "TOPRIGHT", 22, -6)
    local sub = UI.Font(p, 11, C.muted)
    sub:SetPoint("TOPLEFT", head, "BOTTOMLEFT", 0, -4)
    local barbg = UI.Solid(p, "ARTWORK", { 1, 1, 1, 0.08 })
    barbg:SetPoint("TOPLEFT", sub, "BOTTOMLEFT", 0, -8)
    barbg:SetPoint("RIGHT", -20, 0)
    barbg:SetHeight(6)
    local bar = UI.Solid(p, "OVERLAY", C.accent)
    bar:SetPoint("TOPLEFT", barbg, "TOPLEFT")
    bar:SetHeight(6)

    local quests = UI.List(p, 24, function(row)
        row:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        row.icon = row:CreateTexture(nil, "ARTWORK")
        row.icon:SetSize(16, 16)
        row.icon:SetPoint("LEFT", 10, 0)
        row.text = UI.Font(row, 12, C.text)
        row.text:SetPoint("LEFT", 34, 0)
        row.text:SetPoint("RIGHT", -130, 0)
        row.text:SetWordWrap(false)
        row.right = UI.Font(row, 11, C.muted)
        row.right:SetPoint("RIGHT", -10, 0)
        row.right:SetJustifyH("RIGHT")
        row.group = UI.Font(row, 11, C.accent)
        row.group:SetPoint("BOTTOMLEFT", 8, 4)
        row:SetScript("OnEnter", function(self)
            if self.item and self.item.id then ShowQuestTooltip(self, self.item.id) end
        end)
        row:SetScript("OnLeave", function() GameTooltip:Hide() end)
        row:SetScript("OnClick", function(self, button)
            local it = self.item
            if not it or not it.id then return end
            if button == "RightButton" then ns:OpenJourney("search", tostring(it.id)) else PointToStart(it.id) end
        end)
    end, function(row, it)
        local isGroup = it.group ~= nil
        row.group:SetShown(isGroup)
        row.icon:SetShown(not isGroup)
        row.text:SetShown(not isGroup)
        row.right:SetShown(not isGroup)
        row.hl:SetShown(not isGroup)
        if isGroup then
            row.group:SetText(it.group:upper() .. "  (" .. it.n .. ")")
            return
        end
        row.icon:SetTexture(ns.MEDIA .. it.icon)
        row.text:SetText((it.level and it.level > 0 and ("[" .. it.level .. "] ") or "") .. it.name)
        local c = (it.status == "done" or it.status == "closed") and C.muted or C.text
        row.text:SetTextColor(unpack(c))
        row.right:SetText(it.note or "")
    end)
    quests:SetPoint("TOPLEFT", barbg, "BOTTOMLEFT", -12, -12)
    quests:SetPoint("BOTTOMRIGHT", -10, 10)
    quests.empty:SetText("No hay misiones conocidas en esta zona.")

    local zones
    function p:Update()
        if not DB.ready then
            head:SetText("Preparando la base de datos...")
            sub:SetText("")
            C_Timer.After(1, function() if p:IsVisible() then p:Update() end end)
            return
        end
        if not zones then
            zones = {}
            for _, area in ipairs(DB:ZoneList()) do
                zones[#zones + 1] = { area = area, name = DB:AreaName(area), count = #DB:ZoneQuests(area) }
            end
            table.sort(zones, function(a, b) return a.name < b.name end)
        end
        if not selected then
            local m = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
            local function AreaOf(map)
                for _, a in ipairs(DB:UiToAreas(map)) do
                    if DB:ZoneQuests(a) then return a end
                end
            end
            local area = m and AreaOf(m)
            -- subir hasta la zona principal si estás en un mapa pequeño
            local guard = 0
            while m and not area and guard < 5 do
                guard = guard + 1
                local info = C_Map.GetMapInfo(m)
                m = info and info.parentMapID
                area = m and AreaOf(m)
            end
            selected = area or (zones[1] and zones[1].area)
        end
        zoneList:SetItems(zones, true)
        local groups = {}
        for _, g in ipairs(GROUPS) do groups[g.key] = {} end
        local done, total = 0, 0
        for _, id in ipairs(DB:ZoneQuests(selected) or {}) do
            local ok, why = DB:CheckQuest(id, false)
            local status
            if ok then status = "available"
            elseif why == "active" then status = "active"
            elseif why == "done" then status = "done"
            elseif why == "level" or why == "pre" then status = "later"
            elseif why == "race" or why == "class" or (ns.HIDDEN_QUESTS and ns.HIDDEN_QUESTS[id]) then status = nil
            else status = "closed" end
            if status then
                local level, req = DB:QuestLevel(id)
                local note
                if status == "later" then note = (why == "level" and req) and ("nivel " .. req) or "requiere otra"
                elseif status == "closed" then note = REASONS[why] end
                table.insert(groups[status], { id = id, name = QuestTitle(id), level = level, status = status, note = note })
                if status ~= "closed" then total = total + 1 end
                if status == "done" then done = done + 1 end
            end
        end
        local items = {}
        for _, g in ipairs(GROUPS) do
            local list = groups[g.key]
            if #list > 0 then
                table.sort(list, function(a, b)
                    if (a.level or 0) ~= (b.level or 0) then return (a.level or 0) < (b.level or 0) end
                    return a.name < b.name
                end)
                items[#items + 1] = { group = g.text, n = #list }
                for _, it in ipairs(list) do
                    it.icon = g.icon
                    items[#items + 1] = it
                end
            end
        end
        head:SetText(DB:AreaName(selected))
        sub:SetText(string.format("Completadas %d de %d  ·  %d disponibles ahora", done, total, #groups.available))
        local w = barbg:GetWidth()
        bar:SetWidth(math.max(1, (w > 0 and w or 300) * (total > 0 and done / total or 0)))
        quests:SetItems(items)
    end
end

---------------------------------------------------------------------------
-- Pestaña: buscar
---------------------------------------------------------------------------
local KINDS = {
    { value = "quest", text = "Misiones" },
    { value = "npc", text = "Personajes" },
    { value = "object", text = "Objetos del mundo" },
    { value = "item", text = "Objetos" },
}

local function List(ids, fn, max)
    local out = {}
    for i, id in ipairs(ids or {}) do
        if i > (max or 8) then out[#out + 1] = "   y " .. (#ids - (max or 8)) .. " más" break end
        out[#out + 1] = "   " .. fn(id)
    end
    return out
end

local function Details(kind, id)
    local L, target = {}, nil
    local function add(s) L[#L + 1] = s end
    if kind == "quest" then
        local qLevel, req = DB:QuestLevel(id)
        add("|cffE9B520" .. (qLevel and qLevel > 0 and ("[" .. qLevel .. "] ") or "") .. QuestTitle(id) .. "|r")
        add("|cff8a8d96ID " .. id .. "|r")
        add(" ")
        local ok, why = DB:CheckQuest(id)
        if ok then add("|cff4dd973Disponible para ti|r")
        else
            local txt = REASONS[why] or "no disponible"
            if why == "level" and req then txt = "requiere nivel " .. req end
            add("|cffd99a4d" .. txt:sub(1, 1):upper() .. txt:sub(2) .. "|r")
        end
        if req and req > 0 then add("Nivel mínimo: " .. req) end
        local xp = DB:QuestXP(id)
        if xp and xp > 0 then add("Experiencia: " .. ns.Short(xp) .. " PX") end
        add(" ")
        local starts = DB:Starters(id)
        if #starts > 0 then
            add("|cffE9B520Empieza|r")
            for _, s in ipairs(List(starts, function(k)
                local w = Where(k)
                return (DB:SourceName(k) or "?") .. (w and ("  |cff8a8d96" .. w .. "|r") or "")
            end, 4)) do add(s) end
            target = starts[1]
        elseif DB:StartItem(id) then
            add("|cffE9B520Empieza con el objeto|r")
            add("   " .. (DB:Item(DB:StartItem(id), "name") or "?"))
        end
        local fin = DB:Finishers(id)
        if #fin > 0 then
            add("|cffE9B520Se entrega a|r")
            for _, s in ipairs(List(fin, function(k)
                local w = Where(k)
                return (DB:SourceName(k) or "?") .. (w and ("  |cff8a8d96" .. w .. "|r") or "")
            end, 4)) do add(s) end
        end
        local text = DB:Quest(id, "objectivesText")
        if type(text) == "table" and #text > 0 then
            add(" ")
            add("|cffE9B520Objetivos|r")
            for _, t in ipairs(text) do add("   " .. t) end
        end
        local pre = DB:Quest(id, "preQuestSingle") or DB:Quest(id, "preQuestGroup")
        if type(pre) == "table" and #pre > 0 then
            add(" ")
            add("|cffE9B520Antes hay que hacer|r")
            for _, s in ipairs(List(pre, function(q)
                q = math.abs(q)
                return QuestTitle(q) .. (DB:IsCompleted(q) and "  |cff4dd973(hecha)|r" or "")
            end, 4)) do add(s) end
        end
        local nextQ = DB:Quest(id, "nextQuestInChain")
        if nextQ and nextQ > 0 then add("Siguiente: " .. QuestTitle(nextQ)) end
    elseif kind == "npc" or kind == "object" then
        local key = (kind == "npc" and "n" or "o") .. id
        local name = DB:SourceName(key) or "?"
        add("|cffE9B520" .. name .. "|r")
        if kind == "npc" then
            local subName = DB:Npc(id, "subName")
            if subName then add("<" .. subName .. ">") end
            local a, b = DB:Npc(id, "minLevel"), DB:Npc(id, "maxLevel")
            if a then add("Nivel " .. a .. ((b and b ~= a) and ("-" .. b) or "")) end
        end
        add("|cff8a8d96ID " .. id .. "|r")
        local zones = {}
        local spawns = DB:SourceSpawns(key)
        if type(spawns) == "table" then
            for area in pairs(spawns) do
                if DB:AreaToUi(area) then zones[#zones + 1] = DB:AreaName(area) end
            end
        end
        if #zones > 0 then add("Está en: " .. table.concat(zones, ", ")) end
        local starts = DB:QuestsStartedBy(key)
        if starts and #starts > 0 then
            add(" ")
            add("|cffE9B520Da las misiones|r")
            for _, s in ipairs(List(starts, function(q)
                return QuestTitle(q) .. (DB:IsCompleted(q) and "  |cff4dd973(hecha)|r" or (DB:IsAvailable(q) and "  |cffE9B520(disponible)|r" or ""))
            end, 10)) do add(s) end
        end
        local ends = (kind == "npc") and DB:Npc(id, "questEnds") or DB:Object(id, "questEnds")
        if type(ends) == "table" and #ends > 0 then
            add(" ")
            add("|cffE9B520Recoge las misiones|r")
            for _, s in ipairs(List(ends, QuestTitle, 10)) do add(s) end
        end
        target = key
    elseif kind == "item" then
        add("|cffE9B520" .. (DB:Item(id, "name") or "?") .. "|r")
        add("|cff8a8d96ID " .. id .. "|r")
        local drops = DB:Item(id, "npcDrops")
        if type(drops) == "table" and #drops > 0 then
            add(" ")
            add("|cffE9B520Lo sueltan|r")
            for _, s in ipairs(List(drops, function(n) return DB:Npc(n, "name") or ("PNJ " .. n) end, 8)) do add(s) end
            target = "n" .. drops[1]
        end
        local objs = DB:Item(id, "objectDrops")
        if type(objs) == "table" and #objs > 0 then
            add("|cffE9B520Se encuentra en|r")
            for _, s in ipairs(List(objs, function(o) return DB:Object(o, "name") or ("Objeto " .. o) end, 6)) do add(s) end
            target = target or ("o" .. objs[1])
        end
        local vend = DB:Item(id, "vendors")
        if type(vend) == "table" and #vend > 0 then
            add("|cffE9B520Lo venden|r")
            for _, s in ipairs(List(vend, function(n) return DB:Npc(n, "name") or ("PNJ " .. n) end, 6)) do add(s) end
            target = target or ("n" .. vend[1])
        end
        local startQ = DB:Item(id, "startQuest")
        if startQ and startQ > 0 then add("Empieza la misión: " .. QuestTitle(startQ)) end
    end
    return table.concat(L, "\n"), target
end

local function BuildSearch(p)
    if not DB.lib then
        NoDB(p)
        p.Update = function() end
        p.SetQuery = function() end
        return
    end
    local kind = "quest"
    local box
    local results
    local detailText, arrowBtn, detailTarget, detailTitle

    local seg = UI.Segmented(p, "Buscar en", nil, KINDS, function() return kind end, function(v)
        kind = v
        p:Run()
    end)
    seg:SetPoint("TOPLEFT", 10, -8)
    seg:SetPoint("TOPRIGHT", -10, -8)

    box = UI.EditBox(p, 300, "Nombre o número (ID)...", function() ns:Debounce("qr_search", 0.25, function() p:Run() end) end)
    box:SetPoint("TOPLEFT", 20, -64)

    local status = UI.Font(p, 11, C.muted)
    status:SetPoint("LEFT", box, "RIGHT", 12, 0)

    results = UI.List(p, 24, function(row)
        row.text = UI.Font(row, 12, C.text)
        row.text:SetPoint("LEFT", 12, 0)
        row.text:SetPoint("RIGHT", -50, 0)
        row.text:SetWordWrap(false)
        row.id = UI.Font(row, 10, C.muted)
        row.id:SetPoint("RIGHT", -6, 0)
        row.sel = UI.Solid(row, "BACKGROUND", C.panel2)
        row.sel:SetAllPoints()
        row:SetScript("OnClick", function(self)
            p.selected = self.item[1]
            ns.PlaySound(ns.SOUNDS.click)
            p:ShowDetails(kind, self.item[1])
            results:Refresh()
        end)
    end, function(row, e)
        row.text:SetText(e[2])
        row.id:SetText(e[1])
        row.sel:SetShown(p.selected == e[1])
    end)
    results:SetPoint("TOPLEFT", 10, -104)
    results:SetPoint("BOTTOMLEFT", 10, 10)
    results:SetWidth(290)
    results.empty:SetText("Escribe algo para buscar.")

    local panel = CreateFrame("Frame", nil, p, "BackdropTemplate")
    UI.Backdrop(panel, C.panel, C.border)
    panel:SetPoint("TOPLEFT", results, "TOPRIGHT", 10, 0)
    panel:SetPoint("BOTTOMRIGHT", -14, 10)
    local sf = CreateFrame("ScrollFrame", nil, panel)
    sf:SetPoint("TOPLEFT", 12, -12)
    sf:SetPoint("BOTTOMRIGHT", -12, 50)
    sf:EnableMouseWheel(true)
    local child = CreateFrame("Frame", nil, sf)
    child:SetSize(10, 10)
    sf:SetScrollChild(child)
    detailText = UI.Font(child, 12, C.text)
    detailText:SetPoint("TOPLEFT")
    detailText:SetWordWrap(true)
    detailText:SetJustifyV("TOP")
    detailText:SetSpacing(3)
    sf:SetScript("OnSizeChanged", function(_, w) child:SetWidth(w) detailText:SetWidth(w) end)
    sf:SetScript("OnMouseWheel", function(self, d)
        local max = math.max(0, detailText:GetStringHeight() - self:GetHeight())
        self:SetVerticalScroll(math.max(0, math.min(max, self:GetVerticalScroll() - d * 30)))
    end)
    arrowBtn = UI.Button(panel, "Flecha hasta allí", 150, function()
        if not detailTarget then return end
        local m, x, y = DB:FirstPoint(DB:SourceSpawns(detailTarget))
        if m then ns.Arrow:SetTarget(m, x, y, DB:SourceName(detailTarget) or detailTitle) end
    end, true)
    arrowBtn:SetPoint("BOTTOMLEFT", 12, 12)
    local mapBtn = UI.Button(panel, "Ver en el mapa", 130, function()
        if not detailTarget then return end
        local m = DB:FirstPoint(DB:SourceSpawns(detailTarget))
        if m then
            if OpenWorldMap then pcall(OpenWorldMap, m)
            elseif WorldMapFrame then ShowUIPanel(WorldMapFrame) pcall(WorldMapFrame.SetMapID, WorldMapFrame, m) end
        end
    end)
    mapBtn:SetPoint("LEFT", arrowBtn, "RIGHT", 10, 0)
    arrowBtn:Hide()
    mapBtn:Hide()
    detailText:SetText("|cff8a8d96Elige un resultado para ver sus detalles.|r")

    function p:ShowDetails(k, id)
        local text, target = Details(k, id)
        detailText:SetText(text)
        detailTarget = target
        detailTitle = (k == "quest") and QuestTitle(id) or nil
        local hasPoint = target and DB:FirstPoint(DB:SourceSpawns(target)) ~= nil
        arrowBtn:SetShown(hasPoint)
        mapBtn:SetShown(hasPoint)
        sf:SetVerticalScroll(0)
    end

    function p:Run()
        local text = box:GetText() or ""
        if not DB:NamesReady() then
            status:SetText("Preparando la búsqueda...")
            DB:PrepareSearch(function() if p:IsVisible() then p:Run() end end)
            return
        end
        local res = DB:Search(text, kind, 200)
        status:SetText(text ~= "" and (#res .. " resultado" .. (#res == 1 and "" or "s")) or "")
        results.empty:SetText(text == "" and "Escribe algo para buscar." or "No hay resultados.")
        results:SetItems(res)
        if #res == 1 then
            p.selected = res[1][1]
            p:ShowDetails(kind, res[1][1])
            results:Refresh()
        end
    end

    function p:SetQuery(text)
        box:SetText(text or "")
        p:Run()
    end
    p.Update = function() if box:GetText() == "" then box:SetFocus() end end
end

---------------------------------------------------------------------------
-- Ventana
---------------------------------------------------------------------------
local function Build()
    win = UI.Window("QuestRadarJourney", "Diario de misiones", 760, 540)
    local area = CreateFrame("Frame", nil, win)
    area:SetPoint("TOPLEFT", 1, -88)
    area:SetPoint("BOTTOMRIGHT", -1, 1)
    for _, k in ipairs({ "journey", "zone", "search" }) do
        local f = CreateFrame("Frame", nil, area)
        f:SetAllPoints()
        f:Hide()
        panes[k] = f
    end
    BuildJourney(panes.journey)
    BuildZone(panes.zone)
    BuildSearch(panes.search)
    tabs = UI.Tabs(win, {
        { key = "journey", text = "Mi diario", icon = ns.MEDIA .. "i_journey" },
        { key = "zone", text = "Misiones por zona", icon = ns.MEDIA .. "i_zone" },
        { key = "search", text = "Buscar", icon = ns.MEDIA .. "i_search" },
    }, function(key)
        for k, f in pairs(panes) do f:SetShown(k == key) end
        panes[key]:Update()
    end)
    tabs:SetPoint("TOPLEFT", 0, -53)
    tabs:SetPoint("TOPRIGHT", 0, -53)
    local line = UI.Solid(win, "ARTWORK", C.border)
    line:SetPoint("TOPLEFT", 1, -87)
    line:SetPoint("TOPRIGHT", -1, -87)
    line:SetHeight(1)
    win:Hide()
end

function ns:OpenJourney(tab, query)
    if not win then Build() end
    if win:IsShown() and tabs.current == tab and not query then
        win:Hide()
        return
    end
    win:Show()
    tabs:Select(tab or "journey")
    if query and panes.search.SetQuery then panes.search:SetQuery(query) end
end

TS.DefineGlobal("QuestRadar_ToggleJourney", function() ns:OpenJourney("journey") end)
TS.DefineGlobal("QuestRadar_ToggleTracker", function() ns:Set("tracker.enabled", not ns.db.tracker.enabled) end)
