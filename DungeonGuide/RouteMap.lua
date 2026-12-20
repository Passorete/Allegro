-- DungeonGuide - Mapa de ruta
--
-- Dos formas de dibujar la mazmorra:
--   * Plantas (Data/Maps.lua, Forever/Classic): el mapa de cada planta con las
--     texturas del propio juego (su mapa o, si no lo tiene, las del minimapa),
--     el recorrido dibujado con lo hecho, el tramo actual y lo que falta, los
--     jefes numerados, escaleras entre plantas, notas y la sala en la que
--     estás (el juego dice su nombre aunque no dé tu posición).
--   * Esquema (Data/Geo.lua): el camino calculado visto desde arriba, norte
--     arriba, para las mazmorras sin plantas.
-- Debajo, las indicaciones del tramo actual.

local _, TS = ...; local ns = TS.DG
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local T = TS.Theme
local C = T.C
local Nav = ns.Nav
local Norm = ns.Norm

local RouteMap = {}
ns.RouteMap = RouteMap

local W, H = 420, 498
-- misma proporción que los mapas del juego (1002x668); en la página de la ventana única el mapa es más grande
local MAP_W, MAP_H = 396, 264
local SIZES = { window = { 396, 264, W - 24 }, page = { 495, 330, 636 } }
local ROW_W = W - 24
local place = "window" -- "window": ventana suelta · "page": página Mazmorras de la ventana única
local PAD = 16
local ART_W, ART_H = 1002, 668
local CIRCLE = TS.MEDIA .. "dg_circle"
local BIG_SCALE = 1.5

-- Zoom: el lienzo mide CW x CH (el mapa por el zoom) y se ve por un visor de MAP_W x MAP_H que recorta
local CW, CH = MAP_W, MAP_H
local ZOOM_MIN, ZOOM_MAX, ZOOM_STEP = 1, 4, 1.25

local frame, canvas, window, viewport
local lines, dots, markers, pins, art = {}, {}, {}, {}, {}
local proj -- proyección del esquema: función (norte, oeste) -> x, y
-- planta mostrada (pinned = elegida a mano), zoom y desplazamiento del visor (follow = centrado en ti o en
-- lo que toca; se apaga al arrastrar el mapa); focus = punto (0-1) en el que centrar
local view = { floor = nil, pinned = false, room = nil, zoom = 1, panX = 0, panY = 0, follow = true, focus = nil }

---------------------------------------------------------------------------
-- Dibujo
---------------------------------------------------------------------------
local nLines, nDots, nPins, nArt = 0, 0, 0, 0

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
			GameTooltip:AddLine((Tr("Camino desde el paso anterior: %s")):format(Nav.FormatDist(self.step.legLen)), 0.6, 0.8, 1)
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

-- Señal pequeña del mapa: escalera, nota o jefe de otra ala
local function Pin()
	nPins = nPins + 1
	local p = pins[nPins]
	if not p then
		p = CreateFrame("Button", nil, canvas)
		p:SetFrameLevel(canvas:GetFrameLevel() + 2)
		p.bg = p:CreateTexture(nil, "ARTWORK")
		p.bg:SetAllPoints()
		p.bg:SetTexture(CIRCLE)
		p.text = T.Font(p, 9, C.text, "OUTLINE")
		p.text:SetPoint("CENTER", 0, 0)
		p:SetScript("OnEnter", function(self)
			if not self.tip then return end
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:AddLine(self.tip, 1, 0.82, 0)
			if self.tip2 then GameTooltip:AddLine(self.tip2, 1, 1, 1, true) end
			GameTooltip:Show()
		end)
		p:SetScript("OnLeave", function() GameTooltip:Hide() end)
		p:SetScript("OnClick", function(self) if self.onClick then self.onClick() end end)
		pins[nPins] = p
	end
	p.tip, p.tip2, p.onClick = nil, nil, nil
	return p
end

local function ArtTexture()
	nArt = nArt + 1
	local t = art[nArt]
	if not t then
		t = canvas:CreateTexture(nil, "BACKGROUND")
		art[nArt] = t
	end
	t:SetVertexColor(1, 1, 1, 1)
	if t.SetRotation then t:SetRotation(0) end
	return t
end

local function ClearArt()
	for i = 1, #art do art[i]:Hide() end
	nArt = 0
end

local function ClearDrawing()
	for i = 1, #lines do lines[i]:Hide() end
	for i = 1, #dots do dots[i]:Hide() end
	for _, m in ipairs(markers) do m:Hide() end
	for _, p in ipairs(pins) do p:Hide() end
	ClearArt()
	nLines, nDots, nPins = 0, 0, 0
end

---------------------------------------------------------------------------
-- Plantas (Data/Maps.lua)
---------------------------------------------------------------------------
local function FloorInfo(fl) return ns.Maps and ns.Maps.floors[fl] end

local function FloorName(fl)
	local info = FloorInfo(fl)
	return info and ns.Route.Loc(info.n, info.es) or tostring(fl)
end

-- Mundo (norte, oeste) -> punto de la planta (0-1)
local function WorldToFloor(fl, n, w) return Nav.WorldToFloor(fl, n, w) end
RouteMap.WorldToFloor = WorldToFloor

local function OnFloor(e, fl)
	if e.fl == fl then return true end
	for _, a in ipairs(e.alt or {}) do if a == fl then return true end end
	return false
end

-- Fondo de la planta: el mapa del juego (12 piezas de 256 px) o, si no lo
-- tiene o falta en este cliente, las texturas del minimapa colocadas encima.
local function DrawArt(fl)
	local info = FloorInfo(fl)
	if not info then return nil end
	local sx, sy = CW / ART_W, CH / ART_H
	local mode = ns.db.profile.mapArt or "auto"
	if info.tiles and mode ~= "minimap" then
		local ok = true
		for i, id in ipairs(info.tiles) do
			local col, row = (i - 1) % 4, math.floor((i - 1) / 4)
			local vw, vh = math.min(256, ART_W - col * 256), math.min(256, ART_H - row * 256)
			if vw > 0 and vh > 0 then
				local t = ArtTexture()
				if t:SetTexture(id) == false then ok = false end
				t:SetDrawLayer("BACKGROUND", -8)
				t:SetTexCoord(0, vw / 256, 0, vh / 256)
				t:ClearAllPoints()
				t:SetPoint("TOPLEFT", canvas, "TOPLEFT", col * 256 * sx, -row * 256 * sy)
				t:SetSize(vw * sx, vh * sy)
				t:Show()
			end
		end
		if ok or not info.art then return "mapa" end
		ClearArt()
	end
	if not info.art then return nil end
	for _, a in ipairs(info.art) do
		local t = ArtTexture()
		t:SetTexture(a[1])
		t:SetDrawLayer("BACKGROUND", math.max(-7, math.min(7, -7 + (a[14] or 0))))
		t:SetTexCoord(a[6], a[7], a[8], a[9], a[10], a[11], a[12], a[13])
		t:SetVertexColor(0.92, 0.92, 0.92, 1)
		t:ClearAllPoints()
		t:SetPoint("TOPLEFT", canvas, "TOPLEFT", a[2] * sx, -a[3] * sy)
		t:SetSize(math.max(1, a[4] * sx), math.max(1, a[5] * sy))
		t:Show()
	end
	return "minimapa"
