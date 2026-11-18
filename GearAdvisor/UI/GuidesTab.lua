-- GearAdvisor - UI/GuidesTab.lua
-- Pestañas "Macros" (crear con un clic) y "Profesiones" (las tuyas y las recomendadas).
local _, TS = ...; local ns = TS.GA
local W, API, UI, Guides = ns.W, ns.API, ns.UI, ns.Guides
local COL = W.COL

---------------------------------------------------------------------------
-- Macros
---------------------------------------------------------------------------
local MACRO_ROW = 84
local ROT_H, ROT_LINES, AOE_LINES = 150, 6, 4

local function buildMacros(page)
	local L = ns.L
	local title = W.Text(page, 14, COL.gold)
	title:SetPoint("TOPLEFT", 0, -2)
	page.title = title
	local hint = W.Text(page, 11, COL.grey)
	hint:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -4)
	hint:SetWidth(UI.CONTENT_W)
	hint:SetText(L.MACROS_HINT)

	local W2 = UI.CONTENT_W
	-- Rotación de tu especialización: un objetivo, varios enemigos y consejos
	local rot = CreateFrame("Frame", nil, page)
	rot:SetPoint("TOPLEFT", hint, "BOTTOMLEFT", 0, -6)
	rot:SetSize(W2, ROT_H)
	W.Fill(rot, COL.panel)
	rot.head = W.Text(rot, 12, COL.gold)
	rot.head:SetPoint("TOPLEFT", 10, -7)
	rot.head:SetWidth(W2 - 20)
	local colW = math.floor((W2 - 30) / 2)
	rot.cols = {}
	for c = 1, 2 do
		local x = 10 + (c - 1) * (colW + 10)
		local h = W.Text(rot, 11, COL.grey)
		h:SetPoint("TOPLEFT", x, -24)
		local lines = {}
		for i = 1, ROT_LINES do
			local t = W.Text(rot, 11, COL.white)
			t:SetPoint("TOPLEFT", x, -24 - i * 15)
			t:SetWidth(colW)
			if t.SetWordWrap then t:SetWordWrap(false) end
			lines[i] = t
		end
		rot.cols[c] = { head = h, lines = lines }
	end
	-- Consejos en la columna derecha, debajo de los pasos para varios enemigos (como mucho 4)
	rot.tips = W.Text(rot, 11, COL.grey)
	rot.tips:SetPoint("TOPLEFT", 20 + colW, -24 - (AOE_LINES + 1) * 15 - 4)
	rot.tips:SetWidth(colW)
	if rot.tips.SetWordWrap then rot.tips:SetWordWrap(true) end
	rot.tips:SetJustifyV("TOP")
	page.rot = rot

	page.list = W.List(page, W2, UI.CONTENT_H - 44 - ROT_H - 8, MACRO_ROW, function(list)
		local r = CreateFrame("Frame", nil, list)
		W.Fill(r, COL.panel)
		r.icon = W.Icon(r, 40)
		r.icon:SetPoint("TOPLEFT", 8, -8)
		r.icon:SetScript("OnEnter", function(self)
			if not self.spellID then return end
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			if GameTooltip.SetSpellByID then GameTooltip:SetSpellByID(self.spellID) end
			GameTooltip:Show()
		end)
		r.icon:SetScript("OnLeave", function() GameTooltip:Hide() end)
		r.name = W.Text(r, 13, COL.white)
		r.name:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", 10, -1)
		r.name:SetWidth(230)
		r.desc = W.Text(r, 11, COL.grey)
		r.desc:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -4)
		r.desc:SetWidth(230)
		if r.desc.SetWordWrap then r.desc:SetWordWrap(true) end
		r.desc:SetHeight(42)
		r.desc:SetJustifyV("TOP")
		-- Texto de la macro (seleccionable para copiarlo)
		local box = CreateFrame("EditBox", nil, r)
		box:SetMultiLine(true)
		box:SetAutoFocus(false)
		box:SetFont(STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF", 11, "")
		box:SetTextColor(0.85, 0.85, 0.7)
		box:SetSize(W2 - 430, MACRO_ROW - 16)
		box:SetPoint("TOPLEFT", r, "TOPLEFT", 300, -8)
		box:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
		box:SetScript("OnEditFocusGained", function(self) self:HighlightText() end)
		box:SetScript("OnTextChanged", function(self, userInput)
			if userInput and self.orig then self:SetText(self.orig) self:HighlightText() end
		end)
		W.Fill(box, { 0, 0, 0, 0.35 })
		r.box = box
		r.btn = W.Button(r, L.CREATE, 104, 24)
		r.btn:SetPoint("TOPRIGHT", r, "TOPRIGHT", -10, -12)
		r.btn:SetScript("OnClick", function(self)
			local m = self.macro
			if not m then return end
			local ok, why = Guides:CreateMacro(m)
			if ok then
				ns.Print(string.format(why == "updated" and L.MACRO_UPDATED or L.MACRO_CREATED, m.macroName))
				if ShowMacroFrame and not API.InCombat() then pcall(ShowMacroFrame) end
			else
				ns.Print(L["MACRO_ERR_" .. string.upper(why or "error")] or L.MACRO_ERR_ERROR)
			end
			UI:Refresh()
		end)
		r.status = W.Text(r, 11, COL.grey, "CENTER")
		r.status:SetPoint("TOP", r.btn, "BOTTOM", 0, -6)
		r.status:SetWidth(110)
		return r
	end, function(r, m)
		r.icon.icon:SetTexture(m.icon or W.TEX_QUESTION)
		r.icon.icon:SetDesaturated(not m.known)
		r.icon.spellID = m.spellID
		r.name:SetText(m.name .. (m.rotation and ("  " .. ns.C("gold", L.ROT_TAG)) or ""))
		W.SetColor(r.name, m.known and COL.white or COL.dim)
		local desc = m.known and m.desc or (m.desc .. "\n" .. ns.C("warn", string.format(L.LEARN_FIRST, m.missing or "?")))
		if m.tooLong then desc = desc .. "\n" .. ns.C("bad", L.MACRO_ERR_LONG) end
		r.desc:SetText(desc)
		r.box.orig = m.body
		r.box:SetText(m.body)
		r.box:SetCursorPosition(0)
		r.btn.macro = m
		r.btn:SetLabel(m.exists and L.UPDATE or L.CREATE)
		r.btn:SetStyle(m.exists and "good" or "on")
		r.status:SetText(m.exists and (ns.ICON_OK .. " " .. m.macroName) or "")
	end)
	page.list:SetPoint("TOPLEFT", rot, "BOTTOMLEFT", 0, -8)
	page.empty = W.Text(page, 12, COL.grey, "CENTER")
	page.empty:SetPoint("CENTER")
