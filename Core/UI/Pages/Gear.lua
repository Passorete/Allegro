-- Allegro - Core/UI/Pages/Gear.lua
-- Página "Equipo" de la ventana única, dibujada con el kit (Core/UI/Kit.lua).
-- Hace todo lo que hacía la pestaña Equipo de GearAdvisor: nota del equipo y sus partes, especialización
-- (elegirla o detectarla sola), cada ranura con su estado (mejora en bolsas, reparar, sin encantar, gema
-- vacía, pieza débil, vacía), prioridad de estadísticas con topes y de dónde salen los pesos, mejoras de
-- las bolsas (clic derecho: equipar) y consejos.
local _, TS = ...
local K = TS.Kit
local C = K.C

local P = {}
TS.GearPage = P

local function GA() return TS.GA end

local es, en = TS.LOCALES.es, TS.LOCALES.en
for k, v in pairs({
	GEAR_SPEC_AUTO = "Automática (por tus talentos)", GEAR_SPEC = "Especialización",
	GEAR_SPEC_CHANGE = "Cambiar especialización", GEAR_SPEC_DETECTED = "automática", GEAR_SPEC_AUTO_SHORT = "Automática",
	GEAR_SPEC_TIP = "Pulsa una para puntuar con ella tu equipo, tus mejoras, tus talentos y tu rotación. Se guarda para este personaje. «Automática» la saca de tus talentos.",
	GEAR_YOUR_GEAR = "Tu equipo", GEAR_YOUR_GEAR_SUB = "Pasa el ratón por cada pieza · Mayús: la mejora de tus bolsas",
	GEAR_PRIO_SUB = "Pasa el ratón por el título: de dónde salen los pesos",
	GEAR_UPS_SUB = "Clic derecho: equipar · Mayús+clic: enlazar",
	GEAR_NO_TIPS = "Nada urgente: tu equipo está bien para tu nivel.",
	GEAR_OPTIONS = "Opciones de GearAdvisor",
}) do es[k] = v end
for k, v in pairs({
	GEAR_SPEC_AUTO = "Automatic (from your talents)", GEAR_SPEC = "Specialization",
	GEAR_SPEC_CHANGE = "Change specialization", GEAR_SPEC_DETECTED = "automatic", GEAR_SPEC_AUTO_SHORT = "Automatic",
	GEAR_SPEC_TIP = "Click one to score your gear, upgrades, talents and rotation for it. Saved for this character. \"Automatic\" detects it from your talents.",
	GEAR_YOUR_GEAR = "Your gear", GEAR_YOUR_GEAR_SUB = "Hover each piece · Shift: the upgrade from your bags",
	GEAR_PRIO_SUB = "Hover the title: where the weights come from",
	GEAR_UPS_SUB = "Right-click: equip · Shift-click: link",
	GEAR_NO_TIPS = "Nothing urgent: your gear is fine for your level.",
	GEAR_OPTIONS = "GearAdvisor options",
}) do en[k] = v end

local LEFT = { 1, 2, 3, 15, 5, 9, 16, 17 }
local RIGHT = { 10, 6, 7, 8, 11, 12, 13, 14 }
local SLOT_H = 40

local function comma(x, d) return (tostring(GA().Fmt(x or 0, d or 1)):gsub("%.", ",")) end

local function context()
	local ga = GA()
	local ui = ga and ga.UI
	if ui and ui.Context then return ui:Context() end
	return ga and ga:GetContext()
end

