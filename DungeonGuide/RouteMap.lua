-- DungeonGuide - Mapa de ruta
--
-- Esquema de la mazmorra visto desde arriba (norte arriba) con el camino
-- calculado (Data/Geo.lua): tramos hechos, el actual resaltado y los que
-- faltan, jefes numerados, la entrada y, si el juego da tu posición, tú.
-- Debajo, las indicaciones del tramo actual ("40 m hacia el norte...").

local _, TS = ...; local ns = TS.DG
local T = TS.Theme
local C = T.C
local Nav = ns.Nav

local RouteMap = {}
ns.RouteMap = RouteMap

local W, H = 380, 460
local MAP_W, MAP_H = 356, 250
local PAD = 16
local CIRCLE = TS.MEDIA .. "dg_circle"

local frame, canvas
local lines, dots, markers = {}, {}, {}
local proj -- proyección actual: función (norte, oeste) -> x, y

---------------------------------------------------------------------------
-- Dibujo
---------------------------------------------------------------------------
local nLines, nDots = 0, 0

local function Segment(x1, y1, x2, y2, color, thickness)
	if canvas.CreateLine then
		nLines = nLines + 1
		local l = lines[nLines]
		if not l then
			l = canvas:CreateLine(nil, "ARTWORK")
			lines[nLines] = l
		end
		l:SetThickness(thickness)
		l:SetColorTexture(color[1], color[2], color[3], color[4] or 1)
		l:SetStartPoint("TOPLEFT", canvas, x1, -y1)
		l:SetEndPoint("TOPLEFT", canvas, x2, -y2)
		l:Show()
		return
	end
	-- Sin líneas: puntos a lo largo del tramo
	local len = math.sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2)
	local n = math.max(1, math.floor(len / 5))
	for i = 0, n do
		nDots = nDots + 1
		local d = dots[nDots]
		if not d then
			d = canvas:CreateTexture(nil, "ARTWORK")
			dots[nDots] = d
		end
		d:SetColorTexture(color[1], color[2], color[3], color[4] or 1)
		d:SetSize(thickness, thickness)
		d:ClearAllPoints()
		d:SetPoint("CENTER", canvas, "TOPLEFT", x1 + (x2 - x1) * i / n, -(y1 + (y2 - y1) * i / n))
		d:Show()
	end
end

local function Marker(i)
	local m = markers[i]
	if m then return m end
	m = CreateFrame("Button", nil, canvas)
	m:SetSize(18, 18)
	m:SetFrameLevel(canvas:GetFrameLevel() + 3)
	m.bg = m:CreateTexture(nil, "ARTWORK")
	m.bg:SetAllPoints()
	m.bg:SetTexture(CIRCLE)
	m.glow = m:CreateTexture(nil, "BACKGROUND")
	m.glow:SetPoint("CENTER")
	m.glow:SetSize(34, 34)
	m.glow:SetTexture("Interface\\Cooldown\\star4")
	m.glow:SetBlendMode("ADD")
	m.glow:Hide()
	m.num = T.Font(m, 10, C.text, "OUTLINE")
	m.num:SetPoint("CENTER", 0, 0)
	m.num:SetJustifyH("CENTER")
	m:SetScript("OnEnter", function(self)
		if self.step then ns.UI:ShowStepTooltip(self, self.step) end
		if self.step and self.step.leg then
			GameTooltip:AddLine(" ")
			GameTooltip:AddLine(("Camino desde el paso anterior: %s"):format(Nav.FormatDist(self.step.legLen)), 0.6, 0.8, 1)
			GameTooltip:Show()
		end
	end)
	m:SetScript("OnLeave", function() GameTooltip:Hide() end)
	m:SetScript("OnClick", function(self)
		local route = ns.state.route
		if route and self.index then ns.Route:SetStep(route, self.index) end
	end)
	markers[i] = m
	return m
end

local function ClearDrawing()
	for i = 1, #lines do lines[i]:Hide() end
	for i = 1, #dots do dots[i]:Hide() end
	for _, m in ipairs(markers) do m:Hide() end
	nLines, nDots = 0, 0
end

-- Pasos con posición en el mundo, en orden de la ruta
local function GeoSteps(route)
	local list = {}
	for i, st in ipairs(route.steps) do
		if st.wx or (st.kind == "start" and route.geoWing) then table.insert(list, { i = i, st = st }) end
	end
	return list
