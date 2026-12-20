-- DungeonGuide - Interfaz
--   * Ventana de guía: mazmorra, alas, paso actual, avisos, lista de pasos
--   * Navegador de mazmorras (elige destino -> flecha hasta la entrada)
--   * Tooltip de jefe con el botín
--   * Aviso grande en pantalla para zonas peligrosas

local _, TS = ...; local ns = TS.DG
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)

local UI = {}
ns.UI = UI

local guide, browser, alertFrame
local tooltipOwner, tooltipStep

local BACKDROP = {
	bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
	edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
	tile = true, tileSize = 16, edgeSize = 14,
	insets = { left = 3, right = 3, top = 3, bottom = 3 },
}

local ICON_DONE = "|TInterface\\RaidFrame\\ReadyCheck-Ready:14|t"
local ICON_CURRENT = "|TInterface\\ChatFrame\\ChatFrameExpandArrow:14|t"
local ICON_DANGER = "|TInterface\\DialogFrame\\UI-Dialog-Icon-AlertNew:14|t"
local ICON_EMPTY = "|TInterface\\Common\\spacer:14|t"

---------------------------------------------------------------------------
-- Utilidades de frames
---------------------------------------------------------------------------
local function MakeMovable(f, key, default)
	f:SetMovable(true)
	f:EnableMouse(true)
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", function(self) if not ns.db.profile.locked then self:StartMoving() end end)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		local point, _, relPoint, x, y = self:GetPoint()
		ns.db.frames[key] = { point, relPoint, x, y }
	end)
	f:ClearAllPoints()
	local pos = ns.db.frames[key]
	if pos then
		f:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4])
	else
		f:SetPoint(unpack(default))
	end
end

local function CreatePanel(name, key, w, h, title, default)
	local f = CreateFrame("Frame", name, UIParent, "BackdropTemplate")
	f:SetSize(w, h)
	f:SetFrameStrata("MEDIUM")
	-- Estilo común de Allegro: pizarra oscura, borde fino y franja dorada arriba
	local T = TS.Theme
	f:SetBackdrop({ bgFile = T.WHITE, edgeFile = T.WHITE, edgeSize = 1 })
	f:SetBackdropColor(T.C.bg[1], T.C.bg[2], T.C.bg[3], 0.96)
	f:SetBackdropBorderColor(unpack(T.C.border))
	f.stripe = f:CreateTexture(nil, "ARTWORK")
	f.stripe:SetPoint("TOPLEFT", 1, -1)
	f.stripe:SetPoint("TOPRIGHT", -1, -1)
	f.stripe:SetHeight(2)
	T.Gradient(f.stripe, "HORIZONTAL", { T.C.accent[1], T.C.accent[2], T.C.accent[3], 0.9 }, { T.C.accent[1], T.C.accent[2], T.C.accent[3], 0 })
	MakeMovable(f, key, default)
	tinsert(UISpecialFrames, name) -- se cierra con Escape

	f.header = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	TS.Theme.Fit(f.header) -- que quepa (Core/Theme.lua)
	f.header:SetPoint("TOPLEFT", 10, -8)
	f.header:SetText(title)
	f.header:SetTextColor(unpack(T.C.accent))

	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", 2, 2)
	close.isCloseButton = true
	f:Hide()
	TS:Send("SUITE_WINDOW", name, f)
	return f
end

local function Button(parent, text, w, onClick)
	local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
	b:SetSize(w, 22)
	b:SetText(text)
	b:SetScript("OnClick", onClick)
	return b
end

local function Check(parent, label, key)
	local cb = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
	cb:SetSize(22, 22)
	local text = cb.Text or cb.text
	if text then text:SetText(label) text:SetFontObject("GameFontHighlightSmall") end
	cb:SetScript("OnShow", function(self) self:SetChecked(ns.db.profile[key]) end)
	cb:SetScript("OnClick", function(self)
		ns.db.profile[key] = self:GetChecked() and true or false
		ns:Fire("SETTINGS_CHANGED", key)
	end)
	return cb
end

