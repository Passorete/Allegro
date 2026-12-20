-- Quest Radar · avisos en pantalla: progreso, misión lista, entregada, zona
local _, TS = ...; local ns = TS.QR
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local TO = ns:NewModule("Toasts")
local QD

local W, H, GAP, MAX = 310, 54, 6, 4
local anchor, mover
local pool, shown, byKey = {}, {}, {}

local function Cfg() return ns.db.toasts end

---------------------------------------------------------------------------
-- Construcción
---------------------------------------------------------------------------
local function Layout()
    for i, f in ipairs(shown) do
        f:ClearAllPoints()
        f:SetPoint("TOP", anchor, "TOP", 0, -(i - 1) * (H + GAP))
    end
end

local function Release(f)
    f:Hide()
    f.anim:Stop()
    f.out:Stop()
    if f.key then byKey[f.key] = nil end
    f.key = nil
    for i, s in ipairs(shown) do
        if s == f then table.remove(shown, i) break end
    end
    pool[#pool + 1] = f
    Layout()
end

local function CreateToast()
    local f = CreateFrame("Button", nil, anchor, "BackdropTemplate")
    f:SetSize(W, H)
    f:SetBackdrop({ bgFile = ns.WHITE, edgeFile = ns.WHITE, edgeSize = 1 })
    f:SetBackdropColor(0.065, 0.07, 0.09, 0.94)
    f:SetFrameStrata("HIGH")

    f.accent = f:CreateTexture(nil, "ARTWORK")
    f.accent:SetTexture(ns.WHITE)
    f.accent:SetPoint("TOPLEFT", 1, -1)
    f.accent:SetPoint("BOTTOMLEFT", 1, 1)
    f.accent:SetWidth(3)

    f.shine = f:CreateTexture(nil, "BACKGROUND", nil, 1)
    f.shine:SetTexture(ns.WHITE)
    f.shine:SetPoint("TOPLEFT", 1, -1)
    f.shine:SetPoint("BOTTOMRIGHT", -1, 1)
    f.shine:SetGradient("HORIZONTAL", CreateColor(1, 1, 1, 0.10), CreateColor(1, 1, 1, 0))

    f.glow = f:CreateTexture(nil, "ARTWORK")
    f.glow:SetTexture(ns.MEDIA .. "glow")
    f.glow:SetBlendMode("ADD")
    f.glow:SetSize(64, 64)

    f.icon = f:CreateTexture(nil, "OVERLAY")
    f.icon:SetSize(32, 32)
    f.icon:SetPoint("LEFT", 14, 0)
    f.glow:SetPoint("CENTER", f.icon)

    f.value = f:CreateFontString(nil, "OVERLAY")
    TS.Theme.Fit(f.value) -- que quepa (Core/Theme.lua)
    f.value:SetFont(STANDARD_TEXT_FONT, 15, "OUTLINE")
    f.value:SetPoint("RIGHT", -14, 1)
    f.value:SetJustifyH("RIGHT")

    f.check = f:CreateTexture(nil, "OVERLAY")
    f.check:SetTexture(ns.MEDIA .. "check")
    f.check:SetSize(18, 18)
    f.check:SetPoint("RIGHT", -12, 1)

    f.title = f:CreateFontString(nil, "OVERLAY")
    TS.Theme.Fit(f.title) -- que quepa (Core/Theme.lua)
    f.title:SetFont(STANDARD_TEXT_FONT, 13, "")
    f.title:SetTextColor(0.96, 0.96, 0.97)
    f.title:SetPoint("TOPLEFT", f.icon, "TOPRIGHT", 11, 0)
    f.title:SetPoint("RIGHT", f.value, "LEFT", -8, 0)
    f.title:SetJustifyH("LEFT")
    f.title:SetWordWrap(false)

    f.sub = f:CreateFontString(nil, "OVERLAY")
    TS.Theme.Fit(f.sub) -- que quepa (Core/Theme.lua)
    f.sub:SetFont(STANDARD_TEXT_FONT, 11, "")
    f.sub:SetTextColor(0.62, 0.64, 0.70)
    f.sub:SetPoint("TOPLEFT", f.title, "BOTTOMLEFT", 0, -3)
    f.sub:SetPoint("RIGHT", f.value, "LEFT", -8, 0)
    f.sub:SetJustifyH("LEFT")
    f.sub:SetWordWrap(false)

    f.barBg = f:CreateTexture(nil, "ARTWORK")
    f.barBg:SetTexture(ns.WHITE)
    f.barBg:SetVertexColor(1, 1, 1, 0.08)
    f.barBg:SetPoint("BOTTOMLEFT", f.icon, "BOTTOMRIGHT", 11, -6)
    f.barBg:SetPoint("RIGHT", -14, 0)
    f.barBg:SetHeight(3)

    f.bar = f:CreateTexture(nil, "OVERLAY")
    f.bar:SetTexture(ns.WHITE)
    f.bar:SetPoint("TOPLEFT", f.barBg)
    f.bar:SetPoint("BOTTOMLEFT", f.barBg)
    f.bar:SetHeight(3)

    -- entrada
    local ag = f:CreateAnimationGroup()
    local a0 = ag:CreateAnimation("Alpha")
    a0:SetFromAlpha(0)
    a0:SetToAlpha(0)
    a0:SetDuration(0)
    a0:SetOrder(1)
    local t0 = ag:CreateAnimation("Translation")
    t0:SetOffset(0, 12)
    t0:SetDuration(0)
    t0:SetOrder(1)
    local a = ag:CreateAnimation("Alpha")
    a:SetFromAlpha(0)
    a:SetToAlpha(1)
    a:SetDuration(0.25)
    a:SetOrder(2)
    local t = ag:CreateAnimation("Translation")
    t:SetOffset(0, -12)
    t:SetDuration(0.25)
    t:SetSmoothing("OUT")
    t:SetOrder(2)
    f.anim = ag

    -- salida
    local out = f:CreateAnimationGroup()
    local o = out:CreateAnimation("Alpha")
    o:SetFromAlpha(1)
    o:SetToAlpha(0)
    o:SetDuration(0.4)
    out:SetScript("OnFinished", function() Release(f) end)
    f.out = out

    f:SetScript("OnUpdate", TS.GuardScript("QR", "avisos", function(self, dt)
        if self.out:IsPlaying() then return end
        self.remaining = (self.remaining or 0) - dt
        if self.remaining <= 0 and not self:IsMouseOver() then
            self.out:Play()
        end
    end))
    f:SetScript("OnClick", function(self) self.out:Play() end)
    return f
end

---------------------------------------------------------------------------
-- API: TO:Show{ kind, title, sub, value, progress, done, sound, duration, key }
---------------------------------------------------------------------------
function TO:Show(d)
    if not anchor then return end
    local f = d.key and byKey[d.key]
    local fresh = false
    if not f then
        if #shown >= MAX then Release(shown[#shown]) end
        f = table.remove(pool) or CreateToast()
        table.insert(shown, 1, f)
        fresh = true
    end
    f.key = d.key
    if d.key then byKey[d.key] = f end

    local r, g, b = ns.KindColor(d.kind or "quest")
    f:SetBackdropBorderColor(r, g, b, 0.55)
    f.accent:SetVertexColor(r, g, b, 1)
    f.glow:SetVertexColor(r, g, b, 0.55)
    f.icon:SetTexture(ns.KindIcon(d.kind or "quest"))
    f.title:SetText(d.title or "")
    f.sub:SetText(d.sub or "")
    f.sub:SetShown(d.sub ~= nil and d.sub ~= "")
    f.value:SetText(d.value or "")
    f.value:SetTextColor(r, g, b)
    f.value:SetShown(d.value ~= nil and not d.done)
    f.check:SetVertexColor(0.35, 0.9, 0.5)
    f.check:SetShown(d.done and true or false)

    if d.progress then
        local p = math.max(0, math.min(1, d.progress))
        f.barBg:Show()
        f.bar:Show()
        f.bar:SetVertexColor(r, g, b)
        f.bar:SetWidth(math.max(1, (W - 14 - 14 - 32 - 11) * p))
    else
        f.barBg:Hide()
        f.bar:Hide()
    end

    f.remaining = d.duration or 3.5
    f.out:Stop()
    f:SetAlpha(1)
    f:Show()
    Layout()
    if fresh then f.anim:Play() end
    if d.sound and Cfg().sounds then ns.PlaySound(d.sound) end
end

---------------------------------------------------------------------------
-- Eventos
---------------------------------------------------------------------------
local function OnProgress(q, obj)
    if not Cfg().progress then return end
    local value = obj.isPercent and (obj.have .. "%") or (obj.need > 1 and (obj.have .. "/" .. obj.need) or nil)
    TO:Show({
        key = q.id .. ":" .. obj.index,
        kind = obj.kind,
        title = obj.label,
        sub = obj.finished and Tr("¡Objetivo completado!") or q.title,
        value = value,
        progress = obj.need > 0 and obj.have / obj.need or nil,
        done = obj.finished,
        sound = obj.finished and ns.SOUNDS.objective or nil,
    })
end

local function OnReady(q)
    if not Cfg().ready then return end
    TO:Show({
        key = q.id .. ":ready",
        kind = "turnin",
        title = Tr("¡Lista para entregar!"),
        sub = q.title,
        done = true,
        sound = ns.SOUNDS.ready,
        duration = 5,
    })
end

-- Retail manda (questID); los clientes clásicos como Forever mandan (índice, questID)
local function OnAccepted(_, a, b)
    local questID = b or a
    if not Cfg().accepted or not questID then return end
    C_Timer.After(0.4, function()
        local q = QD:GetQuest(questID)
        if not q then return end
        local title = Tr("Nueva misión")
        if q.isWorld then title = Tr("Misión de mundo") elseif q.isTask then title = Tr("Objetivo de zona") end
        TO:Show({ key = questID .. ":new", kind = q.kind, title = title, sub = q.title, duration = 3 })
    end)
end

local function OnTurnedIn(_, questID, xp, money)
    if not Cfg().turnedIn or type(questID) ~= "number" then return end
    xp, money = tonumber(xp), tonumber(money)
    local q = QD.quests[questID]
    local title = (q and q.title) or (C_QuestLog.GetTitleForQuestID and C_QuestLog.GetTitleForQuestID(questID)) or ""
    local value
    if xp and xp > 0 then
        value = "+" .. ns.Short(xp) .. Tr(" PX")
    elseif money and money > 0 then
        local ok, s = pcall(GetMoneyString, money, true)
        value = ok and s or nil
    end
    TO:Show({ key = questID .. ":done", kind = "turnin", title = Tr("Misión entregada"), sub = title, value = value, duration = 3.5 })
end

local lastArea = {}
local function OnArea(poi)
    if not Cfg().zone then return end
    local now = GetTime()
    if lastArea[poi.questID] and now - lastArea[poi.questID] < 300 then return end
    lastArea[poi.questID] = now
    TO:Show({
        key = poi.questID .. ":zone",
        kind = poi.kind,
        title = Tr("Estás en la zona"),
        sub = poi.title,
        value = ns.KINDS[poi.kind] and Tr(ns.KINDS[poi.kind].label),
        sound = ns.SOUNDS.progress,
        duration = 3,
    })
end

---------------------------------------------------------------------------
-- Mover los avisos
---------------------------------------------------------------------------
local function SavePoint()
    local p, _, rp, x, y = anchor:GetPoint(1)
    ns.db.toasts.point = { p, rp, ns.Round(x), ns.Round(y) }
end

function TO:SetUnlocked(on)
    if not mover then
        mover = CreateFrame("Frame", nil, anchor, "BackdropTemplate")
        mover:SetAllPoints(anchor)
        mover:SetBackdrop({ bgFile = ns.WHITE, edgeFile = ns.WHITE, edgeSize = 1 })
        mover:SetBackdropColor(0.91, 0.71, 0.13, 0.18)
        mover:SetBackdropBorderColor(0.91, 0.71, 0.13, 0.9)
        mover:SetFrameStrata("DIALOG")
        local t = mover:CreateFontString(nil, "OVERLAY")
        TS.Theme.Fit(t) -- que quepa (Core/Theme.lua)
        t:SetFont(STANDARD_TEXT_FONT, 12, "OUTLINE")
        t:SetPoint("CENTER")
        t:SetText(Tr("Arrástrame · clic derecho para terminar"))
        mover:EnableMouse(true)
        mover:RegisterForDrag("LeftButton")
        mover:SetScript("OnDragStart", function() anchor:StartMoving() end)
        mover:SetScript("OnDragStop", function()
            anchor:StopMovingOrSizing()
            SavePoint()
        end)
        mover:SetScript("OnMouseUp", function(_, btn)
            if btn == "RightButton" then TO:SetUnlocked(false) end
        end)
    end
    mover:SetShown(on)
    self.unlocked = on
    ns:Fire("TOASTS_UNLOCK", on)
end

function TO:ApplyPoint()
    local p = ns.db.toasts.point
    anchor:ClearAllPoints()
    anchor:SetPoint(p[1] or "TOP", UIParent, p[2] or "TOP", p[3] or 0, p[4] or -150)
end

function TO:Demo()
    TO:Show({ key = "demo1", kind = "kill", title = Tr("Lobos sarnosos"), sub = Tr("Problemas en el bosque"), value = "5/8", progress = 5 / 8 })
    C_Timer.After(0.6, function()
        TO:Show({ key = "demo2", kind = "loot", title = Tr("Pieles de lobo"), sub = Tr("¡Objetivo completado!"), value = "10/10", progress = 1, done = true, sound = ns.SOUNDS.objective })
    end)
    C_Timer.After(1.2, function()
        TO:Show({ key = "demo3", kind = "turnin", title = Tr("¡Lista para entregar!"), sub = Tr("Problemas en el bosque"), done = true, sound = ns.SOUNDS.ready, duration = 5 })
    end)
end

function TO:OnLogin()
    QD = ns.QuestData
    anchor = CreateFrame("Frame", "QuestRadarToastAnchor", UIParent)
    anchor:SetSize(W, H)
    anchor:SetMovable(true)
    anchor:SetClampedToScreen(true)
    anchor:SetFrameStrata("HIGH")
    self:ApplyPoint()

    ns:Listen("OBJECTIVE_PROGRESS", OnProgress)
    ns:Listen("QUEST_READY", OnReady)
    ns:Listen("ENTERED_QUEST_AREA", OnArea)
    ns:Listen("CONFIG_TOASTS", function(key) if key == nil or key == "point" then TO:ApplyPoint() end end)
    ns:On("QUEST_ACCEPTED", OnAccepted)
    ns:On("QUEST_TURNED_IN", OnTurnedIn)
end
