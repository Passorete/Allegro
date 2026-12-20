-- Quest Radar · componentes de interfaz (interruptores, deslizadores, selectores...)
local _, TS = ...; local ns = TS.QR
local UI = {}
ns.UI = UI

-- Colores del estilo común de Allegro (Core/Theme.lua)
local TC = TS.Theme.C
local C = {
    bg     = { TC.bg[1], TC.bg[2], TC.bg[3], 0.98 },
    side   = TC.side,
    panel  = TC.panel,
    panel2 = TC.panel2,
    border = TC.border,
    text   = TC.text,
    muted  = TC.muted,
    accent = TC.accent,
    off    = TC.off,
}
UI.C = C

function UI.Font(parent, size, color, flags, layer)
    local fs = parent:CreateFontString(nil, layer or "OVERLAY")
    fs:SetFont(STANDARD_TEXT_FONT, size or 12, flags or "")
    local c = color or C.text
    fs:SetTextColor(c[1], c[2], c[3], c[4] or 1)
    fs:SetJustifyH("LEFT")
    if TS and TS.Theme then TS.Theme.Fit(fs) end -- que el texto quepa (Core/Theme.lua)
    return fs
end

function UI.Backdrop(f, bg, border)
    if not f.SetBackdrop then Mixin(f, BackdropTemplateMixin) end
    f:SetBackdrop({ bgFile = ns.WHITE, edgeFile = ns.WHITE, edgeSize = 1 })
    f:SetBackdropColor(unpack(bg or C.panel))
    f:SetBackdropBorderColor(unpack(border or C.border))
end

local function Solid(parent, layer, color)
    local t = parent:CreateTexture(nil, layer or "ARTWORK")
    t:SetTexture(ns.WHITE)
    t:SetVertexColor(unpack(color))
    return t
end
UI.Solid = Solid

local function Hover(row)
    row.hover = Solid(row, "BACKGROUND", { 1, 1, 1, 0.035 })
    row.hover:SetAllPoints()
    row.hover:Hide()
    row:HookScript("OnEnter", function() row.hover:Show() end)
    row:HookScript("OnLeave", function() row.hover:Hide() end)
end

-- Etiqueta + descripción a la izquierda de una fila
local function Labels(row, label, desc, rightPad)
    row.label = UI.Font(row, 13, C.text)
    row.label:SetPoint("TOPLEFT", 10, desc and -7 or -9)
    row.label:SetPoint("RIGHT", row, "RIGHT", -(rightPad or 10), 0)
    row.label:SetText(label)
    if desc then
        row.desc = UI.Font(row, 11, C.muted)
        row.desc:SetPoint("TOPLEFT", row.label, "BOTTOMLEFT", 0, -3)
        row.desc:SetPoint("RIGHT", row, "RIGHT", -(rightPad or 10), 0)
        row.desc:SetWordWrap(true)
        row.desc:SetText(desc)
    end
end

---------------------------------------------------------------------------
-- Interruptor (on/off)
---------------------------------------------------------------------------
function UI.Toggle(parent, label, desc, get, set)
    local row = CreateFrame("Button", nil, parent)
    row:SetHeight(desc and 46 or 32)
    Hover(row)
    Labels(row, label, desc, 64)

    local track = row:CreateTexture(nil, "ARTWORK")
    track:SetTexture(ns.MEDIA .. "pill")
    track:SetSize(40, 22)
    track:SetPoint("RIGHT", -10, 0)

    local knob = row:CreateTexture(nil, "OVERLAY")
    knob:SetTexture(ns.MEDIA .. "circle")
    knob:SetSize(16, 16)

    row.pos = 0
    local function Place(p)
        knob:ClearAllPoints()
        knob:SetPoint("LEFT", track, "LEFT", 3 + p * 18, 0)
        local r = C.off[1] + (C.accent[1] - C.off[1]) * p
        local g = C.off[2] + (C.accent[2] - C.off[2]) * p
        local b = C.off[3] + (C.accent[3] - C.off[3]) * p
        track:SetVertexColor(r, g, b)
    end

    -- la animación solo corre mientras el interruptor se mueve
    local function Animate(self, dt)
        local target = self.value and 1 or 0
        local step = dt * 8
        if math.abs(target - self.pos) <= step then
            self.pos = target
            self:SetScript("OnUpdate", nil)
        elseif target > self.pos then
            self.pos = self.pos + step
        else
            self.pos = self.pos - step
        end
        Place(self.pos)
    end

    function row:Refresh(instant)
        self.value = get() and true or false
        local target = self.value and 1 or 0
        if instant or not self:IsVisible() then
            self.pos = target
            Place(self.pos)
            self:SetScript("OnUpdate", nil)
        elseif self.pos ~= target then
            self:SetScript("OnUpdate", Animate)
        end
        local a = self.disabled and 0.4 or 1
        self:SetAlpha(a)
    end

    row:SetScript("OnClick", function(self)
        if self.disabled then return end
        local v = not get()
        set(v)
        ns.PlaySound(v and ns.SOUNDS.click or ns.SOUNDS.clickOff)
        self:Refresh()
    end)
    row:Refresh(true)
    return row
