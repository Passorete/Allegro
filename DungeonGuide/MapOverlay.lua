-- DungeonGuide - Capa del mapa del mundo
--
-- Sobre el mapa de la mazmorra (el mapa nativo del juego, planta por planta):
--   * línea de ruta entre los pasos, en orden
--   * marcadores numerados de los jefes (tooltip con el botín)
--   * marcadores de peligro
--   * puntos de ruta personalizados
-- Sobre el mapa de una zona: la entrada de la mazmorra elegida.
-- Modo editor (/dg editor) con el mapa abierto:
--   Ctrl+clic          -> añadir zona de peligro
--   Alt+clic           -> añadir punto de ruta antes del siguiente jefe
--   Ctrl+Mayús+clic    -> colocar el jefe del paso actual en ese punto
--   Ctrl+clic derecho  -> borrar la marca personalizada más cercana

local _, TS = ...; local ns = TS.DG
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local Norm = ns.Norm

local MEDIA = TS.MEDIA
local PIN_TEMPLATE = "AllegroDGPinTemplate"

local Overlay = {}
ns.MapOverlay = Overlay

---------------------------------------------------------------------------
-- Pin (mixin usado por MapPins.xml)
---------------------------------------------------------------------------
AllegroDGPinMixin = CreateFromMixins(MapCanvasPinMixin)

function AllegroDGPinMixin:OnLoad()
	if self.Bg then return end -- ya inicializado
	if self.UseFrameLevelType then
		pcall(self.UseFrameLevelType, self, "PIN_FRAME_LEVEL_ENCOUNTER")
	end
	self:SetScalingLimits(1, 1.0, 1.25)

	self.Bg = self:CreateTexture(nil, "BACKGROUND")
	self.Bg:SetAllPoints()
	self.Bg:SetTexture(MEDIA .. "dg_circle")

	self.Icon = self:CreateTexture(nil, "ARTWORK")
	self.Icon:SetPoint("CENTER")
	self.Icon:SetSize(16, 16)

	self.Num = self:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	self.Num:SetPoint("BOTTOMRIGHT", self, "BOTTOMRIGHT", 3, -3)
	self.Num:SetTextColor(1, 1, 1)
	self.Num:SetShadowOffset(1, -1)

	self.Glow = self:CreateTexture(nil, "BORDER")
	self.Glow:SetPoint("CENTER")
	self.Glow:SetSize(40, 40)
	self.Glow:SetTexture("Interface\\Cooldown\\star4")
	self.Glow:SetBlendMode("ADD")
	self.Glow:Hide()
end

-- kind: "boss" | "waypoint" | "danger" | "entrance"
function AllegroDGPinMixin:OnAcquired(kind, data, index, isCurrent)
	if not self.Bg then self:OnLoad() end
	self.kind, self.data, self.index = kind, data, index
	self:SetPosition(data.x, data.y)
	self.Glow:SetShown(isCurrent and true or false)

	if kind == "boss" then
		self:SetSize(26, 26)
		self.Icon:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
		self.Icon:SetSize(16, 16)
		if data.completed then
			self.Bg:SetVertexColor(0.2, 0.7, 0.2)
			self.Icon:SetDesaturated(true)
		elseif isCurrent then
			self.Bg:SetVertexColor(1, 0.75, 0)
			self.Icon:SetDesaturated(false)
		else
			self.Bg:SetVertexColor(0.65, 0.1, 0.1)
			self.Icon:SetDesaturated(false)
		end
		self.Num:SetText(data.bossIndex or "")
	elseif kind == "waypoint" then
		self:SetSize(16, 16)
		self.Icon:SetTexture(nil)
		self.Bg:SetVertexColor(0.3, 0.7, 1)
		self.Num:SetText("")
	elseif kind == "entrance" then
		self:SetSize(28, 28)
		self.Icon:SetTexture("Interface\\Icons\\INV_Misc_Map_01")
		self.Icon:SetSize(18, 18)
		self.Icon:SetDesaturated(false)
		self.Bg:SetVertexColor(0.91, 0.71, 0.13, 1)
		self.Num:SetText("")
		self.Glow:Show()
	elseif kind == "danger" then
		self:SetSize(24, 24)
		self.Icon:SetTexture("Interface\\DialogFrame\\UI-Dialog-Icon-AlertNew")
		self.Icon:SetSize(18, 18)
		self.Icon:SetDesaturated(false)
		self.Bg:SetVertexColor(0.9, 0.15, 0.15, 0.85)
		self.Num:SetText("")
	end
