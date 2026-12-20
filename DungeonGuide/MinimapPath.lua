-- DungeonGuide - Caminata en el minimapa
--
-- Dibuja en el minimapa del juego el camino que marca la flecha, allí donde el
-- juego da tu posición:
--  * FUERA de la mazmorra: la línea hasta la entrada elegida y su marca (en el
--    borde del minimapa si queda más lejos de lo que se ve).
--  * DENTRO, si el juego da la posición: lo que queda del tramo hasta el jefe,
--    con sus curvas.
-- Dentro de las mazmorras el juego normalmente oculta tu posición: en WoW Forever la
-- calcula el localizador (Locator.lua) y el tramo se dibuja igual; sin ella no se
-- dibuja nada y el camino se sigue con la flecha (por salas) y con el mapa de ruta.

local _, TS = ...; local ns = TS.DG
local Try = ns.Try

local MP = {}
ns.MinimapPath = MP

local Nav = ns.Nav
local C = TS.Theme and TS.Theme.C
local MEDIA = TS.MEDIA
local WHITE = "Interface\\Buttons\\WHITE8X8"
local MAX_POINTS = 120 -- piezas como mucho por dibujo (el resto del tramo queda fuera del minimapa)

local layer, pin
local lines = {}
local nLines = 0
local last = {} -- último dibujo

---------------------------------------------------------------------------
-- Geometría del minimapa
---------------------------------------------------------------------------
local OUTDOOR = { [0] = 466 + 2 / 3, 400, 333 + 1 / 3, 266 + 2 / 3, 200, 133 + 1 / 3 }
local INDOOR = { [0] = 300, 240, 180, 120, 80, 50 }

-- Yardas desde el centro hasta el borde del minimapa
local function ViewRadius(mm)
	if C_Minimap and C_Minimap.GetViewRadius then
		local r = Try(C_Minimap.GetViewRadius)
		r = tonumber(ns.Clean(r))
		if r and r > 0 then return r end
	end
	local zoom = mm.GetZoom and Try(mm.GetZoom, mm) or 0
	local indoors = IsIndoors and Try(IsIndoors)
	local t = indoors and INDOOR or OUTDOOR
	return (t[zoom] or t[0]) / 2
end

local function IsRound()
	local shape = GetMinimapShape and Try(GetMinimapShape) or "ROUND"
	return shape == "ROUND"
end

-- Recorta el segmento A-B al círculo de radio R (o al cuadrado si el minimapa es cuadrado)
local function Clip(ax, ay, bx, by, R, round)
	local dx, dy = bx - ax, by - ay
	local t0, t1 = 0, 1
	if round then
		local A = dx * dx + dy * dy
		if A < 1e-6 then return nil end
		local B = 2 * (ax * dx + ay * dy)
		local Cc = ax * ax + ay * ay - R * R
		local disc = B * B - 4 * A * Cc
		if disc <= 0 then return nil end
		local sq = math.sqrt(disc)
		t0 = math.max(0, (-B - sq) / (2 * A))
		t1 = math.min(1, (-B + sq) / (2 * A))
	else
		local p = { -dx, dx, -dy, dy }
		local q = { ax + R, R - ax, ay + R, R - ay }
		for i = 1, 4 do
			if p[i] == 0 then
				if q[i] < 0 then return nil end
			else
				local t = q[i] / p[i]
				if p[i] < 0 then t0 = math.max(t0, t) else t1 = math.min(t1, t) end
			end
		end
	end
	if t0 >= t1 then return nil end
	return ax + dx * t0, ay + dy * t0, ax + dx * t1, ay + dy * t1
end

---------------------------------------------------------------------------
-- Piezas
---------------------------------------------------------------------------
local function Setup(mm)
	if layer then return end
	layer = CreateFrame("Frame", "AllegroDGMinimapPath", mm)
	layer:SetAllPoints(mm)
	layer:SetFrameLevel((mm:GetFrameLevel() or 1) + 4)
	pin = layer:CreateTexture(nil, "OVERLAY")
	pin:SetTexture(MEDIA .. "dg_circle")
	pin:SetSize(10, 10)
	pin:Hide()
end

local function Line(x1, y1, x2, y2)
	if not layer.CreateLine then return end
	nLines = nLines + 1
	local l = lines[nLines]
	if not l then
		l = layer:CreateLine(nil, "ARTWORK")
		l:SetTexture(WHITE)
		lines[nLines] = l
	end
	local c = C and C.accent or { 1, 0.82, 0, 1 }
	l:SetVertexColor(c[1], c[2], c[3], 0.9)
	l:SetThickness(3)
	l:SetStartPoint("CENTER", layer, x1, y1)
	l:SetEndPoint("CENTER", layer, x2, y2)
	l:Show()
end

local function HideAll()
	for i = 1, #lines do lines[i]:Hide() end
	nLines = 0
	if pin then pin:Hide() end
end

