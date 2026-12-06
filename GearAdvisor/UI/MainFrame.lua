-- GearAdvisor - UI/MainFrame.lua
-- Ventana principal: cabecera (clase, especialización y nota), pestañas y pestaña "Equipo".
-- Las pestañas Jefes, Macros y Profesiones están en UI/BossesTab.lua y UI/GuidesTab.lua.
local _, TS = ...; local ns = TS.GA
local W, API = ns.W, ns.API
local COL = W.COL

local UI = { pages = {}, tabButtons = {}, builders = {}, refreshers = {} }
ns.UI = UI

-- Las páginas miden lo mismo que una página de la ventana única (946 x 548): así se dibujan igual
-- dentro de ella o en esta ventana suelta
local HEADER_H, TABS_H = 52, 32
UI.CONTENT_W, UI.CONTENT_H = 946, 548
local WIDTH, HEIGHT = UI.CONTENT_W + 24, UI.CONTENT_H + HEADER_H + TABS_H + 22

local TABS = {
	{ "GEAR", "Interface\\Icons\\INV_Chest_Plate06" },
	{ "BOSSES", "Interface\\Icons\\INV_Misc_Head_Dragon_01" },
	{ "MACROS", "Interface\\Icons\\INV_Misc_Note_01" },
	{ "PROFS", "Interface\\Icons\\Trade_BlackSmithing" },
}
local ALIASES = { SUMMARY = "GEAR", BUILD = "GEAR", LEVELS = "GEAR", UPGRADES = "GEAR", JEFES = "BOSSES", LOOT = "BOSSES" }
-- Páginas de la ventana única que ya son nativas: los comandos y botones de siempre van a ellas
local SHELL_PAGE = { GEAR = "GEAR", BOSSES = "BOSSES", MACROS = "MACROS", PROFS = "PROFS", OPTIONS = "GA_OPTIONS" }

function UI:RegisterTab(key, build, refresh)
	self.builders[key], self.refreshers[key] = build, refresh
end

-- Contexto que se está viendo (tu especialización u otra elegida en la cabecera)
function UI:Context()
	return ns:GetContext(self.viewSpec)
end

---------------------------------------------------------------------------
-- Ventana y cabecera
---------------------------------------------------------------------------
local function classIcon(tex, classFile)
	local coords = CLASS_ICON_TCOORDS and CLASS_ICON_TCOORDS[classFile]
	if coords then
		tex:SetTexture("Interface\\TargetingFrame\\UI-Classes-Circles")
		tex:SetTexCoord(coords[1], coords[2], coords[3], coords[4])
	else
		tex:SetTexture(W.TEX_QUESTION)
	end
end

