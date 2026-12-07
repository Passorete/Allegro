-- Allegro - Core/Theme.lua
-- Estilo visual común de toda la suite: colores, degradados, tarjetas, iconos con borde de
-- calidad, barras de progreso, retratos y pastillas. GearAdvisor, Quest Radar, Tempo, Dungeon
-- Guide y la ventana única dibujan con estas piezas para que todo se vea igual.
local _, TS = ...

local T = {}
TS.Theme = T

T.WHITE = "Interface\\Buttons\\WHITE8X8"

-- Paleta: pizarra oscura con acento dorado (el de Allegro)
T.C = {
	bg = { 0.047, 0.051, 0.067, 1 }, bg2 = { 0.071, 0.077, 0.098, 1 }, side = { 0.059, 0.063, 0.082, 1 },
	panel = { 0.094, 0.101, 0.129, 1 }, panel2 = { 0.129, 0.137, 0.173, 1 }, panelHi = { 0.157, 0.167, 0.208, 1 },
	border = { 0.173, 0.184, 0.227, 1 }, borderHi = { 0.30, 0.31, 0.37, 1 },
	text = { 0.95, 0.95, 0.97, 1 }, muted = { 0.60, 0.62, 0.69, 1 }, dim = { 0.40, 0.42, 0.48, 1 },
	accent = { 0.91, 0.71, 0.13, 1 }, accent2 = { 1.00, 0.86, 0.42, 1 }, accentDark = { 0.55, 0.40, 0.05, 1 },
	good = { 0.34, 0.88, 0.42, 1 }, bad = { 1.00, 0.40, 0.36, 1 }, warn = { 1.00, 0.75, 0.25, 1 },
	info = { 0.42, 0.70, 1.00, 1 }, rested = { 0.35, 0.55, 1.00, 1 }, off = { 0.20, 0.21, 0.26, 1 },
}
local C = T.C

local function unpackc(c, a) return c[1], c[2], c[3], a or c[4] or 1 end

function T.Hex(c) return string.format("|cff%02x%02x%02x", c[1] * 255, c[2] * 255, c[3] * 255) end

---------------------------------------------------------------------------
-- Texturas
---------------------------------------------------------------------------
function T.Solid(parent, layer, color, sub)
	local t = parent:CreateTexture(nil, layer or "BACKGROUND", nil, sub)
	t:SetColorTexture(unpackc(color or C.panel))
	return t
end

-- Degradado de c1 a c2 ("VERTICAL": de abajo c1 a arriba c2; "HORIZONTAL": de izquierda c1 a derecha c2)
function T.Gradient(tex, orient, c1, c2)
	tex:SetTexture(T.WHITE)
	if tex.SetGradient and _G.CreateColor then
		local ok = pcall(tex.SetGradient, tex, orient, _G.CreateColor(unpackc(c1)), _G.CreateColor(unpackc(c2)))
		if ok then return tex end
	end
	if tex.SetGradientAlpha then
		local r1, g1, b1, a1 = unpackc(c1)
		local r2, g2, b2, a2 = unpackc(c2)
		if pcall(tex.SetGradientAlpha, tex, orient, r1, g1, b1, a1, r2, g2, b2, a2) then return tex end
	end
	tex:SetColorTexture(unpackc(c2))
	return tex
end

function T.GradientFill(parent, layer, orient, c1, c2, sub)
	local t = parent:CreateTexture(nil, layer or "BACKGROUND", nil, sub)
	T.Gradient(t, orient, c1, c2)
	t:SetAllPoints(parent)
	return t
end

-- Borde de 1 píxel con cuatro texturas (se puede recolorear)
function T.Border(f, color, layer)
	local edges = {}
	local spec = { { "TOPLEFT", "TOPRIGHT", false }, { "BOTTOMLEFT", "BOTTOMRIGHT", false },
		{ "TOPLEFT", "BOTTOMLEFT", true }, { "TOPRIGHT", "BOTTOMRIGHT", true } }
	for i, s in ipairs(spec) do
		local e = f:CreateTexture(nil, layer or "BORDER")
		e:SetColorTexture(unpackc(color or C.border))
		e:SetPoint(s[1])
		e:SetPoint(s[2])
		if s[3] then e:SetWidth(1) else e:SetHeight(1) end
		edges[i] = e
	end
	f.themeEdges = edges
	return edges
end

