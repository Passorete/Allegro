-- Allegro - Core/UI/Kit.lua
-- Kit de interfaz de la 5.0: todas las piezas con las que se dibujan las páginas de la ventana única
-- y las ventanas sueltas. Un solo estilo (colores de Core/Theme.lua), tamaños fijos y nada de plantillas
-- del juego (se ven igual en todas las versiones).
--   local K = TS.Kit
--   local b = K.Button(parent, { text = "Guardar", kind = "primary", onClick = fn })
local _, TS = ...
local T = TS.Theme
local C = T.C

local K = {}
TS.Kit = K
K.C = C
K.FONT = _G.STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF"
K.SIZE = { xs = 10, sm = 11, md = 12, lg = 14, xl = 17, xxl = 22, hero = 30 }
K.GAP = 8
K.ROW = 26

local function unpackc(c, a) return c[1], c[2], c[3], a or c[4] or 1 end
K.unpack = unpackc

local function mix(a, b, t)
	return { a[1] + (b[1] - a[1]) * t, a[2] + (b[2] - a[2]) * t, a[3] + (b[3] - a[3]) * t, 1 }
end
K.Mix = mix

---------------------------------------------------------------------------
-- Básicos
---------------------------------------------------------------------------
function K.Text(parent, o)
	o = o or {}
	local fs = parent:CreateFontString(nil, o.layer or "OVERLAY")
	fs:SetFont(K.FONT, K.SIZE[o.size or "md"] or tonumber(o.size) or 12, o.flags or "")
	fs:SetTextColor(unpackc(o.color or C.text))
	fs:SetJustifyH(o.justify or "LEFT")
	fs:SetJustifyV(o.valign or "MIDDLE")
	if o.shadow ~= false then
		fs:SetShadowOffset(1, -1)
		fs:SetShadowColor(0, 0, 0, 0.8)
	end
	fs:SetWordWrap(o.wrap == true)
	if o.text then fs:SetText(o.text) end
	-- la letra se encoge para que el texto quepa (o.fit: tamaño mínimo; o.lines: o en 2 líneas)
	TS.Theme.Fit(fs, o.fit, o.lines and { lines = o.lines })
	return fs
end

function K.Fill(parent, color, layer, sub)
	local t = parent:CreateTexture(nil, layer or "BACKGROUND", nil, sub)
	t:SetColorTexture(unpackc(color or C.panel))
	t:SetAllPoints(parent)
	return t
end

-- Marco con fondo y borde de 1 píxel
function K.Box(parent, o)
	o = o or {}
	local f = CreateFrame("Frame", o.name, parent)
	if o.bg ~= false then f.bg = K.Fill(f, o.bg or C.panel) end
	if o.border ~= false then T.Border(f, o.border or C.border) end
	return f
end

function K.Divider(parent, vertical)
	local t = parent:CreateTexture(nil, "ARTWORK")
	t:SetColorTexture(unpackc(C.border))
	if vertical then t:SetWidth(1) else t:SetHeight(1) end
	return t
end

-- Tooltip del juego con título y líneas
function K.Tip(owner, title, lines, anchor)
	local tt = _G.GameTooltip
	if not tt then return end
	tt:SetOwner(owner, anchor or "ANCHOR_RIGHT")
	tt:SetText(title or "", 1, 0.86, 0.42)
	if type(lines) == "string" then lines = { lines } end
	for _, l in ipairs(lines or {}) do tt:AddLine(l, 0.85, 0.86, 0.9, true) end
	tt:Show()
end
local function hideTip() if _G.GameTooltip then _G.GameTooltip:Hide() end end
K.HideTip = hideTip

local function bindTip(f, o)
	if not (o.tip or o.tipTitle) then return end
	f:SetScript("OnEnter", function(self)
		if self.hover then self.hover:Show() end
		K.Tip(self, o.tipTitle or o.text, o.tip)
	end)
	f:SetScript("OnLeave", function(self)
		if self.hover then self.hover:Hide() end
		hideTip()
	end)
end