---------------------------------------------------------------------------
-- Cabecera: especialización, nota, nivel de objeto y partes de la nota
---------------------------------------------------------------------------
local function buildHero(f)
	local L = TS.L
	local hero = K.Card(f, {})
	hero:SetPoint("TOPLEFT", 0, 0)
	hero:SetPoint("TOPRIGHT", 0, 0)
	hero:SetHeight(122)
	f.hero = hero
	local b = hero.body
	hero.class = TS.Theme.Icon(b, 44)
	hero.class:SetPoint("TOPLEFT", 0, -4)
	hero.class:EnableMouse(false)
	hero.spec = K.Text(b, { size = "xl", color = C.accent2 })
	hero.spec:SetPoint("TOPLEFT", hero.class, "TOPRIGHT", 12, -2)
	hero.spec:SetWidth(290)
	hero.spec:SetWordWrap(false)
	TS.Theme.Fit(hero.spec, 12)
	hero.info = K.Text(b, { size = "sm", color = C.muted, fit = 9, lines = 2 })
	hero.info:SetPoint("TOPLEFT", hero.spec, "BOTTOMLEFT", 0, -4)
	hero.info:SetWidth(290)
	-- Cambiar de especialización: una fila de botones siempre a la vista (sin menú desplegable),
	-- la elegida en dorado
	hero.specLabel = K.Text(b, { size = "sm", color = C.accent, text = L.GEAR_SPEC_CHANGE .. ":" })
	hero.specLabel:SetPoint("BOTTOMLEFT", 0, 32)
	hero.specRow = CreateFrame("Frame", nil, b)
	hero.specRow:SetPoint("BOTTOMLEFT", 0, 0)
	hero.specRow:SetSize(348, 28)
	hero.specButtons = {}

	-- Nota: letra grande, x/10 y etiqueta; al pasar el ratón, sus partes
	local grade = CreateFrame("Button", nil, b)
	grade:SetSize(124, 80)
	grade:SetPoint("TOPLEFT", 362, -2)
	grade.bg = K.Fill(grade, C.bg2)
	TS.Theme.Border(grade, C.border)
	grade.letter = K.Text(grade, { size = "hero", justify = "CENTER", flags = "OUTLINE" })
	grade.letter:SetPoint("TOP", 0, -8)
	grade.nota = K.Text(grade, { size = "lg", justify = "CENTER" })
	grade.nota:SetPoint("TOP", grade.letter, "BOTTOM", 0, -4)
	grade.label = K.Text(grade, { size = "xs", color = C.muted, justify = "CENTER" })
	grade.label:SetPoint("TOP", grade.nota, "BOTTOM", 0, -3)
	grade:SetScript("OnEnter", function(self) P.GradeTip(self) end)
	grade:SetScript("OnLeave", K.HideTip)
	hero.grade = grade

	-- Nivel de objeto medio, objetivo y puntuación
	hero.ilvl = K.Text(b, { size = "xxl" })
	hero.ilvl:SetPoint("TOPLEFT", 504, -6)
	hero.ilvlSub = K.Text(b, { size = "sm", color = C.muted, wrap = true, valign = "TOP" })
	hero.ilvlSub:SetPoint("TOPLEFT", hero.ilvl, "BOTTOMLEFT", 0, -4)
	hero.ilvlSub:SetWidth(170)
	hero.ilvlSub:SetHeight(30)

	-- Partes de la nota en barras
	hero.parts = {}
	for i = 1, 5 do
		local lbl = K.Text(b, { size = "xs", color = C.muted })
		lbl:SetPoint("TOPLEFT", 680, -2 - (i - 1) * 15)
		lbl:SetWidth(112)
		local bar = K.Bar(b, { height = 5 })
		bar:SetPoint("LEFT", lbl, "RIGHT", 6, 0)
		bar:SetWidth(120)
		hero.parts[i] = { lbl = lbl, bar = bar }
	end
	local cog = K.IconButton(b, { icon = "Interface\\Icons\\INV_Misc_Gear_01", size = 22, tip = L.GEAR_OPTIONS,
		onClick = function() TS.Shell:Open("GA_OPTIONS") end })
	cog:SetPoint("BOTTOMRIGHT", 0, 0)
end