end

-- Recorrido acumulado de cada tramo principal (en píxeles del mapa), para
-- saber en qué punto de la ruta (0-1) cae cada trozo
local cumCache = setmetatable({}, { __mode = "k" })
local function PathCum(path)
	local cum = cumCache[path]
	if cum then return cum end
	local p = path.p
	cum = { 0 }
	for i = 2, #p / 2 do
		local dx, dy = (p[2 * i - 1] - p[2 * i - 3]) * ART_W, (p[2 * i] - p[2 * i - 2]) * ART_H
		cum[i] = cum[i - 1] + math.sqrt(dx * dx + dy * dy)
	end
	cumCache[path] = cum
	return cum
end

-- Hasta dónde va la partida (jefes hechos) y hasta dónde llega el tramo actual (Nav.lua)
local function Progress(route) return Nav.RouteProgress(route) end

-- Estado de un desvío según sus jefes: "now" (alguno es el que toca), "done" (todos hechos) o "todo"
local function SideState(route, title, curName)
	if not title then return "todo" end
	local names, any, allDone = {}, false, true
	for name in tostring(title):gmatch("[^,]+") do names[Norm((name:gsub("^%s+", ""):gsub("%s+$", "")))] = true end
	if curName and names[curName] then return "now" end
	for _, st in ipairs(route.steps) do
		local n = st.bossName and Norm(st.bossName)
		if n and names[n] then
			any = true
			if not st.completed then allDone = false end
		end
	end
	return (any and allDone) and "done" or "todo"
end

RouteMap.SideState = SideState

local function DrawPaths(md, fl, route)
	local walked, target = Progress(route)
	local cur = ns.Route:GetCurrent(route)
	local curName = cur and cur.kind == "boss" and Norm(cur.bossName)
	local DONE, TODO, NOW = { 0.35, 0.80, 0.40, 0.55 }, { 0.30, 0.60, 1.00, 0.85 }, { C.accent[1], C.accent[2], C.accent[3], 1 }
	for _, path in ipairs(md.paths or {}) do
		if path.fl == fl and #path.p >= 4 then
			local p = path.p
			if path.k == "main" then
				local cum = PathCum(path)
				local total = cum[#cum] > 0 and cum[#cum] or 1
				local t0, t1 = path.t0 or 0, path.t1 or 1
				for i = 2, #p / 2 do
					local t = t0 + (t1 - t0) * ((cum[i - 1] + cum[i]) * 0.5 / total)
					local color, width = TODO, 2.5
					if t <= walked then
						color, width = DONE, 2
					elseif target and t <= target then
						color, width = NOW, 4
					end
					Segment(p[2 * i - 3] * CW, p[2 * i - 2] * CH, p[2 * i - 1] * CW, p[2 * i] * CH, color, width)
				end
			else
				-- 1.1.1: desvío a un jefe que queda fuera de la línea principal (Zul'Farrak, Krol'dok…):
				-- línea entera, del color de su jefe (dorado si toca, verde si está hecho, azul si falta).
				-- El título puede nombrar varios jefes ("Hydromancer Velratha, Gahz'rilla").
				local state = SideState(route, path.ti, curName)
				local color = state == "now" and NOW or state == "done" and DONE or TODO
				for i = 2, #p / 2 do
					Segment(p[2 * i - 3] * CW, p[2 * i - 2] * CH, p[2 * i - 1] * CW, p[2 * i] * CH, color, state == "now" and 3.5 or 2)
				end
			end
		end
	end
	-- Jefes de la guía lejos de toda línea: un trazo discontinuo desde el punto más cercano del recorrido
	for _, st in ipairs(route.steps) do
		local sp = st.mapStop
		if sp and OnFloor(sp, fl) then
			local bu, bv, bd = nil, nil, nil
			for _, path in ipairs(md.paths or {}) do
				if path.fl == fl then
					local p = path.p
					for i = 1, #p - 1, 2 do
						local d = ((p[i] - sp.x) * ART_W) ^ 2 + ((p[i + 1] - sp.y) * ART_H) ^ 2
						if not bd or d < bd then bu, bv, bd = p[i], p[i + 1], d end
					end
				end
			end
			if bu and bd > 12 * 12 then
				local color = (curName and Norm(st.bossName or "") == curName) and NOW
					or (st.completed and DONE) or TODO
				local x1, y1, x2, y2 = bu * CW, bv * CH, sp.x * CW, sp.y * CH
				local len = math.sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2)
				local n = math.max(2, math.floor(len / 6))
				for k = 0, n - 1, 2 do
					Segment(x1 + (x2 - x1) * k / n, y1 + (y2 - y1) * k / n, x1 + (x2 - x1) * (k + 1) / n, y1 + (y2 - y1) * (k + 1) / n, color, 2)
				end
			end
		end
	end
end

-- Esquema calculado proyectado sobre la planta (mazmorras con planta pero sin recorrido dibujado)
local function DrawGeoOnFloor(route, fl)
	local drawn = false
	for i, st in ipairs(route.steps) do
		if st.leg then
			local color = (i == route.current) and { C.accent[1], C.accent[2], C.accent[3], 1 }
				or (st.completed or i < route.current) and { 0.35, 0.80, 0.40, 0.55 } or { 0.30, 0.60, 1.00, 0.85 }
			for k = 1, #st.leg - 1 do
				local u1, v1 = WorldToFloor(fl, st.leg[k][1], st.leg[k][2])
				local u2, v2 = WorldToFloor(fl, st.leg[k + 1][1], st.leg[k + 1][2])
				if u1 and u2 and u1 >= -0.02 and u1 <= 1.02 and v1 >= -0.02 and v1 <= 1.02
					and u2 >= -0.02 and u2 <= 1.02 and v2 >= -0.02 and v2 <= 1.02 then
					Segment(u1 * CW, v1 * CH, u2 * CW, v2 * CH, color, i == route.current and 4 or 2)
					drawn = true
				end
			end
		end
	end
	return drawn
end

local function PlaceMarker(m, u, v)
	m:ClearAllPoints()
	m:SetPoint("CENTER", canvas, "TOPLEFT", u * CW, -v * CH)
	m:Show()
end

local function StyleBoss(m, st, isCur)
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
	m.glow:SetShown(isCur)
end

-- Sala en la que estás y su planta principal (comunes con la flecha y la mini guía: Nav.lua)
local function FindRoom(md) return Nav:FindRoom(md) end
local RoomFloor = Nav.RoomFloor

local function DrawRoom(room, fl)
	if not room then return end
	local sx, sy = CW / ART_W, CH / ART_H
	for _, b in ipairs(room.b) do
		if b[1] == fl then
			local t = ArtTexture()
			t:SetColorTexture(1, 0.82, 0.1, 0.22)
			t:SetDrawLayer("BORDER", 0)
			t:SetTexCoord(0, 1, 0, 1)
			t:ClearAllPoints()
			t:SetPoint("CENTER", canvas, "TOPLEFT", b[2] * CW, -b[3] * CH)
			t:SetSize(math.max(4, b[4] * sx), math.max(4, b[5] * sy))
			if t.SetRotation and b[6] and b[6] ~= 0 then t:SetRotation(-b[6]) end
			t:Show()
		end
	end
end

