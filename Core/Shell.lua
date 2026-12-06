-- Tempo Suite - Core/Shell.lua
-- Ventana única: todas las ventanas de la suite dentro de una sola, con barra lateral.
--
-- Cómo funciona: cada página de la barra lateral es nativa (Inicio) o "encaja" una ventana que
-- ya existe (GearAdvisor, Comparar, Talentos, Diario, Quest Radar, Tempo...). Al encajarla se
-- le cambia el padre al área de contenido, se le quitan el botón de cerrar y la sombra, y al
-- arrastrarla se mueve la ventana única. Al salir de la página se le devuelve todo tal cual.
-- Da igual cómo se abra una ventana (comando, atajo, menú, otro módulo): si la ventana única
-- está activada, aparece dentro de ella en su página.
local _, TS = ...
local API = TS.API

local Shell = { pages = {}, list = {}, byFrame = {}, resolvers = {}, mounted = {}, watched = {}, native = {} }
TS.Shell = Shell

local W, H = 1180, 680
local SIDE_W, HEAD_H, PAD, PAGE_HEAD = 214, 62, 10, 50
local NAV_H = 26
Shell.W, Shell.H = W, H
Shell.CONTENT_W = W - SIDE_W - PAD * 2
Shell.CONTENT_H = H - HEAD_H - PAD
Shell.VIEW_H = Shell.CONTENT_H - PAD - PAGE_HEAD -- alto útil bajo el título de cada página (548)

local UI, C -- kit de interfaz de la suite (QuestRadar/Widgets.lua)

local function cfg()
	local s = TS.db and TS.db.suite
	if s and type(s.shell) ~= "table" then s.shell = { enabled = true, page = "HOME", scale = 1 } end
	return s and s.shell or {}
end
Shell.Config = cfg

function Shell:Enabled()
	return cfg().enabled ~= false and TS.QR and TS.QR.UI ~= nil
end

local function Norm(s)
	s = tostring(s or ""):lower()
	for a, b in pairs({ ["á"] = "a", ["é"] = "e", ["í"] = "i", ["ó"] = "o", ["ú"] = "u", ["ñ"] = "n", ["ü"] = "u" }) do s = s:gsub(a, b) end
	return s
end

