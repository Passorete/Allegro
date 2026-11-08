-- GearAdvisor - Core/Inspect.lua
-- Equipo de otros jugadores y del tuyo fuera de la ventana:
--   * Tooltip de jugadores: GearScore, nivel de objeto medio, especialización (talentos) y
--     diferencia con tu GearScore. Los datos llegan inspeccionando (NotifyInspect) al pasar el ratón,
--     fuera de combate, a distancia de inspección y como mucho una petición cada 2 s.
--   * Hoja de personaje y ventana de inspección: GearScore, nivel de objeto y tu nota.
--   * Pawn: importar sus escalas como pesos de GearAdvisor (/ga pawn).
-- Ideas tomadas de TacoTip (MIT, AcidBomb); implementación propia.
local _, TS = ...; local ns = TS.GA
local API, C = ns.API, ns.C

local Inspect = {}
ns.Inspect = Inspect

local CACHE_SECONDS = 600
local REQUEST_GAP = 2
local cache = {}            -- [guid] = { gs, ilvl, spec, t }
local pendingGUID, pendingUnit, lastRequest = nil, nil, -100

local function now() return GetTime and GetTime() or 0 end

local function safeGUID(unit)
	local g = unit and UnitGUID and UnitGUID(unit)
	if type(g) ~= "string" or ns.IsSecret(g) then return nil end
	return g
end

local CLASSIC_TALENTS = { VANILLA = true, TBC = true, WRATH = true, CATA = true }

-- Especialización del jugador inspeccionado: "Furia (17/0/44)" o "Furia"
local function inspectSpec(unit)
	local _, classFile = UnitClass(unit)
	local specFn = (C_SpecializationInfo and C_SpecializationInfo.GetInspectSpecialization) or GetInspectSpecialization
	if specFn and not CLASSIC_TALENTS[ns.FLAVOR] then
		local id = tonumber(ns.Safe(specFn, unit))
		local key = id and id > 0 and ns.SpecKeyFromID(id, classFile)
		if key then return ns.SpecDisplayName(key) end
	end
	if CLASSIC_TALENTS[ns.FLAVOR] and C_SpecializationInfo and C_SpecializationInfo.GetSpecializationInfo then
		local pts, best, bestPts = {}, nil, 0
		for tab = 1, 3 do
			local r = { ns.Safe(C_SpecializationInfo.GetSpecializationInfo, tab, true, false, unit) }
			pts[tab] = tonumber(r[7]) or 0
			if pts[tab] > bestPts then best, bestPts = tab, pts[tab] end
		end
		if best then
			local map = ns.CLASSIC_TAB_TO_SPEC[classFile]
			local key = map and map[best]
			return (key and ns.SpecDisplayName(key) or "?") .. " (" .. pts[1] .. "/" .. pts[2] .. "/" .. pts[3] .. ")"
		end
	end
	return nil
end

function Inspect:Get(guid)
	local c = guid and cache[guid]
	if c and now() - c.t < CACHE_SECONDS then return c end
	return nil
end

-- Pide los datos de inspección (solo si es seguro: sin ventana de inspección propia abierta,
-- fuera de combate, a distancia y sin mensajes de error)
function Inspect:Request(unit)
	if API.InCombat() or not (NotifyInspect and CanInspect) then return end
	if InspectFrame and InspectFrame.IsShown and InspectFrame:IsShown() then return end
	if now() - lastRequest < REQUEST_GAP then return end
	local guid = safeGUID(unit)
	if not guid or not ns.Safe(CanInspect, unit, false) then return end
	-- Classic: comprobar la distancia antes (si no, el juego muestra "Fuera de alcance")
	if not ns.AtLeast("MISTS") and ns.FLAVOR ~= "FOREVER" and CheckInteractDistance then
		local ok, inRange = pcall(CheckInteractDistance, unit, 1)
		if not ok or not inRange then return end
	end
	lastRequest, pendingGUID, pendingUnit = now(), guid, unit
	pcall(NotifyInspect, unit)
end

local function unitForGUID(guid)
	for _, u in ipairs({ pendingUnit, "mouseover", "target", "focus", InspectFrame and InspectFrame.unit }) do
		if u and safeGUID(u) == guid then return u end
	end
	return nil
end

local function refreshTooltipFor(guid)
	if not (GameTooltip and GameTooltip.IsShown and GameTooltip:IsShown() and GameTooltip.GetUnit) then return end
	local _, u = GameTooltip:GetUnit()
	if u and safeGUID(u) == guid then pcall(GameTooltip.SetUnit, GameTooltip, u) end
end

