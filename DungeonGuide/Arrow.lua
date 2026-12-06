-- DungeonGuide - Flecha de navegación
--
--  * FUERA de la mazmorra: flecha real que gira según hacia dónde miras y
--    apunta a la entrada de la mazmorra elegida (Data/Geo.lua, la guardada al
--    entrar o la aproximada), con la distancia. También sirve para volver
--    corriendo como fantasma tras morir.
--  * DENTRO, con ruta calculada (Data/Geo.lua):
--      - si el juego da tu posición, la flecha SIGUE EL CAMINO: apunta a un
--        punto unos metros por delante en la ruta y cuenta lo que falta;
--      - si no (Blizzard la oculta en instancias), es una BRÚJULA DEL MAPA con
--        el rumbo hacia el jefe (norte arriba) y los metros de camino.
--  * DENTRO, con datos del Diario (Retail): brújula del mapa entre pasos.

local _, TS = ...; local ns = TS.DG
local Try = ns.Try

local Arrow = {}
ns.Arrow = Arrow

local MEDIA = TS.MEDIA
local TWO_PI = math.pi * 2
local CARDINALS = { "N", "NE", "E", "SE", "S", "SO", "O", "NO" }

local frame
local target -- { mode = "entrance"|"compass", ... }

---------------------------------------------------------------------------
-- Frame
---------------------------------------------------------------------------
local function SavePosition(f)
	local point, _, relPoint, x, y = f:GetPoint()
	ns.db.frames.arrow = { point, relPoint, x, y }
end

local function CreateArrowFrame()
	local f = CreateFrame("Button", "TempoSuiteDGArrowFrame", UIParent)
	f:SetSize(72, 72)
	f:SetFrameStrata("MEDIUM")
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	f:RegisterForClicks("RightButtonUp")
	f:SetScript("OnDragStart", function(self) if not ns.db.profile.locked then self:StartMoving() end end)
	f:SetScript("OnDragStop", function(self) self:StopMovingOrSizing(); SavePosition(self) end)

	local pos = ns.db.frames.arrow
	if pos then
		f:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4])
	else
		f:SetPoint("TOP", UIParent, "TOP", 0, -140)
	end

	f.arrow = f:CreateTexture(nil, "ARTWORK")
	f.arrow:SetTexture(MEDIA .. "dg_arrow")
	f.arrow:SetSize(56, 56)
	f.arrow:SetPoint("CENTER")

	f.icon = f:CreateTexture(nil, "OVERLAY")
	f.icon:SetSize(36, 36)
	f.icon:SetPoint("CENTER")
	f.icon:Hide()

	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	f.title:SetPoint("TOP", f, "BOTTOM", 0, -2)
	f.title:SetWidth(260)

	f.sub = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	f.sub:SetPoint("TOP", f.title, "BOTTOM", 0, -2)
	f.sub:SetWidth(260)

	f:SetScript("OnClick", function(_, button)
		if button == "RightButton" then
			ns.db.profile.showArrow = false
			ns:Print("Flecha oculta. Vuelve a mostrarla con /dg flecha")
			Arrow:Refresh()
		end
	end)
	f:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
		GameTooltip:AddLine("Dungeon Guide")
		if target and (target.mode == "compass" or target.mode == "path") then
			if target.mode == "path" and target.step and target.step.leg then
				GameTooltip:AddLine("Ruta hasta " .. (target.step.title or "?"), 1, 1, 1, true)
				for i, d in ipairs(ns.Nav:Directions(target.step.leg)) do
					if i > 8 then GameTooltip:AddLine("…", 0.7, 0.7, 0.7) break end
					GameTooltip:AddLine(("%d. %s"):format(i, d.text), 0.85, 0.85, 0.85)
				end
			end
			GameTooltip:AddLine("Dentro de la mazmorra el juego oculta tu posición: la flecha sale de la sala en la que estás (el juego sí dice su nombre) hacia el jefe o la escalera que toca. Entre salas sin nombre usa la última. Si el juego tampoco da hacia dónde miras, es una brújula con el norte arriba.", 0.7, 0.7, 0.7, true)
		elseif target and target.mode == "entrance" and target.entrance and target.entrance.approx then
			GameTooltip:AddLine("Entrada aproximada (datos de la comunidad). Al entrar por la puerta se guardará la exacta.", 1, 1, 1, true)
		else
			GameTooltip:AddLine("Apunta a la entrada de la mazmorra elegida.", 1, 1, 1, true)
		end
		GameTooltip:AddLine("Arrastrar: mover · Clic derecho: ocultar", 0.6, 0.8, 1)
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
	local f = GetPlayerFacing and ns.Clean(Try(GetPlayerFacing))
	return type(f) == "number" and f or nil
end

