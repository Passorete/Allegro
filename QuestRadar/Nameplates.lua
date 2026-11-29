-- Quest Radar · iconos sobre los enemigos (placas de nombre)
local _, TS = ...; local ns = TS.QR
local NP = ns:NewModule("Plates")
local Safe = ns.Safe
local QD

local active = {}   -- unidad -> placa
NP.results = {}     -- Tempo Suite: unidad -> último resultado mostrado ({ {kind, count, ...} })
local addedAt = {}  -- unidad -> momento en que apareció (para el repaso periódico)
local RECHECK_WINDOW = 6  -- segundos en los que se vuelve a leer una placa nueva

local function Cfg() return ns.db.plates end

local function GetPlate(unit)
    if not (C_NamePlate and C_NamePlate.GetNamePlateForUnit) then return nil end
    local ok, plate = pcall(C_NamePlate.GetNamePlateForUnit, unit)
    if ok and plate and not ns.IsSecret(plate) then return plate end
end

---------------------------------------------------------------------------
-- Construcción del indicador (hasta 2 iconos por enemigo)
---------------------------------------------------------------------------
local function CreateIcon(parent)
    local b = CreateFrame("Frame", nil, parent)
    b:SetSize(26, 26)

    b.glow = b:CreateTexture(nil, "BACKGROUND")
    b.glow:SetTexture(ns.MEDIA .. "glow")
    b.glow:SetPoint("CENTER")
    b.glow:SetBlendMode("ADD")

    b.icon = b:CreateTexture(nil, "ARTWORK")
    b.icon:SetAllPoints()

    b.count = b:CreateFontString(nil, "OVERLAY")
    b.count:SetFont(STANDARD_TEXT_FONT, 12, "OUTLINE")
    b.count:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", 5, -3)
    b.count:SetShadowOffset(1, -1)

    local ag = b.glow:CreateAnimationGroup()
    ag:SetLooping("BOUNCE")
    local a = ag:CreateAnimation("Alpha")
    a:SetFromAlpha(0.25)
    a:SetToAlpha(0.55)
    a:SetDuration(1.4)
    a:SetSmoothing("IN_OUT")
    b.pulse = ag
    return b
end

local function GetIndicator(plate)
    local f = plate.QuestRadarIndicator
    if f then return f end
    f = CreateFrame("Frame", nil, plate)
    f:SetFrameStrata("HIGH")
    f:SetSize(26, 26)
    f.icons = { CreateIcon(f), CreateIcon(f) }

    local ag = f:CreateAnimationGroup()
    ag:SetLooping("BOUNCE")
    local t = ag:CreateAnimation("Translation")
    t:SetOffset(0, 4)
    t:SetDuration(0.75)
    t:SetSmoothing("IN_OUT")
    f.bob = ag

    plate.QuestRadarIndicator = f
    return f
end

local function Anchor(plate, f)
    local cfg = Cfg()
    local uf = plate.UnitFrame
    local bar = uf and uf.HealthBarsContainer
    if bar and not bar:IsShown() then bar = nil end
    local name = uf and uf.name
    if name and not name:IsShown() then name = nil end

    f:ClearAllPoints()
    if cfg.position == "LEFT" then
        f:SetPoint("RIGHT", bar or plate, "LEFT", -4, 0)
    elseif cfg.position == "RIGHT" then
        f:SetPoint("LEFT", bar or plate, "RIGHT", 4, 0)
    else
        local target = name or bar or plate
        f:SetPoint("BOTTOM", target, "TOP", 0, (target == plate) and 0 or 3)
    end
end

local function Hide(plate)
    local f = plate and plate.QuestRadarIndicator
    if not f then return end
    f:Hide()
    f.bob:Stop()
    for _, b in ipairs(f.icons) do b.pulse:Stop() end
end

local function Render(plate, result)
    local cfg = Cfg()
    if not result or #result == 0 then
        Hide(plate)
        return
    end
    local f = GetIndicator(plate)
    local size = cfg.size
    local shown = 0
    local horizontal = cfg.position ~= "TOP"
    for i, b in ipairs(f.icons) do
        local r = result[i]
        if r then
            shown = shown + 1
            local cr, cg, cb = ns.KindColor(r.kind)
            b:SetSize(size, size)
            b.icon:SetTexture(ns.KindIcon(r.kind))
            b.glow:SetSize(size * 1.6, size * 1.6)
            b.glow:SetVertexColor(cr, cg, cb)
            b.count:SetFont(STANDARD_TEXT_FONT, math.max(10, math.floor(size * 0.46)), "OUTLINE")
            if cfg.showCount and r.count and r.count > 0 and not (r.count == 1 and not r.isPercent) then
                b.count:SetText(r.isPercent and (r.count .. "%") or r.count)
                b.count:Show()
            else
                b.count:Hide()
            end
            b:ClearAllPoints()
            if i == 1 then
                b:SetPoint("CENTER", f, "CENTER", 0, 0)
            elseif horizontal then
                local prev = f.icons[i - 1]
                if cfg.position == "LEFT" then
                    b:SetPoint("RIGHT", prev, "LEFT", -3, 0)
                else
                    b:SetPoint("LEFT", prev, "RIGHT", 3, 0)
                end
            else
                b:SetPoint("LEFT", f.icons[i - 1], "RIGHT", 3, 0)
            end
            b:Show()
            if cfg.animate then
                if not b.pulse:IsPlaying() then b.pulse:Play() end
            else
                b.pulse:Stop()
                b.glow:SetAlpha(0.35)
            end
        else
            b:Hide()
            b.pulse:Stop()
        end
    end
    -- centrar el grupo cuando hay 2 iconos arriba
    if shown == 2 and not horizontal then
        f.icons[1]:ClearAllPoints()
        f.icons[1]:SetPoint("RIGHT", f, "CENTER", -1.5, 0)
        f.icons[2]:ClearAllPoints()
        f.icons[2]:SetPoint("LEFT", f, "CENTER", 1.5, 0)
    end
    f:SetSize(size, size)
    Anchor(plate, f)
    f:Show()
    if cfg.animate then
        if not f.bob:IsPlaying() then f.bob:Play() end
    else
        f.bob:Stop()
    end
