-- DungeonGuide - Flecha de navegación
--
-- Dos modos:
--  * FUERA de la mazmorra: flecha real que gira según hacia dónde miras y
--    apunta a la entrada de la mazmorra elegida, con la distancia en yardas.
--    (También sirve para volver corriendo como fantasma tras morir.)
--  * DENTRO de la mazmorra: Blizzard bloquea la posición y la orientación del
--    jugador en instancias, así que la flecha se convierte en una BRÚJULA DEL
--    MAPA: indica el rumbo (norte = arriba del mapa) desde el paso anterior
--    hasta el siguiente objetivo, y te avisa si tienes que cambiar de planta.

local ADDON, TS = ...; local ns = TS.DG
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
		if target and target.mode == "compass" then
			GameTooltip:AddLine("Brújula del mapa: el rumbo es respecto al mapa (norte arriba).", 1, 1, 1, true)
			GameTooltip:AddLine("Dentro de las mazmorras el juego no permite a los addons conocer tu posición.", 0.7, 0.7, 0.7, true)
		else
			GameTooltip:AddLine("Apunta a la entrada de la mazmorra elegida.", 1, 1, 1, true)
		end
		GameTooltip:AddLine("Arrastrar: mover · Clic derecho: ocultar", 0.6, 0.8, 1)
		GameTooltip:Show()
	end)
	f:SetScript("OnLeave", function() GameTooltip:Hide() end)

	local elapsed = 0
	f:SetScript("OnUpdate", function(self, dt)
		elapsed = elapsed + dt
		if elapsed < 0.05 then return end
		elapsed = 0
		Arrow:Update()
	end)
	f:Hide()
	return f
end

---------------------------------------------------------------------------
-- Cálculos
---------------------------------------------------------------------------
local function WorldPos(uiMapID, x, y)
	if not (C_Map.GetWorldPosFromMapPos and CreateVector2D) then return end
	local instanceID, pos = C_Map.GetWorldPosFromMapPos(uiMapID, CreateVector2D(x, y))
	if pos then
		local wx, wy = pos:GetXY()
		return instanceID, wx, wy
	end
end

-- Coordenadas del mundo: el 1er valor crece hacia el norte y el 2º hacia el
-- oeste. GetPlayerFacing(): 0 = norte, crece en sentido antihorario.
local function ComputeEntrance(t)
	local px, py, _, pInstance = UnitPosition("player")
	if not px then return nil, "Posición no disponible" end
	if t.instanceID and pInstance ~= t.instanceID then
		return nil, "La entrada está en otro continente"
	end
	local dN, dW = t.wx - px, t.wy - py
	local dist = math.sqrt(dN * dN + dW * dW)
	local bearing = math.atan2(dW, dN)
	local facing = GetPlayerFacing()
	if not facing then return dist, nil end
	return dist, (bearing - facing) % TWO_PI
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
-- Objetivo actual
---------------------------------------------------------------------------
function Arrow:ComputeTarget()
	local st = ns.state
	local route = st.route
	if not st.dungeon then return nil end

	if ns:IsInsideSelected() and route then
		local step = ns.Route:GetCurrent(route)
		if not step or step.kind == "end" then return nil end
		local t = { mode = "compass", step = step }
		local prev = ns.Route:GetPreviousWithPos(route)
		t.prev = prev
		return t
	end

	if not st.inInstance then
		local e = ns.Journal:GetEntrance(st.dungeon)
		if not e then
			return { mode = "unknown", dungeon = st.dungeon }
		end
		local instanceID, wx, wy = WorldPos(e.uiMapID, e.x, e.y)
		if not wx then return { mode = "unknown", dungeon = st.dungeon } end
		return { mode = "entrance", entrance = e, instanceID = instanceID, wx = wx, wy = wy, dungeon = st.dungeon }
	end
end

function Arrow:Refresh()
	if not ns.db then return end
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
		if dist < 12 then
			f.arrow:Hide()
			f.icon:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
			f.icon:Show()
			f.sub:SetText("|cff00ff00¡Has llegado a la entrada!|r")
			return
		end
		if rot then
			f.arrow:SetRotation(rot)
			f.arrow:SetVertexColor(ColorFor(rot))
		else
			f.arrow:SetRotation(0)
			f.arrow:SetVertexColor(0.6, 0.6, 0.6)
		end
		f.sub:SetFormattedText("%d yardas · %s", dist, t.entrance.zoneName or "")

	elseif t.mode == "compass" then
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
		local e = ns.Journal:GetEntrance(st.dungeon)
		if e then uiMapID, x, y = e.uiMapID, e.x, e.y end
	end
	if not uiMapID then ns:Print("No hay coordenadas para poner un waypoint.") return end
	if not (C_Map.CanSetUserWaypointOnMap and C_Map.CanSetUserWaypointOnMap(uiMapID)) then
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
for _, msg in ipairs({ "ROUTE_CHANGED", "STEP_CHANGED", "INSTANCE_STATE", "SETTINGS_CHANGED", "DUNGEON_SELECTED" }) do
	ns:On(msg, function() Arrow:Refresh() end)
end
