-- Quest Radar · botón para usar el objeto de la misión más cercana
-- Asígnale una tecla en Opciones > Atajos de teclado > Quest Radar.
local _, TS = ...; local ns = TS.QR
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local IB = ns:NewModule("ItemButton")

local btn
local current       -- { logIndex, questID, itemID, link, texture }
local dirty = false

local function Cfg() return ns.db.item end

local function Pass(ok, ...)
    if ok then return ... end
end
local function Call(fn, ...)
    if not fn then return nil end
    return Pass(pcall(fn, ...))
end

---------------------------------------------------------------------------
-- Elegir el objeto: primero los que están a alcance, luego el más cercano
---------------------------------------------------------------------------
-- Misiones con objeto usable: se recalcula solo cuando cambia el registro
local candidates = {}
local function RefreshCandidates()
    wipe(candidates)
    for _, info in ipairs(ns.QuestData:CollectLog()) do
        if not info.isHeader and info.questID then
            local link, texture, charges, showWhenComplete = Call(GetQuestLogSpecialItemInfo, info.index)
            local itemID = link and tonumber(link:match("item:(%d+)"))
            if itemID then
                local complete = Call(C_QuestLog.IsComplete, info.questID) or info.isComplete
                if not complete or showWhenComplete then
                    candidates[#candidates + 1] = {
                        logIndex = info.index, questID = info.questID, itemID = itemID,
                        link = link, texture = texture, charges = charges,
                    }
                end
            end
        end
    end
end

-- de los candidatos, primero los que están a alcance, luego el más cercano
local function FindBest()
    local best, bestScore
    for _, c in ipairs(candidates) do
        local distSq = Call(C_QuestLog.GetDistanceSqToQuest, c.questID) or 1e12
        local inRange = Call(IsQuestLogSpecialItemInRange, c.logIndex) == 1
        local score = distSq - (inRange and 1e13 or 0)
        if not bestScore or score < bestScore then
            best, bestScore = c, score
        end
    end
    return best
end

---------------------------------------------------------------------------
-- Botón seguro
---------------------------------------------------------------------------
local function UpdateCooldown()
    if not (btn and current) then return end
    local start, duration, enable = Call(GetQuestLogSpecialItemCooldown, current.logIndex)
    if start and duration and duration > 0 and enable ~= 0 then
        btn.cooldown:SetCooldown(start, duration)
    else
        btn.cooldown:Clear()
    end
end

local function UpdateRange()
    if not (btn and current) then return end
    local r = Call(IsQuestLogSpecialItemInRange, current.logIndex)
    if r == 0 then
        btn.icon:SetVertexColor(0.9, 0.3, 0.3)
    else
        btn.icon:SetVertexColor(1, 1, 1)
    end
end

local function UpdateHotkey()
    if not btn then return end
    local key = GetBindingKey("CLICK QuestRadarItemButton:LeftButton")
    if key then
        key = key:gsub("SHIFT%-", "S-"):gsub("CTRL%-", "C-"):gsub("ALT%-", "A-")
        btn.hotkey:SetText(key)
    else
        btn.hotkey:SetText("")
    end
end