end

local function Draw(route)
	ClearDrawing()
	local gw = route and route.geoWing
	if not gw then return false end
	-- Límites de todo lo que se dibuja
	local minN, maxN, minW, maxW
	local function grow(n, w)
		if not minN then minN, maxN, minW, maxW = n, n, w, w return end
		if n < minN then minN = n elseif n > maxN then maxN = n end
		if w < minW then minW = w elseif w > maxW then maxW = w end
	end
	if gw.start then grow(gw.start[1], gw.start[2]) end
	for _, st in ipairs(route.steps) do
		for _, p in ipairs(st.leg or {}) do grow(p[1], p[2]) end
	end
	if not minN then return false end
	local spanN, spanW = math.max(maxN - minN, 1), math.max(maxW - minW, 1)
	local scale = math.min((MAP_W - 2 * PAD) / spanW, (MAP_H - 2 * PAD) / spanN)
	local offX = (MAP_W - spanW * scale) / 2
	local offY = (MAP_H - spanN * scale) / 2
	proj = function(n, w) return offX + (maxW - w) * scale, offY + (maxN - n) * scale end

	-- Tramos: hechos (tenues), pendientes (azules) y el actual encima (dorado y grueso)
	local current
	for i, st in ipairs(route.steps) do
		if st.leg then
			local isCur = (i == route.current)
			if isCur then
				current = st
			else
				local done = st.completed or i < route.current
				local color = done and { 0.35, 0.75, 0.40, 0.45 } or { 0.30, 0.55, 0.95, 0.70 }
				for k = 1, #st.leg - 1 do
					local x1, y1 = proj(st.leg[k][1], st.leg[k][2])
					local x2, y2 = proj(st.leg[k + 1][1], st.leg[k + 1][2])
					Segment(x1, y1, x2, y2, color, 2)
				end
			end
		end
	end
	if current then
		for k = 1, #current.leg - 1 do
			local x1, y1 = proj(current.leg[k][1], current.leg[k][2])
			local x2, y2 = proj(current.leg[k + 1][1], current.leg[k + 1][2])
			Segment(x1, y1, x2, y2, { C.accent[1], C.accent[2], C.accent[3], 1 }, 4)
		end
	end

	-- Marcadores
	local n = 0
	for _, e in ipairs(GeoSteps(route)) do
		local st = e.st
		n = n + 1
		local m = Marker(n)
		m.step, m.index = st, e.i
		local x, y
		if st.kind == "start" then
			x, y = proj(gw.start[1], gw.start[2])
			m:SetSize(20, 20)
			m.bg:SetVertexColor(1, 1, 1, 0.9)
			m.num:SetText("|cff111111E|r")
		else
			x, y = proj(st.wx, st.wy)
			local isCur = (e.i == route.current)
			m:SetSize(isCur and 22 or 18, isCur and 22 or 18)
			if st.completed then
				m.bg:SetVertexColor(0.25, 0.65, 0.30, 1)
			elseif isCur then
				m.bg:SetVertexColor(C.accent[1], C.accent[2], C.accent[3], 1)
			elseif st.rare or st.optional then
				m.bg:SetVertexColor(0.45, 0.45, 0.50, 1)
			else
				m.bg:SetVertexColor(0.75, 0.18, 0.18, 1)
			end
			m.num:SetText(st.bossIndex or "")
		end
		m.glow:SetShown(e.i == route.current)
		m:ClearAllPoints()
		m:SetPoint("CENTER", canvas, "TOPLEFT", x, -y)
		m:Show()
	end
	return true
end

---------------------------------------------------------------------------
-- Ventana
---------------------------------------------------------------------------
local function UpdatePlayer()
	local p = frame and frame.player
	if not p then return end
	local route = ns.state.route
	local n, w, _, map = Nav:PlayerWorld()
	if proj and route and route.geo and n and map == route.geo.map then
		local x, y = proj(n, w)
		if x >= 0 and y >= 0 and x <= MAP_W and y <= MAP_H then
			p:ClearAllPoints()
			p:SetPoint("CENTER", canvas, "TOPLEFT", x, -y)
			local facing = GetPlayerFacing and ns.Try(GetPlayerFacing)
			if type(facing) == "number" then p:SetRotation(facing) end
			p:Show()
			return
		end
	end
	p:Hide()
