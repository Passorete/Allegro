-- Allegro - Core/ShellHome.lua
-- Página de inicio de la ventana única, visual:
--   arriba, tu personaje (retrato, experiencia y nota del equipo);
--   una fila de fichas con números grandes y barras (ritmo, bolsas, durabilidad, misiones...);
--   abajo, tu equipo en iconos, tus talentos y tu rotación, y tus misiones con su progreso.
local _, TS = ...
local API = TS.API
local Shell = TS.Shell

local UI, T
local VW, VH, GAP = 948, 548, 10
local HERO_H, TILE_H = 116, 74
local SLOTS = { 1, 2, 3, 15, 5, 9, 10, 6, 7, 8, 11, 12, 13, 14, 16, 17, 18 }

local function GA() return TS:IsActive("GA") and TS.GA or nil end
local function QR() return TS:IsActive("QR") and TS.QR or nil end
local function TEMPO() return TS:IsActive("TEMPO") and TS.Tempo or nil end

local function safe(fn, ...)
	local ok, a, b, c, d = pcall(fn, ...)
	if ok then return a, b, c, d end
	return nil
end

local function comma(n, dec)
	return (string.format("%." .. (dec or 1) .. "f", n or 0):gsub("%.", ","))
end

local function short(n)
	n = tonumber(n) or 0
	if n >= 1e6 then return comma(n / 1e6) .. "M" end
	if n >= 1e3 then return comma(n / 1e3) .. "k" end
	return tostring(math.floor(n))
end

local function pctColor(p)
	if not p then return T.C.muted end
	return (p >= 60 and T.C.good) or (p >= 25 and T.C.warn) or T.C.bad
end

local function tip(owner, title, text)
	owner:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText(title, 1, 0.82, 0)
		if text then GameTooltip:AddLine(text, 0.85, 0.85, 0.85, true) end
		GameTooltip:Show()
	end)
	owner:SetScript("OnLeave", function() GameTooltip:Hide() end)
end

local function go(key) return function() Shell:Open(key) end end

---------------------------------------------------------------------------
-- 1. Tu personaje
---------------------------------------------------------------------------
local function BuildHero(f, L)
	local h = T.Card(f)
	h:SetPoint("TOPLEFT", 0, 0)
	h:SetSize(VW, HERO_H)
	-- brillo del color de tu clase detrás del retrato
	h.glow = h:CreateTexture(nil, "BORDER")
	h.glow:SetPoint("TOPLEFT", 1, -1)
	h.glow:SetPoint("BOTTOMLEFT", 1, 1)
	h.glow:SetWidth(420)
	h.portrait = T.Portrait(h, 80)
	h.portrait:SetPoint("LEFT", 22, 0)
	h.name = T.Font(h, 22, T.C.text)
	h.name:SetPoint("TOPLEFT", h.portrait, "TOPRIGHT", 18, -2)
	h.line = T.Font(h, 12, T.C.muted)
	h.line:SetPoint("TOPLEFT", h.name, "BOTTOMLEFT", 0, -5)
	-- "Cambiar especialización": abre Equipo con el menú desplegado
	h.specBtn = CreateFrame("Button", nil, h)
	h.specBtn:SetHeight(16)
	h.specBtn:SetPoint("BOTTOMLEFT", h.name, "BOTTOMRIGHT", 14, 2)
	h.specBtn.text = T.Font(h.specBtn, 12, T.C.accent)
	h.specBtn.text:SetPoint("LEFT")
	h.specBtn:SetScript("OnClick", function() if TS.GearPage then TS.GearPage.OpenSpecMenu() end end)
	tip(h.specBtn, L.GEAR_SPEC_CHANGE or L.SH_H_SPEC, L.GEAR_SPEC_TIP)
	h.specBtn:HookScript("OnEnter", function(self) self.text:SetTextColor(1, 1, 1) end)
	h.specBtn:HookScript("OnLeave", function(self) self.text:SetTextColor(unpack(T.C.accent)) end)
	h.xp = T.Bar(h, 14)
	h.xp:SetPoint("TOPLEFT", h.line, "BOTTOMLEFT", 0, -10)
	h.xp:SetWidthFixed(380)
	h.xpSub = T.Font(h, 11, T.C.muted)
	h.xpSub:SetPoint("TOPLEFT", h.xp, "BOTTOMLEFT", 0, -6)
	-- Nota del equipo: letra grande en un cuadrado de su color
	h.grade = CreateFrame("Button", nil, h)
	h.grade:SetSize(78, 78)
	h.grade:SetPoint("RIGHT", -290, 0)
	h.grade.bg = h.grade:CreateTexture(nil, "BACKGROUND")
	h.grade.bg:SetAllPoints()
	T.Border(h.grade, T.C.borderHi)
	h.grade.letter = T.Font(h.grade, 40, T.C.text, "OUTLINE")
	h.grade.letter:SetPoint("CENTER", 0, 7)
	h.grade.letter:SetJustifyH("CENTER")
	h.grade.nota = T.Font(h.grade, 11, T.C.text)
	h.grade.nota:SetPoint("BOTTOM", 0, 7)
	h.grade.nota:SetJustifyH("CENTER")
	h.grade:SetScript("OnClick", go("GEAR"))
	tip(h.grade, L.SH_H_GRADE, L.SH_HT_GRADE)
	-- Datos a la derecha
	h.facts = {}
	for i = 1, 4 do
		local y = -18 - (i - 1) * 21
		local l = T.Font(h, 11, T.C.muted)
		l:SetPoint("TOPLEFT", h.grade, "TOPRIGHT", 20, y + 18 - 2)
		local v = T.Font(h, 12, T.C.text)
		v:SetPoint("TOPRIGHT", h, "TOPRIGHT", -16, y)
		v:SetPoint("LEFT", l, "RIGHT", 8, 0)
		v:SetJustifyH("RIGHT")
		v:SetWordWrap(false)
		T.Fit(v, 9)
		h.facts[i] = { l = l, v = v }
	end
	return h