end

local function refreshMacros(page)
	local L = ns.L
	local list = Guides:GetMacros()
	local classFile = ns.PlayerClass()
	local className = (LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[classFile]) or classFile
	page.title:SetText(string.format(L.MACROS_TITLE, className))
	page.list:SetData(list, true)
	page.empty:SetText(#list == 0 and L.NO_MACROS or "")
	-- Rotación
	local rotPanel = page.rot
	local spec = UI.viewSpec or ns:DetectSpec()
	local rot = Guides:GetRotation(spec)
	for _, col in ipairs(rotPanel.cols) do
		col.head:SetText("")
		for _, t in ipairs(col.lines) do t:SetText("") end
	end
	if not rot then
		rotPanel.head:SetText(L.ROT_TITLE_NONE)
		rotPanel.tips:SetText(ns.FLAVOR == "RETAIL" and L.ROT_RETAIL or L.ROT_NONE)
		return
	end
	rotPanel.head:SetText(string.format(L.ROT_TITLE, ns.SpecDisplayName(spec)))
	local function fill(col, head, steps, numbered, max)
		col.head:SetText(head)
		for i, st in ipairs(steps) do
			if i > max then break end
			local icon = st.icon and ("|T" .. st.icon .. ":13:13:0:0:64:64:5:59:5:59|t ") or ""
			local name = st.known and ns.C("white", st.name) or ns.C("grey", st.name)
			col.lines[i]:SetText((numbered and (i .. ". ") or "· ") .. icon .. name .. ns.C("grey", "  " .. (st.when or "")))
		end
	end
	fill(rotPanel.cols[1], L.ROT_SINGLE, Guides:RotationSteps(rot.single), true, ROT_LINES)
	fill(rotPanel.cols[2], L.ROT_AOE, Guides:RotationSteps(rot.aoe), false, AOE_LINES)
	rotPanel.tips:SetText(rot.tips or "")
end

UI:RegisterTab("MACROS", buildMacros, refreshMacros)

---------------------------------------------------------------------------
-- Profesiones
---------------------------------------------------------------------------
local function profBadge(parent, size)
	local f = CreateFrame("Frame", nil, parent)
	f:SetSize(size, size)
	f.icon = W.Icon(f, size)
	f.icon:SetPoint("CENTER")
	f.icon:EnableMouse(false)
	f.check = f.icon:CreateTexture(nil, "OVERLAY")
	f.check:SetSize(16, 16)
	f.check:SetPoint("BOTTOMRIGHT", 4, -4)
	return f
end

local function setBadge(b, key, have)
	b.icon.icon:SetTexture(Guides.ProfIcon(key))
	b.icon.icon:SetDesaturated(not have)
	if have then b.check:SetTexture(W.TEX_OK) b.check:Show() else b.check:Hide() end
end

local function buildProfs(page)
	local L = ns.L
	local h1 = W.Text(page, 14, COL.gold)
	h1:SetPoint("TOPLEFT", 0, -2)
	h1:SetText(L.YOUR_PROFS)
	page.mine = {}
	for i = 1, 6 do
		local f = CreateFrame("Frame", nil, page)
		f:SetSize(124, 40)
		f:SetPoint("TOPLEFT", page, "TOPLEFT", (i - 1) * 128, -24)
		f.badge = profBadge(f, 32)
		f.badge:SetPoint("LEFT")
		f.name = W.Text(f, 12, COL.white)
		f.name:SetPoint("TOPLEFT", f.badge, "TOPRIGHT", 6, -1)
		f.name:SetWidth(84)
		f.bar = W.Bar(f, 80, 5)
		f.bar:SetPoint("TOPLEFT", f.name, "BOTTOMLEFT", 0, -5)
		f.rank = W.Text(f, 10, COL.grey)
		f.rank:SetPoint("TOPLEFT", f.bar, "BOTTOMLEFT", 0, -2)
		page.mine[i] = f
	end
	page.noneMine = W.Text(page, 12, COL.grey)
	page.noneMine:SetPoint("TOPLEFT", page, "TOPLEFT", 0, -36)

	local h2 = W.Text(page, 14, COL.gold)
	h2:SetPoint("TOPLEFT", page, "TOPLEFT", 0, -80)
	page.h2 = h2
	page.tip = W.Text(page, 11, COL.grey)
	page.tip:SetPoint("TOPLEFT", h2, "BOTTOMLEFT", 0, -4)
	page.tip:SetWidth(UI.CONTENT_W)

	-- Tarjetas de parejas recomendadas (2 columnas)
	page.cards = {}
	local cardW = math.floor((UI.CONTENT_W - 10) / 2)
	for i = 1, 6 do
		local c = W.Panel(page)
		c:SetSize(cardW, 64)
		local col, row = (i - 1) % 2, math.floor((i - 1) / 2)
		c:SetPoint("TOPLEFT", page, "TOPLEFT", col * (cardW + 10), -118 - row * 72)
		c.a = profBadge(c, 32)
		c.a:SetPoint("TOPLEFT", 8, -8)
		c.b = profBadge(c, 32)
		c.b:SetPoint("LEFT", c.a, "RIGHT", 6, 0)
		c.title = W.Text(c, 13, COL.white)
		c.title:SetPoint("TOPLEFT", c.b, "TOPRIGHT", 10, 0)
		c.title:SetWidth(cardW - 100)
		c.text = W.Text(c, 11, COL.grey)
		c.text:SetPoint("TOPLEFT", c.title, "BOTTOMLEFT", 0, -4)
		c.text:SetWidth(cardW - 100)
		if c.text.SetWordWrap then c.text:SetWordWrap(true) end
		c.text:SetHeight(30)
		c.text:SetJustifyV("TOP")
		page.cards[i] = c
	end

	-- Lista de bonos por profesión (WotLK, Cata, MoP, Retail)
	page.perks = W.List(page, UI.CONTENT_W, UI.CONTENT_H - 160, 30, function(list)
		local r = CreateFrame("Frame", nil, list)
		r.badge = profBadge(r, 24)
		r.badge:SetPoint("LEFT", 4, 0)
		r.name = W.Text(r, 12, COL.white)
		r.name:SetPoint("LEFT", r.badge, "RIGHT", 10, 0)
		r.name:SetWidth(150)
		r.text = W.Text(r, 12, COL.grey)
		r.text:SetPoint("LEFT", r.name, "RIGHT", 8, 0)
		r.text:SetWidth(UI.CONTENT_W - 210)
		return r
	end, function(r, p)
		setBadge(r.badge, p.key, p.have)
		r.name:SetText(Guides.ProfName(p.key))
		W.SetColor(r.name, p.have and COL.good or COL.white)
		r.text:SetText(p.text)
	end)
	page.perks:SetPoint("TOPLEFT", page, "TOPLEFT", 0, -118)

	-- Secundarias
	local h3 = W.Text(page, 13, COL.gold)
	h3:SetPoint("BOTTOMLEFT", page, "BOTTOMLEFT", 0, 34)
	h3:SetText(L.SECONDARY_PROFS)
	page.sec = {}
	for i = 1, 3 do
		local b = profBadge(page, 26)
		b:SetPoint("BOTTOMLEFT", page, "BOTTOMLEFT", (i - 1) * 32, 2)
		page.sec[i] = b
	end
	page.secText = W.Text(page, 11, COL.grey)
	page.secText:SetPoint("LEFT", page.sec[3], "RIGHT", 12, 0)
	page.secText:SetWidth(UI.CONTENT_W - 120)
end

local function refreshProfs(page)
	local L = ns.L
	local R = Guides:Recommendations()
	if not R then return end
	-- Tus profesiones
	local keys = {}
	for key in pairs(R.mine) do keys[#keys + 1] = key end
	table.sort(keys, function(a, b)
		local sa, sb = ns.PROFESSIONS[a].secondary and 1 or 0, ns.PROFESSIONS[b].secondary and 1 or 0
		if sa ~= sb then return sa < sb end
		return a < b
	end)
	for i, f in ipairs(page.mine) do
		local key = keys[i]
		if key then
			local m = R.mine[key]
			setBadge(f.badge, key, true)
			f.badge.check:Hide()
			f.name:SetText(Guides.ProfName(key))
			f.bar:SetValue((m.max or 0) > 0 and m.rank / m.max or 0, COL.accent)
			f.rank:SetText((m.rank or 0) .. "/" .. (m.max or 0))
			f:Show()
		else
			f:Hide()
		end
	end
	page.noneMine:SetText(#keys == 0 and L.NO_PROFS or "")

	-- Recomendaciones
	page.h2:SetText(#R.picks > 0 and L.RECOMMENDED or L.PROF_BONUSES)
	page.tip:SetText(R.tip or "")
	for i, c in ipairs(page.cards) do
		local p = R.picks[i]
		if p then
			setBadge(c.a, p.a, p.haveA)
			setBadge(c.b, p.b, p.haveB)
			c.title:SetText(Guides.ProfName(p.a) .. " + " .. Guides.ProfName(p.b))
			W.SetColor(c.title, (p.haveA and p.haveB) and COL.good or COL.white)
			c.text:SetText(p.text)
			c:Show()
		else
			c:Hide()
		end
	end
	if #R.perks > 0 then
		page.perks:Show()
		page.perks:SetData(R.perks, true)
	else
		page.perks:Hide()
	end
	for i, b in ipairs(page.sec) do
		local s = R.secondary[i]
		if s then setBadge(b, s.key, s.have) b:Show() else b:Hide() end
	end
	local names = {}
	for _, s in ipairs(R.secondary) do names[#names + 1] = Guides.ProfName(s.key) end
	page.secText:SetText((R.secText or table.concat(names, ", ")))
end

UI:RegisterTab("PROFS", buildProfs, refreshProfs)