end

local function Create()
	local K = ns.UIKit
	local f = K.CreatePanel("TempoSuiteDGRouteMap", "routemap", W, H, "MAPA DE RUTA", { "RIGHT", UIParent, "RIGHT", -420, 40 })

	f.name = T.Font(f, 14, C.text)
	f.name:SetPoint("TOPLEFT", 12, -26)
	f.name:SetPoint("RIGHT", -30, 0)
	f.name:SetWordWrap(false)

	f.info = T.Font(f, 10, C.muted)
	f.info:SetPoint("TOPLEFT", f.name, "BOTTOMLEFT", 0, -3)
	f.info:SetPoint("RIGHT", -12, 0)
	f.info:SetWordWrap(false)

	-- Alas
	f.wingButtons = {}
	f.wingRow = CreateFrame("Frame", nil, f)
	f.wingRow:SetPoint("TOPLEFT", 12, -60)
	f.wingRow:SetSize(W - 24, 20)

	-- Lienzo
	local box = T.Card(f, { accent = false, bottom = C.bg, top = C.bg2 })
	box:SetPoint("TOPLEFT", 12, -84)
	box:SetSize(MAP_W, MAP_H)
	canvas = CreateFrame("Frame", nil, box)
	canvas:SetAllPoints()
	f.canvas = canvas

	local north = T.Font(box, 10, C.dim)
	north:SetPoint("TOPRIGHT", -6, -4)
	north:SetText("N ↑")

	f.empty = T.Font(box, 11, C.muted)
	f.empty:SetPoint("CENTER")
	f.empty:SetWidth(MAP_W - 40)
	f.empty:SetJustifyH("CENTER")

	f.player = canvas:CreateTexture(nil, "OVERLAY")
	f.player:SetTexture("Interface\\Minimap\\MinimapArrow")
	f.player:SetSize(18, 18)
	f.player:Hide()

	-- Leyenda
	local legend = T.Font(f, 10, C.muted)
	legend:SetPoint("TOPLEFT", box, "BOTTOMLEFT", 2, -4)
	legend:SetText("|cffe8b521━|r tramo actual   |cff4d8cf2━|r por hacer   |cff59bf66━|r hecho   E entrada")

	-- Indicaciones del tramo actual
	f.step = T.Font(f, 12, C.accent)
	f.step:SetPoint("TOPLEFT", box, "BOTTOMLEFT", 0, -22)
	f.step:SetPoint("RIGHT", -12, 0)
	f.step:SetWordWrap(false)

	f.directions = T.Font(f, 11, C.text)
	f.directions:SetPoint("TOPLEFT", f.step, "BOTTOMLEFT", 0, -4)
	f.directions:SetPoint("RIGHT", -12, 0)
	f.directions:SetJustifyV("TOP")
	f.directions:SetSpacing(2)
	f.directions:SetMaxLines(5)

	-- Botones
	local function route() return ns.state.route end
	local prev = K.Button(f, "< Anterior", 82, function() if route() then ns.Route:Step(route(), -1) end end)
	prev:SetPoint("BOTTOMLEFT", 12, 10)
	local nxt = K.Button(f, "Siguiente >", 82, function() if route() then ns.Route:Step(route(), 1) end end)
	nxt:SetPoint("LEFT", prev, "RIGHT", 4, 0)
	local guide = K.Button(f, "Guía", 82, function() ns.UI:ShowGuide() end)
	guide:SetPoint("LEFT", nxt, "RIGHT", 4, 0)
	local loot = K.Button(f, "Botín", 82, function() ns.Loot:Toggle() end)
	loot:SetPoint("LEFT", guide, "RIGHT", 4, 0)

	local acc = 0
	f:SetScript("OnUpdate", function(_, dt)
		acc = acc + dt
		if acc < 0.2 then return end
		acc = 0
		UpdatePlayer()
	end)
	f:SetScript("OnShow", function() RouteMap:Refresh() end)
	return f
end

