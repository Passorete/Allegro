-- Simulador mínimo de la API de World of Warcraft para probar la carga de Allegro fuera del juego.
-- No pretende ser fiel al juego: solo lo bastante para ejecutar los archivos en el orden del TOC,
-- lanzar los eventos de arranque, combate, misiones y bolsas, y detectar errores de Lua.
-- Uso: ver tools/sim/run.lua
local M = {}

M.errors = {}
M.chat = {}
M.unknownMethods = {}
M.clock = 1000
local timers = {}
local frames = {}            -- todos los marcos creados (para OnUpdate)
local eventFrames = {}       -- evento -> lista de marcos (orden de registro)

local function report(err)
	M.errors[#M.errors + 1] = tostring(err)
end
M.report = report

---------------------------------------------------------------------------
-- Objetos de interfaz
---------------------------------------------------------------------------
local Object = {}
Object.__index = function(self, k)
	local m = Object[k]
	if m ~= nil then return m end
	-- como en el juego: lo que no existe es nil (un método que falte en el simulador da error y se anota)
	if type(k) == "string" and string.sub(k, 1, 2) ~= "__" and string.match(k, "^%u%l") then
		M.unknownMethods[(rawget(self, "__kind") or "?") .. ":" .. k] = true
	end
	return nil
end

local function new(kind, name, parent)
	local o = setmetatable({
		__kind = kind, __name = name, __parent = parent, __shown = true, __scripts = {}, __hooks = {},
		__w = 100, __h = 20, __alpha = 1, __scale = 1, __points = {}, __text = nil, __level = 1,
		__events = {}, __attributes = {}, __children = {},
	}, Object)
	if parent and type(parent) == "table" and rawget(parent, "__children") then
		table.insert(parent.__children, o)
	end
	return o
end
M.newObject = new

-- tamaño y posición
function Object:SetSize(w, h) self.__w, self.__h = w or self.__w, h or self.__h self.__wset, self.__hset = true, true end
function Object:SetWidth(w) self.__w = w self.__wset = true end
function Object:SetHeight(h) self.__h = h self.__hset = true end
-- como en el juego: sin tamaño propio, el tamaño sale de los anclajes (dos lados anclados)
local Render
local function anchored(self, horiz)
	local pts = rawget(self, "__points")
	if not pts or #pts < 2 then return nil end
	local a, b = false, false
	for _, p in ipairs(pts) do
		local pt = p[1] or ""
		if horiz then
			if pt:find("LEFT") then a = true elseif pt:find("RIGHT") then b = true end
		else
			if pt:find("TOP") then a = true elseif pt:find("BOTTOM") then b = true end
		end
	end
	if not (a and b) then return nil end
	Render = Render or require("render")
	local l, t, r, bo = Render.Fresh(self)
	if not l then return nil end
	if horiz then return r - l end
	return bo - t
end
local textW
function Object:GetWidth()
	local w = anchored(self, true)
	if w then return w end
	-- un texto sin ancho fijo mide lo que su texto (como en el juego)
	if rawget(self, "__kind") == "FontString" and not rawget(self, "__wset") and textW then return textW(self) end
	return self.__w
end
function Object:GetHeight() return anchored(self, false) or self.__h end
function Object:GetSize() return self:GetWidth(), self:GetHeight() end
function Object:SetPoint(...) table.insert(self.__points, { ... }) end
function Object:ClearAllPoints() self.__points = {} end
function Object:SetAllPoints(rel)
	rel = rel or rawget(self, "__parent")
	self.__points = { { "TOPLEFT", rel, "TOPLEFT", 0, 0 }, { "BOTTOMRIGHT", rel, "BOTTOMRIGHT", 0, 0 } }
end
function Object:GetPoint(i)
	local p = self.__points[i or 1]
	if not p then return "CENTER", UIParent, "CENTER", 0, 0 end
	local a, b, c, d, e = p[1], p[2], p[3], p[4], p[5]
	if type(b) == "number" then return a, UIParent, a, b, c or 0 end -- SetPoint("TOPLEFT", x, y)
	if type(b) ~= "table" then return a, UIParent, b or a, c or 0, d or 0 end
	return a, b, c or a, d or 0, e or 0
end
function Object:GetNumPoints() return #self.__points end
function Object:GetCenter() return 512, 384 end
function Object:GetLeft() return 0 end
function Object:GetRight() return self.__w end
function Object:GetTop() return 768 end
function Object:GetBottom() return 0 end
function Object:GetRect() return 0, 0, self.__w, self.__h end
function Object:GetEffectiveScale() return 1 end
function Object:SetScale(s) self.__scale = s end
function Object:GetScale() return self.__scale end
function Object:SetAlpha(a) self.__alpha = a end
function Object:GetAlpha() return self.__alpha end
function Object:GetEffectiveAlpha() return self.__alpha end

-- visibilidad
function Object:Show()
	local was = self:IsVisible()
	self.__shown = true
	if not was and self:IsVisible() then self:__fire("OnShow") end
end
function Object:Hide()
	local was = self:IsVisible()
	self.__shown = false
	if was then self:__fire("OnHide") end
end
function Object:SetShown(v) if v then self:Show() else self:Hide() end end
function Object:IsShown() return self.__shown end
function Object:IsVisible()
	local o = self
	while o do
		if not o.__shown then return false end
		o = rawget(o, "__parent")
	end
	return true
end

-- jerarquía
function Object:SetParent(p)
	local old = rawget(self, "__parent")
	if old == p then return end
	-- como en el juego: deja de ser hijo del anterior (si no, se dibujaría y contaría dos veces)
	local list = old and rawget(old, "__children")
	if list then
		for i = #list, 1, -1 do if list[i] == self then table.remove(list, i) end end
	end
	self.__parent = p
	if p and rawget(p, "__children") then table.insert(p.__children, self) end
end
function Object:GetParent() return self.__parent end
function Object:GetName() return self.__name end
function Object:GetObjectType() return self.__kind end
function Object:IsObjectType(t) return self.__kind == t end
function Object:GetChildren() return unpack(self.__children) end
function Object:SetFrameStrata(s) self.__strata = s end
function Object:GetFrameStrata() return self.__strata or "MEDIUM" end
function Object:SetFrameLevel(l) self.__level = l self.__levelSet = true end
-- como en el juego: sin nivel propio, el del padre + 1 (lo mismo que calcula el render)
function Object:GetFrameLevel()
	if self.__levelSet then return self.__level end
	local p = rawget(self, "__parent")
	if p and p ~= self and p.GetFrameLevel then return (p:GetFrameLevel() or 0) + 1 end
	return self.__level or 0
end
function Object:SetID(id) self.__id = id end
function Object:GetID() return self.__id or 0 end
function Object:SetAttribute(k, v) self.__attributes[k] = v end
function Object:GetAttribute(k) return self.__attributes[k] end

-- scripts y eventos
function Object:SetScript(name, fn) self.__scripts[name] = fn end
function Object:GetScript(name) return self.__scripts[name] end
function Object:HasScript() return true end
function Object:HookScript(name, fn)
	self.__hooks[name] = self.__hooks[name] or {}
	table.insert(self.__hooks[name], fn)
end
function Object:__fire(name, ...)
	local fn = self.__scripts[name]
	if fn then
		local ok, err = pcall(fn, self, ...)
		if not ok then report(name .. ": " .. tostring(err)) end
	end
	for _, h in ipairs(self.__hooks[name] or {}) do
		local ok, err = pcall(h, self, ...)
		if not ok then report(name .. " (hook): " .. tostring(err)) end
	end
end
function Object:RegisterEvent(ev)
	if M.knownEvents and not M.knownEvents[ev] then error("Attempt to register unknown event \"" .. ev .. "\"") end
	if self.__events[ev] then return end
	self.__events[ev] = true
	eventFrames[ev] = eventFrames[ev] or {}
	table.insert(eventFrames[ev], self)
end
Object.RegisterUnitEvent = Object.RegisterEvent
function Object:UnregisterEvent(ev)
	self.__events[ev] = nil
	local list = eventFrames[ev]
	if list then for i = #list, 1, -1 do if list[i] == self then table.remove(list, i) end end end
end
function Object:UnregisterAllEvents() for ev in pairs(self.__events) do self:UnregisterEvent(ev) end end
function Object:IsEventRegistered(ev) return self.__events[ev] == true end

-- ratón y movimiento
for _, m in ipairs({ "EnableMouse", "EnableMouseWheel", "SetMovable", "SetResizable", "RegisterForDrag",
	"RegisterForClicks", "SetClampedToScreen", "SetToplevel", "StartMoving", "StopMovingOrSizing",
	"SetHitRectInsets", "SetMouseClickEnabled", "SetMouseMotionEnabled", "SetIgnoreParentScale",
	"SetFixedFrameStrata", "SetFixedFrameLevel", "SetPropagateKeyboardInput", "Raise", "Lower", "SetUserPlaced",
	"SetDontSavePosition", "SetFlattensRenderLayers", "SetPassThroughButtons", "LockHighlight", "UnlockHighlight",
	"SetMotionScriptsWhileDisabled", "SetResizeBounds", "SetMinResize", "SetMaxResize", "SetHighlightLocked" }) do
	Object[m] = function() end
end
function Object:SetClipsChildren(v) self.__clips = v and true or nil end
function Object:DoesClipChildren() return self.__clips == true end
function Object:IsMouseOver() return false end
function Object:IsMovable() return true end
function Object:IsMouseEnabled() return true end

-- fondo (BackdropTemplate)
function Object:SetBackdrop(b) self.__backdrop = b end
function Object:SetBackdropColor() end
function Object:SetBackdropBorderColor() end
function Object:ApplyBackdrop() end

-- capas
function Object:CreateTexture(name, layer, template, sublevel)
	local t = new("Texture", name, self)
	t.__layer = layer
	t.__sub = sublevel
	return t
end
function Object:GetDrawLayer() return self.__layer or "ARTWORK", self.__sub or 0 end
function Object:GetRegions()
	local out = {}
	for _, c in ipairs(self.__children) do
		if c.__kind == "Texture" or c.__kind == "FontString" then out[#out + 1] = c end
	end
	return unpack(out)
end
function Object:CreateMaskTexture(name) return new("MaskTexture", name, self) end
function Object:CreateFontString(name, layer, template)
	local f = new("FontString", name, self)
	f.__layer = layer
	return f
end
function Object:CreateLine(name) return new("Line", name, self) end
function Object:CreateAnimationGroup(name)
	local g = new("AnimationGroup", name, self)
	g.__anims = {}
	return g
end
function Object:CreateAnimation(kind, name)
	local a = new("Animation", name, self)
	a.__animKind = kind
	return a
end

-- texturas
function Object:SetRotation(r) self.__rot = r end
function Object:GetRotation() return self.__rot or 0 end
for _, m in ipairs({ "SetTexture", "SetTexCoord", "SetVertexColor", "SetColorTexture", "SetBlendMode", "SetDesaturated",
	"SetRotation", "SetGradient", "SetAtlas", "SetDrawLayer", "AddMaskTexture", "RemoveMaskTexture", "SetSnapToPixelGrid",
	"SetTexelSnappingBias", "SetHorizTile", "SetVertTile",
	"SetGradientAlpha", "SetMask", "SetDesaturation" }) do
	if not Object[m] then Object[m] = function(self, a) if m == "SetTexture" then self.__tex = a end end end
end
-- 5.2: líneas (Line) para el render: extremos y grosor
function Object:SetStartPoint(point, rel, x, y)
	if type(rel) == "number" then rel, x, y = nil, rel, x end
	self.__sp = { point or "CENTER", rel, x or 0, y or 0 }
end
function Object:SetEndPoint(point, rel, x, y)
	if type(rel) == "number" then rel, x, y = nil, rel, x end
	self.__ep = { point or "CENTER", rel, x or 0, y or 0 }
end
function Object:SetThickness(t) self.__thick = t end
function Object:GetThickness() return self.__thick or 1 end
-- 5.0: lo visual se guarda para el render (tools/sim/render.lua)
function Object:SetTexture(a)
	self.__tex = a
	if a ~= nil then self.__color, self.__grad, self.__atlas = nil, nil, nil end
end
function Object:SetColorTexture(r, g, b, a) self.__color = { r or 1, g or 1, b or 1, a or 1 } self.__tex, self.__grad = nil, nil end
function Object:SetVertexColor(r, g, b, a) self.__vc = { r or 1, g or 1, b or 1, a or 1 } end
function Object:GetVertexColor() local c = self.__vc or { 1, 1, 1, 1 } return c[1], c[2], c[3], c[4] end
function Object:SetTexCoord(...) self.__coord = { ... } end
function Object:SetAtlas(a) self.__atlas = a end
function Object:SetGradient(orient, c1, c2)
	local function rgba(c) if type(c) == "table" then return { c.r or 1, c.g or 1, c.b or 1, c.a or 1 } end return { 1, 1, 1, 1 } end
	self.__grad = { orient, rgba(c1), rgba(c2) }
end
function Object:SetGradientAlpha(orient, r1, g1, b1, a1, r2, g2, b2, a2)
	self.__grad = { orient, { r1, g1, b1, a1 }, { r2, g2, b2, a2 } }
end
function Object:SetBlendMode(m) self.__blend = m end
function Object:SetDrawLayer(l, sub) self.__layer = l self.__sub = sub end
function Object:GetTexture() return self.__tex end
function Object:GetVertexColor() return 1, 1, 1, 1 end

-- texto
function Object:SetFont(path, size, flags) self.__font = { path, size or 12, flags or "" } return true end
function Object:GetFont() local f = self.__font or { "Fonts\\FRIZQT__.TTF", 12, "" } return f[1], f[2], f[3] end
function Object:SetFontObject(o) self.__fontObj = o end
function Object:SetText(t) self.__text = t if M.textLog and t then M.textLog[#M.textLog + 1] = tostring(t) end end
function Object:GetText() return self.__text end
function Object:SetFormattedText(fmt, ...) self.__text = string.format(fmt, ...) if M.textLog then M.textLog[#M.textLog + 1] = self.__text end end
-- Ancho aproximado de la letra del juego (Friz Quadrata), por carácter y en fracción del tamaño:
-- medido contra la captura de un jugador (tools/sim/textcheck.js usa la misma escala)
local NARROW, MID, WIDE = "[ilj%.,:;'|!]", "[frtI%-%(%)%[%]/]", "[mwMW]"
function textW(self)
	local t = tostring(self.__text or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T.-|t", "  ")
	local size = self.__font and self.__font[2] or 12
	local w = 0
	for ch in t:gmatch("[%z\1-\127\194-\244][\128-\191]*") do
		if ch == " " then w = w + 0.32
		elseif ch:find("^" .. NARROW .. "$") then w = w + 0.32
		elseif ch:find("^" .. MID .. "$") then w = w + 0.45
		elseif ch:find("^" .. WIDE .. "$") then w = w + 0.98
		elseif ch:find("^%u$") or ch:find("^%d$") then w = w + 0.74
		elseif ch == "\194\183" then w = w + 0.45 -- ·
		else w = w + 0.65 end
	end
	return w * size * 1.03 -- algo de margen
end
function Object:GetStringWidth() return textW(self) end
function Object:GetUnboundedStringWidth() return textW(self) end
function Object:GetStringHeight()
	-- con ajuste de línea y ancho conocido: cuántas líneas salen
	local size = self.__font and self.__font[2] or 12
	local width = self.__wrap ~= false and self:GetWidth()
	if not width or width <= 0 then return size end
	local lines = 0
	for seg in (tostring(self.__text or "") .. "\n"):gmatch("(.-)\n") do
		local w = textW({ __text = seg, __font = self.__font })
		lines = lines + math.max(1, math.ceil(w / width))
	end
	return lines * (size + 2)
end
function Object:GetLineHeight() return 12 end
function Object:GetNumLines() return 1 end
for _, m in ipairs({ "SetNonSpaceWrap", "SetShadowOffset",
	"SetShadowColor", "SetMaxLines", "SetSpacing", "SetIndentedWordWrap", "SetTextHeight", "SetTextScale" }) do
	Object[m] = function() end
end
function Object:SetTextColor(r, g, b, a) self.__tc = { r or 1, g or 1, b or 1, a or 1 } end
function Object:GetTextColor() local c = self.__tc or { 1, 1, 1, 1 } return c[1], c[2], c[3], c[4] end
function Object:SetJustifyH(j) self.__jh = j end
function Object:SetJustifyV(j) self.__jv = j end
function Object:SetWordWrap(w) self.__wrap = w end
function Object:CanWordWrap() return self.__wrap ~= false end

-- botones
function Object:Click(button) self:__fire("OnClick", button or "LeftButton", false) end
function Object:Enable() self.__disabled = false end
function Object:Disable() self.__disabled = true end
function Object:IsEnabled() return not self.__disabled end
function Object:SetEnabled(v) self.__disabled = not v end
for _, m in ipairs({ "SetHighlightTexture", "SetPushedTexture", "SetDisabledTexture",
	"SetCheckedTexture", "SetNormalFontObject", "SetHighlightFontObject", "SetDisabledFontObject", "SetButtonState" }) do
	Object[m] = function() end
end
function Object:SetNormalTexture(t)
	if type(t) == "table" then self.__normal = t
	else self.__normal = self.__normal or new("Texture", nil, self) self.__normal:SetAllPoints(self) self.__normal.__tex = t end
end
function Object:SetFontString(fs) self.__fs = fs end
function Object:GetNormalTexture() self.__normal = self.__normal or new("Texture", nil, self) return self.__normal end
function Object:GetHighlightTexture() self.__hl = self.__hl or new("Texture", nil, self) self.__hl.__layer = "HIGHLIGHT" return self.__hl end
function Object:GetPushedTexture() self.__pushed = self.__pushed or new("Texture", nil, self) self.__pushed.__hidden = true return self.__pushed end
function Object:GetFontString() self.__fs = self.__fs or new("FontString", nil, self) return self.__fs end
function Object:SetChecked(v) self.__checked = v and true or false end
function Object:GetChecked() return self.__checked == true end

-- desplazamiento
function Object:SetScrollChild(c) self.__scrollChild = c end
function Object:GetScrollChild() return self.__scrollChild end
function Object:SetVerticalScroll(v) self.__vscroll = v end
function Object:GetVerticalScroll() return self.__vscroll or 0 end
function Object:GetVerticalScrollRange() return 0 end
function Object:SetHorizontalScroll() end
function Object:UpdateScrollChildRect() end

-- cuadros de texto
for _, m in ipairs({ "SetAutoFocus", "SetTextInsets", "ClearFocus", "SetFocus", "SetMaxLetters", "SetNumeric",
	"HighlightText", "SetCursorPosition", "SetMultiLine", "Insert", "SetHistoryLines", "AddHistoryLine",
	"SetBlinkSpeed", "SetCountInvisibleLetters" }) do
	Object[m] = function() end
end
function Object:HasFocus() return false end

-- enfriamiento
function Object:SetCooldown() end
function Object:Clear() end
function Object:SetDrawEdge() end
function Object:SetHideCountdownNumbers() end
function Object:SetSwipeColor() end
function Object:SetReverse() end
function Object:SetDrawBling() end

-- animaciones
function Object:Play() self.__playing = true end
function Object:Stop() self.__playing = false end
function Object:Pause() self.__playing = false end
function Object:IsPlaying() return self.__playing == true end
for _, m in ipairs({ "SetLooping", "SetFromAlpha", "SetToAlpha", "SetDuration", "SetSmoothing", "SetOffset",
	"SetStartDelay", "SetEndDelay", "SetOrder", "SetScaleFrom", "SetScaleTo", "SetOrigin", "SetDegrees",
	"SetChildKey", "SetTarget", "SetToFinalAlpha", "SetFromScale", "SetToScale", "SetChange" }) do
	Object[m] = function() end
end

-- barras de estado
function Object:SetMinMaxValues(a, b) self.__min, self.__max = a, b end
function Object:GetMinMaxValues() return self.__min or 0, self.__max or 1 end
function Object:SetValue(v) self.__value = v end
function Object:GetValue() return self.__value or 0 end
function Object:SetStatusBarTexture(t) self.__sbt = t end
function Object:SetStatusBarColor(r, g, b, a) self.__sbc = { r or 1, g or 1, b or 1, a or 1 } end
function Object:GetStatusBarTexture() return new("Texture", nil, self) end
function Object:SetOrientation() end

-- deslizadores y otros
for _, m in ipairs({ "SetValueStep", "SetObeyStepOnDrag", "SetThumbTexture", "SetStepsPerPage", "SetEnabled",
	"SetHitRectInsets", "SetFrameRef", "SetPassThroughButtons", "SetDrawSwipe", "SetSwipeTexture", "SetModel",
	"SetCamera", "SetPortraitZoom", "SetDisplayInfo", "SetUnit", "SetMaskTexture", "SetFont", "SetJustifyH" }) do
	if not Object[m] then Object[m] = function() end end
end
function Object:GetThumbTexture() return new("Texture", nil, self) end
function Object:GetValueStep() return 1 end

-- modelo, minimapa...
function Object:SetZoom() end
function Object:GetZoom() return 0 end

---------------------------------------------------------------------------
-- Tooltip
---------------------------------------------------------------------------
local function newTooltip(name)
	local tt = new("GameTooltip", name, nil)
	tt.__lines = {}
	function tt:SetOwner(owner) self.__owner = owner self.__lines = {} self.__unit, self.__link = nil, nil end
	function tt:GetOwner() return self.__owner end
	function tt:ClearLines() self.__lines = {} end
	function tt:AddLine(t) table.insert(self.__lines, tostring(t)) if M.textLog then M.textLog[#M.textLog + 1] = tostring(t) end end
	function tt:AddDoubleLine(a, b) table.insert(self.__lines, tostring(a) .. " | " .. tostring(b)) if M.textLog then M.textLog[#M.textLog + 1] = tostring(a) M.textLog[#M.textLog + 1] = tostring(b) end end
	function tt:SetText(t) self.__lines = { tostring(t) } end
	function tt:NumLines() return #self.__lines end
	function tt:GetUnit() if self.__unit then return M.unitName(self.__unit), self.__unit end end
	function tt:GetItem() if self.__link then return "Objeto", self.__link end end
	function tt:SetMinimumWidth() end
	function tt:SetPadding() end
	function tt:AddTexture() end
	function tt:SetUnit(unit) self.__lines = {} self.__unit = unit self:__fire("OnTooltipSetUnit") M.tooltipPost("Unit", self) end
	function tt:SetHyperlink(link)
		self.__lines = {} self.__link = link
		self:__fire("OnTooltipSetItem")
		M.tooltipPost("Item", self)
	end
	tt.SetBagItem = function(self, bag, slot) self:SetHyperlink(M.bagLink(bag, slot)) end
	tt.SetInventoryItem = function(self, unit, slot) self:SetHyperlink(GetInventoryItemLink(unit, slot)) end
	tt.SetQuestItem = function(self, kind, i) self:SetHyperlink(M.questFrameLink(kind, i)) end
	tt.SetQuestLogItem = function(self, kind, i) self:SetHyperlink(M.questFrameLink(kind, i)) end
	tt.IsForbidden = function() return false end
	tt.GetTooltipData = function() return nil end
	return tt
end

---------------------------------------------------------------------------
-- Temporizadores y bucle
---------------------------------------------------------------------------
function M.after(sec, fn) table.insert(timers, { at = M.clock + sec, fn = fn }) end
function M.ticker(sec, fn, n)
	local t = { cancelled = false }
	local count = 0
	local function tick()
		if t.cancelled then return end
		count = count + 1
		local ok, err = pcall(fn, t)
		if not ok then report("ticker: " .. tostring(err)) end
		if not n or count < n then M.after(sec, tick) end
	end
	M.after(sec, tick)
	function t:Cancel() self.cancelled = true end
	function t:IsCancelled() return self.cancelled end
	return t
end

function M.advance(seconds, step)
	step = step or 0.1
	local target = M.clock + seconds
	while M.clock < target - 1e-9 do
		M.clock = M.clock + step
		-- temporizadores vencidos
		local due = {}
		for i = #timers, 1, -1 do
			if timers[i].at <= M.clock then table.insert(due, 1, table.remove(timers, i)) end
		end
		table.sort(due, function(a, b) return a.at < b.at end)
		for _, t in ipairs(due) do
			local ok, err = pcall(t.fn)
			if not ok then report("timer: " .. tostring(err)) end
		end
		-- OnUpdate de los marcos visibles
		for i = 1, #frames do
			local f = frames[i]
			local fn = f.__scripts.OnUpdate
			if fn and f:IsVisible() then
				local ok, err = pcall(fn, f, step)
				if not ok then report("OnUpdate " .. tostring(f.__name) .. ": " .. tostring(err)) end
			end
		end
	end
end

function M.fire(event, ...)
	local list = eventFrames[event]
	if not list then return end
	local copy = {}
	for i, f in ipairs(list) do copy[i] = f end
	for _, f in ipairs(copy) do
		local fn = f.__scripts.OnEvent
		if fn then
			local ok, err = pcall(fn, f, event, ...)
			if not ok then report(event .. ": " .. tostring(err)) end
		end
	end
end

-- Eventos que algún marco tiene registrados (para el modo de prueba de fuerza bruta)
function M.registeredEvents()
	local t = {}
	for ev, list in pairs(eventFrames) do
		if #list > 0 then t[#t + 1] = ev end
	end
	table.sort(t)
	return t
end

function M.createFrame(kind, name, parent, template)
	local f
	if kind == "GameTooltip" then f = newTooltip(name) f.__parent = parent else f = new(kind, name, parent) end
	if kind == "QuestPOIFrame" then
		f.blobs = {}
		f.DrawBlob = function(self, id, on) if on then self.blobs[id] = true end end
		f.DrawNone = function(self) self.blobs = {} end
		for _, m in ipairs({ "SetMapID", "SetFillTexture", "SetBorderTexture", "SetBorderScalar", "SetFillAlpha",
			"SetBorderAlpha", "EnableMerging", "EnableSmoothing", "SetNumSplinePoints" }) do f[m] = function() end end
		f.UpdateMouseOverTooltip = function() return nil end
	end
	if kind == "UnitPositionFrame" then
		-- el juego dibuja las unidades en su sitio; aquí solo se guarda qué se le pidió
		f.units = {}
		f.SetUiMapID = function(self, id) self.uiMapID = id end
		f.GetUiMapID = function(self) return self.uiMapID end
		f.ClearUnits = function(self) self.units = {} end
		f.AddUnit = function(self, unit) self.units[#self.units + 1] = unit end
		f.FinalizeUnits = function(self) self.finalized = true end
	end
	f.__template = template
	if name then _G[name] = f end
	table.insert(frames, f)
	if template and string.find(template, "BackdropTemplate", 1, true) then f.backdropInfo = nil end
	if kind == "ScrollFrame" or kind == "Frame" or kind == "Button" then end
	if kind == "Cooldown" then end
	return f
end

M.newTooltip = newTooltip
return M