---------------------------------------------------------------------------
-- Botones
---------------------------------------------------------------------------
local KINDS = {
	primary = { bg = C.accent, bg2 = C.accent2, border = C.accentDark, text = { 0.08, 0.07, 0.04, 1 } },
	secondary = { bg = C.panel2, bg2 = C.panelHi, border = C.borderHi, text = C.text },
	ghost = { bg = { 0, 0, 0, 0 }, bg2 = C.panel2, border = { 0, 0, 0, 0 }, text = C.muted },
	danger = { bg = { 0.35, 0.10, 0.10, 1 }, bg2 = { 0.50, 0.14, 0.14, 1 }, border = { 0.6, 0.2, 0.2, 1 }, text = C.text },
}

function K.Button(parent, o)
	o = o or {}
	local st = KINDS[o.kind or "secondary"] or KINDS.secondary
	local b = CreateFrame("Button", o.name, parent)
	b:SetSize(o.width or 120, o.height or K.ROW)
	b.bg = b:CreateTexture(nil, "BACKGROUND")
	b.bg:SetAllPoints()
	T.Gradient(b.bg, "VERTICAL", st.bg, mix(st.bg, st.bg2, 0.6))
	T.Border(b, st.border)
	b.hover = b:CreateTexture(nil, "HIGHLIGHT")
	b.hover:SetAllPoints()
	b.hover:SetColorTexture(1, 1, 1, 0.08)
	b.label = K.Text(b, { size = o.size or "md", color = st.text, justify = "CENTER", shadow = o.kind ~= "primary", fit = 9 })
	b.label:SetPoint("LEFT", 8, 0)
	b.label:SetPoint("RIGHT", -8, 0)
	if o.icon then
		b.icon = b:CreateTexture(nil, "ARTWORK")
		b.icon:SetSize((o.height or K.ROW) - 8, (o.height or K.ROW) - 8)
		b.icon:SetTexture(o.icon)
		if o.text then
			b.icon:SetPoint("LEFT", 6, 0)
			b.label:SetPoint("LEFT", b.icon, "RIGHT", 4, 0)
		else
			b.icon:SetPoint("CENTER")
		end
	end
	function b:SetLabel(t) self.label:SetText(t or "") end
	b:SetLabel(o.text)
	b.kind = o.kind or "secondary"
	b:SetScript("OnClick", function(self, button)
		if self.disabled then return end
		if o.onClick then TS.SafeCall("CORE", "botón " .. tostring(o.text or o.name or "?"), o.onClick, self, button) end
	end)
	function b:SetDisabled(on)
		self.disabled = on and true or false
		self:SetAlpha(on and 0.45 or 1)
	end
	-- cambiar el estilo (p. ej. la opción elegida en una fila de botones va en dorado)
	function b:SetKind(kind)
		if self.kind == kind then return end
		local s2 = KINDS[kind] or KINDS.secondary
		self.kind = kind
		T.Gradient(self.bg, "VERTICAL", s2.bg, mix(s2.bg, s2.bg2, 0.6))
		T.SetBorder(self, s2.border)
		self.label:SetTextColor(unpackc(s2.text))
	end
	bindTip(b, o)
	return b
end

-- Botón cuadrado con solo icono
function K.IconButton(parent, o)
	o = o or {}
	local b = K.Button(parent, { icon = o.icon, kind = o.kind or "ghost", width = o.size or 24, height = o.size or 24,
		onClick = o.onClick, tip = o.tip, tipTitle = o.tipTitle, name = o.name })
	return b
end