function P.SpecOptions()
	local ga = GA()
	local out = { { "AUTO", TS.L.GEAR_SPEC_AUTO } }
	if not ga then return out end
	for _, key in ipairs(ga:GetClassSpecs() or {}) do out[#out + 1] = { key, ga.SpecDisplayName(key) } end
	return out
end

-- Botones de especialización: «Automática» y una por cada especialización de tu clase
function P.RefreshSpecButtons(hero)
	local ga = GA()
	if not (ga and hero and hero.specRow) then return end
	local opts = P.SpecOptions()
	local cur = ga.charDB and ga.charDB.specOverride or "AUTO"
	local n = #opts
	local w = math.floor((348 - (n - 1) * 4) / math.max(1, n))
	for i, opt in ipairs(opts) do
		local btn = hero.specButtons[i]
		if not btn then
			btn = K.Button(hero.specRow, { height = 28, size = "sm", tipTitle = TS.L.GEAR_SPEC_CHANGE, tip = TS.L.GEAR_SPEC_TIP,
				onClick = function(self) P.SetSpec(self.value) end })
			hero.specButtons[i] = btn
		end
		btn.value = opt[1]
		btn:SetWidth(w)
		btn:ClearAllPoints()
		btn:SetPoint("LEFT", (i - 1) * (w + 4), 0)
		btn:SetLabel(opt[1] == "AUTO" and TS.L.GEAR_SPEC_AUTO_SHORT or opt[2])
		btn:SetKind(opt[1] == cur and "primary" or "secondary")
		btn:Show()
	end
	for i = n + 1, #hero.specButtons do hero.specButtons[i]:Hide() end
end

-- Abre la página Equipo, donde están los botones de especialización (desde Inicio, por ejemplo)
function P.OpenSpecMenu()
	TS.Shell:Open("GEAR")
end

function P.SetSpec(v)
	local ga = GA()
	if not (ga and ga.charDB) then return end
	if ga.UI then ga.UI.viewSpec = nil end
	ga.charDB.specOverride = v
	ga:InvalidateContext()
	if v == "AUTO" then
		ga.Print(ga.L.SPEC .. ": " .. ga.SpecDisplayName((ga:DetectSpec())) .. " (auto)")
	else
		ga.Print(ga.L.SPEC .. ": " .. ga.SpecDisplayName(v))
	end
	P.Refresh()
end

function P.GradeTip(owner)
	local grade, ga = P.lastGrade, GA()
	if not (grade and ga) then return end
	local tt = _G.GameTooltip
	tt:SetOwner(owner, "ANCHOR_BOTTOMRIGHT")
	tt:AddLine(ga.L.GRADE .. ": " .. comma(grade.nota) .. "/10 (" .. (grade.notaLabel or "") .. ")", 1, 0.82, 0)
	for _, p in ipairs(grade.parts or {}) do
		tt:AddDoubleLine(p.label, ga.Fmt(p.value, 1) .. "/" .. p.max, 0.8, 0.8, 0.8, 1, 1, 1)
	end
	tt:Show()
end

---------------------------------------------------------------------------
-- Ranuras
---------------------------------------------------------------------------
local function slotTip(self)
	local ga = GA()
	local tt = _G.GameTooltip
	tt:SetOwner(self, "ANCHOR_RIGHT")
	local link = TS.API.Call(_G.GetInventoryItemLink, "player", self.slot)
	if self.upgrade and _G.IsShiftKeyDown and _G.IsShiftKeyDown() then
		pcall(tt.SetHyperlink, tt, self.upgrade.data.link)
	elseif link then
		pcall(tt.SetInventoryItem, tt, "player", self.slot)
	else
		tt:SetText(ga.SlotName(self.slot))
	end
	if self.upgrade then tt:AddLine(ga.L.SHIFT_SEE_UPGRADE, 0.6, 0.6, 0.6) end
	if ga.Loot and ga.Loot:Mode() then tt:AddLine(ga.L.CLICK_PLAN, 0.3, 1, 0.4) end
	tt:Show()
end

local function slotClick(self, button)
	local ga = GA()
	local link = TS.API.Call(_G.GetInventoryItemLink, "player", self.slot)
	if link and ga.W.HandleItemClick(link) then return end
	-- clic: lo mejor que puedes conseguir para esta ranura (Botín de jefes > Plan)
	if button ~= "RightButton" and ga.Loot and ga.Loot:Mode() then
		if ga.UI then ga.UI.pendingPlanSlot = self.slot end
		TS.Shell:Open("BOSSES")
	end
end

local function buildSlot(parent, slot, col, row)
	local r = CreateFrame("Button", nil, parent)
	r:SetSize(214, SLOT_H - 4)
	r:SetPoint("TOPLEFT", (col - 1) * 222, -(row - 1) * SLOT_H)
	r:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	r.slot = slot
	r.hl = K.Fill(r, { 1, 1, 1, 0.035 }, "HIGHLIGHT")
	r.icon = TS.Theme.Icon(r, 36)
	r.icon:SetPoint("LEFT", 0, 0)
	r.icon:EnableMouse(false)
	r.name = K.Text(r, { size = "md" })
	r.name:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", 8, -3)
	r.name:SetPoint("RIGHT", -16, 0)
	r.sub = K.Text(r, { size = "sm", color = C.muted })
	r.sub:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -3)
	r.sub:SetPoint("RIGHT", -4, 0)
	r.mark = r:CreateTexture(nil, "OVERLAY")
	r.mark:SetSize(14, 14)
	r.mark:SetPoint("TOPRIGHT", -2, -4)
	r:SetScript("OnEnter", slotTip)
	r:SetScript("OnLeave", K.HideTip)
	r:SetScript("OnClick", slotClick)
	return r
