-- Tempo Suite - Guides/Window.lua
-- Ventana de la guía con el estilo de la suite: los pasos que tocan ahora, con casillas,
-- progreso, la distancia al siguiente punto y botones para seleccionar al objetivo y usar
-- el objeto del paso; debajo, la lista numerada de todos los pasos. También el selector de
-- guías (/tempo guia).
local _, TS = ...
local API = TS.API
local G = TS.Guide

local W = {}
G.Window = W

local UI, C
local frame, picker
local list, BuildList -- lista de pasos (más abajo)
local blocks = {}
local pendingSecure = false

local function Cfg() return G.db.window end

---------------------------------------------------------------------------
-- Textos
---------------------------------------------------------------------------
-- Colores del texto de las guías con la paleta de la suite: "|c#w" aviso, "|c#f" PNJ amistoso,
-- "|c#e" enemigo, "|c#l" botín, "|c#p" objeto que recoger, "|c#b" comprar
local PALETTE = {
	w = "ffff7a45", f = "ffffd75e", e = "ffff5050", l = "fff2f2f2", p = "ffd98cff", b = "ffffe680",
}
local function Colorize(text)
	if not text then return "" end
	text = text:gsub("|c#(%a)", function(k) return "|c" .. (PALETTE[k] or "ffffffff") end)
	-- iconos del texto más pequeños para que quepan en una línea
	text = text:gsub("|T([^:|]+):20|t", "|T%1:14|t")
	return text
end
W.Colorize = Colorize

local ICON = {
	accept = "quest", acceptmultiple = "quest", turnin = "turnin", complete = "kill", collect = "loot",
	["goto"] = "arrow", zone = "arrow", subzone = "arrow", fly = "arrow", hs = "arrow", deathskip = "arrow",
	xp = "levelup", train = "talk", trainer = "talk", vendor = "talk", fp = "talk", home = "talk",
	use = "interact", cast = "interact", usespell = "interact", equip = "levelup", text = "event",
	abandon = "abandon", destroy = "abandon", mob = "kill", target = "kill", unitscan = "kill",
}

local SHOW = {
	accept = true, acceptmultiple = true, turnin = true, complete = true, collect = true, xp = true,
	train = true, trainer = true, vendor = true, fp = true, fly = true, home = true, hs = true,
	zone = true, subzone = true, equip = true, abandon = true, destroy = true, cast = true,
	usespell = true, deathskip = true, text = true, skill = true, reputation = true, aura = true,
}

local function Progress(id, n)
	local o = id and n and G.Quest.Objectives(id)[n]
	if o and o.numRequired and o.numRequired > 1 then
		return string.format(" |cff9aa0aa(%d/%d)|r", o.numFulfilled or 0, o.numRequired)
	end
	return ""
end

-- Texto de un elemento (el de la guía o uno hecho a partir del juego)
local function ElementText(el)
	local c, a = el.cmd, el.args
	local id = tonumber(a[1])
	local text = el.text
	if c == "complete" then
		local n = tonumber(a[2])
		local o = id and n and G.Quest.Objectives(id)[n]
		return (text and text ~= "" and Colorize(text) or (o and o.text) or ("Objetivo de " .. G.Quest.Name(id))) .. Progress(id, n)
	elseif c == "collect" and not (text and text ~= "") then
		return string.format("Consigue %s |cff9aa0aa(%d/%d)|r", G.ItemName(id), G.ItemCount(id), tonumber(a[2]) or 1)
	end
	if text and text ~= "" then return Colorize(text) end
	if c == "accept" then return "Acepta |cffffd200" .. G.Quest.Name(id) .. "|r"
	elseif c == "turnin" then return "Entrega |cffffd200" .. G.Quest.Name(id) .. "|r"
	elseif c == "xp" then return "Sube al nivel " .. tostring(a[1]):gsub("^[<>]", "")
	elseif c == "train" then return "Aprende " .. (G.SpellName(id) or "el hechizo")
	elseif c == "trainer" then return "Habla con tu instructor"
	elseif c == "vendor" then return "Vende la basura"
	elseif c == "fp" then return "Descubre el vuelo de " .. (a[1] or "")
	elseif c == "fly" then return "Vuela a " .. (a[1] or "")
	elseif c == "home" then return "Fija tu piedra de hogar aquí"
	elseif c == "hs" then return "Usa tu piedra de hogar"
	elseif c == "zone" then return "Ve a " .. (G.MapName(G.MapID(a[1])) or a[1] or "")
	elseif c == "equip" then return "Equípate el objeto nuevo"
	elseif c == "abandon" then return "Abandona " .. G.Quest.Name(id)
	elseif c == "destroy" then return "Destruye " .. G.ItemName(id)
	elseif c == "deathskip" then return "Muere y resucita en el cementerio"
	end
	return nil
end
W.ElementText = ElementText

-- Objetivos a seleccionar (.target / .mob / .unitscan) y objeto a usar (.use) de los pasos visibles
-- Nombres en el idioma del juego. Las guías nombran a los PNJ y enemigos en inglés
-- (".target Deathguard Dillinger"), pero /targetexact necesita el nombre tal como sale en tu juego
-- ("Guardia de la Muerte Dillinger"). Pistas: el texto del paso trae el nombre traducido en color
-- (|c#fDillinger|r) y el juego da el nombre real de lo que tienes delante (ratón, objetivo, placas,
-- ventana de diálogo): si encaja con un nombre del paso se aprende y se guarda.
local function Lower(x) return x and x:lower() or "" end