end

function AllegroDGPinMixin:OnReleased()
	self.kind, self.data, self.index = nil, nil, nil
end

function AllegroDGPinMixin:OnMouseEnter()
	if not self.data then return end
	if self.kind == "boss" then
		ns.UI:ShowStepTooltip(self, self.data)
	else
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		if self.kind == "danger" then
			GameTooltip:AddLine(Tr("|cffff4040Zona peligrosa|r"))
		elseif self.kind == "entrance" then
			GameTooltip:AddLine(Tr("Entrada: ") .. (self.data.title or "?"), 1, 0.82, 0)
			if self.data.approx then
				GameTooltip:AddLine(Tr("Aproximada: se guardará la exacta cuando entres."), 0.7, 0.7, 0.7, true)
			end
		else
			GameTooltip:AddLine(Tr("Punto de ruta"), 0.4, 0.8, 1)
		end
		GameTooltip:AddLine(self.data.text or self.data.title or "", 1, 1, 1, true)
		if ns.db.profile.editor then
			GameTooltip:AddLine(Tr("Ctrl+clic derecho: borrar"), 0.6, 0.6, 0.6)
		end
		GameTooltip:Show()
	end
end

function AllegroDGPinMixin:OnMouseLeave()
	GameTooltip:Hide()
end

function AllegroDGPinMixin:OnMouseUp(button)
	if not self.data or not self.index then return end
	local route = ns.state.route
	if not route then return end
	if button == "LeftButton" then
		if IsShiftKeyDown() and self.data.journalID then
			ns.Journal:OpenJournal(self.data.journalID, self.data.journalEncounterID)
		else
			ns.Route:SetStep(route, self.index)
		end
	end
end

---------------------------------------------------------------------------
-- Proveedor de datos del mapa
---------------------------------------------------------------------------
local Provider = CreateFromMixins(MapCanvasDataProviderMixin)

local overlayFrame
local lines = {}

local function GetOverlay(map)
	if overlayFrame then return overlayFrame end
	local canvas = map:GetCanvas()
	overlayFrame = CreateFrame("Frame", nil, canvas)
	overlayFrame:SetAllPoints(canvas)
	overlayFrame:SetFrameLevel(canvas:GetFrameLevel() + 1)
	return overlayFrame
end

local function HideLines()
	for _, l in ipairs(lines) do l:Hide() end
end

local function DrawLines(map, points)
	HideLines()
	if #points < 2 then return end
	local ov = GetOverlay(map)
	local w, h = ov:GetWidth(), ov:GetHeight()
	if not w or w <= 0 then return end
	local scale = map.GetCanvasScale and map:GetCanvasScale() or 1
	local thickness = 5 / math.max(scale, 0.1)
	for i = 1, #points - 1 do
		local a, b = points[i], points[i + 1]
		local line = lines[i]
		if not line then
			line = ov:CreateLine(nil, "ARTWORK")
			lines[i] = line
		end
		line:SetThickness(thickness)
		if a.done and b.done then
			line:SetColorTexture(0.3, 0.8, 0.3, 0.55)
		elseif b.current then
			line:SetColorTexture(1, 0.8, 0.1, 0.95)
		else
			line:SetColorTexture(0.2, 0.6, 1, 0.75)
		end
		line:SetStartPoint("TOPLEFT", ov, a.x * w, -a.y * h)
		line:SetEndPoint("TOPLEFT", ov, b.x * w, -b.y * h)
		line:Show()
	end