function UI:Create()
	if self.frame then return self.frame end
	local L = ns.L
	local f = CreateFrame("Frame", "GearAdvisorFrame", UIParent)
	f:SetSize(WIDTH, HEIGHT)
	f:SetFrameStrata("HIGH")
	f:SetToplevel(true)
	f:SetClampedToScreen(true)
	f:SetMovable(true)
	f:EnableMouse(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", function(self) self:StartMoving() end)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		local point, _, relPoint, x, y = self:GetPoint()
		if ns.db then ns.db.framePos = { point, relPoint, x, y } end
	end)
	local pos = ns.db and ns.db.framePos
	if pos then f:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4]) else f:SetPoint("CENTER") end
	W.Fill(f, COL.bg)
	W.Border(f, { 0.3, 0.3, 0.35, 1 })
	f:Hide()
	if UISpecialFrames then table.insert(UISpecialFrames, "GearAdvisorFrame") end
	self.frame = f

	-- Cabecera
	local head = CreateFrame("Frame", nil, f)
	head:SetPoint("TOPLEFT", 1, -1)
	head:SetPoint("TOPRIGHT", -1, -1)
	head:SetHeight(HEADER_H)
	W.Fill(head, { 1, 1, 1, 0.04 })
	self.classTex = head:CreateTexture(nil, "ARTWORK")
	self.classTex:SetSize(38, 38)
	self.classTex:SetPoint("LEFT", 10, 0)
	local title = W.Text(head, 16, COL.gold)
	title:SetPoint("TOPLEFT", self.classTex, "TOPRIGHT", 10, -2)
	title:SetText("GearAdvisor")
	local specBtn = CreateFrame("Button", nil, head)
	specBtn:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -3)
	specBtn:SetSize(360, 16)
	specBtn.text = W.Text(specBtn, 12, COL.white)
	specBtn.text:SetPoint("LEFT")
	specBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	specBtn:SetScript("OnClick", function(_, button)
		if button == "RightButton" then
			UI.viewSpec = nil
			ns.charDB.specOverride = "AUTO"
			ns:InvalidateContext()
			ns.Print(ns.L.SPEC .. ": " .. ns.SpecDisplayName((ns:DetectSpec())) .. " (auto)")
		else UI:CycleSpec(1) end
		UI:Refresh()
	end)
	specBtn:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_BOTTOMLEFT")
		GameTooltip:SetText(ns.L.SPEC_HINT, 1, 1, 1, 1, true)
		GameTooltip:Show()
	end)
	specBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
	self.specBtn = specBtn

	local close = CreateFrame("Button", nil, head, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", 2, 2)
	close:SetScript("OnClick", function() f:Hide() end)
	close.isCloseButton = true
	local cog = W.Icon(head, 24)
	cog.icon:SetTexture("Interface\\Icons\\INV_Misc_Gear_01")
	cog:SetPoint("RIGHT", close, "LEFT", -4, -2)
	cog:SetScript("OnClick", function() UI:ToggleOptions() end)
	cog:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_BOTTOMLEFT")
		GameTooltip:SetText(ns.L.OPTIONS)
		GameTooltip:Show()
	end)
	cog:SetScript("OnLeave", function() GameTooltip:Hide() end)

	-- Nota de la build (letra grande)
	local badge = CreateFrame("Button", nil, head)
	badge:SetSize(150, 44)
	badge:SetPoint("RIGHT", cog, "LEFT", -12, 2)
	badge.letter = W.Text(badge, 30, COL.white, "RIGHT", "OUTLINE")
	badge.letter:SetPoint("RIGHT", badge, "RIGHT", 0, 0)
	badge.nota = W.Text(badge, 15, COL.white, "RIGHT")
	badge.nota:SetPoint("BOTTOMRIGHT", badge.letter, "BOTTOMLEFT", -8, 4)
	badge.label = W.Text(badge, 11, COL.grey, "RIGHT")
	badge.label:SetPoint("BOTTOMRIGHT", badge.nota, "TOPRIGHT", 0, 2)
	badge:SetScript("OnEnter", function(self) UI:ShowGradeTooltip(self) end)
	badge:SetScript("OnLeave", function() GameTooltip:Hide() end)
	badge:SetScript("OnClick", function() UI:SelectTab("GEAR") end)
	self.badge = badge

	-- Pestañas
	local x = 8
	for _, t in ipairs(TABS) do
		local key = t[1]
		local b = W.Tab(f, L["TAB_" .. key], t[2])
		b:SetPoint("TOPLEFT", f, "TOPLEFT", x, -HEADER_H - 2)
		b:SetScript("OnClick", function() UI:SelectTab(key) end)
		x = x + b:GetWidth() + 2
		self.tabButtons[key] = b
	end
	local sep = W.Solid(f, "ARTWORK", COL.line)
	sep:SetPoint("TOPLEFT", f, "TOPLEFT", 1, -HEADER_H - TABS_H - 2)
	sep:SetPoint("TOPRIGHT", f, "TOPRIGHT", -1, -HEADER_H - TABS_H - 2)
	sep:SetHeight(1)
	self.tabSep = sep
	f.SetSuiteEmbedded = function(_, on) UI:SetEmbedded(on) end

	self.tab = ns.db and ALIASES[ns.db.lastTab or ""] or (ns.db and ns.db.lastTab) or "GEAR"
	if not self.builders[self.tab] then self.tab = "GEAR" end
	TS:Send("SUITE_WINDOW", "GearAdvisorFrame", f)
	return f
end

-- Dentro de la ventana única las pestañas están en la barra lateral: aquí se ocultan y las páginas suben
local function pageTop()
	return UI.embedded and (-HEADER_H - 8) or (-HEADER_H - TABS_H - 10)
end

local function pageFor(key)
	local page = UI.pages[key]
	if page then
		-- vuelve de la ventana única a esta ventana
		if page:GetParent() ~= UI.frame then
			page:SetParent(UI.frame)
			page:ClearAllPoints()
			page:SetPoint("TOPLEFT", UI.frame, "TOPLEFT", 12, pageTop())
			page:SetSize(UI.CONTENT_W, UI.CONTENT_H)
			if UI.attached == page then UI.attached = nil end
		end
		return page
	end
	page = CreateFrame("Frame", nil, UI.frame)
	page:SetPoint("TOPLEFT", UI.frame, "TOPLEFT", 12, pageTop())
	page:SetSize(UI.CONTENT_W, UI.CONTENT_H)
	UI.pages[key] = page
	local ok, err = pcall(UI.builders[key], page)
	if not ok then
		local t = W.Text(page, 12, COL.bad)
		t:SetPoint("TOPLEFT")
		t:SetText(ns.L.ERROR_REPORT)
		if ns.debug then ns.Print(key, err) end
	end
	return page
