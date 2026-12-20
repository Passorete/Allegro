-- Quest Radar · tus misiones en el tooltip de los enemigos y PNJ
--   * Si el juego no pone las líneas de misión (Classic), se añaden las de tu registro: el
--     objetivo cuyo nombre coincide con el del enemigo ("Lobo joven matado: 2/6") o con el del
--     objeto del mundo que tienes debajo del ratón (cajas, carteles...).
--   * En grupo, debajo, cómo van tus compañeros que comparten su progreso con Quest Radar.
-- Solo con datos del juego y de tu registro de misiones.
local _, TS = ...; local ns = TS.QR
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local TT = ns:NewModule("Tooltips")

local function Cfg() return ns.db.tooltips end

-- ¿El tooltip ya trae líneas de misión del juego? (tipos 8 = título de misión, 17 = objetivo)
local function HasNativeQuestLines(data)
    local lines = data and data.lines
    if type(lines) ~= "table" or ns.IsSecret(lines) then return false end
    for i = 2, #lines do
        local t = lines[i] and lines[i].type
        if not ns.IsSecret(t) and (t == 17 or t == 8) then return true end
    end
    return false
end

local function QuestLabel(q)
    if q.level and q.level > 0 then return "[" .. q.level .. "] " .. q.title end
    return q.title
end

local function OnUnit(tt, data)
    if tt ~= GameTooltip or not Cfg().enabled then return end
    if tt.IsForbidden and tt:IsForbidden() then return end
    local _, unit = tt:GetUnit()
    if not unit or ns.IsSecret(unit) then return end
    local okP, isPlayer = pcall(UnitIsPlayer, unit)
    if not okP or ns.IsSecret(isPlayer) or isPlayer then return end
    local res = ns.QuestData:ScanUnit(unit, false)
    if not res or #res == 0 then return end
    local native = HasNativeQuestLines(data)
    local party = ns.Party and Cfg().party
    local added, seen = false, {}
    for _, r in ipairs(res) do
        local o = r.objective
        if o and o.quest and not seen[o] then
            seen[o] = true
            if not native then
                if not added then tt:AddLine(" ") added = true end
                tt:AddLine(QuestLabel(o.quest), 1, 0.82, 0)
                local c = o.finished and 0.5 or 0.92
                tt:AddLine("   " .. o.text, c, c, c)
            end
            if party then
                local before = tt:NumLines()
                if native and #ns.Party:MembersWith(o.quest.id) > 0 then
                    if not added then tt:AddLine(" ") added = true end
                    tt:AddLine(o.quest.title .. Tr(" - grupo:"), 0.45, 0.7, 1)
                end
                ns.Party:AddTooltipLines(tt, o.quest.id, o.index)
                if tt:NumLines() > before then added = true end
            end
        end
    end
    if added then tt:Show() end
end

-- Objetos del mundo (cajas, carteles...): el tooltip no tiene unidad, solo el nombre
local function OnObject(tt)
    if tt ~= GameTooltip or not Cfg().enabled or tt.questRadarDone then return end
    if tt.IsForbidden and tt:IsForbidden() then return end
    if tt:GetOwner() ~= UIParent or tt:GetUnit() or (tt.GetItem and tt:GetItem()) then return end
    local fs = _G.GameTooltipTextLeft1
    local name = fs and ns.Safe(fs:GetText())
    if type(name) ~= "string" or name == "" or tt:NumLines() > 3 then return end
    local o = ns.QuestData:MatchObjectName(name)
    if not (o and o.quest) then return end
    tt.questRadarDone = true
    tt:AddLine(" ")
    tt:AddLine(QuestLabel(o.quest), 1, 0.82, 0)
    tt:AddLine("   " .. o.text, 0.92, 0.92, 0.92)
    tt:Show()
end

function TT:OnLogin()
    local TDP = _G.TooltipDataProcessor
    local types = Enum and Enum.TooltipDataType
    if TDP and TDP.AddTooltipPostCall and types and types.Unit then
        TDP.AddTooltipPostCall(types.Unit, function(tt, data) pcall(OnUnit, tt, data) end)
    elseif GameTooltip and GameTooltip.HookScript then
        GameTooltip:HookScript("OnTooltipSetUnit", function(tt) pcall(OnUnit, tt) end)
    end
    -- objetos del mundo: solo hace falta donde el juego no pone las misiones (Classic)
    if not (TDP and types and types.Object) and GameTooltip and GameTooltip.HookScript then
        GameTooltip:HookScript("OnShow", function(tt) pcall(OnObject, tt) end)
        GameTooltip:HookScript("OnHide", function(tt) tt.questRadarDone = nil end)
    end
end