end

---------------------------------------------------------------------------
-- Deslizador
---------------------------------------------------------------------------
function UI.Slider(parent, label, minV, maxV, step, get, set, fmt)
    local row = CreateFrame("Frame", nil, parent)
    row:SetHeight(52)
    row:EnableMouse(true)
    Hover(row)
    Labels(row, label, nil, 70)

    row.valueText = UI.Font(row, 13, C.accent)
    row.valueText:SetPoint("TOPRIGHT", -10, -9)
    row.valueText:SetJustifyH("RIGHT")

    local s = CreateFrame("Slider", nil, row)
    s:SetOrientation("HORIZONTAL")
    s:SetPoint("BOTTOMLEFT", 10, 10)
    s:SetPoint("BOTTOMRIGHT", -10, 10)
    s:SetHeight(16)
    s:SetMinMaxValues(minV, maxV)
    s:SetValueStep(step)
    s:SetObeyStepOnDrag(true)
    s:EnableMouseWheel(true)

    local bg = Solid(s, "BACKGROUND", C.off)
    bg:SetPoint("LEFT")
    bg:SetPoint("RIGHT")
    bg:SetHeight(4)

    local thumb = s:CreateTexture(nil, "OVERLAY")
    thumb:SetTexture(ns.MEDIA .. "circle")
    thumb:SetSize(16, 16)
    s:SetThumbTexture(thumb)

    local fill = Solid(s, "ARTWORK", C.accent)
    fill:SetPoint("LEFT", bg, "LEFT")
    fill:SetPoint("RIGHT", thumb, "CENTER")
    fill:SetHeight(4)

    local function Show(v)
        row.valueText:SetText(fmt and fmt(v) or tostring(v))
    end

    s:SetScript("OnValueChanged", function(_, v, user)
        v = math.floor(v / step + 0.5) * step
        Show(v)
        if user and not row.updating then set(v) end
    end)
    s:SetScript("OnMouseWheel", function(self, delta)
        local v = math.max(minV, math.min(maxV, self:GetValue() + delta * step))
        self:SetValue(v)
        set(v)
    end)

    function row:Refresh()
        self.updating = true
        local v = get()
        s:SetValue(v)
        Show(v)
        self.updating = false
    end
    row.slider = s
    row:Refresh()
    return row
end

