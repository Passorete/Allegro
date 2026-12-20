-- DungeonGuide - Flecha de navegación
--
--  * La flecha grande sale SOLO DENTRO de la mazmorra elegida (y del todo con
--    instancia de grupo o banda según GetInstanceInfo, que el juego sí da
--    aunque oculte la posición). Fuera, solo si se activa "arrowOutside".
--  * FUERA (con arrowOutside): flecha real que gira según hacia dónde miras y
--    apunta a la entrada de la mazmorra elegida (Data/Geo.lua, la guardada al
--    entrar o la aproximada), con la distancia. También sirve para volver
--    corriendo como fantasma tras morir.
--  * DENTRO, con ruta calculada (Data/Geo.lua):
--      - si el juego da tu posición, la flecha SIGUE EL CAMINO: apunta a un
--        punto unos metros por delante en la ruta y cuenta lo que falta;
--      - si no (Blizzard la oculta en instancias), es una BRÚJULA DEL MAPA con
--        el rumbo hacia el jefe (norte arriba) y los metros de camino.
--  * DENTRO, sin tramo calculado pero con mapa de plantas (las mazmorras nuevas de
--    Forever, 1.1.1): hacia el siguiente jefe del mapa, desde tu sala si el juego la
--    nombra; si no, por el recorrido dibujado desde el último jefe hecho (o desde la
--    entrada), y si el jefe queda fuera del recorrido, en línea recta o hacia la escalera.
--    Ningún addon puede saber tu posición dentro (Blizzard la oculta desde 7.1; en
--    Forever tampoco hay mapas de mazmorra con tu flecha): la flecha se apoya en la
--    sala, los jefes muertos y el recorrido.
--  * DENTRO, con datos del Diario (Retail): brújula del mapa entre pasos.
--  * 5.2: flecha grande con panel: paso, distancia y tiempo a pie, la indicación
--    que toca ("Ahora: 40 m hacia el norte", "Luego: …") y lo que llevas del tramo.
--    Sin posición, el rumbo sigue el recorrido dibujado del mapa desde tu sala
--    (o desde el último jefe), no la línea recta hasta el jefe.

local _, TS = ...; local ns = TS.DG
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local Try = ns.Try

local Arrow = {}
ns.Arrow = Arrow

local MEDIA = TS.MEDIA
local TWO_PI = math.pi * 2
local CARDINALS = { "N", "NE", "E", "SE", "S", "SO", "O", "NO" }
local CARDINALS_EN = { "N", "NE", "E", "SE", "S", "SW", "W", "NW" } -- 2.0.0

local frame
local target -- { mode = "entrance"|"compass", ... }

---------------------------------------------------------------------------
-- Frame
---------------------------------------------------------------------------
local function SavePosition(f)
	local point, _, relPoint, x, y = f:GetPoint()
	ns.db.frames.arrow = { point, relPoint, x, y }
end

local T = TS.Theme
local C = T and T.C
local ARROW, PANEL_W = 80, 236
local SCALE_MIN, SCALE_MAX = 0.6, 1.6