function T.SetBorder(f, color)
	for _, e in ipairs(f.themeEdges or {}) do e:SetColorTexture(unpackc(color)) end
end

function T.Font(parent, size, color, flags, layer)
	local fs = parent:CreateFontString(nil, layer or "OVERLAY")
	fs:SetFont(STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF", size or 12, flags or "")
	fs:SetTextColor(unpackc(color or C.text))
	fs:SetJustifyH("LEFT")
	return T.Fit(fs)
end

---------------------------------------------------------------------------
-- Textos que caben: T.Fit(fs, mínimo, { lines = 2 })
-- Un texto de una línea con ancho fijo se corta con "..." si no cabe. Con Fit, al cambiar el
-- texto se prueba con letra más pequeña hasta el mínimo; si aun así no cabe y se permite,
-- pasa a dos líneas. Todos los textos de Allegro lo llevan (T.Font, Kit, GearAdvisor y Quest
-- Radar): los de varias líneas o sin ancho fijo no cambian. Se vuelve a ajustar al mostrarse
-- el marco, porque al crearlo aún no se conoce el ancho.
---------------------------------------------------------------------------
local function textWidth(fs)
	local ok, w = pcall(fs.GetUnboundedStringWidth or fs.GetStringWidth, fs)
	return ok and w or 0
end

local function setSize(fs, fit, size, font, flags)
	if fit.cur == size then return end
	fit.cur = size
	fs:SetFont(font, size, flags)
end

function T.Refit(fs)
	local fit = fs.__fit
	if not fit then return end
	local font, _, flags = fs:GetFont()
	if not font then return end
	if fit.lines then
		if fit.wrapped then fs:SetWordWrap(false) fit.wrapped = nil end
	elseif fs.CanWordWrap and fs:CanWordWrap() then
		-- varias líneas: crece hacia abajo, no se encoge
		setSize(fs, fit, fit.base, font, flags)
		return
	end
	setSize(fs, fit, fit.base, font, flags)
	local w = fs:GetWidth()
	if not w or w <= 1 then return end
	local size = fit.base
	while size > fit.min and textWidth(fs) > w + 0.5 do
		size = size - 1
		setSize(fs, fit, size, font, flags)
	end
	if fit.lines and textWidth(fs) > w + 0.5 then
		fit.wrapped = true
		fs:SetWordWrap(true)
		if fs.SetMaxLines then fs:SetMaxLines(fit.lines) end
	end
end

-- Se repite un fotograma después, cuando el juego ya ha colocado todo (al crear o al cambiar
-- de página el ancho aún puede no ser el definitivo)
local dirty, pending = {}, false
local function flush()
	pending = false
	local list = dirty
	dirty = {}
	for fs in pairs(list) do T.Refit(fs) end
end
local function queue(fs)
	dirty[fs] = true
	if pending then return end
	pending = true
	if C_Timer and C_Timer.After then C_Timer.After(0, flush) else flush() end
end

local function refitAll(self) for _, f in ipairs(self.__fitList) do T.Refit(f) queue(f) end end

-- mínimo: tamaño más pequeño permitido (por defecto, 3/4 del tamaño y nunca menos de 8)
function T.Fit(fs, minSize, opts)
	local _, size = fs:GetFont()
	size = size and math.floor(size + 0.5) or 12
	minSize = minSize or math.max(8, math.floor(size * 0.75))
	if fs.__fit then
		fs.__fit.min, fs.__fit.lines = minSize, opts and opts.lines or fs.__fit.lines
		T.Refit(fs)
		return fs
	end
	fs.__fit = { base = size, cur = size, min = minSize, lines = opts and opts.lines }
	local setText, setFormatted, setFont = fs.SetText, fs.SetFormattedText, fs.SetFont
	fs.SetText = function(self, ...) setText(self, ...) T.Refit(self) queue(self) end
	fs.SetFormattedText = function(self, ...) setFormatted(self, ...) T.Refit(self) queue(self) end
	-- quien cambie el tamaño a mano fija el nuevo tamaño base
	fs.SetFont = function(self, font, sz, flags)
		local f = self.__fit
		if f and sz and f.cur ~= sz then f.base, f.cur = sz, sz end
		return setFont(self, font, sz, flags)
	end
	-- el ancho real llega al mostrarse (solo en marcos propios, nunca en los protegidos del juego)
	local parent = fs:GetParent()
	if parent and parent.HookScript and not (parent.IsProtected and parent:IsProtected()) then
		if not parent.__fitList then
			parent.__fitList = {}
			parent:HookScript("OnShow", refitAll)
			if not parent.HasScript or parent:HasScript("OnSizeChanged") then parent:HookScript("OnSizeChanged", refitAll) end
		end
		table.insert(parent.__fitList, fs)
	end
	T.Refit(fs)
	queue(fs)
	return fs
end

---------------------------------------------------------------------------
-- Tarjeta: fondo con degradado suave, borde y franja de acento arriba
---------------------------------------------------------------------------
function T.Card(parent, opts)
	opts = opts or {}
	local f = CreateFrame("Frame", nil, parent)
	f.bg = T.GradientFill(f, "BACKGROUND", "VERTICAL", opts.bottom or C.panel, opts.top or C.panelHi)
	T.Border(f, opts.border or C.border)
	f.stripe = f:CreateTexture(nil, "ARTWORK")
	f.stripe:SetPoint("TOPLEFT", 1, -1)
	f.stripe:SetPoint("TOPRIGHT", -1, -1)
	f.stripe:SetHeight(2)
	function f:SetAccent(color)
		local c = color or C.accent
		T.Gradient(self.stripe, "HORIZONTAL", { c[1], c[2], c[3], 0.9 }, { c[1], c[2], c[3], 0 })
		self.stripe:Show()
	end
	if opts.accent ~= false then f:SetAccent(opts.accent) else f.stripe:Hide() end
	return f
end

-- Cabecera de sección: icono, título y línea
function T.CardTitle(card, text, icon, sub)
	if icon then
		card.icon = T.Icon(card, 22)
		card.icon:SetPoint("TOPLEFT", 12, -11)
		card.icon:SetIcon(icon)
	end
	card.title = T.Font(card, 13, C.accent)
	card.title:SetPoint("TOPLEFT", card.icon or card, card.icon and "TOPRIGHT" or "TOPLEFT", card.icon and 8 or 12, card.icon and 1 or -12)
	card.title:SetPoint("RIGHT", -12, 0)
	card.title:SetWordWrap(false)
	card.title:SetText(text or "")
	if sub then
		card.subtitle = T.Font(card, 10, C.muted)
		card.subtitle:SetPoint("TOPLEFT", card.title, "BOTTOMLEFT", 0, -2)
		card.subtitle:SetPoint("RIGHT", -12, 0)
		card.subtitle:SetWordWrap(false)
		card.subtitle:SetText(sub)
	end
	return card.title
end

---------------------------------------------------------------------------
-- Icono con borde (calidad, estado) y brillo opcional
---------------------------------------------------------------------------
function T.Icon(parent, size)
	local f = CreateFrame("Button", nil, parent)
	f:SetSize(size, size)
	f.back = T.Solid(f, "BACKGROUND", { 0, 0, 0, 0.6 })
	f.back:SetAllPoints()
	f.tex = f:CreateTexture(nil, "ARTWORK")
	f.tex:SetPoint("TOPLEFT", 1, -1)
	f.tex:SetPoint("BOTTOMRIGHT", -1, 1)
	f.tex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	T.Border(f, C.border, "OVERLAY")
	f.glow = f:CreateTexture(nil, "BACKGROUND", nil, -2)
	f.glow:SetTexture(TS.MEDIA .. "glow")
	f.glow:SetPoint("TOPLEFT", -size * 0.45, size * 0.45)
	f.glow:SetPoint("BOTTOMRIGHT", size * 0.45, -size * 0.45)
	f.glow:SetBlendMode("ADD")
	f.glow:Hide()
	f.corner = T.Font(f, math.max(9, math.floor(size * 0.3)), C.text, "OUTLINE")
	f.corner:SetPoint("BOTTOMRIGHT", -1, 2)
	f.corner:SetJustifyH("RIGHT")
	function f:SetIcon(tex, coords)
		self.tex:SetTexture(tex or "Interface\\Icons\\INV_Misc_QuestionMark")
		if coords then self.tex:SetTexCoord(unpack(coords))
		elseif type(tex) == "string" and not tex:find("Interface\\Icons", 1, true) and not tex:find("Interface/Icons", 1, true) then
			self.tex:SetTexCoord(0, 1, 0, 1)
		else
			self.tex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
		end
	end
	function f:SetBorder(color) T.SetBorder(self, color or C.border) end
	function f:SetQuality(q)
		local r, g, b = T.QualityColor(q)
		if r then T.SetBorder(self, { r, g, b, 1 }) else T.SetBorder(self, C.border) end
	end
	function f:SetGlow(on, color)
		local c = color or C.accent
		self.glow:SetVertexColor(c[1], c[2], c[3], 0.9)
		self.glow:SetShown(on and true or false)
		if self.pulse then
			if on then self.pulse:Play() else self.pulse:Stop() end
		end
	end
	function f:SetDim(on)
		self.tex:SetDesaturated(on and true or false)
		self.tex:SetAlpha(on and 0.45 or 1)
	end
	if f.CreateAnimationGroup then
		local ag = f.glow:CreateAnimationGroup()
		ag:SetLooping("BOUNCE")
		local a = ag:CreateAnimation("Alpha")
		a:SetFromAlpha(1)
		a:SetToAlpha(0.35)
		a:SetDuration(0.8)
		f.pulse = ag
	end
	return f
end

function T.QualityColor(q)
	if q == nil then return nil end
	if C_Item and C_Item.GetItemQualityColor then
		local ok, r, g, b = pcall(C_Item.GetItemQualityColor, q)
		if ok and r then return r, g, b end
	end
	if _G.GetItemQualityColor then
		local ok, r, g, b = pcall(_G.GetItemQualityColor, q)
		if ok and r then return r, g, b end
	end
	local c = ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[q]
	if c then return c.r, c.g, c.b end
	return nil
end

---------------------------------------------------------------------------
-- Barra de progreso con degradado y textos
---------------------------------------------------------------------------
function T.Bar(parent, height)
	local b = CreateFrame("Frame", nil, parent)
	b:SetHeight(height or 8)
	b.bg = T.Solid(b, "BACKGROUND", C.off)
	b.bg:SetAllPoints()
	b.extra = b:CreateTexture(nil, "BORDER") -- p. ej. experiencia descansada
	b.extra:SetPoint("TOPLEFT")
	b.extra:SetPoint("BOTTOMLEFT")
	b.extra:Hide()
	b.fill = b:CreateTexture(nil, "ARTWORK")
	b.fill:SetPoint("TOPLEFT")
	b.fill:SetPoint("BOTTOMLEFT")
	b.shine = b:CreateTexture(nil, "OVERLAY")
	b.shine:SetPoint("TOPLEFT", b.fill, "TOPLEFT")
	b.shine:SetPoint("TOPRIGHT", b.fill, "TOPRIGHT")
	b.shine:SetHeight(math.max(1, math.floor((height or 8) / 2)))
	b.shine:SetColorTexture(1, 1, 1, 0.12)
	b.left = T.Font(b, 10, C.text, "OUTLINE")
	b.left:SetPoint("LEFT", 4, 0)
	b.right = T.Font(b, 10, C.text, "OUTLINE")
	b.right:SetPoint("RIGHT", -4, 0)
	b.right:SetJustifyH("RIGHT")
	b.value = 0
	local function width(self) return self.fixedWidth or self:GetWidth() or 0 end
	function b:SetValue(v, color)
		v = math.max(0, math.min(1, tonumber(v) or 0))
		self.value = v
		local c = color or self.color or C.accent
		T.Gradient(self.fill, "HORIZONTAL", { c[1] * 0.75, c[2] * 0.75, c[3] * 0.75, 1 }, { c[1], c[2], c[3], 1 })
		self.fill:SetWidth(math.max(0.01, width(self) * v))
		self.fill:SetShown(v > 0)
		self.shine:SetShown(v > 0)
	end
	function b:SetExtra(v, color)
		v = math.max(0, math.min(1, tonumber(v) or 0))
		local c = color or C.rested
		self.extra:SetColorTexture(c[1], c[2], c[3], 0.45)
		self.extra:SetWidth(math.max(0.01, width(self) * v))
		self.extra:SetShown(v > 0)
	end
	function b:SetWidthFixed(w)
		self.fixedWidth = w
		self:SetWidth(w)
	end
	function b:SetTexts(l, r)
		self.left:SetText(l or "")
		self.right:SetText(r or "")
	end
	return b
end

---------------------------------------------------------------------------
-- Pastilla (etiqueta pequeña con fondo de color)
---------------------------------------------------------------------------
function T.Pill(parent, text, color, textColor)
	local p = CreateFrame("Frame", nil, parent)
	p:SetHeight(16)
	p.bg = T.Solid(p, "BACKGROUND", color or C.accent)
	p.bg:SetAllPoints()
	p.text = T.Font(p, 10, textColor or { 0.08, 0.08, 0.1, 1 })
	p.text:SetPoint("CENTER")
	p.text:SetJustifyH("CENTER")
	function p:Set(t, c, tc)
		self.text:SetText(t or "")
		if c then self.bg:SetColorTexture(unpackc(c)) end
		if tc then self.text:SetTextColor(unpackc(tc)) end
		self:SetWidth(math.max(18, (self.text:GetStringWidth() or 0) + 12))
	end
	p:Set(text)
	return p
end

---------------------------------------------------------------------------
-- Retrato redondo del jugador con anillo del color de su clase
---------------------------------------------------------------------------
function T.Portrait(parent, size, unit)
	local f = CreateFrame("Frame", nil, parent)
	f:SetSize(size, size)
	f.unit = unit or "player"
	f.ring = f:CreateTexture(nil, "BACKGROUND")
	f.ring:SetTexture(TS.MEDIA .. "mask")
	f.ring:SetPoint("TOPLEFT", -3, 3)
	f.ring:SetPoint("BOTTOMRIGHT", 3, -3)
	f.tex = f:CreateTexture(nil, "ARTWORK")
	f.tex:SetAllPoints()
	if f.CreateMaskTexture then
		local ok, mask = pcall(f.CreateMaskTexture, f)
		if ok and mask then
			mask:SetTexture(TS.MEDIA .. "mask", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
			mask:SetAllPoints(f.tex)
			pcall(f.tex.AddMaskTexture, f.tex, mask)
		end
	end
	function f:Update()
		if _G.SetPortraitTexture then pcall(_G.SetPortraitTexture, self.tex, self.unit) end
		local r, g, b = T.ClassColor(self.unit)
		self.ring:SetVertexColor(r, g, b, 1)
	end
	f:Update()
	return f
end

function T.ClassColor(unitOrClass)
	local classFile = unitOrClass
	if unitOrClass == "player" or (UnitExists and UnitExists(unitOrClass)) then
		local ok, _, cf = pcall(UnitClass, unitOrClass)
		classFile = ok and cf or nil
	end
	local c = classFile and RAID_CLASS_COLORS and RAID_CLASS_COLORS[classFile]
	if c then return c.r, c.g, c.b end
	return C.accent[1], C.accent[2], C.accent[3]
end

---------------------------------------------------------------------------
-- Ficha de dato: icono, número grande, etiqueta y barra opcional
---------------------------------------------------------------------------
function T.Stat(parent, w, h, icon, label, withBar)
	local f = T.Card(parent, { accent = false })
	f:SetSize(w, h)
	f.icon = T.Icon(f, 28)
	f.icon:SetPoint("TOPLEFT", 10, -10)
	f.icon:SetIcon(icon)
	f.icon:EnableMouse(false)
	f.value = T.Font(f, 18, C.text)
	f.value:SetPoint("TOPLEFT", f.icon, "TOPRIGHT", 8, 2)
	f.value:SetPoint("RIGHT", -8, 0)
	f.value:SetWordWrap(false)
	T.Fit(f.value, 10, { lines = 3 })
	f.label = T.Font(f, 10, C.muted)
	f.label:SetPoint("TOPLEFT", f.value, "BOTTOMLEFT", 0, -2)
	f.label:SetPoint("RIGHT", -8, 0)
	f.label:SetWordWrap(false)
	T.Fit(f.label, 9, { lines = 2 })
	f.label:SetText(label or "")
	if withBar then
		f.bar = T.Bar(f, 5)
		f.bar:SetPoint("BOTTOMLEFT", 10, 9)
		f.bar:SetWidthFixed(w - 20)
	end
	f:EnableMouse(true)
	f:SetScript("OnEnter", function(self)
		if not self.tip then return end
		GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
		GameTooltip:SetText(self.label:GetText() or "", 1, 0.82, 0)
		GameTooltip:AddLine(self.tip, 0.85, 0.85, 0.85, true)
		GameTooltip:Show()
	end)
	f:SetScript("OnLeave", function() GameTooltip:Hide() end)
	function f:Set(value, sub, barValue, barColor, tip)
		self.value:SetText(value or "-")
		if sub then self.label:SetText(sub) end
		if self.bar then self.bar:SetValue(barValue or 0, barColor) end
		self.tip = tip
	end
	return f
end