function Inspect:Collect(guid, tries)
	local unit = unitForGUID(guid)
	if not unit then return end
	local gs, ilvl, ready = ns.GS.UnitScore(unit)
	if not ready and (tries or 0) < 5 then
		API.After(0.6, function() Inspect:Collect(guid, (tries or 0) + 1) end)
		return
	end
	cache[guid] = { gs = gs, ilvl = ilvl, spec = inspectSpec(unit), t = now() }
	refreshTooltipFor(guid)
	Inspect:RefreshInspectFrame()
end

ns:RegisterEvent("INSPECT_READY", function(_, guid)
	if type(guid) ~= "string" or ns.IsSecret(guid) then return end
	ns.Safe(Inspect.Collect, Inspect, guid, 0)
end)

---------------------------------------------------------------------------
-- Tooltip de jugadores
---------------------------------------------------------------------------
local function myScore()
	local gs, ilvl = ns.GS.UnitScore("player")
	return gs, ilvl
end

local function gsText(gs) return "|c" .. ns.GS.Hex(gs) .. gs .. "|r" end

function Inspect:AddUnitLines(tooltip)
	if not ns.db or ns.db.inspectTooltip == false or not tooltip.GetUnit then return end
	local _, unit = tooltip:GetUnit()
	if not unit or ns.IsSecret(unit) then unit = "mouseover" end
	if not (UnitExists(unit) and UnitIsPlayer(unit)) then return end
	local L = ns.L
	local guid = safeGUID(unit)
	if not guid then return end
	if UnitIsUnit and UnitIsUnit(unit, "player") then
		local gs, ilvl = myScore()
		if gs > 0 then tooltip:AddLine(C("gold", "GearScore ") .. gsText(gs) .. C("grey", "  ·  iLvl ") .. ns.Fmt(ilvl, 1)) end
		return
	end
	local c = self:Get(guid)
	if not c then
		self:Request(unit)
		if pendingGUID == guid then tooltip:AddLine(C("grey", "GearScore · " .. L.INSPECTING)) end
		return
	end
	if c.gs <= 0 then return end
	tooltip:AddLine(C("gold", "GearScore ") .. gsText(c.gs) .. C("grey", "  ·  iLvl ") .. ns.Fmt(c.ilvl, 1))
	local mine = myScore()
	local parts = {}
	if c.spec then parts[#parts + 1] = c.spec end
	if mine > 0 then
		local d = c.gs - mine
		parts[#parts + 1] = C("grey", L.VS_YOU .. " ") .. C(d >= 0 and "good" or "bad", (d >= 0 and "+" or "") .. d)
	end
	if #parts > 0 then tooltip:AddLine(table.concat(parts, C("grey", "  ·  ")), 1, 1, 1) end
end

---------------------------------------------------------------------------
-- Hoja de personaje y ventana de inspección (posiciones como en TacoTip)
---------------------------------------------------------------------------
local function makeTexts(parent, anchorFrame, y)
	local function fs(x, yy, size)
		local f = parent:CreateFontString(nil, "OVERLAY")
		f:SetFont(STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF", size or 10, "")
		f:SetPoint("BOTTOMLEFT", anchorFrame, "BOTTOMLEFT", x, yy)
		f:SetShadowOffset(1, -1)
		return f
	end
	local t = {
		gsTitle = fs(72, y), gsValue = fs(72, y + 12, 11),
		ilvlTitle = fs(270, y), ilvlValue = fs(270, y + 12, 11),
		gradeTitle = fs(171, y), gradeValue = fs(171, y + 12, 11),
	}
	t.gsTitle:SetText("GearScore")
	t.ilvlTitle:SetText("iLvl")
	return t
end

local function showTexts(t, gs, ilvl, grade)
	t.gsValue:SetText(gs > 0 and gs or "-")
	t.gsValue:SetTextColor(ns.GS.Color(gs))
	t.ilvlValue:SetText(ilvl > 0 and ns.Fmt(ilvl, 1) or "-")
	for _, k in ipairs({ "gsTitle", "gsValue", "ilvlTitle", "ilvlValue" }) do t[k]:Show() end
	if grade then
		t.gradeTitle:SetText(ns.L.GRADE)
		t.gradeValue:SetText("|c" .. grade.letterColor .. grade.letter .. "|r " .. ns.Fmt(grade.nota, 1))
		t.gradeTitle:Show(); t.gradeValue:Show()
	else
		t.gradeTitle:Hide(); t.gradeValue:Hide()
	end
end

local function hideTexts(t)
	for _, f in pairs(t) do f:Hide() end
end

function Inspect:RefreshCharacterFrame()
	if not PaperDollFrame then return end
	if not self.charTexts then
		local host = CharacterModelFrame or PaperDollFrame
		self.charTexts = makeTexts(host, PaperDollFrame, 248)
		PaperDollFrame:HookScript("OnShow", function() Inspect:RefreshCharacterFrame() end)
	end
	if not ns.db or ns.db.charFrame == false then hideTexts(self.charTexts) return end
	local gs, ilvl = myScore()
	local ok, grade = pcall(ns.ComputeGrade, ns)
	showTexts(self.charTexts, gs, ilvl, ok and grade or nil)
end

function Inspect:RefreshInspectFrame()
	if not (InspectPaperDollFrame and InspectFrame and InspectFrame:IsShown()) then return end
	if not self.inspTexts then
		self.inspTexts = makeTexts(InspectModelFrame or InspectPaperDollFrame, InspectPaperDollFrame, 141)
		InspectFrame:HookScript("OnHide", function() if Inspect.inspTexts then hideTexts(Inspect.inspTexts) end end)
	end
	if not ns.db or ns.db.charFrame == false then hideTexts(self.inspTexts) return end
	local unit = InspectFrame.unit
	local guid = safeGUID(unit)
	local c = guid and self:Get(guid)
	if not c and unit then
		local gs, ilvl, ready = ns.GS.UnitScore(unit)
		if ready and gs > 0 then
			c = { gs = gs, ilvl = ilvl, spec = inspectSpec(unit), t = now() }
			cache[guid] = c
		end
	end
	if c then showTexts(self.inspTexts, c.gs, c.ilvl, nil) else hideTexts(self.inspTexts) end
end

ns:RegisterEvent("ADDON_LOADED", function(_, name)
	if name == "Blizzard_InspectUI" and InspectPaperDollFrame then
		InspectPaperDollFrame:HookScript("OnShow", function() ns.Safe(Inspect.RefreshInspectFrame, Inspect) end)
	end
end)

for _, ev in ipairs({ "PLAYER_EQUIPMENT_CHANGED", "PLAYER_LOGIN", "UNIT_INVENTORY_CHANGED" }) do
	ns:RegisterEvent(ev, function(_, unit)
		if ev == "UNIT_INVENTORY_CHANGED" and unit ~= "player" then return end
		API.After(0.3, function()
			if PaperDollFrame and (ev == "PLAYER_LOGIN" or PaperDollFrame:IsShown()) then ns.Safe(Inspect.RefreshCharacterFrame, Inspect) end
		end)
	end)
end

---------------------------------------------------------------------------
-- Ganchos del tooltip de unidades
---------------------------------------------------------------------------
function ns:SetupUnitTooltips()
	if ns.unitTooltipsHooked then return end
	ns.unitTooltipsHooked = true
	local function handle(tooltip)
		if not tooltip or tooltip ~= GameTooltip then return end
		if tooltip.IsForbidden and tooltip:IsForbidden() then return end
		local ok, err = pcall(Inspect.AddUnitLines, Inspect, tooltip)
		if not ok and ns.debug then ns.Print("unit tooltip:", err) end
	end
	if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType and Enum.TooltipDataType.Unit then
		TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Unit, handle)
	elseif GameTooltip and GameTooltip.HookScript then
		pcall(GameTooltip.HookScript, GameTooltip, "OnTooltipSetUnit", handle)
	end
end

---------------------------------------------------------------------------
-- Pawn: importar sus escalas (si el addon Pawn está instalado)
---------------------------------------------------------------------------
function Inspect:PawnScales()
	local pc = rawget(_G, "PawnCommon")
	if type(pc) ~= "table" or type(pc.Scales) ~= "table" then return nil end
	local list = {}
	for name, sc in pairs(pc.Scales) do
		if type(name) == "string" and type(sc) == "table" and type(sc.Values) == "table" and next(sc.Values) then
			list[#list + 1] = { name = name, values = sc.Values }
		end
	end
	table.sort(list, function(a, b) return a.name < b.name end)
	return list
end

-- Devuelve ok, número de pesos importados, nombre de la escala
function Inspect:ImportPawnScale(index)
	local list = self:PawnScales()
	local sc = list and list[tonumber(index) or 0]
	if not sc then return false end
	local parts = {}
	for stat, v in pairs(sc.values) do
		if type(stat) == "string" and type(v) == "number" then parts[#parts + 1] = stat .. "=" .. v end
	end
	local ok, count = ns:ImportWeights("( Pawn: v1: \"GA\": " .. table.concat(parts, ", ") .. " )", ns:DetectSpec())
	return ok, count, sc.name
end