end

function UI:SelectTab(key)
	key = ALIASES[key] or key
	if not self.builders[key] then key = "GEAR" end
	-- sin la ventana suelta abierta, cambiar de pestaña es cambiar de página en la ventana única
	if not (self.frame and self.frame:IsShown()) and TS.Shell and SHELL_PAGE[key] and TS.Shell:Route(SHELL_PAGE[key]) then return end
	self.tab = key
	if ns.db then ns.db.lastTab = key end
	for k, b in pairs(self.tabButtons) do b:SetSelected(k == key) end
	for k, p in pairs(self.pages) do if k ~= key then p:Hide() end end
	pageFor(key):Show()
	if self.optionsPage then self:SetOptionsPage(false) end
	self:Refresh()
	TS:Send("SUITE_WINDOW_TAB", "GearAdvisorFrame", self.frame)
end

-- Ventana única: sin pestañas propias (las lleva la barra lateral)
function UI:SetEmbedded(on)
	on = on and true or false
	if self.embedded == on then return end
	self.embedded = on
	-- encajada (solo las opciones, hasta que sean nativas): sin pestañas y sin el hueco de abajo
	if self.frame then self.frame:SetHeight(on and (UI.CONTENT_H + HEADER_H + 8) or HEIGHT) end
	for _, b in pairs(self.tabButtons) do b:SetShown(not on) end
	if self.tabSep then self.tabSep:SetShown(not on) end
	for _, page in pairs(self.pages) do
		page:ClearAllPoints()
		page:SetPoint("TOPLEFT", self.frame, "TOPLEFT", 12, pageTop())
	end
	if not on and self.optionsPage then self:SetOptionsPage(false) end
end

-- Opciones de GearAdvisor como página propia (ventana única > Ajustes > GearAdvisor)
function UI:SetOptionsPage(on)
	self.optionsPage = on and true or false
	if on then
		self:ToggleOptions(true)
		local o = self.opts
		o:ClearAllPoints()
		o:SetPoint("TOPLEFT", self.frame, "TOPLEFT", 12, pageTop())
		for _, p in pairs(self.pages) do p:Hide() end
	elseif self.opts then
		self.opts:Hide()
		self.opts:ClearAllPoints()
		self.opts:SetPoint("TOPRIGHT", self.frame, "TOPRIGHT", -8, -HEADER_H)
		if self.frame:IsShown() then pageFor(self.tab or "GEAR"):Show() end
	end
end

function UI:Toggle(key)
	local tab = (key and (ALIASES[key] or key)) or self.tab or "GEAR"
	if TS.Shell and SHELL_PAGE[tab] and TS.Shell:Route(SHELL_PAGE[tab], key ~= "OPTIONS") then return end
	self:Create()
	if key == "OPTIONS" then
		if not self.frame:IsShown() then
			self.frame:Show()
			self:SelectTab(self.tab or "GEAR")
		end
		self:ToggleOptions(true)
		return
	end
	if self.frame:IsShown() and (not key or ALIASES[key] == self.tab or key == self.tab) then
		self.frame:Hide()
		return
	end
	-- la pestaña se fija antes de mostrar: la ventana única decide la página al abrirse
	if key and self.builders[ALIASES[key] or key] then self.tab = ALIASES[key] or key end
	self.frame:Show()
	self:SelectTab(key or self.tab or "GEAR") -- un solo refresco al abrir
end