local function ComputeEntrance(t)
	local e = t.entrance
	local pn, pw, _, pmap = Nav:PlayerWorld()
	if not pn then return nil, "Posición no disponible" end
	if e.c and pmap ~= e.c then
		local where = Nav.CONTINENTS[e.c]
		return nil, where and ("La entrada está en " .. where) or "La entrada está en otro continente"
	end
	local dN, dW = e.x - pn, e.y - pw
	local dist = math.sqrt(dN * dN + dW * dW)
	local facing = Facing()
	if not facing then return dist, nil end
	return dist, (Nav.Bearing(dN, dW) - facing) % TWO_PI
end

local function Cardinal(dx, dy)
	-- Ángulo horario desde el norte del mapa (y del mapa crece hacia abajo)
	local cw = math.atan2(dx, -dy) % TWO_PI
	return CARDINALS[(math.floor(cw / TWO_PI * 8 + 0.5) % 8) + 1]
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
-- Dentro, sin posición del juego: desde la sala en la que estás
-- El juego dice el nombre de la sala y Data/Maps.lua sabe dónde está cada una:
-- la flecha sale del centro de tu sala hacia el siguiente jefe o, si está en
-- otra planta, hacia la escalera que lleva a ella. Gira con tu orientación si
-- el juego la da; si no, es una brújula con el norte arriba.
---------------------------------------------------------------------------
local roomState = { md = nil, room = nil, fresh = false } -- última sala conocida de la mazmorra
local HERE_YARDS = 30 -- jefe dentro de la sala y a menos de esto de su centro: "está en esta sala"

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
function Arrow:RoomGuidance(route)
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
	if g.inside and g.dist <= HERE_YARDS then g.here = true end
	return g
end