---------------------------------------------------------------------------
-- Interruptor (sí/no) con descripción
---------------------------------------------------------------------------
function K.Toggle(parent, o)
	o = o or {}
	local f = CreateFrame("Button", nil, parent)
	f:SetHeight(o.desc and 48 or 24) -- con descripción: hasta dos líneas
	f.track = f:CreateTexture(nil, "ARTWORK")
	f.track:SetSize(30, 16)
	f.track:SetPoint("TOPLEFT", 0, -4)
	f.knob = f:CreateTexture(nil, "OVERLAY")
	f.knob:SetSize(12, 12)
	f.label = K.Text(f, { size = "md", text = o.label })
	f.label:SetPoint("TOPLEFT", f.track, "TOPRIGHT", 10, 0)
	f.label:SetPoint("RIGHT", 0, 0)
	f.label:SetHeight(16)
	if o.desc then
		f.desc = K.Text(f, { size = "sm", color = C.muted, text = o.desc, wrap = true, valign = "TOP" })
		f.desc:SetPoint("TOPLEFT", f.label, "BOTTOMLEFT", 0, -2)
		f.desc:SetPoint("RIGHT", 0, 0)
		f.desc:SetHeight(28)
	end
	f.hover = f:CreateTexture(nil, "HIGHLIGHT")
	f.hover:SetAllPoints()
	f.hover:SetColorTexture(1, 1, 1, 0.03)
	function f:Refresh()
		local on = o.get and o.get() and true or false
		self.on = on
		self.track:SetColorTexture(unpackc(on and C.accentDark or C.off))
		self.knob:SetColorTexture(unpackc(on and C.accent2 or C.muted))
		self.knob:ClearAllPoints()
		self.knob:SetPoint("LEFT", self.track, "LEFT", on and 16 or 2, 0)
		self.label:SetTextColor(unpackc(on and C.text or C.muted))
	end
	f:SetScript("OnClick", function(self)
		if self.disabled then return end
		if o.set then TS.SafeCall("CORE", "opción " .. tostring(o.label), o.set, not self.on) end
		self:Refresh()
	end)
	f:SetScript("OnShow", function(self) self:Refresh() end)
	function f:SetDisabled(on) self.disabled = on self:SetAlpha(on and 0.45 or 1) end
	f:Refresh()
	return f
end

---------------------------------------------------------------------------
-- Deslizador
---------------------------------------------------------------------------
function K.Slider(parent, o)
	o = o or {}
	local f = CreateFrame("Frame", nil, parent)
	f:SetHeight(40)
	f.label = K.Text(f, { text = o.label })
	f.label:SetPoint("TOPLEFT", 0, 0)
	f.value = K.Text(f, { color = C.accent2, justify = "RIGHT" })
	f.value:SetPoint("TOPRIGHT", 0, 0)
	local s = CreateFrame("Slider", nil, f)
	s:SetOrientation("HORIZONTAL")
	s:SetHeight(14)
	s:SetPoint("BOTTOMLEFT", 0, 4)
	s:SetPoint("BOTTOMRIGHT", 0, 4)
	s:SetMinMaxValues(o.min or 0, o.max or 1)
	if s.SetValueStep then s:SetValueStep(o.step or 1) end
	if s.SetObeyStepOnDrag then s:SetObeyStepOnDrag(true) end
	s.track = s:CreateTexture(nil, "BACKGROUND")
	s.track:SetColorTexture(unpackc(C.off))
	s.track:SetPoint("LEFT")
	s.track:SetPoint("RIGHT")
	s.track:SetHeight(4)
	s.thumb = s:CreateTexture(nil, "OVERLAY")
	s.thumb:SetColorTexture(unpackc(C.accent))
	s.thumb:SetSize(10, 14)
	s:SetThumbTexture(s.thumb)
	s:EnableMouseWheel(true)
	f.slider = s
	local function fmt(v) return o.fmt and o.fmt(v) or tostring(v) end
	local busy = false
	s:SetScript("OnValueChanged", function(_, v)
		local step = o.step or 1
		v = math.floor(v / step + 0.5) * step
		f.value:SetText(fmt(v))
		if not busy and o.set then TS.SafeCall("CORE", "opción " .. tostring(o.label), o.set, v) end
	end)
	s:SetScript("OnMouseWheel", function(self, delta)
		self:SetValue((self:GetValue() or 0) + delta * (o.step or 1))
	end)
	function f:Refresh()
		busy = true
		local v = o.get and o.get() or o.min or 0
		s:SetValue(v)
		f.value:SetText(fmt(v))
		busy = false
	end
	f:SetScript("OnShow", function(self) self:Refresh() end)
	f:Refresh()
	return f
end