local function CreateArrowFrame()
	local f = CreateFrame("Button", "AllegroDGArrowFrame", UIParent)
	f:SetSize(PANEL_W + 40, ARROW + 6 + 2 + 88 + 18) -- flecha, panel y línea de contexto (todo se arrastra)
	f:SetFrameStrata("MEDIUM")
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	f:RegisterForClicks("RightButtonUp")
	f:SetScript("OnDragStart", function(self) if not ns.db.profile.locked then self:StartMoving() end end)
	f:SetScript("OnDragStop", function(self) self:StopMovingOrSizing(); SavePosition(self) end)
	f:SetScale(math.max(SCALE_MIN, math.min(SCALE_MAX, tonumber(ns.db.profile.arrowScale) or 1)))

	local pos = ns.db.frames.arrow
	if pos then
		f:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4])
	else
		f:SetPoint("TOP", UIParent, "TOP", 0, -140)
	end

	-- disco oscuro detrás de la flecha (se lee sobre cualquier fondo)
	f.disc = f:CreateTexture(nil, "BACKGROUND")
	f.disc:SetTexture(MEDIA .. "dg_circle")
	f.disc:SetVertexColor(0, 0, 0, 0.45)
	f.disc:SetSize(ARROW + 6, ARROW + 6)
	f.disc:SetPoint("TOP", 0, 0)

	f.arrow = f:CreateTexture(nil, "ARTWORK")
	f.arrow:SetTexture(MEDIA .. "dg_arrow")
	f.arrow:SetSize(ARROW - 8, ARROW - 8)
	f.arrow:SetPoint("CENTER", f.disc, "CENTER")

	f.icon = f:CreateTexture(nil, "OVERLAY")
	f.icon:SetSize(40, 40)
	f.icon:SetPoint("CENTER", f.disc, "CENTER")
	f.icon:Hide()

	-- "N" arriba del disco cuando la flecha es una brújula con el norte arriba (sin orientación del juego)
	f.north = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	f.north:SetPoint("TOP", f.disc, "TOP", 0, -1)
	f.north:SetText("N")
	f.north:Hide()

	-- panel con el paso, la distancia, el tiempo, la indicación y lo que llevas del tramo
	local panel = T and T.Card(f) or CreateFrame("Frame", nil, f)
	panel:SetPoint("TOP", f.disc, "BOTTOM", 0, -2)
	panel:SetSize(PANEL_W, 88)
	panel:SetAlpha(0.95)
	f.panel = panel
	local function Font(size, color, flags)
		if T then return T.Font(panel, size, color, flags) end
		return TS.Theme.Fit(panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"))
	end

	f.title = Font(13, C and C.accent, "OUTLINE")
	f.title:SetPoint("TOPLEFT", 8, -7)
	f.title:SetPoint("TOPRIGHT", -8, -7)
	f.title:SetJustifyH("CENTER")
	f.title:SetWordWrap(false)

	-- 1.1.1: dentro de las mazmorras la flecha está en pruebas (el juego no da tu posición a los addons)
	f.beta = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	f.beta:SetPoint("BOTTOMLEFT", f.disc, "BOTTOMRIGHT", 4, 2)
	f.beta:SetText("|cffff9933BETA|r")
	f.beta:SetScale(0.8)
	f.beta:Hide()

	f.dist = Font(20, C and C.text, "OUTLINE")
	f.dist:SetPoint("TOP", f.title, "BOTTOM", -24, -3)
	f.dist:SetJustifyH("RIGHT")

	f.eta = Font(11, C and C.muted)
	f.eta:SetPoint("LEFT", f.dist, "RIGHT", 6, -2)

	f.instr = Font(11, C and C.text)
	f.instr:SetPoint("TOPLEFT", 8, -52)
	f.instr:SetPoint("TOPRIGHT", -8, -52)
	f.instr:SetJustifyH("CENTER")
	f.instr:SetWordWrap(false)

	f.nextInstr = Font(10, C and C.muted)
	f.nextInstr:SetPoint("TOPLEFT", f.instr, "BOTTOMLEFT", 0, -1)
	f.nextInstr:SetPoint("TOPRIGHT", f.instr, "BOTTOMRIGHT", 0, -1)
	f.nextInstr:SetJustifyH("CENTER")
	f.nextInstr:SetWordWrap(false)

	-- texto de contexto (rumbo, sala desde la que se calcula, avisos)
	f.sub = Font(10, C and C.info)
	f.sub:SetPoint("TOP", panel, "BOTTOM", 0, -3)
	f.sub:SetWidth(PANEL_W + 40)
	f.sub:SetJustifyH("CENTER")

	if T then
		f.bar = T.Bar(panel, 3)
		f.bar:SetPoint("BOTTOMLEFT", 1, 1)
		f.bar:SetWidthFixed(PANEL_W - 2)
	end

	f:EnableMouseWheel(true)
	f:SetScript("OnMouseWheel", function(self, delta)
		if not IsShiftKeyDown or not IsShiftKeyDown() then return end
		local sc = math.max(SCALE_MIN, math.min(SCALE_MAX, (self:GetScale() or 1) + (delta > 0 and 0.1 or -0.1)))
		ns.db.profile.arrowScale = sc
		self:SetScale(sc)
	end)

	f:SetScript("OnClick", function(_, button)
		if button == "RightButton" then
			ns.db.profile.showArrow = false
			ns:Print(Tr("Flecha oculta. Vuelve a mostrarla con /dg arrow"))
			Arrow:Refresh()
		end
	end)
	f:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
		GameTooltip:AddLine("Dungeon Guide")
		if target and (target.mode == "compass" or target.mode == "path" or target.mode == "map") then
			if target.mode == "path" and target.step and target.step.leg then
				GameTooltip:AddLine(Tr("Ruta hasta ") .. (target.step.title or "?"), 1, 1, 1, true)
				for i, d in ipairs(ns.Nav:Directions(target.step.leg)) do
					if i > 8 then GameTooltip:AddLine("…", 0.7, 0.7, 0.7) break end
					GameTooltip:AddLine(("%d. %s"):format(i, d.text), 0.85, 0.85, 0.85)
				end
			end
			GameTooltip:AddLine(Tr("BETA: la flecha dentro de las mazmorras está en pruebas."), 1, 0.6, 0.2, true)
			GameTooltip:AddLine(Tr("Dentro de la mazmorra el juego no da ni tu posición ni hacia dónde miras: la flecha sigue el recorrido del mapa desde tu sala (si el juego la nombra), desde el último jefe o desde la entrada, y avanza por él según lo que andas. Es una brújula con el norte arriba (la N del disco). Si te sales del camino, se desajusta hasta el siguiente jefe o sala; el botón Reiniciar del mapa de ruta la pone de cero."), 0.7, 0.7, 0.7, true)
		elseif target and target.mode == "entrance" and target.entrance and target.entrance.approx then
			GameTooltip:AddLine(Tr("Entrada aproximada (datos de la comunidad). Al entrar por la puerta se guardará la exacta."), 1, 1, 1, true)
		else
			GameTooltip:AddLine(Tr("Apunta a la entrada de la mazmorra elegida."), 1, 1, 1, true)
		end
		GameTooltip:AddLine(Tr("Arrastrar: mover · Mayús + rueda: tamaño · Clic derecho: ocultar"), 0.6, 0.8, 1)
		GameTooltip:Show()
	end)
	f:SetScript("OnLeave", function() GameTooltip:Hide() end)

	local elapsed = 0
	f:SetScript("OnUpdate", TS.GuardScript("DG", "flecha", function(self, dt)
		elapsed = elapsed + dt
		if elapsed < 0.05 then return end
		elapsed = 0
		Arrow:Update()
	end))
	f:Hide()
	return f
end

---------------------------------------------------------------------------
-- Cálculos
---------------------------------------------------------------------------
local Nav = ns.Nav

-- Coordenadas del mundo: el 1er valor crece hacia el norte y el 2º hacia el
-- oeste. GetPlayerFacing(): 0 = norte, crece en sentido antihorario.
local function Facing()
	-- 1.1.2: dentro el juego no dice hacia dónde miras; 2.0.0: la cámara (localizador) o hacia donde vas
	return Nav:Facing()
end

local function ComputeEntrance(t)
	local e = t.entrance
	local pn, pw, _, pmap = Nav:PlayerWorld()
	if not pn then return nil, Tr("Posición no disponible") end
	if e.c and pmap ~= e.c then
		local where = Nav.CONTINENTS[e.c] and Tr(Nav.CONTINENTS[e.c])
		return nil, where and (Tr("La entrada está en ") .. where) or Tr("La entrada está en otro continente")
	end
	local dN, dW = e.x - pn, e.y - pw
	local dist = math.sqrt(dN * dN + dW * dW)
	local bearing = Nav.Bearing(dN, dW)
	local facing = Facing()
	if not facing then return dist, nil, bearing end
	return dist, (bearing - facing) % TWO_PI, bearing
end

local function Cardinal(dx, dy)
	-- Ángulo horario desde el norte del mapa (y del mapa crece hacia abajo)
	local cw = math.atan2(dx, -dy) % TWO_PI
	return (TS.lang == "en" and CARDINALS_EN or CARDINALS)[(math.floor(cw / TWO_PI * 8 + 0.5) % 8) + 1]
end

local function ColorFor(rot)
	-- verde si vas de frente, amarillo de lado, rojo de espaldas
	local off = math.abs(((rot + math.pi) % TWO_PI) - math.pi) / math.pi
	if off < 0.5 then
		return off * 2, 1, 0
	end
	return 1, 1 - (off - 0.5) * 2, 0
end

---------------------------------------------------------------------------
-- Panel: distancia, tiempo a pie, indicación y avance del tramo
---------------------------------------------------------------------------
local BASE_RUN = 7 -- yardas por segundo corriendo a pie

-- Velocidad para el tiempo estimado: la de carrera actual (montura incluida) o la de correr a pie
local function RunSpeed()
	if not GetUnitSpeed then return BASE_RUN end
	local _, run = Try(GetUnitSpeed, "player")
	run = tonumber(ns.Clean(run))
	return (run and run >= BASE_RUN) and run or BASE_RUN
end

