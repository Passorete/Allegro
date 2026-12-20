-- Quest Radar · aura brillante sobre objetos del mundo (cofres, cajas, objetos de misión y, desde Allegro 2.0.0,
-- hierbas y minerales de tu profesión)
--
-- El juego no deja a los addons ver los objetos del mundo directamente. Lo que sí
-- hace es crear una "placa" para el objeto interactuable más cercano (sistema de
-- interacción suave). Quest Radar activa ese sistema y dibuja el brillo sobre esa
-- placa, así que los objetos se iluminan al acercarte a ellos.
local _, TS = ...; local ns = TS.QR
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local OB = ns:NewModule("Objects")
local Safe = ns.Safe
local QD

local active = {}       -- unidad -> placa (solo objetos)
local lastSound = 0

local function Cfg() return ns.db.objects end

local function GetPlate(unit)
    if not (C_NamePlate and C_NamePlate.GetNamePlateForUnit) then return nil end
    local ok, plate = pcall(C_NamePlate.GetNamePlateForUnit, unit)
    if ok and plate and not ns.IsSecret(plate) then return plate end
end

local function IsObject(unit)
    if UnitIsGameObject then
        local ok, v = pcall(UnitIsGameObject, unit)
        if ok and Safe(v) then return true end
    end
    -- Allegro: clientes sin UnitIsGameObject (Classic): mirar el GUID
    local guid = UnitGUID and Safe(UnitGUID(unit))
    return type(guid) == "string" and guid:find("^GameObject%-") ~= nil
end

---------------------------------------------------------------------------
-- Allegro: aviso al encontrar un objeto (cofre, caja, objeto de misión...)
---------------------------------------------------------------------------
local alerted = {}      -- guid o nombre -> momento del último aviso
local ALERT_TEXT = { quest = "Objeto de misión cerca", treasure = "Cofre cerca", herb = "Hierba cerca", ore = "Mineral cerca" }
-- 2.0.0: solo avisan los objetos de misión, los cofres y los puntos de recolección de tu profesión (nunca una
-- silla, un buzón o una puerta); cada grupo tiene su opción
local ALERT_OPTION = { quest = "alertQuest", treasure = "alertChest", herb = "alertGather", ore = "alertGather" }
local function Gathering(kind) return kind == "herb" or kind == "ore" end
OB.Gathering = Gathering

function OB:Alert(unit, kind, obj, name)
    local cfg = Cfg()
    if not cfg.alert or not name or name == "" then return end
    local option = ALERT_OPTION[kind]
    if not option or cfg[option] == false then return end
    -- te falta nivel de profesión para recogerlo: brilla (con el nivel en rojo) pero no avisa
    if Gathering(kind) and obj and obj.can == false then return end
    if cfg.mode == "NONE" or (cfg.mode == "QUEST" and kind ~= "quest") then return end
    local guid = unit and UnitGUID and Safe(UnitGUID(unit))
    local key = guid or name
    local now = GetTime()
    if alerted[key] and now - alerted[key] < 60 then return end
    alerted[key] = now
    local sub = name
    if kind == "quest" and obj and obj.label then sub = name .. " · " .. obj.label end
    if Gathering(kind) and obj and obj.req and obj.prof then sub = string.format("%s · %s %d", name, obj.prof, obj.req) end
    if ns.Toasts and ns.Toasts.Show then
        ns.Toasts:Show({
            key = "object:" .. key, kind = kind, title = Tr(ALERT_TEXT[kind] or ALERT_TEXT.object), sub = sub,
            sound = (cfg.sound and now - lastSound > 4) and ns.SOUNDS.object or nil, duration = 3,
        })
    end
    if cfg.sound then lastSound = now end
end

---------------------------------------------------------------------------
-- El aura
---------------------------------------------------------------------------
local function Tex(f, file, layer, blend)
    local t = f:CreateTexture(nil, layer or "ARTWORK")
    t:SetTexture(ns.MEDIA .. file)
    if blend then t:SetBlendMode(blend) end
    return t