---------------------------------------------------------------------------
-- Menú emergente y selector
---------------------------------------------------------------------------
local menu
function K.Menu(owner, items, o)
	o = o or {}
	if not menu then
		menu = K.Box(_G.UIParent, { name = "AllegroKitMenu", bg = C.bg2, border = C.borderHi })
		menu:SetFrameStrata("FULLSCREEN_DIALOG")
		menu:EnableMouse(true)
		menu.rows = {}
		menu:Hide()
		menu:SetScript("OnHide", function(self) self.owner = nil end)
	end
	if menu:IsShown() and menu.owner == owner then menu:Hide() return end
	local w = o.width or 200
	for _, r in ipairs(menu.rows) do r:Hide() end
	local y = -4
	for i, it in ipairs(items) do
		local r = menu.rows[i]
		if not r then
			r = CreateFrame("Button", nil, menu)
			r:SetHeight(22)
			r.hl = r:CreateTexture(nil, "HIGHLIGHT")
			r.hl:SetAllPoints()
			r.hl:SetColorTexture(1, 1, 1, 0.07)
			r.check = r:CreateTexture(nil, "OVERLAY")
			r.check:SetTexture(TS.MEDIA .. "check")
			r.check:SetVertexColor(unpackc(C.accent))
			r.check:SetSize(12, 12)
			r.check:SetPoint("LEFT", 5, 0)
			r.text = K.Text(r)
			r.text:SetPoint("LEFT", 22, 0)
			r.text:SetPoint("RIGHT", -6, 0)
			menu.rows[i] = r
		end
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", 4, y)
		r:SetPoint("TOPRIGHT", -4, y)
		r.text:SetText(it.text or "")
		r.text:SetTextColor(unpackc(it.isTitle and C.accent or (it.disabled and C.dim or C.text)))
		r.check:SetShown(it.checked and true or false)
		r:SetScript("OnClick", function()
			if it.isTitle or it.disabled then return end
			menu:Hide()
			if it.func then TS.SafeCall("CORE", "menú " .. tostring(it.text), it.func, it.value) end
		end)
		r:Show()
		y = y - 22
	end
	menu:SetSize(w, -y + 4)
	menu:ClearAllPoints()
	if owner then menu:SetPoint("TOPLEFT", owner, "BOTTOMLEFT", 0, -2) else menu:SetPoint("CENTER") end
	menu.owner = owner
	menu:Show()
	return menu
end
function K.CloseMenu() if menu then menu:Hide() end end

-- Selector: muestra el valor y abre un menú con las opciones { { value, text }, ... }
function K.Select(parent, o)
	o = o or {}
	local f = CreateFrame("Frame", nil, parent)
	f:SetHeight((o.label and 20 or 0) + (o.height or K.ROW))
	if o.label then
		f.label = K.Text(f, { text = o.label })
		f.label:SetPoint("TOPLEFT", 0, 0)
	end
	local b = K.Button(f, { width = o.width or 180, height = o.height, size = o.size, kind = o.kind or "secondary", tip = o.tip, tipTitle = o.tipTitle or o.label })
	b:SetPoint("BOTTOMLEFT", 0, 0)
	if not o.width then b:SetPoint("BOTTOMRIGHT", 0, 0) end
	b.label:SetJustifyH("LEFT")
	b.arrow = b:CreateTexture(nil, "OVERLAY")
	b.arrow:SetTexture("Interface\\ChatFrame\\UI-ChatIcon-ScrollDown-Up")
	b.arrow:SetSize(18, 18)
	b.arrow:SetPoint("RIGHT", -4, 0)
	f.button = b
	local function options() return type(o.options) == "function" and o.options() or o.options or {} end
	function f:Refresh()
		local v = o.get and o.get()
		local text = tostring(v or "")
		for _, opt in ipairs(options()) do if opt[1] == v then text = opt[2] end end
		b:SetLabel(o.text or text) -- o.text: rótulo fijo (el menú marca la opción elegida)
	end
	b:SetScript("OnClick", function()
		local items, cur = {}, o.get and o.get()
		for _, opt in ipairs(options()) do
			items[#items + 1] = { text = opt[2], value = opt[1], checked = opt[1] == cur, func = function(v)
				if o.set then o.set(v) end
				f:Refresh()
			end }
		end
		K.Menu(b, items, { width = math.max(160, b:GetWidth() or 160) })
	end)
	f:SetScript("OnShow", function(self) self:Refresh() end)
	f:Refresh()
	return f
end