---------------------------------------------------------------------------
-- Selector de varias opciones (segmentos)
---------------------------------------------------------------------------
function UI.Segmented(parent, label, desc, options, get, set)
    local row = CreateFrame("Frame", nil, parent)
    row:SetHeight(desc and 82 or 64)
    Labels(row, label, desc, 10)

    local bar = CreateFrame("Frame", nil, row)
    bar:SetPoint("BOTTOMLEFT", 10, 8)
    bar:SetPoint("BOTTOMRIGHT", -10, 8)
    bar:SetHeight(30)
    UI.Backdrop(bar, C.panel2, C.border)

    row.buttons = {}
    for i, opt in ipairs(options) do
        local b = CreateFrame("Button", nil, bar)
        b.value = opt.value
        b.bg = Solid(b, "BACKGROUND", C.accent)
        b.bg:SetPoint("TOPLEFT", 2, -2)
        b.bg:SetPoint("BOTTOMRIGHT", -2, 2)
        b.text = UI.Font(b, 12, C.text)
        b.text:SetJustifyH("CENTER")
        if opt.icon then
            b.icon = b:CreateTexture(nil, "OVERLAY")
            b.icon:SetTexture(opt.icon)
            b.icon:SetSize(16, 16)
            b.text:SetPoint("CENTER", 10, 0)
            b.icon:SetPoint("RIGHT", b.text, "LEFT", -5, 0)
        else
            b.text:SetPoint("CENTER")
        end
        b.text:SetText(opt.text)
        b:SetScript("OnClick", function()
            set(opt.value)
            ns.PlaySound(ns.SOUNDS.click)
            row:Refresh()
        end)
        b:SetScript("OnEnter", function(self) if not self.selected then self.text:SetTextColor(unpack(C.text)) end end)
        b:SetScript("OnLeave", function() row:Refresh() end)
        row.buttons[i] = b
    end

    bar:SetScript("OnSizeChanged", function(self, w)
        local n = #row.buttons
        local bw = w / n
        for i, b in ipairs(row.buttons) do
            b:ClearAllPoints()
            b:SetPoint("TOPLEFT", self, "TOPLEFT", (i - 1) * bw, 0)
            b:SetSize(bw, 30)
        end
    end)

    function row:Refresh()
        local v = get()
        for _, b in ipairs(self.buttons) do
            b.selected = (b.value == v)
            b.bg:SetShown(b.selected)
            if b.selected then
                b.text:SetTextColor(0.08, 0.08, 0.1)
            else
                b.text:SetTextColor(unpack(C.muted))
            end
        end
    end
    row:Refresh()
    return row
end

---------------------------------------------------------------------------
-- Botón
---------------------------------------------------------------------------
function UI.Button(parent, text, width, onClick, primary)
    local b = CreateFrame("Button", nil, parent, "BackdropTemplate")
    b:SetSize(width or 120, 28)
    UI.Backdrop(b, primary and C.accent or C.panel2, primary and TS.Theme.C.accentDark or C.border)
    -- degradado suave (más claro arriba) y brillo al pasar el ratón
    local T = TS.Theme
    b.grad = b:CreateTexture(nil, "BORDER")
    b.grad:SetPoint("TOPLEFT", 1, -1)
    b.grad:SetPoint("BOTTOMRIGHT", -1, 1)
    if primary then T.Gradient(b.grad, "VERTICAL", T.C.accentDark, T.C.accent2)
    else T.Gradient(b.grad, "VERTICAL", T.C.panel, T.C.panelHi) end
    local hl = b:CreateTexture(nil, "HIGHLIGHT")
    hl:SetPoint("TOPLEFT", 1, -1)
    hl:SetPoint("BOTTOMRIGHT", -1, 1)
    hl:SetColorTexture(1, 1, 1, 0.07)
    b.text = UI.Font(b, 12, primary and { 0.08, 0.08, 0.1 } or C.text)
    b.text:SetPoint("CENTER")
    b.text:SetJustifyH("CENTER")
    b.text:SetText(text)
    b:SetScript("OnEnter", function(self)
        self:SetBackdropBorderColor(unpack(C.accent))
    end)
    b:SetScript("OnLeave", function(self)
        self:SetBackdropBorderColor(unpack(primary and C.accent or C.border))
    end)
    b:SetScript("OnClick", function(self)
        ns.PlaySound(ns.SOUNDS.click)
        onClick(self)
    end)
    return b
end

---------------------------------------------------------------------------
-- Título de sección y texto de ayuda
---------------------------------------------------------------------------
function UI.Section(parent, text)
    local f = CreateFrame("Frame", nil, parent)
    f.isSection = true -- el buscador de opciones lo usa como apartado
    f:SetHeight(28)
    f.text = UI.Font(f, 11, C.accent)
    f.text:SetPoint("BOTTOMLEFT", 10, 6)
    f.text:SetText(TS.Upper(text))
    local line = Solid(f, "ARTWORK", C.border)
    line:SetHeight(1)
    line:SetPoint("LEFT", f.text, "RIGHT", 8, 0)
    line:SetPoint("RIGHT", -10, 0)
    return f
end