local function DrawFloor(route, md, fl)
	ClearDrawing()
	local source = DrawArt(fl)
	DrawRoom(view.room, fl)
	local hasMain = false
	for _, path in ipairs(md.paths or {}) do if path.k == "main" then hasMain = true break end end
	if hasMain then
		DrawPaths(md, fl, route)
	else
		DrawGeoOnFloor(route, fl)
	end

	-- Jefes de la ruta
	local n, shown = 0, {}
	for i, st in ipairs(route.steps) do
		local sp = st.mapStop
		if sp and OnFloor(sp, fl) then
			n = n + 1
			local m = Marker(n)
			m.step, m.index = st, i
			StyleBoss(m, st, i == route.current)
			m.num:SetText(st.bossIndex or "")
			PlaceMarker(m, sp.x, sp.y)
			shown[sp] = true
		end
	end
	-- Paradas del mapa que no son de esta ala (mapa compartido)
	for _, sp in ipairs(md.stops or {}) do
		if not shown[sp] and OnFloor(sp, fl) then
			local p = Pin()
			p:SetSize(10, 10)
			p.bg:SetVertexColor(0.5, 0.5, 0.55, 0.8)
			p.text:SetText("")
			p.tip = ns.Route.Loc(sp.n, sp.es)
			p.tip2 = Tr("Otra ala de la mazmorra")
			PlaceMarker(p, sp.x, sp.y)
		end
	end
	-- Escaleras y pasos a otras plantas
	for _, l in ipairs(md.links or {}) do
		if l.fl == fl then
			local p = Pin()
			p:SetSize(16, 16)
			p.bg:SetVertexColor(0.2, 0.75, 0.85, 1)
			local up = l.l == "^"
			p.text:SetText(up and "^" or l.l == "v" and "v" or "<>")
			p.tip = (up and Tr("Sube a: ") or Tr("Pasa a: ")) .. FloorName(l.to)
			p.tip2 = Tr("Clic: ver esa planta")
			p.onClick = function()
				view.floor, view.pinned = l.to, true
				RouteMap:Refresh()
			end
			PlaceMarker(p, l.x, l.y)
		end
	end
	-- Notas
	for _, note in ipairs(md.notes or {}) do
		if note.fl == fl then
			local p = Pin()
			p:SetSize(14, 14)
			p.bg:SetVertexColor(0.95, 0.95, 0.95, 0.95)
			p.text:SetText("|cff111111i|r")
			p.tip = Tr("Nota")
			p.tip2 = ns.Route.Loc(note.t, note.tes)
			PlaceMarker(p, note.x, note.y)
		end
	end
	-- Tu posición, si el juego la da (UnitPosition o el mapa del juego, como TomTom y OpenMap)
	local pl = frame.player
	pl:Hide()
	view.focus = nil
	local live = ns:IsInsideSelected() and Nav:PlayerFloor(md)
	if live and live.fl == fl then
		pl:ClearAllPoints()
		pl:SetPoint("CENTER", canvas, "TOPLEFT", live.u * CW, -live.v * CH)
		pl:SetAlpha(live.old and 0.45 or 1)
		pl:Show()
		view.focus = { live.u, live.v }
	end
	-- Punto en el que centrar con zoom: tú, tu sala o el jefe que toca (si está en esta planta)
	if not view.focus and view.room then
		local u, v = Nav.RoomCenter(view.room, fl)
		if u then view.focus = { u, v } end
	end
	if not view.focus then
		for i = route.current, #route.steps do
			local sp = route.steps[i].mapStop
			if sp and not route.steps[i].completed then
				if OnFloor(sp, fl) then view.focus = { sp.x, sp.y } end
				break
			end
		end
	end
	return source
end

-- Planta que toca enseñar: la elegida a mano; si no, la de tu sala, la del
-- juego, la del jefe que toca o la primera.
local function ChooseFloor(route, md)
	local floors = md.floors or {}
	local function has(fl)
		for _, f in ipairs(floors) do if f == fl then return true end end
		return false
	end
	if view.pinned and view.floor and has(view.floor) then return view.floor end
	view.pinned = false
	if ns:IsInsideSelected() then
		local live = Nav:PlayerFloor(md)
		if live and has(live.fl) then return live.fl end
		if view.room then
			local fl = RoomFloor(view.room)
			if fl and has(fl) then return fl end
		end
		local best = ns.Try(C_Map.GetBestMapForUnit, "player")
		if best and has(best) then return best end
	end
	local cur = ns.Route:GetCurrent(route)
	if cur and cur.mapStop and has(cur.mapStop.fl) then return cur.mapStop.fl end
	for i = route.current, #route.steps do
		local st = route.steps[i]
		if st.mapStop and has(st.mapStop.fl) then return st.mapStop.fl end
	end
	return floors[1]
end

local function FloorIndex(md, fl)
	for i, f in ipairs(md.floors or {}) do if f == fl then return i end end
	return 1
end

---------------------------------------------------------------------------
-- Esquema calculado (Data/Geo.lua)
---------------------------------------------------------------------------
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
		if st.wx then grow(st.wx, st.wy) end
	end
	if not minN then return false end
	local spanN, spanW = math.max(maxN - minN, 1), math.max(maxW - minW, 1)
	local scale = math.min((CW - 2 * PAD) / spanW, (CH - 2 * PAD) / spanN)
	local offX = (CW - spanW * scale) / 2
	local offY = (CH - spanN * scale) / 2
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

	-- Punto en el que centrar con zoom: el paso que toca
	view.focus = nil
	for i = route.current, #route.steps do
		local st = route.steps[i]
		if st.wx and not st.completed then
			local x, y = proj(st.wx, st.wy)
			view.focus = { x / CW, y / CH }
			break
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
			m.glow:SetShown(e.i == route.current)
		else
			x, y = proj(st.wx, st.wy)
			StyleBoss(m, st, e.i == route.current)
			m.num:SetText(st.bossIndex or "")
		end
		m:ClearAllPoints()
		m:SetPoint("CENTER", canvas, "TOPLEFT", x, -y)
		m:Show()
	end
	return true
end

---------------------------------------------------------------------------
-- Zoom y desplazamiento
---------------------------------------------------------------------------
-- Niveles de marco: la tarjeta del mapa puede subir de nivel al moverla a la página o a su ventana, y
-- sus hijos no la siguen solos (quedarían debajo de su fondo). Se recolocan en cada refresco.
local function FixLevels()
	local f = frame
	if not (f and viewport) then return end
	local base = f.box:GetFrameLevel() or 1
	viewport:SetFrameLevel(base + 1)
	canvas:SetFrameLevel(base + 2)
	for _, p in ipairs(pins) do p:SetFrameLevel(base + 4) end
	for _, m in ipairs(markers) do m:SetFrameLevel(base + 5) end
	f.floorBar:SetFrameLevel(base + 8)
	f.zoomBar:SetFrameLevel(base + 9)
end

local function ApplyPan()
	if not (canvas and viewport) then return end
	view.panX = math.max(0, math.min(view.panX, CW - MAP_W))
	view.panY = math.max(0, math.min(view.panY, CH - MAP_H))
	canvas:ClearAllPoints()
	canvas:SetPoint("TOPLEFT", viewport, "TOPLEFT", -view.panX, view.panY)
end

