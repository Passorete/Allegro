-- DungeonGuide - Mini guía
--
-- Ventanita para llevar dentro de la mazmorra sin tapar la pantalla: el jefe
-- que toca con su número, cuántos llevas, el tiempo, un consejo, el peligro que
-- viene y, con plantas (Forever/Classic), la sala en la que estás y hacia dónde
-- queda el jefe. Se abre sola al entrar (opción) y con /dg mini.
--   Arrastrar: mover · Ratón encima: todo el paso y su botín · Clic derecho: ocultar

local _, TS = ...; local ns = TS.DG
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local T = TS.Theme
local C = T.C

local Mini = {}
ns.MiniGuide = Mini

local W, H = 272, 114 -- alto: la indicación de abajo cabe en dos líneas
local ICON_DANGER = "|TInterface\\DialogFrame\\UI-Dialog-Icon-AlertNew:12|t "

local frame

local function SavePosition(f)
	local point, _, relPoint, x, y = f:GetPoint()
	ns.db.frames.mini = { point, relPoint, x, y }
end

local function SmallButton(parent, text, w, onClick)
	local b = ns.UIKit.Button(parent, text, w, onClick)
	b:SetHeight(18)
	return b
end

local function Create()
	local f = T.Card(UIParent)
	f:SetSize(W, H)
	f:SetFrameStrata("MEDIUM")
	f:SetClampedToScreen(true)
	f:SetMovable(true)
	f:EnableMouse(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", function(self) if not ns.db.profile.locked then self:StartMoving() end end)
	f:SetScript("OnDragStop", function(self) self:StopMovingOrSizing() SavePosition(self) end)
	local pos = ns.db.frames.mini
	if pos then
		f:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4])
	else
		f:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -230, -220)
	end

	f.badge = T.Font(f, 13, C.accent, "OUTLINE")
	f.badge:SetPoint("TOPLEFT", 8, -9)

	f.progress = T.Font(f, 10, C.muted)
	f.progress:SetPoint("TOPRIGHT", -8, -10)
	f.progress:SetJustifyH("RIGHT")

	f.boss = T.Font(f, 13, C.text)
	f.boss:SetPoint("LEFT", f.badge, "RIGHT", 4, 0)
	f.boss:SetPoint("RIGHT", f.progress, "LEFT", -6, 0)
	f.boss:SetWordWrap(false)

	f.note = T.Font(f, 11, C.text)
	f.note:SetPoint("TOPLEFT", 8, -28)
	f.note:SetPoint("RIGHT", -8, 0)
	f.note:SetJustifyV("TOP")
	if f.note.SetMaxLines then f.note:SetMaxLines(2) end
	f.note:SetHeight(28)

	f.extra = T.Font(f, 10, C.info)
	f.extra:SetPoint("TOPLEFT", f.note, "BOTTOMLEFT", 0, -2)
	f.extra:SetPoint("RIGHT", -8, 0)
	f.extra:SetWordWrap(false)
	T.Fit(f.extra, 9, { lines = 2 })

	local function route() return ns.state.route end
	f.prev = SmallButton(f, "<", 26, function() if route() then ns.Route:Step(route(), -1) end end)
	f.prev:SetPoint("BOTTOMLEFT", 6, 6)
	f.next = SmallButton(f, ">", 26, function() if route() then ns.Route:Step(route(), 1) end end)
	f.next:SetPoint("LEFT", f.prev, "RIGHT", 2, 0)
	f.map = SmallButton(f, Tr("Mapa"), 52, function() ns.RouteMap:ToggleWindow() end)
	f.map:SetPoint("LEFT", f.next, "RIGHT", 6, 0)
	f.guide = SmallButton(f, Tr("Guía"), 52, function() ns.UI:ToggleGuide() end)
	f.guide:SetPoint("LEFT", f.map, "RIGHT", 2, 0)
	f.say = SmallButton(f, Tr("Decir"), 52, function() if route() then ns.Route:AnnounceToParty(route()) end end)
	f.say:SetPoint("LEFT", f.guide, "RIGHT", 2, 0)

	f:SetScript("OnEnter", function(self)
		local r = route()
		local cur = r and ns.Route:GetCurrent(r)
		if cur then
			ns.UI:ShowStepTooltip(self, cur)
			GameTooltip:AddLine(" ")
			GameTooltip:AddLine(Tr("Arrastrar: mover · Clic derecho: ocultar (/dg mini)"), 0.6, 0.8, 1)
			GameTooltip:Show()
		end
	end)
	f:SetScript("OnLeave", function() GameTooltip:Hide() end)
	f:SetScript("OnMouseUp", function(_, button)
		if button == "RightButton" then
			Mini:Hide()
			ns:Print(Tr("Mini guía oculta. Vuelve a abrirla con |cffffd100/dg mini|r."))
		end
	end)

	local acc = 0
	f:SetScript("OnUpdate", TS.GuardScript("DG", "mini guía", function(_, dt)
		acc = acc + dt
		if acc < 1 then return end
		acc = 0
		Mini:RefreshProgress()
	end))
	f:Hide()
	return f
end

-- Jefes hechos / total (sin raros ni opcionales) y el tiempo
function Mini:RefreshProgress()
	local f, route = frame, ns.state.route
	if not (f and route) then return end
	local done, total = 0, 0
	for _, s in ipairs(route.steps) do
		if s.kind == "boss" and not s.rare and not s.optional then
			total = total + 1
			if s.completed then done = done + 1 end
		end
	end
	local fmt = ns.Route.FormatTime
	local t
	if route.finished and route.duration then
		t = "|cff57e06a" .. fmt(route.duration) .. "|r"
	elseif route.start and ns:IsInsideSelected() and ns.db.profile.timer then
		t = fmt(time() - route.start)
	end
	f.progress:SetText(("%d/%d%s"):format(done, total, t and ("  " .. t) or ""))