-- Pinta la flecha desde la sala; false si no hay sala conocida (entonces sigue la brújula de siempre)
local function DrawRoomGuidance(f, route)
	local g = Arrow:RoomGuidance(route)
	if not g then return false end
	f.title:SetText(g.step.title or g.step.bossName or "")
	local from = g.fresh and ("desde " .. g.roomName) or ("desde la última sala: " .. g.roomName)
	if g.here then
		f.arrow:Hide()
		f.icon:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
		f.icon:Show()
		f.sub:SetText("|cffff5050¡El jefe está en esta sala!|r")
		return true
	end
	if not g.bearing then
		f.arrow:Hide()
		f.icon:SetTexture("Interface\\Icons\\Ability_Rogue_Sprint")
		f.icon:Show()
		f.sub:SetFormattedText("El jefe está en otra planta: |cffffd100%s|r", Nav.FloorName(g.otherFloor))
		return true
	end
	local facing = Facing()
	local rot = facing and (g.bearing - facing) % TWO_PI or g.bearing
	f.arrow:Show()
	f.arrow:SetRotation(rot)
	if facing then f.arrow:SetVertexColor(ColorFor(rot)) else f.arrow:SetVertexColor(1, 0.82, 0) end
	local dir = Nav.DirName(g.bearing)
	if g.link then
		f.sub:SetFormattedText("Escalera hacia |cffffd100%s|r: ~%s al %s · %s", Nav.FloorName(g.link.to),
			Nav.FormatDist(g.dist), dir, from)
	elseif g.inside then
		f.sub:SetFormattedText("En esta zona (%s): ~%s al %s del centro%s", g.roomName, Nav.FormatDist(g.dist), dir,
			facing and "" or " (norte arriba)")
	else
		f.sub:SetFormattedText("~%s al %s · %s%s", Nav.FormatDist(g.dist), dir, from, facing and "" or " (norte arriba)")
	end
	return true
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
		return { mode = "compass", step = step, prev = ns.Route:GetPreviousWithPos(route) }
	end

	if not st.inInstance then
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

	if t.mode == "entrance" then
		local ok, dist, rot = pcall(ComputeEntrance, t)
		f.title:SetText(t.dungeon.name)
		if not ok or not dist then
			f.arrow:SetVertexColor(0.6, 0.6, 0.6)
			f.arrow:SetRotation(0)
			f.sub:SetText(ok and rot or "Posición no disponible")
			return
		end
		local e = t.entrance
		if dist < (e.approx and 40 or 12) then
			f.arrow:Hide()
			f.icon:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
			f.icon:Show()
			f.sub:SetText(e.approx and "|cff00ff00Estás en la zona de la entrada: busca el portal|r"
				or "|cff00ff00¡Has llegado a la entrada!|r")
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

	elseif t.mode == "path" then
		local step = t.step
		local leg = step.leg
		f.title:SetText(step.title or step.bossName or "")
		local pn, pw, pz, pmap = Nav:PlayerWorld()
		if pn and (not t.map or pmap == t.map) then
			-- El juego da la posición: seguir el camino
			local tn, tw, remaining, off = Nav:Follow(leg, pn, pw, pz, 15)
			local last = leg[#leg]
			local toBoss = math.sqrt((last[1] - pn) ^ 2 + (last[2] - pw) ^ 2)
			if toBoss < 10 then
				f.arrow:Hide()
				f.icon:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
				f.icon:Show()
				f.sub:SetText("|cffff5050¡Jefe a la vista!|r")
				return
			end
			local facing = Facing()
			local rot = Nav.Bearing(tn - pn, tw - pw) - (facing or 0)
			f.arrow:SetRotation(rot % TWO_PI)
			if facing then f.arrow:SetVertexColor(ColorFor(rot % TWO_PI)) else f.arrow:SetVertexColor(1, 0.82, 0) end
			if off > 25 then
				f.sub:SetFormattedText("|cffff9933Vuelve al camino (%s)|r · faltan %s", Nav.FormatDist(off), Nav.FormatDist(remaining))
			else
				f.sub:SetFormattedText("Faltan %s de camino", Nav.FormatDist(remaining))
			end
			return
		end
		-- Sin posición (bloqueada en instancias): desde tu sala si el juego la nombra
		if DrawRoomGuidance(f, ns.state.route) then return end
		-- si no, brújula del mapa con el norte arriba
		local first, last = leg[1], leg[#leg]
		local dN, dW = last[1] - first[1], last[2] - first[2]
		if dN * dN + dW * dW < 25 then
			f.arrow:Hide()
			f.icon:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
			f.icon:Show()
			f.sub:SetText("Muy cerca del paso anterior")
			return
		end
		local bearing = Nav.Bearing(dN, dW)
		f.arrow:SetRotation(bearing)
		f.arrow:SetVertexColor(1, 0.82, 0)
		f.sub:SetFormattedText("Rumbo |cffffd100%s|r (norte arriba) · %s de camino", Nav.DirShort(bearing), Nav.FormatDist(step.legLen))

	elseif t.mode == "compass" then
		if DrawRoomGuidance(f, ns.state.route) then return end
		local step, prev = t.step, t.prev
		f.title:SetText(step.title or "")
		if not step.x then
			f.arrow:Hide()
			f.icon:SetTexture("Interface\\Icons\\INV_Misc_Map_01")
			f.icon:Show()
			f.sub:SetText("Sin posición en el mapa para este paso")
			return
		end
		if prev and prev.uiMapID and step.uiMapID and prev.uiMapID ~= step.uiMapID then
			f.arrow:Hide()
			f.icon:SetTexture("Interface\\Icons\\Ability_Rogue_Sprint")
			f.icon:Show()
			local info = Try(C_Map.GetMapInfo, step.uiMapID)
			f.sub:SetFormattedText("Cambia de planta: |cffffd100%s|r", info and info.name or "?")
			return
		end
		if prev and prev.x then
			local dx, dy = step.x - prev.x, step.y - prev.y
			if dx * dx + dy * dy < 0.0001 then
				f.arrow:Hide()
				f.icon:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
				f.icon:Show()
				f.sub:SetText("Muy cerca del paso anterior")
				return
			end
			f.arrow:SetRotation(math.atan2(-dx, -dy))
			f.arrow:SetVertexColor(1, 0.82, 0)
			f.sub:SetFormattedText("Rumbo en el mapa: |cffffd100%s|r", Cardinal(dx, dy))
		else
			f.arrow:Hide()
			f.icon:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
			f.icon:Show()
			f.sub:SetText("Mira el mapa (M): ruta numerada")
		end

	elseif t.mode == "unknown" then
		f.arrow:Hide()
		f.icon:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark")
		f.icon:Show()
		f.title:SetText(t.dungeon.name)
		f.sub:SetText(t.dungeon.zone and ("Entrada: " .. t.dungeon.zone) or "Entrada no encontrada en el mapa")
	end
end

---------------------------------------------------------------------------
-- Waypoint nativo de Blizzard (flecha de seguimiento del propio juego)
---------------------------------------------------------------------------
function Arrow:SetNativeWaypoint()
	local st = ns.state
	if not st.dungeon then ns:Print("Elige antes una mazmorra (/dg lista).") return end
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
	if not uiMapID then ns:Print("No hay coordenadas para poner un waypoint en este mapa (acércate a la zona de la entrada).") return end
	if not (C_Map.CanSetUserWaypointOnMap and C_Map.SetUserWaypoint and UiMapPoint and C_Map.CanSetUserWaypointOnMap(uiMapID)) then
		ns:Print("El juego no permite waypoints en este mapa.")
		return
	end
	C_Map.SetUserWaypoint(UiMapPoint.CreateFromCoordinates(uiMapID, x, y))
	if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
		C_SuperTrack.SetSuperTrackedUserWaypoint(true)
	end
	ns:Print("Waypoint colocado en %.1f, %.1f.", x * 100, y * 100)
end

---------------------------------------------------------------------------
for _, msg in ipairs({ "ROUTE_CHANGED", "STEP_CHANGED", "INSTANCE_STATE", "SETTINGS_CHANGED", "DUNGEON_SELECTED", "SUBZONE_CHANGED" }) do
	ns:On(msg, function() Arrow:Refresh() end)
end