end

local function setMark(r, kind)
	local W = GA().W
	if not kind then r.mark:Hide() return end
	if kind == "up" then
		r.mark:SetTexture(W.TEX_UP)
		r.mark:SetDesaturated(true)
		r.mark:SetVertexColor(0.3, 1, 0.35)
	else
		r.mark:SetTexture(kind == "no" and W.TEX_NO or W.TEX_WAIT)
		r.mark:SetDesaturated(false)
		r.mark:SetVertexColor(1, 1, 1)
	end
	r.mark:Show()
end

local function hex(c) return TS.Theme.Hex(c) end

local function refreshSlot(r, ctx, bySlot, avg, enchantable)
	local ga = GA()
	local L = ga.L
	local API = TS.API
	local data = ga:GetEquipped(r.slot)
	local link = API.Call(_G.GetInventoryItemLink, "player", r.slot)
	r.upgrade = bySlot[r.slot]
	if link then
		local tex = _G.GetInventoryItemTexture and API.Call(_G.GetInventoryItemTexture, "player", r.slot)
		local q = data and data.quality or (_G.GetInventoryItemQuality and API.Call(_G.GetInventoryItemQuality, "player", r.slot))
		r.icon:SetIcon(tex or (data and data.icon))
		r.icon:SetQuality(q)
		r.icon:SetDim(false)
		local ilvl = data and data.ilvl or 0
		r.icon.corner:SetText(ilvl > 0 and math.floor(ilvl + 0.5) or "")
		r.name:SetText(data and data.name or ga.SlotName(r.slot))
		local qr, qg, qb = TS.Theme.QualityColor(q)
		r.name:SetTextColor(qr or 1, qg or 1, qb or 1)
		local dur, durMax
		if _G.GetInventoryItemDurability then dur, durMax = ga.Safe(_G.GetInventoryItemDurability, r.slot) end
		dur, durMax = tonumber(dur), tonumber(durMax)
		local repair = durMax and durMax > 0 and dur and (dur / durMax) < 0.25
		local noEnchant = ctx.isMax and ctx.isCurrentLevel and enchantable[r.slot] and data and (data.enchant or 0) == 0
		local emptyGem = data and (data.sockets or 0) > (data.gems or 0)
		if r.upgrade then
			setMark(r, "up")
			local p = r.upgrade.pct
			r.sub:SetText(hex(C.good) .. L.UPGRADE_IN_BAGS .. (p and (" +" .. comma(p) .. " %") or "") .. "|r")
		elseif repair then
			setMark(r, "wait")
			r.sub:SetText(hex(C.bad) .. L.REPAIR:format(math.floor(100 * dur / durMax)) .. "|r")
		elseif noEnchant or emptyGem then
			setMark(r, "wait")
			r.sub:SetText(hex(C.warn) .. (noEnchant and L.NO_ENCHANT or L.EMPTY_GEM)
				.. ((noEnchant and emptyGem) and (" · " .. L.EMPTY_GEM) or "") .. "|r")
		elseif ctx.isMax and avg > 0 and ilvl > 0 and ilvl < avg - (ga.FLAVOR == "RETAIL" and 12 or 8) then
			setMark(r, "wait")
			r.sub:SetText(hex(C.warn) .. L.WEAK_SLOT .. "|r")
		else
			setMark(r, nil)
			r.sub:SetText(ga.SlotName(r.slot))
		end
	else
		r.icon:SetIcon(ga.W.TEX_QUESTION)
		r.icon:SetQuality(nil)
		r.icon:SetDim(true)
		r.icon.corner:SetText("")
		r.name:SetText(ga.SlotName(r.slot))
		r.name:SetTextColor(K.unpack(C.dim))
		local optional = (r.slot == 17 and ctx.def and ctx.def.weapon == "2H") or r.slot == 18
		if r.upgrade then
			setMark(r, "up")
			r.sub:SetText(hex(C.good) .. L.UPGRADE_IN_BAGS .. "|r")
		elseif optional then
			setMark(r, nil)
			r.sub:SetText(hex(C.dim) .. L.EMPTY .. "|r")
		else
			setMark(r, "no")
			r.sub:SetText(hex(C.bad) .. L.EMPTY .. "|r")
		end
	end