---------------------------------------------------------------------------
-- Registro de páginas
--   key, group, order, label, icon, tip, desc (subtítulo bajo el título de la página)
--   frames  = { "NombreVentana", ... } -> encaja esas ventanas (la primera es la principal)
--   crop    = { NombreVentana = píxeles } -> recorta la parte de arriba (título, pestañas propias)
--   scale   = escala de las ventanas encajadas (si no caben)
--   open    = función que abre la ventana principal (y lo que haga falta)
--   build   = función(parent) -> marco de una página nativa;  refresh = función(marco)
--   heading = función() -> título de la página (si cambia, p. ej. el saludo de Inicio)
--   badge   = función() -> número o texto corto (o nil)
--   available = función() -> false para ocultarla (módulo apagado)
---------------------------------------------------------------------------
--   redirect = { "NombreVentana", ... } -> (páginas nativas) si esa ventana antigua se abre por otro
--              camino, se cierra y se abre esta página en su lugar
--   popout  = función que abre la página fuera de la ventana única ("Ventanas sueltas")
function Shell:Register(def)
	local old = self.pages[def.key]
	self.pages[def.key] = def
	if old then
		-- una página nativa sustituye a la antigua con la misma clave
		for i, d in ipairs(self.list) do if d == old then self.list[i] = def end end
		for name, info in pairs(self.byFrame) do if info.page == def.key then self.byFrame[name] = nil end end
		if self.native and self.native[def.key] then self.native[def.key]:Hide() self.native[def.key] = nil end
	else
		self.list[#self.list + 1] = def
	end
	for i, name in ipairs(def.frames or {}) do
		if not self.byFrame[name] then self.byFrame[name] = { page = def.key, secondary = i > 1 } end
	end
	for _, name in ipairs(def.redirect or {}) do
		if not self.byFrame[name] then self.byFrame[name] = { page = def.key } end
	end
	if self.frame then self:BuildNav() end
end

-- Para ventanas compartidas por varias páginas (pestañas propias: GearAdvisor, Diario, Tempo)
function Shell:Resolver(name, fn) self.resolvers[name] = fn end

local function available(def)
	if not def then return false end
	if def.available then
		local ok, v = pcall(def.available)
		return ok and v ~= false
	end
	return true
end

-- ¿La página es nativa (dibujada por la suite) y está disponible?
function Shell:IsNative(key)
	local def = self.pages[key]
	return def ~= nil and def.build ~= nil and not def.frames
end

-- Los comandos y botones antiguos pasan por aquí: si la ventana única está encendida y la página es
-- nativa, la abre (o la cierra si ya estaba) y devuelve true; si no, false y sigue el camino de siempre
function Shell:Route(key, toggle)
	if not (self:Enabled() and self:IsNative(key) and available(self.pages[key])) then return false end
	if toggle then self:Toggle(key) else self:Open(key) end
	return true
end

local function pageHas(page, name)
	for _, n in ipairs(page and page.frames or {}) do if n == name then return true end end
	return false
end

---------------------------------------------------------------------------
-- Vigilar las ventanas: se avisan al crearse (SUITE_WINDOW) y al cambiar de pestaña (SUITE_WINDOW_TAB)
---------------------------------------------------------------------------
function Shell:Watch(name, f)
	if not f or self.watched[f] then return end
	if not (self.byFrame[name] or self.resolvers[name]) then return end
	self.watched[f] = name
	f:HookScript("OnShow", function(frame) Shell:OnFrameShown(frame) end)
	f:HookScript("OnHide", function(frame) Shell:OnFrameHidden(frame) end)
end
TS:Listen("SUITE_WINDOW", function(name, f) Shell:Watch(name, f) end, "CORE")
TS:Listen("SUITE_WINDOW_TAB", function(_, f) Shell:OnFrameTab(f) end, "CORE")

function Shell:PageForFrame(f)
	local name = self.watched[f]
	if not name then return nil end
	local r = self.resolvers[name]
	if r then
		local ok, key = pcall(r, f)
		if ok and key then return key end
	end
	local info = self.byFrame[name]
	return info and info.page, info and info.secondary
end

function Shell:OnFrameShown(f)
	if self.busy or self.mounted[f] or not self:Enabled() then return end
	local key, secondary = self:PageForFrame(f)
	if not key then return end
	if self:IsNative(key) then
		-- ventana antigua de una página que ya es nativa: se cierra y se abre la página
		self.busy = true
		f:Hide()
		self.busy = false
		self:Open(key)
		return
	end
	if secondary and self.current == key and self.frame and self.frame:IsShown() then
		self:MountPageFrames(self.pages[key])
		return
	end
	self:Open(key, true)
end

function Shell:OnFrameHidden(f)
	if self.busy or not self.mounted[f] then return end
	local page = self.pages[self.current]
	local primary = page and page.frames and _G[page.frames[1]] == f
	if primary then
		self.frame:Hide() -- quien cerró la ventana quería cerrar (p. ej. /ga dos veces)
	else
		self.busy = true
		self:Unmount(f)
		self.busy = false
		self:Layout(page)
	end
end

-- Una ventana encajada cambió de pestaña por su cuenta (/ga jefes, /qr historial, un botón...):
-- la barra lateral la sigue
function Shell:OnFrameTab(f)
	if self.busy or not (f and self.mounted[f]) then return end
	local key = self:PageForFrame(f)
	local page = key and self.pages[key]
	if not page or key == self.current or not pageHas(page, self.watched[f]) then return end
	self.current = key
	cfg().page = key
	self:SelectNav(key)
	self:Layout(page)
	self:RefreshPageHead()
end

---------------------------------------------------------------------------
-- Encajar y desencajar ventanas
--   Se le quitan su fondo, su borde, su sombra, su logo y su botón de cerrar; se recorta su
--   barra de título (y sus pestañas, que pasan a la barra lateral) y la ventana única dibuja
--   detrás una tarjeta con su propio estilo.
---------------------------------------------------------------------------
local REGION_TYPES = { Texture = true, FontString = true, MaskTexture = true, Line = true }

local function children(f)
	local out = {}
	if not f.GetChildren then return out end
	for _, c in ipairs({ f:GetChildren() }) do
		local kind = c.GetObjectType and c:GetObjectType()
		if not REGION_TYPES[kind] then out[#out + 1] = c end
	end
	return out
end

local function cropFor(page, name)
	local c = page and page.crop
	if type(c) == "function" then
		local ok, v = pcall(c, name)
		return ok and tonumber(v) or 0
	end
	return c and tonumber(c[name]) or 0
end

function Shell:Mount(f, page)
	if self.mounted[f] then return end
	local st = { parent = f:GetParent(), points = {}, strata = f:GetFrameStrata(), level = f:GetFrameLevel(),
		scale = f:GetScale(), hidden = {} }
	for i = 1, (f:GetNumPoints() or 0) do st.points[i] = { f:GetPoint(i) } end
	st.drag, st.dragStop = f:GetScript("OnDragStart"), f:GetScript("OnDragStop")
	local name = f:GetName()
	if name and UISpecialFrames then
		for i = #UISpecialFrames, 1, -1 do
			if UISpecialFrames[i] == name then table.remove(UISpecialFrames, i) st.special = true end
		end
	end
	f:SetParent(self.view)
	f:SetScale((page and page.scale) or 1)
	f:SetFrameStrata(self.frame:GetFrameStrata())
	f:SetFrameLevel((self.view:GetFrameLevel() or 1) + 5)
	f:SetScript("OnDragStart", function() if not cfg().locked then Shell.frame:StartMoving() end end)
	f:SetScript("OnDragStop", function() Shell.frame:StopMovingOrSizing() Shell:SavePos() end)
	local function hide(o)
		if o and o.IsShown and o:IsShown() then o:Hide() st.hidden[#st.hidden + 1] = o end
	end
	hide(f.shadow)
	hide(f.logo)
	for _, c in ipairs(children(f)) do
		if c.isCloseButton then hide(c) end
		for _, gc in ipairs(children(c)) do if gc.isCloseButton then hide(gc) end end
	end
	-- Fondo y borde propios fuera: la tarjeta de la ventana única los sustituye
	if f.GetBackdrop and f.SetBackdrop then
		local bd = f:GetBackdrop()
		if bd then
			st.backdrop = bd
			st.bdColor = { f:GetBackdropColor() }
			st.bdBorder = { f:GetBackdropBorderColor() }
			f:SetBackdrop(nil)
		end
	end
	if f.GetRegions then
		for _, r in ipairs({ f:GetRegions() }) do
			if r.GetDrawLayer then
				local layer = r:GetDrawLayer()
				if layer == "BACKGROUND" or layer == "BORDER" then hide(r) end
			end
		end
	end
	if f.SetSuiteEmbedded then pcall(f.SetSuiteEmbedded, f, true) end
	self.mounted[f] = st
end

function Shell:Unmount(f, hideIt)
	local st = self.mounted[f]
	if not st then return end
	self.mounted[f] = nil
	if hideIt and f:IsShown() then f:Hide() end
	if f.SetSuiteEmbedded then pcall(f.SetSuiteEmbedded, f, false) end
	for _, o in ipairs(st.hidden) do o:Show() end
	if st.backdrop then
		f:SetBackdrop(st.backdrop)
		if st.bdColor[1] then f:SetBackdropColor(unpack(st.bdColor)) end
		if st.bdBorder[1] then f:SetBackdropBorderColor(unpack(st.bdBorder)) end
	end
	f:SetScript("OnDragStart", st.drag)
	f:SetScript("OnDragStop", st.dragStop)
	f:SetParent(st.parent or UIParent)
	f:SetScale(st.scale or 1)
	if st.strata then f:SetFrameStrata(st.strata) end
	if st.level then f:SetFrameLevel(st.level) end
	f:ClearAllPoints()
	if #st.points > 0 then
		for _, p in ipairs(st.points) do f:SetPoint(unpack(p)) end
	else
		f:SetPoint("CENTER")
	end
	if st.special and UISpecialFrames then table.insert(UISpecialFrames, f:GetName()) end
end

function Shell:MountPageFrames(page)
	if not (page and page.frames) then return end
	self.busy = true
	for _, name in ipairs(page.frames) do
		local f = _G[name]
		if f and f:IsShown() then self:Mount(f, page) end
	end
	self.busy = false
	self:Layout(page)
end

-- Tarjetas de fondo detrás de las ventanas encajadas
function Shell:Card(i)
	self.cards = self.cards or {}
	local c = self.cards[i]
	if not c then
		c = TS.Theme.Card(self.view)
		c:SetFrameLevel((self.view:GetFrameLevel() or 1) + 1)
		self.cards[i] = c
	end
	return c
end

-- Ventanas de la página una al lado de otra, centradas arriba y recortadas por arriba
function Shell:Layout(page)
	for _, c in ipairs(self.cards or {}) do c:Hide() end
	if not (page and page.frames) then return end
	local list, total = {}, 0
	for _, name in ipairs(page.frames) do
		local f = _G[name]
		if f and self.mounted[f] then
			local s = (page.scale or 1)
			if f:GetScale() ~= s then f:SetScale(s) end
			list[#list + 1] = { f = f, s = s, crop = cropFor(page, name), w = (f:GetWidth() or 0) * s }
			total = total + list[#list].w
		end
	end
	if #list == 0 then return end
	total = total + (#list - 1) * 12
	local viewH = self.view:GetHeight() or self.VIEW_H
	local x = math.max(0, math.floor((self.CONTENT_W - total) / 2))
	for i, e in ipairs(list) do
		local f = e.f
		f:ClearAllPoints()
		f:SetPoint("TOPLEFT", self.view, "TOPLEFT", x / e.s, e.crop)
		local card = self:Card(i)
		card:ClearAllPoints()
		card:SetPoint("TOPLEFT", self.view, "TOPLEFT", x, 0)
		card:SetSize(e.w, math.min(viewH, ((f:GetHeight() or 0) - e.crop) * e.s))
		card:Show()
		x = x + e.w + 12
	end
end

-- Al cambiar de página se desencaja lo que la nueva no usa (si comparten ventana, se queda)
function Shell:Leave(page, nextPage)
	if not page then return end
	self.busy = true
	if page.frames then
		for _, name in ipairs(page.frames) do
			local f = _G[name]
			if f and not pageHas(nextPage, name) then self:Unmount(f, true) end
		end
	elseif self.native[page.key] then
		self.native[page.key]:Hide()
	end
	self.busy = false
	for _, c in ipairs(self.cards or {}) do c:Hide() end
end

function Shell:UnmountAll()
	self.busy = true
	for f in pairs(self.mounted) do self:Unmount(f, true) end
	for _, n in pairs(self.native) do n:Hide() end
	self.busy = false
end

---------------------------------------------------------------------------
-- Abrir una página
---------------------------------------------------------------------------
function Shell:RefreshPageHead()
	if not self.pageTitle then return end
	local page = self.pages[self.current]
	local title = page and page.label or ""
	if page and page.heading then
		local ok, t = pcall(page.heading)
		if ok and t then title = t end
	end
	self.pageTitle:SetText(title)
	self.pageDesc:SetText(page and page.desc or "")
	self.pageIcon:SetIcon(page and page.icon)
end

function Shell:Open(key, already)
	if not self:Enabled() then return false end
	self:Build()
	local page = self.pages[key]
	if not available(page) then page = self.pages.HOME end
	if self.current and self.current ~= page.key then self:Leave(self.pages[self.current], page) end
	self.current = page.key
	cfg().page = page.key
	self:SelectNav(page.key)
	self:RefreshPageHead()
	self.busy = true
	if not self.frame:IsShown() then self.frame:Show() end
	self.busy = false
	if page.frames then
		if not already and page.open then
			self.busy = true
			local ok, err = pcall(page.open)
			self.busy = false
			if not ok then TS.Print("|cffff6650" .. tostring(err) .. "|r") end
		end
		self:MountPageFrames(page)
		local main = _G[page.frames[1]]
		self.empty:SetShown(not (main and self.mounted[main]))
	else
		self.empty:Hide()
		local n = self.native[page.key]
		if not n and page.build then
			n = page.build(self.view, self)
			self.native[page.key] = n
		end
		if n then
			n:SetAllPoints(self.view)
			n:Show()
			if page.refresh then TS.SafeCall("CORE", "ventana única", page.refresh, n) end
		end
	end
	self:Refresh()
	return true
end

function Shell:Toggle(key)
	if not self:Enabled() then return false end
	if self.frame and self.frame:IsShown() and (not key or key == self.current) then
		self.frame:Hide()
		return true
	end
	return self:Open(key or cfg().page or "HOME")
end

function Shell:Close() if self.frame then self.frame:Hide() end end

-- Sacar la página actual a su ventana de siempre y apagar la ventana única
function Shell:PopOut()
	local page = self.pages[self.current]
	cfg().enabled = false
	self.frame:Hide()
	if page and page.popout then TS.SafeCall("CORE", "ventana única", page.popout)
	elseif page and page.frames and page.open then TS.SafeCall("CORE", "ventana única", page.open) end
	TS.Print(TS.L.SH_POPPED)
end

function Shell:SetEnabled(on)
	cfg().enabled = on and true or false
	if not on and self.frame then self.frame:Hide() end
end

---------------------------------------------------------------------------
-- Construcción
---------------------------------------------------------------------------
function Shell:SavePos()
	local p, _, rp, x, y = self.frame:GetPoint(1)
	cfg().pos = { p, rp, x, y }
end

function Shell:ApplyScale(delta)
	local c = cfg()
	local s = math.max(0.65, math.min(1.3, (c.scale or 1) + (delta or 0)))
	c.scale = math.floor(s * 100 + 0.5) / 100
	self.frame:SetScale(c.scale)
	if self.scaleText then self.scaleText:SetText(math.floor(c.scale * 100 + 0.5) .. " %") end
end

local function NavButton(parent, def)
	local T = TS.Theme
	local b = CreateFrame("Button", nil, parent)
	b:SetHeight(NAV_H)
	b.def = def
	-- seleccionado: degradado dorado que se apaga hacia la derecha y barra de acento
	b.sel = b:CreateTexture(nil, "BACKGROUND")
	b.sel:SetAllPoints()
	T.Gradient(b.sel, "HORIZONTAL", { T.C.accent[1], T.C.accent[2], T.C.accent[3], 0.20 }, { T.C.accent[1], T.C.accent[2], T.C.accent[3], 0 })
	b.sel:Hide()
	b.bar = UI.Solid(b, "ARTWORK", C.accent)
	b.bar:SetPoint("TOPLEFT")
	b.bar:SetPoint("BOTTOMLEFT")
	b.bar:SetWidth(3)
	b.bar:Hide()
	b.hl = UI.Solid(b, "HIGHLIGHT", { 1, 1, 1, 0.04 })
	b.hl:SetAllPoints()
	b.tile = T.Icon(b, 20)
	b.tile:SetPoint("LEFT", 12, 0)
	b.tile:SetIcon(def.icon)
	b.tile:EnableMouse(false)
	b.icon = b.tile.tex
	b.text = UI.Font(b, 13, C.muted)
	b.text:SetPoint("LEFT", b.tile, "RIGHT", 9, 0)
	b.text:SetPoint("RIGHT", -40, 0)
	b.text:SetWordWrap(false)
	b.text:SetText(def.label)
	b.badge = T.Pill(b, "")
	b.badge:SetPoint("RIGHT", -10, 0)
	b.badge:Hide()
	b:SetScript("OnClick", function(self)
		if TS.QR.PlaySound then TS.QR.PlaySound(TS.QR.SOUNDS.click) end
		Shell:Open(self.def.key)
	end)
	b:SetScript("OnEnter", function(self)
		if not self.def.tip then return end
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText(self.def.label, 1, 0.82, 0)
		GameTooltip:AddLine(self.def.tip, 0.85, 0.85, 0.85, true)
		GameTooltip:Show()
	end)
	b:SetScript("OnLeave", function() GameTooltip:Hide() end)
	function b:SetSelected(on)
		self.sel:SetShown(on)
		self.bar:SetShown(on)
		self.text:SetTextColor(unpack(on and C.text or C.muted))
		self.tile:SetDim(false)
		self.tile:SetBorder(on and T.C.accent or T.C.border)
		self.tile.tex:SetAlpha(on and 1 or 0.75)
	end
	return b
end

local GROUPS = { { "", 0 }, { "PERSONAJE", 1 }, { "MISIONES", 2 }, { "MAZMORRAS", 3 }, { "AJUSTES", 9 } }

function Shell:BuildNav()
	local side = self.side
	for _, b in ipairs(self.navButtons or {}) do b:Hide() end
	for _, h in ipairs(self.navHeads or {}) do h:Hide() end
	self.navButtons, self.navHeads, self.navByKey = {}, {}, {}
	table.sort(self.list, function(a, b)
		local ga, gb = 99, 99
		for _, g in ipairs(GROUPS) do
			if g[1] == (a.group or "") then ga = g[2] end
			if g[1] == (b.group or "") then gb = g[2] end
		end
		if ga ~= gb then return ga < gb end
		return (a.order or 50) < (b.order or 50)
	end)
	local filter = self.filter and Norm(self.filter) or nil
	local y, lastGroup = -8, nil
	for _, def in ipairs(self.list) do
		local match = not filter or filter == "" or Norm(def.label):find(filter, 1, true)
			or (def.keywords and Norm(def.keywords):find(filter, 1, true))
		if available(def) and match then
			if (def.group or "") ~= lastGroup then
				lastGroup = def.group or ""
				if lastGroup ~= "" then
					local h = UI.Font(side, 10, TS.Theme.C.dim)
					h:SetPoint("TOPLEFT", 14, y - 8)
					h:SetText(TS.L["SH_GROUP_" .. lastGroup] or lastGroup)
					self.navHeads[#self.navHeads + 1] = h
					local ln = UI.Solid(side, "ARTWORK", TS.Theme.C.border)
					ln:SetPoint("LEFT", h, "RIGHT", 8, 0)
					ln:SetPoint("RIGHT", side, "RIGHT", -12, 0)
					ln:SetHeight(1)
					self.navHeads[#self.navHeads + 1] = ln
					y = y - 21
				end
			end
			local b = NavButton(side, def)
			b:SetPoint("TOPLEFT", 0, y)
			b:SetPoint("TOPRIGHT", 0, y)
			b:SetSelected(def.key == self.current)
			self.navButtons[#self.navButtons + 1] = b
			self.navByKey[def.key] = b
			y = y - (NAV_H + 1)
		end
	end
	self:RefreshBadges()
end

function Shell:SelectNav(key)
	for k, b in pairs(self.navByKey or {}) do b:SetSelected(k == key) end
end

function Shell:RefreshBadges()
	for _, b in pairs(self.navByKey or {}) do
		local v
		if b.def.badge then
			local ok, r = pcall(b.def.badge)
			if ok then v = r end
		end
		if v and v ~= 0 and v ~= "" then
			b.badge:Set(tostring(v))
			b.badge:Show()
		else
			b.badge:Hide()
		end
	end
end

function Shell:RefreshHeader()
	if not self.charText then return end
	local name = API.Call(UnitName, "player") or "?"
	local level = API.Call(UnitLevel, "player") or 0
	local race = API.Call(UnitRace, "player") or ""
	local className = API.Call(UnitClass, "player") or ""
	local r, g, b = TS.Theme.ClassColor("player")
	self.charName:SetText(name)
	self.charName:SetTextColor(r, g, b)
	local spec = ""
	if TS:IsActive("GA") and TS.GA.DetectSpec then
		local ok, key = pcall(TS.GA.DetectSpec, TS.GA)
		if ok and key then spec = TS.GA.SpecDisplayName(key) .. "  ·  " end
	end
	self.charText:SetText(string.format(TS.L.SH_LEVEL, level) .. "  ·  " .. spec .. race .. " " .. className)
	if self.portrait then self.portrait:Update() end
	-- Experiencia (y descansada en azul)
	local cur, max = API.Call(UnitXP, "player") or 0, API.Call(UnitXPMax, "player") or 0
	local maxLevel = API.GetMaxLevel and API.Call(API.GetMaxLevel) or (TS.GA and TS.GA.API and TS.GA.API.GetMaxLevel and TS.GA.API.GetMaxLevel())
	if max > 0 and not (maxLevel and level >= maxLevel) then
		local rested = _G.GetXPExhaustion and API.Call(_G.GetXPExhaustion) or 0
		self.xpBar:Show()
		self.xpBar:SetValue(cur / max)
		self.xpBar:SetExtra(math.min(1, (cur + (rested or 0)) / max))
		local pct = (string.format("%.1f %%", cur / max * 100):gsub("%.", ","))
		self.xpText:SetText(pct .. ((rested or 0) > 0 and ("  |cff6f9bff+" .. (rested >= 1000 and (math.floor(rested / 100) / 10 .. "k") or rested) .. "|r") or ""))
	else
		self.xpBar:Hide()
		self.xpText:SetText(TS.L.SH_H_MAXLEVEL or "")
	end
end

function Shell:Refresh()
	self:RefreshHeader()
	self:RefreshPageHead()
	self:RefreshBadges()
	local page = self.pages[self.current]
	local n = page and self.native[page.key]
	if n and n:IsShown() and page.refresh then TS.SafeCall("CORE", "ventana única", page.refresh, n) end
end

function Shell:Build()
	if self.frame then return self.frame end
	UI = TS.QR.UI
	C = UI.C
	local L = TS.L
	local c = cfg()
	local f = CreateFrame("Frame", "TempoSuiteShell", UIParent, "BackdropTemplate")
	f:SetSize(W, H)
	f:SetFrameStrata("HIGH")
	f:SetToplevel(true)
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:EnableMouse(true)
	UI.Backdrop(f, { C.bg[1], C.bg[2], C.bg[3], 1 }, C.border) -- opaca: que no se vea nada por detrás
	if c.pos then f:SetPoint(c.pos[1], UIParent, c.pos[2], c.pos[3], c.pos[4]) else f:SetPoint("CENTER") end
	f:SetScale(c.scale or 1)
	tinsert(UISpecialFrames, "TempoSuiteShell")
	local shadow = f:CreateTexture(nil, "BACKGROUND", nil, -8)
	shadow:SetTexture(TS.MEDIA .. "glow")
	shadow:SetVertexColor(0, 0, 0, 0.65)
	shadow:SetPoint("TOPLEFT", -70, 70)
	shadow:SetPoint("BOTTOMRIGHT", 70, -70)
	self.frame = f

	-- Cabecera (arrastrar para mover)
	local head = CreateFrame("Frame", nil, f)
	head:SetPoint("TOPLEFT", 1, -1)
	head:SetPoint("TOPRIGHT", -1, -1)
	head:SetHeight(HEAD_H - 1)
	head:EnableMouse(true)
	head:RegisterForDrag("LeftButton")
	head:SetScript("OnDragStart", function() if not cfg().locked then f:StartMoving() end end)
	head:SetScript("OnDragStop", function() f:StopMovingOrSizing() Shell:SavePos() end)
	local T = TS.Theme
	T.GradientFill(head, "BACKGROUND", "VERTICAL", T.C.side, T.C.bg2)
	local line = UI.Solid(f, "ARTWORK", C.border)
	line:SetPoint("TOPLEFT", 1, -HEAD_H)
	line:SetPoint("TOPRIGHT", -1, -HEAD_H)
	line:SetHeight(1)
	-- Marca, sobre la barra lateral
	local logo = head:CreateTexture(nil, "ARTWORK")
	logo:SetTexture(TS.MEDIA .. "logo")
	logo:SetSize(34, 34)
	logo:SetPoint("LEFT", 14, 0)
	local title = UI.Font(head, 16, C.accent)
	title:SetPoint("TOPLEFT", logo, "TOPRIGHT", 9, -2)
	title:SetText(TS.TITLE_PLAIN or "Tempo Suite")
	local ver = UI.Font(head, 10, T.C.dim)
	ver:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -3)
	ver:SetText("v" .. tostring(TS.VERSION))
	local vsep = UI.Solid(head, "ARTWORK", C.border)
	vsep:SetPoint("TOPLEFT", SIDE_W, -10)
	vsep:SetPoint("BOTTOMLEFT", SIDE_W, 10)
	vsep:SetWidth(1)
	-- Tu personaje: retrato, nombre en el color de tu clase y barra de experiencia
	self.portrait = T.Portrait(head, 40)
	self.portrait:SetPoint("LEFT", SIDE_W + 16, 0)
	self.charName = UI.Font(head, 15, C.text)
	self.charName:SetPoint("TOPLEFT", self.portrait, "TOPRIGHT", 12, 1)
	self.charText = UI.Font(head, 11, C.muted)
	self.charText:SetPoint("LEFT", self.charName, "RIGHT", 10, -1)
	self.xpBar = T.Bar(head, 7)
	self.xpBar:SetPoint("TOPLEFT", self.charName, "BOTTOMLEFT", 0, -7)
	self.xpBar:SetWidthFixed(260)
	self.xpBar.left:Hide()
	self.xpBar.right:Hide()
	self.xpText = UI.Font(head, 10, C.muted)
	self.xpText:SetPoint("LEFT", self.xpBar, "RIGHT", 8, 0)

	local close = UI.CloseButton(head, function() f:Hide() end)
	close:SetPoint("RIGHT", -10, 0)
	local pop = UI.Button(head, L.SH_POPOUT, 112, function() Shell:PopOut() end)
	pop:SetPoint("RIGHT", close, "LEFT", -8, 0)
	pop:HookScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
		GameTooltip:SetText(L.SH_POPOUT, 1, 0.82, 0)
		GameTooltip:AddLine(L.SH_POPOUT_TIP, 0.85, 0.85, 0.85, true)
		GameTooltip:Show()
	end)
	pop:HookScript("OnLeave", function() GameTooltip:Hide() end)
	local plus = UI.Button(head, "+", 26, function() Shell:ApplyScale(0.05) end)
	plus:SetPoint("RIGHT", pop, "LEFT", -12, 0)
	self.scaleText = UI.Font(head, 11, C.muted)
	self.scaleText:SetPoint("RIGHT", plus, "LEFT", -6, 0)
	self.scaleText:SetJustifyH("RIGHT")
	local minus = UI.Button(head, "-", 26, function() Shell:ApplyScale(-0.05) end)
	minus:SetPoint("RIGHT", self.scaleText, "LEFT", -6, 0)
	self.scaleText:SetText(math.floor((c.scale or 1) * 100 + 0.5) .. " %")
	local search = UI.EditBox(head, 190, L.SH_SEARCH, function(text)
		Shell.filter = text
		Shell:BuildNav()
	end)
	search:SetPoint("RIGHT", minus, "LEFT", -16, 0)
	search:SetScript("OnEnterPressed", function(self)
		local first = Shell.navButtons and Shell.navButtons[1]
		self:ClearFocus()
		if first then Shell:Open(first.def.key) end
	end)
	self.search = search

	-- Barra lateral
	local side = CreateFrame("Frame", nil, f)
	side:SetPoint("TOPLEFT", 1, -HEAD_H - 1)
	side:SetPoint("BOTTOMLEFT", 1, 1)
	side:SetWidth(SIDE_W)
	side:EnableMouse(true)
	side:RegisterForDrag("LeftButton")
	side:SetScript("OnDragStart", function() if not cfg().locked then f:StartMoving() end end)
	side:SetScript("OnDragStop", function() f:StopMovingOrSizing() Shell:SavePos() end)
	T.GradientFill(side, "BACKGROUND", "VERTICAL", T.C.bg, T.C.side)
	local sline = UI.Solid(f, "ARTWORK", C.border)
	sline:SetPoint("TOPLEFT", SIDE_W + 1, -HEAD_H - 1)
	sline:SetPoint("BOTTOMLEFT", SIDE_W + 1, 1)
	sline:SetWidth(1)
	self.side = side
	local hint = UI.Font(side, 10, C.muted)
	hint:SetPoint("BOTTOMLEFT", 14, 12)
	hint:SetPoint("RIGHT", -12, 0)
	hint:SetWordWrap(true)
	hint:SetText(L.SH_HINT)

	-- Contenido: título de la página arriba y, debajo, el área donde va cada página (recorta lo que sobre)
	local content = CreateFrame("Frame", nil, f)
	content:SetPoint("TOPLEFT", SIDE_W + PAD + 1, -HEAD_H - PAD)
	content:SetSize(self.CONTENT_W, self.CONTENT_H - PAD)
	self.content = content
	-- Banda de la página: degradado dorado que se apaga, icono grande, título y descripción
	local band = content:CreateTexture(nil, "BACKGROUND")
	band:SetPoint("TOPLEFT", 0, 0)
	band:SetPoint("TOPRIGHT", 0, 0)
	band:SetHeight(PAGE_HEAD - 8)
	T.Gradient(band, "HORIZONTAL", { T.C.accent[1], T.C.accent[2], T.C.accent[3], 0.10 }, { T.C.accent[1], T.C.accent[2], T.C.accent[3], 0 })
	local bandLine = content:CreateTexture(nil, "ARTWORK")
	bandLine:SetPoint("TOPLEFT", band, "BOTTOMLEFT")
	bandLine:SetPoint("TOPRIGHT", band, "BOTTOMRIGHT")
	bandLine:SetHeight(1)
	T.Gradient(bandLine, "HORIZONTAL", { T.C.accent[1], T.C.accent[2], T.C.accent[3], 0.6 }, { T.C.accent[1], T.C.accent[2], T.C.accent[3], 0 })
	self.pageIcon = T.Icon(content, 32)
	self.pageIcon:SetPoint("TOPLEFT", 6, -5)
	self.pageIcon:SetBorder(T.C.accent)
	self.pageIcon:EnableMouse(false)
	self.pageTitle = UI.Font(content, 18, C.text)
	self.pageTitle:SetPoint("TOPLEFT", self.pageIcon, "TOPRIGHT", 12, 0)
	self.pageTitle:SetPoint("RIGHT", -4, 0)
	self.pageTitle:SetWordWrap(false)
	self.pageDesc = UI.Font(content, 11, C.muted)
	self.pageDesc:SetPoint("TOPLEFT", self.pageTitle, "BOTTOMLEFT", 0, -4)
	self.pageDesc:SetPoint("RIGHT", -4, 0)
	self.pageDesc:SetWordWrap(false)
	local view = CreateFrame("Frame", nil, content)
	view:SetPoint("TOPLEFT", 0, -PAGE_HEAD)
	view:SetSize(self.CONTENT_W, self.VIEW_H)
	if view.SetClipsChildren then view:SetClipsChildren(true) end
	self.view = view
	self.empty = UI.Font(view, 13, C.muted)
	self.empty:SetPoint("CENTER")
	self.empty:SetText(L.SH_EMPTY)
	self.empty:Hide()

	f:SetScript("OnHide", function()
		Shell:UnmountAll()
		if Shell.search then Shell.search:ClearFocus() end
	end)
	local acc = 0
	f:SetScript("OnUpdate", function(_, dt)
		acc = acc + (dt or 0)
		if acc < 2 then return end
		acc = 0
		Shell:Refresh()
	end)
	-- Aparece con un fundido corto
	if f.CreateAnimationGroup then
		local ag = f:CreateAnimationGroup()
		local a = ag:CreateAnimation("Alpha")
		a:SetFromAlpha(0)
		a:SetToAlpha(1)
		a:SetDuration(0.12)
		f:HookScript("OnShow", function() ag:Play() end)
	end
	f:Hide()
	self:BuildNav()
	return f
end

---------------------------------------------------------------------------
-- Páginas de los módulos
---------------------------------------------------------------------------
local function GA() return TS:IsActive("GA") and TS.GA or nil end
local function QR() return TS:IsActive("QR") and TS.QR or nil end

-- Caché barata para los contadores (algunos cuestan: se recalculan como mucho cada 10 s)
local cache = {}
local function cached(key, ttl, fn)
	local now = API.Now()
	local e = cache[key]
	if e and now - e.t < ttl then return e.v end
	local ok, v = pcall(fn)
	cache[key] = { t = now, v = ok and v or nil }
	return cache[key].v
end
Shell.Cached = cached

function Shell.UpgradeCount()
	local ga = GA()
	if not (ga and ga.ScanBags) then return nil end
	return cached("ups", 10, function()
		local n = 0
		for _, r in ipairs(ga:ScanBags() or {}) do
			if r.pct and r.pct > 0 then n = n + 1 end
		end
		return n
	end)
end

function Shell.QuestCount()
	local qr = QR()
	local QD = qr and qr.QuestData
	return QD and QD.list and #QD.list or nil
end

local L = TS.L
local GA_HEAD = 52 -- cabecera de GearAdvisor (clase, especialización y nota)
local WIN_TITLE = 53 -- barra de título de las ventanas de la suite

-- Inicio ----------------------------------------------------------------------
Shell:Register({ key = "HOME", group = "", order = 1, icon = TS.MEDIA .. "logo", label = L.SH_HOME,
	tip = L.SH_HOME_TIP, desc = L.SH_HOME_DESC, keywords = "inicio home resumen" })

-- Personaje ---------------------------------------------------------------------
-- GearAdvisor tiene cuatro pestañas propias: cada una va a la sección que le toca
local GA_PAGE_OF = { GEAR = "GEAR", BOSSES = "BOSSES", MACROS = "MACROS", PROFS = "PROFS" }
local function gaOpen(tab)
	return function()
		local ui = GA().UI
		ui:Create()
		if not ui.frame:IsShown() then ui.frame:Show() end
		ui:SelectTab(tab)
	end
end
local function gaAvailable() return GA() ~= nil end
-- Pestañas de GearAdvisor dibujadas dentro de la página (sin encajar su ventana)
local function gaPage(tab)
	return {
		build = function(view) return CreateFrame("Frame", nil, view) end,
		refresh = function(holder) GA().UI:AttachPage(tab, holder) end,
		popout = gaOpen(tab),
	}
end
local function with(def, extra)
	for k, v in pairs(extra) do def[k] = v end
	return def
end

-- Equipo: página nativa (Core/UI/Pages/Gear.lua)

Shell:Register({ key = "TALENTS", group = "PERSONAJE", order = 20, icon = "Interface\\Icons\\Ability_Marksmanship",
	label = L.SH_TALENTS, tip = L.SH_TALENTS_TIP, desc = L.SH_TALENTS_DESC, keywords = "talentos heroe arbol build puntos",
	available = function() return GA() ~= nil and GA().TalentsUI ~= nil end,
	build = function(view) return GA().TalentsUI:BuildPage(view) end,
	refresh = function(holder) GA().TalentsUI:ShowPage(holder) end,
	redirect = { "TempoSuiteTalents" }, popout = function() GA().TalentsUI:OpenWindow() end,
	badge = function()
		return cached("talbadge", 5, function()
			local ga = GA()
			local Tal = ga and ga.Talents
			if not Tal then return nil end
			local p, _, key = Tal:Plan()
			if not p then return nil end
			if p.plans[key].hero or p.plans[key].tiers then
				local _, pending = Tal:Summary()
				return pending and "!" or nil
			end
			local tree = Tal:Read()
			if not Tal.Readable(tree) then return nil end
			local n = Tal:Unspent(tree)
			return (n and n > 0) and n or nil
		end)
	end })

Shell:Register({ key = "COMPARE", group = "PERSONAJE", order = 30, icon = TS.MEDIA .. "i_search",
	label = L.SH_COMPARE, tip = L.SH_COMPARE_TIP, desc = L.SH_COMPARE_DESC, keywords = "comparar candidatos subasta objeto",
	frames = { "TempoSuiteCompare", "TempoSuiteCandidates" },
	crop = { TempoSuiteCompare = WIN_TITLE, TempoSuiteCandidates = WIN_TITLE }, available = gaAvailable,
	open = function()
		local ga = GA()
		ga.Upgrades:Open()
		if ga.Candidates and #ga.Candidates.list >= 2 then ga.Candidates:Refresh() end
	end,
	badge = function() local ga = GA() local n = ga and ga.Candidates and #ga.Candidates.list return (n and n > 0) and n or nil end })

Shell:Register(with({ key = "PROFS", group = "PERSONAJE", order = 40, icon = "Interface\\Icons\\Trade_BlackSmithing",
	label = L.SH_PROFS, tip = L.SH_PROFS_TIP, desc = L.SH_PROFS_DESC, keywords = "profesiones oficios herreria",
	available = gaAvailable }, gaPage("PROFS")))

Shell:Register(with({ key = "MACROS", group = "PERSONAJE", order = 50, icon = "Interface\\Icons\\INV_Misc_Note_01",
	label = L.SH_MACROS, tip = L.SH_MACROS_TIP, desc = L.SH_MACROS_DESC, keywords = "macros rotacion teclas",
	available = gaAvailable }, gaPage("MACROS")))

-- Misiones ----------------------------------------------------------------------
Shell:Register({ key = "JOURNAL", group = "MISIONES", order = 10, icon = TS.MEDIA .. "i_journey",
	label = L.SH_JOURNAL, tip = L.SH_JOURNAL_TIP, desc = L.SH_JOURNAL_DESC, keywords = "diario misiones quest radar",
	frames = { "QuestRadarJourney" }, crop = { QuestRadarJourney = 88 }, available = function() return QR() ~= nil end,
	open = function() QR():OpenJourney("journey") end,
	badge = function() return Shell.QuestCount() end })

Shell:Register({ key = "HISTORY", group = "MISIONES", order = 20, icon = TS.MEDIA .. "i_check",
	label = L.SH_HISTORY, tip = L.SH_HISTORY_TIP, desc = L.SH_HISTORY_DESC, keywords = "historial completadas",
	frames = { "QuestRadarJourney" }, crop = { QuestRadarJourney = 88 }, available = function() return QR() ~= nil end,
	open = function() QR():OpenJourney("history") end })
Shell:Resolver("QuestRadarJourney", function()
	local qr = QR()
	return (qr and qr.JourneyTab and qr:JourneyTab() == "history") and "HISTORY" or "JOURNAL"
end)

-- Mazmorras ---------------------------------------------------------------------
Shell:Register({ key = "DUNGEONS", group = "MAZMORRAS", order = 10, icon = "Interface\\Icons\\INV_Misc_Map_01",
	label = L.SH_DUNGEONS, tip = L.SH_DUNGEONS_TIP, desc = L.SH_DUNGEONS_DESC, keywords = "mazmorras dungeon guia ruta entrada",
	frames = { "TempoSuiteDGBrowser", "TempoSuiteDGRouteMap" },
	crop = { TempoSuiteDGBrowser = 20, TempoSuiteDGRouteMap = 20 },
	available = function() return TS.DG and TS.DG.active end,
	open = function()
		local b = _G.TempoSuiteDGBrowser
		if not (b and b:IsShown()) then TS.DG.UI:ToggleBrowser() end
		if not TS.DG.RouteMap:IsShown() then TS.DG.RouteMap:Show() end
	end })

Shell:Register(with({ key = "BOSSES", group = "MAZMORRAS", order = 20, icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",
	label = L.SH_BOSSES, tip = L.SH_BOSSES_TIP, desc = L.SH_BOSSES_DESC, keywords = "jefes botin loot banda mazmorra lista deseos",
	available = gaAvailable }, gaPage("BOSSES")))

-- Ajustes -------------------------------------------------------------------------
local TEMPO_PAGE_OF = { tempo = "TEMPO", route = "ROUTE", synergy = "SYNERGY", modules = "MODULES" }
local TEMPO_CROP = { TempoSuitePanel = 90 } -- título y pestañas de la ventana de Tempo
local function tempoPage(key, tab, order, icon, keywords)
	Shell:Register({ key = key, group = "AJUSTES", order = order, icon = icon, label = L["SH_" .. key],
		tip = L["SH_" .. key .. "_TIP"], desc = L["SH_" .. key .. "_DESC"], keywords = keywords,
		frames = { "TempoSuitePanel" }, crop = TEMPO_CROP, open = function() TS:OpenPanel(tab) end })
end
tempoPage("TEMPO", "tempo", 10, TS.MEDIA .. "levelup", "tempo hud ritmo pull vendedor")
tempoPage("ROUTE", "route", 20, TS.MEDIA .. "arrow", "ruta bolsas flecha llenas")
tempoPage("SYNERGY", "synergy", 30, TS.MEDIA .. "levelup", "sinergias modulos juntos")
Shell:Resolver("TempoSuitePanel", function(f) return TEMPO_PAGE_OF[f and f.current or ""] or "TEMPO" end)

Shell:Register({ key = "QR_OPTIONS", group = "AJUSTES", order = 40, icon = TS.MEDIA .. "logo",
	label = L.SH_QR, tip = L.SH_QR_TIP, desc = L.SH_QR_DESC, keywords = "quest radar opciones rastreador flecha placas",
	frames = { "QuestRadarConfig" }, scale = 0.94, available = function() return QR() ~= nil end,
	open = function()
		local f = _G.QuestRadarConfig
		if not (f and f:IsShown()) then QR():ToggleConfig() end
	end })

Shell:Register({ key = "GA_OPTIONS", group = "AJUSTES", order = 50, icon = "Interface\\Icons\\INV_Misc_Gear_01",
	label = L.SH_GA_OPTIONS, tip = L.SH_GA_OPTIONS_TIP, desc = L.SH_GA_OPTIONS_DESC, keywords = "gearadvisor opciones tooltip flechas idioma",
	frames = { "GearAdvisorFrame" }, crop = { GearAdvisorFrame = GA_HEAD + 8 }, available = gaAvailable,
	open = function()
		local ui = GA().UI
		ui:Create()
		if not ui.frame:IsShown() then ui.frame:Show() end
		ui:SelectTab(ui.tab or "GEAR")
		ui:SetOptionsPage(true)
	end })
Shell:Resolver("GearAdvisorFrame", function()
	local ga = GA()
	local ui = ga and ga.UI
	if not ui then return "GEAR" end
	if ui.optionsPage then return "GA_OPTIONS" end
	return GA_PAGE_OF[ui.tab or ""] or "GEAR"
end)

tempoPage("MODULES", "modules", 60, TS.MEDIA .. "i_check", "modulos minimapa idioma modo")

TS.DefineGlobal("TempoSuite_ToggleShell", function(key) return Shell:Toggle(key) end)