end

function Provider:RemoveAllData()
	self:GetMap():RemoveAllPinsByTemplate(PIN_TEMPLATE)
	HideLines()
end

function Provider:RefreshAllData()
	self:RemoveAllData()
	local route = ns.state.route
	if not route or not ns.db or not ns.db.profile.showMap then return end
	local map = self:GetMap()
	local mapID = map:GetMapID()
	if not mapID then return end

	local points = {}
	for i, step in ipairs(route.steps) do
		if step.x and step.uiMapID == mapID then
			local isCurrent = (i == route.current)
			if step.kind == "boss" then
				map:AcquirePin(PIN_TEMPLATE, "boss", step, i, isCurrent)
			elseif step.kind == "waypoint" then
				map:AcquirePin(PIN_TEMPLATE, "waypoint", step, i, isCurrent)
			end
			table.insert(points, { x = step.x, y = step.y, done = (i < route.current) or step.completed, current = isCurrent })
		end
	end
	for _, dgr in ipairs(route.mapDangers or {}) do
		if dgr.uiMapID == mapID then
			map:AcquirePin(PIN_TEMPLATE, "danger", dgr, nil, false)
		end
	end
	DrawLines(map, points)
	self.lastPoints = points

	-- Entrada de la mazmorra elegida en el mapa de su zona
	local d = ns.state.dungeon
	if d and not ns:IsInsideSelected() then
		local e = ns.Nav:BestEntrance(d, route.wingIndex)
		local x, y
		if e and e.uiMapID == mapID then
			x, y = e.mx, e.my
		elseif e then
			x, y = ns.Nav:WorldToMap(mapID, e.c, e.x, e.y)
		end
		if x then
			map:AcquirePin(PIN_TEMPLATE, "entrance", { x = x, y = y, title = d.name, approx = e.approx }, nil, false)
		end
	end
end

function Provider:OnCanvasScaleChanged()
	if self.lastPoints then DrawLines(self:GetMap(), self.lastPoints) end
end

function Overlay:Refresh()
	if WorldMapFrame and WorldMapFrame:IsShown() and Provider:GetMap() then
		Provider:RefreshAllData()
	end
end

---------------------------------------------------------------------------
-- Editor
---------------------------------------------------------------------------
local function CurrentRouteAndKey()
	local route = ns.state.route
	if not route then return end
	local nextBoss
	for i = route.current, #route.steps do
		if route.steps[i].kind == "boss" then nextBoss = route.steps[i] break end
	end
	return route, nextBoss and Norm(nextBoss.bossName) or "__end"
end

StaticPopupDialogs["DUNGEONGUIDE_TEXT"] = {
	text = "%s",
	button1 = ACCEPT or "Aceptar",
	button2 = CANCEL or "Cancelar",
	hasEditBox = true,
	maxLetters = 200,
	timeout = 0,
	whileDead = true,
	hideOnEscape = true,
	OnAccept = function(self, data)
		local eb = self.editBox or self.EditBox
		data.callback(eb and eb:GetText() or "")
	end,
	EditBoxOnEnterPressed = function(self, data)
		local parent = self:GetParent()
		data.callback(self:GetText() or "")
		parent:Hide()
	end,
	EditBoxOnEscapePressed = function(self) self:GetParent():Hide() end,
}

local function AskText(prompt, callback)
	local dlg = StaticPopupDialogs["DUNGEONGUIDE_TEXT"] -- 2.0.0: en el idioma de Allegro
	dlg.button1, dlg.button2 = Tr("Aceptar"), Tr("Cancelar")
	StaticPopup_Show("DUNGEONGUIDE_TEXT", prompt, nil, { callback = callback })
end

local function AfterEdit(route)
	ns.Route:Rebuild(route)