local function CreateScrollList(parent, w, h, rowHeight, onSetup)
	local sf = CreateFrame("ScrollFrame", nil, parent, "UIPanelScrollFrameTemplate")
	sf:SetSize(w, h)
	local content = CreateFrame("Frame", nil, sf)
	content:SetSize(w, h)
	sf:SetScrollChild(content)
	sf.content = content
	sf.rows = {}
	sf.rowHeight = rowHeight
	function sf:GetRow(i)
		local row = self.rows[i]
		if not row then
			row = CreateFrame("Button", nil, content)
			row:SetHeight(rowHeight)
			row:SetPoint("TOPLEFT", 0, -(i - 1) * rowHeight)
			row:SetPoint("RIGHT", content, "RIGHT", 0, 0)
			row:RegisterForClicks("LeftButtonUp", "RightButtonUp")
			local hl = row:CreateTexture(nil, "HIGHLIGHT")
			hl:SetAllPoints()
			hl:SetColorTexture(1, 1, 1, 0.08)
			row.sel = row:CreateTexture(nil, "BACKGROUND")
			row.sel:SetAllPoints()
			row.sel:SetColorTexture(1, 0.8, 0.1, 0.12)
			row.sel:Hide()
			row.text = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
			TS.Theme.Fit(row.text) -- que quepa (Core/Theme.lua)
			row.text:SetPoint("LEFT", 4, 0)
			row.text:SetPoint("RIGHT", -4, 0)
			row.text:SetJustifyH("LEFT")
			row.text:SetWordWrap(false)
			if onSetup then onSetup(row) end
			self.rows[i] = row
		end
		return row
	end
	function sf:SetCount(n)
		for i = n + 1, #self.rows do self.rows[i]:Hide() end
		content:SetHeight(math.max(n * rowHeight, 1))
	end
	return sf
end

ns.UIKit = { CreatePanel = CreatePanel, Button = Button, Check = Check, CreateScrollList = CreateScrollList, BACKDROP = BACKDROP }

---------------------------------------------------------------------------
-- Tooltip de paso / jefe con botín
---------------------------------------------------------------------------
local function SlotText(item)
	local parts = {}
	if item.slot and item.slot ~= "" then table.insert(parts, item.slot) end
	if item.armorType and item.armorType ~= "" then table.insert(parts, item.armorType) end
	return table.concat(parts, " · ")
end