---------------------------------------------------------------------------
-- Pestañas en fila (segmentos)
---------------------------------------------------------------------------
function K.Segmented(parent, o)
	o = o or {}
	local f = CreateFrame("Frame", nil, parent)
	f:SetHeight(o.height or 28)
	f.buttons = {}
	local x = 0
	for i, it in ipairs(o.items or {}) do
		local b = CreateFrame("Button", nil, f)
		local w = it.width or math.max(70, #(it.text or "") * 7 + 24)
		b:SetSize(w, o.height or 28)
		b:SetPoint("LEFT", x, 0)
		x = x + w + 2
		b.bg = K.Fill(b, C.panel)
		b.line = b:CreateTexture(nil, "ARTWORK")
		b.line:SetPoint("BOTTOMLEFT")
		b.line:SetPoint("BOTTOMRIGHT")
		b.line:SetHeight(2)
		b.text = K.Text(b, { text = it.text, justify = "CENTER" })
		b.text:SetPoint("LEFT", 6, 0)
		b.text:SetPoint("RIGHT", -6, 0)
		b.badge = K.Text(b, { size = "xs", color = C.accent, justify = "RIGHT" })
		b.badge:SetPoint("TOPRIGHT", -3, -2)
		b.key = it.key
		b:SetScript("OnClick", function() f:Select(it.key, true) end)
		f.buttons[i] = b
	end
	f:SetWidth(math.max(1, x - 2))
	function f:Select(key, user)
		self.current = key
		for _, b in ipairs(self.buttons) do
			local on = b.key == key
			b.bg:SetColorTexture(unpackc(on and C.panel2 or C.panel))
			b.line:SetColorTexture(unpackc(on and C.accent or C.border))
			b.text:SetTextColor(unpackc(on and C.text or C.muted))
		end
		if user and o.onSelect then TS.SafeCall("CORE", "pestaña " .. tostring(key), o.onSelect, key) end
	end
	function f:SetBadge(key, text)
		for _, b in ipairs(self.buttons) do if b.key == key then b.badge:SetText(text or "") end end
	end
	if o.items and o.items[1] then f:Select(o.selected or o.items[1].key) end
	return f
end

---------------------------------------------------------------------------
-- Texto editable
---------------------------------------------------------------------------
function K.Input(parent, o)
	o = o or {}
	local box = K.Box(parent, { bg = C.bg2, border = C.border })
	box:SetSize(o.width or 200, o.height or K.ROW)
	local e = CreateFrame("EditBox", o.name, box)
	e:SetPoint("TOPLEFT", 8, o.multi and -6 or 0)
	e:SetPoint("BOTTOMRIGHT", -8, o.multi and 6 or 0)
	e:SetFont(K.FONT, K.SIZE[o.size or "md"] or 12, "")
	e:SetTextColor(unpackc(C.text))
	e:SetAutoFocus(false)
	if o.multi then e:SetMultiLine(true) end
	if o.maxLetters then e:SetMaxLetters(o.maxLetters) end
	box.edit = e
	box.ph = K.Text(box, { color = C.dim, text = o.placeholder })
	box.ph:SetPoint("LEFT", 9, 0)
	local function sync() box.ph:SetShown((e:GetText() or "") == "" and not e:HasFocus()) end
	e:SetScript("OnTextChanged", function(self, user)
		sync()
		if user and o.onChange then TS.SafeCall("CORE", "texto", o.onChange, self:GetText() or "") end
	end)
	e:SetScript("OnEditFocusGained", sync)
	e:SetScript("OnEditFocusLost", sync)
	e:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
	e:SetScript("OnEnterPressed", function(self)
		if o.multi then return end
		if o.onEnter then TS.SafeCall("CORE", "texto", o.onEnter, self:GetText() or "") end
		self:ClearFocus()
	end)
	function box:GetText() return e:GetText() or "" end
	function box:SetText(t) e:SetText(t or "") sync() end
	sync()
	return box
end

---------------------------------------------------------------------------
-- Barra, pastilla, estado vacío
---------------------------------------------------------------------------
function K.Bar(parent, o)
	o = o or {}
	local f = CreateFrame("Frame", nil, parent)
	f:SetHeight(o.height or 6)
	f.bg = K.Fill(f, C.off)
	f.fill = f:CreateTexture(nil, "ARTWORK")
	f.fill:SetPoint("TOPLEFT")
	f.fill:SetPoint("BOTTOMLEFT")
	function f:SetValue(p, color)
		p = math.max(0, math.min(1, tonumber(p) or 0))
		self.value, self.color = p, color
		local w = (self:GetWidth() or 0)
		self.fill:SetWidth(math.max(0.01, w * p))
		self.fill:SetShown(p > 0)
		T.Gradient(self.fill, "HORIZONTAL", mix(color or o.color or C.accent, C.bg, 0.25), color or o.color or C.accent)
	end
	-- el ancho real llega después de colocar la barra: se vuelve a pintar al cambiar de tamaño
	f:SetScript("OnSizeChanged", function(self) self:SetValue(self.value or 0, self.color) end)
	f:SetValue(0)
	return f
end

function K.Pill(parent, text, color)
	local f = CreateFrame("Frame", nil, parent)
	f:SetHeight(18)
	f.bg = K.Fill(f, mix(color or C.accent, C.bg, 0.75))
	T.Border(f, mix(color or C.accent, C.bg, 0.35))
	f.text = K.Text(f, { size = "xs", color = color or C.accent, justify = "CENTER" })
	f.text:SetPoint("CENTER")
	function f:Set(t, c)
		self.text:SetText(t or "")
		self:SetWidth(math.max(24, (self.text:GetStringWidth() or 20) + 14))
		if c then
			self.bg:SetColorTexture(unpackc(mix(c, C.bg, 0.75)))
			T.SetBorder(self, mix(c, C.bg, 0.35))
			self.text:SetTextColor(unpackc(c))
		end
	end
	f:Set(text, color)
	return f
end

function K.Empty(parent, text, icon)
	local f = CreateFrame("Frame", nil, parent)
	f:SetSize(320, 90)
	if icon then
		f.icon = f:CreateTexture(nil, "ARTWORK")
		f.icon:SetSize(32, 32)
		f.icon:SetPoint("TOP", 0, -6)
		f.icon:SetTexture(icon)
		f.icon:SetAlpha(0.6)
	end
	f.text = K.Text(f, { color = C.muted, justify = "CENTER", wrap = true, text = text, valign = "TOP" })
	f.text:SetPoint("TOPLEFT", 0, icon and -46 or -6)
	f.text:SetPoint("BOTTOMRIGHT", 0, 0)
	function f:SetText(t) self.text:SetText(t or "") end
	return f
end

---------------------------------------------------------------------------
-- Tarjeta con cabecera
---------------------------------------------------------------------------
function K.Card(parent, o)
	o = o or {}
	local f = T.Card(parent, { accent = o.accent })
	if o.title then
		local head = o.icon and 40 or 34
		if o.icon then
			f.icon = f:CreateTexture(nil, "ARTWORK")
			f.icon:SetSize(20, 20)
			f.icon:SetPoint("TOPLEFT", 12, -10)
			f.icon:SetTexture(o.icon)
		end
		f.title = K.Text(f, { size = "lg", color = C.accent2, text = o.title })
		f.title:SetPoint("TOPLEFT", f.icon or f, f.icon and "TOPRIGHT" or "TOPLEFT", f.icon and 8 or 12, f.icon and 1 or -11)
		f.title:SetPoint("RIGHT", -12, 0)
		if o.sub then
			f.sub = K.Text(f, { size = "sm", color = C.muted, text = o.sub })
			f.sub:SetPoint("TOPLEFT", f.title, "BOTTOMLEFT", 0, -2)
			f.sub:SetPoint("RIGHT", -12, 0)
			head = head + 12
		end
		f.headH = head
	else
		f.headH = 8
	end
	f.body = CreateFrame("Frame", nil, f)
	f.body:SetPoint("TOPLEFT", 12, -f.headH)
	f.body:SetPoint("BOTTOMRIGHT", -12, 10)
	return f
end

---------------------------------------------------------------------------
-- Casilla de objeto (icono con borde de calidad, tooltip y clics)
---------------------------------------------------------------------------
-- Mayús/Ctrl+clic: enlazar o probar el objeto como en el juego
local function modifiedClick(button)
	return button == "LeftButton" and ((_G.IsShiftKeyDown and _G.IsShiftKeyDown()) or (_G.IsControlKeyDown and _G.IsControlKeyDown()))
end

function K.ItemSlot(parent, o)
	o = o or {}
	local f = T.Icon(parent, o.size or 36)
	f:EnableMouse(true)
	f.count = K.Text(f, { size = "xs", justify = "RIGHT" })
	f.count:SetPoint("BOTTOMRIGHT", -2, 2)
	function f:SetItem(link, icon, quality)
		self.link = link
		if not icon and link and _G.GetItemIcon then
			local id = tonumber(tostring(link):match("item:(%d+)"))
			icon = id and _G.GetItemIcon(id)
		end
		self:SetIcon(icon or o.empty or "Interface\\PaperDoll\\UI-Backpack-EmptySlot")
		self:SetQuality(quality)
		self:SetDim(not link and not icon)
	end
	f:SetScript("OnEnter", function(self)
		local tt = _G.GameTooltip
		if self.link and tt then
			tt:SetOwner(self, "ANCHOR_RIGHT")
			pcall(tt.SetHyperlink, tt, self.link)
			tt:Show()
		elseif o.tip then
			K.Tip(self, o.tipTitle, o.tip)
		end
	end)
	f:SetScript("OnLeave", hideTip)
	f:SetScript("OnMouseUp", function(self, button)
		if self.link and _G.HandleModifiedItemClick and modifiedClick(button) then
			pcall(_G.HandleModifiedItemClick, self.link)
			return
		end
		if o.onClick then TS.SafeCall("CORE", "objeto", o.onClick, self, button) end
	end)
	return f
end

---------------------------------------------------------------------------
-- Desplazamiento: K.Scroll(parent) -> marco con .content; content:SetHeight(h) al llenarlo
---------------------------------------------------------------------------
function K.Scroll(parent, o)
	o = o or {}
	local sf = CreateFrame("ScrollFrame", nil, parent)
	local content = CreateFrame("Frame", nil, sf)
	content:SetSize(10, 10)
	sf:SetScrollChild(content)
	sf.content = content
	sf.bar = sf:CreateTexture(nil, "OVERLAY")
	sf.bar:SetColorTexture(unpackc(C.borderHi))
	sf.bar:SetWidth(3)
	sf.bar:Hide()
	local function update()
		local h = sf:GetHeight() or 0
		local ch = content:GetHeight() or 0
		local max = math.max(0, ch - h)
		local v = math.min(sf:GetVerticalScroll() or 0, max)
		if (sf:GetVerticalScroll() or 0) ~= v then sf:SetVerticalScroll(v) end
		if max > 0 and h > 0 then
			local bh = math.max(20, h * h / ch)
			sf.bar:SetHeight(bh)
			sf.bar:ClearAllPoints()
			sf.bar:SetPoint("TOPRIGHT", sf, "TOPRIGHT", -1, -((h - bh) * v / max))
			sf.bar:Show()
		else
			sf.bar:Hide()
		end
	end
	sf.UpdateBar = update
	sf:EnableMouseWheel(true)
	sf:SetScript("OnMouseWheel", function(self, delta)
		local max = math.max(0, (content:GetHeight() or 0) - (self:GetHeight() or 0))
		self:SetVerticalScroll(math.max(0, math.min(max, (self:GetVerticalScroll() or 0) - delta * (o.step or 40))))
		update()
	end)
	sf:SetScript("OnSizeChanged", function(self, w)
		content:SetWidth(math.max(1, (w or self:GetWidth() or 10) - (o.gutter or 10)))
		update()
	end)
	function sf:SetContentHeight(h)
		content:SetHeight(math.max(1, h))
		content:SetWidth(math.max(1, (self:GetWidth() or 10) - (o.gutter or 10)))
		update()
	end
	function sf:ScrollToTop() self:SetVerticalScroll(0) update() end
	return sf
end

-- Lista de filas reutilizables sobre un K.Scroll
--   K.List(parent, { rowHeight = 28, build = function(row) end, update = function(row, item, i) end })
function K.List(parent, o)
	local sf = K.Scroll(parent, o)
	sf.rows = {}
	local rh = o.rowHeight or 28
	function sf:SetData(list)
		self.data = list or {}
		for i, item in ipairs(self.data) do
			local row = self.rows[i]
			if not row then
				row = CreateFrame("Button", nil, self.content)
				row:SetHeight(rh)
				row.hl = row:CreateTexture(nil, "HIGHLIGHT")
				row.hl:SetAllPoints()
				row.hl:SetColorTexture(1, 1, 1, 0.04)
				if i % 2 == 0 then
					row.zebra = row:CreateTexture(nil, "BACKGROUND")
					row.zebra:SetAllPoints()
					row.zebra:SetColorTexture(1, 1, 1, 0.018)
				end
				if o.build then o.build(row) end
				self.rows[i] = row
			end
			row:ClearAllPoints()
			row:SetPoint("TOPLEFT", self.content, "TOPLEFT", 0, -(i - 1) * rh)
			row:SetPoint("TOPRIGHT", self.content, "TOPRIGHT", 0, -(i - 1) * rh)
			if o.update then TS.SafeCall("CORE", "fila", o.update, row, item, i) end
			row:Show()
		end
		for i = #self.data + 1, #self.rows do self.rows[i]:Hide() end
		self:SetContentHeight(#self.data * rh)
	end
	return sf
end

---------------------------------------------------------------------------
-- Pila vertical: coloca piezas una debajo de otra (opciones, formularios)
---------------------------------------------------------------------------
function K.Stack(parent, o)
	o = o or {}
	local s = { parent = parent, y = -(o.top or 0), gap = o.gap or 10, items = {} }
	function s:Add(w, height, gap)
		w:ClearAllPoints()
		w:SetPoint("TOPLEFT", self.parent, "TOPLEFT", o.left or 0, self.y)
		w:SetPoint("RIGHT", self.parent, "RIGHT", -(o.right or 0), 0)
		if height then w:SetHeight(height) end
		self.y = self.y - (height or w:GetHeight() or 20) - (gap or self.gap)
		self.items[#self.items + 1] = w
		return w
	end
	function s:Space(h) self.y = self.y - (h or 8) end
	function s:Heading(text, sub)
		local f = CreateFrame("Frame", nil, self.parent)
		f.text = K.Text(f, { size = "lg", color = C.accent2, text = text })
		f.text:SetPoint("TOPLEFT", 0, 0)
		local h = 20
		if sub then
			f.sub = K.Text(f, { size = "sm", color = C.muted, text = sub, wrap = true, valign = "TOP" })
			f.sub:SetPoint("TOPLEFT", f.text, "BOTTOMLEFT", 0, -3)
			f.sub:SetPoint("RIGHT", 0, 0)
			f.sub:SetHeight(28)
			h = 50
		end
		f.line = K.Divider(f)
		f.line:SetPoint("BOTTOMLEFT", 0, 0)
		f.line:SetPoint("BOTTOMRIGHT", 0, 0)
		return self:Add(f, h + 6, 8)
	end
	function s:Height() return -self.y end
	return s
end

---------------------------------------------------------------------------
-- Ventana suelta (movible, con título y cerrar)
---------------------------------------------------------------------------
function K.Window(o)
	o = o or {}
	local f = CreateFrame("Frame", o.name, _G.UIParent)
	f:SetSize(o.width or 560, o.height or 420)
	f:SetPoint("CENTER")
	f:SetFrameStrata(o.strata or "DIALOG")
	f:SetToplevel(true)
	f:SetClampedToScreen(true)
	f:EnableMouse(true)
	f:SetMovable(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	f.bg = T.GradientFill(f, "BACKGROUND", "VERTICAL", C.bg, C.bg2)
	T.Border(f, C.borderHi)
	f.head = CreateFrame("Frame", nil, f)
	f.head:SetPoint("TOPLEFT")
	f.head:SetPoint("TOPRIGHT")
	f.head:SetHeight(40)
	f.head.bg = K.Fill(f.head, C.side)
	f.head.line = K.Divider(f.head)
	f.head.line:SetPoint("BOTTOMLEFT")
	f.head.line:SetPoint("BOTTOMRIGHT")
	if o.icon then
		f.icon = f.head:CreateTexture(nil, "ARTWORK")
		f.icon:SetSize(22, 22)
		f.icon:SetPoint("LEFT", 12, 0)
		f.icon:SetTexture(o.icon)
	end
	f.title = K.Text(f.head, { size = "lg", color = C.accent2, text = o.title })
	f.title:SetPoint("LEFT", f.icon or f.head, f.icon and "RIGHT" or "LEFT", f.icon and 8 or 14, 0)
	f.close = K.Button(f.head, { text = "X", kind = "ghost", width = 28, height = 26, onClick = function() f:Hide() end })
	f.close:SetPoint("RIGHT", -6, 0)
	f.body = CreateFrame("Frame", nil, f)
	f.body:SetPoint("TOPLEFT", 14, -52)
	f.body:SetPoint("BOTTOMRIGHT", -14, 14)
	if o.name and _G.UISpecialFrames then table.insert(_G.UISpecialFrames, o.name) end
	f:Hide()
	return f
end