local function FormatEta(sec)
	if sec < 60 then return ("%d s"):format(math.max(1, math.floor(sec + 0.5))) end
	return ("%d min"):format(math.floor(sec / 60 + 0.5))
end

local function ClearPanel(f)
	if f.north then f.north:Hide() end
	f.dist:SetText("")
	f.eta:SetText("")
	f.instr:SetText("")
	f.nextInstr:SetText("")
	f.sub:SetText("")
	if f.bar then f.bar:SetValue(0) f.bar:Hide() end
end

-- yd = distancia (nil: sin distancia); approx = "~" delante
local function SetDistance(f, yd, approx)
	if not yd then f.dist:SetText("") f.eta:SetText("") return end
	f.dist:SetText((approx and "~" or "") .. Nav.FormatDist(yd))
	f.eta:SetText("≈ " .. FormatEta(yd / RunSpeed()))
end

-- Indicaciones: "Ahora: …" y "Luego: …" (dirs de Nav:Directions); extra = lo que va después del último
local function SetDirections(f, dirs, extra)
	local first, second = dirs and dirs[1], dirs and dirs[2]
	f.instr:SetText(first and (Tr("Ahora: |cffffffff") .. first.text .. "|r") or (extra and (Tr("Ahora: ") .. extra) or ""))
	if second then
		f.nextInstr:SetText(Tr("Luego: ") .. second.text)
	elseif first and extra then
		f.nextInstr:SetText(Tr("Luego: ") .. extra)
	else
		f.nextInstr:SetText("")
	end
end

local function SetProgress(f, v)
	if not f.bar then return end
	if not v then f.bar:Hide() return end
	f.bar:Show()
	f.bar:SetValue(math.max(0, math.min(1, v)), C and (v >= 0.999 and C.good or C.accent))
end

-- Avance del tramo del jefe que toca por el recorrido dibujado (0-1) o nil
local function LegProgress(route, step, t)
	local walked = Nav.RouteProgress(route)
	local tTo = step and step.mapStop and step.mapStop.t
	if not (t and tTo and tTo > walked) then return nil end
	return (t - walked) / (tTo - walked)
end

---------------------------------------------------------------------------
-- Dentro, sin posición del juego: desde la sala en la que estás
-- El juego dice el nombre de la sala y Data/Maps.lua sabe dónde está cada una:
-- la flecha sale del centro de tu sala hacia el siguiente jefe o, si está en
-- otra planta, hacia la escalera que lleva a ella. Gira con tu orientación si
-- el juego la da; si no, es una brújula con el norte arriba.
---------------------------------------------------------------------------
local roomState = { md = nil, room = nil, fresh = false } -- última sala conocida de la mazmorra
local HERE_YARDS = 30 -- jefe dentro de la sala y a menos de esto de su centro: "está en esta sala"
local WALK_MIN_PIECE = 15 -- indicaciones: los trozos más cortos del recorrido dibujado se suman al anterior
local WALK_AHEAD = 40 -- la flecha apunta a un punto del recorrido unos metros por delante
local WALK_MAX_OFF = 150 -- sala más lejos que esto del recorrido: rumbo directo (el camino no pasa por ahí)

local function UpdateRoom(route)
	local md = route and route.map
	if not md or not ns:IsInsideSelected() then
		roomState.md, roomState.room, roomState.fresh = nil, nil, false
		return
	end
	local room = Nav:FindRoom(md)
	if room then
		roomState.md, roomState.room, roomState.fresh = md, room, true
	elseif roomState.md == md then
		roomState.fresh = false -- pasillo sin nombre: se sigue usando la última sala
	else
		roomState.md, roomState.room, roomState.fresh = md, nil, false
	end
end
Arrow.UpdateRoom = UpdateRoom
function Arrow:CurrentRoom() return roomState.room, roomState.fresh end

-- Siguiente jefe con sitio en el mapa (el que toca o el siguiente sin hacer)
local WalkFromLastStop, DrawMapGuidance -- (más abajo)

local function NextMapBoss(route)
	for i = route.current, #route.steps do
		local s = route.steps[i]
		if s.kind == "boss" and not s.completed and s.mapStop then return s end
	end
end
Arrow.NextMapBoss = NextMapBoss

local function OnStopFloor(sp, fl)
	if sp.fl == fl then return true end
	for _, a in ipairs(sp.alt or {}) do if a == fl then return true end end
	return false
end

-- Rumbo y distancia desde tu sala; devuelve un resumen (también lo usa la mini guía) o nil
local ComputeRoomGuidance
local gCache = {}
function Arrow:RoomGuidance(route)
	-- la flecha lo pide 20 veces por segundo: solo se recalcula si cambia la sala, el jefe o lo hecho
	local md = route and route.map
	local step = md and NextMapBoss(route)
	local walked = md and Nav.RouteProgress(route)
	local c = gCache
	if c.valid and c.md == md and c.room == roomState.room and c.fresh == roomState.fresh and c.step == step
		and c.walked == walked and c.inside == ns:IsInsideSelected() and c.links == (md and md.links) then
		return c.g
	end
	local g = ComputeRoomGuidance(route)
	gCache = { valid = true, md = md, room = roomState.room, fresh = roomState.fresh, step = step, walked = walked,
		inside = ns:IsInsideSelected(), links = md and md.links, g = g }
	return g
end

ComputeRoomGuidance = function(route)
	local md = route and route.map
	if not md or not ns:IsInsideSelected() then return nil end
	local step = NextMapBoss(route)
	local room, fresh = roomState.room, roomState.fresh
	if not step or not room or roomState.md ~= md then return nil end
	local sp = step.mapStop
	local floors = Nav.RoomFloors(room)
	local fromFl
	for fl in pairs(floors) do
		if OnStopFloor(sp, fl) then fromFl = fl break end
	end
	local g = { step = step, room = room, fresh = fresh, roomName = ns.Route.Loc(room.n, room.es) }
	local tx, ty
	if fromFl then
		-- ¿dentro de la sala? (algunas "salas" del juego son media planta: entonces se da el rumbo igual)
		g.inside = Nav.InRoom(room, fromFl, sp.x, sp.y, 10)
		tx, ty = sp.x, sp.y
	else
		fromFl = Nav.RoomFloor(room)
		g.otherFloor = sp.fl
		local link = Nav.FloorLink(md, fromFl, sp.fl)
		if not link then return g end -- en otra planta, sin escalera conocida
		g.link = link
		tx, ty = link.x, link.y
	end
	local cu, cv = Nav.RoomCenter(room, fromFl)
	if not cu then return nil end
	local dN, dW = Nav.FloorDeltaToWorld(fromFl, tx - cu, ty - cv)
	if not dN then return nil end
	g.dist = math.sqrt(dN * dN + dW * dW)
	g.bearing = Nav.Bearing(dN, dW)
	if g.inside and g.dist <= HERE_YARDS then g.here = true return g end
	-- 5.2: con recorrido dibujado, el rumbo y los metros siguen el camino desde el centro de la sala
	local walked = Nav.RouteProgress(route)
	if sp.t and not g.link then
		local wk = Nav:WalkFrom(md, fromFl, cu, cv, walked, sp.t, WALK_AHEAD, true)
		if wk then wk.n0, wk.w0 = Nav.FloorToWorld(fromFl, cu, cv) end
		if wk and wk.off <= WALK_MAX_OFF and wk.bearing then
			g.walk, g.dist, g.bearing = wk, wk.dist, wk.bearing
			g.dirs = Nav:Directions(wk.pts, WALK_MIN_PIECE)
			g.progress = LegProgress(route, step, wk.t)
			if wk.nextFloor then
				g.link = Nav.FloorLink(md, fromFl, wk.nextFloor) or { to = wk.nextFloor }
				g.stairs = wk.toStairs
			end
		end
	end
	return g