-- Centra el visor en un punto del lienzo (0-1)
local function CenterOn(u, v)
	view.panX, view.panY = u * CW - MAP_W / 2, v * CH - MAP_H / 2
	ApplyPan()
end

local function UpdateZoomUI()
	local z = frame and frame.zoomBar
	if not z then return end
	z.label:SetText(view.zoom > 1.001 and ("x%.1f"):format(view.zoom) or "x1")
	z.follow.icon:SetVertexColor(unpack(view.follow and { C.accent[1], C.accent[2], C.accent[3], 1 } or { 0.6, 0.6, 0.6, 1 }))
	z.zin:SetEnabled(view.zoom < ZOOM_MAX - 0.001)
	z.zout:SetEnabled(view.zoom > ZOOM_MIN + 0.001)
end

-- Tras dibujar: con "seguirme", centrar en el punto que toca; si no, respetar donde dejaste el mapa
local function PlaceView()
	if view.zoom <= ZOOM_MIN + 0.001 then
		view.panX, view.panY = 0, 0
		ApplyPan()
	elseif view.follow and view.focus then
		CenterOn(view.focus[1], view.focus[2])
	else
		ApplyPan()
	end
	UpdateZoomUI()
end

-- Punto del visor bajo el ratón (en píxeles desde su esquina superior izquierda), o nil
local function CursorInView()
	if not (viewport and GetCursorPosition) then return nil end
	local x, y = GetCursorPosition()
	local sc = viewport:GetEffectiveScale() or 1
	local l, t = viewport:GetLeft(), viewport:GetTop()
	if not (x and l and t) then return nil end
	local cx, cy = x / sc - l, t - y / sc
	if cx < 0 or cy < 0 or cx > MAP_W or cy > MAP_H then return nil end
	return cx, cy
end

-- Cambia el zoom dejando quieto el punto (cx, cy) del visor (por defecto, el centro)
function RouteMap:SetZoom(z, cx, cy)
	z = math.max(ZOOM_MIN, math.min(ZOOM_MAX, z))
	if math.abs(z - view.zoom) < 0.001 then return end
	cx, cy = cx or MAP_W / 2, cy or MAP_H / 2
	local u, v = (view.panX + cx) / CW, (view.panY + cy) / CH
	view.zoom = z
	if ns.db then ns.db.profile.routeZoom = z end
	CW, CH = MAP_W * z, MAP_H * z
	view.panX, view.panY = u * CW - cx, v * CH - cy
	self:Refresh()
end

function RouteMap:ZoomBy(steps, cx, cy)
	self:SetZoom(view.zoom * (ZOOM_STEP ^ steps), cx, cy)
end

-- Vuelve a centrar en ti o en lo que toca; si se sabe dónde estás, sale un aro de tu flecha («Encuéntrame»)
local pulse = { t0 = nil }
function RouteMap:Follow()
	view.follow = true
	self:Refresh()
	local p = frame and frame.player
	if p and p:IsShown() then pulse.t0 = GetTime() end
end

-- Dos aros que crecen y se desvanecen en 1,2 s alrededor de tu flecha
local PULSE_TIME, PULSE_LOOPS = 0.6, 2
local function UpdatePulse()
	local r = frame and frame.pulse
	if not (r and pulse.t0) then return end
	local p = frame.player
	local k = (GetTime() - pulse.t0) / PULSE_TIME
	if k >= PULSE_LOOPS or not p:IsShown() then
		pulse.t0 = nil
		r:Hide()
		return
	end
	local f = k % 1
	r:ClearAllPoints()
	r:SetPoint("CENTER", p, "CENTER")
	r:SetSize(18 + 70 * f, 18 + 70 * f)
	r:SetVertexColor(1, 0.85, 0.3, 1 - f)
	r:Show()
end
RouteMap.UpdatePulse = UpdatePulse

function RouteMap:GetView() return view end

---------------------------------------------------------------------------
-- Ventana
---------------------------------------------------------------------------
-- Rotación de la flecha del jugador: hacia donde miras o, si el juego no lo dice, hacia donde vas
local function PlayerRotation(fl)
	local facing = Nav:Facing()
	if type(facing) ~= "number" then return nil end
	local info = fl and FloorInfo(fl)
	local f = info and info.f
	if f then
		-- planta girada: el norte del mundo no va arriba en el dibujo (ángulo del norte en pantalla,
		-- contado como GetPlayerFacing: desde arriba y en sentido antihorario)
		facing = facing + math.atan2(-f[1] * CW, -f[4] * CH)
	end
	return facing
end

---------------------------------------------------------------------------
-- 1.1.2: tu marca dibujada por el propio juego. Dentro de Krol'dok (y otras) ningún addon puede leer
-- tu posición (/dg pos: todo "nada"), pero el juego sí te dibuja en un marco UnitPositionFrame, el
-- mismo que usan el mapa del mundo y OpenMap: se le da el mapa del juego en el que estás (el
-- continente) y se coloca y estira sobre el plano de la planta para que ese mapa case con él. El
-- juego pone tu flecha en su sitio; el addon nunca sabe dónde está.
---------------------------------------------------------------------------
local engine = { failed = false }
local function HideEngineDot()
	if engine.frame then engine.frame:Hide() end
	engine.key = nil
end

local function EngineDot(fl)
	if engine.failed or not fl then return false end
	local uiMap = ns.Clean(ns.Try(C_Map.GetBestMapForUnit, "player"))
	if type(uiMap) ~= "number" then return false end
	-- dónde cae el mapa del juego (0-1) sobre el plano: cerca del centro de la planta, la planta
	-- girada se trata como recta (en las de Forever el giro es de uno o dos grados)
	local nC, wC = Nav.FloorToWorld(fl, 0.5, 0.5)
	if not nC then return false end
	local c0, n0, w0 = Nav:MapToWorld(uiMap, 0, 0)
	local c1, n1, w1 = Nav:MapToWorld(uiMap, 1, 1)
	if not (n0 and n1) or n0 == n1 or w0 == w1 then return false end
	-- el centro de la planta tiene que estar dentro de ese mapa
	local mx, my = (w0 - wC) / (w0 - w1), (n0 - nC) / (n0 - n1)
	if mx < 0 or mx > 1 or my < 0 or my > 1 then return false end
	local uTL, vTL = Nav.WorldToFloor(fl, n0, w0)
	local uBR, vBR = Nav.WorldToFloor(fl, n1, w1)
	local info = FloorInfo(fl)
	local f = info and info.f
	if f then
		-- solo el oeste mueve u y solo el norte mueve v (el resto se toma en el centro de la planta)
		uTL, uBR = f[2] * w0 + f[1] * nC + f[3], f[2] * w1 + f[1] * nC + f[3]
		vTL, vBR = f[4] * n0 + f[5] * wC + f[6], f[4] * n1 + f[5] * wC + f[6]
	end
	if not (uTL and uBR and vTL and vBR) then return false end
	local left, top = uTL * CW, vTL * CH
	local width, height = (uBR - uTL) * CW, (vBR - vTL) * CH
	if width <= 0 or height <= 0 or width > 4e6 or height > 4e6 then return false end
	if not engine.frame then
		local ok, ef = pcall(CreateFrame, "UnitPositionFrame", nil, canvas)
		if not ok or not ef or not ef.SetUiMapID or not ef.AddUnit or (ef.IsProtected and ef:IsProtected()) then
			engine.failed = true
			return false
		end
		ef:EnableMouse(false)
		engine.frame = ef
	end
	local ef = engine.frame
	local key = ("%d:%d:%.1f:%.1f:%.1f:%.1f"):format(uiMap, fl, left, top, width, height)
	if engine.key ~= key then
		local ok = pcall(function()
			ef:SetFrameLevel(math.min(9000, canvas:GetFrameLevel() + 30))
			ef:ClearAllPoints()
			ef:SetPoint("TOPLEFT", canvas, "TOPLEFT", left, -top)
			ef:SetSize(width, height)
			if engine.map ~= uiMap then
				ef:SetUiMapID(uiMap)
				engine.map = uiMap
			end
			ef:ClearUnits()
			ef:AddUnit("player", "Interface\\WorldMap\\WorldMapArrow", 22, 22, 1, 1, 1, 1, 7, true)
			ef:FinalizeUnits()
		end)
		if not ok then
			engine.failed = true
			ef:Hide()
			return false
		end
		engine.key = key
	end
	ef:Show()
	return true