local function LastWord(name)
	local w = name:match("([^%s]+)$")
	return w and #w >= 4 and w or nil
end

local function Learned(name)
	local db = G.db and G.db.names
	local loc = GetLocale and GetLocale() or "enUS"
	return db and db[loc] and db[loc][name]
end

local function Learn(name, localized)
	if not (G.db and name and localized) or name == localized then return end
	local loc = GetLocale and GetLocale() or "enUS"
	G.db.names = G.db.names or {}
	G.db.names[loc] = G.db.names[loc] or {}
	if G.db.names[loc][name] == localized then return end
	G.db.names[loc][name] = localized
	W:UpdateSecure()
end

-- Nombres en color del texto de un paso (amistosos y enemigos)
local function StepTokens(s, out)
	local function scan(text)
		if not text then return end
		for tok in text:gmatch("|c#[fe]([^|]+)|r") do
			tok = G.Trim(tok)
			if tok ~= "" then out[#out + 1] = tok end
		end
	end
	for _, note in ipairs(s.notes) do if G.Applies(note.filter) then scan(note.text) end end
	for _, el in ipairs(s.elements) do if G.Applies(el.filter) then scan(el.text) end end
	return out
end

-- ¿Es "tok" (traducido) el mismo personaje que "name" (inglés)? Comparten el nombre propio,
-- o es la única pista de un paso con un solo nombre.
local function SameUnit(name, tok, single)
	local lw = LastWord(name)
	if lw and Lower(tok):find(Lower(lw), 1, true) then return true end
	local tw = LastWord(tok)
	if tw and Lower(name):find(Lower(tw), 1, true) then return true end
	return single
end

-- Objetivos a seleccionar (.target / .mob / .unitscan) y objeto a usar (.use) de los pasos visibles
-- names: { { en = "Deathguard Dillinger", hints = { "Dillinger" } }, ... }
local function StepTargets()
	local names, seen, item = {}, {}, nil
	for k = #G.view, 1, -1 do
		local s = G.view[k]
		local here = {}
		for _, el in ipairs(s.elements) do
			if G.Applies(el.filter) then
				if (el.cmd == "target" or el.cmd == "unitscan" or el.cmd == "mob") and el.raw ~= "" then
					for name in (el.raw .. ","):gmatch("%s*(.-)%s*,") do
						name = name:gsub("^%+", "")
						name = G.Trim(name)
						if name ~= "" and not seen[name] and #names < 4 then
							seen[name] = true
							local e = { en = name, hints = {} }
							names[#names + 1] = e
							here[#here + 1] = e
						end
					end
				elseif el.cmd == "use" and not item then
					local id = tonumber(el.args[1])
					if id and G.ItemCount(id) > 0 then item = id end
				end
			end
		end
		if #here > 0 then
			local toks = StepTokens(s, {})
			for _, e in ipairs(here) do
				for _, tok in ipairs(toks) do
					if tok ~= e.en and SameUnit(e.en, tok, #here == 1 and #toks == 1) then e.hints[#e.hints + 1] = tok end
				end
			end
		end
	end
	return names, item
end

-- Nombre para mostrar: el aprendido, la pista del texto o el de la guía
local function DisplayName(e)
	return Learned(e.en) or e.hints[1] or e.en
end

-- Macro: de lo menos a lo más seguro (la última selección que acierta es la que queda):
-- parecido por el nombre propio, pistas del texto, nombre aprendido y nombre de la guía exactos
local MACRO_MAX = 255
local function TargetMacro(names)
	local prio, seenLine = {}, {}
	local function add(line)
		if not seenLine[line] then seenLine[line] = true prio[#prio + 1] = line end
	end
	for _, e in ipairs(names) do
		local l = Learned(e.en)
		if l then add("/targetexact " .. l) end
		add("/targetexact " .. e.en)
	end
	for _, e in ipairs(names) do
		for _, h in ipairs(e.hints) do add("/targetexact " .. h) end
	end
	for _, e in ipairs(names) do
		if not Learned(e.en) then
			for _, h in ipairs(e.hints) do add("/target " .. h) end
			local lw = LastWord(e.en)
			if lw then add("/target " .. lw) end
		end
	end
	local keep, len = {}, 0
	for _, line in ipairs(prio) do
		if len + #line + 1 <= MACRO_MAX then
			keep[#keep + 1] = line
			len = len + #line + 1
		end
	end
	local out = {}
	for i = #keep, 1, -1 do out[#out + 1] = keep[i] end
	return table.concat(out, "\n")
end
W.TargetMacro = TargetMacro

-- Aprender de una unidad que el juego te enseña (no jugadores)
local function LearnFromUnit(unit)
	if not (G.active and G.view and UnitExists and UnitExists(unit)) then return end
	if UnitIsPlayer and UnitIsPlayer(unit) then return end
	local ok, n = pcall(UnitName, unit)
	if not ok or type(n) ~= "string" or n == "" or (API.IsSecret and API.IsSecret(n)) then return end
	local names = StepTargets()
	for _, e in ipairs(names) do
		if n == e.en then return end
	end
	for _, e in ipairs(names) do
		if not Learned(e.en) then
			local match = false
			for _, h in ipairs(e.hints) do
				if n == h or Lower(n):find(Lower(h), 1, true) then match = true end
			end
			local lw = LastWord(e.en)
			if lw and Lower(n):find(Lower(lw), 1, true) then match = true end
			if match then Learn(e.en, n) return end
		end
	end
end
W.LearnFromUnit = LearnFromUnit
W.StepTargets = StepTargets

---------------------------------------------------------------------------
-- Construcción
---------------------------------------------------------------------------
local function SmallButton(parent, label, tip, onClick)
	local b = CreateFrame("Button", nil, parent)
	b:SetSize(20, 18)
	b.text = UI.Font(b, 13, C.muted, "OUTLINE")
	b.text:SetPoint("CENTER")
	b.text:SetText(label)
	b:SetScript("OnEnter", function(self)
		self.text:SetTextColor(unpack(C.text))
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:SetText(tip)
		GameTooltip:Show()
	end)
	b:SetScript("OnLeave", function(self)
		self.text:SetTextColor(unpack(C.muted))
		GameTooltip:Hide()
	end)
	b:SetScript("OnClick", onClick)
	return b
end

local function NewBlock()
	local b = CreateFrame("Button", nil, frame.body)
	b.bg = UI.Solid(b, "BACKGROUND", { 1, 1, 1, 0.03 })
	b.bg:SetAllPoints()
	b.box = CreateFrame("Button", nil, b)
	b.box:SetSize(14, 14)
	b.box:SetPoint("TOPLEFT", 4, -4)
	b.box.bg = UI.Solid(b.box, "BACKGROUND", { 1, 1, 1, 0.10 })
	b.box.bg:SetAllPoints()
	b.box.check = b.box:CreateTexture(nil, "ARTWORK")
	b.box.check:SetTexture(TS.MEDIA .. "i_check")
	b.box.check:SetAllPoints()
	b.box.check:Hide()
	b.box:SetScript("OnClick", function(self)
		local s = self:GetParent().step
		if s then G:Complete(s) end
	end)
	b.box:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_LEFT")
		GameTooltip:SetText("Marcar como hecho")
		GameTooltip:Show()
	end)
	b.box:SetScript("OnLeave", function() GameTooltip:Hide() end)
	b.label = UI.Font(b, 10, C.muted)
	b.label:SetPoint("TOPRIGHT", -4, -4)
	b.lines = {}
	return b
end

local function GetLine(b, i)
	local l = b.lines[i]
	if not l then
		l = {}
		l.icon = b:CreateTexture(nil, "ARTWORK")
		l.icon:SetSize(13, 13)
		l.text = UI.Font(b, 11, C.text)
		l.text:SetJustifyH("LEFT")
		l.text:SetWordWrap(true)
		b.lines[i] = l
	end
	return l
end

local function SecureButtons()
	-- seleccionar objetivo (macro /targetexact) y usar objeto: solo se crean y se tocan fuera de combate
	local t = CreateFrame("Button", "TempoSuiteGuideTarget", frame, "SecureActionButtonTemplate, BackdropTemplate")
	t:SetHeight(20)
	if API.IsRetail() then t:RegisterForClicks("AnyUp", "AnyDown") else t:RegisterForClicks("AnyUp") end
	t:SetAttribute("type", "macro")
	UI.Backdrop(t, { 0.2, 0.08, 0.08, 0.9 }, { 0.55, 0.2, 0.2, 0.9 })
	t.icon = t:CreateTexture(nil, "ARTWORK")
	t.icon:SetTexture(TS.MEDIA .. "kill")
	t.icon:SetSize(14, 14)
	t.icon:SetPoint("LEFT", 4, 0)
	t.text = UI.Font(t, 11, C.text)
	t.text:SetPoint("LEFT", t.icon, "RIGHT", 4, 0)
	t.text:SetPoint("RIGHT", -4, 0)
	t.text:SetWordWrap(false)
	t:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
		GameTooltip:SetText("Seleccionar (si está cerca)")
		for _, n in ipairs(self.names or {}) do GameTooltip:AddLine(n, 1, 1, 1) end
		GameTooltip:Show()
	end)
	t:SetScript("OnLeave", function() GameTooltip:Hide() end)
	t:Hide()
	frame.target = t

	local u = CreateFrame("Button", "TempoSuiteGuideItem", frame, "SecureActionButtonTemplate, BackdropTemplate")
	u:SetSize(20, 20)
	if API.IsRetail() then u:RegisterForClicks("AnyUp", "AnyDown") else u:RegisterForClicks("AnyUp") end
	u:SetAttribute("type", "item")
	UI.Backdrop(u, { 0, 0, 0, 0.8 }, C.border)
	u.icon = u:CreateTexture(nil, "ARTWORK")
	u.icon:SetPoint("TOPLEFT", 1, -1)
	u.icon:SetPoint("BOTTOMRIGHT", -1, 1)
	u:SetScript("OnEnter", function(self)
		if self.itemID then
			GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
			GameTooltip:SetItemByID(self.itemID)
			GameTooltip:Show()
		end
	end)
	u:SetScript("OnLeave", function() GameTooltip:Hide() end)
	u:Hide()
	frame.item = u
end

local function Build()
	UI = TS.QR.UI
	C = UI.C
	local cfg = Cfg()
	frame = CreateFrame("Frame", "TempoSuiteGuide", UIParent, "BackdropTemplate")
	frame:SetSize(cfg.width or 290, 80)
	frame:SetFrameStrata("MEDIUM")
	frame:SetClampedToScreen(true)
	frame:SetMovable(true)
	frame:EnableMouse(true)
	frame:RegisterForDrag("LeftButton")
	UI.Backdrop(frame, { 0.067, 0.071, 0.090, 0.85 }, { 0.19, 0.2, 0.245, 0.75 })

	frame.logo = frame:CreateTexture(nil, "ARTWORK")
	frame.logo:SetTexture(TS.MEDIA .. "i_journey")
	frame.logo:SetSize(16, 16)
	frame.logo:SetPoint("TOPLEFT", 7, -6)
	frame.title = UI.Font(frame, 11, C.accent, "OUTLINE")
	frame.title:SetPoint("LEFT", frame.logo, "RIGHT", 5, 0)
	frame.title:SetPoint("RIGHT", frame, "TOPRIGHT", -78, -14)
	frame.title:SetWordWrap(false)

	frame.menu = SmallButton(frame, "≡", "Menú de la guía", function(self) W:ShowMenu(self) end)
	frame.menu:SetPoint("TOPRIGHT", -4, -4)
	frame.next = SmallButton(frame, ">", "Saltar este paso", function() G:Skip() end)
	frame.next:SetPoint("RIGHT", frame.menu, "LEFT", -2, 0)
	frame.prev = SmallButton(frame, "<", "Paso anterior", function() G:Back() end)
	frame.prev:SetPoint("RIGHT", frame.next, "LEFT", -2, 0)

	frame.bar = UI.Solid(frame, "ARTWORK", { 1, 1, 1, 0.08 })
	frame.bar:SetPoint("TOPLEFT", 6, -26)
	frame.bar:SetPoint("TOPRIGHT", -6, -26)
	frame.bar:SetHeight(3)
	frame.fill = UI.Solid(frame, "OVERLAY", { 0.91, 0.71, 0.13, 0.9 })
	frame.fill:SetPoint("TOPLEFT", frame.bar, "TOPLEFT")
	frame.fill:SetHeight(3)
	frame.info = UI.Font(frame, 10, C.muted)
	frame.info:SetPoint("TOPLEFT", 8, -32)
	frame.info:SetPoint("TOPRIGHT", -8, -32)

	frame.body = CreateFrame("Frame", nil, frame)
	frame.body:SetPoint("TOPLEFT", 6, -46)
	frame.body:SetPoint("TOPRIGHT", -6, -46)
	frame.body:SetHeight(10)

	SecureButtons()
	BuildList()

	frame:SetScript("OnDragStart", function(self)
		if not Cfg().locked and not InCombatLockdown() then self:StartMoving() self.moving = true end
	end)
	frame:SetScript("OnDragStop", function(self)
		if not self.moving then return end
		self.moving = nil
		self:StopMovingOrSizing()
		local a, _, b, x, y = self:GetPoint()
		Cfg().point = { a, b, x, y }
		W:RefreshList()
	end)
	local p = cfg.point
	frame:SetPoint(p[1], UIParent, p[2], p[3], p[4])
	frame:SetScale(cfg.scale or 1)
	frame:SetAlpha(cfg.alpha or 1)
	frame:Hide()
end

---------------------------------------------------------------------------
-- Dibujo
---------------------------------------------------------------------------
local function DrawBlock(b, s, main, width)
	b.step = s
	local manual = G:StepManual(s)
	b.box.check:SetShown(false)
	b.box:SetShown(main or manual)
	local label = s.tags.completewith and "mientras tanto" or (s.tags.sticky and "pendiente" or "")
	if main and label == "" and G.state and not G.state.done[s.index] and G:StepDone(s) then
		label = "ya hecho: marca o >"
		b.box:Show()
	end
	b.label:SetText(label)
	local y = -4
	local n = 0
	local textW = width - 30
	-- notas del paso
	for _, note in ipairs(s.notes) do
		if G.Applies(note.filter) and note.text ~= "" then
			n = n + 1
			local l = GetLine(b, n)
			l.icon:Hide()
			l.text:ClearAllPoints()
			l.text:SetPoint("TOPLEFT", 24, y)
			l.text:SetWidth(textW)
			l.text:SetText(Colorize(note.text))
			l.text:SetTextColor(unpack(C.text))
			l.text:Show()
			y = y - math.max(14, l.text:GetStringHeight() + 3)
		end
	end
	for _, el in ipairs(s.elements) do
		if SHOW[el.cmd] and G.Applies(el.filter) then
			local text = ElementText(el)
			if text and text ~= "" then
				n = n + 1
				local l = GetLine(b, n)
				local done = G.ElDone(el)
				l.icon:SetTexture(TS.MEDIA .. (done and "check" or (ICON[el.cmd] or "event")))
				l.icon:ClearAllPoints()
				l.icon:SetPoint("TOPLEFT", 22, y)
				l.icon:Show()
				l.text:ClearAllPoints()
				l.text:SetPoint("TOPLEFT", 39, y)
				l.text:SetWidth(textW - 15)
				l.text:SetText(text)
				if done then l.text:SetTextColor(0.5, 0.52, 0.56) else l.text:SetTextColor(unpack(C.text)) end
				l.text:Show()
				y = y - math.max(15, l.text:GetStringHeight() + 3)
			end
		end
	end
	-- paso sin nada que mostrar: el nombre del sitio al que ir
	if n == 0 then
		n = 1
		local l = GetLine(b, 1)
		l.icon:SetTexture(TS.MEDIA .. "arrow")
		l.icon:ClearAllPoints()
		l.icon:SetPoint("TOPLEFT", 22, y)
		l.icon:Show()
		l.text:ClearAllPoints()
		l.text:SetPoint("TOPLEFT", 39, y)
		l.text:SetWidth(textW - 15)
		l.text:SetText("Ve al punto marcado")
		l.text:SetTextColor(unpack(C.text))
		l.text:Show()
		y = y - 15
	end
	for i = n + 1, #b.lines do
		b.lines[i].icon:Hide()
		b.lines[i].text:Hide()
	end
	local h = -y + 3
	b:SetHeight(h)
	b.bg:SetVertexColor(1, 1, 1, main and 0.05 or 0.025)
	b:SetAlpha(main and 1 or 0.8)
	return h
end

function W:UpdateSecure()
	if not frame then return end
	if InCombatLockdown() then pendingSecure = true return end
	pendingSecure = false
	local names, item = StepTargets()
	local t, u = frame.target, frame.item
	if #names > 0 and G.active then
		t:SetAttribute("macrotext", TargetMacro(names))
		local shown = {}
		for i, e in ipairs(names) do shown[i] = DisplayName(e) end
		t.names = shown
		t.text:SetText("Seleccionar: " .. shown[1] .. (#shown > 1 and (" +" .. (#shown - 1)) or ""))
		t:Show()
	else
		t:SetAttribute("macrotext", nil)
		t:Hide()
	end
	if item and G.active then
		u:SetAttribute("item", "item:" .. item)
		u.itemID = item
		local tex = (C_Item and C_Item.GetItemIconByID and C_Item.GetItemIconByID(item)) or (GetItemIcon and GetItemIcon(item))
		u.icon:SetTexture(tex or 134400)
		u:Show()
	else
		u:SetAttribute("item", nil)
		u.itemID = nil
		u:Hide()
	end
	self:Layout()
end

function W:Layout()
	if not frame or InCombatLockdown() then return end
	local y = frame.contentHeight or 0
	local t, u = frame.target, frame.item
	local footer = 0
	if t:IsShown() or u:IsShown() then
		t:ClearAllPoints()
		u:ClearAllPoints()
		u:SetPoint("BOTTOMRIGHT", -6, 6)
		t:SetPoint("BOTTOMLEFT", 6, 6)
		t:SetPoint("BOTTOMRIGHT", u:IsShown() and u or frame, u:IsShown() and "BOTTOMLEFT" or "BOTTOMRIGHT", u:IsShown() and -4 or -6, u:IsShown() and 0 or 6)
		footer = 26
	end
	local h = Cfg().collapsed and 30 or (46 + y + footer + 6)
	frame:SetHeight(h)
end

function W:Refresh()
	if not frame then return end
	local enabled = G.db and G.db.enabled and TS:IsActive("GUIDE") and G.active ~= nil
	if not enabled then
		if not InCombatLockdown() then frame:Hide() end
		if list then list:Hide() end
		return
	end
	if not frame:IsShown() and not InCombatLockdown() then frame:Show() end
	local h = G.active
	frame.title:SetText(G:DisplayName(h))
	local pos, total = G:ProgressInfo()
	local pct = total > 0 and (pos - 1) / total or 0
	frame.fill:SetWidth(math.max(1, (frame.bar:GetWidth() or 200) * math.min(1, pct)))
	local info = string.format("Paso %d de %d", math.min(pos, total), total)
	local p = G:CurrentTarget()
	local AR = TS.QR and TS.QR.Arrow
	if p and AR and AR.Vector then
		local d = AR:Vector(p.mapID, p.x, p.y)
		info = info .. (d and string.format("  ·  %d m", d) or ("  ·  " .. (G.MapName(p.mapID) or "")))
	end
	frame.info:SetText(info)
	local collapsed = Cfg().collapsed
	frame.body:SetShown(not collapsed)
	frame.info:SetShown(not collapsed)
	local width = (frame:GetWidth() or 290) - 12
	local y = 0
	local view = G.view
	if not collapsed then
		for i, s in ipairs(view) do
			local b = blocks[i] or NewBlock()
			blocks[i] = b
			b:ClearAllPoints()
			b:SetPoint("TOPLEFT", frame.body, "TOPLEFT", 0, -y)
			b:SetPoint("TOPRIGHT", frame.body, "TOPRIGHT", 0, -y)
			y = y + DrawBlock(b, s, i == #view, width) + 3
			b:Show()
		end
		if #view == 0 then
			local b = blocks[1] or NewBlock()
			blocks[1] = b
			b.step = nil
			b.box:Hide()
			b.label:SetText("")
			local l = GetLine(b, 1)
			l.icon:SetTexture(TS.MEDIA .. "check")
			l.icon:ClearAllPoints()
			l.icon:SetPoint("TOPLEFT", 6, -4)
			l.icon:Show()
			l.text:ClearAllPoints()
			l.text:SetPoint("TOPLEFT", 24, -4)
			l.text:SetWidth(width - 30)
			l.text:SetText("Guía terminada. Elige otra en el menú.")
			l.text:Show()
			for k = 2, #b.lines do b.lines[k].icon:Hide() b.lines[k].text:Hide() end
			b:ClearAllPoints()
			b:SetPoint("TOPLEFT", frame.body, "TOPLEFT")
			b:SetPoint("TOPRIGHT", frame.body, "TOPRIGHT")
			b:SetHeight(22)
			b:Show()
			y = 25
			view = { true }
		end
	end
	for i = (collapsed and 1 or #view + 1), #blocks do blocks[i]:Hide() end
	frame.contentHeight = y
	frame.body:SetHeight(math.max(1, y))
	self:UpdateSecure()
	self:Layout()
	self:RefreshList()
end

---------------------------------------------------------------------------
-- Lista de pasos (debajo de la ventana): todos los pasos de la guía que te tocan, numerados,
-- con los hechos en gris y el actual resaltado. Rueda: desplazar · clic: ir a ese paso.
---------------------------------------------------------------------------
local ROW_H = 30

-- Resumen de un paso en una o dos líneas
local function StepSummary(s)
	local parts = {}
	for _, el in ipairs(s.elements) do
		if SHOW[el.cmd] and G.Applies(el.filter) then
			local t = ElementText(el)
			if t and t ~= "" then parts[#parts + 1] = t end
			if #parts >= 2 then break end
		end
	end
	if #parts == 0 then
		for _, note in ipairs(s.notes) do
			if G.Applies(note.filter) and note.text ~= "" then
				parts[#parts + 1] = Colorize(note.text)
				break
			end
		end
	end
	if #parts == 0 then parts[1] = "Ve al punto marcado" end
	return table.concat(parts, "\n")
end

W.StepSummary = StepSummary

local function StepIcon(s)
	for _, el in ipairs(s.elements) do
		if SHOW[el.cmd] and ICON[el.cmd] and G.Applies(el.filter) then return ICON[el.cmd] end
	end
	return "arrow"
end

local function ListRow(i)
	local r = list.rows[i]
	if r then return r end
	r = CreateFrame("Button", nil, list)
	r:SetHeight(ROW_H)
	r:SetPoint("TOPLEFT", 4, -4 - (i - 1) * (ROW_H + 1))
	r:SetPoint("TOPRIGHT", -4, -4 - (i - 1) * (ROW_H + 1))
	r.bg = UI.Solid(r, "BACKGROUND", { 1, 1, 1, 0.03 })
	r.bg:SetAllPoints()
	r.num = UI.Font(r, 10, C.muted)
	r.num:SetPoint("TOPLEFT", 3, -3)
	r.num:SetWidth(24)
	r.num:SetJustifyH("RIGHT")
	r.icon = r:CreateTexture(nil, "ARTWORK")
	r.icon:SetSize(12, 12)
	r.icon:SetPoint("TOPLEFT", 31, -3)
	r.text = UI.Font(r, 10, C.text)
	r.text:SetPoint("TOPLEFT", 47, -2)
	r.text:SetPoint("BOTTOMRIGHT", -3, 2)
	r.text:SetJustifyH("LEFT")
	r.text:SetJustifyV("TOP")
	r.text:SetWordWrap(true)
	r:RegisterForClicks("LeftButtonUp")
	r:SetScript("OnClick", function(self)
		if self.step and G.active then G:GoTo(self.step.index) end
	end)
	r:SetScript("OnEnter", function(self)
		if not self.step then return end
		GameTooltip:SetOwner(self, "ANCHOR_LEFT")
		GameTooltip:SetText("Paso " .. (self.ord or "?"), 1, 0.82, 0)
		for _, note in ipairs(self.step.notes) do
			if G.Applies(note.filter) and note.text ~= "" then GameTooltip:AddLine(Colorize(note.text), 0.9, 0.9, 0.9, true) end
		end
		for _, el in ipairs(self.step.elements) do
			if SHOW[el.cmd] and G.Applies(el.filter) then
				local t = ElementText(el)
				if t and t ~= "" then GameTooltip:AddLine(t, 1, 1, 1, true) end
			end
		end
		GameTooltip:AddLine("Clic: ir a este paso", 0.5, 0.52, 0.56)
		GameTooltip:Show()
	end)
	r:SetScript("OnLeave", function() GameTooltip:Hide() end)
	list.rows[i] = r
	return r
end

function BuildList()
	list = CreateFrame("Frame", "TempoSuiteGuideList", frame, "BackdropTemplate")
	list:SetPoint("TOPLEFT", frame, "BOTTOMLEFT", 0, -2)
	list:SetPoint("TOPRIGHT", frame, "BOTTOMRIGHT", 0, -2)
	UI.Backdrop(list, { 0.067, 0.071, 0.090, 0.85 }, { 0.19, 0.2, 0.245, 0.75 })
	list.rows = {}
	list.offset = 1
	list.above = false
	list:EnableMouseWheel(true)
	list:SetScript("OnMouseWheel", function(self, delta)
		local steps = G:StepList()
		local rows = Cfg().listRows or 8
		self.offset = math.max(1, math.min(#steps - rows + 1, self.offset - delta * 2))
		self.manual = GetTime and GetTime() or 0
		W:RefreshList()
	end)
	list:Hide()
end

function W:RefreshList()
	if not list then return end
	local cfg = Cfg()
	if not (cfg.list and not cfg.collapsed and frame:IsShown() and G.active and G.state) then
		list:Hide()
		return
	end
	local steps, ord = G:StepList()
	local rows = math.max(3, math.min(20, cfg.listRows or 8))
	local cur = G:ProgressInfo()
	-- el paso actual, el segundo de la lista (salvo si acabas de mover la rueda)
	local now = GetTime and GetTime() or 0
	if cur ~= list.cur or (list.manual and now - list.manual > 20) then list.manual = nil end
	if not list.manual then list.offset = cur - 1 end
	list.cur = cur
	list.offset = math.max(1, math.min(math.max(1, #steps - rows + 1), list.offset))
	local st = G.state
	local inView = {}
	for _, v in ipairs(G.view) do inView[v] = true end
	local shown = 0
	for k = 1, rows do
		local s = steps[list.offset + k - 1]
		local r = ListRow(k)
		if s then
			shown = k
			r.step, r.ord = s, ord[s.index]
			r.num:SetText(r.ord)
			local done = (st.done[s.index] or s.index < (st.pos or 1)) and not inView[s]
			local skipped = st.skip[s.index]
			r.icon:SetTexture(TS.MEDIA .. (done and not skipped and "check" or StepIcon(s)))
			r.text:SetText(StepSummary(s))
			if inView[s] then
				r.bg:SetVertexColor(0.91, 0.71, 0.13, 0.16)
				r.text:SetTextColor(unpack(C.text))
				r:SetAlpha(1)
			elseif done then
				r.bg:SetVertexColor(1, 1, 1, 0.02)
				r.text:SetTextColor(0.5, 0.52, 0.56)
				r:SetAlpha(0.7)
			else
				r.bg:SetVertexColor(1, 1, 1, 0.03)
				r.text:SetTextColor(unpack(C.text))
				r:SetAlpha(0.95)
			end
			r:Show()
		else
			r.step = nil
			r:Hide()
		end
	end
	for k = rows + 1, #list.rows do list.rows[k].step = nil list.rows[k]:Hide() end
	local h = 8 + shown * (ROW_H + 1)
	list:SetHeight(h)
	-- si no cabe debajo de la ventana, va encima
	local bottom = frame:GetBottom()
	local above = bottom and bottom < h + 10
	if above ~= list.above then
		list.above = above
		list:ClearAllPoints()
		if above then
			list:SetPoint("BOTTOMLEFT", frame, "TOPLEFT", 0, 2)
			list:SetPoint("BOTTOMRIGHT", frame, "TOPRIGHT", 0, 2)
		else
			list:SetPoint("TOPLEFT", frame, "BOTTOMLEFT", 0, -2)
			list:SetPoint("TOPRIGHT", frame, "BOTTOMRIGHT", 0, -2)
		end
	end
	list:SetShown(shown > 0)
end

---------------------------------------------------------------------------
-- Menú y selector de guías
---------------------------------------------------------------------------
function W:ShowMenu(owner)
	local db = G.db
	local items = {
		{ text = G.active and G:DisplayName(G.active) or "Guías", isTitle = true },
		{ text = "Elegir guía…", icon = TS.MEDIA .. "i_journey", func = function() W:OpenPicker() end },
		{ text = "Importar guía…", icon = TS.MEDIA .. "i_search", func = function() G.Import:Open() end },
		{ text = "Paso anterior", func = function() G:Back() end },
		{ text = "Saltar paso", func = function() G:Skip() end },
		{ text = "Empezar la guía de nuevo", func = function() G:Reset() end },
		{ text = "Flecha al siguiente punto", checked = db.arrow, func = function()
			db.arrow = not db.arrow
			G:UpdateArrow()
		end },
		{ text = "Aceptar y entregar sus misiones", checked = db.autoQuests, func = function() db.autoQuests = not db.autoQuests end },
		{ text = "Saltar los pasos que ya tenías hechos", checked = db.autoSkip ~= false, func = function()
			db.autoSkip = db.autoSkip == false
			G:Evaluate()
		end },
		{ text = "Números de paso en el mapa y el minimapa", checked = db.pins ~= false, func = function()
			db.pins = db.pins == false
			TS:Send("GUIDE_UPDATED")
		end },
		{ text = "Lista de pasos", checked = Cfg().list, func = function()
			Cfg().list = not Cfg().list
			W:RefreshList()
		end },
		{ text = "Plegar la ventana", checked = Cfg().collapsed, func = function()
			Cfg().collapsed = not Cfg().collapsed
			W:Refresh()
		end },
		{ text = "Opciones de las guías", icon = TS.MEDIA .. "i_check", func = function() TS:OpenPanel("guide") end },
		{ text = "Ocultar la guía", func = function() W:SetEnabled(false) end },
	}
	UI.ShowMenu(owner, items, "cursor")
end

function W:SetEnabled(on)
	G.db.enabled = on and true or false
	if on and not G.active then
		local h = G:Suggest()
		if h then G:Load(h.key) else W:OpenPicker() end
	end
	if not on then G:ClearArrow() else G:UpdateArrow() end
	self:Refresh()
	TS.Print(on and "Guía visible. Menú: /tempo guia" or "Guía oculta. Para volver a verla: /tempo guia")
end

function W:Toggle()
	if not frame then return end
	self:SetEnabled(not (G.db.enabled and frame:IsShown()))
end

local function BuildPicker()
	picker = UI.Window("TempoSuiteGuidePicker", "Guías de subida de nivel", 460, 500)
	picker:SetFrameStrata("DIALOG")
	local note = UI.Font(picker, 11, C.muted)
	note:SetPoint("TOPLEFT", 16, picker.top - 10)
	note:SetPoint("TOPRIGHT", -16, picker.top - 10)
	note:SetText("Solo se muestran las de tu facción, clase y versión del juego. Licencia de las guías: CC BY-NC-SA 4.0 (Guides/Content/LICENSE.txt).")
	local list = UI.List(picker, 26, function(row)
		row.icon = row:CreateTexture(nil, "ARTWORK")
		row.icon:SetSize(14, 14)
		row.icon:SetPoint("LEFT", 8, 0)
		row.text = UI.Font(row, 12, C.text)
		row.text:SetPoint("LEFT", 28, 0)
		row.tag = UI.Font(row, 10, C.accent)
		row.tag:SetPoint("RIGHT", -8, 0)
		row:SetScript("OnClick", function(self)
			local item = self.item
			if item and item.guide then
				G.db.enabled = true
				G:Load(item.guide.key)
				picker:Hide()
			end
		end)
	end, function(row, item)
		if item.header then
			row.icon:Hide()
			row.text:SetText(item.header)
			row.text:SetTextColor(unpack(C.accent))
			row.text:SetPoint("LEFT", 8, 0)
			row.tag:SetText("")
			row:EnableMouse(false)
		else
			local h = item.guide
			row.icon:Show()
			row.icon:SetTexture(TS.MEDIA .. (h.tags.hardcore and "abandon" or "i_journey"))
			row.text:SetPoint("LEFT", 28, 0)
			row.text:SetText(G:DisplayName(h))
			row.text:SetTextColor(unpack(C.text))
			local tag = ""
			if G.active == h then tag = "en curso"
			elseif item.suggested then tag = "recomendada"
			elseif G:IsDefaultFor(h) then tag = "tu raza" end
			row.tag:SetText(tag)
			row:EnableMouse(true)
		end
	end)
	list:SetPoint("TOPLEFT", 10, picker.top - 44)
	list:SetPoint("BOTTOMRIGHT", -10, 12)
	picker.list = list
	picker:Hide()
end

function W:OpenPicker()
	if not picker then BuildPicker() end
	local items = {}
	local suggested = G:Suggest()
	for _, grp in ipairs(G:Catalog()) do
		items[#items + 1] = { header = grp.group .. (grp.guides[1] and grp.guides[1].tags.hardcore and "  (supervivencia)" or "") }
		for _, h in ipairs(grp.guides) do
			items[#items + 1] = { guide = h, suggested = (h == suggested) }
		end
	end
	picker.list:SetItems(items)
	picker:Show()
	if #items == 0 then
		picker.list.empty:SetText("No hay guías incluidas para esta versión del juego.")
	end
end

---------------------------------------------------------------------------
TS:Listen("SUITE_READY", function()
	if not TS:IsActive("GUIDE") then return end
	if not TS.QR.UI then return end
	Build()
	W:Refresh()
	-- la distancia se refresca sola cada segundo
	local elapsed = 0
	frame:SetScript("OnUpdate", function(_, dt)
		elapsed = elapsed + dt
		if elapsed < 1 then return end
		elapsed = 0
		if G.active and not Cfg().collapsed then
			local p = G:CurrentTarget()
			local AR = TS.QR.Arrow
			if p and AR and AR.Vector then
				local pos, total = G:ProgressInfo()
				local d = AR:Vector(p.mapID, p.x, p.y)
				frame.info:SetText(string.format("Paso %d de %d", math.min(pos, total), total)
					.. (d and string.format("  ·  %d m", d) or ("  ·  " .. (G.MapName(p.mapID) or ""))))
			end
		end
	end)
end, "GUIDE")
TS:Listen("GUIDE_UPDATED", function() W:Refresh() end, "GUIDE")
TS:Listen("GUIDE_CHANGED", function() W:Refresh() end, "GUIDE")
-- aprender los nombres en tu idioma de lo que ves
TS.Events:Register("UPDATE_MOUSEOVER_UNIT", function() LearnFromUnit("mouseover") end, "GUIDE")
TS.Events:Register("PLAYER_TARGET_CHANGED", function() LearnFromUnit("target") end, "GUIDE")
TS.Events:Register("NAME_PLATE_UNIT_ADDED", function(_, unit) if unit then LearnFromUnit(unit) end end, "GUIDE")
for _, e in ipairs({ "GOSSIP_SHOW", "QUEST_DETAIL", "QUEST_GREETING", "QUEST_PROGRESS", "QUEST_COMPLETE", "MERCHANT_SHOW" }) do
	TS.Events:Register(e, function() LearnFromUnit("npc") end, "GUIDE")
end
TS.Events:Register("PLAYER_REGEN_ENABLED", function()
	if pendingSecure then W:UpdateSecure() end
	if frame and G.db and G.db.enabled and G.active and not frame:IsShown() then W:Refresh() end
end, "GUIDE")

BINDING_NAME_TEMPOSUITE_GUIDE = "Mostrar u ocultar la guía"
_G["BINDING_NAME_CLICK TempoSuiteGuideTarget:LeftButton"] = "Seleccionar el objetivo de la guía"
_G["BINDING_NAME_CLICK TempoSuiteGuideItem:LeftButton"] = "Usar el objeto de la guía"