end

---------------------------------------------------------------------------
-- 1.1.1: cuentapasos. Dentro el juego no da ni tu posición ni hacia dónde miras, pero sí tu
-- velocidad: lo que andas se va sumando y se avanza esa distancia por el recorrido dibujado, así
-- la flecha, los metros y las indicaciones cambian mientras caminas. Vuelve a cero al cambiar el
-- punto de partida (al matar un jefe, al entrar en una sala con nombre o con /dg reiniciar).
---------------------------------------------------------------------------
local odo = { key = nil, d = 0, last = nil }

local function Odometer(key)
	local now = GetTime and GetTime() or 0
	if odo.key ~= key then
		odo.key, odo.d, odo.last = key, 0, now
		return 0
	end
	local dt = now - (odo.last or now)
	odo.last = now
	if dt > 0 and dt < 1 and GetUnitSpeed then
		local speed = tonumber(ns.Clean((Try(GetUnitSpeed, "player"))))
		if speed and speed > 0 then odo.d = odo.d + speed * dt end
	end
	return odo.d
end
function Arrow:ResetOdometer() odo.key = nil end
function Arrow:Walked() return odo.d end

-- Punto a d yardas por los puntos de un camino (y el tramo en el que cae); total = largo del camino
local function PointAt(pts, d)
	local acc = 0
	for i = 1, #pts - 1 do
		local a, b = pts[i], pts[i + 1]
		local len = math.sqrt((b[1] - a[1]) ^ 2 + (b[2] - a[2]) ^ 2)
		if len > 0 and acc + len >= d then
			local k = (d - acc) / len
			return a[1] + (b[1] - a[1]) * k, a[2] + (b[2] - a[2]) * k, i, acc
		end
		acc = acc + len
	end
	local p = pts[#pts]
	return p[1], p[2], math.max(1, #pts - 1), acc
end

local function PathLength(pts)
	local acc = 0
	for i = 1, #pts - 1 do acc = acc + math.sqrt((pts[i + 1][1] - pts[i][1]) ^ 2 + (pts[i + 1][2] - pts[i][2]) ^ 2) end
	return acc
end

-- 1.1.2: el marcador del juego en el siguiente punto del recorrido (Nav.Beacon). El juego enseña en
-- pantalla hacia dónde queda de verdad; si deja leer la distancia, la flecha sabe por dónde vas del
-- camino (el punto menos esa distancia) y si te acercas o te alejas.
local BEACON_AHEAD, BEACON_NEAR = 30, 10
local function BeaconGuide(wk, d)
	if not (ns.db.profile.gameMarker ~= false and wk.n0 and ns:IsInsideSelected()) then return nil end
	-- 2.0.0: el localizador usa el mismo sistema del juego (lo que sigues); mientras trabaja, el marcador espera
	if ns.Locator and ns.Locator:Busy() then return nil end
	local pts, last = wk.pts, wk.toFloor or #wk.pts
	if not wk.L then
		wk.L = { 0 }
		for k = 2, #pts do
			wk.L[k] = wk.L[k - 1] + math.sqrt((pts[k][1] - pts[k - 1][1]) ^ 2 + (pts[k][2] - pts[k - 1][2]) ^ 2)
		end
	end
	local L, total = wk.L, wk.L[last]
	local now = GetTime and GetTime() or 0
	local k = wk.bk
	local dist = k and Nav.Beacon:Distance()
	local fresh = dist and now - (Nav.Beacon.at or 0) > 0.3
	if dist then wk.readable, wk.lastDist = true, dist end
	local s = wk.s or d
	if fresh then
		-- por dónde vas: el punto del camino que queda a esa distancia del marcador (el más
		-- cercano a donde ibas, por si el camino pasa dos veces a la misma distancia)
		local bn, bw = pts[k][1], pts[k][2]
		local best, bestCost
		for x = 0, total, 2 do
			local pn, pw = PointAt(pts, x)
			local err = math.abs(math.sqrt((pn - bn) ^ 2 + (pw - bw) ^ 2) - dist)
			local cost = err + 0.05 * math.abs(x - s)
			if not bestCost or cost < bestCost then best, bestCost = x, cost end
		end
		s = best
		wk.s = s
		-- ¿avanzas o vuelves? (lo que ha cambiado tu sitio en el camino en el último segundo)
		wk.hist = wk.hist or {}
		table.insert(wk.hist, { now, s })
		while #wk.hist > 1 and now - wk.hist[1][1] > 1.5 do table.remove(wk.hist, 1) end
		local h0 = wk.hist[1]
		if now - h0[1] >= 0.6 then
			local change = s - h0[2]
			if change >= 1.5 then wk.trend = "ok" elseif change <= -1.5 then wk.trend = "wrong" end
		end
	end
	-- el marcador, en el punto que queda un poco por delante (se mueve solo cuando ya lo tienes cerca)
	if not k or (wk.readable and L[k] < s + BEACON_NEAR) or (not wk.readable and L[k] < s + BEACON_AHEAD - 10) then
		local nk = last
		for i = 2, last do if L[i] >= s + BEACON_AHEAD then nk = i break end end
		if nk ~= k then k, wk.hist = nk, nil end
	end
	if not Nav.Beacon:Place(wk.n0 + pts[k][1], wk.w0 + pts[k][2]) then return nil end
	wk.bk = k
	local res = { k = k }
	if wk.s and wk.readable then
		res.d = math.max(0, math.min(total, wk.s))
		res.dist = wk.lastDist
		res.trend = wk.trend
	end
	return res
end
Arrow.BeaconGuide = BeaconGuide

-- Pinta la flecha por un camino (de Nav:WalkFrom con full) desde from: lo andado avanza por él
local function DrawWalk(f, route, step, wk, from)
	local pts = wk.pts
	local total = PathLength(pts)
	local d = math.min(Odometer(wk), total)
	local beacon = BeaconGuide(wk, d)
	if beacon and beacon.d then
		-- la distancia del juego manda: el cuentapasos se corrige con ella
		d = beacon.d
		odo.d = d
	end
	local remaining = total - d
	if remaining <= 12 then
		f.arrow:Hide()
		f.icon:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
		f.icon:Show()
		f.sub:SetText(Tr("|cffff5050El jefe debería estar aquí|r · si no, pulsa Reiniciar en el mapa de ruta"))
		SetProgress(f, 1)
		return
	end
	local pn, pw, i = PointAt(pts, d)
	local an, aw = PointAt(pts, math.min(total, d + WALK_AHEAD))
	local bearing = (an - pn) ^ 2 + (aw - pw) ^ 2 > 0.25 and Nav.Bearing(an - pn, aw - pw) or wk.bearing or 0
	local facing = Facing()
	local rot = facing and (bearing - facing) % TWO_PI or bearing
	f.arrow:Show()
	f.arrow:SetRotation(rot)
	if facing then f.arrow:SetVertexColor(ColorFor(rot))
	elseif beacon and beacon.trend == "ok" then f.arrow:SetVertexColor(0.2, 1, 0.2)
	elseif beacon and beacon.trend == "wrong" then f.arrow:SetVertexColor(1, 0.2, 0.2)
	else f.arrow:SetVertexColor(1, 0.82, 0) end
	if f.north then f.north:SetShown(not facing) end
	SetDistance(f, remaining, not (beacon and beacon.d))
	SetProgress(f, total > 0 and d / total or nil)
	-- la escalera que viene, si hay
	local stair
	for _, st in ipairs(wk.stairs or {}) do
		if st.at > d then stair = st break end
	end
	local stairText = stair and (Tr("escalera a |cffffd100") .. Nav.FloorName(stair.to) .. "|r") or nil
	if stair and stair.at - d < 25 then
		SetDirections(f, nil, stairText)
	else
		local rest = { { pn, pw, 0 } }
		for k = i + 1, #pts do rest[#rest + 1] = pts[k] end
		SetDirections(f, Nav:Directions(rest, WALK_MIN_PIECE), stairText or Tr("llegas al jefe"))
	end
	if beacon and beacon.trend == "wrong" then
		f.sub:SetText(Tr("|cffff4040Te alejas del camino: date la vuelta|r · sigue el marcador del juego"))
	elseif beacon and beacon.d then
		f.sub:SetFormattedText(Tr("%sSigue el marcador del juego|r: a %s · Rumbo %s (norte arriba)"),
			beacon.trend == "ok" and "|cff40ff40" or "|cffffd100", Nav.FormatDist(beacon.dist), Nav.DirShort(bearing))
	elseif beacon then
		f.sub:SetFormattedText(Tr("Sigue el |cffffd100marcador del juego|r en pantalla · por lo que andas %s"), from)
	else
		f.sub:SetFormattedText(Tr("Rumbo |cffffd100%s|r%s · por lo que andas %s"), Nav.DirShort(bearing), facing and "" or Tr(" (norte arriba)"), from)
	end
end
Arrow.DrawWalk = DrawWalk

-- Pinta la flecha desde la sala; false si no hay sala conocida (entonces sigue la brújula de siempre)
local function DrawRoomGuidance(f, route)
	local g = Arrow:RoomGuidance(route)
	if not g then return false end
	f.title:SetText(g.step.title or g.step.bossName or "")
	local from = g.fresh and (Tr("desde ") .. g.roomName) or (Tr("desde la última sala: ") .. g.roomName)
	if g.here then
		f.arrow:Hide()
		f.icon:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
		f.icon:Show()
		f.sub:SetText(Tr("|cffff5050¡El jefe está en esta sala!|r"))
		return true
	end
	if not g.bearing then
		f.arrow:Hide()
		f.icon:SetTexture("Interface\\Icons\\Ability_Rogue_Sprint")
		f.icon:Show()
		f.sub:SetFormattedText(Tr("El jefe está en otra planta: |cffffd100%s|r"), Nav.FloorName(g.otherFloor))
		return true
	end
	if g.walk then
		DrawWalk(f, route, g.step, g.walk, from)
		return true
	end
	local facing = Facing()
	local rot = facing and (g.bearing - facing) % TWO_PI or g.bearing
	f.arrow:Show()
	f.arrow:SetRotation(rot)
	if facing then f.arrow:SetVertexColor(ColorFor(rot)) else f.arrow:SetVertexColor(1, 0.82, 0) end
	if f.north then f.north:SetShown(not facing) end
	local dir = Nav.DirName(g.bearing)
	SetDistance(f, g.dist, true)
	SetProgress(f, g.progress)
	local stairs = g.link and (Tr("escalera a |cffffd100") .. Nav.FloorName(g.link.to) .. "|r") or nil
	if g.dirs then
		SetDirections(f, g.dirs, stairs or Tr("llegas al jefe"))
	else
		SetDirections(f, nil, (Tr("%s hacia el %s")):format(Nav.FormatDist(g.link and g.stairs or g.dist), dir))
	end
	if g.link then
		f.sub:SetFormattedText(Tr("Escalera hacia |cffffd100%s|r: ~%s al %s · %s"), Nav.FloorName(g.link.to),
			Nav.FormatDist(g.stairs or g.dist), dir, from)
	elseif g.inside then
		f.sub:SetFormattedText(Tr("En esta zona (%s): ~%s al %s del centro%s"), g.roomName, Nav.FormatDist(g.dist), dir,
			facing and "" or Tr(" (norte arriba)"))
	else
		f.sub:SetFormattedText("%s%s%s", g.walk and Tr("Siguiendo el camino · ") or ("~" .. Nav.FormatDist(g.dist) .. Tr(" al ") .. dir .. " · "),
			from, facing and "" or Tr(" (norte arriba)"))
	end
	return true
end

-- Sin sala conocida: el camino desde el último jefe hecho (o desde el principio del recorrido)
local lastWalk = {}
WalkFromLastStop = function(route, step)
	local md = route and route.map
	local sp = step and step.mapStop
	if not (md and sp and sp.t) then return nil end
	local walked = Nav.RouteProgress(route)
	if lastWalk.md == md and lastWalk.sp == sp and lastWalk.walked == walked and lastWalk.current == route.current then return lastWalk.wk end
	local from
	for i = route.current - 1, 1, -1 do
		local s = route.steps[i]
		if s.mapStop and s.mapStop.t and s.mapStop.t <= sp.t and (s.completed or i < route.current) then from = s.mapStop break end
	end
	local w = Nav.MainWalk(md)
	if not w then return nil end
	local fl, u, v = w[1].fl, w[1].u, w[1].v
	if from then fl, u, v = from.fl, from.x, from.y end
	local wk = Nav:WalkFrom(md, fl, u, v, walked, sp.t, WALK_AHEAD, true)
	wk = wk and wk.bearing and wk or nil
	if wk then
		wk.dirs = Nav:Directions(wk.pts, WALK_MIN_PIECE)
		wk.n0, wk.w0 = Nav.FloorToWorld(fl, u, v)
	end
	lastWalk = { md = md, sp = sp, walked = walked, current = route.current, wk = wk }
	return wk
end
function Arrow:WalkFromLastStop(route)
	local step = route and route.map and NextMapBoss(route)
	return step and WalkFromLastStop(route, step) or nil
end

---------------------------------------------------------------------------
-- Dentro, sin posición y sin tramo calculado (las mazmorras nuevas de Forever):
-- desde tu sala si el juego la nombra; si no, por el recorrido dibujado desde el
-- último jefe hecho (o desde la entrada); y si el jefe no está en el recorrido,
-- en línea recta desde el último jefe de su planta o hacia la escalera que lleva a ella.
---------------------------------------------------------------------------
-- Último jefe hecho con sitio en el mapa (o nil si aún no has matado ninguno)
local function LastStop(route, sp)
	for i = route.current - 1, 1, -1 do
		local s = route.steps[i]
		if s.mapStop and s.mapStop ~= sp and (s.completed or i < route.current) then return s.mapStop end
	end
end

-- Desde dónde se calcula el rumbo: el último jefe hecho, o el principio del recorrido
local function StraightFrom(route, sp)
	local md = route.map
	local from = LastStop(route, sp)
	if from then return from.fl, from.x, from.y, true end
	local w = Nav.MainWalk(md)
	if w then return w[1].fl, w[1].u, w[1].v, false end
end

local function PointArrow(f, bearing)
	local facing = Facing()
	local rot = facing and (bearing - facing) % TWO_PI or bearing
	f.arrow:Show()
	f.arrow:SetRotation(rot)
	if facing then f.arrow:SetVertexColor(ColorFor(rot)) else f.arrow:SetVertexColor(1, 0.82, 0) end
	if f.north then f.north:SetShown(not facing) end
	return facing
end

---------------------------------------------------------------------------
-- 1.1.2: con tu posición del juego (UnitPosition o el mapa del juego, lo mismo que leen TomTom y
-- OpenMap): la flecha sigue el recorrido dibujado desde donde estás de verdad.
---------------------------------------------------------------------------
local LIVE_OFF = 25 -- más lejos que esto del recorrido: "vuelve al camino"
local function DrawLive(f, route, step)
	local md = route and route.map
	local sp = step and step.mapStop
	if not (md and sp) or not ns:IsInsideSelected() then return false end
	local me = Nav:PlayerFloor(md)
	if not me or me.old then return false end -- tu último sitio (en combate) no guía: lo andado sí
	f.title:SetText(step.title or step.bossName or "")
	local sameFloor = OnStopFloor(sp, me.fl)
	local straight, sN, sW
	if sameFloor then
		sN, sW = Nav.FloorDeltaToWorld(me.fl, sp.x - me.u, sp.y - me.v)
		if sN then straight = math.sqrt(sN * sN + sW * sW) end
	end
	if straight and straight <= 15 then
		f.arrow:Hide()
		f.icon:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
		f.icon:Show()
		f.sub:SetText(Tr("|cffff5050¡Jefe a la vista!|r"))
		SetProgress(f, 1)
		return true
	end
	local bearing, dist, dirs, extra, off, progress
	local wk = sp.t and Nav:WalkFrom(md, me.fl, me.u, me.v, Nav.RouteProgress(route), sp.t, WALK_AHEAD, true)
	if wk and wk.bearing and wk.off <= WALK_MAX_OFF then
		bearing, dist, off = wk.bearing, wk.dist, wk.off
		dirs = Nav:Directions(wk.pts, WALK_MIN_PIECE)
		progress = LegProgress(route, step, wk.t)
		local nextFl = wk.nextFloor or (wk.stairs and wk.stairs[1] and wk.stairs[1].to)
		extra = nextFl and (Tr("escalera a |cffffd100") .. Nav.FloorName(nextFl) .. "|r") or Tr("llegas al jefe")
	elseif straight then
		bearing, dist, extra = Nav.Bearing(sN, sW), straight, Tr("llegas al jefe")
	else
		local link = Nav.FloorLink(md, me.fl, sp.fl)
		if not link then return false end
		local dN, dW = Nav.FloorDeltaToWorld(me.fl, link.x - me.u, link.y - me.v)
		if not dN then return false end
		bearing, dist = Nav.Bearing(dN, dW), math.sqrt(dN * dN + dW * dW)
		extra = Tr("escalera a |cffffd100") .. Nav.FloorName(link.to) .. "|r"
	end
	local facing = PointArrow(f, bearing)
	SetDistance(f, dist)
	SetProgress(f, progress)
	if off and off > LIVE_OFF then
		local dN, dW = wk.pts[2] and wk.pts[2][1], wk.pts[2] and wk.pts[2][2]
		local back = dN and Nav.DirName(Nav.Bearing(dN, dW)) or Nav.DirName(bearing)
		SetDirections(f, nil, (Tr("vuelve al camino, %s al %s")):format(Nav.FormatDist(off), back))
		f.sub:SetFormattedText(Tr("|cffff9933Te has salido del camino (%s)|r · tu posición del juego"), Nav.FormatDist(off))
	else
		SetDirections(f, dirs, extra)
		f.sub:SetFormattedText(Tr("Rumbo |cffffd100%s|r%s · tu posición del juego"), Nav.DirShort(bearing),
			facing and "" or Tr(" (norte arriba)"))
	end
	return true
end
Arrow.DrawLive = DrawLive

DrawMapGuidance = function(f, route, step)
	if DrawLive(f, route, step) then return end
	if DrawRoomGuidance(f, route) then return end
	f.title:SetText(step.title or step.bossName or "")
	local sp = step.mapStop
	-- por el recorrido dibujado
	local wk = WalkFromLastStop(route, step)
	if wk then
		DrawWalk(f, route, step, wk, LastStop(route, sp) and Tr("desde el último jefe") or Tr("desde la entrada"))
		return
	end
	-- en línea recta (el jefe no está en la línea del recorrido)
	local fl, u, v, fromBoss = StraightFrom(route, sp)
	if fl then
		local tx, ty, link = sp.x, sp.y, nil
		if fl ~= sp.fl and not OnStopFloor(sp, fl) then
			link = Nav.FloorLink(route.map, fl, sp.fl)
			if link then tx, ty = link.x, link.y end
		end
		if fl == sp.fl or OnStopFloor(sp, fl) or link then
			local dN, dW = Nav.FloorDeltaToWorld(fl, tx - u, ty - v)
			if dN and dN * dN + dW * dW >= 25 then
				local bearing = Nav.Bearing(dN, dW)
				local dist = math.sqrt(dN * dN + dW * dW)
				local facing = PointArrow(f, bearing)
				SetDistance(f, dist, true)
				local where = link and (Tr("escalera a |cffffd100") .. Nav.FloorName(link.to) .. "|r") or Tr("llegas al jefe")
				SetDirections(f, nil, (Tr("%s hacia el %s, %s")):format(Nav.FormatDist(dist), Nav.DirName(bearing), where))
				f.sub:SetFormattedText(Tr("Rumbo |cffffd100%s|r%s · en línea recta %s"), Nav.DirShort(bearing),
					facing and "" or Tr(" (norte arriba)"), fromBoss and Tr("desde el último jefe") or Tr("desde la entrada"))
				return
			end
		end
	end
	f.arrow:Hide()
	f.icon:SetTexture("Interface\\Icons\\INV_Misc_Map_01")
	f.icon:Show()
	f.sub:SetFormattedText(Tr("Mira el mapa de ruta: el jefe está en |cffffd100%s|r"), Nav.FloorName(sp.fl))
end

---------------------------------------------------------------------------
-- Objetivo actual
---------------------------------------------------------------------------
function Arrow:ComputeTarget()
	local st = ns.state
	local route = st.route
	if not st.dungeon then return nil end

	if ns:IsInsideSelected() and route then
		local step = ns.Route:GetCurrent(route)
		if not step or step.kind == "end" then return nil end
		-- En la entrada se apunta ya al primer jefe con ruta
		if step.kind == "start" or (step.kind == "boss" and not step.leg and route.geo) then
			for i = route.current + 1, #route.steps do
				local s = route.steps[i]
				if s.leg and not s.completed then step = s break end
			end
		end
		if step.leg then
			return { mode = "path", step = step, map = route.geo and route.geo.map }
		end
		-- 1.1.1: sin tramo calculado (las mazmorras nuevas de Forever) pero con mapa de plantas: hacia
		-- el siguiente jefe del mapa, desde tu sala o por el recorrido dibujado desde el último jefe
		if route.map and step.kind ~= "waypoint" then
			local nb = NextMapBoss(route)
			if nb then return { mode = "map", step = nb } end
		end
		return { mode = "compass", step = step, prev = ns.Route:GetPreviousWithPos(route) }
	end

	-- Fuera de la mazmorra la flecha grande no sale (el minimapa ya lleva hasta la entrada),
	-- salvo que se pida en Opciones (arrowOutside).
	if not st.inInstance and ns.db.profile.arrowOutside then
		local e = Nav:BestEntrance(st.dungeon, route and route.wingIndex)
		if not e then
			return { mode = "unknown", dungeon = st.dungeon }
		end
		return { mode = "entrance", entrance = e, dungeon = st.dungeon }
	end
end

function Arrow:Refresh()
	if not ns.db then return end
	UpdateRoom(ns.state.route)
	frame = frame or CreateArrowFrame()
	target = ns.db.profile.showArrow and self:ComputeTarget() or nil
	-- fuera de la mazmorra (o sin flecha) tu marcador del juego vuelve a su sitio
	if not (target and ns:IsInsideSelected() and ns.db.profile.gameMarker ~= false) then Nav.Beacon:Release() end
	if target then
		frame:Show()
		self:Update()
	else
		frame:Hide()
	end
end

function Arrow:Update()
	local t = target
	if not t or not frame then return end
	local f = frame
	f.icon:Hide()
	f.arrow:Show()
	ClearPanel(f)
	if f.beta then f.beta:SetShown(t.mode ~= "entrance" and t.mode ~= "unknown") end

	if t.mode == "entrance" then
		local ok, dist, rot, bearing = pcall(ComputeEntrance, t)
		f.title:SetText(t.dungeon.name)
		if not ok or not dist then
			f.arrow:SetVertexColor(0.6, 0.6, 0.6)
			f.arrow:SetRotation(0)
			f.sub:SetText(ok and rot or Tr("Posición no disponible"))
			return
		end
		local e = t.entrance
		if dist < (e.approx and 40 or 12) then
			f.arrow:Hide()
			f.icon:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
			f.icon:Show()
			f.sub:SetText(e.approx and Tr("|cff00ff00Estás en la zona de la entrada: busca el portal|r")
				or Tr("|cff00ff00¡Has llegado a la entrada!|r"))
			return
		end
		if rot then
			f.arrow:SetRotation(rot)
			f.arrow:SetVertexColor(ColorFor(rot))
		else
			f.arrow:SetRotation(0)
			f.arrow:SetVertexColor(0.6, 0.6, 0.6)
		end
		f.sub:SetFormattedText("%s%s · %s", e.approx and "~" or "", Nav.FormatDist(dist),
			e.label and e.label ~= "" and (e.zoneName and (e.zoneName .. " · " .. e.label) or e.label) or (e.zoneName or ""))
		SetDistance(f, dist, e.approx)
		SetDirections(f, nil, (Tr("entrada al %s")):format(Nav.DirName(bearing)))
		f.nextInstr:SetText(rot and "" or Tr("Sin orientación del juego: el norte va arriba"))

	elseif t.mode == "path" then
		local step = t.step
		local leg = step.leg
		f.title:SetText(step.title or step.bossName or "")
		local pn, pw, pz, pmap = Nav:PlayerWorld()
		if pn and (not t.map or pmap == t.map) then
			-- El juego da la posición: seguir el camino
			local tn, tw, remaining, off, bi, qx, qy, qz = Nav:Follow(leg, pn, pw, pz, 15)
			local last = leg[#leg]
			local toBoss = math.sqrt((last[1] - pn) ^ 2 + (last[2] - pw) ^ 2)
			if toBoss < 10 then
				f.arrow:Hide()
				f.icon:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
				f.icon:Show()
				f.sub:SetText(Tr("|cffff5050¡Jefe a la vista!|r"))
				return
			end
			local facing = Facing()
			local rot = Nav.Bearing(tn - pn, tw - pw) - (facing or 0)
			f.arrow:SetRotation(rot % TWO_PI)
			if facing then f.arrow:SetVertexColor(ColorFor(rot % TWO_PI)) else f.arrow:SetVertexColor(1, 0.82, 0) end
			SetDistance(f, remaining + (off > 25 and off or 0))
			if step.legLen and step.legLen > 0 then SetProgress(f, 1 - remaining / step.legLen) end
			if off > 25 then
				f.sub:SetFormattedText(Tr("|cffff9933Vuelve al camino (%s)|r · faltan %s"), Nav.FormatDist(off), Nav.FormatDist(remaining))
				SetDirections(f, nil, (Tr("vuelve al camino, %s al %s")):format(Nav.FormatDist(off), Nav.DirName(Nav.Bearing(tn - pn, tw - pw))))
			else
				f.sub:SetFormattedText(Tr("Faltan %s de camino"), Nav.FormatDist(remaining))
				SetDirections(f, Nav:Directions(Nav.AheadPoints(leg, pn, pw, pz, bi, qx, qy, qz)), Tr("llegas al jefe"))
			end
			return
		end
		-- Posición en el mapa de ruta (UnitPosition de la instancia o el mapa del juego)
		local route = ns.state.route
		local nb = route and route.map and NextMapBoss(route)
		if nb and DrawLive(f, route, nb) then return end
		-- Sin posición (bloqueada en instancias): desde tu sala si el juego la nombra
		if DrawRoomGuidance(f, ns.state.route) then return end
		-- si no, brújula del mapa con el norte arriba
		local first, last = leg[1], leg[#leg]
		local dN, dW = last[1] - first[1], last[2] - first[2]
		if dN * dN + dW * dW < 25 then
			f.arrow:Hide()
			f.icon:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
			f.icon:Show()
			f.sub:SetText(Tr("Muy cerca del paso anterior"))
			return
		end
		local bearing = Nav.Bearing(dN, dW)
		-- con recorrido dibujado: desde el último jefe (o la entrada) por el camino
		local wk = WalkFromLastStop(ns.state.route, step)
		if wk then
			DrawWalk(f, ns.state.route, step, wk, Tr("desde el último jefe"))
			return
		else
			SetDistance(f, step.legLen, true)
		end
		f.arrow:SetRotation(bearing)
		f.arrow:SetVertexColor(1, 0.82, 0)
		f.sub:SetFormattedText(Tr("Rumbo |cffffd100%s|r (norte arriba) · %s de camino%s"), Nav.DirShort(bearing),
			Nav.FormatDist(wk and wk.dist or step.legLen), wk and Tr(" · desde el último jefe") or "")

	elseif t.mode == "map" then
		DrawMapGuidance(f, ns.state.route, t.step)

	elseif t.mode == "compass" then
		if DrawRoomGuidance(f, ns.state.route) then return end
		local step, prev = t.step, t.prev
		f.title:SetText(step.title or "")
		if not step.x then
			f.arrow:Hide()
			f.icon:SetTexture("Interface\\Icons\\INV_Misc_Map_01")
			f.icon:Show()
			f.sub:SetText(Tr("Sin posición en el mapa para este paso"))
			return
		end
		if prev and prev.uiMapID and step.uiMapID and prev.uiMapID ~= step.uiMapID then
			f.arrow:Hide()
			f.icon:SetTexture("Interface\\Icons\\Ability_Rogue_Sprint")
			f.icon:Show()
			local info = Try(C_Map.GetMapInfo, step.uiMapID)
			f.sub:SetFormattedText(Tr("Cambia de planta: |cffffd100%s|r"), info and info.name or "?")
			return
		end
		if prev and prev.x then
			local dx, dy = step.x - prev.x, step.y - prev.y
			if dx * dx + dy * dy < 0.0001 then
				f.arrow:Hide()
				f.icon:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
				f.icon:Show()
				f.sub:SetText(Tr("Muy cerca del paso anterior"))
				return
			end
			f.arrow:SetRotation(math.atan2(-dx, -dy))
			f.arrow:SetVertexColor(1, 0.82, 0)
			f.sub:SetFormattedText(Tr("Rumbo en el mapa: |cffffd100%s|r"), Cardinal(dx, dy))
		else
			f.arrow:Hide()
			f.icon:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
			f.icon:Show()
			f.sub:SetText(Tr("Mira el mapa (M): ruta numerada"))
		end

	elseif t.mode == "unknown" then
		f.arrow:Hide()
		f.icon:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark")
		f.icon:Show()
		f.title:SetText(t.dungeon.name)
		f.sub:SetText(t.dungeon.zone and (Tr("Entrada: ") .. t.dungeon.zone) or Tr("Entrada no encontrada en el mapa"))
	end
end

---------------------------------------------------------------------------
-- Waypoint nativo de Blizzard (flecha de seguimiento del propio juego)
---------------------------------------------------------------------------
function Arrow:SetNativeWaypoint()
	local st = ns.state
	if not st.dungeon then ns:Print(Tr("Elige antes una mazmorra (/dg list).")) return end
	local uiMapID, x, y
	if ns:IsInsideSelected() and st.route then
		local step = ns.Route:GetCurrent(st.route)
		if step and step.x then uiMapID, x, y = step.uiMapID, step.x, step.y end
	else
		local e = Nav:BestEntrance(st.dungeon, st.route and st.route.wingIndex)
		if e and e.uiMapID then
			uiMapID, x, y = e.uiMapID, e.mx, e.my
		elseif e then
			-- Entrada en coordenadas del mundo: pasarla al mapa de la zona en la que está
			local zone = Try(C_Map.GetBestMapForUnit, "player")
			if zone then
				local mx, my = Nav:WorldToMap(zone, e.c, e.x, e.y)
				if mx then uiMapID, x, y = zone, mx, my end
			end
		end
	end
	if not uiMapID then ns:Print(Tr("No hay coordenadas para poner un waypoint en este mapa (acércate a la zona de la entrada).")) return end
	if not (C_Map.CanSetUserWaypointOnMap and C_Map.SetUserWaypoint and UiMapPoint and C_Map.CanSetUserWaypointOnMap(uiMapID)) then
		ns:Print(Tr("El juego no permite waypoints en este mapa."))
		return
	end
	C_Map.SetUserWaypoint(UiMapPoint.CreateFromCoordinates(uiMapID, x, y))
	if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
		C_SuperTrack.SetSuperTrackedUserWaypoint(true)
	end
	ns:Print(Tr("Waypoint colocado en %.1f, %.1f."), x * 100, y * 100)
end

---------------------------------------------------------------------------
for _, msg in ipairs({ "ROUTE_CHANGED", "STEP_CHANGED", "INSTANCE_STATE", "SETTINGS_CHANGED", "DUNGEON_SELECTED", "SUBZONE_CHANGED" }) do
	ns:On(msg, function() Arrow:Refresh() end)
end