end

local function OnEditorClick(button, x, y, mapID)
	local route, beforeKey = CurrentRouteAndKey()
	if not route then
		ns:Print(Tr("Selecciona antes una mazmorra."))
		return true
	end
	local custom = ns:GetCustom(route.dungeon)
	local wing = route.wingIndex

	if button == "LeftButton" and IsControlKeyDown() and IsShiftKeyDown() then
		local step = ns.Route:GetCurrent(route)
		if not step or step.kind ~= "boss" then
			ns:Print(Tr("El paso actual no es un jefe."))
			return true
		end
		custom.bossPos[Norm(step.staticName or step.bossName)] = { uiMapID = mapID, x = x, y = y }
		ns:Print(Tr("Posición de %s guardada."), step.bossName)
		AfterEdit(route)
		return true
	elseif button == "LeftButton" and IsControlKeyDown() then
		AskText(Tr("Texto del aviso de peligro:"), function(text)
			if text == "" then return end
			table.insert(custom.dangers, { uiMapID = mapID, x = x, y = y, text = text, before = beforeKey, wing = wing })
			AfterEdit(route)
		end)
		return true
	elseif button == "LeftButton" and IsAltKeyDown() then
		AskText(Tr("Nombre del punto de ruta (opcional):"), function(text)
			table.insert(custom.waypoints, { uiMapID = mapID, x = x, y = y, text = text, before = beforeKey, wing = wing })
			AfterEdit(route)
		end)
		return true
	elseif button == "RightButton" and IsControlKeyDown() then
		local best, bestList, bestIdx, bestD = nil, nil, nil, 0.04 ^ 2
		for _, list in ipairs({ custom.dangers, custom.waypoints }) do
			for idx, item in ipairs(list) do
				if item.uiMapID == mapID then
					local d = (item.x - x) ^ 2 + (item.y - y) ^ 2
					if d < bestD then best, bestList, bestIdx, bestD = item, list, idx, d end
				end
			end
		end
		if best then
			table.remove(bestList, bestIdx)
			ns:Print(Tr("Marca borrada."))
			AfterEdit(route)
		else
			ns:Print(Tr("No hay ninguna marca personalizada cerca."))
		end
		return true
	end
	return false
end

local function InstallClickHandler()
	local map = WorldMapFrame
	local function handler(a, b)
		-- Según la versión, el manejador recibe (mapa, botón, ...) o (botón, ...)
		local button = type(a) == "string" and a or b
		if not ns.db or not ns.db.profile.editor then return false end
		if not (IsControlKeyDown() or IsAltKeyDown()) then return false end
		local x, y = map:GetNormalizedCursorPosition()
		local mapID = map:GetMapID()
		if not x or not mapID or x < 0 or x > 1 or y < 0 or y > 1 then return false end
		return OnEditorClick(button, x, y, mapID)
	end
	if map.AddCanvasClickHandler then
		map:AddCanvasClickHandler(handler, 100)
	elseif map.ScrollContainer then
		map.ScrollContainer:HookScript("OnMouseUp", function(_, button) handler(nil, button) end)
	end
end

---------------------------------------------------------------------------
-- Inicialización
---------------------------------------------------------------------------
local installed = false
local function Install()
	if installed or not WorldMapFrame or not WorldMapFrame.AddDataProvider then return end
	installed = true
	WorldMapFrame:AddDataProvider(Provider)
	InstallClickHandler()
end

ns:On("LOGIN", function()
	if WorldMapFrame then
		Install()
	elseif EventUtil and EventUtil.ContinueOnAddOnLoaded then
		EventUtil.ContinueOnAddOnLoaded("Blizzard_WorldMap", Install)
	end
end)

for _, msg in ipairs({ "ROUTE_CHANGED", "STEP_CHANGED", "SETTINGS_CHANGED" }) do
	ns:On(msg, function() Overlay:Refresh() end)
end