local function UpdateWings(f, route)
	for _, b in ipairs(f.wingButtons) do b:Hide() end
	if not route or #route.wings < 2 then return end
	local n = #route.wings
	local w = math.floor((W - 24 - (n - 1) * 2) / n)
	for i, wing in ipairs(route.wings) do
		local b = f.wingButtons[i]
		if not b then
			b = ns.UIKit.Button(f.wingRow, "", w, function(self) ns.Route:SetWing(ns.state.route, self.wingIndex) end)
			b:SetHeight(20)
			f.wingButtons[i] = b
		end
		b.wingIndex = i
		b:SetWidth(w)
		b:ClearAllPoints()
		b:SetPoint("LEFT", f.wingRow, "LEFT", (i - 1) * (w + 2), 0)
		local label = wing.name or ("Ala " .. i)
		b:SetText(i == route.wingIndex and ("|cffffd100" .. label .. "|r") or label)
		b:Show()
	end
end

-- Paso con tramo de ruta que toca ahora (en la entrada, el primer jefe)
local function CurrentLegStep(route)
	local st = ns.Route:GetCurrent(route)
	if st and st.leg then return st end
	for i = route.current + 1, #route.steps do
		local s = route.steps[i]
		if s.leg then return s end
	end
end

function RouteMap:Refresh()
	local f = frame
	if not f or not f:IsShown() then return end
	local st = ns.state
	local route, d = st.route, st.dungeon
	proj = nil
	if not d or not route then
		ClearDrawing()
		f.name:SetText("Ninguna mazmorra seleccionada")
		f.info:SetText("Elige una en la lista de mazmorras.")
		f.empty:SetText("Aquí verás el camino dentro de la mazmorra, con los jefes en orden.")
		f.empty:Show()
		f.step:SetText("")
		f.directions:SetText("")
		UpdateWings(f, nil)
		return
	end
	f.name:SetText(d.name .. (route.wing and route.wing.name and #route.wings > 1 and (" · " .. route.wing.name) or ""))
	local info = {}
	if d.minLevel then table.insert(info, ("Nivel %d-%d"):format(d.minLevel, d.maxLevel or d.minLevel)) end
	if route.geoWing and route.geoWing.total then table.insert(info, "Recorrido " .. Nav.FormatDist(route.geoWing.total)) end
	local bosses = 0
	for _, s in ipairs(route.steps) do if s.kind == "boss" and not s.rare and not s.optional then bosses = bosses + 1 end end
	table.insert(info, bosses .. " jefes")
	local dist, e = Nav:DistanceToEntrance(d)
	if not st.inInstance and dist then
		table.insert(info, ("Entrada a %s%s"):format(e and e.approx and "~" or "", Nav.FormatDist(dist)))
	end
	f.info:SetText(table.concat(info, " · "))
	UpdateWings(f, route)

	local drawn = Draw(route)
	f.empty:SetShown(not drawn)
	if not drawn then
		if route.wing and route.wing.journalID then
			f.empty:SetText("Esta mazmorra usa los datos del Diario: abre el mapa (M) para ver la ruta numerada.")
		else
			f.empty:SetText("Sin ruta calculada para esta mazmorra.\nLos jefes se marcan solos al morir y la entrada se guarda la primera vez que entras.")
		end
	end

	local step = CurrentLegStep(route)
	if step then
		f.step:SetFormattedText("%d. %s  |cff999999(%s)|r", step.bossIndex or 0, step.title or "?", Nav.FormatDist(step.legLen))
		local out = {}
		local dirs = Nav:Directions(step.leg)
		for i, s in ipairs(dirs) do
			if i > 5 then out[#out] = out[#out] .. "  …" break end
			table.insert(out, ("%d) %s"):format(i, s.text))
		end
		f.directions:SetText(table.concat(out, "\n"))
	else
		local cur = ns.Route:GetCurrent(route)
		f.step:SetText(cur and cur.title or "")
		f.directions:SetText(cur and (cur.note or cur.text) or "")
	end
	UpdatePlayer()
end

function RouteMap:Show()
	frame = frame or Create()
	frame:Show()
	self:Refresh()
end

function RouteMap:Toggle()
	frame = frame or Create()
	if frame:IsShown() then frame:Hide() else self:Show() end
end

function RouteMap:IsShown() return frame and frame:IsShown() end

for _, msg in ipairs({ "ROUTE_CHANGED", "STEP_CHANGED", "DUNGEON_SELECTED", "INSTANCE_STATE", "SETTINGS_CHANGED" }) do
	ns:On(msg, function() RouteMap:Refresh() end)
end