end

local function FillHero(h, L)
	local name = API.Call(UnitName, "player") or "?"
	local level = API.Call(UnitLevel, "player") or 0
	local race = API.Call(UnitRace, "player") or ""
	local className = API.Call(UnitClass, "player") or ""
	local r, g, b = T.ClassColor("player")
	T.Gradient(h.glow, "HORIZONTAL", { r, g, b, 0.22 }, { r, g, b, 0 })
	h:SetAccent({ r, g, b, 1 })
	h.portrait:Update()
	h.name:SetText(name)
	h.name:SetTextColor(r, g, b)
	local ga = GA()
	local specKey = ga and safe(ga.DetectSpec, ga)
	local spec = specKey and ga.SpecDisplayName(specKey) or nil
	h.line:SetText(string.format(L.SH_LEVEL, level) .. "  ·  " .. race .. " " .. className .. (spec and ("  ·  " .. spec) or ""))
	if spec and L.GEAR_SPEC_CHANGE then
		h.specBtn.text:SetText("[" .. L.GEAR_SPEC_CHANGE .. "]")
		h.specBtn:SetWidth((h.specBtn.text:GetStringWidth() or 140) + 4)
		h.specBtn:Show()
	else
		h.specBtn:Hide()
	end
	-- Experiencia (la descansada, en azul detrás)
	local cur, max = API.Call(UnitXP, "player") or 0, API.Call(UnitXPMax, "player") or 0
	local rested = _G.GetXPExhaustion and API.Call(_G.GetXPExhaustion) or 0
	local t = TEMPO()
	local x = t and t.Progress and t.Progress.XP and safe(t.Progress.XP, t.Progress)
	local maxLevel = ga and ga.API and ga.API.GetMaxLevel and safe(ga.API.GetMaxLevel)
	if max > 0 and not (maxLevel and level >= maxLevel) then
		h.xp:Show()
		h.xp:SetValue(cur / max)
		h.xp:SetExtra(math.min(1, (cur + (rested or 0)) / max))
		h.xp:SetTexts(string.format(L.SH_V_LEVELTO, level, level + 1), comma(cur / max * 100) .. " %")
		local parts = {}
		if x and x.perHour then parts[#parts + 1] = short(x.perHour) .. " " .. L.SH_V_XPH end
		if x and x.seconds then parts[#parts + 1] = L.SH_H_TOLEVEL .. " " .. TS.FormatTime(x.seconds) end
		if (rested or 0) > 0 then parts[#parts + 1] = "|cff6f9bff+" .. short(rested) .. " " .. L.SH_H_RESTED .. "|r" end
		h.xpSub:SetText(#parts > 0 and table.concat(parts, "   ·   ") or L.SH_V_XPWAIT)
	else
		h.xp:Hide()
		h.xpSub:SetText(L.SH_H_MAXLEVEL)
	end
	-- Nota del equipo
	local grade = ga and safe(ga.ComputeGrade, ga)
	if grade then
		local hex = tostring(grade.letterColor or "ffffffff")
		local gr = (tonumber(hex:sub(3, 4), 16) or 255) / 255
		local gg = (tonumber(hex:sub(5, 6), 16) or 255) / 255
		local gb = (tonumber(hex:sub(7, 8), 16) or 255) / 255
		T.Gradient(h.grade.bg, "VERTICAL", { gr * 0.18, gg * 0.18, gb * 0.18, 1 }, { gr * 0.45, gg * 0.45, gb * 0.45, 1 })
		T.SetBorder(h.grade, { gr, gg, gb, 1 })
		h.grade.letter:SetText(grade.letter or "?")
		h.grade.letter:SetTextColor(gr, gg, gb)
		h.grade.nota:SetText(comma(grade.nota or 0) .. " / 10")
		h.grade:Show()
	else
		h.grade:Hide()
	end
	-- la misma media que GearAdvisor (en Classic Era y Forever, de lo que llevas puesto)
	local ilvl, empty
	if ga and ga.AverageItemLevel then ilvl, empty = safe(ga.AverageItemLevel) end
	if ilvl and ilvl <= 0 then ilvl = nil end
	local tv, _, ready, tq
	if ga and ga.Score then tv, _, ready, tq = safe(ga.Score.Unit, "player") end
	local list = {
		{ L.SH_H_GRADE, grade and (grade.notaLabel or "-") or "-" },
		{ L.SH_H_ILVL, ilvl and (tostring(math.floor(ilvl + 0.5)) .. ((empty or 0) > 0 and ("  |cff9aa4b0(" .. string.format(L.SH_V_EMPTYN, empty) .. ")|r") or "")) or "-" },
		{ L.SH_H_SCORE, (tv and ready ~= false) and ga.Score.Text(tv, tq) or L.SH_H_CALC },
		{ L.SH_H_ZONE, API.Call(GetRealZoneText) or "-" },
	}
	for i, e in ipairs(list) do
		h.facts[i].l:SetText(e[1])
		h.facts[i].v:SetText(e[2])
	end
end

---------------------------------------------------------------------------
-- 2. Fichas
---------------------------------------------------------------------------
local TILES = {
	{ "xph", TS.MEDIA .. "levelup", false }, { "eff", "Interface\\Icons\\Spell_Holy_BorrowedTime", true },
	{ "bags", "Interface\\Icons\\INV_Misc_Bag_08", true }, { "dur", "Interface\\Icons\\Trade_BlackSmithing", true },
	{ "quests", TS.MEDIA .. "turnin", true }, { "ups", "Interface\\Icons\\Spell_ChargePositive", false },
	{ "dg", "Interface\\Icons\\INV_Misc_Map_01", false },
}

local function BuildTiles(f)
	local n = #TILES
	local w = math.floor((VW - (n - 1) * GAP) / n)
	local tiles = {}
	for i, d in ipairs(TILES) do
		local tile = T.Stat(f, w, TILE_H, d[2], "", d[3])
		tile:SetPoint("TOPLEFT", (i - 1) * (w + GAP), -(HERO_H + GAP))
		tiles[d[1]] = tile
	end
	-- La de la mazmorra se pulsa: la elige como destino y abre su mapa de ruta
	local dg = tiles.dg
	dg:SetScript("OnMouseUp", function(self)
		local DG = TS.DG
		if not (DG and DG.active and self.suggestion) then return end
		DG:SelectDungeon(self.suggestion)
		if DG.RouteMap then DG.RouteMap:Show() end
	end)
	return tiles
end

local function FillTiles(tiles, L)
	local t = TEMPO()
	local P = t and t.Progress
	local x = P and P.XP and safe(P.XP, P)
	tiles.xph:Set(x and x.perHour and short(x.perHour) or L.SH_H_MEASURING, L.SH_H_XPH, nil, nil, L.SH_HT_XPH)
	local eff = t and t.Efficiency and safe(t.Efficiency)
	tiles.eff:Set(eff and (math.floor(eff + 0.5) .. " %") or L.SH_H_MEASURING, L.SH_H_EFF, (eff or 0) / 100, pctColor(eff), L.SH_HT_EFF)
	local B = t and t.Bags
	local free, total, junk, nJunk
	if B then
		free, total = safe(B.Count, B)
		junk, nJunk = safe(B.JunkValue, B)
	end
	local bagSub = L.SH_H_BAGS
	local freePct = (total and total > 0 and free) and (free / total * 100) or nil
	tiles.bags:Set(free and (free .. " / " .. (total or 0)) or "-", bagSub, (freePct or 0) / 100, pctColor(freePct),
		L.SH_HT_BAGS .. ((nJunk and nJunk > 0) and ("\n" .. L.SH_H_JUNK .. ": " .. TS.Money(junk)) or ""))
	if P then safe(P.ScanDurability, P) end
	local dur = P and P.durability
	tiles.dur:Set(dur and (math.floor(dur + 0.5) .. " %") or "-", L.SH_H_DUR, (dur or 0) / 100, pctColor(dur), L.SH_HT_DUR)
	local qr = QR()
	local list = qr and qr.QuestData and qr.QuestData.list or {}
	local ready = 0
	for _, q in ipairs(list) do if q.complete then ready = ready + 1 end end
	tiles.quests:Set(ready .. " / " .. #list, L.SH_H_READY, #list > 0 and ready / #list or 0, T.C.good, L.SH_HT_READY)
	local ups = Shell.UpgradeCount()
	tiles.ups:Set(ups and (ups > 0 and ("|cff57e06a+" .. ups .. "|r") or "0") or "-", L.SH_H_UPS, nil, nil, L.SH_HT_UPS)
	-- Mazmorra para tu nivel (Dungeon Guide)
	local DG = TS.DG
	local sugg = DG and DG.active and DG.SuggestDungeons and safe(DG.SuggestDungeons, DG, nil, 3)
	local first = sugg and sugg[1]
	tiles.dg.suggestion = first and first.dungeon or nil
	if first then
		local d = first.dungeon
		local lines = {}
		for i, e in ipairs(sugg) do
			local dd = e.dungeon
			lines[#lines + 1] = ("%d. %s (%d-%d)%s"):format(i, dd.name, dd.minLevel, dd.maxLevel or dd.minLevel,
				e.dist and (" · " .. DG.Nav.FormatDist(e.dist)) or "")
		end
		tiles.dg:Set(d.name, ("%s %d-%d"):format(L.SH_H_DG, d.minLevel, d.maxLevel or d.minLevel), nil, nil,
			table.concat(lines, "\n") .. "\n\n" .. L.SH_HT_DG)
	else
		local why = (not (DG and DG.active) and L.SH_HT_DG_OFF) or (TS.FLAVOR == "RETAIL" and L.SH_HT_DG_RETAIL) or L.SH_HT_DG_NONE
		tiles.dg:Set("-", L.SH_H_DG, nil, nil, why)
	end
end

---------------------------------------------------------------------------
-- 3. Tarjetas de abajo
---------------------------------------------------------------------------
local function BottomCard(f, i, title, icon, sub)
	local w = math.floor((VW - 2 * GAP) / 3)
	local h = VH - HERO_H - TILE_H - 2 * GAP
	local c = T.Card(f)
	c:SetSize(w, h)
	c:SetPoint("TOPLEFT", (i - 1) * (w + GAP), -(HERO_H + TILE_H + 2 * GAP))
	T.CardTitle(c, title, icon, sub)
	c.buttons = {}
	local bw = math.floor((w - 34) / 2)
	function c:AddButton(text, onClick, primary)
		local b = UI.Button(self, text, bw, onClick, primary)
		b:SetPoint("BOTTOMLEFT", 12 + #self.buttons * (bw + 10), 12)
		self.buttons[#self.buttons + 1] = b
		return b
	end
	c.w, c.h = w, h
	return c
end

-- Tu equipo en iconos (borde del color de la calidad; flecha y brillo verdes si llevas una mejora)
local function BuildGear(c, L)
	local size, gap, cols = 40, 7, 6
	local x0 = math.floor((c.w - (cols * size + (cols - 1) * gap)) / 2)
	c.slots = {}
	for i, slot in ipairs(SLOTS) do
		local ic = T.Icon(c, size)
		local col, row = (i - 1) % cols, math.floor((i - 1) / cols)
		ic:SetPoint("TOPLEFT", x0 + col * (size + gap), -58 - row * (size + gap))
		ic.slot = slot
		ic.up = ic:CreateTexture(nil, "OVERLAY")
		ic.up:SetTexture("Interface\\Buttons\\UI-MicroStream-Green")
		ic.up:SetSize(14, 14)
		ic.up:SetPoint("TOPRIGHT", 2, 2)
		ic.up:SetRotation(math.pi)
		ic.up:Hide()
		ic:SetScript("OnEnter", function(self)
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			if not GameTooltip:SetInventoryItem("player", self.slot) then GameTooltip:SetText(L.SH_V_EMPTYSLOT) end
			if self.upText then GameTooltip:AddLine(self.upText, 0.34, 0.88, 0.42, true) end
			GameTooltip:Show()
		end)
		ic:SetScript("OnLeave", function() GameTooltip:Hide() end)
		ic:SetScript("OnClick", go("GEAR"))
		c.slots[i] = ic
	end
	c.best = T.Font(c, 11, T.C.muted)
	c.best:SetPoint("TOPLEFT", 14, -58 - 3 * (size + gap) - 8)
	c.best:SetPoint("RIGHT", -14, 0)
	c.best:SetWordWrap(true)
	c:AddButton(L.SH_GEAR, go("GEAR"), true)
	c:AddButton(L.SH_COMPARE, go("COMPARE"))
end

local function FillGear(c, L)
	local ups, best = {}, nil
	local ga = GA()
	if ga and ga.ScanBags then
		local list = Shell.Cached("homeups", 10, function() return ga:ScanBags() end) or {}
		for _, r in ipairs(list) do
			if r.pct and r.pct > 0 then
				if r.slot and not ups[r.slot] then ups[r.slot] = r end
				if not best or r.pct > best.pct then best = r end
			end
		end
	end
	for _, ic in ipairs(c.slots) do
		local tex = _G.GetInventoryItemTexture and API.Call(_G.GetInventoryItemTexture, "player", ic.slot)
		local q = _G.GetInventoryItemQuality and API.Call(_G.GetInventoryItemQuality, "player", ic.slot)
		if tex then
			ic:SetIcon(tex)
			ic:SetQuality(q)
			ic:SetDim(false)
		else
			ic:SetIcon("Interface\\PaperDoll\\UI-Backpack-EmptySlot", { 0, 1, 0, 1 })
			ic:SetBorder(T.C.border)
			ic:SetDim(true)
		end
		local up = ups[ic.slot]
		ic.up:SetShown(up ~= nil)
		ic:SetGlow(up ~= nil, T.C.good)
		ic.upText = up and string.format(L.SH_V_UPGRADE, comma(up.pct)) or nil
	end
	c.best:SetText(best and string.format(L.SH_V_BEST, best.link or "?", comma(best.pct)) or L.SH_V_NOUPS)
end

-- Talentos (siguiente punto y tus tres árboles) y tu rotación en iconos
local function BuildTalents(c, L)
	c.next = T.Icon(c, 44)
	c.next:SetPoint("TOPLEFT", 14, -58)
	c.next:EnableMouse(false)
	c.nextLabel = T.Font(c, 10, T.C.muted)
	c.nextLabel:SetPoint("TOPLEFT", c.next, "TOPRIGHT", 10, -1)
	c.nextLabel:SetText(L.SH_V_NEXTTAL)
	c.nextName = T.Font(c, 13, T.C.accent)
	c.nextName:SetPoint("TOPLEFT", c.nextLabel, "BOTTOMLEFT", 0, -3)
	c.nextName:SetPoint("RIGHT", -14, 0)
	c.nextName:SetWordWrap(false)
	T.Fit(c.nextName, 10, { lines = 3 })
	c.nextSub = T.Font(c, 10, T.C.muted)
	c.nextSub:SetPoint("TOPLEFT", c.nextName, "BOTTOMLEFT", 0, -3)
	c.nextSub:SetPoint("RIGHT", -14, 0)
	c.nextSub:SetWordWrap(false)
	c.trees = {}
	for i = 1, 3 do
		local y = -114 - (i - 1) * 24
		local l = T.Font(c, 11, T.C.text)
		l:SetPoint("TOPLEFT", 14, y)
		local v = T.Font(c, 11, T.C.muted)
		v:SetPoint("TOPRIGHT", -14, y)
		v:SetJustifyH("RIGHT")
		local bar = T.Bar(c, 5)
		bar:SetPoint("TOPLEFT", 14, y - 14)
		bar:SetWidthFixed(c.w - 28)
		c.trees[i] = { l = l, v = v, bar = bar }
	end
	c.rotLabel = T.Font(c, 10, T.C.muted)
	c.rotLabel:SetPoint("TOPLEFT", 14, -190)
	c.rot = {}
	for i = 1, 6 do
		local ic = T.Icon(c, 30)
		ic:SetPoint("TOPLEFT", 14 + (i - 1) * 46, -205)
		ic.num = T.Font(ic, 10, T.C.accent, "OUTLINE")
		ic.num:SetPoint("TOPLEFT", 2, -1)
		if i > 1 then
			ic.arrow = T.Font(c, 12, T.C.dim)
			ic.arrow:SetPoint("RIGHT", ic, "LEFT", -4, 0)
			ic.arrow:SetText(">")
		end
		ic:SetScript("OnEnter", function(self)
			if not self.stepName then return end
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetText(self.stepName, 1, 0.82, 0)
			GameTooltip:AddLine(self.stepWhen or "", 0.85, 0.85, 0.85, true)
			GameTooltip:Show()
		end)
		ic:SetScript("OnLeave", function() GameTooltip:Hide() end)
		ic:SetScript("OnClick", go("MACROS"))
		c.rot[i] = ic
	end
	c:AddButton(L.SH_TALENTS, go("TALENTS"), true)
	c:AddButton(L.SH_V_ROTBTN, go("MACROS"))
end

local function FillTalents(c, L)
	local ga = GA()
	local Tal = ga and ga.Talents
	for _, tr in ipairs(c.trees) do tr.l:SetText("") tr.v:SetText("") tr.bar:Hide() end
	for _, ic in ipairs(c.rot) do ic:Hide() if ic.arrow then ic.arrow:Hide() end end
	if not Tal then
		c.nextName:SetText(L.SH_H_OFF)
		return
	end
	local sum = Shell.Cached("talsum", 3, function() return { Tal:Summary() } end) or {}
	local p, spec, key = safe(Tal.Plan, Tal)
	local plan = p and p.plans[key]
	local tree = Shell.Cached("taltree", 3, function() return Tal:Read() end)
	local readable = tree and Tal.Readable(tree)
	local nt, ne, ntab
	if plan and not plan.hero and not plan.tiers and readable and Tal:Unspent(tree) > 0 then nt, ne, ntab = Tal:Next() end
	if nt then
		c.next:SetIcon(nt.icon)
		c.next:SetGlow(true)
		c.nextName:SetText(nt.name .. string.format("  %d/%d", nt.rank + 1, ne and math.min(ne[2], nt.maxRank) or nt.maxRank))
		c.nextSub:SetText(Tal.TreeName(p, ntab, tree) .. ((ne and ne[5]) and (" · " .. ne[5]) or ""))
	else
		c.next:SetIcon("Interface\\Icons\\Ability_Marksmanship")
		c.next:SetGlow(false)
		local text = (sum[1] or L.TAL_NO_PLAN):gsub("^Talentos:%s*", ""):gsub("^Talents:%s*", ""):gsub("^%l", string.upper)
		c.nextName:SetText(text)
		c.nextSub:SetText(plan and ((spec and (ga.SpecDisplayName(spec) .. " · ") or "") .. (plan.title or "")) or "")
	end
	-- Tres árboles: lo que llevas frente al reparto del plan
	if readable then
		for i = 1, 3 do
			local tr = c.trees[i]
			local have = tree[i] and tree[i].spent or 0
			local want = plan and plan.split and plan.split[i]
			tr.l:SetText(Tal.TreeName(p, i, tree))
			tr.v:SetText(want and (have .. " / " .. want) or tostring(have))
			tr.bar:Show()
			tr.bar:SetValue((want and want > 0) and have / want or have / 51, (want and want > 0 and have >= want) and T.C.good or nil)
		end
	end
	-- Rotación en iconos
	local G = ga.Guides
	local rot = G and G.GetRotation and G:GetRotation(spec)
	local steps = rot and G:RotationSteps(rot.single) or {}
	c.rotLabel:SetText(rot and L.SH_V_ROTATION or L.SH_V_NOROT)
	for i, ic in ipairs(c.rot) do
		local st = steps[i]
		if st then
			ic:Show()
			if ic.arrow then ic.arrow:Show() end
			ic:SetIcon(st.icon)
			ic:SetDim(not st.known)
			ic.num:SetText(i)
			ic.stepName, ic.stepWhen = st.name, st.when
		end
	end
end

-- Misiones del registro con su progreso
local QROWS = 6
local function BuildQuests(c, L)
	c.rows = {}
	for i = 1, QROWS do
		local y = -58 - (i - 1) * 32
		local t = T.Font(c, 11, T.C.text)
		t:SetPoint("TOPLEFT", 14, y)
		t:SetPoint("RIGHT", -64, 0)
		t:SetWordWrap(false)
		local v = T.Font(c, 10, T.C.muted)
		v:SetPoint("TOPRIGHT", -14, y)
		v:SetJustifyH("RIGHT")
		local bar = T.Bar(c, 5)
		bar:SetPoint("TOPLEFT", 14, y - 15)
		bar:SetWidthFixed(c.w - 28)
		c.rows[i] = { t = t, v = v, bar = bar }
	end
	c.foot = T.Font(c, 10, T.C.muted)
	c.foot:SetPoint("BOTTOMLEFT", 14, 50)
	c.foot:SetPoint("RIGHT", -14, 0)
	c:AddButton(L.SH_JOURNAL, go("JOURNAL"), true)
	c:AddButton(L.SH_HISTORY, go("HISTORY"))
end

local function todayCount(list, kind)
	local n = 0
	local today = date("*t")
	for i = #list, 1, -1 do
		local e = list[i]
		local d = e.t and date("*t", e.t)
		if not d or d.yday ~= today.yday or d.year ~= today.year then break end
		if e.e == kind then n = n + 1 end
	end
	return n
end

local function questProgress(q)
	if q.complete then return 1 end
	local have, need = 0, 0
	for _, o in ipairs(q.objectives or {}) do
		have = have + math.min(o.have or 0, o.need or 0)
		need = need + (o.need or 0)
	end
	return need > 0 and have / need or 0
end

local function FillQuests(c, L)
	local qr = QR()
	for _, r in ipairs(c.rows) do r.t:SetText("") r.v:SetText("") r.bar:Hide() end
	if not qr then
		c.rows[1].t:SetText(L.SH_H_OFF)
		c.foot:SetText("")
		return
	end
	local list = {}
	for _, q in ipairs(qr.QuestData and qr.QuestData.list or {}) do list[#list + 1] = { q = q, p = questProgress(q) } end
	-- primero las que están para entregar, después las más avanzadas
	table.sort(list, function(a, b) return a.p > b.p end)
	for i, r in ipairs(c.rows) do
		local e = list[i]
		if e then
			local q = e.q
			r.t:SetText((q.level and ("|cff9aa4b0[" .. q.level .. "]|r ") or "") .. (q.title or "?"))
			r.v:SetText(q.complete and ("|cff57e06a" .. L.SH_V_DONE .. "|r") or (math.floor(e.p * 100 + 0.5) .. " %"))
			r.bar:Show()
			r.bar:SetValue(e.p, q.complete and T.C.good or nil)
		end
	end
	if #list == 0 then c.rows[1].t:SetText("|cff9aa4b0" .. L.SH_V_NOQUESTS .. "|r") end
	local journal = qr.char and qr.char.journey or {}
	local total = Shell.Cached("hist", 60, function()
		local ids = _G.C_QuestLog and _G.C_QuestLog.GetAllCompletedQuestIDs and _G.C_QuestLog.GetAllCompletedQuestIDs()
		if type(ids) == "table" then return #ids end
		local t = _G.GetQuestsCompleted and _G.GetQuestsCompleted()
		local n = 0
		if type(t) == "table" then for _ in pairs(t) do n = n + 1 end end
		return n
	end)
	c.foot:SetText(string.format(L.SH_V_QFOOT, #list, todayCount(journal, "turnin"), total or 0))
end

---------------------------------------------------------------------------
-- Página
---------------------------------------------------------------------------
local function Build(parent)
	UI = TS.QR.UI
	T = TS.Theme
	local L = TS.L
	local f = CreateFrame("Frame", nil, parent)
	f:SetAllPoints(parent)
	f.hero = BuildHero(f, L)
	f.tiles = BuildTiles(f)
	f.gear = BottomCard(f, 1, L.SH_V_GEARCARD, "Interface\\Icons\\INV_Chest_Plate06", L.SH_V_GEARSUB)
	BuildGear(f.gear, L)
	f.talents = BottomCard(f, 2, L.SH_V_TALCARD, "Interface\\Icons\\Ability_Marksmanship", L.SH_V_TALSUB)
	BuildTalents(f.talents, L)
	f.quests = BottomCard(f, 3, L.SH_H_QUESTS, TS.MEDIA .. "i_journey", L.SH_H_QUESTS_SUB)
	BuildQuests(f.quests, L)
	f.cards = { hero = f.hero, gear = f.gear, talents = f.talents, quests = f.quests }
	return f
end

local function Refresh(f)
	local L = TS.L
	local steps = { { FillHero, f.hero }, { FillTiles, f.tiles }, { FillGear, f.gear }, { FillTalents, f.talents }, { FillQuests, f.quests } }
	for _, step in ipairs(steps) do
		local ok, err = pcall(step[1], step[2], L)
		if not ok then TS.ReportError("CORE", err, "página de inicio") end
		f.lastError = (not ok) and tostring(err) or f.lastError
	end
end

-- El título de la página de inicio es un saludo según la hora
local function Heading()
	local L = TS.L
	local hour = tonumber(date("%H")) or 12
	local greet = (hour < 6 and L.SH_H_NIGHT) or (hour < 14 and L.SH_H_MORNING) or (hour < 21 and L.SH_H_AFTERNOON) or L.SH_H_NIGHT
	return string.format(greet, API.Call(UnitName, "player") or "")
end

Shell.pages.HOME.build = Build
Shell.pages.HOME.refresh = Refresh
Shell.pages.HOME.heading = Heading