end

---------------------------------------------------------------------------
-- Prioridad, mejoras y consejos
---------------------------------------------------------------------------
local function prioTip(self)
	local ga, ctx = GA(), context()
	if not (ga and ctx) then return end
	local tt = _G.GameTooltip
	tt:SetOwner(self, "ANCHOR_RIGHT")
	tt:AddLine(ga.SpecDisplayName(ctx.specKey), 1, 0.82, 0)
	local srcKey = string.upper(ctx.weightSource or "guide")
	if srcKey == "PROVISIONAL" and ga.FLAVOR == "FOREVER" and not (ctx.def and ctx.def.dynamic) then srcKey = "FOREVER" end
	if ga.L["SRC_W_" .. srcKey] then tt:AddLine(ga.L["SRC_W_" .. srcKey], 1, 1, 1, true) end
	if ctx.levelingWeights then tt:AddLine(ga.L.SRC_W_LEVELING, 0.45, 0.8, 1, true) end
	local best = ga.BEST_RACE and ga.BEST_RACE[ga.FLAVOR] and ga.BEST_RACE[ga.FLAVOR][ctx.classFile]
	if best then tt:AddLine(ga.L.BEST_RACE .. ": " .. best, 0.8, 0.8, 0.8, true) end
	local racial = ctx.racial and ctx.racial.text
	if racial then tt:AddLine(ga.L.YOUR_RACIAL .. ": " .. racial, 0.6, 0.62, 0.68, true) end
	local note = ga.GetSpecNote and ga.GetSpecNote(ctx.specKey)
	if note then
		if note.src and note.src ~= "" then tt:AddLine(note.src, 0.6, 0.8, 1, true) end
		if note.note and note.note ~= "" then tt:AddLine(note.note, 0.8, 0.8, 0.8, true) end
	end
	if ctx.dr and next(ctx.dr) then tt:AddLine(ga.L.DR_NOTE, 0.7, 0.7, 0.7, true) end
	tt:Show()
end

