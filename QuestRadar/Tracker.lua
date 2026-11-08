-- Quest Radar · rastreador de misiones propio
-- Muestra todas las misiones del registro (no solo 5), sigue las nuevas al aceptarlas,
-- clic izquierdo para abrir el registro y clic derecho para más opciones.
local _, TS = ...; local ns = TS.QR
local TR = ns:NewModule("Tracker")
local UI, C, QD, DB

local frame, scroll, content
local lines, nLines = {}, 0

local function Cfg() return ns.db.tracker end

---------------------------------------------------------------------------
-- Acciones sobre una misión
---------------------------------------------------------------------------
local function RetailLog() return C_QuestLog and C_QuestLog.GetInfo ~= nil end

local function Select(q)
    if C_QuestLog and C_QuestLog.SetSelectedQuest and RetailLog() then
        pcall(C_QuestLog.SetSelectedQuest, q.id)
    elseif SelectQuestLogEntry and q.logIndex then
        pcall(SelectQuestLogEntry, q.logIndex)
    end
end

function TR:OpenLog(q)
    -- en Forever, abrirlo desde un addon con el modo mando activo puede romper los controles
    if InputUtil and InputUtil.IsGamepadUIEnabled and InputUtil.IsGamepadUIEnabled() then
        ns:Print("Con el mando activo, abre el registro de misiones desde el juego.")
        return
    end
    if InCombatLockdown() then
        ns:Print("No se puede abrir el registro en combate.")
        return
    end
    local classic = _G.QuestLogExFrame or _G.ClassicQuestLog or _G.QuestLogFrame
    if not classic and QuestMapFrame_OpenToQuestDetails then
        pcall(QuestMapFrame_OpenToQuestDetails, q.id)
        return
    end
    if classic then
        if q.logIndex then
            if QuestLog_SetSelection then pcall(QuestLog_SetSelection, q.logIndex)
            elseif SelectQuestLogEntry then pcall(SelectQuestLogEntry, q.logIndex) end
        end
        if not classic:IsShown() then ShowUIPanel(classic) end
        if QuestLog_Update then pcall(QuestLog_Update) end
        return
    end
    if ToggleQuestLog then pcall(ToggleQuestLog) end
end