function UI.Note(parent, text, icon)
    local f = CreateFrame("Frame", nil, parent)
    f.isNote = true -- explicación, no una opción (el buscador de opciones no la lista)
    f.text = UI.Font(f, 11, C.muted)
    f.text:SetWordWrap(true)
    f.text:SetText(text)
    if icon then
        f.icon = f:CreateTexture(nil, "ARTWORK")
        f.icon:SetTexture(icon)
        f.icon:SetSize(16, 16)
        f.icon:SetPoint("TOPLEFT", 10, -2)
        f.text:SetPoint("TOPLEFT", 32, -3)
    else
        f.text:SetPoint("TOPLEFT", 10, -2)
    end
    f.text:SetPoint("RIGHT", -10, 0)
    f:SetScript("OnSizeChanged", function(self)
        self:SetHeight(math.max(20, self.text:GetStringHeight() + 8))
    end)
    f:SetHeight(32)
    return f
end

-- Leyenda: iconos con su significado
function UI.Legend(parent, kinds)
    local f = CreateFrame("Frame", nil, parent)
    f:SetHeight(34)
    f.items = {}
    for i, kind in ipairs(kinds) do
        local item = CreateFrame("Frame", nil, f)
        item:SetSize(10, 26)
        item.icon = item:CreateTexture(nil, "ARTWORK")
        item.icon:SetTexture(ns.KindIcon(kind))
        item.icon:SetSize(22, 22)
        item.icon:SetPoint("LEFT")
        item.text = UI.Font(item, 12, C.text)
        item.text:SetPoint("LEFT", item.icon, "RIGHT", 5, 0)
        item.text:SetText(TS.T(ns.KINDS[kind].label))
        f.items[i] = item
    end
    f:SetScript("OnSizeChanged", function(self, w)
        local x, y = 10, 0
        for _, item in ipairs(self.items) do
            local iw = 22 + 5 + item.text:GetStringWidth() + 16
            if x + iw > w and x > 10 then
                x, y = 10, y + 28
            end
            item:ClearAllPoints()
            item:SetPoint("TOPLEFT", self, "TOPLEFT", x, -y - 4)
            item:SetWidth(iw)
            x = x + iw
        end
        self:SetHeight(y + 34)
    end)
    return f
end