end
RouteMap.EngineDot = EngineDot
function RouteMap:EngineDotShown() return engine.frame ~= nil and engine.frame:IsShown() end
function RouteMap:EngineFrame() return engine.frame end
function RouteMap:CanvasSize() return CW, CH end

---------------------------------------------------------------------------
-- 2.0.0: tu grupo en el mapa. Los compañeros que llevan Allegro mandan su sitio por el grupo (el del
-- localizador o el del juego) y salen como puntos del color de su clase; el nombre, al pasar el ratón.
---------------------------------------------------------------------------
local mates = {}
local function Mate(i)
	local m = mates[i]
	if not m then
		m = CreateFrame("Frame", nil, canvas)
		m:SetSize(11, 11)
		m:SetFrameLevel(canvas:GetFrameLevel() + 6)
		m.dot = m:CreateTexture(nil, "OVERLAY")
		m.dot:SetAllPoints()
		m.dot:SetTexture(CIRCLE)
		m:EnableMouse(true)
		m:SetScript("OnEnter", function(self)
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:AddLine(self.name or "?", self.r or 1, self.g or 1, self.b or 1)
			GameTooltip:Show()
		end)
		m:SetScript("OnLeave", function() GameTooltip:Hide() end)
		mates[i] = m
	end
	return m
end

local function UpdateMates(md)
	local list = ns.Locator and ns.db and ns.db.profile.partyPos ~= false and ns:IsInsideSelected() and ns.Locator:Party() or {}
	local k = 0
	for _, p in ipairs(list) do
		local x, y
		if frame.floorMode then
			local fl, u, v
			if md then fl, u, v = Nav.FloorFor(md, p.n, p.w, view.floor) end
			if fl and fl == view.floor then x, y = u * CW, v * CH end
		elseif proj then
			x, y = proj(p.n, p.w)
			if x < 0 or y < 0 or x > CW or y > CH then x = nil end
		end
		if x then
			k = k + 1
			local m = Mate(k)
			m.name, m.r, m.g, m.b = p.name, p.r, p.g, p.b
			m.dot:SetVertexColor(p.r, p.g, p.b, 1)
			m:ClearAllPoints()
			m:SetPoint("CENTER", canvas, "TOPLEFT", x, -y)
			m:Show()
		end
	end
	for i = k + 1, #mates do mates[i]:Hide() end
	return k
end
RouteMap.UpdateMates = UpdateMates

-- Línea de estado de tu posición dentro (localizador)
local function UpdateStatus()
	local st = frame and frame.status
	if not st then return end
	local text, r, g, b
	if ns.Locator and ns:IsInsideSelected() then text, r, g, b = ns.Locator:StatusLine() end
	if text then
		st:SetText(text)
		st:SetTextColor(r, g, b)
		st:Show()
	else
		st:Hide()
	end
end
RouteMap.UpdateStatus = UpdateStatus

local function UpdatePlayer()
	local p = frame and frame.player
	if not p then return end
	local route = ns.state.route
	UpdateMates(route and route.map)
	UpdateStatus()
	if not frame.floorMode then HideEngineDot() end
	if frame.floorMode then
		local md = route and route.map
		local live = md and ns:IsInsideSelected() and Nav:PlayerFloor(md)
		if live and live.fl ~= view.floor and not view.pinned and not view.liveSwitch then
			-- has cambiado de planta: se enseña la tuya (una vez por cambio, sin bucles)
			view.liveSwitch = true
			RouteMap:Refresh()
			view.liveSwitch = nil
			return
		end
		if live and live.fl == view.floor then
			HideEngineDot()
			p:ClearAllPoints()
			p:SetPoint("CENTER", canvas, "TOPLEFT", live.u * CW, -live.v * CH)
			local rot = PlayerRotation(live.fl)
			if rot then p:SetRotation(rot) end
			p:SetAlpha(live.old and 0.45 or 1) -- tenue: tu último sitio (en combate el localizador espera)
			p:Show()
			if view.follow and view.zoom > ZOOM_MIN + 0.001 then CenterOn(live.u, live.v) end
		else
			p:Hide()
			-- sin posición para el addon: la marca que dibuja el juego
			if not (md and ns:IsInsideSelected() and EngineDot(view.floor)) then HideEngineDot() end
		end
		return
	end
	local n, w, _, map, _, old = Nav:PlayerWorld(true)
	if proj and route and route.geo and n and map == route.geo.map then
		local x, y = proj(n, w)
		if x >= 0 and y >= 0 and x <= CW and y <= CH then
			p:ClearAllPoints()
			p:SetPoint("CENTER", canvas, "TOPLEFT", x, -y)
			local facing = Nav:Facing()
			if type(facing) == "number" then p:SetRotation(facing) end
			p:SetAlpha(old and 0.45 or 1)
			p:Show()
			if view.follow and view.zoom > ZOOM_MIN + 0.001 then CenterOn(x / CW, y / CH) end
			return
		end
	end
	p:Hide()
end

local function ApplyScale(f)
	f:SetScale(ns.db.profile.routeMapBig and BIG_SCALE or 1)
end

-- Coloca las piezas según dónde va el mapa (ventana suelta o página)
local function Layout(f)
	local page = place == "page"
	MAP_W, MAP_H, ROW_W = SIZES[place][1], SIZES[place][2], SIZES[place][3]
	local left, top, right = page and 0 or 12, page and 0 or -26, page and 0 or -12
	f.name:ClearAllPoints()
	f.name:SetPoint("TOPLEFT", left, top)
	f.name:SetPoint("RIGHT", page and 0 or -30, 0)
	f.info:ClearAllPoints()
	f.info:SetPoint("TOPLEFT", f.name, "BOTTOMLEFT", 0, -3)
	f.info:SetPoint("RIGHT", right, 0)
	f.wingRow:ClearAllPoints()
	f.wingRow:SetPoint("TOPLEFT", left, top - 34)
	f.wingRow:SetSize(ROW_W, 20)
	f.box:ClearAllPoints()
	f.box:SetPoint("TOPLEFT", left, top - 58)
	f.box:SetSize(MAP_W, MAP_H)
	f.empty:SetWidth(MAP_W - 40)
	f.floorBar:SetSize(MAP_W - 8, 18)
	for _, fs in ipairs({ f.legend, f.step, f.directions }) do
		local p1, rel, p2, x, y = fs:GetPoint(1)
		fs:ClearAllPoints()
		fs:SetPoint(p1, rel, p2, x, y)
		fs:SetPoint("RIGHT", right, 0)
	end
	-- botones: en fila abajo (ventana) o en columna junto al mapa (página)
	local bw = ROW_W - MAP_W - 10
	for i, b in ipairs(f.buttons) do
		b:ClearAllPoints()
		if page then
			b:SetSize(bw, 24)
			b:SetPoint("TOPLEFT", f.box, "TOPRIGHT", 10, -(i - 1) * 30)
		else
			b:SetSize(b.windowW, 22)
			if i == 1 then b:SetPoint("BOTTOMLEFT", 12, 10) else b:SetPoint("LEFT", f.buttons[i - 1], "RIGHT", 4, 0) end
		end
	end
