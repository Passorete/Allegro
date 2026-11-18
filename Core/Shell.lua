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
local SIDE_W, HEAD_H, PAD = 214, 62, 10
Shell.W, Shell.H = W, H
Shell.CONTENT_W = W - SIDE_W - PAD * 2
Shell.CONTENT_H = H - HEAD_H - PAD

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
--   key, group, order, label, icon, tip
--   frames  = { "NombreVentana", ... } -> encaja esas ventanas (la primera es la principal)
--   open    = función que abre la ventana principal (y lo que haga falta)
--   build   = función(parent) -> marco de una página nativa;  refresh = función(marco)
--   badge   = función() -> número o texto corto (o nil)
--   available = función() -> false para ocultarla (módulo apagado)
---------------------------------------------------------------------------
function Shell:Register(def)
	self.pages[def.key] = def
	self.list[#self.list + 1] = def
	for i, name in ipairs(def.frames or {}) do
		if not self.byFrame[name] then self.byFrame[name] = { page = def.key, secondary = i > 1 } end
	end
	if self.frame then self:BuildNav() end
end

-- Para ventanas compartidas por dos páginas (Diario/Historial, Tempo/Módulos)
function Shell:Resolver(name, fn) self.resolvers[name] = fn end

local function available(def)
	if not def then return false end
	if def.available then
		local ok, v = pcall(def.available)
		return ok and v ~= false
	end
	return true
end

---------------------------------------------------------------------------
-- Vigilar las ventanas: se avisan al crearse (mensaje SUITE_WINDOW)
---------------------------------------------------------------------------
function Shell:Watch(name, f)
	if not f or self.watched[f] then return end
	if not (self.byFrame[name] or self.resolvers[name]) then return end
	self.watched[f] = name
	f:HookScript("OnShow", function(frame) Shell:OnFrameShown(frame) end)
	f:HookScript("OnHide", function(frame) Shell:OnFrameHidden(frame) end)
end
TS:Listen("SUITE_WINDOW", function(name, f) Shell:Watch(name, f) end, "CORE")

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

---------------------------------------------------------------------------
-- Encajar y desencajar ventanas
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

function Shell:Mount(f)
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
	f:SetParent(self.content)
	f:SetScale(1)
	f:SetFrameStrata(self.frame:GetFrameStrata())
	f:SetFrameLevel((self.content:GetFrameLevel() or 1) + 5)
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
	if f.GetRegions then
		for _, r in ipairs({ f:GetRegions() }) do
			if r.GetDrawLayer then
				local layer, sub = r:GetDrawLayer()
				if layer == "BACKGROUND" and sub == -8 then hide(r) end -- sombras grandes
			end
		end
	end
	self.mounted[f] = st
end

function Shell:Unmount(f, hideIt)
	local st = self.mounted[f]
	if not st then return end
	self.mounted[f] = nil
	if hideIt and f:IsShown() then f:Hide() end
	for _, o in ipairs(st.hidden) do o:Show() end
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
		if f and f:IsShown() then self:Mount(f) end
	end
	self.busy = false
	self:Layout(page)
end

-- Ventanas de la página una al lado de otra, centradas arriba
function Shell:Layout(page)
	if not (page and page.frames) then return end
	local list, total = {}, 0
	for _, name in ipairs(page.frames) do
		local f = _G[name]
		if f and self.mounted[f] then
			list[#list + 1] = f
			total = total + (f:GetWidth() or 0)
		end
	end
	if #list == 0 then return end
	total = total + (#list - 1) * 12
	local x = math.max(0, math.floor((self.CONTENT_W - total) / 2))
	for _, f in ipairs(list) do
		f:ClearAllPoints()
		f:SetPoint("TOPLEFT", self.content, "TOPLEFT", x, 0)
		x = x + (f:GetWidth() or 0) + 12
	end
end

function Shell:Leave(page)
	if not page then return end
	self.busy = true
	if page.frames then
		for _, name in ipairs(page.frames) do
			local f = _G[name]
			if f then self:Unmount(f, true) end
		end
	elseif self.native[page.key] then
		self.native[page.key]:Hide()
	end
	self.busy = false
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
function Shell:Open(key, already)
	if not self:Enabled() then return false end
	self:Build()
	local page = self.pages[key]
	if not available(page) then page = self.pages.HOME end
	if self.current and self.current ~= page.key then self:Leave(self.pages[self.current]) end
	self.current = page.key
	cfg().page = page.key
	self:SelectNav(page.key)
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
			n = page.build(self.content, self)
			self.native[page.key] = n
		end
		if n then
			n:SetAllPoints(self.content)
			n:Show()
			if page.refresh then pcall(page.refresh, n) end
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
	if page and page.frames and page.open then pcall(page.open) end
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
	local b = CreateFrame("Button", nil, parent)
	b:SetHeight(30)
	b.def = def
	b.sel = UI.Solid(b, "BACKGROUND", C.panel2)
	b.sel:SetAllPoints()
	b.sel:Hide()
	b.bar = UI.Solid(b, "ARTWORK", C.accent)
	b.bar:SetPoint("TOPLEFT")
	b.bar:SetPoint("BOTTOMLEFT")
	b.bar:SetWidth(3)
	b.bar:Hide()
	b.hl = UI.Solid(b, "HIGHLIGHT", { 1, 1, 1, 0.04 })
	b.hl:SetAllPoints()
	b.icon = b:CreateTexture(nil, "ARTWORK")
	b.icon:SetSize(18, 18)
	b.icon:SetPoint("LEFT", 14, 0)
	b.icon:SetTexture(def.icon)
	if def.icon and def.icon:find("Interface\\Icons", 1, true) then b.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92) end
	b.text = UI.Font(b, 13, C.muted)
	b.text:SetPoint("LEFT", b.icon, "RIGHT", 9, 0)
	b.text:SetPoint("RIGHT", -40, 0)
	b.text:SetWordWrap(false)
	b.text:SetText(def.label)
	b.badge = CreateFrame("Frame", nil, b, "BackdropTemplate")
	b.badge:SetSize(26, 16)
	b.badge:SetPoint("RIGHT", -10, 0)
	UI.Backdrop(b.badge, C.accent, C.accent)
	b.badge.text = UI.Font(b.badge, 10, { 0.08, 0.08, 0.1 })
	b.badge.text:SetPoint("CENTER")
	b.badge.text:SetJustifyH("CENTER")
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
		self.icon:SetDesaturated(not on)
		self.icon:SetAlpha(on and 1 or 0.75)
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
					local h = UI.Font(side, 10, C.muted)
					h:SetPoint("TOPLEFT", 16, y - 8)
					h:SetText(TS.L["SH_GROUP_" .. lastGroup] or lastGroup)
					self.navHeads[#self.navHeads + 1] = h
					y = y - 26
				end
			end
			local b = NavButton(side, def)
			b:SetPoint("TOPLEFT", 0, y)
			b:SetPoint("TOPRIGHT", 0, y)
			b:SetSelected(def.key == self.current)
			self.navButtons[#self.navButtons + 1] = b
			self.navByKey[def.key] = b
			y = y - 31
		end
	end
	self:RefreshBadges()
end

function Shell:SelectNav(key)
	for k, b in pairs(self.navByKey or {}) do b:SetSelected(k == key) end
	local page = self.pages[key]
	if self.pageTitle then self.pageTitle:SetText(page and page.label or "") end
end

function Shell:RefreshBadges()
	for _, b in pairs(self.navByKey or {}) do
		local v
		if b.def.badge then
			local ok, r = pcall(b.def.badge)
			if ok then v = r end
		end
		if v and v ~= 0 and v ~= "" then
			b.badge.text:SetText(tostring(v))
			b.badge:SetWidth(math.max(18, b.badge.text:GetStringWidth() + 10))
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
	local _, classFile = API.Call(UnitClass, "player")
	local col = classFile and RAID_CLASS_COLORS and RAID_CLASS_COLORS[classFile]
	local hex = col and string.format("|cff%02x%02x%02x", col.r * 255, col.g * 255, col.b * 255) or "|cffffffff"
	local spec = ""
	if TS:IsActive("GA") and TS.GA.DetectSpec then
		local ok, key = pcall(TS.GA.DetectSpec, TS.GA)
		if ok and key then spec = "  ·  " .. TS.GA.SpecDisplayName(key) end
	end
	self.charText:SetText(hex .. name .. "|r  ·  " .. string.format(TS.L.SH_LEVEL, level) .. spec)
end

function Shell:Refresh()
	self:RefreshHeader()
	self:RefreshBadges()
	local page = self.pages[self.current]
	local n = page and self.native[page.key]
	if n and n:IsShown() and page.refresh then pcall(page.refresh, n) end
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
	UI.Backdrop(f, C.bg, C.border)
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
	local hbg = UI.Solid(head, "BACKGROUND", C.side)
	hbg:SetAllPoints()
	local line = UI.Solid(f, "ARTWORK", C.border)
	line:SetPoint("TOPLEFT", 1, -HEAD_H)
	line:SetPoint("TOPRIGHT", -1, -HEAD_H)
	line:SetHeight(1)
	local logo = head:CreateTexture(nil, "ARTWORK")
	logo:SetTexture(TS.MEDIA .. "logo")
	logo:SetSize(36, 36)
	logo:SetPoint("LEFT", 14, 0)
	local title = UI.Font(head, 17, C.accent)
	title:SetPoint("TOPLEFT", logo, "TOPRIGHT", 10, -1)
	title:SetText(TS.TITLE_PLAIN or "Tempo Suite")
	local ver = UI.Font(head, 10, C.muted)
	ver:SetPoint("BOTTOMLEFT", title, "BOTTOMRIGHT", 8, 2)
	ver:SetText("v" .. tostring(TS.VERSION))
	self.charText = UI.Font(head, 12, C.text)
	self.charText:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -4)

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
	local search = UI.EditBox(head, 220, L.SH_SEARCH, function(text)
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
	local sbg = UI.Solid(side, "BACKGROUND", C.side)
	sbg:SetAllPoints()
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

	-- Contenido
	local content = CreateFrame("Frame", nil, f)
	content:SetPoint("TOPLEFT", SIDE_W + PAD + 1, -HEAD_H - PAD)
	content:SetSize(self.CONTENT_W, self.CONTENT_H - PAD)
	self.content = content
	self.empty = UI.Font(content, 13, C.muted)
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

Shell:Register({ key = "HOME", group = "", order = 1, icon = TS.MEDIA .. "logo", label = TS.L.SH_HOME,
	tip = TS.L.SH_HOME_TIP, keywords = "inicio home resumen" })

Shell:Register({ key = "GEAR", group = "PERSONAJE", order = 10, icon = "Interface\\Icons\\INV_Chest_Plate06",
	label = TS.L.SH_GEAR, tip = TS.L.SH_GEAR_TIP, keywords = "gearadvisor equipo jefes macros profesiones botin",
	frames = { "GearAdvisorFrame" }, available = function() return GA() ~= nil end,
	open = function()
		local ui = GA().UI
		ui:Create()
		if not ui.frame:IsShown() then ui:Toggle() end
	end,
	badge = function() local n = Shell.UpgradeCount() return (n and n > 0) and ("+" .. n) or nil end })

Shell:Register({ key = "COMPARE", group = "PERSONAJE", order = 20, icon = TS.MEDIA .. "i_search",
	label = TS.L.SH_COMPARE, tip = TS.L.SH_COMPARE_TIP, keywords = "comparar candidatos subasta",
	frames = { "TempoSuiteCompare", "TempoSuiteCandidates" }, available = function() return GA() ~= nil end,
	open = function()
		local ga = GA()
		ga.Upgrades:Open()
		if ga.Candidates and #ga.Candidates.list >= 2 then ga.Candidates:Refresh() end
	end,
	badge = function() local ga = GA() local n = ga and ga.Candidates and #ga.Candidates.list return (n and n > 0) and n or nil end })

Shell:Register({ key = "TALENTS", group = "PERSONAJE", order = 30, icon = "Interface\\Icons\\Ability_Marksmanship",
	label = TS.L.SH_TALENTS, tip = TS.L.SH_TALENTS_TIP, keywords = "talentos heroe arbol build",
	frames = { "TempoSuiteTalents" }, available = function() return GA() ~= nil and GA().TalentsUI ~= nil end,
	open = function() GA().TalentsUI:Open() end,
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
			local n = Tal:Unspent(Tal:Read())
			return (n and n > 0) and n or nil
		end)
	end })

Shell:Register({ key = "JOURNAL", group = "MISIONES", order = 10, icon = TS.MEDIA .. "i_journey",
	label = TS.L.SH_JOURNAL, tip = TS.L.SH_JOURNAL_TIP, keywords = "diario misiones quest radar",
	frames = { "QuestRadarJourney" }, available = function() return QR() ~= nil end,
	open = function() QR():OpenJourney("journey") end,
	badge = function() return Shell.QuestCount() end })

Shell:Register({ key = "HISTORY", group = "MISIONES", order = 20, icon = TS.MEDIA .. "i_check",
	label = TS.L.SH_HISTORY, tip = TS.L.SH_HISTORY_TIP, keywords = "historial completadas",
	frames = { "QuestRadarJourney" }, available = function() return QR() ~= nil end,
	open = function() QR():OpenJourney("history") end })
Shell:Resolver("QuestRadarJourney", function()
	local qr = QR()
	return (qr and qr.JourneyTab and qr:JourneyTab() == "history") and "HISTORY" or "JOURNAL"
end)

Shell:Register({ key = "DUNGEONS", group = "MAZMORRAS", order = 10, icon = "Interface\\Icons\\INV_Misc_Map_01",
	label = TS.L.SH_DUNGEONS, tip = TS.L.SH_DUNGEONS_TIP, keywords = "mazmorras dungeon guia botin ruta",
	frames = { "TempoSuiteDGBrowser", "TempoSuiteDGLootFrame" }, available = function() return TS.DG and TS.DG.active end,
	open = function()
		local b = _G.TempoSuiteDGBrowser
		if not (b and b:IsShown()) then TS.DG.UI:ToggleBrowser() end
	end })

Shell:Register({ key = "QR_OPTIONS", group = "AJUSTES", order = 20, icon = TS.MEDIA .. "logo",
	label = TS.L.SH_QR, tip = TS.L.SH_QR_TIP, keywords = "quest radar opciones rastreador flecha",
	frames = { "QuestRadarConfig" }, available = function() return QR() ~= nil end,
	open = function()
		local f = _G.QuestRadarConfig
		if not (f and f:IsShown()) then QR():ToggleConfig() end
	end })

Shell:Register({ key = "TEMPO", group = "AJUSTES", order = 10, icon = TS.MEDIA .. "levelup",
	label = TS.L.SH_TEMPO, tip = TS.L.SH_TEMPO_TIP, keywords = "tempo hud ritmo pull bolsas vendedor",
	frames = { "TempoSuitePanel" }, open = function() TS:OpenPanel("tempo") end })

Shell:Register({ key = "MODULES", group = "AJUSTES", order = 30, icon = TS.MEDIA .. "i_check",
	label = TS.L.SH_MODULES, tip = TS.L.SH_MODULES_TIP, keywords = "modulos minimapa idioma",
	frames = { "TempoSuitePanel" }, open = function() TS:OpenPanel("modules") end })
Shell:Resolver("TempoSuitePanel", function(f) return (f and f.current == "modules") and "MODULES" or "TEMPO" end)

TS.DefineGlobal("TempoSuite_ToggleShell", function(key) return Shell:Toggle(key) end)