function UI:ShowStepTooltip(owner, step)
	if not step then return end
	tooltipOwner, tooltipStep = owner, step
	GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
	GameTooltip:AddLine(step.title or "?", 1, 0.82, 0)
	if step.note then GameTooltip:AddLine(step.note, 1, 1, 1, true) end
	if step.tactic then GameTooltip:AddLine(step.tactic, 0.62, 0.88, 0.54, true) end
	if step.text and step.kind ~= "boss" then GameTooltip:AddLine(step.text, 1, 1, 1, true) end
	if step.leg then
		GameTooltip:AddLine((Tr("Camino: %s  (%s)")):format(ns.Nav.FormatDist(step.legLen), ns.Nav:Summary(step.leg, 6)), 0.6, 0.8, 1, true)
	end
	for _, dgr in ipairs(step.dangers or {}) do
		GameTooltip:AddLine(ICON_DANGER .. " " .. dgr.text, 1, 0.45, 0.45, true)
	end

	if step.kind == "boss" then
		GameTooltip:AddLine(" ")
		GameTooltip:AddLine(Tr("Botín"), 1, 0.82, 0)
		local items, pending
		if step.journalID and step.journalEncounterID then
			items, pending = ns.Journal:GetLoot(step.journalID, step.journalEncounterID)
		end
		if items and #items > 0 then
			local MAX = 16
			for i, it in ipairs(items) do
				if i > MAX then
					GameTooltip:AddLine((Tr("…y %d objetos más (Mayús+clic: Diario)")):format(#items - MAX), 0.6, 0.6, 0.6)
					break
				end
				local icon = it.icon or 134400
				local star = (it.itemID and ns.db.wishlist[it.itemID]) and "|cffffd100★|r " or ""
				GameTooltip:AddDoubleLine(("%s|T%s:14|t %s"):format(star, icon, it.link or it.name or "?"), SlotText(it), 1, 1, 1, 0.6, 0.6, 0.6)
			end
		elseif pending then
			GameTooltip:AddLine(Tr("Cargando botín…"), 0.6, 0.6, 0.6)
		elseif step.staticLoot and #step.staticLoot > 0 then
			for _, name in ipairs(step.staticLoot) do
				GameTooltip:AddLine("• " .. name, 0.3, 0.6, 1)
			end
			GameTooltip:AddLine(Tr("(botín destacado de referencia; el Diario no tiene datos)"), 0.5, 0.5, 0.5, true)
		else
			GameTooltip:AddLine(Tr("Sin datos de botín."), 0.6, 0.6, 0.6)
		end
		GameTooltip:AddLine(" ")
		GameTooltip:AddLine(Tr("Clic: marcar como paso actual · Mayús+clic: Diario de encuentros"), 0.4, 0.8, 1, true)
	end
	GameTooltip:Show()
end

ns:On("LOOT_UPDATED", function()
	if tooltipOwner and GameTooltip:IsOwned(tooltipOwner) and tooltipOwner:IsMouseOver() then
		UI:ShowStepTooltip(tooltipOwner, tooltipStep)
	end
end)

---------------------------------------------------------------------------
-- Aviso grande en pantalla
---------------------------------------------------------------------------
function UI:ShowAlert(text)
	if not alertFrame then
		local f = CreateFrame("Frame", nil, UIParent)
		f:SetSize(700, 60)
		f:SetPoint("TOP", UIParent, "TOP", 0, -190)
		f:SetFrameStrata("HIGH")
		f.icon = f:CreateTexture(nil, "OVERLAY")
		f.icon:SetTexture("Interface\\DialogFrame\\UI-Dialog-Icon-AlertNew")
		f.icon:SetSize(36, 36)
		f.text = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
		TS.Theme.Fit(f.text) -- que quepa (Core/Theme.lua)
		f.text:SetPoint("CENTER", 20, 0)
		f.text:SetWidth(620)
		f.text:SetTextColor(1, 0.3, 0.3)
		f.icon:SetPoint("RIGHT", f.text, "LEFT", -8, 0)
		f:SetScript("OnUpdate", TS.GuardScript("DG", "ventana", function(self, dt)
			self.t = self.t + dt
			if self.t > 7 then
				self:Hide()
			elseif self.t > 6 then
				self:SetAlpha(7 - self.t)
			end
		end))
		alertFrame = f
	end
	alertFrame.text:SetText(text)
	alertFrame.t = 0
	alertFrame:SetAlpha(1)
	alertFrame:Show()
end

---------------------------------------------------------------------------
-- Ventana de guía
---------------------------------------------------------------------------
local function OpenMapForCurrent()
	local st = ns.state
	-- Con ruta calculada, el mapa útil es el esquema de la ruta
	if st.route and st.route.geoWing and (ns:IsInsideSelected() or not st.inInstance and IsShiftKeyDown and not IsShiftKeyDown()) then
		ns.RouteMap:Toggle()
		return
	end
	local uiMapID
	if ns:IsInsideSelected() and st.route then
		local step = ns.Route:GetCurrent(st.route)
		uiMapID = step and step.uiMapID or (st.route.floors and st.route.floors[1] and st.route.floors[1].uiMapID)
	elseif st.dungeon then
		local e = ns.Nav:BestEntrance(st.dungeon, st.route and st.route.wingIndex)
		uiMapID = e and e.uiMapID
	end
	if uiMapID and OpenWorldMap then
		pcall(OpenWorldMap, uiMapID)
	else
		ToggleWorldMap()
		if uiMapID and WorldMapFrame:IsShown() then pcall(WorldMapFrame.SetMapID, WorldMapFrame, uiMapID) end
	end
end

local function CreateGuide()
	local f = CreatePanel("AllegroDGFrame", "guide", 340, 520, "DUNGEON GUIDE", { "RIGHT", UIParent, "RIGHT", -60, 40 })

	f.name = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	TS.Theme.Fit(f.name) -- que quepa (Core/Theme.lua)
	f.name:SetPoint("TOPLEFT", 10, -24)
	f.name:SetPoint("RIGHT", -30, 0)
	f.name:SetJustifyH("LEFT")

	f.info = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	TS.Theme.Fit(f.info) -- que quepa (Core/Theme.lua)
	f.info:SetPoint("TOPLEFT", f.name, "BOTTOMLEFT", 0, -3)
	f.info:SetPoint("RIGHT", -10, 0)
	f.info:SetJustifyH("LEFT")
	f.info:SetTextColor(0.7, 0.7, 0.7)

	-- Alas
	f.wingButtons = {}
	f.wingRow = CreateFrame("Frame", nil, f)
	f.wingRow:SetPoint("TOPLEFT", 8, -62)
	f.wingRow:SetSize(324, 22)

	-- Paso actual
	local box = CreateFrame("Frame", nil, f, "BackdropTemplate")
	box:SetBackdrop(BACKDROP)
	box:SetBackdropColor(0.12, 0.1, 0.05, 0.9)
	box:SetBackdropBorderColor(0.8, 0.65, 0.2, 0.8)
	box:SetPoint("TOPLEFT", 8, -88)
	box:SetSize(324, 150)
	box:EnableMouse(true)
	box:SetScript("OnEnter", function(self)
		local route = ns.state.route
		if route then UI:ShowStepTooltip(self, ns.Route:GetCurrent(route)) end
	end)
	box:SetScript("OnLeave", function() GameTooltip:Hide() end)
	f.box = box

	box.counter = box:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	TS.Theme.Fit(box.counter) -- que quepa (Core/Theme.lua)
	box.counter:SetPoint("TOPRIGHT", -8, -8)

	box.title = box:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	TS.Theme.Fit(box.title) -- que quepa (Core/Theme.lua)
	box.title:SetPoint("TOPLEFT", 8, -8)
	box.title:SetPoint("RIGHT", box.counter, "LEFT", -4, 0)
	box.title:SetJustifyH("LEFT")
	box.title:SetWordWrap(false)

	box.text = box:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	TS.Theme.Fit(box.text) -- que quepa (Core/Theme.lua)
	box.text:SetPoint("TOPLEFT", box.title, "BOTTOMLEFT", 0, -6)
	box.text:SetWidth(306)
	box.text:SetJustifyH("LEFT")
	box.text:SetJustifyV("TOP")
	box.text:SetMaxLines(5)

	box.danger = box:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	TS.Theme.Fit(box.danger) -- que quepa (Core/Theme.lua)
	box.danger:SetPoint("TOPLEFT", box.text, "BOTTOMLEFT", 0, -6)
	box.danger:SetWidth(306)
	box.danger:SetJustifyH("LEFT")
	box.danger:SetJustifyV("TOP")
	box.danger:SetTextColor(1, 0.4, 0.4)
	box.danger:SetMaxLines(4)

	-- Botones
	local function route() return ns.state.route end
	local prev = Button(f, Tr("< Anterior"), 80, function() if route() then ns.Route:Step(route(), -1) end end)
	prev:SetPoint("TOPLEFT", box, "BOTTOMLEFT", 0, -6)
	local nxt = Button(f, Tr("Siguiente >"), 80, function() if route() then ns.Route:Step(route(), 1) end end)
	nxt:SetPoint("LEFT", prev, "RIGHT", 2, 0)
	local mapb = Button(f, Tr("Mapa"), 78, OpenMapForCurrent)
	mapb:SetPoint("LEFT", nxt, "RIGHT", 2, 0)
	mapb:HookScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddLine(self:GetText() or Tr("Mapa"))
		if ns.state.route and ns.state.route.geoWing then
			GameTooltip:AddLine(Tr("Esquema de la ruta dentro de la mazmorra, con indicaciones."), 1, 1, 1, true)
			GameTooltip:AddLine(Tr("Mayús+clic (fuera): mapa del mundo."), 0.6, 0.8, 1, true)
		else
			GameTooltip:AddLine(Tr("Abre el mapa del juego en la mazmorra o en la zona de la entrada."), 1, 1, 1, true)
		end
		GameTooltip:Show()
	end)
	mapb:HookScript("OnLeave", function() GameTooltip:Hide() end)
	f.mapb = mapb
	local loot = Button(f, Tr("Botín"), 80, function() ns.Loot:Toggle() end)
	loot:SetPoint("LEFT", mapb, "RIGHT", 2, 0)

	local list = Button(f, Tr("Mazmorras"), 108, function() UI:ToggleBrowser() end)
	list:SetPoint("TOPLEFT", prev, "BOTTOMLEFT", 0, -4)
	local wp = Button(f, "Waypoint", 106, function() ns.Arrow:SetNativeWaypoint() end)
	wp:SetPoint("LEFT", list, "RIGHT", 2, 0)
	local reset = Button(f, Tr("Reiniciar"), 108, function() if route() then ns.Route:Reset(route()) end end)
	reset:SetPoint("LEFT", wp, "RIGHT", 2, 0)

	-- Lista de pasos
	local sf = CreateScrollList(f, 300, 168, 18, function(row)
		row:SetScript("OnEnter", function(self) UI:ShowStepTooltip(self, self.step) end)
		row:SetScript("OnLeave", function() GameTooltip:Hide() end)
		row:SetScript("OnClick", function(self)
			local r = ns.state.route
			if not r then return end
			if IsShiftKeyDown() and self.step and self.step.journalID then
				ns.Journal:OpenJournal(self.step.journalID, self.step.journalEncounterID)
			else
				ns.Route:SetStep(r, self.index)
			end
		end)
	end)
	sf:SetPoint("TOPLEFT", list, "BOTTOMLEFT", 0, -8)
	f.list = sf

	-- Opciones rápidas
	local c1 = Check(f, Tr("Flecha"), "showArrow")
	c1:SetPoint("BOTTOMLEFT", 8, 6)
	local c2 = Check(f, Tr("Ruta en mapa"), "showMap")
	c2:SetPoint("LEFT", c1, "RIGHT", 50, 0)
	local c3 = Check(f, Tr("Avisos"), "warnings")
	c3:SetPoint("LEFT", c2, "RIGHT", 80, 0)
	local c4 = Check(f, "Editor", "editor")
	c4:SetPoint("LEFT", c3, "RIGHT", 50, 0)
	c4:HookScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddLine(Tr("Editor del mapa"))
		GameTooltip:AddLine(Tr("Ctrl+clic: añadir zona de peligro"), 1, 1, 1)
		GameTooltip:AddLine(Tr("Alt+clic: añadir punto de ruta"), 1, 1, 1)
		GameTooltip:AddLine(Tr("Ctrl+Mayús+clic: colocar el jefe actual"), 1, 1, 1)
		GameTooltip:AddLine(Tr("Ctrl+clic derecho: borrar marca"), 1, 1, 1)
		GameTooltip:Show()
	end)
	c4:HookScript("OnLeave", function() GameTooltip:Hide() end)

	f.timer = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	TS.Theme.Fit(f.timer) -- que quepa (Core/Theme.lua)
	f.timer:SetPoint("TOPRIGHT", -30, -9)
	local acc = 0
	f:SetScript("OnUpdate", TS.GuardScript("DG", "ventana", function(_, dt)
		acc = acc + dt
		if acc < 0.5 then return end
		acc = 0
		UI:RefreshTimer()
	end))

	f:SetScript("OnShow", function() UI:RefreshGuide() end)
	f.checks = { c1, c2, c3, c4 }
	return f