end

-- Contenido del mapa (sin ventana): va dentro de su ventana suelta o de la página de la ventana única
local function Create()
	local K = ns.UIKit
	local f = CreateFrame("Frame", nil, UIParent)
	f:SetSize(W, H)

	f.name = T.Font(f, 14, C.text)
	f.name:SetWordWrap(false)

	f.info = T.Font(f, 10, C.muted)
	f.info:SetWordWrap(false)

	-- Alas
	f.wingButtons = {}
	f.wingRow = CreateFrame("Frame", nil, f)

	-- Lienzo
	local box = T.Card(f, { accent = false, bottom = C.bg, top = C.bg2 })
	f.box = box
	-- Visor que recorta y, dentro, el lienzo (más grande con zoom)
	viewport = CreateFrame("Frame", nil, box)
	viewport:SetAllPoints()
	if viewport.SetClipsChildren then viewport:SetClipsChildren(true) end
	f.viewport = viewport
	canvas = CreateFrame("Frame", nil, viewport)
	canvas:SetPoint("TOPLEFT")
	canvas:SetSize(MAP_W, MAP_H)
	f.canvas = canvas
	view.zoom = math.max(ZOOM_MIN, math.min(ZOOM_MAX, tonumber(ns.db and ns.db.profile.routeZoom) or 1))

	-- Rueda: zoom donde está el ratón · arrastrar: mover el mapa · clic derecho: volver a x1
	viewport:EnableMouse(true)
	viewport:EnableMouseWheel(true)
	viewport:SetScript("OnMouseWheel", function(_, delta)
		local cx, cy = CursorInView()
		if cx then view.follow = false end
		RouteMap:ZoomBy(delta > 0 and 1 or -1, cx, cy)
	end)
	local function dragUpdate(self)
		local d = self.drag
		if not d then return end
		local x, y = GetCursorPosition()
		local sc = self:GetEffectiveScale() or 1
		local dx, dy = x / sc - d.x, y / sc - d.y
		if math.abs(dx) + math.abs(dy) > 3 then view.follow = false end
		view.panX, view.panY = d.px - dx, d.py + dy
		ApplyPan()
	end
	viewport:SetScript("OnMouseDown", function(self, button)
		if button ~= "LeftButton" or view.zoom <= ZOOM_MIN + 0.001 or not GetCursorPosition then return end
		local x, y = GetCursorPosition()
		local sc = self:GetEffectiveScale() or 1
		self.drag = { x = x / sc, y = y / sc, px = view.panX, py = view.panY }
		self:SetScript("OnUpdate", TS.GuardScript("DG", "mover el mapa", dragUpdate))
	end)
	viewport:SetScript("OnMouseUp", function(self, button)
		if self.drag then
			self.drag = nil
			self:SetScript("OnUpdate", nil)
			UpdateZoomUI()
		elseif button == "RightButton" then
			view.follow = true
			RouteMap:SetZoom(ZOOM_MIN)
		end
	end)
	viewport:SetScript("OnHide", function(self)
		if self.drag then self.drag = nil self:SetScript("OnUpdate", nil) end
	end)

	-- Controles de zoom (arriba a la izquierda): + · - · centrar en ti / lo que toca
	local zb = CreateFrame("Frame", nil, box)
	zb:SetPoint("TOPLEFT", 4, -4)
	zb:SetSize(24, 92)
	zb:SetFrameLevel(canvas:GetFrameLevel() + 12)
	zb.bg = zb:CreateTexture(nil, "BACKGROUND")
	zb.bg:SetPoint("TOPLEFT", -2, 2)
	zb.bg:SetPoint("BOTTOMRIGHT", 2, -2)
	zb.bg:SetColorTexture(0, 0, 0, 0.6)
	local function zbtn(label, y, fn, tip)
		local b = K.Button(zb, label, 24, fn)
		b:SetHeight(22)
		b:SetPoint("TOP", 0, y)
		b:SetScript("OnEnter", function(self)
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:AddLine(tip[1], 1, 0.82, 0)
			GameTooltip:AddLine(tip[2], 1, 1, 1, true)
			GameTooltip:Show()
		end)
		b:SetScript("OnLeave", function() GameTooltip:Hide() end)
		return b
	end
	zb.zin = zbtn("+", 0, function() RouteMap:ZoomBy(1) end,
		{ Tr("Acercar"), Tr("También con la rueda del ratón sobre el mapa (acerca donde apuntas).") })
	zb.zout = zbtn("-", -24, function() RouteMap:ZoomBy(-1) end,
		{ Tr("Alejar"), Tr("Clic derecho en el mapa: verlo entero.") })
	zb.follow = zbtn("", -48, function() RouteMap:Follow() end,
		{ Tr("Encuéntrame"), Tr("Centra el mapa en ti (o en tu sala, o en el jefe que toca) y lo sigue; si se sabe dónde estás, sale un aro de tu flecha. Al arrastrar el mapa deja de seguir.") })
	zb.follow.icon = zb.follow:CreateTexture(nil, "OVERLAY")
	zb.follow.icon:SetTexture(TS.MEDIA .. "i_focus")
	zb.follow.icon:SetSize(14, 14)
	zb.follow.icon:SetPoint("CENTER")
	zb.label = T.Font(zb, 10, C.text, "OUTLINE")
	zb.label:SetPoint("TOP", zb.follow, "BOTTOM", 0, -3)
	f.zoomBar = zb

	f.north = T.Font(box, 10, C.dim)
	f.north:SetPoint("TOPRIGHT", -6, -4)
	f.north:SetText("N ^")

	f.empty = T.Font(box, 11, C.muted)
	f.empty:SetPoint("CENTER")
	f.empty:SetJustifyH("CENTER")

	f.player = canvas:CreateTexture(nil, "OVERLAY")
	f.player:SetTexture("Interface\\Minimap\\MinimapArrow")
	f.player:SetSize(18, 18)
	f.player:Hide()

	-- 2.0.0 (ideas de Dungeon Maps Navigation): aro que sale de tu flecha al pulsar «Encuéntrame» y línea de estado
	-- de tu posición dentro (en directo, tu último sitio, en pausa...)
	f.pulse = canvas:CreateTexture(nil, "OVERLAY")
	f.pulse:SetTexture(TS.MEDIA .. "ring")
	f.pulse:SetBlendMode("ADD")
	f.pulse:Hide()
	f.status = T.Font(box, 10, C.text, "OUTLINE")
	f.status:SetPoint("TOPLEFT", 6, -4)
	f.status:SetPoint("RIGHT", f.north, "LEFT", -8, 0)
	f.status:SetJustifyH("LEFT")
	f.status:SetWordWrap(false)
	f.status:Hide()

	-- Plantas: < Planta 1/3: nombre >
	local bar = CreateFrame("Frame", nil, box)
	bar:SetPoint("BOTTOMLEFT", 4, 4)
	bar:SetFrameLevel(canvas:GetFrameLevel() + 5)
	bar.bg = bar:CreateTexture(nil, "BACKGROUND")
	bar.bg:SetAllPoints()
	bar.bg:SetColorTexture(0, 0, 0, 0.55)
	local function step(delta)
		local route = ns.state.route
		local md = route and route.map
		if not md then return end
		local list = md.floors or {}
		local i = FloorIndex(md, view.floor) + delta
		if i < 1 then i = #list elseif i > #list then i = 1 end
		view.floor, view.pinned = list[i], true
		RouteMap:Refresh()
	end
	bar.prev = K.Button(bar, "<", 22, function() step(-1) end)
	bar.prev:SetHeight(18)
	bar.prev:SetPoint("LEFT", 0, 0)
	bar.next = K.Button(bar, ">", 22, function() step(1) end)
	bar.next:SetHeight(18)
	bar.next:SetPoint("RIGHT", 0, 0)
	bar.label = T.Font(bar, 10, C.text)
	bar.label:SetPoint("LEFT", bar.prev, "RIGHT", 6, 0)
	bar.label:SetPoint("RIGHT", bar.next, "LEFT", -6, 0)
	bar.label:SetJustifyH("CENTER")
	bar.label:SetWordWrap(false)
	f.floorBar = bar
	bar:Hide()

	-- Leyenda
	f.legend = T.Font(f, 10, C.muted)
	f.legend:SetPoint("TOPLEFT", box, "BOTTOMLEFT", 2, -4)
	f.legend:SetWordWrap(false)

	-- Indicaciones del tramo actual
	f.step = T.Font(f, 12, C.accent)
	f.step:SetPoint("TOPLEFT", box, "BOTTOMLEFT", 0, -22)
	f.step:SetWordWrap(false)

	f.directions = T.Font(f, 11, C.text)
	f.directions:SetPoint("TOPLEFT", f.step, "BOTTOMLEFT", 0, -4)
	f.directions:SetJustifyV("TOP")
	f.directions:SetSpacing(2)
	f.directions:SetMaxLines(5)

	-- Botones
	-- botones del kit de la suite (los mismos en la ventana y en la página)
	local Kit = TS.Kit
	local function route() return ns.state.route end
	local function btn(text, w, fn, kind) return Kit.Button(f, { text = text, width = w, height = 22, kind = kind, onClick = fn }) end
	local prev = btn(Tr("< Anterior"), 72, function() if route() then ns.Route:Step(route(), -1) end end)
	local nxt = btn(Tr("Siguiente >"), 76, function() if route() then ns.Route:Step(route(), 1) end end, "primary")
	local guide = btn(Tr("Guía"), 52, function() ns.UI:ShowGuide() end)
	local loot = btn(Tr("Botín"), 52, function() ns.Loot:Toggle() end)
	-- 1.1.1: reiniciar la mazmorra a mano (por si el juego no avisa del reinicio)
	f.reset = btn(Tr("Reiniciar"), 70, function() if route() then ns.Route:ResetRun(route()) end end)
	f.reset:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddLine(Tr("Reiniciar la mazmorra"), 1, 0.82, 0)
		GameTooltip:AddLine(Tr("Desmarca todos los jefes, vuelve a la entrada y la flecha cuenta lo que andas desde ahí. ")
			.. Tr("Se hace solo cuando el juego reinicia la instancia."), 1, 1, 1, true)
		GameTooltip:Show()
	end)
	f.reset:SetScript("OnLeave", function() GameTooltip:Hide() end)
	f.artToggle = btn(Tr("Fondo"), 52, function()
		ns.db.profile.mapArt = (ns.db.profile.mapArt == "minimap") and "auto" or "minimap"
		RouteMap:Refresh()
	end)
	f.artToggle:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddLine(Tr("Fondo del mapa"), 1, 0.82, 0)
		GameTooltip:AddLine(Tr("Cambia entre el mapa de la mazmorra del juego y el dibujo hecho con las texturas del minimapa (útil si el mapa sale vacío o verde)."), 1, 1, 1, true)
		GameTooltip:Show()
	end)
	f.artToggle:SetScript("OnLeave", function() GameTooltip:Hide() end)
	f.buttons = { prev, nxt, guide, loot, f.artToggle, f.reset }
	for _, b in ipairs(f.buttons) do b.windowW = b:GetWidth() end

	local acc = 0
	f:SetScript("OnUpdate", TS.GuardScript("DG", "mapa de ruta", function(_, dt)
		if pulse.t0 then UpdatePulse() end
		acc = acc + dt
		if acc < 0.2 then return end
		acc = 0
		UpdatePlayer()
	end))
	Layout(f)
	RouteMap.content = f
	return f