local function upClick(self, button)
	local ga = GA()
	if not self.res then return end
	if button == "RightButton" then
		if TS.API.InCombat() then ga.Print(ga.L.IN_COMBAT) return end
		if ga.API.EquipItemByName then ga.Safe(ga.API.EquipItemByName, self.res.data.link) end
	else
		ga.W.HandleItemClick(self.res.data.link)
	end
end

function P.Build(parent)
	local L = TS.L
	local ga = GA()
	local f = CreateFrame("Frame", nil, parent)
	P.frame = f
	buildHero(f)

	-- Tu equipo (izquierda)
	local gear = K.Card(f, { title = L.GEAR_YOUR_GEAR, sub = L.GEAR_YOUR_GEAR_SUB, icon = "Interface\\Icons\\INV_Chest_Plate06" })
	gear:SetPoint("TOPLEFT", f.hero, "BOTTOMLEFT", 0, -10)
	gear:SetPoint("BOTTOMLEFT", 0, 0)
	gear:SetWidth(470)
	f.slots = {}
	for i, s in ipairs(LEFT) do f.slots[#f.slots + 1] = buildSlot(gear.body, s, 1, i) end
	for i, s in ipairs(RIGHT) do f.slots[#f.slots + 1] = buildSlot(gear.body, s, 2, i) end
	f.ranged = buildSlot(gear.body, 18, 1, #LEFT + 1)
	f.ranged:ClearAllPoints()
	f.ranged:SetPoint("TOPLEFT", 111, -#LEFT * SLOT_H)

	-- Prioridad (derecha arriba)
	local prio = K.Card(f, { title = ga.L.PRIORITY, sub = L.GEAR_PRIO_SUB, icon = TS.MEDIA .. "i_search" })
	prio:SetPoint("TOPLEFT", gear, "TOPRIGHT", 10, 0)
	prio:SetPoint("TOPRIGHT", f.hero, "BOTTOMRIGHT", 0, -10)
	prio:SetHeight(186)
	local head = CreateFrame("Frame", nil, prio)
	head:SetPoint("TOPLEFT", 0, 0)
	head:SetPoint("TOPRIGHT", 0, 0)
	head:SetHeight(prio.headH)
	head:EnableMouse(true)
	head:SetScript("OnEnter", prioTip)
	head:SetScript("OnLeave", K.HideTip)
	f.prio = {}
	for i = 1, 7 do
		local row = {}
		row.name = K.Text(prio.body, { size = "md" })
		row.name:SetPoint("TOPLEFT", 0, -(i - 1) * 18)
		row.name:SetWidth(150)
		row.bar = K.Bar(prio.body, { height = 7 })
		row.bar:SetPoint("LEFT", row.name, "RIGHT", 8, 0)
		row.bar:SetWidth(160)
		row.val = K.Text(prio.body, { size = "sm", color = C.muted })
		row.val:SetPoint("LEFT", row.bar, "RIGHT", 8, 0)
		row.val:SetPoint("RIGHT", prio.body, "RIGHT", 0, 0)
		f.prio[i] = row
	end

	-- Mejoras de las bolsas y consejos
	local ups = K.Card(f, { title = ga.L.BAG_UPGRADES, sub = L.GEAR_UPS_SUB, icon = "Interface\\Icons\\INV_Misc_Bag_08" })
	ups:SetPoint("TOPLEFT", prio, "BOTTOMLEFT", 0, -10)
	ups:SetPoint("BOTTOMRIGHT", 0, 0)
	f.ups = {}
	for i = 1, 9 do
		local b = K.ItemSlot(ups.body, { size = 34 })
		b:SetPoint("TOPLEFT", (i - 1) * 48, -2)
		b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
		b:SetScript("OnMouseUp", nil)
		b:SetScript("OnClick", upClick)
		b:HookScript("OnEnter", function(self)
			if self.res then
				_G.GameTooltip:AddLine(ga.L.RIGHT_CLICK_EQUIP, 0.6, 0.6, 0.6)
				_G.GameTooltip:Show()
			end
		end)
		b.pct = K.Text(ups.body, { size = "xs", color = C.good, justify = "CENTER" })
		b.pct:SetPoint("TOP", b, "BOTTOM", 0, -3)
		f.ups[i] = b
	end
	f.upsEmpty = K.Text(ups.body, { color = C.muted, text = ga.L.NO_BAG_UPGRADES })
	f.upsEmpty:SetPoint("TOPLEFT", 0, -10)
	local tipsHead = K.Text(ups.body, { size = "lg", color = C.accent2, text = ga.L.TIPS })
	tipsHead:SetPoint("TOPLEFT", 0, -62)
	f.tips = {}
	local prev = tipsHead
	for i = 1, 4 do
		local t = K.Text(ups.body, { size = "sm", wrap = true, valign = "TOP" })
		t:SetPoint("TOPLEFT", prev, "BOTTOMLEFT", 0, i == 1 and -8 or -6)
		t:SetPoint("RIGHT", ups.body, "RIGHT", 0, 0)
		f.tips[i] = t
		prev = t
	end
	return f
end

function P.Refresh(f)
	f = f or P.frame
	local ga = GA()
	if not (f and f:IsVisible() and ga) then return end
	-- la última pestaña de GearAdvisor es Equipo (/ga sin más vuelve aquí)
	if ga.UI then ga.UI.tab = "GEAR" end
	if ga.db then ga.db.lastTab = "GEAR" end
	local ctx = context()
	if not ctx then return end
	local L = ga.L
	local ok, grade = pcall(ga.ComputeGrade, ga, ctx)
	if not ok then grade = nil end
	P.lastGrade = grade
	local hero = f.hero

	-- cabecera
	local classFile = ga.PlayerClass and ga.PlayerClass()
	local coords = _G.CLASS_ICON_TCOORDS and classFile and _G.CLASS_ICON_TCOORDS[classFile]
	if coords then hero.class:SetIcon("Interface\\TargetingFrame\\UI-Classes-Circles", coords) else hero.class:SetIcon(nil) end
	hero.spec:SetText(ga.SpecDisplayName(ctx.specKey))
	local flavor = tostring(ga.FLAVOR_NAMES and ga.FLAVOR_NAMES[ga.FLAVOR] or ga.FLAVOR):gsub("^World of Warcraft:%s*", "")
	hero.info:SetText(L.LEVEL .. " " .. tostring(ctx.level) .. " · " .. flavor
		.. (ctx.specSource == "manual" and (" · " .. hex(C.warn) .. L.VIEWING .. "|r") or (" · " .. TS.L.GEAR_SPEC_DETECTED)))
	P.RefreshSpecButtons(hero)
	if grade then
		local letter, color = ga.GradeLetter(grade.score or 0)
		hero.grade.letter:SetText("|c" .. color .. letter .. "|r")
		hero.grade.nota:SetText(comma(grade.nota) .. "/10")
		hero.grade.label:SetText(grade.notaLabel or "")
		hero.grade:Show()
	else
		hero.grade:Hide()
	end
	local avg = grade and grade.avgIlvl or 0
	hero.ilvl:SetText(avg > 0 and comma(avg) or "-")
	local score, _, _, quality = ga.Score.Unit("player")
	hero.ilvlSub:SetText(L.ILVL_SHORT .. ((grade and grade.ilvlTarget) and (" · " .. L.TARGET .. " " .. grade.ilvlTarget) or "")
		.. ((score or 0) > 0 and ("\n" .. L.SCORE .. " " .. ga.Score.Text(score, quality)) or ""))
	for i, row in ipairs(hero.parts) do
		local p = grade and grade.parts and grade.parts[i]
		if p then
			local frac = (p.max > 0) and (p.value / p.max) or 0
			row.lbl:SetText(p.label)
			row.bar:SetValue(frac, (frac >= 0.85 and C.good) or (frac >= 0.6 and C.warn) or C.bad)
			row.lbl:Show() row.bar:Show()
		else
			row.lbl:Hide() row.bar:Hide()
		end
	end

	-- ranuras
	local ups = ga:ScanBags(ctx) or {}
	local bySlot = {}
	for _, r in ipairs(ups) do if r.slot and not bySlot[r.slot] then bySlot[r.slot] = r end end
	local enchantable = {}
	for _, s in ipairs(ga.ENCHANT_SLOTS and ga.ENCHANT_SLOTS[ga.FLAVOR] or {}) do enchantable[s] = true end
	for _, r in ipairs(f.slots) do refreshSlot(r, ctx, bySlot, avg, enchantable) end
	local ranged = ga.HasRangedSlot()
	f.ranged:SetShown(ranged)
	if ranged then refreshSlot(f.ranged, ctx, bySlot, avg, enchantable) end

	-- prioridad: barra relativa al mejor peso; con tope, tu valor frente al tope
	local list = ga:GetStatPriority(ctx, #f.prio) or {}
	local maxW = list[1] and list[1].w or 1
	for i, row in ipairs(f.prio) do
		local e = list[i]
		if e then
			row.name:SetText(ga.StatName(e.stat))
			local cap = ctx.capByStat and ctx.capByStat[e.stat]
			if cap and cap.cap and cap.cap > 0 then
				local frac = (cap.have or 0) / cap.cap
				row.bar:SetValue(frac, frac >= 0.995 and C.good or C.warn)
			else
				row.bar:SetValue(maxW > 0 and e.w / maxW or 0, C.accent)
			end
			row.val:SetText((cap and cap.displayCap) and (ga.Fmt(cap.displayHave or 0, 1) .. "/" .. ga.Fmt(cap.displayCap, 1) .. (cap.unitText or "")) or "")
			row.name:Show() row.bar:Show() row.val:Show()
		else
			row.name:Hide() row.bar:Hide() row.val:Hide()
		end
	end

	-- mejoras
	local shown = 0
	for i, b in ipairs(f.ups) do
		local r = ups[i]
		b.res = r
		if r then
			shown = shown + 1
			b:SetItem(r.data.link, r.data.icon, r.data.quality)
			b.pct:SetText(r.pct and ("+" .. comma(r.pct) .. " %") or L.NEW)
			b:Show() b.pct:Show()
		else
			b:Hide() b.pct:Hide()
		end
	end
	f.upsEmpty:SetShown(shown == 0)

	-- consejos
	local tips = grade and grade.tips or {}
	for i, t in ipairs(f.tips) do
		local s = tips[i]
		if i == 1 and not s then s = TS.L.GEAR_NO_TIPS end
		t:SetText(s and ((tips[i] and (hex(C.accent) .. "·|r ") or "") .. s) or "")
	end
end

if TS.Shell then
	local L = TS.L
	TS.Shell:Register({ key = "GEAR", group = "PERSONAJE", order = 10, icon = "Interface\\Icons\\INV_Chest_Plate06",
		label = L.SH_GEAR, tip = L.SH_GEAR_TIP, desc = L.SH_GEAR_DESC, keywords = "gearadvisor equipo nota mejoras plan gear grade upgrades",
		available = function() return GA() ~= nil end, build = P.Build, refresh = P.Refresh,
		redirect = { "GearAdvisorFrame" },
		popout = function() local ui = GA().UI ui:Create() ui.frame:Show() ui:SelectTab("GEAR") end,
		badge = function() local n = TS.Shell.UpgradeCount() return (n and n > 0) and ("+" .. n) or nil end })
end

-- Se refresca sola mientras está a la vista (equipo, bolsas, especialización)
local pending
local function soon()
	if pending or not (P.frame and P.frame:IsVisible()) then return end
	pending = true
	TS.API.After(0.3, function() pending = nil P.Refresh() end)
end
TS.Events:Register("PLAYER_EQUIPMENT_CHANGED", soon, "CORE")
TS:Listen("BAGS_CHANGED", soon, "CORE")
TS:Listen("INVENTORY_CHANGED", soon, "CORE")
