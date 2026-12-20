-- Quest Radar · aceptar / entregar misiones automáticamente y marcar la mejor recompensa
-- Mantén pulsado Mayús (Shift) al hablar con un PNJ para hacerlo a mano.
local _, TS = ...; local ns = TS.QR
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local AU = ns:NewModule("Automation")

local function Cfg() return ns.db.auto end
local function Paused() return IsShiftKeyDown() end

local function Pass(ok, ...)
    if ok then return ... end
end
local function Call(fn, ...)
    if not fn then return nil end
    return Pass(pcall(fn, ...))
end

---------------------------------------------------------------------------
-- Conversaciones (gossip) y saludos de misión
---------------------------------------------------------------------------
local function OnGossip()
    local cfg = Cfg()
    if Paused() or not (cfg.accept or cfg.turnIn) or not C_GossipInfo then return end
    if cfg.turnIn then
        for _, q in ipairs(Call(C_GossipInfo.GetActiveQuests) or {}) do
            if q.isComplete and q.questID then
                C_GossipInfo.SelectActiveQuest(q.questID)
                return
            end
        end
    end
    if cfg.accept then
        for _, q in ipairs(Call(C_GossipInfo.GetAvailableQuests) or {}) do
            if q.questID and not q.isIgnored then
                C_GossipInfo.SelectAvailableQuest(q.questID)
                return
            end
        end
    end
end

local function OnGreeting()
    local cfg = Cfg()
    if Paused() then return end
    if cfg.turnIn then
        for i = 1, (Call(GetNumActiveQuests) or 0) do
            local _, isComplete = GetActiveTitle(i)
            if isComplete then
                SelectActiveQuest(i)
                return
            end
        end
    end
    if cfg.accept and (Call(GetNumAvailableQuests) or 0) > 0 then
        SelectAvailableQuest(1)
    end
end

---------------------------------------------------------------------------
-- Ventana de misión
---------------------------------------------------------------------------
local function OnDetail()
    if Paused() or not Cfg().accept then return end
    -- las misiones de aceptación automática y de JcJ las gestiona el juego
    if Call(QuestGetAutoAccept) then return end
    if QuestFlagsPVP and Call(QuestFlagsPVP) then return end
    AcceptQuest()
end

local function OnProgress()
    if Paused() or not Cfg().turnIn then return end
    if Call(IsQuestCompletable) then
        CompleteQuest()
    end
end

-- Recompensa más valiosa (por precio de venta)
local marker
local function GetMarker()
    if marker then return marker end
    marker = CreateFrame("Frame", nil, UIParent)
    marker:SetSize(40, 40)
    marker:SetFrameStrata("DIALOG")
    marker.glow = marker:CreateTexture(nil, "BACKGROUND")
    marker.glow:SetTexture(ns.MEDIA .. "glow")
    marker.glow:SetBlendMode("ADD")
    marker.glow:SetVertexColor(0.95, 0.75, 0.2, 0.9)
    marker.glow:SetSize(70, 70)
    marker.glow:SetPoint("CENTER")
    marker.coin = marker:CreateTexture(nil, "OVERLAY")
    marker.coin:SetTexture("Interface\\MoneyFrame\\UI-GoldIcon")
    marker.coin:SetSize(16, 16)
    marker.coin:SetPoint("TOPLEFT", -4, 4)
    marker.text = marker:CreateFontString(nil, "OVERLAY")
    marker.text:SetFont(STANDARD_TEXT_FONT, 10, "OUTLINE")
    marker.text:SetTextColor(1, 0.82, 0.2)
    marker.text:SetPoint("BOTTOMLEFT", marker, "TOPLEFT", 0, 2)
    marker.text:SetText(Tr("Más valiosa"))
    local ag = marker.glow:CreateAnimationGroup()
    ag:SetLooping("BOUNCE")
    local a = ag:CreateAnimation("Alpha")
    a:SetFromAlpha(0.4)
    a:SetToAlpha(1)
    a:SetDuration(0.7)
    marker.anim = ag
    return marker
end

local function HideMarker()
    if marker then
        marker:Hide()
        marker.anim:Stop()
    end
end

local function FindChoiceButton(index)
    local rf = QuestInfoFrame and QuestInfoFrame.rewardsFrame
    local buttons = rf and rf.RewardButtons
    if not buttons then return nil end
    for _, btn in ipairs(buttons) do
        if btn.type == "choice" and btn:GetID() == index and btn:IsVisible() then
            return btn
        end
    end
end

local retries = 0
local function MarkBestReward()
    local n = Call(GetNumQuestChoices) or 0
    if n < 2 then return end
    local best, bestPrice, missing = nil, -1, false
    for i = 1, n do
        local link = GetQuestItemLink("choice", i)
        if link then
            local price = select(11, (C_Item and C_Item.GetItemInfo or GetItemInfo)(link))
            if price == nil then
                missing = true
            elseif price > bestPrice then
                best, bestPrice = i, price
            end
        else
            missing = true
        end
    end
    -- Allegro: GearAdvisor elige la recompensa que más te mejora (si alguna lo hace);
    -- si ninguna es mejora, se mantiene la más valiosa por precio de venta.
    local upgrade, pending
    if ns.RewardAdvisor then upgrade, pending = ns.RewardAdvisor(n) end
    if (missing or pending) and retries < 5 then
        retries = retries + 1
        C_Timer.After(0.3, MarkBestReward)
        return
    end
    if not upgrade and (not best or bestPrice <= 0) then return end
    local pick = upgrade and upgrade.index or best

    local cfg = Cfg()
    if cfg.pickBest and cfg.turnIn and not Paused() and (Call(GetQuestMoneyToGet) or 0) <= 0 then
        GetQuestReward(pick)
        return
    end
    if cfg.bestReward then
        local btn = FindChoiceButton(pick)
        if btn then
            local m = GetMarker()
            m:SetParent(btn)
            m:ClearAllPoints()
            local icon = btn.Icon or _G[btn:GetName() and (btn:GetName() .. "IconTexture") or ""]
            m:SetPoint("CENTER", icon or btn, "CENTER")
            m:SetFrameLevel(btn:GetFrameLevel() + 5)
            if upgrade then
                m.text:SetText(upgrade.label)
                m.text:SetTextColor(upgrade.color[1], upgrade.color[2], upgrade.color[3])
                m.glow:SetVertexColor(upgrade.color[1], upgrade.color[2], upgrade.color[3], 0.9)
                m.coin:Hide()
            else
                m.text:SetText(Tr("Más valiosa"))
                m.text:SetTextColor(1, 0.82, 0.2)
                m.glow:SetVertexColor(0.95, 0.75, 0.2, 0.9)
                m.coin:Show()
            end
            m:Show()
            m.anim:Play()
        end
    end
end

local function OnComplete()
    HideMarker()
    retries = 0
    local cfg = Cfg()
    local n = Call(GetNumQuestChoices) or 0
    if cfg.turnIn and not Paused() and n <= 1 and (Call(GetQuestMoneyToGet) or 0) <= 0 then
        GetQuestReward(n)
        return
    end
    -- esperar a que se dibujen los botones de recompensa
    C_Timer.After(0.05, MarkBestReward)
end

function AU:OnLogin()
    ns:On("GOSSIP_SHOW", OnGossip)
    ns:On("QUEST_GREETING", OnGreeting)
    ns:On("QUEST_DETAIL", OnDetail)
    ns:On("QUEST_PROGRESS", OnProgress)
    ns:On("QUEST_COMPLETE", OnComplete)
    ns:On("QUEST_FINISHED", HideMarker)
end