end

---------------------------------------------------------------------------
-- Actualización
---------------------------------------------------------------------------
local function ShouldSkip(unit)
    if Safe(UnitIsPlayer(unit)) then return true end
    if UnitIsGameObject and Safe(UnitIsGameObject(unit)) then return true end
    if Safe(UnitIsDead(unit)) then return true end
    return false
end

-- fromTick: el repaso periódico necesita 2 lecturas vacías seguidas para quitar
-- un icono (el juego a veces tarda en cargar el tooltip y el icono parpadeaba)
function NP:UpdateUnit(unit, fromTick)
    local plate = active[unit]
    if not plate then return end
    if not Cfg().enabled or ShouldSkip(unit) then
        NP.results[unit] = nil
        Hide(plate)
        return
    end
    local result = QD:ScanUnit(unit)
    if result == nil then return end -- no se pudo leer: mantener lo que hubiera
    local f = plate.QuestRadarIndicator
    if #result == 0 and fromTick and f and f:IsShown() then
        f.misses = (f.misses or 0) + 1
        if f.misses < 2 then return end
    end
    if f then f.misses = 0 end
    NP.results[unit] = (#result > 0) and result or nil
    -- no volver a dibujar si nada ha cambiado (evita destellos)
    local sig = ""
    for _, r in ipairs(result) do sig = sig .. r.kind .. (r.count or "") .. ";" end
    if f and f:IsShown() and f.sig == sig then return end
    Render(plate, result)
    if plate.QuestRadarIndicator then plate.QuestRadarIndicator.sig = sig end
end

function NP:UpdateAll(fromTick)
    local now = GetTime()
    for unit in pairs(active) do
        -- el repaso periódico solo relee las placas recién aparecidas: su tooltip
        -- puede tardar en cargar. Las demás se releen cuando cambia el registro.
        if not fromTick or now - (addedAt[unit] or 0) < RECHECK_WINDOW then
            self:UpdateUnit(unit, fromTick)
        end
    end
end

function NP:OnAdded(unit)
    local plate = GetPlate(unit)
    if not plate then return end
    active[unit] = plate
    addedAt[unit] = GetTime()
    local f = plate.QuestRadarIndicator
    if f then f.sig, f.misses = nil, 0 end   -- placa reciclada: empezar de cero
    self:UpdateUnit(unit)
    -- los datos del tooltip a veces llegan un poco después
    C_Timer.After(0.4, function()
        if active[unit] == plate then NP:UpdateUnit(unit) end
    end)
end

function NP:OnRemoved(unit)
    if not unit then return end
    local plate = active[unit] or GetPlate(unit)
    active[unit] = nil
    addedAt[unit] = nil
    NP.results[unit] = nil
    Hide(plate)
end

-- Tempo Suite: los iconos de misión solo salen en las placas que el juego enseña;
-- por defecto el juego las enseña muy cerca (20 m en Classic), así que se amplía al máximo
local MAX_PLATE_DISTANCE = (TempoAPI and TempoAPI.IsRetail and TempoAPI.IsRetail()) and 60 or 41
NP.MAX_DISTANCE = MAX_PLATE_DISTANCE
function NP:ApplyCVars()
    if Cfg().enabled and Cfg().autoEnemyPlates then
        ns:SetCVar("nameplateShowEnemies", 1)
    end
    local d = Cfg().distance or 0
    if Cfg().enabled and d >= 0 then
        ns:SetCVar("nameplateMaxDistance", (d == 0) and MAX_PLATE_DISTANCE or math.min(d, MAX_PLATE_DISTANCE))
    else
        ns:RestoreCVar("nameplateMaxDistance")
    end
end

function NP:OnLogin()
    QD = ns.QuestData
    ns:On("NAME_PLATE_UNIT_ADDED", function(_, unit) NP:OnAdded(unit) end)
    ns:On("NAME_PLATE_UNIT_REMOVED", function(_, unit) NP:OnRemoved(unit) end)
    ns:Listen("QUESTS_UPDATED", function()
        ns:Debounce("plates", 0.2, function() NP:UpdateAll() end)
    end)
    ns:Listen("CONFIG_PLATES", function(key)
        if key == "autoEnemyPlates" or key == "enabled" or key == "distance" then NP:ApplyCVars() end
        for _, plate in pairs(active) do
            if plate.QuestRadarIndicator then plate.QuestRadarIndicator.sig = nil end
        end
        NP:UpdateAll()
    end)
    -- repaso periódico (por si el tooltip tardó en cargar)
    C_Timer.NewTicker(1, TS.GuardScript("QR", "placas", function()
        if Cfg().enabled and next(active) then NP:UpdateAll(true) end
    end))
    -- placas que ya estaban visibles al cargar
    if C_NamePlate and C_NamePlate.GetNamePlates then
        for _, plate in ipairs(C_NamePlate.GetNamePlates() or {}) do
            local unit = plate.namePlateUnitToken
            if unit then active[unit], addedAt[unit] = plate, GetTime() end
        end
    end
    self:ApplyCVars()
    self:UpdateAll()
end