function UI:CycleSpec(dir)
	local specs = ns:GetClassSpecs()
	if #specs == 0 then return end
	-- Tempo Suite: elegir la especialización la guarda para este personaje (clic derecho: automática)
	local current = ns:DetectSpec()
	local idx = 1
	for i, k in ipairs(specs) do if k == current then idx = i end end
	idx = ((idx - 1 + dir) % #specs) + 1
	self.viewSpec = nil
	ns.charDB.specOverride = specs[idx]
	ns:InvalidateContext()
	ns.Print(ns.L.SPEC .. ": " .. ns.SpecDisplayName(specs[idx]))
end

function UI:RefreshHeader(ctx, grade)
	local L = ns.L
	local classFile = ns.PlayerClass()
	classIcon(self.classTex, classFile)
	local specName = ns.SpecDisplayName(ctx.specKey)
	local txt = specName .. "  ·  " .. L.LEVEL .. " " .. ctx.level .. "  ·  " .. (ns.FLAVOR_NAMES[ns.FLAVOR] or ns.FLAVOR)
	if ctx.specSource == "manual" then txt = txt .. "  " .. ns.C("warn", "(" .. L.VIEWING .. ")") end
	self.specBtn.text:SetText(txt)
	local b = self.badge
	if grade then
		local letter, color = ns.GradeLetter(grade.score or 0)
		b.letter:SetText("|c" .. color .. letter .. "|r")
		b.nota:SetText((string.gsub(ns.Fmt(grade.nota or 0, 1), "%.", ",")) .. "/10")
		b.label:SetText(grade.notaLabel or "")
		b:Show()
	else
		b:Hide()
	end
end

function UI:ShowGradeTooltip(owner)
	local grade = self.lastGrade
	if not grade then return end
	local L = ns.L
	GameTooltip:SetOwner(owner, "ANCHOR_BOTTOMLEFT")
	GameTooltip:AddLine(L.GRADE .. ": " .. (string.gsub(ns.Fmt(grade.nota or 0, 1), "%.", ",")) .. "/10 (" .. (grade.notaLabel or "") .. ")", 1, 0.82, 0)
	for _, p in ipairs(grade.parts or {}) do
		GameTooltip:AddDoubleLine(p.label, ns.Fmt(p.value, 1) .. "/" .. p.max, 0.8, 0.8, 0.8, 1, 1, 1)
	end
	GameTooltip:Show()
end

-- Pone una pestaña dentro de una página de la ventana única (holder) y la rellena
function UI:AttachPage(key, holder)
	self:Create()
	key = ALIASES[key] or key
	if not self.builders[key] then return nil end
	local page = pageFor(key)
	page:SetParent(holder)
	page:ClearAllPoints()
	page:SetAllPoints(holder)
	page:Show()
	self.attached, self.attachedKey = page, key
	self.tab = key
	if ns.db then ns.db.lastTab = key end
	self:RefreshAttached()
	return page
end

function UI:RefreshAttached()
	local page = self.attached
	if not (page and page:IsVisible()) then return end
	local ctx = self:Context()
	if not ctx then return end
	local ok, grade = pcall(ns.ComputeGrade, ns, ctx)
	if not ok then grade = nil end
	self.lastGrade = grade
	local fn = self.refreshers[self.attachedKey]
	if fn then
		local ok2, err = pcall(fn, page, ctx, grade)
		if not ok2 and ns.debug then ns.Print(self.attachedKey, err) end
	end
end

function UI:Refresh()
	if self.attached and self.attached:IsVisible() then self:RefreshAttached() end
	if not self.frame or not self.frame:IsShown() then return end
	local ctx = self:Context()
	if not ctx then return end
	local ok, grade = pcall(ns.ComputeGrade, ns, ctx)
	if not ok then grade = nil end
	self.lastGrade = grade
	self:RefreshHeader(ctx, grade)
	local key = self.tab
	for k, b in pairs(self.tabButtons) do b:SetSelected(k == key) end
	local page = pageFor(key)
	page:Show()
	local fn = self.refreshers[key]
	if fn then
		local ok2, err = pcall(fn, page, ctx, grade)
		if not ok2 and ns.debug then ns.Print(key, err) end
	end
end

---------------------------------------------------------------------------
-- Opciones (ventanita bajo el engranaje)
---------------------------------------------------------------------------
-- Opciones de GearAdvisor: { clave en ns.db, texto, qué hacer al cambiarla }
function UI.OptionItems()
	local L = ns.L
	return {
		{ "tooltip", L.OPT_TOOLTIP }, { "tooltipCard", L.OPT_CARD }, { "tooltipSource", L.OPT_SOURCE },
		{ "allSpecs", L.OPT_ALL_SPECS }, { "lootAlerts", L.OPT_ALERTS }, { "itemScore", L.OPT_ITEMSCORE },
		{ "bagArrows", L.OPT_BAG_ARROWS, function() if ns.Upgrades then ns.Upgrades:Wipe() ns.Upgrades:RefreshAll() end end },
		{ "gemAdvice", L.OPT_GEM_ADVICE }, { "talentAdvice", L.OPT_TAL },
		{ "auctionPanel", L.OPT_AUCTION, function() if ns.Auction and ns.Auction.open then ns.Auction:Refresh() end end },
		{ "inspectTooltip", L.OPT_INSPECT }, { "charFrame", L.OPT_CHARFRAME, function() ns.Safe(ns.Inspect.RefreshCharacterFrame, ns.Inspect) end },
	}
end

-- Cambiar una opción (casilla de la ventana o página Opciones de la ventana única)
function UI.SetOption(item, v)
	ns.db[item[1]] = v
	if ns.Wipe and ns.CompareCacheWipe then ns.CompareCacheWipe() end
	if item[3] then item[3](v) end
end

-- Volver a poner la ventana suelta en el centro
function UI.ResetPosition()
	ns.db.framePos = nil
	if UI.frame then
		UI.frame:ClearAllPoints()
		UI.frame:SetPoint("CENTER")
	end
end

function UI:ToggleOptions(forceShow)
	local L = ns.L
	if not self.opts then
		local o = CreateFrame("Frame", nil, self.frame)
		o:SetSize(270, 378)
		o:SetPoint("TOPRIGHT", self.frame, "TOPRIGHT", -8, -HEADER_H)
		o:SetFrameLevel(self.frame:GetFrameLevel() + 20)
		W.Fill(o, { 0.08, 0.08, 0.1, 0.98 })
		W.Border(o, { 0.35, 0.35, 0.4, 1 })
		o:EnableMouse(true)
		o.checks = {}
		for i, it in ipairs(UI.OptionItems()) do
			local cb = W.Check(o, it[2], function(v) UI.SetOption(it, v) end)
			cb:SetPoint("TOPLEFT", 10, -10 - (i - 1) * 26)
			cb.key = it[1]
			o.checks[#o.checks + 1] = cb
		end
		local lang = W.Button(o, "", 110, 22)
		lang:SetPoint("BOTTOMLEFT", 12, 12)
		lang:SetScript("OnClick", function()
			ns.db.lang = (ns.lang == "en") and "es" or "en"
			ns:ApplyLanguage()
			ns.Print(ns.L.RELOAD_HINT)
			o.lang:SetLabel(ns.lang == "en" and "Español" or "English")
		end)
		o.lang = lang
		local reset = W.Button(o, L.RESET_POS, 100, 22)
		reset:SetPoint("BOTTOMRIGHT", -12, 12)
		reset:SetStyle("off")
		reset:SetScript("OnClick", function() UI.ResetPosition() end)
		o:Hide()
		self.opts = o
	end
	local o = self.opts
	if o:IsShown() and not forceShow then o:Hide() return end
	for _, cb in ipairs(o.checks) do cb:SetChecked(ns.db[cb.key] and true or false) end
	o.lang:SetLabel(ns.lang == "en" and "Español" or "English")
	o:Show()
end

---------------------------------------------------------------------------
-- Pestaña "Equipo": muñeco con estado de cada ranura, nota, prioridad y mejoras en bolsas
---------------------------------------------------------------------------
local LEFT = { 1, 2, 3, 15, 5, 9, 16, 17 }
local RIGHT = { 10, 6, 7, 8, 11, 12, 13, 14 }
local ROW_H = 41

local function slotButton(page, slot, col, row)
	local b = W.Icon(page, 34)
	b:SetPoint("TOPLEFT", page, "TOPLEFT", 4 + (col - 1) * 196, -2 - (row - 1) * ROW_H)
	b.slot = slot
	b.name = W.Text(page, 12, COL.white)
	b.name:SetPoint("TOPLEFT", b, "TOPRIGHT", 6, -3)
	b.name:SetWidth(150)
	b.sub = W.Text(page, 11, COL.grey)
	b.sub:SetPoint("TOPLEFT", b.name, "BOTTOMLEFT", 0, -3)
	b.sub:SetWidth(150)
	b.mark = b:CreateTexture(nil, "OVERLAY")
	b.mark:SetSize(14, 14)
	b.mark:SetPoint("TOPRIGHT", 5, 5)
	b.ilvl = W.Text(b, 10, COL.white, "RIGHT", "OUTLINE")
	b.ilvl:SetPoint("BOTTOMRIGHT", -2, 2)
	b:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		if self.upgrade and IsShiftKeyDown and IsShiftKeyDown() then
			GameTooltip:SetHyperlink(self.upgrade.data.link)
		elseif GetInventoryItemLink("player", self.slot) then
			GameTooltip:SetInventoryItem("player", self.slot)
		else
			GameTooltip:SetText(ns.SlotName(self.slot))
		end
		if self.upgrade then GameTooltip:AddLine(ns.L.SHIFT_SEE_UPGRADE, 0.6, 0.6, 0.6) end
		if ns.Loot:Mode() then GameTooltip:AddLine(ns.L.CLICK_PLAN, 0.3, 1, 0.4) end
		GameTooltip:Show()
	end)
	b:SetScript("OnLeave", function() GameTooltip:Hide() end)
	b:SetScript("OnClick", function(self)
		local link = GetInventoryItemLink("player", self.slot)
		if W.HandleItemClick(link) then return end
		-- Clic normal: las mejores piezas a tu alcance para esta ranura (pestaña Jefes > Plan)
		if ns.Loot:Mode() then
			UI.pendingPlanSlot = self.slot
			UI:SelectTab("BOSSES")
		end
	end)
	page.slots[#page.slots + 1] = b
	return b
end

local function buildGear(page)
	local L = ns.L
	page.slots = {}
	for i, s in ipairs(LEFT) do slotButton(page, s, 1, i) end
	for i, s in ipairs(RIGHT) do slotButton(page, s, 2, i) end
	if ns.HasRangedSlot() then slotButton(page, 18, 2, #RIGHT + 1) end

	local x0 = 410
	-- Nivel de objeto
	local il = W.Text(page, 28, COL.white, "LEFT", "OUTLINE")
	il:SetPoint("TOPLEFT", page, "TOPLEFT", x0, -2)
	page.ilvl = il
	local ilLabel = W.Text(page, 11, COL.grey)
	ilLabel:SetPoint("TOPLEFT", il, "BOTTOMLEFT", 0, -2)
	page.ilvlLabel = ilLabel

	-- Partes de la nota (barras)
	page.parts = {}
	for i = 1, 5 do
		local lbl = W.Text(page, 11, COL.grey)
		lbl:SetPoint("TOPLEFT", page, "TOPLEFT", x0 + 160, -4 - (i - 1) * 15)
		lbl:SetWidth(100)
		local bar = W.Bar(page, 80, 6)
		bar:SetPoint("LEFT", lbl, "RIGHT", 4, 0)
		page.parts[i] = { lbl = lbl, bar = bar }
	end

	-- Prioridad de estadísticas (al pasar el ratón: de dónde salen los pesos)
	local prBtn = CreateFrame("Button", nil, page)
	prBtn:SetPoint("TOPLEFT", page, "TOPLEFT", x0, -82)
	prBtn:SetSize(200, 18)
	local pr = W.Text(prBtn, 13, COL.gold)
	pr:SetPoint("LEFT")
	pr:SetText(L.PRIORITY .. "  |TInterface\\FriendsFrame\\InformationIcon:13:13|t")
	prBtn:SetScript("OnEnter", function(self)
		local ctx = UI:Context()
		if not ctx then return end
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:AddLine(ns.SpecDisplayName(ctx.specKey), 1, 0.82, 0)
		local srcKey = string.upper(ctx.weightSource or "guide")
		if srcKey == "PROVISIONAL" and ns.FLAVOR == "FOREVER" and not ctx.def.dynamic then srcKey = "FOREVER" end
		GameTooltip:AddLine(ns.L["SRC_W_" .. srcKey], 1, 1, 1, true)
		if ctx.levelingWeights then GameTooltip:AddLine(ns.L.SRC_W_LEVELING, 0.45, 0.8, 1, true) end
		local best = ns.BEST_RACE and ns.BEST_RACE[ns.FLAVOR] and ns.BEST_RACE[ns.FLAVOR][ctx.classFile]
		if best then GameTooltip:AddLine(ns.L.BEST_RACE .. ": " .. best, 0.8, 0.8, 0.8, true) end
		local racial = ctx.racial and ctx.racial.text
		if racial then GameTooltip:AddLine(ns.L.YOUR_RACIAL .. ": " .. racial, 0.6, 0.62, 0.68, true) end
		local note = ns.GetSpecNote and ns.GetSpecNote(ctx.specKey)
		if note then
			if note.src and note.src ~= "" then GameTooltip:AddLine(note.src, 0.6, 0.8, 1, true) end
			if note.note and note.note ~= "" then GameTooltip:AddLine(note.note, 0.8, 0.8, 0.8, true) end
		end
		if ctx.dr and next(ctx.dr) then GameTooltip:AddLine(ns.L.DR_NOTE, 0.7, 0.7, 0.7, true) end
		GameTooltip:Show()
	end)
	prBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
	page.prio = {}
	for i = 1, 7 do
		local row = {}
		row.name = W.Text(page, 12, COL.white)
		row.name:SetPoint("TOPLEFT", page, "TOPLEFT", x0, -104 - (i - 1) * 19)
		row.name:SetWidth(120)
		row.bar = W.Bar(page, 130, 8)
		row.bar:SetPoint("LEFT", row.name, "RIGHT", 6, 0)
		row.val = W.Text(page, 11, COL.grey)
		row.val:SetPoint("LEFT", row.bar, "RIGHT", 6, 0)
		row.val:SetWidth(88)
		page.prio[i] = row
	end

	-- Mejoras en las bolsas
	local up = W.Text(page, 13, COL.gold)
	up:SetPoint("TOPLEFT", page, "TOPLEFT", x0, -248)
	up:SetText(L.BAG_UPGRADES)
	page.upEmpty = W.Text(page, 11, COL.grey)
	page.upEmpty:SetPoint("TOPLEFT", up, "BOTTOMLEFT", 0, -8)
	page.ups = {}
	for i = 1, 8 do
		local b = W.Icon(page, 36)
		b:SetPoint("TOPLEFT", page, "TOPLEFT", x0 + (i - 1) * 44, -270)
		b.pct = W.Text(page, 11, COL.good, "CENTER")
		b.pct:SetPoint("TOP", b, "BOTTOM", 0, -2)
		b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
		b:SetScript("OnEnter", function(self)
			if not self.res then return end
			W.ShowItemTooltip(self, self.res.data.link)
			GameTooltip:AddLine(ns.L.RIGHT_CLICK_EQUIP, 0.6, 0.6, 0.6)
			GameTooltip:Show()
		end)
		b:SetScript("OnLeave", function() GameTooltip:Hide() end)
		b:SetScript("OnClick", function(self, button)
			if not self.res then return end
			if button == "RightButton" then
				if API.InCombat() then ns.Print(ns.L.IN_COMBAT) return end
				if API.EquipItemByName then ns.Safe(API.EquipItemByName, self.res.data.link) end
			else
				W.HandleItemClick(self.res.data.link)
			end
		end)
		page.ups[i] = b
	end

	-- Consejos (cortos)
	local tips = W.Text(page, 13, COL.gold)
	tips:SetPoint("TOPLEFT", page, "TOPLEFT", x0, -332)
	tips:SetText(L.TIPS)
	page.tips = {}
	for i = 1, 4 do
		local t = W.Text(page, 11, COL.white)
		t:SetPoint("TOPLEFT", page, "TOPLEFT", x0, -350 - (i - 1) * 18)
		t:SetWidth(UI.CONTENT_W - x0 - 4)
		page.tips[i] = t
	end
end

local function statValueText(e, ctx)
	local cap = ctx.capByStat[e.stat]
	if cap and cap.displayCap then
		return ns.Fmt(cap.displayHave or 0, 1) .. "/" .. ns.Fmt(cap.displayCap, 1) .. (cap.unitText or "")
	end
	return ""
end

local function refreshGear(page, ctx, grade)
	local L = ns.L
	-- Mejoras en bolsas (una por ranura, la mejor)
	local ups = ns:ScanBags(ctx) or {}
	local bySlot = {}
	for _, r in ipairs(ups) do
		if r.slot and not bySlot[r.slot] then bySlot[r.slot] = r end
	end
	local avg = grade and grade.avgIlvl or 0
	-- Ranuras que deberían ir encantadas al nivel máximo en esta versión
	local enchantable = {}
	for _, s2 in ipairs(ns.ENCHANT_SLOTS and ns.ENCHANT_SLOTS[ns.FLAVOR] or {}) do enchantable[s2] = true end

	for _, b in ipairs(page.slots) do
		local data = ns:GetEquipped(b.slot)
		local link = GetInventoryItemLink("player", b.slot)
		local tex = GetInventoryItemTexture and GetInventoryItemTexture("player", b.slot)
		b.upgrade = bySlot[b.slot]
		if link then
			b.icon:SetTexture(tex or (data and data.icon) or W.TEX_QUESTION)
			b.icon:SetDesaturated(false)
			local q = data and data.quality or (GetInventoryItemQuality and GetInventoryItemQuality("player", b.slot))
			W.SetQuality(b, q)
			b.name:SetText(data and data.name or ns.SlotName(b.slot))
			b.name:SetTextColor(W.QualityColor(q))
			local ilvl = data and data.ilvl or 0
			b.ilvl:SetText(ilvl > 0 and math.floor(ilvl + 0.5) or "")
			-- Estado de la pieza: durabilidad, encantamiento y gemas
			local dur, durMax
			if GetInventoryItemDurability then dur, durMax = ns.Safe(GetInventoryItemDurability, b.slot) end
			dur, durMax = tonumber(dur), tonumber(durMax)
			local repair = durMax and durMax > 0 and dur and (dur / durMax) < 0.25
			local noEnchant = ctx.isMax and ctx.isCurrentLevel and enchantable[b.slot] and data and (data.enchant or 0) == 0
			local emptyGem = data and (data.sockets or 0) > (data.gems or 0)
			if b.upgrade then
				b.mark:SetTexture(W.TEX_UP)
				b.mark:SetDesaturated(true)
				b.mark:SetVertexColor(0.3, 1, 0.35)
				b.mark:Show()
				local p = b.upgrade.pct
				b.sub:SetText(ns.C("good", L.UPGRADE_IN_BAGS .. (p and (" +" .. ns.Fmt(p, 1) .. "%") or "")))
			elseif repair or noEnchant or emptyGem then
				b.mark:SetTexture(W.TEX_WAIT)
				b.mark:SetDesaturated(false)
				b.mark:SetVertexColor(1, 1, 1)
				b.mark:Show()
				if repair then
					b.sub:SetText(ns.C("bad", string.format(L.REPAIR, math.floor(100 * dur / durMax))))
				elseif noEnchant then
					b.sub:SetText(ns.C("warn", L.NO_ENCHANT .. (emptyGem and (" · " .. L.EMPTY_GEM) or "")))
				else
					b.sub:SetText(ns.C("warn", L.EMPTY_GEM))
				end
			elseif ctx.isMax and avg > 0 and ilvl > 0 and ilvl < avg - (ns.FLAVOR == "RETAIL" and 12 or 8) then
				b.mark:SetTexture(W.TEX_WAIT)
				b.mark:SetDesaturated(false)
				b.mark:SetVertexColor(1, 1, 1)
				b.mark:Show()
				b.sub:SetText(ns.C("warn", L.WEAK_SLOT))
			else
				b.mark:Hide()
				b.sub:SetText(ns.SlotName(b.slot))
			end
		else
			b.icon:SetTexture(W.TEX_QUESTION)
			b.icon:SetDesaturated(true)
			W.SetQuality(b, nil)
			b.ilvl:SetText("")
			b.name:SetText(ns.SlotName(b.slot))
			W.SetColor(b.name, COL.dim)
			local optional = (b.slot == 17 and ctx.def.weapon == "2H") or b.slot == 18
			if b.upgrade then
				b.mark:SetTexture(W.TEX_UP); b.mark:SetDesaturated(true); b.mark:SetVertexColor(0.3, 1, 0.35); b.mark:Show()
				b.sub:SetText(ns.C("good", L.UPGRADE_IN_BAGS))
			elseif optional then
				b.mark:Hide()
				b.sub:SetText(ns.C("grey", L.EMPTY))
			else
				b.mark:SetTexture(W.TEX_NO); b.mark:SetDesaturated(false); b.mark:SetVertexColor(1, 1, 1); b.mark:Show()
				b.sub:SetText(ns.C("bad", L.EMPTY))
			end
		end
	end

	-- Nivel de objeto y partes de la nota
	page.ilvl:SetText(avg > 0 and ns.Fmt(avg, 1) or "-")
	local target = grade and grade.ilvlTarget
	local score, _, _, quality = ns.Score.Unit("player")
	page.ilvlLabel:SetText(L.ILVL_SHORT .. (target and (" · " .. L.TARGET .. " " .. target) or "")
		.. (score > 0 and ("  ·  " .. L.SCORE .. " " .. ns.Score.Text(score, quality)) or ""))
	for i, row in ipairs(page.parts) do
		local p = grade and grade.parts and grade.parts[i]
		if p then
			row.lbl:SetText(p.label)
			local frac = (p.max > 0) and (p.value / p.max) or 0
			row.bar:SetValue(frac, (frac >= 0.85 and COL.good) or (frac >= 0.6 and COL.warn) or COL.bad)
			row.lbl:Show(); row.bar:Show()
		else
			row.lbl:Hide(); row.bar:Hide()
		end
	end

	-- Prioridad: barra relativa al mejor peso; las de tope muestran tu valor / el tope
	local list = ns:GetStatPriority(ctx, #page.prio) or {}
	local maxW = list[1] and list[1].w or 1
	for i, row in ipairs(page.prio) do
		local e = list[i]
		if e then
			row.name:SetText(ns.StatName(e.stat))
			local cap = ctx.capByStat[e.stat]
			if cap and cap.cap and cap.cap > 0 then
				local frac = (cap.have or 0) / cap.cap
				row.bar:SetValue(frac, frac >= 0.995 and COL.good or COL.warn)
			else
				row.bar:SetValue(maxW > 0 and e.w / maxW or 0, COL.accent)
			end
			row.val:SetText(statValueText(e, ctx))
			row.name:Show(); row.bar:Show(); row.val:Show()
		else
			row.name:Hide(); row.bar:Hide(); row.val:Hide()
		end
	end

	-- Iconos de mejoras
	local shown = 0
	for i, b in ipairs(page.ups) do
		local r = ups[i]
		b.res = r
		if r then
			shown = shown + 1
			b.icon:SetTexture(r.data.icon or W.TEX_QUESTION)
			W.SetQuality(b, r.data.quality)
			b.pct:SetText(r.pct and ("+" .. ns.Fmt(r.pct, 1) .. "%") or L.NEW)
			b:Show(); b.pct:Show()
		else
			b:Hide(); b.pct:Hide()
		end
	end
	page.upEmpty:SetText(shown == 0 and L.NO_BAG_UPGRADES or "")

	-- Consejos
	local tips = grade and grade.tips or {}
	for i, t in ipairs(page.tips) do
		local s = tips[i]
		t:SetText(s and ("- " .. s) or "")
	end
end

UI:RegisterTab("GEAR", buildGear, refreshGear)