function TR:ShowOnMap(q)
    local mapID = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
    if DB and DB.ready then
        local keys = q.complete and DB:Finishers(q.id) or {}
        if not q.complete then
            for _, o in ipairs(DB:Objectives(q.id)) do
                for _, s in ipairs(DB:ObjectiveSources(o)) do
                    if s.key then keys[#keys + 1] = s.key end
                end
            end
        end
        -- preferir el mapa actual si hay algo en él; si no, el primero que aparezca
        local first
        for _, key in ipairs(keys) do
            local m = DB:FirstPoint(DB:SourceSpawns(key))
            if m == mapID then first = m break end
            first = first or m
        end
        mapID = first or mapID
    end
    ns:SetFocus(q.id, true)
    if OpenWorldMap then
        pcall(OpenWorldMap, mapID)
    elseif WorldMapFrame then
        ShowUIPanel(WorldMapFrame)
        if mapID then pcall(WorldMapFrame.SetMapID, WorldMapFrame, mapID) end
    end
end

function TR:Link(q)
    local link
    if GetQuestLink then
        local ok, l = pcall(GetQuestLink, RetailLog() and q.id or q.logIndex)
        if ok then link = l end
    end
    link = link or string.format("|cffffff00|Hquest:%d:%d|h[%s]|h|r", q.id, q.level or 0, q.title)
    if ChatEdit_InsertLink and ChatEdit_InsertLink(link) then return end
    if ChatFrame_OpenChat then ChatFrame_OpenChat(link) end
end

function TR:Share(q)
    Select(q)
    if QuestLogPushQuest then pcall(QuestLogPushQuest) end
end

function TR:Abandon(q)
    Select(q)
    if C_QuestLog and C_QuestLog.SetAbandonQuest and RetailLog() then
        pcall(C_QuestLog.SetAbandonQuest)
        pcall(C_QuestLog.AbandonQuest)
    elseif SetAbandonQuest then
        pcall(SetAbandonQuest)
        pcall(AbandonQuest)
    end
end

StaticPopupDialogs["TEMPOSUITE_QR_ABANDON"] = {
    text = "¿Abandonar la misión \"%s\"?",
    button1 = YES or "Sí",
    button2 = NO or "No",
    OnAccept = function(_, q) TR:Abandon(q) end,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    showAlert = true,
}

function TR:IsTracked(q)
    if Cfg().mode == "ALL" then return true end
    return ns.char.tracked[q.id] and true or false
end

function TR:SetTracked(q, on)
    ns.char.tracked[q.id] = on or nil
    TR:Request()
end

function TR:ShowMenu(q, owner)
    local tracked = ns.char.tracked[q.id]
    local inGroup = IsInGroup and IsInGroup()
    local focus = ns.focusQuest == q.id
    local items = {
        { text = q.title, isTitle = true },
        { text = focus and "Quitar enfoque" or "Enfocar (atenúa el resto)", icon = ns.MEDIA .. "i_focus",
          func = function() ns:SetFocus(q.id) end },
        { text = ns.Arrow:HasTomTom() and ns.db.arrow.useTomTom and "Flecha hasta el objetivo (TomTom)" or "Flecha hasta el objetivo",
          icon = ns.MEDIA .. "arrow", func = function() ns.Arrow:PointToQuest(q.id) end },
        { text = "Mostrar en el mapa", icon = ns.MEDIA .. "i_zone", func = function() TR:ShowOnMap(q) end },
        { text = "Abrir en el registro", icon = ns.MEDIA .. "i_journey", func = function() TR:OpenLog(q) end },
        { text = tracked and "Dejar de seguir" or "Seguir", icon = ns.MEDIA .. "i_check",
          func = function() TR:SetTracked(q, not tracked) end },
        { text = "Compartir con el grupo", icon = ns.MEDIA .. "party", disabled = not inGroup,
          func = function() TR:Share(q) end },
        { text = "Enlazar en el chat", func = function() TR:Link(q) end },
        { text = "Abandonar misión", icon = ns.MEDIA .. "abandon", color = { 1, 0.4, 0.4 },
          func = function()
              local d = StaticPopup_Show("TEMPOSUITE_QR_ABANDON", q.title)
              if d then d.data = q end
          end },
    }
    UI.ShowMenu(owner, items, "cursor")
end

function ns:SetFocus(questID, keep)
    if ns.focusQuest == questID and not keep then
        ns.focusQuest = nil
    else
        ns.focusQuest = questID
        if C_SuperTrack and C_SuperTrack.SetSuperTrackedQuestID then
            pcall(C_SuperTrack.SetSuperTrackedQuestID, questID)
        end
    end
    ns:Fire("FOCUS_CHANGED", ns.focusQuest)
end

---------------------------------------------------------------------------
-- Líneas
---------------------------------------------------------------------------
local function LineOnClick(self, button)
    local q = self.quest
    if self.zone then
        ns.char.collapsed[self.zone] = not ns.char.collapsed[self.zone] or nil
        ns.PlaySound(ns.SOUNDS.click)
        TR:Layout()
        return
    end
    if not q then return end
    if button == "RightButton" then
        TR:ShowMenu(q, self)
        return
    end
    if IsShiftKeyDown() then TR:Link(q) return end
    local mode = Cfg().leftClick
    if mode == "MAP" then TR:ShowOnMap(q)
    elseif mode == "ARROW" then ns.Arrow:PointToQuest(q.id)
    else TR:OpenLog(q) end
end

local function LineOnEnter(self)
    local q = self.quest
    if not q then return end
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:SetText(q.title, 1, 0.82, 0)
    if DB and DB.ready then
        local qLevel, req = DB:QuestLevel(q.id)
        local xp = DB:QuestXP(q.id)
        local parts = {}
        if qLevel and qLevel > 0 then parts[#parts + 1] = "Nivel " .. qLevel end
        if req and req > 0 then parts[#parts + 1] = "requiere " .. req end
        if xp and xp > 0 then parts[#parts + 1] = ns.Short(xp) .. " PX" end
        if #parts > 0 then GameTooltip:AddLine(table.concat(parts, "  ·  "), 0.55, 0.75, 1) end
        if q.complete then
            local key = DB:Finishers(q.id)[1]
            local who = key and DB:SourceName(key)
            if who then GameTooltip:AddLine("Entregar a: " .. who, 0.91, 0.71, 0.13) end
        end
    end
    for _, o in ipairs(q.objectives) do
        if o.text ~= "" then
            local c = o.finished and 0.5 or 0.92
            GameTooltip:AddLine((o.finished and "   " or " - ") .. o.text, c, c, c)
        end
    end
    if ns.Party then ns.Party:AddTooltipLines(GameTooltip, q.id) end
    -- Tempo Suite: recompensas evaluadas por GearAdvisor
    if ns.RewardTooltip then ns.RewardTooltip(GameTooltip, q.id) end
    GameTooltip:AddLine(" ")
    local hints = { LOG = "abrir el registro", MAP = "ver en el mapa", ARROW = "flecha hasta el objetivo" }
    GameTooltip:AddLine("Clic: " .. hints[Cfg().leftClick] .. "   ·   Mayús+clic: enlazar", 0.45, 0.8, 1)
    GameTooltip:AddLine("Clic derecho: más opciones", 0.45, 0.8, 1)
    GameTooltip:Show()
end

local function GetLine(i)
    local l = lines[i]
    if not l then
        l = CreateFrame("Button", nil, content)
        l:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        l.text = UI.Font(l, 12, C.text)
        l.text:SetWordWrap(true)
        l.text:SetJustifyV("TOP")
        l.icon = l:CreateTexture(nil, "ARTWORK")
        l.icon:SetSize(14, 14)
        l.right = UI.Font(l, 11, C.muted)
        l.right:SetPoint("TOPRIGHT", -4, -2)
        l.right:SetJustifyH("RIGHT")
        l.focus = UI.Solid(l, "BACKGROUND", C.accent)
        l.focus:SetPoint("TOPLEFT", 0, 1)
        l.focus:SetPoint("BOTTOMLEFT", 0, -1)
        l.focus:SetWidth(2)
        l.hl = UI.Solid(l, "HIGHLIGHT", { 1, 1, 1, 0.05 })
        l.hl:SetAllPoints()
        l.bar = UI.Solid(l, "ARTWORK", C.accent)
        l.bar:SetHeight(2)
        l.barbg = UI.Solid(l, "BORDER", { 1, 1, 1, 0.08 })
        l.barbg:SetHeight(2)
        -- Tempo Suite: resalte de las misiones cuya recompensa te mejora (GearAdvisor)
        l.upgrade = UI.Solid(l, "BACKGROUND", { 0.3, 0.92, 0.4, 0.10 })
        l.upgrade:SetAllPoints()
        l.upgradeEdge = UI.Solid(l, "BORDER", { 0.3, 0.92, 0.4, 0.9 })
        l.upgradeEdge:SetPoint("TOPRIGHT", 0, 1)
        l.upgradeEdge:SetPoint("BOTTOMRIGHT", 0, -1)
        l.upgradeEdge:SetWidth(2)
        l:SetScript("OnClick", LineOnClick)
        l:SetScript("OnEnter", LineOnEnter)
        l:SetScript("OnLeave", function() GameTooltip:Hide() end)
        lines[i] = l
    end
    l.quest, l.zone = nil, nil
    l.icon:Hide()
    l.focus:Hide()
    l.bar:Hide()
    l.barbg:Hide()
    l.upgrade:Hide()
    l.upgradeEdge:Hide()
    l.right:SetText("")
    l:EnableMouse(true)
    return l
end

local y, width
local function Add(kind, text, opts)
    nLines = nLines + 1
    local l = GetLine(nLines)
    opts = opts or {}
    local indent = (kind == "quest" and 6) or (kind == "zone" and 4) or (kind == "party" and 34) or 22
    local size = (kind == "zone" and 10) or (kind == "quest" and 12) or (kind == "party" and 10) or 11
    l.text:SetFont(STANDARD_TEXT_FONT, size, "")
    local c = opts.color or C.text
    l.text:SetTextColor(c[1], c[2], c[3])
    l.text:ClearAllPoints()
    if opts.icon then
        l.icon:SetTexture(opts.icon)
        l.icon:ClearAllPoints()
        l.icon:SetPoint("TOPLEFT", indent, 0)
        l.icon:SetSize(opts.iconSize or 13, opts.iconSize or 13)
        l.icon:SetAlpha(opts.iconAlpha or 1)
        l.icon:Show()
        indent = indent + (opts.iconSize or 13) + 5
    end
    l.text:SetPoint("TOPLEFT", indent, 0)
    l.text:SetWidth(width - indent - (opts.rightPad or 6))
    l.text:SetText(text)
    local h = math.max(opts.iconSize or 13, l.text:GetStringHeight())
    if opts.progress then
        l.barbg:ClearAllPoints()
        l.barbg:SetPoint("TOPLEFT", indent, -h - 2)
        l.barbg:SetWidth(math.min(120, width - indent - 10))
        l.bar:ClearAllPoints()
        l.bar:SetPoint("TOPLEFT", l.barbg, "TOPLEFT")
        l.bar:SetWidth(math.max(1, l.barbg:GetWidth() * opts.progress))
        l.bar:SetVertexColor(unpack(opts.barColor or C.accent))
        l.barbg:Show()
        l.bar:Show()
        h = h + 4
    end
    if opts.right then l.right:SetText(opts.right) end
    l:ClearAllPoints()
    l:SetPoint("TOPLEFT", content, "TOPLEFT", 0, -y)
    l:SetPoint("TOPRIGHT", content, "TOPRIGHT", 0, -y)
    l:SetHeight(h + 3)
    l:SetAlpha(opts.alpha or 1)
    l:Show()
    y = y + h + 3 + (opts.gap or 0)
    return l
end

local function DiffColor(level)
    if level and level > 0 and GetQuestDifficultyColor then
        local ok, c = pcall(GetQuestDifficultyColor, level)
        if ok and c then return { c.r, c.g, c.b } end
    end
    return { 1, 0.82, 0 }
end

---------------------------------------------------------------------------
-- Dibujo
---------------------------------------------------------------------------
function TR:Layout()
    if not frame then return end
    local cfg = Cfg()
    if not cfg.enabled then frame:Hide() return end
    frame:SetScale(cfg.scale)
    frame:SetWidth(cfg.width)
    width = cfg.width - 16
    content:SetWidth(width)
    nLines, y = 0, 4

    -- agrupar por zona (la actual primero)
    local groups, order = {}, {}
    local total, shown = 0, 0
    for _, q in ipairs(QD.list) do
        if not q.isHidden and not q.isWorld then
            total = total + 1
            if self:IsTracked(q) then
                shown = shown + 1
                local z = q.header or "Otras misiones"
                if not groups[z] then
                    groups[z] = {}
                    order[#order + 1] = z
                end
                table.insert(groups[z], q)
            end
        end
    end
    local here = GetRealZoneText and GetRealZoneText()
    if here and groups[here] then
        for i, z in ipairs(order) do
            if z == here then table.remove(order, i) table.insert(order, 1, z) break end
        end
    end

    frame.count:SetText(shown .. (cfg.mode == "TRACKED" and ("/" .. total) or ""))
    if cfg.collapsed then
        for i = 1, #lines do lines[i]:Hide() end
        scroll:Hide()
        frame:SetHeight(30)
        frame.collapse.text:SetText("+")
        frame:SetShown(total > 0 or cfg.mode == "TRACKED")
        return
    end
    frame.collapse.text:SetText("-")
    scroll:Show()

    local focus = ns.focusQuest
    local party = cfg.party and ns.Party
    for gi, z in ipairs(order) do
        local collapsed = ns.char.collapsed[z]
        local zl = Add("zone", z:upper(), { color = C.accent, right = (collapsed and "+ " or "") .. #groups[z], gap = 2 })
        zl.zone = z
        for _, q in ipairs(groups[z]) do
            if not collapsed then
                local level = q.level or (DB and DB.ready and DB:QuestLevel(q.id))
                local title = q.title
                if cfg.levels and level and level > 0 then title = "[" .. level .. "] " .. title end
                local alpha = (focus and focus ~= q.id) and 0.55 or 1
                -- Tempo Suite: "+6%" si alguna recompensa te mejora según GearAdvisor
                local badge = ns.RewardBadge and ns.RewardBadge(q.id)
                local right = q.complete and ns.CHECK or nil
                if badge then right = badge.short .. (right and (" " .. right) or "") end
                local ql = Add("quest", title, {
                    color = DiffColor(level), icon = ns.KindIcon(q.kind), alpha = alpha,
                    right = right, rightPad = (q.complete and 18 or 6) + (badge and 36 or 0),
                })
                ql.quest = q
                ql.focus:SetShown(focus == q.id)
                if badge then
                    local c = badge.color
                    ql.upgrade:SetVertexColor(c[1], c[2], c[3], 0.10)
                    ql.upgradeEdge:SetVertexColor(c[1], c[2], c[3], 0.9)
                    ql.upgrade:Show()
                    ql.upgradeEdge:Show()
                end
                if q.complete then
                    local who
                    if DB and DB.ready then
                        local key = DB:Finishers(q.id)[1]
                        who = key and DB:SourceName(key)
                    end
                    local l = Add("objective", who and ("Entregar a " .. who) or "¡Lista para entregar!",
                        { color = { 0.91, 0.71, 0.13 }, alpha = alpha })
                    l.quest = q
                else
                    for _, o in ipairs(q.objectives) do
                        if o.text ~= "" and not (o.finished and cfg.hideDone) then
                            local col = o.finished and { 0.45, 0.47, 0.52 } or { 0.86, 0.87, 0.9 }
                            local prog
                            if not o.finished and o.need and o.need > 1 then
                                prog = math.max(0, math.min(1, o.have / o.need))
                            end
                            local l = Add("objective", (o.finished and ns.CHECK_SMALL or "- ") .. o.text,
                                { color = col, progress = prog, alpha = alpha })
                            l.quest = q
                            if party then
                                local txt = party:ObjectiveSummary(q.id, o.index)
                                if txt then
                                    local pl = Add("party", txt, { color = { 0.45, 0.7, 1 }, alpha = alpha })
                                    pl.quest = q
                                end
                            end
                        end
                    end
                end
                y = y + 3
            end
        end
        if gi < #order then y = y + 4 end
    end
    for i = nLines + 1, #lines do lines[i]:Hide() end
    content:SetHeight(math.max(1, y))
    local h = math.min(y, cfg.maxHeight)
    scroll:SetHeight(h)
    local maxOff = math.max(0, y - h)
    if scroll:GetVerticalScroll() > maxOff then scroll:SetVerticalScroll(maxOff) end
    frame:SetHeight(h + 36)
    frame:SetShown(shown > 0 or cfg.mode == "TRACKED")
end

function TR:Request()
    ns:Debounce("tracker", 0.1, function() TR:Layout() end)
end

---------------------------------------------------------------------------
-- Rastreador del juego
---------------------------------------------------------------------------
local function BlizzardTrackers()
    return { _G.ObjectiveTrackerFrame, _G.QuestWatchFrame, _G.WatchFrame }
end

-- Dentro de mazmorras y escenarios se deja el del juego (tiene información de la mazmorra)
local function WantHidden()
    if not (Cfg().enabled and Cfg().hideBlizzard) then return false end
    if IsInInstance then
        local inside, kind = IsInInstance()
        if inside and kind ~= "none" and C_QuestLog and C_QuestLog.GetInfo then return false end
    end
    return true
end

local function HideBlizzard()
    local want = WantHidden()
    for _, f in pairs(BlizzardTrackers()) do
        if f then
            if not f.questRadarHook then
                f.questRadarHook = true
                f:HookScript("OnShow", function(self)
                    if WantHidden() then
                        self.questRadarHidden = true
                        if InCombatLockdown() then self:SetAlpha(0) else self:Hide() end
                    end
                end)
            end
            if want then
                if f:IsShown() then
                    f.questRadarHidden = true
                    if InCombatLockdown() then f:SetAlpha(0) else f:Hide() end
                end
            elseif f.questRadarHidden then
                -- solo se vuelve a mostrar lo que ocultó Quest Radar
                f.questRadarHidden = nil
                f:SetAlpha(1)
                if not InCombatLockdown() then f:Show() end
            end
        end
    end
end

---------------------------------------------------------------------------
-- Ventana
---------------------------------------------------------------------------
local function Build()
    frame = CreateFrame("Frame", "QuestRadarTracker", UIParent, "BackdropTemplate")
    frame:SetFrameStrata("LOW")
    frame:SetClampedToScreen(true)
    frame:SetMovable(true)
    UI.Backdrop(frame, { 0.067, 0.071, 0.090, 0.55 }, { 0.19, 0.2, 0.245, 0.6 })
    local p = Cfg().point
    frame:SetPoint(p[1], UIParent, p[2], p[3], p[4])

    local head = CreateFrame("Button", nil, frame)
    head:SetPoint("TOPLEFT")
    head:SetPoint("TOPRIGHT")
    head:SetHeight(28)
    head:RegisterForDrag("LeftButton")
    head:RegisterForClicks("RightButtonUp")
    head:SetScript("OnDragStart", function() if not Cfg().locked then frame:StartMoving() end end)
    head:SetScript("OnDragStop", function()
        frame:StopMovingOrSizing()
        local a, _, b, x, yy = frame:GetPoint()
        Cfg().point = { a, b, x, yy }
    end)
    head:SetScript("OnClick", function(self)
        local cfg = Cfg()
        UI.ShowMenu(self, {
            { text = "Rastreador", isTitle = true },
            { text = "Todas las misiones", checked = cfg.mode == "ALL", func = function() ns:Set("tracker.mode", "ALL") end },
            { text = "Solo las que sigo", checked = cfg.mode == "TRACKED", func = function() ns:Set("tracker.mode", "TRACKED") end },
            { text = "Ocultar objetivos hechos", checked = cfg.hideDone, func = function() ns:Set("tracker.hideDone", not cfg.hideDone) end },
            { text = cfg.locked and "Desbloquear posición" or "Bloquear posición", func = function() ns:Set("tracker.locked", not cfg.locked) end },
            { text = "Diario y misiones por zona", icon = ns.MEDIA .. "i_journey", func = function() ns:OpenJourney("journey") end },
            { text = "Opciones", func = function() ns:ToggleConfig("tracker") end },
        }, "cursor")
    end)
    head:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:SetText("Misiones")
        GameTooltip:AddLine("Arrastrar: mover   ·   Clic derecho: opciones", 0.8, 0.8, 0.8)
        GameTooltip:Show()
    end)
    head:SetScript("OnLeave", function() GameTooltip:Hide() end)

    local logo = head:CreateTexture(nil, "ARTWORK")
    logo:SetTexture(ns.MEDIA .. "logo")
    logo:SetSize(18, 18)
    logo:SetPoint("LEFT", 6, 0)
    local title = UI.Font(head, 13, C.text)
    title:SetPoint("LEFT", logo, "RIGHT", 6, 0)
    title:SetText("Misiones")
    frame.count = UI.Font(head, 11, C.muted)
    frame.count:SetPoint("LEFT", title, "RIGHT", 6, 0)

    frame.collapse = CreateFrame("Button", nil, head)
    frame.collapse:SetSize(24, 24)
    frame.collapse:SetPoint("RIGHT", -2, 0)
    frame.collapse.text = UI.Font(frame.collapse, 16, C.muted)
    frame.collapse.text:SetPoint("CENTER")
    frame.collapse:SetScript("OnClick", function()
        ns:Set("tracker.collapsed", not Cfg().collapsed)
    end)

    scroll = CreateFrame("ScrollFrame", nil, frame)
    scroll:SetPoint("TOPLEFT", 8, -30)
    scroll:SetPoint("TOPRIGHT", -8, -30)
    scroll:EnableMouseWheel(true)
    content = CreateFrame("Frame", nil, scroll)
    content:SetSize(200, 10)
    scroll:SetScrollChild(content)
    scroll:SetScript("OnMouseWheel", function(self, delta)
        local max = math.max(0, content:GetHeight() - self:GetHeight())
        self:SetVerticalScroll(math.max(0, math.min(max, self:GetVerticalScroll() - delta * 30)))
    end)
end

function TR:OnLogin()
    UI, C, QD, DB = ns.UI, ns.UI.C, ns.QuestData, ns.Database
    Build()
    local function req() TR:Request() end
    ns:Listen("QUESTS_UPDATED", req)
    ns:Listen("FOCUS_CHANGED", req)
    ns:Listen("PARTY_PROGRESS", req)
    ns:Listen("DB_READY", req)
    ns:Listen("REWARDS_UPDATED", req) -- Tempo Suite: nuevas evaluaciones de recompensas
    ns:Listen("CONFIG_TRACKER", function(key)
        if key == "point" or key == "enabled" then
            local p = Cfg().point
            frame:ClearAllPoints()
            frame:SetPoint(p[1], UIParent, p[2], p[3], p[4])
        end
        HideBlizzard()
        req()
    end)
    ns:On("ZONE_CHANGED_NEW_AREA", req)
    ns:On("PLAYER_REGEN_ENABLED", HideBlizzard)
    ns:On("PLAYER_ENTERING_WORLD", function() C_Timer.After(1, HideBlizzard) end)
    -- seguir automáticamente al aceptar
    ns:On("QUEST_ACCEPTED", function(_, a, b)
        local id = b or a
        if id and Cfg().autoTrack then ns.char.tracked[id] = true end
        req()
    end)
    ns:On("QUEST_REMOVED", function(_, id)
        if id then
            ns.char.tracked[id] = nil
            if ns.focusQuest == id then ns:SetFocus(nil) end
        end
    end)
    C_Timer.After(1, function() HideBlizzard() TR:Layout() end)
    -- al subir de nivel cambian los colores de dificultad
    ns:On("PLAYER_LEVEL_UP", req)
end