---------------------------------------------------------------------------
-- Página con desplazamiento vertical
---------------------------------------------------------------------------
function UI.Page(parent)
    local scroll = CreateFrame("ScrollFrame", nil, parent)
    scroll:SetAllPoints()
    scroll:EnableMouseWheel(true)

    local child = CreateFrame("Frame", nil, scroll)
    child:SetSize(10, 10)
    scroll:SetScrollChild(child)
    scroll.child = child
    scroll.items = {}

    local bar = Solid(scroll, "OVERLAY", { 1, 1, 1, 0.18 })
    bar:SetWidth(3)
    bar:Hide()

    local function UpdateBar()
        local h, total = scroll:GetHeight(), child:GetHeight()
        if total <= h + 1 then bar:Hide() return end
        local th = math.max(24, h * h / total)
        local pos = scroll:GetVerticalScroll() / (total - h)
        bar:ClearAllPoints()
        bar:SetPoint("TOPRIGHT", scroll, "TOPRIGHT", -2, -(h - th) * pos)
        bar:SetHeight(th)
        bar:Show()
    end

    scroll:SetScript("OnMouseWheel", function(self, delta)
        local max = math.max(0, child:GetHeight() - self:GetHeight())
        local v = math.max(0, math.min(max, self:GetVerticalScroll() - delta * 40))
        self:SetVerticalScroll(v)
        UpdateBar()
    end)
    scroll:SetScript("OnSizeChanged", function(self, w)
        child:SetWidth(w)
        UpdateBar()
    end)

    -- añade un elemento debajo del anterior
    function scroll:Add(widget, gap)
        widget:SetParent(child)
        local prev = self.items[#self.items]
        widget:ClearAllPoints()
        if prev then
            widget:SetPoint("TOPLEFT", prev, "BOTTOMLEFT", 0, -(gap or 4))
            widget:SetPoint("TOPRIGHT", prev, "BOTTOMRIGHT", 0, -(gap or 4))
        else
            widget:SetPoint("TOPLEFT", child, "TOPLEFT", 14, -10)
            widget:SetPoint("TOPRIGHT", child, "TOPRIGHT", -14, -10)
        end
        self.items[#self.items + 1] = widget
        return widget
    end

    function scroll:Layout()
        local h = 20
        for _, w in ipairs(self.items) do
            local _, _, _, _, y = w:GetPoint(1)
            h = h + w:GetHeight() + math.abs(y or 0)
        end
        child:SetHeight(h)
        UpdateBar()
    end

    function scroll:Refresh()
        for _, w in ipairs(self.items) do
            if w.Refresh then w:Refresh() end
        end
        self:Layout()
    end
    return scroll
end

---------------------------------------------------------------------------
-- Botón de cerrar (X)
---------------------------------------------------------------------------
function UI.CloseButton(parent, onClick)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(28, 28)
    b.isCloseButton = true -- la ventana única de la suite lo oculta al encajar la ventana
    for _, a in ipairs({ 45, -45 }) do
        local t = Solid(b, "ARTWORK", C.muted)
        t:SetSize(14, 2)
        t:SetPoint("CENTER")
        t:SetRotation(math.rad(a))
        b[#b + 1] = t
    end
    b:SetScript("OnEnter", function(self) for _, t in ipairs(self) do t:SetVertexColor(unpack(C.text)) end end)
    b:SetScript("OnLeave", function(self) for _, t in ipairs(self) do t:SetVertexColor(unpack(C.muted)) end end)
    b:SetScript("OnClick", onClick or function() parent:Hide() end)
    return b
end

---------------------------------------------------------------------------
-- Ventana con el estilo de Quest Radar (cabecera, sombra, arrastrable)
---------------------------------------------------------------------------
function UI.Window(name, title, w, h)
    local f = CreateFrame("Frame", name, UIParent, "BackdropTemplate")
    f:SetSize(w, h)
    f:SetPoint("CENTER")
    f:SetFrameStrata("HIGH")
    f:SetToplevel(true)
    f:SetMovable(true)
    f:SetClampedToScreen(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    UI.Backdrop(f, C.bg, C.border)
    if name then tinsert(UISpecialFrames, name) end
    local shadow = f:CreateTexture(nil, "BACKGROUND", nil, -8)
    shadow:SetTexture(ns.MEDIA .. "glow")
    shadow:SetVertexColor(0, 0, 0, 0.6)
    shadow:SetPoint("TOPLEFT", -60, 60)
    shadow:SetPoint("BOTTOMRIGHT", 60, -60)
    f.shadow = shadow
    f.logo = f:CreateTexture(nil, "ARTWORK")
    f.logo:SetTexture(ns.MEDIA .. "logo")
    f.logo:SetSize(28, 28)
    f.logo:SetPoint("TOPLEFT", 14, -12)
    f.title = UI.Font(f, 16, C.text)
    f.title:SetPoint("LEFT", f.logo, "RIGHT", 10, 0)
    f.title:SetText(title)
    f.close = UI.CloseButton(f)
    f.close:SetPoint("TOPRIGHT", -8, -8)
    local line = Solid(f, "ARTWORK", C.border)
    line:SetPoint("TOPLEFT", 1, -52)
    line:SetPoint("TOPRIGHT", -1, -52)
    line:SetHeight(1)
    f.top = -53
    if name then TS:Send("SUITE_WINDOW", name, f) end
    return f
end

---------------------------------------------------------------------------
-- Pestañas horizontales (para ventanas)
---------------------------------------------------------------------------
function UI.Tabs(parent, defs, onSelect)
    local bar = CreateFrame("Frame", nil, parent)
    bar:SetHeight(34)
    bar.tabs = {}
    local x = 12
    for i, d in ipairs(defs) do
        local t = CreateFrame("Button", nil, bar)
        t.key = d.key
        t:SetHeight(34)
        t.icon = t:CreateTexture(nil, "ARTWORK")
        t.icon:SetTexture(d.icon)
        t.icon:SetSize(16, 16)
        t.icon:SetPoint("LEFT", 10, 0)
        t.text = UI.Font(t, 13, C.muted)
        t.text:SetPoint("LEFT", t.icon, "RIGHT", 7, 0)
        t.text:SetText(d.text)
        t:SetWidth(10 + 16 + 7 + t.text:GetStringWidth() + 14)
        t.bar = Solid(t, "ARTWORK", C.accent)
        t.bar:SetPoint("BOTTOMLEFT", 6, 0)
        t.bar:SetPoint("BOTTOMRIGHT", -6, 0)
        t.bar:SetHeight(2)
        t.hl = Solid(t, "HIGHLIGHT", { 1, 1, 1, 0.04 })
        t.hl:SetAllPoints()
        t:SetPoint("LEFT", bar, "LEFT", x, 0)
        x = x + t:GetWidth() + 4
        t:SetScript("OnClick", function()
            ns.PlaySound(ns.SOUNDS.click)
            bar:Select(d.key)
        end)
        bar.tabs[i] = t
    end
    function bar:Select(key)
        for _, t in ipairs(self.tabs) do
            local on = t.key == key
            t.bar:SetShown(on)
            t.text:SetTextColor(unpack(on and C.text or C.muted))
            t.icon:SetVertexColor(unpack(on and C.accent or C.muted))
        end
        self.current = key
        onSelect(key)
    end
    return bar
end

---------------------------------------------------------------------------
-- Cuadro de texto
---------------------------------------------------------------------------
function UI.EditBox(parent, width, placeholder, onChange)
    local box = CreateFrame("EditBox", nil, parent, "BackdropTemplate")
    box:SetSize(width, 30)
    UI.Backdrop(box, C.panel, C.border)
    box:SetAutoFocus(false)
    box:SetFont(STANDARD_TEXT_FONT, 13, "")
    box:SetTextColor(unpack(C.text))
    box:SetTextInsets(30, 10, 0, 0)
    box.icon = box:CreateTexture(nil, "ARTWORK")
    box.icon:SetTexture(ns.MEDIA .. "i_search")
    box.icon:SetVertexColor(unpack(C.muted))
    box.icon:SetSize(14, 14)
    box.icon:SetPoint("LEFT", 9, 0)
    box.ph = UI.Font(box, 13, C.muted)
    box.ph:SetPoint("LEFT", 30, 0)
    box.ph:SetText(placeholder or "")
    box:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    box:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
    box:SetScript("OnEditFocusGained", function(self) self:SetBackdropBorderColor(unpack(C.accent)) end)
    box:SetScript("OnEditFocusLost", function(self) self:SetBackdropBorderColor(unpack(C.border)) end)
    box:SetScript("OnTextChanged", function(self, user)
        local t = self:GetText() or ""
        self.ph:SetShown(t == "")
        if onChange then onChange(t, user) end
    end)
    return box
end

---------------------------------------------------------------------------
-- Lista con desplazamiento que reutiliza filas (para listas largas)
--   build(row)          crea el contenido de una fila nueva
--   fill(row, item, i)  rellena la fila con un elemento
---------------------------------------------------------------------------
function UI.List(parent, rowHeight, build, fill)
    local f = CreateFrame("Frame", nil, parent)
    f:EnableMouseWheel(true)
    f:SetClipsChildren(true)
    f.rows, f.items, f.offset = {}, {}, 0
    local bar = Solid(f, "OVERLAY", { 1, 1, 1, 0.18 })
    bar:SetWidth(3)
    bar:Hide()
    f.empty = UI.Font(f, 12, C.muted)
    f.empty:SetPoint("TOP", 0, -30)
    f.empty:SetJustifyH("CENTER")

    local function Visible() return math.max(1, math.floor(f:GetHeight() / rowHeight)) end

    function f:Refresh()
        local n = Visible()
        local maxOff = math.max(0, #self.items - n)
        if self.offset > maxOff then self.offset = maxOff end
        for i = 1, n do
            local row = self.rows[i]
            if not row then
                row = CreateFrame("Button", nil, self)
                row:SetHeight(rowHeight)
                row:SetPoint("TOPLEFT", 0, -(i - 1) * rowHeight)
                row:SetPoint("TOPRIGHT", -8, -(i - 1) * rowHeight)
                row.hl = Solid(row, "HIGHLIGHT", { 1, 1, 1, 0.05 })
                row.hl:SetAllPoints()
                build(row)
                self.rows[i] = row
            end
            local item = self.items[self.offset + i]
            if item then
                row.item = item
                fill(row, item, self.offset + i)
                row:Show()
            else
                row.item = nil
                row:Hide()
            end
        end
        for i = n + 1, #self.rows do self.rows[i]:Hide() end
        if #self.items > n then
            local h = self:GetHeight()
            local th = math.max(20, h * n / #self.items)
            bar:ClearAllPoints()
            bar:SetPoint("TOPRIGHT", self, "TOPRIGHT", -1, -(h - th) * (self.offset / maxOff))
            bar:SetHeight(th)
            bar:Show()
        else
            bar:Hide()
        end
        self.empty:SetShown(#self.items == 0)
    end

    function f:SetItems(items, keepOffset)
        self.items = items or {}
        if not keepOffset then self.offset = 0 end
        self:Refresh()
    end

    f:SetScript("OnMouseWheel", function(self, delta)
        self.offset = math.max(0, self.offset - delta * 3)
        self:Refresh()
    end)
    f:SetScript("OnSizeChanged", function(self) self:Refresh() end)
    return f
end

---------------------------------------------------------------------------
-- Menú contextual (clic derecho)
--   items = { { text=, icon=, func=, disabled=, checked=, color=, isTitle= }, ... }
---------------------------------------------------------------------------
local menu, catcher
function UI.ShowMenu(owner, items, anchor)
    if not menu then
        catcher = CreateFrame("Button", nil, UIParent)
        catcher:SetAllPoints(UIParent)
        catcher:SetFrameStrata("FULLSCREEN")
        catcher:RegisterForClicks("AnyUp")
        catcher:SetScript("OnClick", function() menu:Hide() end)
        catcher:Hide()
        menu = CreateFrame("Frame", "QuestRadarMenu", UIParent, "BackdropTemplate")
        menu:SetFrameStrata("FULLSCREEN_DIALOG")
        menu:SetClampedToScreen(true)
        UI.Backdrop(menu, C.bg, C.border)
        menu.buttons = {}
        menu:SetScript("OnHide", function() catcher:Hide() end)
        tinsert(UISpecialFrames, "QuestRadarMenu")
    end
    local width, y = 160, -6
    for i, it in ipairs(items) do
        local b = menu.buttons[i]
        if not b then
            b = CreateFrame("Button", nil, menu)
            b:SetHeight(24)
            b.icon = b:CreateTexture(nil, "ARTWORK")
            b.icon:SetSize(14, 14)
            b.icon:SetPoint("LEFT", 10, 0)
            b.text = UI.Font(b, 12, C.text)
            b.text:SetPoint("LEFT", 32, 0)
            b.hl = Solid(b, "HIGHLIGHT", { 1, 1, 1, 0.06 })
            b.hl:SetAllPoints()
            b.check = b:CreateTexture(nil, "ARTWORK")
            b.check:SetTexture(ns.MEDIA .. "i_check")
            b.check:SetVertexColor(unpack(C.accent))
            b.check:SetSize(12, 12)
            b.check:SetPoint("RIGHT", -10, 0)
            menu.buttons[i] = b
        end
        b:ClearAllPoints()
        b:SetPoint("TOPLEFT", 1, y)
        b:SetPoint("TOPRIGHT", -1, y)
        b.text:SetText(it.text)
        b.icon:SetShown(it.icon ~= nil)
        if it.icon then
            b.icon:SetTexture(it.icon)
            b.icon:SetVertexColor(unpack(it.iconColor or { 1, 1, 1 }))
        end
        b.check:SetShown(it.checked and true or false)
        local c = it.isTitle and C.accent or (it.disabled and C.muted) or it.color or C.text
        b.text:SetTextColor(c[1], c[2], c[3])
        b.hl:SetShown(not it.isTitle and not it.disabled)
        b:EnableMouse(not it.isTitle)
        b:SetScript("OnClick", function()
            if it.disabled then return end
            menu:Hide()
            ns.PlaySound(ns.SOUNDS.click)
            if it.func then it.func() end
        end)
        b:Show()
        width = math.max(width, b.text:GetStringWidth() + 32 + 34)
        y = y - 24
    end
    for i = #items + 1, #menu.buttons do menu.buttons[i]:Hide() end
    menu:SetSize(width, -y + 6)
    menu:ClearAllPoints()
    if anchor == "cursor" or not owner then
        local x, cy = GetCursorPosition()
        local s = UIParent:GetEffectiveScale()
        menu:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", x / s + 4, cy / s - 4)
    else
        menu:SetPoint("TOPLEFT", owner, "BOTTOMLEFT", 0, -2)
    end
    catcher:Show()
    menu:Show()
    return menu
end
