-- Tempo Suite - Guides/Pins.lua
-- Número de los próximos pasos de la guía en el minimapa y en el mapa del mundo, en el sitio
-- al que te manda cada paso. Si varios pasos van al mismo sitio, sus números se juntan ("6·9").
-- El del paso actual va resaltado. Ratón encima: qué hay que hacer · clic: ir a ese paso.
local _, TS = ...
local G = TS.Guide

local P = {}
G.Pins = P

local pins = {}          -- { label, step, current, mapID, x, y, wx, wy, cont }
local miniLayer, mapLayer
local miniPool, mapPool = {}, {}
local dirty = true
local last = {}

local MERGE = 6          -- yardas: pasos más cerca que esto comparten marca

---------------------------------------------------------------------------
-- Qué pasos se marcan
---------------------------------------------------------------------------
local function Enabled()
	return G.db and G.db.enabled and G.db.pins ~= false and G.active and G.state and TS:IsActive("GUIDE")
end

-- Punto de un paso: el primero que no es solo de paso (o el primero si todos lo son)
local function StepPoint(s)
	local pts = G.GotoPoints(s)
	if #pts == 0 then return nil end
	for _, p in ipairs(pts) do
		if not p.waypoint then return p end
	end
	return pts[1]
end

function P:Collect()
	wipe(pins)
	dirty = true
	if not Enabled() then return end
	local list, ord = G:StepList()
	local cur = G:ProgressInfo()
	local st = G.state
	local target, targetStep = G:CurrentTarget()
	local seen = {}
	local function add(s, current)
		if seen[s] then return end
		seen[s] = true
		local p = (s == targetStep and target) or StepPoint(s)
		if not p then return end
		local wx, wy, cont = G.MapToWorld(p.mapID, p.x, p.y)
		local label = tostring(ord[s.index] or "?")
		-- mismo sitio que otro paso: se junta el número
		if wx then
			for _, o in ipairs(pins) do
				if o.cont == cont and o.wx and math.abs(o.wx - wx) < MERGE and math.abs(o.wy - wy) < MERGE then
					o.label = o.label .. "·" .. label
					o.current = o.current or current
					return
				end
			end
		end
		pins[#pins + 1] = { label = label, step = s, current = current, mapID = p.mapID, x = p.x, y = p.y, wx = wx, wy = wy, cont = cont }
	end
	for k = #G.view, 1, -1 do add(G.view[k], k == #G.view) end
	local n, k = 0, cur
	local max = G.db.pinCount or 8
	while n < max and k <= #list do
		local s = list[k]
		if not st.done[s.index] and not st.skip[s.index] and not seen[s] then
			add(s, false)
			n = n + 1
		end
		k = k + 1
	end
end

---------------------------------------------------------------------------
-- Marcas
---------------------------------------------------------------------------
local function PinOnEnter(self)
	local pin = self.pin
	if not (pin and pin.step) then return end
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	GameTooltip:SetText("Paso " .. pin.label, 1, 0.82, 0)
	local text = G.Window and G.Window.StepSummary and G.Window.StepSummary(pin.step)
	if text then
		for line in text:gmatch("[^\n]+") do GameTooltip:AddLine(line, 1, 1, 1, true) end
	end
	GameTooltip:AddLine("Clic: ir a este paso", 0.5, 0.52, 0.56)
	GameTooltip:Show()
end

local function PinOnClick(self)
	local pin = self.pin
	if pin and pin.step and G.active and not pin.current then G:GoTo(pin.step.index) end
end

local function NewPin(parent, size)
	local b = CreateFrame("Button", nil, parent)
	b:SetSize(size, size)
	b.bg = b:CreateTexture(nil, "ARTWORK")
	b.bg:SetTexture(TS.MEDIA .. "circle")
	b.bg:SetAllPoints()
	b.ring = b:CreateTexture(nil, "OVERLAY")
	b.ring:SetTexture(TS.MEDIA .. "ring")
	b.ring:SetPoint("TOPLEFT", -2, 2)
	b.ring:SetPoint("BOTTOMRIGHT", 2, -2)
	b.text = b:CreateFontString(nil, "OVERLAY")
	b.text:SetFont(STANDARD_TEXT_FONT, math.floor(size * 0.62), "OUTLINE")
	b.text:SetPoint("CENTER", 0, 0)
	b:SetScript("OnEnter", PinOnEnter)
	b:SetScript("OnLeave", function() GameTooltip:Hide() end)
	b:SetScript("OnClick", PinOnClick)
	b:RegisterForClicks("LeftButtonUp")
	return b
end

local function Style(b, pin, size)
	b.pin = pin
	if b.label ~= pin.label then
		b.label = pin.label
		b.text:SetText(pin.label)
	end
	local w = math.max(size, (b.text:GetStringWidth() or 0) + 8)
	b:SetSize(w, size)
	if pin.current then
		b.bg:SetVertexColor(0.91, 0.71, 0.13, 0.95)
		b.ring:SetVertexColor(1, 0.95, 0.7, 1)
		b.text:SetTextColor(0.1, 0.07, 0)
		b:SetFrameLevel(b:GetParent():GetFrameLevel() + 3)
	else
		b.bg:SetVertexColor(0.08, 0.09, 0.12, 0.85)
		b.ring:SetVertexColor(0.91, 0.71, 0.13, 0.9)
		b.text:SetTextColor(1, 0.86, 0.4)
		b:SetFrameLevel(b:GetParent():GetFrameLevel() + 1)
	end
end

---------------------------------------------------------------------------
-- Minimapa
---------------------------------------------------------------------------
local function ViewRadius()
	if C_Minimap and C_Minimap.GetViewRadius then
		local ok, r = pcall(C_Minimap.GetViewRadius)
		if ok and r and r > 0 then return r end
	end
	local sizes = { [0] = 466 + 2 / 3, 400, 333 + 1 / 3, 266 + 2 / 3, 200, 133 + 1 / 3 }
	return (sizes[Minimap:GetZoom()] or 400) / 2
end

local function HideMini()
	for _, b in ipairs(miniPool) do b:Hide() end
	last.px = nil
end

function P:DrawMinimap()
	if not miniLayer then return end
	if #pins == 0 or not Minimap:IsVisible() then HideMini() return end
	local mapID = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	local pos = mapID and C_Map.GetPlayerMapPosition(mapID, "player")
	if not pos then HideMini() return end
	local mx, my = pos:GetXY()
	if not mx or (mx == 0 and my == 0) then HideMini() return end
	local pwx, pwy, pc = G.MapToWorld(mapID, mx, my)
	if not pwx then HideMini() return end
	local half = Minimap:GetWidth() / 2
	local scale = half / ViewRadius()
	local rotate = GetCVar and GetCVar("rotateMinimap") == "1"
	local facing = rotate and (GetPlayerFacing and GetPlayerFacing() or 0) or 0
	if not dirty and last.px and math.abs(pwx - last.px) < 0.05 and math.abs(pwy - last.py) < 0.05
		and math.abs(facing - last.facing) < 1e-3 and math.abs(scale - last.scale) < 1e-4 then
		return
	end
	last.px, last.py, last.facing, last.scale = pwx, pwy, facing, scale
	dirty = false
	local round = not GetMinimapShape or GetMinimapShape() == "ROUND"
	local cosF, sinF = math.cos(facing), math.sin(facing)
	local size = 15
	local n = 0
	for _, pin in ipairs(pins) do
		if pin.wx and pin.cont == pc then
			local east, south = pwy - pin.wy, pwx - pin.wx
			local ux, uy = east * scale, -south * scale
			if rotate then ux, uy = ux * cosF + uy * sinF, -ux * sinF + uy * cosF end
			local limit = half - size * 0.6
			local d = round and math.sqrt(ux * ux + uy * uy) or math.max(math.abs(ux), math.abs(uy))
			local inside = d <= limit
			if inside or pin.current then
				n = n + 1
				local b = miniPool[n] or NewPin(miniLayer, size)
				miniPool[n] = b
				Style(b, pin, size)
				if not inside then ux, uy = ux / d * limit, uy / d * limit end
				b:SetAlpha(inside and 1 or 0.7)
				b:ClearAllPoints()
				b:SetPoint("CENTER", Minimap, "CENTER", ux, uy)
				b:Show()
			end
		end
	end
	for i = n + 1, #miniPool do miniPool[i]:Hide() end
end

---------------------------------------------------------------------------
-- Mapa del mundo
---------------------------------------------------------------------------
local function CanvasScale()
	local sc = WorldMapFrame and WorldMapFrame.ScrollContainer
	if sc and sc.GetCanvasScale then
		local ok, v = pcall(sc.GetCanvasScale, sc)
		if ok and v and v > 0 then return v end
	end
	return 1
end

function P:DrawWorldMap()
	if not (WorldMapFrame and WorldMapFrame.GetCanvas and WorldMapFrame.GetMapID) then return end
	local canvas = WorldMapFrame:GetCanvas()
	if not canvas then return end
	if not mapLayer then
		mapLayer = CreateFrame("Frame", "TempoSuiteGuideMapPins", canvas)
		mapLayer:SetAllPoints(canvas)
		local t = 0
		mapLayer:SetScript("OnUpdate", function(_, dt)
			t = t + dt
			if t < 0.2 then return end
			t = 0
			local s = CanvasScale()
			if s ~= mapLayer.scale then P:DrawWorldMap() end
		end)
	end
	mapLayer:SetFrameLevel(canvas:GetFrameLevel() + 2000)
	local shown = WorldMapFrame:GetMapID()
	local n = 0
	if shown and WorldMapFrame:IsShown() and #pins > 0 then
		local w, h = canvas:GetWidth(), canvas:GetHeight()
		local scale = CanvasScale()
		mapLayer.scale = scale
		local size = 18
		for _, pin in ipairs(pins) do
			local x, y
			if pin.mapID == shown then
				x, y = pin.x, pin.y
			elseif pin.wx then
				local cx, cy, cont = G.WorldToMap(shown, pin.wx, pin.wy)
				if cx and cont == pin.cont then x, y = cx, cy end
			end
			if x and x >= 0 and x <= 1 and y >= 0 and y <= 1 then
				n = n + 1
				local b = mapPool[n] or NewPin(mapLayer, size)
				mapPool[n] = b
				Style(b, pin, size)
				b:SetScale(1 / scale)
				b:ClearAllPoints()
				b:SetPoint("CENTER", canvas, "TOPLEFT", x * w * scale, -y * h * scale)
				b:Show()
			end
		end
	end
	for i = n + 1, #mapPool do mapPool[i]:Hide() end
end

---------------------------------------------------------------------------
function P:Refresh()
	self:Collect()
	if miniLayer then self:DrawMinimap() end
	if WorldMapFrame and WorldMapFrame:IsShown() then self:DrawWorldMap() end
end

TS:Listen("SUITE_READY", function()
	if not TS:IsActive("GUIDE") or not Minimap then return end
	miniLayer = CreateFrame("Frame", "TempoSuiteGuideMinimapPins", Minimap)
	miniLayer:SetAllPoints(Minimap)
	miniLayer:SetFrameLevel(Minimap:GetFrameLevel() + 8)
	local t = 0
	miniLayer:SetScript("OnUpdate", function(_, dt)
		t = t + dt
		if t < 0.05 then return end
		t = 0
		P:DrawMinimap()
	end)
	if WorldMapFrame then
		WorldMapFrame:HookScript("OnShow", function() P:DrawWorldMap() end)
		if hooksecurefunc then
			pcall(hooksecurefunc, WorldMapFrame, "OnMapChanged", function() P:DrawWorldMap() end)
		end
	end
	P:Refresh()
end, "GUIDE")
TS:Listen("GUIDE_UPDATED", function() P:Refresh() end, "GUIDE")
TS:Listen("GUIDE_CHANGED", function() P:Refresh() end, "GUIDE")