local function Create()
    btn = CreateFrame("Button", "QuestRadarItemButton", UIParent, "SecureActionButtonTemplate, BackdropTemplate")
    btn:SetSize(Cfg().size, Cfg().size)
    btn:RegisterForClicks("AnyUp", "AnyDown")
    btn:SetAttribute("type", "item")
    btn:SetMovable(true)
    btn:SetClampedToScreen(true)
    btn:RegisterForDrag("LeftButton")
    btn:SetBackdrop({ bgFile = ns.WHITE, edgeFile = ns.WHITE, edgeSize = 1 })
    btn:SetBackdropColor(0.06, 0.06, 0.08, 0.9)
    btn:SetBackdropBorderColor(0.91, 0.71, 0.13, 0.9)

    btn.glow = btn:CreateTexture(nil, "BACKGROUND", nil, -1)
    btn.glow:SetTexture(ns.MEDIA .. "glow")
    btn.glow:SetBlendMode("ADD")
    btn.glow:SetVertexColor(0.91, 0.71, 0.13, 0.5)
    btn.glow:SetPoint("CENTER")

    btn.icon = btn:CreateTexture(nil, "ARTWORK")
    btn.icon:SetPoint("TOPLEFT", 2, -2)
    btn.icon:SetPoint("BOTTOMRIGHT", -2, 2)
    btn.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    btn.cooldown = CreateFrame("Cooldown", nil, btn, "CooldownFrameTemplate")
    btn.cooldown:SetAllPoints(btn.icon)

    btn.hotkey = btn:CreateFontString(nil, "OVERLAY")
    btn.hotkey:SetFont(STANDARD_TEXT_FONT, 11, "OUTLINE")
    btn.hotkey:SetPoint("TOPRIGHT", -3, -3)
    btn.hotkey:SetTextColor(0.85, 0.85, 0.85)

    btn.count = btn:CreateFontString(nil, "OVERLAY")
    btn.count:SetFont(STANDARD_TEXT_FONT, 12, "OUTLINE")
    btn.count:SetPoint("BOTTOMRIGHT", -3, 3)

    btn.label = btn:CreateFontString(nil, "OVERLAY")
    btn.label:SetFont(STANDARD_TEXT_FONT, 10, "OUTLINE")
    btn.label:SetPoint("TOP", btn, "BOTTOM", 0, -3)
    btn.label:SetTextColor(0.91, 0.71, 0.13)
    btn.label:SetText(Tr("Objeto de misión"))

    local hl = btn:CreateTexture(nil, "HIGHLIGHT")
    hl:SetTexture(ns.WHITE)
    hl:SetVertexColor(1, 1, 1, 0.12)
    hl:SetAllPoints(btn.icon)

    btn:SetScript("OnDragStart", function(self)
        if IsShiftKeyDown() and not InCombatLockdown() then self:StartMoving() end
    end)
    btn:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local p, _, rp, x, y = self:GetPoint(1)
        ns.db.item.point = { p, rp, ns.Round(x), ns.Round(y) }
    end)
    btn:SetScript("OnEnter", function(self)
        if not current then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetHyperlink(current.link)
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(Tr("Mayús + arrastrar: mover el botón"), 0.6, 0.62, 0.68)
        GameTooltip:Show()
    end)
    btn:SetScript("OnLeave", function() GameTooltip:Hide() end)

    local p = Cfg().point
    btn:SetPoint(p[1] or "CENTER", UIParent, p[2] or "CENTER", p[3] or 0, p[4] or -220)
    btn:Hide()
end

function IB:Update(forceVisual)
    if not btn then return end
    if InCombatLockdown() then
        dirty = true
        return
    end
    dirty = false
    local best = Cfg().enabled and FindBest() or nil
    if not best then
        current = nil
        if btn:IsShown() or btn:GetAttribute("item") then
            btn:SetAttribute("item", nil)
            btn:Hide()
        end
        return
    end
    local same = current and current.itemID == best.itemID and current.logIndex == best.logIndex and btn:IsShown()
    current = best
    if same and not forceVisual then
        UpdateRange()
        return
    end
    btn:SetAttribute("item", "item:" .. best.itemID)
    btn:SetSize(Cfg().size, Cfg().size)
    btn.glow:SetSize(Cfg().size * 1.8, Cfg().size * 1.8)
    btn.icon:SetTexture(best.texture)
    btn.count:SetText((best.charges and best.charges > 1) and best.charges or "")
    btn:Show()
    UpdateCooldown()
    UpdateRange()
    UpdateHotkey()
end

function IB:OnLogin()
    Create()
    local function req()
        ns:Debounce("itembutton", 0.3, function()
            RefreshCandidates()
            IB:Update(true)
        end)
    end
    ns:Listen("QUESTS_UPDATED", req)
    ns:Listen("CONFIG_ITEM", req)
    ns:On("BAG_UPDATE_DELAYED", req)
    ns:On("ZONE_CHANGED", req)
    ns:On("ZONE_CHANGED_NEW_AREA", req)
    ns:On("PLAYER_REGEN_ENABLED", function() if dirty then IB:Update(true) end end)
    ns:On("BAG_UPDATE_COOLDOWN", UpdateCooldown)
    ns:On("UPDATE_BINDINGS", UpdateHotkey)
    -- la distancia cambia al moverse: revisar de vez en cuando
    C_Timer.NewTicker(2, TS.GuardScript("QR", "botón de objeto", function()
        if #candidates > 1 and not InCombatLockdown() and Cfg().enabled then IB:Update() end
    end))
    C_Timer.NewTicker(0.25, TS.GuardScript("QR", "botón de objeto", function()
        if btn:IsShown() then UpdateRange() end
    end))
    req()
end