end

-- Pone el contenido dentro de parent ("window": su ventana suelta · "page": la página de la ventana única)
function RouteMap:Attach(parent, where)
	frame = frame or Create()
	if frame:GetParent() ~= parent then frame:SetParent(parent) end
	frame:ClearAllPoints()
	frame:SetAllPoints(parent)
	if where ~= place then
		place = where
		view.pinned = false
		Layout(frame)
	end
	if where == "page" and window and window:IsShown() then window:Hide() end
	frame:Show()
	self:Refresh()
end

local function Window()
	if window then return window end
	local f = ns.UIKit.CreatePanel("AllegroDGRouteMap", "routemap", W, H, Tr("MAPA DE RUTA"), { "RIGHT", UIParent, "RIGHT", -420, 40 })
	window = f
	-- Tamaño grande / normal
	local big = CreateFrame("Button", nil, f)
	big:SetSize(18, 18)
	big:SetPoint("TOPRIGHT", -28, -4)
	big:SetFrameLevel(f:GetFrameLevel() + 10)
	big.text = T.Font(big, 13, C.muted)
	big.text:SetPoint("CENTER")
	big.text:SetText("+")
	big:SetScript("OnClick", function()
		ns.db.profile.routeMapBig = not ns.db.profile.routeMapBig
		ApplyScale(f)
	end)
	big:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_LEFT")
		GameTooltip:AddLine(Tr("Mapa grande / normal"), 1, 0.82, 0)
		GameTooltip:Show()
	end)
	big:SetScript("OnLeave", function() GameTooltip:Hide() end)
	-- HookScript: la ventana única ya vigila su OnShow (SetScript borraría ese aviso)
	f:HookScript("OnShow", function(self)
		if self:IsShown() and not (frame and frame:GetParent() == self) then RouteMap:Attach(self, "window") end
	end)
	f:HookScript("OnHide", function() RouteMap.autoOpened = nil end)
	ApplyScale(f)
	return f
end

