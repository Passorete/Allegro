-- GearAdvisor - UI/Widgets.lua
-- Piezas de interfaz propias (planas y ligeras): no dependen de plantillas de Blizzard,
-- así se ven igual en Retail, MoP, TBC, Classic Era y Forever.
local _, TS = ...; local ns = TS.GA
local API = ns.API

local W = {}
ns.W = W

W.COL = {
	bg = { 0.05, 0.05, 0.07, 0.97 }, panel = { 1, 1, 1, 0.035 }, line = { 1, 1, 1, 0.09 },
	sel = { 0.22, 0.55, 1, 0.28 }, accent = { 0.3, 0.68, 1, 1 }, gold = { 1, 0.82, 0.2, 1 },
	good = { 0.3, 0.92, 0.4, 1 }, bad = { 1, 0.35, 0.35, 1 }, warn = { 1, 0.75, 0.2, 1 },
	grey = { 0.62, 0.62, 0.66, 1 }, dim = { 0.45, 0.45, 0.5, 1 }, white = { 1, 1, 1, 1 },
}
local COL = W.COL

W.TEX_OK = "Interface\\RaidFrame\\ReadyCheck-Ready"
W.TEX_NO = "Interface\\RaidFrame\\ReadyCheck-NotReady"
W.TEX_WAIT = "Interface\\DialogFrame\\UI-Dialog-Icon-AlertNew"
W.TEX_UP = "Interface\\Buttons\\UI-ScrollBar-ScrollUpButton-Up"
W.TEX_DOWN = "Interface\\Buttons\\UI-ScrollBar-ScrollDownButton-Up"
W.TEX_QUESTION = "Interface\\Icons\\INV_Misc_QuestionMark"

function W.Solid(parent, layer, col, sub)
	local t = parent:CreateTexture(nil, layer or "BACKGROUND", nil, sub)
	t:SetColorTexture(col[1], col[2], col[3], col[4] or 1)
	return t
end

function W.Fill(parent, col, layer)
	local t = W.Solid(parent, layer or "BACKGROUND", col)
	t:SetAllPoints(parent)
	return t
end

function W.Border(f, col)
	col = col or COL.line
	local edges = {}
	local spec = { { "TOPLEFT", "TOPRIGHT", false }, { "BOTTOMLEFT", "BOTTOMRIGHT", false }, { "TOPLEFT", "BOTTOMLEFT", true }, { "TOPRIGHT", "BOTTOMRIGHT", true } }
	for i, s in ipairs(spec) do
		local e = W.Solid(f, "BORDER", col)
		e:SetPoint(s[1])
		e:SetPoint(s[2])
		if s[3] then e:SetWidth(1) else e:SetHeight(1) end
		edges[i] = e
	end
	f.edges = edges
	return edges
end

function W.SetBorderColor(f, r, g, b, a)
	for _, e in ipairs(f.edges or {}) do e:SetColorTexture(r, g, b, a or 1) end
end