end

local function UpdateWingButtons(f, route)
	for _, b in ipairs(f.wingButtons) do b:Hide() end
	if not route or #route.wings < 2 then
		f.wingRow:Hide()
		return
	end
	f.wingRow:Show()
	local w = math.floor((324 - (#route.wings - 1) * 2) / #route.wings)
	for i, wing in ipairs(route.wings) do
		local b = f.wingButtons[i]
		if not b then
			b = Button(f.wingRow, "", w, function(self) ns.Route:SetWing(ns.state.route, self.wingIndex) end)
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

function UI:RefreshTimer()
	local f = guide
	if not f then return end
	local route = ns.state.route
	if not route or not ns.db.profile.timer then f.timer:SetText("") return end
	local fmt = ns.Route.FormatTime
	local best = ns.db.best[ns.Route:BestKey(route)]
	local text = ""
	if route.finished and route.duration then
		text = "|cff00ff00" .. fmt(route.duration) .. "|r"
	elseif route.start and not route.finished and ns:IsInsideSelected() then
		text = fmt(time() - route.start)
	end
	if best then text = text .. (text ~= "" and "  " or "") .. Tr("|cff999999mejor ") .. fmt(best) .. "|r" end
	f.timer:SetText(text)
end

function UI:RefreshGuide()
	local f = guide
	if not f or not f:IsShown() then return end
	local st = ns.state
	local route, d = st.route, st.dungeon
	local box = f.box

	if not d or not route then
		f.name:SetText(Tr("Ninguna mazmorra seleccionada"))
		f.info:SetText(Tr("Pulsa «Mazmorras» para elegir una o entra en una."))
		box.title:SetText("")
		box.text:SetText(Tr("Elige una mazmorra y la flecha te llevará hasta la entrada."))
		box.danger:SetText("")
		box.counter:SetText("")
		UpdateWingButtons(f, nil)
		f.list:SetCount(0)
		return
	end

	f.name:SetText(d.name)
	local info = {}
	if d.minLevel then table.insert(info, (Tr("Nivel %d-%d")):format(d.minLevel, d.maxLevel or d.minLevel)) end
	if d.zone then table.insert(info, d.zone) end
	if ns:IsInsideSelected() then table.insert(info, "|cff00ff00Dentro|r") end
	if route.wing and route.wing.journalID then
		table.insert(info, Tr("|cff66ccffDatos del Diario|r"))
	elseif route.geoWing then
		table.insert(info, Tr("|cff66ccffRuta calculada|r"))
	elseif route.wing and route.wing.static then
		table.insert(info, Tr("|cffaaaaaaDatos de referencia|r"))
	end
	if f.mapb then f.mapb:SetText(route.geoWing and Tr("Ruta") or Tr("Mapa")) end
	f.info:SetText(table.concat(info, " · "))
	UpdateWingButtons(f, route)

	local step = ns.Route:GetCurrent(route)
	box.counter:SetFormattedText("%d/%d", route.current, #route.steps)
	box.title:SetText(step and step.title or "")
	local text = step and ((step.note or step.tactic) and ns.Route.StepNote(step) or step.text or step.description) or ""
	if step and step.leg then
		text = text .. (Tr("\n|cff66ccffCamino: %s · %s|r")):format(ns.Nav.FormatDist(step.legLen), ns.Nav:Summary(step.leg, 5))
	elseif step and step.kind == "boss" and not step.x and not route.geoWing then
		text = text .. Tr("\n|cff999999(sin posición en el mapa; colócala con el editor)|r")
	elseif step and step.kind == "start" and not ns:IsInsideSelected() then
		local dist, e = ns.Nav:DistanceToEntrance(d)
		if dist then
			text = text .. (Tr("\n|cff66ccffEntrada a %s%s|r")):format(e.approx and "~" or "", ns.Nav.FormatDist(dist))
		elseif e and e.c and ns.Nav.CONTINENTS[e.c] then
			text = text .. Tr("\n|cff66ccffLa entrada está en ") .. Tr(ns.Nav.CONTINENTS[e.c]) .. "|r"
		end
	end
	box.text:SetText(text)
	local dangers = {}
	for _, dgr in ipairs(step and step.dangers or {}) do table.insert(dangers, ICON_DANGER .. " " .. dgr.text) end
	if step and step.wishItems then
		local names = {}
		for _, w in ipairs(step.wishItems) do table.insert(names, w.name or "?") end
		table.insert(dangers, Tr("|cffffd100★ Lista de deseos: ") .. table.concat(names, ", ") .. "|r")
	end
	box.danger:SetText(table.concat(dangers, "\n"))

	-- Lista
	local sf = f.list
	for i, s in ipairs(route.steps) do
		local row = sf:GetRow(i)
		row.step, row.index = s, i
		local icon = (s.completed and ICON_DONE) or (i == route.current and ICON_CURRENT) or ICON_EMPTY
		local label
		if s.kind == "boss" then
			label = ("%d. %s"):format(s.bossIndex, s.title)
		elseif s.kind == "waypoint" then
			label = "|cff66ccff· " .. s.title .. "|r"
		else
			label = "|cffffd100" .. s.title .. "|r"
		end
		if s.dangers and #s.dangers > 0 then label = label .. " " .. ICON_DANGER end
		if s.wishItems then label = label .. " |cffffd100★|r" end
		if s.kind == "boss" and s.x then label = label .. Tr(" |cff666666(mapa)|r") end
		if s.kind == "boss" and s.leg then label = label .. (" |cff666666%s|r"):format(ns.Nav.FormatDist(s.legLen)) end
		row.text:SetText(icon .. " " .. label)
		row.text:SetTextColor(s.completed and 0.5 or 1, s.completed and 0.5 or 1, s.completed and 0.5 or 1)
		row.sel:SetShown(i == route.current)
		row:Show()
	end
	sf:SetCount(#route.steps)
end

-- Con la ventana única encendida la guía es la pestaña Guía de su página Mazmorras
local function routeToPage(toggle)
	local page = TS.DungeonsPage
	if not (page and TS.Shell and TS.Shell:Enabled() and TS.Shell:IsNative("DUNGEONS")) then return false end
	local shown = page.frame and page.frame:IsVisible() and page.frame.tab == "guide"
	if toggle and shown then return TS.Shell:Route("DUNGEONS", true) end
	page.ShowTab("guide")
	return TS.Shell:Route("DUNGEONS")
end

function UI:ShowGuide()
	if routeToPage(false) then return end
	guide = guide or CreateGuide()
	guide:Show()
	UI:RefreshGuide()
end

function UI:ToggleGuide()
	if routeToPage(true) then return end
	guide = guide or CreateGuide()
	if guide:IsShown() then guide:Hide() else UI:ShowGuide() end
end

---------------------------------------------------------------------------
-- Navegador de mazmorras
---------------------------------------------------------------------------
local function CreateBrowser()
	local f = CreatePanel("AllegroDGBrowser", "browser", 340, 460, "MAZMORRAS", { "CENTER", UIParent, "CENTER", -200, 40 })

	f.help = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	TS.Theme.Fit(f.help) -- que quepa (Core/Theme.lua)
	f.help:SetPoint("TOPLEFT", 10, -24)
	f.help:SetPoint("RIGHT", -10, 0)
	f.help:SetJustifyH("LEFT")
	f.help:SetText(Tr("Elige un destino: la flecha te llevará a la entrada y la guía se preparará."))
	f.help:SetTextColor(0.7, 0.7, 0.7)

	local search = CreateFrame("EditBox", nil, f, "InputBoxTemplate")
	search:SetSize(300, 20)
	search:SetPoint("TOPLEFT", 16, -52)
	search:SetAutoFocus(false)
	search:SetScript("OnTextChanged", function() UI:RefreshBrowser() end)
	search:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
	f.search = search

	local all = Check(f, Tr("Mostrar todas (también sin entrada conocida)"), "showAll")
	all:SetPoint("TOPLEFT", 10, -74)
	all:HookScript("OnClick", function() UI:RefreshBrowser() end)

	local sf = CreateScrollList(f, 300, 336, 30, function(row)
		row.text:ClearAllPoints()
		row.text:SetPoint("TOPLEFT", 4, -3)
		row.text:SetPoint("RIGHT", -4, 0)
		row.text:SetFontObject("GameFontNormal")
		row.sub = row:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
		TS.Theme.Fit(row.sub) -- que quepa (Core/Theme.lua)
		row.sub:SetPoint("TOPLEFT", row.text, "BOTTOMLEFT", 0, -1)
		row.sub:SetPoint("RIGHT", -4, 0)
		row.sub:SetJustifyH("LEFT")
		row.sub:SetWordWrap(false)
		row:SetScript("OnClick", function(self) UI:PickDungeon(self.dungeon) end)
	end)
	sf:SetPoint("TOPLEFT", 10, -100)
	f.list = sf

	-- HookScript: la ventana única ya vigila su OnShow (SetScript borraría ese aviso)
	f:HookScript("OnShow", function() UI:RefreshBrowser() end)
	return f
end

-- Elegir destino desde la lista (ventana suelta o página de la ventana única)
function UI:PickDungeon(d)
	ns:SelectDungeon(d)
	ns:Print(Tr("Destino: |cffffd100%s|r. Sigue la flecha hasta la entrada."), d.name)
	UI:ShowGuide()
	UI:RefreshBrowser()
end

-- Filas de la lista de mazmorras: { dungeon, text, sub, selected }
function UI:BrowserItems(search)
	local filter = ns.Norm(search or "")
	local selected = ns.state.dungeon
	local showAll = ns.db.profile.showAll
	local level = UnitLevel("player") or 0
	local items = {}
	for _, d in ipairs(ns:GetCatalog()) do
		local hay = ns.Norm((d.name or "") .. (d.zone or "") .. (d.tierName or ""))
		if (filter == "" or hay:find(filter, 1, true)) and (showAll or ns:IsDungeonRelevant(d)) then
			local lvl
			if d.minLevel then
				-- verde: de tu nivel · rojo: aún muy alta · gris: ya superada
				local color = (level < d.minLevel and "ff5050") or (level > (d.maxLevel or d.minLevel) and "888888") or "40ff40"
				lvl = ("|cff%s[%d-%d]|r "):format(color, d.minLevel, d.maxLevel or d.minLevel)
			else
				lvl = d.isRaid and Tr("|cffff8000[Banda]|r ") or "|cffaaaaaa[?]|r "
			end
			if d.minLevel and d.isRaid then lvl = lvl .. Tr("|cffff8000Banda|r ") end
			local sub = d.zone or ""
			if sub == "" then
				local e = ns.Journal:GetEntrance(d)
				sub = e and e.zoneName or (d.tierName or "")
			end
			-- Distancia a la entrada (o en qué continente está)
			if not ns.state.inInstance then
				local dist, e = ns.Nav:DistanceToEntrance(d)
				if dist then
					sub = ("|cff66ccff%s%s|r · %s"):format(e.approx and "~" or "", ns.Nav.FormatDist(dist), sub)
				elseif e and e.c and ns.Nav.CONTINENTS[e.c] and e.c ~= select(4, ns.Nav:PlayerWorld()) then
					sub = ("|cff888888%s|r · %s"):format(e.c == 0 and Tr("Reinos del Este") or "Kalimdor", sub)
				end
			end
			if d.static and d.static.only then sub = "|cff66ccffForever|r · " .. sub end
			items[#items + 1] = { dungeon = d, text = lvl .. (d.name or "?"), sub = sub,
				selected = (selected and selected.key == d.key) or false }
		end
	end
	return items
end

function UI:RefreshBrowser()
	local page = TS.DungeonsPage
	if page and page.RefreshIfShown then page.RefreshIfShown() end
	local f = browser
	if not f or not f:IsShown() then return end
	local items = UI:BrowserItems(f.search:GetText())
	for i, it in ipairs(items) do
		local row = f.list:GetRow(i)
		row.dungeon = it.dungeon
		row.text:SetText(it.text)
		row.sub:SetText(it.sub)
		row.sel:SetShown(it.selected)
		row:Show()
	end
	f.list:SetCount(#items)
end

-- Con la ventana única encendida abre (o cierra) su página Mazmorras; si no, la ventana suelta
function UI:ToggleBrowser()
	if TS.Shell and TS.Shell:Route("DUNGEONS", true) then return end
	self:ToggleBrowserWindow()
end

function UI:ToggleBrowserWindow(show)
	browser = browser or CreateBrowser()
	if show == nil then show = not browser:IsShown() end
	browser:SetShown(show)
end

---------------------------------------------------------------------------
-- Panel en Opciones de interfaz > AddOns
---------------------------------------------------------------------------
local optionsCategory

local OPTIONS = {
	{ "showArrow",   "Mostrar la flecha de navegación dentro de la mazmorra (beta: el juego no da tu posición dentro)" },
	{ "arrowOutside", "Mostrar la flecha también fuera, hasta la entrada" },
	{ "gameMarker", "Dentro, sin posición: guiar con el marcador del juego (el tuyo vuelve al salir)" },
	{ "minimapPath", "Dibujar en el minimapa el camino a seguir (fuera, hasta la entrada; dentro, cuando se sabe tu posición)" },
	{ "showMap",     "Mostrar la ruta, los jefes y los peligros en el mapa" },
	{ "warnings",    "Avisos de zonas peligrosas en pantalla" },
	{ "sound",       "Sonido con los avisos" },
	{ "miniGuide",   "Mini guía al entrar en una mazmorra (jefe, consejo, peligro y hacia dónde queda)" },
	{ "autoOpen",    "Si no hay mini guía, abrir la guía grande al entrar en una mazmorra" },
	{ "autoMap",     "Abrir el mapa de ruta en su propia ventana al entrar en una mazmorra (con ventana única o sin ella)" },
	{ "autoAdvance", "Avanzar al siguiente paso al matar a un jefe" },
	{ "timer",       "Mostrar el cronómetro y el mejor tiempo en la guía" },
	{ "locked",      "Bloquear la posición de las ventanas y la flecha" },
}

-- 2.0.0: el localizador (solo donde se carga: WoW Forever)
if ns.Locator then
	table.insert(OPTIONS, 3, { "locator", "Tu posición en tiempo real dentro de las mazmorras (el juego sigue un instante a varios maestros de vuelo; lo que sigues vuelve solo)" })
	table.insert(OPTIONS, 4, { "partyPos", "Ver a tu grupo con Allegro en el mapa de ruta (y enseñarles dónde estás)" })
end

-- La página Opciones de la ventana única usa la misma lista
UI.OPTIONS = OPTIONS

function UI.ResetFrames()
	ns.db.frames = {}
	ns:Print(Tr("Posiciones reiniciadas; aplica tras /reload."))
end

function UI.ClearCustomMarks()
	local d = ns.state.dungeon
	if not d then ns:Print(Tr("No hay ninguna mazmorra seleccionada.")) return end
	ns.db.custom[d.key] = nil
	ns.Route:Rebuild(ns.state.route)
	ns:Print(Tr("Marcas de %s borradas."), d.name)
end

local function CreateOptionsPanel()
	local panel = CreateFrame("Frame", "AllegroDGOptionsPanel")
	panel.name = "Dungeon Guide"
	local title = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	TS.Theme.Fit(title) -- que quepa (Core/Theme.lua)
	title:SetPoint("TOPLEFT", 16, -16)
	title:SetText("Dungeon Guide |cff66ccff(WoW Forever)|r  v" .. ns.version)
	local desc = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	TS.Theme.Fit(desc) -- que quepa (Core/Theme.lua)
	desc:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -6)
	desc:SetWidth(560)
	desc:SetJustifyH("LEFT")
	desc:SetText(Tr("Comandos: /dg (guía), /dg list (mazmorras), /dg say (anunciar al grupo), /dg editor (editar el mapa). Puedes asignar teclas en Atajos de teclado > AddOns."))
	local last = desc
	panel.checks = {}
	for _, opt in ipairs(OPTIONS) do
		local cb = Check(panel, Tr(opt[2]), opt[1])
		cb:SetPoint("TOPLEFT", last, "BOTTOMLEFT", 0, -8)
		last = cb
		table.insert(panel.checks, cb)
	end
	local b1 = Button(panel, Tr("Reiniciar posiciones de ventanas"), 240, UI.ResetFrames)
	b1:SetPoint("TOPLEFT", last, "BOTTOMLEFT", 0, -16)
	local b2 = Button(panel, Tr("Borrar marcas personalizadas de esta mazmorra"), 300, UI.ClearCustomMarks)
	b2:SetPoint("LEFT", b1, "RIGHT", 8, 0)
	local b3 = Button(panel, Tr("Exportar marcas"), 160, function() ns.Share:ShowExport() end)
	b3:SetPoint("TOPLEFT", b1, "BOTTOMLEFT", 0, -8)
	local b4 = Button(panel, Tr("Importar marcas"), 160, function() ns.Share:ShowImport() end)
	b4:SetPoint("LEFT", b3, "RIGHT", 8, 0)
	panel:SetScript("OnShow", function(self)
		for _, cb in ipairs(self.checks) do cb:GetScript("OnShow")(cb) end
	end)

	if Settings and Settings.RegisterCanvasLayoutCategory then
		optionsCategory = Settings.RegisterCanvasLayoutCategory(panel, panel.name)
		Settings.RegisterAddOnCategory(optionsCategory)
	elseif InterfaceOptions_AddCategory then
		InterfaceOptions_AddCategory(panel)
	end
	return panel
end

function UI:OpenOptions()
	if optionsCategory and Settings and Settings.OpenToCategory then
		Settings.OpenToCategory(optionsCategory:GetID())
	elseif InterfaceOptionsFrame_OpenToCategory then
		InterfaceOptionsFrame_OpenToCategory("Dungeon Guide")
	end
end

ns:On("LOGIN", function() CreateOptionsPanel() end)

---------------------------------------------------------------------------
for _, msg in ipairs({ "ROUTE_CHANGED", "STEP_CHANGED", "DUNGEON_SELECTED", "INSTANCE_STATE" }) do
	ns:On(msg, function() UI:RefreshGuide() end)
end

ns:On("SETTINGS_CHANGED", function()
	if guide and guide.checks then
		local keys = { "showArrow", "showMap", "warnings", "editor" }
		for i, cb in ipairs(guide.checks) do cb:SetChecked(ns.db.profile[keys[i]]) end
	end
end)