---------------------------------------------------------------------------
-- Qué se dibuja: puntos del mundo { norte, oeste } desde ti hasta el objetivo
---------------------------------------------------------------------------
function MP:Points()
	local st = ns.state
	if not (ns.db and ns.db.profile.minimapPath and st.dungeon) then return nil end
	local pn, pw, pz, pmap = Nav:PlayerWorld()
	if not pn then return nil end
	local route = st.route
	if ns:IsInsideSelected() then
		local t = ns.Arrow.ComputeTarget and ns.Arrow:ComputeTarget()
		local leg = t and t.mode == "path" and t.step and t.step.leg
		if not leg or (t.map and pmap ~= t.map) then return nil end
		local _, _, _, _, bi, qx, qy, qz = Nav:Follow(leg, pn, pw, pz, 15)
		if not bi then return nil end
		return Nav.AheadPoints(leg, pn, pw, pz, bi, qx, qy, qz), "boss"
	end
	if st.inInstance then return nil end
	local e = Nav:BestEntrance(st.dungeon, route and route.wingIndex)
	if not e or (e.c and pmap ~= e.c) then return nil end
	return { { pn, pw }, { e.x, e.y } }, "entrance"
end

function MP:Draw()
	local mm = _G.Minimap
	if not mm then return end
	local pts = self:Points()
	if not pts or not mm:IsVisible() then HideAll() last.n = nil return end
	Setup(mm)
	local half = (mm:GetWidth() or 0) / 2
	if half <= 0 then HideAll() return end
	local scale = half / ViewRadius(mm)
	local round = IsRound()
	local rotate = GetCVar and Try(GetCVar, "rotateMinimap") == "1"
	local facing = 0
	if rotate then
		-- minimapa que gira: sin saber hacia dónde miras (dentro de las mazmorras) el dibujo saldría torcido
		facing = tonumber(ns.Clean(GetPlayerFacing and Try(GetPlayerFacing)))
		if not facing then HideAll() last.n = nil return end
	end
	-- si no ha cambiado nada (quieto, mismo giro y zoom, mismo objetivo) no se redibuja
	local p1, pz = pts[1], pts[#pts]
	if last.n == #pts and math.abs(last.pn - p1[1]) < 0.05 and math.abs(last.pw - p1[2]) < 0.05 and last.tn == pz[1] and last.tw == pz[2]
		and math.abs(last.facing - facing) < 1e-3 and math.abs(last.scale - scale) < 1e-4 and last.round == round then
		return
	end
	last.n, last.pn, last.pw, last.tn, last.tw, last.facing, last.scale, last.round = #pts, p1[1], p1[2], pz[1], pz[2], facing, scale, round
	HideAll()
	local cosF, sinF = math.cos(facing), math.sin(facing)
	local pn, pw = pts[1][1], pts[1][2]
	-- mundo -> píxeles desde el centro (x al este, y arriba), girado con el minimapa si gira
	local function px(p)
		local ux, uy = -(p[2] - pw) * scale, (p[1] - pn) * scale
		if rotate then return ux * cosF + uy * sinF, -ux * sinF + uy * cosF end
		return ux, uy
	end
	local R = half - 2
	local ax, ay = px(pts[1])
	local tx, ty
	for i = 2, math.min(#pts, MAX_POINTS) do
		local bx, by = px(pts[i])
		local x1, y1, x2, y2 = Clip(ax, ay, bx, by, R, round)
		if x1 then Line(x1, y1, x2, y2) end
		ax, ay = bx, by
		tx, ty = bx, by
	end
	-- marca del objetivo (en el borde si queda fuera)
	if tx then
		local d = math.sqrt(tx * tx + ty * ty)
		if round and d > R then tx, ty = tx / d * R, ty / d * R
		elseif not round then tx, ty = math.max(-R, math.min(R, tx)), math.max(-R, math.min(R, ty)) end
		local c = C and C.accent or { 1, 0.82, 0, 1 }
		pin:SetVertexColor(c[1], c[2], c[3], 1)
		pin:ClearAllPoints()
		pin:SetPoint("CENTER", layer, "CENTER", tx, ty)
		pin:Show()
	end
end

function MP:LineCount() return nLines end
function MP:GetPin() return pin end

---------------------------------------------------------------------------
-- Ritmo: 10 veces por segundo mientras haya algo que dibujar
---------------------------------------------------------------------------
local ticker
-- (si falla varias veces seguidas se para y queda en /allegro errores)
local Tick = TS.GuardScript and TS.GuardScript("DG", "camino en el minimapa", function() MP:Draw() end)
	or function() pcall(MP.Draw, MP) end

function MP:Refresh()
	local want = ns.db and ns.db.profile.minimapPath and ns.state.dungeon ~= nil
	if want and not ticker and C_Timer and C_Timer.NewTicker then
		ticker = C_Timer.NewTicker(0.1, Tick)
	elseif not want and ticker then
		ticker:Cancel()
		ticker = nil
	end
	Tick()
end

for _, msg in ipairs({ "ROUTE_CHANGED", "STEP_CHANGED", "INSTANCE_STATE", "SETTINGS_CHANGED", "DUNGEON_SELECTED" }) do
	ns:On(msg, function() MP:Refresh() end)
end