local function UpdateWings(f, route)
	for _, b in ipairs(f.wingButtons) do b:Hide() end
	if not route or #route.wings < 2 then return end
	local n = #route.wings
	local w = math.floor((ROW_W - (n - 1) * 2) / n)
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
		local label = wing.name or (Tr("Ala ") .. i)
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

local function ShowEmpty(f, route)
	f.empty:Show()
	if route.wing and route.wing.journalID then
		f.empty:SetText(Tr("Esta mazmorra usa los datos del Diario: abre el mapa (M) para ver la ruta numerada."))
	else
		f.empty:SetText(Tr("Sin ruta calculada para esta mazmorra.\nLos jefes se marcan solos al morir y la entrada se guarda la primera vez que entras."))
	end
end

function RouteMap:Refresh()
	local f = frame
	if not f or not f:IsVisible() then return end
	local st = ns.state
	local route, d = st.route, st.dungeon
	proj = nil
	CW, CH = MAP_W * view.zoom, MAP_H * view.zoom
	canvas:SetSize(CW, CH)
	FixLevels()
	f.floorMode = false
	f.floorBar:Hide()
	f.artToggle:Hide()
	f.north:Show()
	if not d or not route then
		ClearDrawing()
		f.name:SetText(Tr("Ninguna mazmorra seleccionada"))
		f.info:SetText(Tr("Elige una en la lista de mazmorras."))
		f.empty:SetText(Tr("Aquí verás el mapa de la mazmorra con el camino y los jefes en orden."))
		f.empty:Show()
		f.step:SetText("")
		f.directions:SetText("")
		f.legend:SetText("")
		UpdateWings(f, nil)
		view.focus = nil
		PlaceView()
		return
	end
	f.name:SetText(d.name .. (route.wing and route.wing.name and #route.wings > 1 and (" · " .. route.wing.name) or ""))
	local info = {}
	if d.minLevel then table.insert(info, (Tr("Nivel %d-%d")):format(d.minLevel, d.maxLevel or d.minLevel)) end
	if route.geoWing and route.geoWing.total then
		table.insert(info, Tr("Recorrido ") .. Nav.FormatDist(route.geoWing.total))
	end
	local bosses = 0
	for _, s in ipairs(route.steps) do if s.kind == "boss" and not s.rare and not s.optional then bosses = bosses + 1 end end
	table.insert(info, bosses .. Tr(" jefes"))
	local dist, e = Nav:DistanceToEntrance(d)
	if not st.inInstance and dist then
		table.insert(info, (Tr("Entrada a %s%s")):format(e and e.approx and "~" or "", Nav.FormatDist(dist)))
	end
	UpdateWings(f, route)

	local md = route.map
	local legend = Tr("|cffe8b521━|r tramo actual   |cff4d8cf2━|r por hacer   |cff59bf66━|r hecho   E entrada")
	if md and md.floors and #md.floors > 0 then
		-- Plantas reales
		f.floorMode = true
		f.empty:Hide()
		view.room = ns:IsInsideSelected() and FindRoom(md) or nil
		view.floor = ChooseFloor(route, md)
		local source = DrawFloor(route, md, view.floor)
		local rotated = FloorInfo(view.floor) and FloorInfo(view.floor).f
		f.north:SetShown(not rotated)
		f.artToggle:Show()
		if #md.floors > 1 then
			f.floorBar:Show()
			f.floorBar.label:SetFormattedText(Tr("Planta %d/%d: %s%s"), FloorIndex(md, view.floor), #md.floors,
				FloorName(view.floor), view.pinned and Tr(" |cff999999(elegida)|r") or "")
		end
		if view.room then table.insert(info, Tr("Estás en: |cffffd100") .. ns.Route.Loc(view.room.n, view.room.es) .. "|r") end
		if not source then table.insert(info, Tr("|cff999999sin fondo|r")) end
		legend = Tr("|cffe8b521━|r tramo actual  |cff4d8cf2━|r por hacer  |cff59bf66━|r hecho  |cff33bfd9^ v|r escaleras  i notas")
	else
		local drawn = Draw(route)
		f.empty:SetShown(not drawn)
		if not drawn then ShowEmpty(f, route) end
	end
	f.info:SetText(table.concat(info, " · "))
	f.legend:SetText(legend)
	PlaceView()

	local step = CurrentLegStep(route)
	local cur = ns.Route:GetCurrent(route)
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
		local title = cur and cur.title or ""
		if cur and cur.kind == "boss" and cur.bossIndex then title = cur.bossIndex .. ". " .. title end
		if cur and cur.mapStop and md and cur.mapStop.fl ~= view.floor then
			title = title .. Tr("  |cff999999(en ") .. FloorName(cur.mapStop.fl) .. ")|r"
		end
		f.step:SetText(title)
		f.directions:SetText(cur and ((cur.note or cur.tactic) and ns.Route.StepNote(cur) or cur.text) or "")
	end
	UpdatePlayer()
end

-- Con la ventana única encendida, el mapa va en su página Mazmorras; si no, en su ventana suelta
function RouteMap:Show()
	local page = TS.DungeonsPage
	if page and TS.Shell and TS.Shell:Enabled() and TS.Shell:IsNative("DUNGEONS") then page.ShowTab("map") end
	if TS.Shell and TS.Shell:Route("DUNGEONS") then return end
	self:OpenWindow()
end

function RouteMap:OpenWindow()
	local w = Window()
	w:Show()
	self:Attach(w, "window")
end

function RouteMap:Toggle()
	if TS.Shell and TS.Shell:Route("DUNGEONS", true) then return end
	self:ToggleWindow()
end

-- Siempre en su ventana suelta (la mini guía, y al entrar en una mazmorra), con o sin ventana única
function RouteMap:ToggleWindow()
	if window and window:IsShown() and frame and frame:GetParent() == window then
		window:Hide()
	else
		self:OpenWindow()
	end
end

-- Al entrar en una mazmorra: ventana suelta; al salir se cierra si se abrió sola
function RouteMap:OpenOnEnter()
	local open = window and window:IsShown() and frame and frame:GetParent() == window
	self:OpenWindow()
	self.autoOpened = not open
end

function RouteMap:CloseAutoOpened()
	if self.autoOpened and window and window:IsShown() then window:Hide() end
	self.autoOpened = nil
end

-- ¿Se ve el mapa (en su ventana o en la página)?
function RouteMap:IsShown() return frame ~= nil and frame:IsVisible() end

-- Al cambiar de paso o de mazmorra se vuelve a la planta que toca
for _, msg in ipairs({ "ROUTE_CHANGED", "STEP_CHANGED", "DUNGEON_SELECTED" }) do
	ns:On(msg, function()
		view.pinned = false
		view.follow = true
		RouteMap:Refresh()
	end)
end
for _, msg in ipairs({ "INSTANCE_STATE", "SETTINGS_CHANGED" }) do
	ns:On(msg, function() RouteMap:Refresh() end)
end
-- Al entrar en otra sala se enseña su planta
ns:On("SUBZONE_CHANGED", function()
	if not (frame and frame:IsVisible()) then return end
	local route = ns.state.route
	local room = route and route.map and ns:IsInsideSelected() and FindRoom(route.map)
	if room and room ~= view.room then view.pinned = false end
	RouteMap:Refresh()
end)