end

local function FirstLine(text)
	if type(text) ~= "string" then return "" end
	return text:match("^[^\n]*") or text
end

-- Sala y hacia dónde queda el jefe (mismos cálculos que la flecha)
local function RoomLine(route)
	if not (route and route.map and ns:IsInsideSelected()) then return nil end
	ns.Arrow.UpdateRoom(route)
	local g = ns.Arrow:RoomGuidance(route)
	if not g then
		local room = ns.Arrow:CurrentRoom()
		if room then return Tr("Estás en ") .. ns.Route.Loc(room.n, room.es) end
		-- 5.2: sin sala conocida, el camino desde el último jefe (el mismo que la flecha)
		local wk = ns.Arrow:WalkFromLastStop(route)
		if wk and wk.dirs and wk.dirs[1] then
			return (Tr("Desde el último jefe: ahora %s (~%s)")):format(wk.dirs[1].text, ns.Nav.FormatDist(wk.dist)), true
		end
		return nil
	end
	local where = (g.fresh and Tr("Estás en ") or Tr("Última sala: ")) .. g.roomName
	if g.here then return where .. Tr(" · |cffff5050el jefe está aquí|r") end
	-- segundo valor: aún vas de camino (la indicación importa más que el peligro)
	if g.link then
		return (Tr("%s · escalera a %s, ~%s al %s")):format(where, ns.Nav.FloorName(g.link.to), ns.Nav.FormatDist(g.dist), ns.Nav.DirName(g.bearing)), true
	end
	if g.otherFloor and not g.bearing then return where .. Tr(" · jefe en ") .. ns.Nav.FloorName(g.otherFloor), true end
	if g.bearing and g.dirs and g.dirs[1] then
		-- 5.2: por el recorrido dibujado: lo que toca andar ahora
		return (Tr("%s · jefe a ~%s, ahora %s")):format(where, ns.Nav.FormatDist(g.dist), g.dirs[1].text), true
	end
	if g.bearing then
		return (Tr("%s · jefe a ~%s al %s%s")):format(where, ns.Nav.FormatDist(g.dist), ns.Nav.DirName(g.bearing),
			g.inside and Tr(" del centro") or ""), true
	end
	return where
end

function Mini:Refresh()
	local f = frame
	if not (f and f:IsShown()) then return end
	local route = ns.state.route
	if not route then
		f.badge:SetText("")
		f.boss:SetText(Tr("Ninguna mazmorra elegida"))
		f.note:SetText(Tr("Elige una con /dg list o /dg go."))
		f.extra:SetText("")
		f.progress:SetText("")
		return
	end
	local cur = ns.Route:GetCurrent(route)
	local badge, title, note = "", "", ""
	if cur and cur.kind == "boss" then
		badge = cur.bossIndex and (cur.bossIndex .. ".") or ""
		title = cur.title or cur.bossName or "?"
		-- en pleno combate sirve más la táctica; el camino ya lo da la línea de la sala
		note = cur.tactic or cur.note or ""
	elseif cur and cur.kind == "start" then
		local nextBoss
		for i = route.current + 1, #route.steps do
			if route.steps[i].kind == "boss" and not route.steps[i].completed then nextBoss = route.steps[i] break end
		end
		title = Tr("Entrada") .. (nextBoss and (" |cff999999→|r " .. (nextBoss.bossIndex and (nextBoss.bossIndex .. ". ") or "") .. (nextBoss.displayName or nextBoss.bossName or "")) or "")
		note = FirstLine(cur.text)
	elseif cur and cur.kind == "end" then
		title = Tr("|cff57e06a¡Mazmorra completada!|r")
		note = FirstLine(cur.text)
	elseif cur then
		title = cur.title or ""
		note = cur.note or FirstLine(cur.text)
	end
	f.badge:SetText(badge)
	f.boss:SetText(title)
	f.note:SetText(note)
	local danger = cur and cur.dangers and cur.dangers[1]
	local room, travelling = RoomLine(route)
	if danger and not travelling then
		f.extra:SetTextColor(C.bad[1], C.bad[2], C.bad[3])
		f.extra:SetText(ICON_DANGER .. danger.text)
	else
		f.extra:SetTextColor(C.info[1], C.info[2], C.info[3])
		f.extra:SetText(room or "")
	end
	self:RefreshProgress()
end

function Mini:Show(auto)
	frame = frame or Create()
	self.autoShown = auto and true or false
	frame:Show()
	self:Refresh()
end

function Mini:Hide()
	self.autoShown = false
	if frame then frame:Hide() end
end

function Mini:Toggle()
	if frame and frame:IsShown() then self:Hide() else self:Show(false) end
end

function Mini:IsShown() return frame ~= nil and frame:IsShown() end
function Mini:GetFrame() return frame end

for _, msg in ipairs({ "ROUTE_CHANGED", "STEP_CHANGED", "SUBZONE_CHANGED", "SETTINGS_CHANGED" }) do
	ns:On(msg, function() Mini:Refresh() end)
end
ns:On("DUNGEON_SELECTED", function(d)
	if not d and Mini.autoShown then Mini:Hide() else Mini:Refresh() end
end)
-- Al salir de la mazmorra se cierra si se abrió sola
ns:On("INSTANCE_STATE", function(inside)
	if not inside and Mini.autoShown then Mini:Hide() else Mini:Refresh() end
end)