end

local function Loop(region, kind, from, to, duration, smoothing, delay)
    local ag = region:CreateAnimationGroup()
    ag:SetLooping(kind == "Rotation" and "REPEAT" or "BOUNCE")
    local a
    if kind == "Rotation" then
        a = ag:CreateAnimation("Rotation")
        a:SetDegrees(-360)
    else
        a = ag:CreateAnimation("Alpha")
        a:SetFromAlpha(from)
        a:SetToAlpha(to)
    end
    a:SetDuration(duration)
    if smoothing then a:SetSmoothing(smoothing) end
    if delay then a:SetStartDelay(delay) end
    return ag
end

local function CreateAura(plate)
    local f = CreateFrame("Frame", nil, plate)
    f:SetSize(64, 64)
    f:SetPoint("CENTER", plate, "CENTER", 0, 0)
    f.anims = {}

    f.beam = Tex(f, "beam", "BACKGROUND", "ADD")
    f.beam:SetPoint("BOTTOM", f, "CENTER", 0, -6)
    f.anims[#f.anims + 1] = Loop(f.beam, "Alpha", 0.35, 0.7, 1.4, "IN_OUT")

    f.rays = Tex(f, "rays", "BACKGROUND", "ADD")
    f.rays:SetPoint("CENTER")
    f.rays:SetAlpha(0.55)
    f.anims[#f.anims + 1] = Loop(f.rays, "Rotation", nil, nil, 9)

    f.glow = Tex(f, "glow", "BORDER", "ADD")
    f.glow:SetPoint("CENTER")
    f.anims[#f.anims + 1] = Loop(f.glow, "Alpha", 0.45, 0.95, 0.9, "IN_OUT")

    -- onda que se expande
    f.ring = Tex(f, "ring", "BORDER", "ADD")
    f.ring:SetPoint("CENTER")
    do
        local ag = f.ring:CreateAnimationGroup()
        ag:SetLooping("REPEAT")
        local s = ag:CreateAnimation("Scale")
        s:SetScaleFrom(0.45, 0.45)
        s:SetScaleTo(1.35, 1.35)
        s:SetDuration(1.6)
        s:SetSmoothing("OUT")
        local a = ag:CreateAnimation("Alpha")
        a:SetFromAlpha(0.95)
        a:SetToAlpha(0)
        a:SetDuration(1.6)
        a:SetSmoothing("IN")
        f.anims[#f.anims + 1] = ag
    end

    -- destellos
    f.sparkles = {}
    local spots = { { -0.42, 0.20, 0 }, { 0.38, 0.34, 0.5 }, { 0.05, -0.30, 1.0 } }
    for i, s in ipairs(spots) do
        local t = Tex(f, "sparkle", "OVERLAY", "ADD")
        t.offset = s
        t:SetAlpha(0)
        f.sparkles[i] = t
        local ag = t:CreateAnimationGroup()
        ag:SetLooping("REPEAT")
        local a1 = ag:CreateAnimation("Alpha")
        a1:SetFromAlpha(0)
        a1:SetToAlpha(1)
        a1:SetDuration(0.45)
        a1:SetStartDelay(s[3])
        a1:SetOrder(1)
        local a2 = ag:CreateAnimation("Alpha")
        a2:SetFromAlpha(1)
        a2:SetToAlpha(0)
        a2:SetDuration(0.6)
        a2:SetOrder(2)
        local tr = ag:CreateAnimation("Translation")
        tr:SetOffset(0, 10)
        tr:SetDuration(1.05)
        tr:SetStartDelay(s[3])
        tr:SetOrder(1)
        f.anims[#f.anims + 1] = ag
    end

    f.badge = Tex(f, "quest", "OVERLAY")
    f.badge:SetPoint("BOTTOM", f, "CENTER", 0, 10)

    f.label = f:CreateFontString(nil, "OVERLAY")
    f.label:SetFont(STANDARD_TEXT_FONT, 11, "OUTLINE")
    f.label:SetPoint("TOP", f, "CENTER", 0, -14)

    plate.QuestRadarAura = f
    return f
end

local function HideAura(plate)
    local f = plate and plate.QuestRadarAura
    if not f then return end
    f:Hide()
    for _, ag in ipairs(f.anims) do ag:Stop() end
end

local function ShowAura(plate, kind, obj)
    local cfg = Cfg()
    local f = plate.QuestRadarAura or CreateAura(plate)
    local s = 64 * (cfg.scale or 1)
    local r, g, b = ns.KindColor(kind)

    f:SetSize(s, s)
    f.glow:SetSize(s * 1.7, s * 1.7)
    f.glow:SetVertexColor(r, g, b)
    f.rays:SetSize(s * 1.9, s * 1.9)
    f.rays:SetVertexColor(r, g, b)
    f.ring:SetSize(s * 1.2, s * 1.2)
    f.ring:SetVertexColor(r, g, b)
    f.beam:SetSize(s * 0.6, s * 3.2)
    f.beam:SetVertexColor(r, g, b)
    f.beam:SetShown(cfg.beam)
    for _, t in ipairs(f.sparkles) do
        t:SetSize(s * 0.24, s * 0.24)
        t:ClearAllPoints()
        t:SetPoint("CENTER", f, "CENTER", s * t.offset[1], s * t.offset[2])
        t:SetVertexColor(1, 1, 1)
    end
    f.badge:SetSize(s * 0.42, s * 0.42)
    f.badge:SetTexture(ns.KindIcon(kind))

    if kind == "quest" and obj then
        local txt = obj.label
        if #txt > 28 then txt = txt:sub(1, 26) .. "..." end
        if obj.need and obj.need > 1 and not obj.isPercent then
            txt = string.format("%s  %d/%d", txt, obj.have, obj.need)
        end
        f.label:SetText(txt)
        f.label:SetTextColor(r, g, b)
        f.label:Show()
    elseif kind == "quest" then
        f.label:SetText(Tr("Objeto de misión"))
        f.label:SetTextColor(r, g, b)
        f.label:Show()
    elseif Gathering(kind) and obj and obj.req then
        -- nivel que pide: en rojo si aún no llegas
        local txt = string.format("%s %d", obj.prof or "", obj.req)
        if obj.can == false and type(obj.rank) == "number" then txt = string.format("%s (%d)", txt, obj.rank) end
        f.label:SetText(txt)
        if obj.can == false then f.label:SetTextColor(1, 0.35, 0.3) else f.label:SetTextColor(r, g, b) end
        f.label:Show()
    else
        f.label:Hide()
    end

    if not f:IsShown() or not f.anims[1]:IsPlaying() then
        f:Show()
        for _, ag in ipairs(f.anims) do ag:Play() end
    end

end

---------------------------------------------------------------------------
-- Lógica
---------------------------------------------------------------------------
function OB:UpdateUnit(unit)
    local plate = active[unit]
    if not plate then return end
    local mode = Cfg().mode
    if mode == "NONE" then
        HideAura(plate)
        return
    end
    local kind, obj, name = QD:ClassifyObject(unit)
    if (kind ~= "quest" and mode == "QUEST") or (kind == "object" and mode == "USEFUL") then
        HideAura(plate)
        return
    end
    ShowAura(plate, kind, obj)
    OB:Alert(unit, kind, obj, name)
    OB:Remember(unit, kind, obj, name)
end

function OB:UpdateAll()
    for unit in pairs(active) do self:UpdateUnit(unit) end
end

function OB:OnAdded(unit)
    local plate = GetPlate(unit)
    if not plate then return end
    if not IsObject(unit) then
        -- las placas se reciclan: quitar un aura que se hubiera quedado
        HideAura(plate)
        active[unit] = nil
        return
    end
    active[unit] = plate
    self:UpdateUnit(unit)
    C_Timer.After(0.3, function()
        if active[unit] == plate then OB:UpdateUnit(unit) end
    end)
end

function OB:OnRemoved(unit)
    if not unit then return end
    local plate = active[unit] or GetPlate(unit)
    active[unit] = nil
    HideAura(plate)
end

---------------------------------------------------------------------------
-- Memoria de objetos: el juego solo enseña UN objeto interactuable a la vez,
-- así que recordamos dónde hemos visto cada uno para marcarlos todos en el minimapa.
-- La posición se estima con la media de dónde estabas mientras el objeto estaba a tu alcance.
---------------------------------------------------------------------------
OB.seen = {}
local current          -- clave del objeto que tienes ahora a tu alcance
local EXPIRE = 15 * 60

local function PlayerPos()
    local mapID = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
    local pos = mapID and C_Map.GetPlayerMapPosition(mapID, "player")
    if not pos then return end
    local x, y = pos:GetXY()
    if not x or (x == 0 and y == 0) then return end
    return mapID, x, y
end

function OB:Remember(unit, kind, obj, name)
    if not Cfg().remember or kind == "object" or not ns.KINDS[kind] then return end
    if Gathering(kind) and obj and obj.can == false then return end
    local mapID, x, y = PlayerPos()
    if not mapID then return end
    local guid = Safe(UnitGUID and UnitGUID(unit))
    local key = guid or ((name or "?") .. ":" .. math.floor(x * 400) .. ":" .. math.floor(y * 400))
    local e = self.seen[key]
    if not e or e.mapID ~= mapID then
        e = { mapID = mapID, sx = 0, sy = 0, n = 0, name = name, kind = kind }
        self.seen[key] = e
    end
    e.kind, e.name, e.time = kind, name or e.name, GetTime()
    e.questID = obj and obj.quest and obj.quest.id or e.questID
    e.objIndex = obj and obj.index or e.objIndex
    if e.n < 40 then
        e.sx, e.sy, e.n = e.sx + x, e.sy + y, e.n + 1
        e.x, e.y = e.sx / e.n, e.sy / e.n
    end
    current = key
    ns:Fire("OBJECTS_REMEMBERED")
end

function OB:Forget(key)
    if self.seen[key] then
        self.seen[key] = nil
        ns:Fire("OBJECTS_REMEMBERED")
    end
end

-- objetos recordados en un mapa (para el minimapa)
local remembered = {}
function OB:GetRemembered(mapID)
    local out, now = wipe(remembered), GetTime()
    if not Cfg().remember or Cfg().mode == "NONE" then return out end
    for key, e in pairs(self.seen) do
        if now - e.time > EXPIRE then
            self.seen[key] = nil
        elseif e.mapID == mapID and e.x and (Cfg().mode ~= "QUEST" or e.kind == "quest") then
            out[#out + 1] = e
        end
    end
    return out
end

-- borrar los que ya no hacen falta
local function Prune()
    local changed = false
    for key, e in pairs(OB.seen) do
        if e.questID then
            local q = QD.quests[e.questID]
            local o = q and e.objIndex and q.objectives[e.objIndex]
            if not q or q.complete or (o and o.finished) then
                OB.seen[key] = nil
                changed = true
            end
        end
    end
    if changed then ns:Fire("OBJECTS_REMEMBERED") end
end

-- Sistema de interacción suave del juego: muestra objetos interactuables cercanos
local BOOST_CVARS = {
    softTargetInteract = 3,          -- siempre (teclado y ratón)
    SoftTargetIconGameObject = 1,    -- icono sobre objetos
    SoftTargetIconInteract = 1,
    SoftTargetInteractArc = 2,       -- en todas direcciones
}

function OB:ApplyCVars()
    local cfg = Cfg()
    local on = cfg.mode ~= "NONE" and cfg.boost
    for name, value in pairs(BOOST_CVARS) do
        if on then ns:SetCVar(name, value) else ns:RestoreCVar(name) end
    end
    -- Allegro 3.0.7: la 3.0.5 activaba "SoftTargetNameplateInteract", que también pone una placa
    -- de enemigo (barra de vida y nivel) a los PNJ amistosos con los que puedes hablar. Se devuelve
    -- el valor original del jugador.
    ns:RestoreCVar("SoftTargetNameplateInteract")
    if on then
        ns:SetCVar("SoftTargetInteractRange", cfg.range or 40)
    else
        ns:RestoreCVar("SoftTargetInteractRange")
    end
    if on and (cfg.mode == "ALL" or cfg.mode == "USEFUL") then
        ns:SetCVar("SoftTargetLowPriorityIcons", 1)
    else
        ns:RestoreCVar("SoftTargetLowPriorityIcons")
    end
end

local MODE_TEXT = { QUEST = "solo misiones", USEFUL = "misiones, cofres y recolección", ALL = "todos", NONE = "ninguno" }
function OB.ModeText(mode) return Tr(MODE_TEXT[mode] or tostring(mode)) end

function OB:CycleMode()
    local order = { QUEST = "USEFUL", USEFUL = "ALL", ALL = "NONE", NONE = "QUEST" }
    local new = order[Cfg().mode] or "QUEST"
    ns:Set("objects.mode", new)
    ns:Print(Tr("Brillo en objetos: ") .. OB.ModeText(new))
end

function OB:OnLogin()
    QD = ns.QuestData
    ns:On("NAME_PLATE_UNIT_ADDED", function(_, unit) OB:OnAdded(unit) end)
    ns:On("NAME_PLATE_UNIT_REMOVED", function(_, unit) OB:OnRemoved(unit) end)
    ns:On("PLAYER_SOFT_INTERACT_CHANGED", function()
        local plate = GetPlate("softinteract")
        if plate then
            for unit, p in pairs(active) do
                if p == plate then OB:UpdateUnit(unit) return end
            end
        end
        OB:UpdateAll()
        -- Allegro: aunque el juego no cree la placa del objeto, avisar igual
        if UnitExists and Safe(UnitExists("softinteract")) and IsObject("softinteract") then
            local kind, obj, name = QD:ClassifyObject("softinteract")
            OB:Alert("softinteract", kind, obj, name)
            if kind ~= "object" and (Cfg().mode ~= "QUEST" or kind == "quest") then OB:Remember("softinteract", kind, obj, name) end
        end
    end)
    ns:Listen("QUESTS_UPDATED", function()
        ns:Debounce("objects", 0.25, function() OB:UpdateAll() end)
        Prune()
    end)
    ns:Listen("OBJECTIVE_PROGRESS", function(q, obj)
        -- solo se borra si avanza justo el objetivo de ese objeto (no al matar un bicho cerca)
        local e = current and OB.seen[current]
        if e and e.questID == q.id and (not e.objIndex or e.objIndex == obj.index)
            and GetTime() - e.time < 20 then
            OB:Forget(current)
            current = nil
        end
    end)
    ns:On("LOOT_CLOSED", function()
        local e = current and OB.seen[current]
        if e and (e.kind == "treasure" or Gathering(e.kind)) and GetTime() - e.time < 20 then
            OB:Forget(current)
            current = nil
        end
    end)
    ns:Listen("CONFIG_OBJECTS", function(key)
        if key == nil or key == "mode" or key == "boost" or key == "range" then OB:ApplyCVars() end
        if key == "remember" or key == "mode" then ns:Fire("OBJECTS_REMEMBERED") end
        OB:UpdateAll()
    end)
    if C_NamePlate and C_NamePlate.GetNamePlates then
        for _, plate in ipairs(C_NamePlate.GetNamePlates() or {}) do
            local unit = plate.namePlateUnitToken
            if unit and IsObject(unit) then active[unit] = plate end
        end
    end
    self:ApplyCVars()
    self:UpdateAll()
end

TS.DefineGlobal("QuestRadar_CycleObjects", function() OB:CycleMode() end)