function W.Text(parent, size, col, justify, outline)
	local fs = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	fs:SetFont(STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF", size or 12, outline or "")
	col = col or COL.white
	fs:SetTextColor(col[1], col[2], col[3], col[4] or 1)
	fs:SetJustifyH(justify or "LEFT")
	if fs.SetWordWrap then fs:SetWordWrap(false) end
	return fs
end

function W.SetColor(fs, col)
	fs:SetTextColor(col[1], col[2], col[3], col[4] or 1)
end

function W.Panel(parent)
	local f = CreateFrame("Frame", nil, parent)
	W.Fill(f, COL.panel)
	W.Border(f, COL.line)
	return f
end

-- Color de calidad de objeto (C_Item.GetItemQualityColor existe en todas las versiones)
function W.QualityColor(q)
	if q and C_Item and C_Item.GetItemQualityColor then
		local r, g, b = ns.Safe(C_Item.GetItemQualityColor, q)
		if r then return r, g, b end
	end
	local c = q and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[q]
	if c then return c.r, c.g, c.b end
	return 1, 1, 1
end

-- Botón de icono con borde (de calidad) y resaltado
function W.Icon(parent, size)
	local b = CreateFrame("Button", nil, parent)
	b:SetSize(size, size)
	W.Fill(b, { 0, 0, 0, 0.55 })
	b.icon = b:CreateTexture(nil, "ARTWORK")
	b.icon:SetPoint("TOPLEFT", 1, -1)
	b.icon:SetPoint("BOTTOMRIGHT", -1, 1)
	b.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
	W.Border(b, { 0.25, 0.25, 0.28, 1 })
	local hl = b:CreateTexture(nil, "HIGHLIGHT")
	hl:SetAllPoints(b.icon)
	hl:SetColorTexture(1, 1, 1, 0.16)
	return b
end

function W.SetQuality(b, q)
	if q and q >= 2 then
		W.SetBorderColor(b, W.QualityColor(q))
	else
		W.SetBorderColor(b, 0.25, 0.25, 0.28, 1)
	end
end

-- Barra de progreso fina
function W.Bar(parent, w, h)
	local f = CreateFrame("Frame", nil, parent)
	f:SetSize(w, h)
	W.Fill(f, { 1, 1, 1, 0.07 })
	f.fill = W.Solid(f, "ARTWORK", COL.accent)
	f.fill:SetPoint("TOPLEFT")
	f.fill:SetPoint("BOTTOMLEFT")
	f.fill:SetWidth(1)
	f.maxW = w
	function f:SetValue(frac, col)
		frac = ns.Clamp(frac or 0, 0, 1)
		self.fill:SetWidth(math.max(1, self.maxW * frac))
		if col then self.fill:SetColorTexture(col[1], col[2], col[3], col[4] or 1) end
	end
	return f
end

-- Botón plano con texto
function W.Button(parent, label, w, h)
	local b = CreateFrame("Button", nil, parent)
	b:SetSize(w or 90, h or 22)
	b.bg = W.Fill(b, { 0.18, 0.42, 0.78, 0.9 })
	W.Border(b, { 0, 0, 0, 0.7 })
	b.text = W.Text(b, 12, COL.white, "CENTER")
	b.text:SetPoint("CENTER")
	b.text:SetText(label or "")
	local hl = b:CreateTexture(nil, "HIGHLIGHT")
	hl:SetAllPoints()
	hl:SetColorTexture(1, 1, 1, 0.12)
	function b:SetLabel(t) self.text:SetText(t) end
	function b:SetStyle(kind)
		if kind == "off" then self.bg:SetColorTexture(0.2, 0.2, 0.23, 0.9)
		elseif kind == "good" then self.bg:SetColorTexture(0.15, 0.5, 0.22, 0.9)
		else self.bg:SetColorTexture(0.18, 0.42, 0.78, 0.9) end
	end
	return b
end

-- Interruptor pequeño (dificultades, filtros)
function W.Chip(parent, label)
	local b = W.Button(parent, label, 10, 20)
	b.text:SetFont(STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF", 11, "")
	b:SetWidth(math.max(28, b.text:GetStringWidth() + 16))
	function b:SetActive(on) self:SetStyle(on and "on" or "off") end
	b:SetActive(false)
	return b
end

-- Pestaña con icono y subrayado
function W.Tab(parent, label, icon)
	local b = CreateFrame("Button", nil, parent)
	b:SetHeight(30)
	b.icon = b:CreateTexture(nil, "ARTWORK")
	b.icon:SetSize(18, 18)
	b.icon:SetPoint("LEFT", 10, 0)
	b.icon:SetTexture(icon)
	b.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
	b.text = W.Text(b, 13, COL.grey)
	b.text:SetPoint("LEFT", b.icon, "RIGHT", 6, 0)
	b.text:SetText(label)
	b:SetWidth(math.max(90, b.text:GetStringWidth() + 46))
	b.line = W.Solid(b, "ARTWORK", COL.accent)
	b.line:SetPoint("BOTTOMLEFT", 4, 0)
	b.line:SetPoint("BOTTOMRIGHT", -4, 0)
	b.line:SetHeight(2)
	b.line:Hide()
	local hl = b:CreateTexture(nil, "HIGHLIGHT")
	hl:SetAllPoints()
	hl:SetColorTexture(1, 1, 1, 0.05)
	function b:SetSelected(on)
		if on then self.line:Show(); W.SetColor(self.text, COL.white) else self.line:Hide(); W.SetColor(self.text, COL.grey) end
	end
	return b
end

-- Fila de lista (botón con resaltado y selección)
function W.Row(parent)
	local r = CreateFrame("Button", nil, parent)
	r.sel = W.Fill(r, COL.sel)
	r.sel:Hide()
	local hl = r:CreateTexture(nil, "HIGHLIGHT")
	hl:SetAllPoints()
	hl:SetColorTexture(1, 1, 1, 0.06)
	function r:SetSelected(on) if on then self.sel:Show() else self.sel:Hide() end end
	return r
end

--[[ Lista con desplazamiento por rueda: solo existen las filas visibles (rápida con miles de datos).
  createRow(list, i) -> fila; updateRow(fila, dato, índice) ]]
function W.List(parent, w, h, rowH, createRow, updateRow)
	local f = CreateFrame("Frame", nil, parent)
	f:SetSize(w, h)
	f.offset, f.data, f.rows = 0, {}, {}
	f.visible = math.max(1, math.floor(h / rowH))
	for i = 1, f.visible do
		local r = createRow(f, i)
		r:SetPoint("TOPLEFT", f, "TOPLEFT", 0, -(i - 1) * rowH)
		r:SetPoint("RIGHT", f, "RIGHT", -7, 0)
		r:SetHeight(rowH)
		r:Hide()
		f.rows[i] = r
	end
	f.track = W.Solid(f, "BACKGROUND", { 1, 1, 1, 0.04 })
	f.track:SetPoint("TOPRIGHT")
	f.track:SetPoint("BOTTOMRIGHT")
	f.track:SetWidth(4)
	f.thumb = W.Solid(f, "ARTWORK", { 0.55, 0.55, 0.6, 0.75 })
	f.thumb:SetWidth(4)
	f:EnableMouseWheel(true)
	function f:Render()
		local n = #self.data
		for i, r in ipairs(self.rows) do
			local idx = self.offset + i
			local item = self.data[idx]
			if item then
				r:Show()
				updateRow(r, item, idx)
			else
				r:Hide()
			end
		end
		if n > self.visible then
			self.track:Show(); self.thumb:Show()
			local th = math.max(18, h * self.visible / n)
			local y = (h - th) * (self.offset / (n - self.visible))
			self.thumb:ClearAllPoints()
			self.thumb:SetPoint("TOPRIGHT", self, "TOPRIGHT", 0, -y)
			self.thumb:SetHeight(th)
		else
			self.track:Hide(); self.thumb:Hide()
		end
	end
	function f:Scroll(delta)
		local maxOff = math.max(0, #self.data - self.visible)
		self.offset = ns.Clamp(self.offset + delta, 0, maxOff)
		self:Render()
	end
	function f:SetData(data, keepOffset)
		self.data = data or {}
		if not keepOffset then self.offset = 0 end
		self:Scroll(0)
	end
	f:SetScript("OnMouseWheel", function(self, delta) self:Scroll(-delta * 3) end)
	return f
end

-- Casilla de verificación simple con texto
function W.Check(parent, label, onClick)
	local cb = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
	cb:SetSize(22, 22)
	cb.label = W.Text(cb, 12, COL.white)
	cb.label:SetPoint("LEFT", cb, "RIGHT", 2, 0)
	cb.label:SetText(label)
	cb:SetScript("OnClick", function(self) onClick(self:GetChecked() and true or false) end)
	return cb
end

-- Enlace de objeto por ID (si el juego aún no lo tiene en caché, lo pide y devuelve nil)
function W.ItemLink(id)
	local _, link = API.GetItemInfo(id)
	if link then return link end
	if ns.QueueItemRequest then
		ns.QueueItemRequest(id)
	elseif API.RequestLoadItemDataByID then
		ns.Safe(API.RequestLoadItemDataByID, id)
	end
	return nil
end

-- Tooltip de objeto en una fila (con la comparación de GearAdvisor)
function W.ShowItemTooltip(owner, link, id)
	GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
	if link then
		GameTooltip:SetHyperlink(link)
	elseif id then
		GameTooltip:SetHyperlink("item:" .. id)
	end
	GameTooltip:Show()
end

-- Clic con modificadores en un objeto: Mayús = enlazar en el chat, Ctrl = probador
function W.HandleItemClick(link)
	if not link then return false end
	if IsModifiedClick and IsModifiedClick("CHATLINK") and ChatEdit_InsertLink then
		ChatEdit_InsertLink(link)
		return true
	end
	if IsModifiedClick and IsModifiedClick("DRESSUP") and DressUpItemLink then
		DressUpItemLink(link)
		return true
	end
	return false
end
