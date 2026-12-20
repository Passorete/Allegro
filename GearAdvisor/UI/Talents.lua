-- GearAdvisor - UI/Talents.lua
-- Talentos recomendados, a pantalla completa:
--   arriba, el SIGUIENTE PUNTO (qué talento, en qué árbol y por qué);
--   debajo, tus tres árboles en columnas: puntos que llevas frente al reparto del plan y la lista
--   de talentos del plan de cada árbol con su estado (hecho, siguiente, disponible, más adelante).
-- Botones para cambiar entre el plan de subida/mazmorras y el de banda y para mandarlo al chat.
-- Aprender pone el punto recomendado (con confirmación); la hoja de ruta, nivel a nivel, sale al
-- pasar el ratón por el siguiente punto y resumida abajo.
local _, TS = ...; local ns = TS.GA
local Tal = ns.Talents

local TUI = {}
ns.TalentsUI = TUI

local WIN_W, WIN_H = 900, 592
local COL_ROWS, ROW_H = 18, 16
local QUI, C
-- frame: el contenido (siguiente punto, árboles, pie). Se dibuja en la página Talentos de la ventana
-- única o dentro de su ventana suelta (window), según dónde se abra.
local frame, window

local STATE_COLOR = {
	done = "|cff57e06a", next = "|cffE9B520", ready = "|cffd0d0d0", locked = "|cff7a8290", missing = "|cffff6650",
}
local READY = "|TInterface\\RaidFrame\\ReadyCheck-Ready:12:12|t"
local WAIT = "|TInterface\\RaidFrame\\ReadyCheck-Waiting:12:12|t"
local STATE_MARK = { done = READY, next = "|cffE9B520>|r", ready = "·", locked = "·", missing = WAIT }

local function Card(parent, accent)
	return TS.Theme.Card(parent, accent and {} or { accent = false })
end

local function Build()
	if frame then return true end
	QUI = TS.QR and TS.QR.UI
	if not QUI then return false end
	C = QUI.C
	local L = ns.L
	frame = CreateFrame("Frame", nil, UIParent)
	frame:SetSize(WIN_W - 28, WIN_H - 75)
	local top = 0

	-- Cabecera: especialización y plan, con botones
	frame.head = QUI.Font(frame, 14, C.text)
	frame.head:SetPoint("TOPLEFT", 2, top)
	frame.head:SetPoint("RIGHT", -360, 0)
	frame.head:SetWordWrap(false)
	frame.sub = QUI.Font(frame, 11, C.muted)
	frame.sub:SetPoint("TOPLEFT", frame.head, "BOTTOMLEFT", 0, -4)
	frame.sub:SetPoint("RIGHT", -360, 0)
	frame.sub:SetWordWrap(true)
	frame.sub:SetMaxLines(2)
	frame.chat = QUI.Button(frame, L.TAL_BTN_CHAT, 110, function() Tal:Report() end)
	frame.chat:SetPoint("TOPRIGHT", 0, top + 2)
	frame.raid = QUI.Button(frame, L.TAL_BTN_RAID, 110, function()
		ns.db.talentPlan = "RAID"
		ns.Print(L.TAL_SET_RAID)
		TUI:Refresh()
	end)
	frame.raid:SetPoint("RIGHT", frame.chat, "LEFT", -8, 0)
	frame.lvl = QUI.Button(frame, L.TAL_BTN_LEVELING, 116, function()
		ns.db.talentPlan = "AUTO"
		ns.Print(L.TAL_SET_AUTO)
		TUI:Refresh()
	end)
	frame.lvl:SetPoint("RIGHT", frame.raid, "LEFT", -6, 0)

	-- Siguiente punto
	local nx = Card(frame, true)
	nx:SetPoint("TOPLEFT", 0, top - 46)
	nx:SetPoint("RIGHT", 0, 0)
	nx:SetHeight(80)
	nx.accent = QUI.Solid(nx, "ARTWORK", C.accent)
	nx.accent:SetPoint("TOPLEFT", 1, -1)
	nx.accent:SetPoint("BOTTOMLEFT", 1, 1)
	nx.accent:SetWidth(3)
	nx.label = QUI.Font(nx, 10, C.muted)
	nx.icon = TS.Theme.Icon(nx, 50)
	nx.icon:SetPoint("LEFT", 14, 0)
	nx.icon:EnableMouse(false)
	nx.label:SetPoint("TOPLEFT", nx.icon, "TOPRIGHT", 14, 0)
	nx.label:SetText(L.TAL_NEXT_LABEL)
	nx.title = QUI.Font(nx, 18, C.accent)
	nx.title:SetPoint("TOPLEFT", nx.label, "BOTTOMLEFT", 0, -4)
	nx.title:SetPoint("RIGHT", -200, 0)
	nx.title:SetWordWrap(false)
	nx.why = QUI.Font(nx, 11, C.text)
	nx.why:SetPoint("TOPLEFT", nx.title, "BOTTOMLEFT", 0, -3)
	nx.why:SetPoint("RIGHT", -214, 0)
	nx.why:SetWordWrap(true)
	nx.why:SetMaxLines(2)
	nx.free = QUI.Font(nx, 26, C.text, nil)
	nx.free:SetPoint("TOPRIGHT", -18, -12)
	nx.free:SetJustifyH("RIGHT")
	nx.freeLabel = QUI.Font(nx, 10, C.muted)
	nx.freeLabel:SetPoint("TOPRIGHT", nx.free, "BOTTOMRIGHT", 0, -2)
	nx.freeLabel:SetJustifyH("RIGHT")
	-- Aprender el punto recomendado
	nx.learn = QUI.Button(nx, L.TAL_LEARN, 96, function() TUI:AskLearn() end)
	nx.learn:SetPoint("RIGHT", -110, 0)
	nx.learn:HookScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:SetText(L.TAL_LEARN, 1, 0.82, 0)
		GameTooltip:AddLine(L.TAL_LEARN_TIP, 1, 1, 1, true)
		GameTooltip:Show()
	end)
	nx.learn:HookScript("OnLeave", function() GameTooltip:Hide() end)
	nx.learn:Hide()
	-- Hoja de ruta al pasar el ratón
	nx:EnableMouse(true)
	nx:SetScript("OnEnter", function(self)
		local lines, total = Tal:RoadmapLines(16)
		local t = TUI.nextTalent
		if #lines == 0 and not t then return end
		GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
		if t then
			GameTooltip:SetText(t.name, 1, 1, 1)
			GameTooltip:AddLine(string.format(L.TAL_TT_RANK, t.rank, t.maxRank), 0.8, 0.8, 0.8)
			-- (definida más abajo: se llama por la tabla, ya cargada cuando pasa el ratón)
			TUI.AddRankText(t)
			GameTooltip:AddLine(" ")
			GameTooltip:AddLine(L.TAL_ROADMAP_TIP, 1, 0.82, 0)
		else
			GameTooltip:SetText(L.TAL_ROADMAP_TIP, 1, 0.82, 0)
		end
		for _, l in ipairs(lines) do
			local icon = l.icon and ("|T" .. l.icon .. ":14:14:0:0:64:64:5:59:5:59|t ") or ""
			GameTooltip:AddDoubleLine(icon .. l.text, l.why or "", l.now and 1 or 0.9, l.now and 0.82 or 0.9, l.now and 0 or 0.9, 0.6, 0.6, 0.65)
		end
		if total > 0 and #lines >= 16 then GameTooltip:AddLine(string.format(L.TAL_ROADMAP_MORE, total), 0.6, 0.6, 0.65) end
		GameTooltip:Show()
	end)
	nx:SetScript("OnLeave", function() GameTooltip:Hide() end)
	frame.nextCard = nx

	-- Tres árboles
	frame.cols = {}
	local colW = math.floor((WIN_W - 28 - 24) / 3)
	for i = 1, 3 do
		local col = Card(frame)
		col:SetPoint("TOPLEFT", (i - 1) * (colW + 12), top - 132)
		col:SetSize(colW, 46 + COL_ROWS * ROW_H + 8)
		col.name = QUI.Font(col, 14, C.text)
		col.name:SetPoint("TOPLEFT", 12, -10)
		col.name:SetPoint("RIGHT", -70, 0)
		col.name:SetWordWrap(false)
		col.points = QUI.Font(col, 14, C.text)
		col.points:SetPoint("TOPRIGHT", -12, -10)
		col.points:SetJustifyH("RIGHT")
		col.bar = TS.Theme.Bar(col, 6)
		col.bar:SetPoint("TOPLEFT", 12, -32)
		col.bar:SetWidthFixed(colW - 24)
		col.rows = {}
		for r = 1, COL_ROWS do
			local fs = QUI.Font(col, 12, C.text)
			fs:SetPoint("TOPLEFT", 12, -44 - (r - 1) * ROW_H)
			fs:SetPoint("RIGHT", -10, 0)
			fs:SetWordWrap(false)
			col.rows[r] = fs
		end
		frame.cols[i] = col
	end
	-- Lista ancha para Mists (filas) y Retail (héroe), en lugar de las columnas
	frame.wide = Card(frame)
	frame.wide:SetPoint("TOPLEFT", 0, top - 132)
	frame.wide:SetPoint("RIGHT", 0, 0)
	frame.wide:SetHeight(46 + COL_ROWS * ROW_H + 8)
	frame.wide.rows = {}
	for r = 1, 12 do
		local fs = QUI.Font(frame.wide, 13, C.text)
		fs:SetPoint("TOPLEFT", 16, -14 - (r - 1) * 26)
		fs:SetPoint("RIGHT", -16, 0)
		fs:SetWordWrap(false)
		frame.wide.rows[r] = fs
	end

	-- (1.1.0) Fuente y fecha del plan, bajo los árboles
	frame.src = QUI.Font(frame, 10, C.muted)
	frame.src:SetPoint("TOPLEFT", frame.cols[1], "BOTTOMLEFT", 2, -6)
	frame.src:SetPoint("RIGHT", -2, 0)
	frame.src:SetWordWrap(false)

	frame.foot = QUI.Font(frame, 11, C.muted)
	frame.foot:SetPoint("BOTTOMLEFT", 2, 0)
	frame.foot:SetPoint("RIGHT", -2, 0)
	frame.foot:SetWordWrap(true)
	frame:Hide()
	frame:SetScript("OnSizeChanged", function()
		TUI.Layout()
		TUI:Refresh()
	end)
	TUI.content = frame
	return true
end

-- Columnas a lo ancho del sitio donde se dibuja (ventana suelta: 872; ventana única: 946)
function TUI.Layout()
	local w = frame:GetWidth() or (WIN_W - 28)
	if w < 300 then w = WIN_W - 28 end
	local colW = math.floor((w - 24) / 3)
	for i, col in ipairs(frame.cols) do
		col:ClearAllPoints()
		col:SetPoint("TOPLEFT", (i - 1) * (colW + 12), -132)
		col:SetWidth(colW)
		col.bar:SetWidthFixed(colW - 24)
	end
end

-- Pone el contenido dentro de parent (la página de la ventana única) o en su ventana suelta
function TUI:Attach(parent)
	if not Build() then return nil end
	frame:SetParent(parent)
	frame:ClearAllPoints()
	if parent == window then
		frame:SetPoint("TOPLEFT", window, "TOPLEFT", 14, window.top - 10)
		frame:SetPoint("BOTTOMRIGHT", window, "BOTTOMRIGHT", -14, 12)
	else
		frame:SetAllPoints(parent)
	end
	frame:SetFrameLevel((parent:GetFrameLevel() or 1) + 2)
	TUI.Layout()
	frame:Show()
	return frame
end

local function Window()
	if window then return window end
	if not Build() then return nil end
	window = QUI.Window("AllegroTalents", ns.L.TAL_TITLE, WIN_W, WIN_H)
	window.content = frame
	window:Hide()
	return window
end

-- Confirmación antes de aprender (los talentos solo se cambian pagando en el entrenador)
if StaticPopupDialogs then
	StaticPopupDialogs["ALLEGRO_GA_LEARN_TALENT"] = {
		text = "%s", button1 = YES or "Sí", button2 = NO or "No", timeout = 0, whileDead = false, hideOnEscape = true,
		OnAccept = function(_, data) TUI:Learn(data) end,
	}
end

function TUI:AskLearn()
	local t = self.learnTarget
	if not t then return end
	local L = ns.L
	local d = StaticPopupDialogs and StaticPopupDialogs["ALLEGRO_GA_LEARN_TALENT"] -- 2.0.0: botones en el idioma de Allegro
	if d then d.button1, d.button2 = TS.T("Sí"), "No" end
	if StaticPopup_Show then
		StaticPopup_Show("ALLEGRO_GA_LEARN_TALENT", string.format(L.TAL_LEARN_CONFIRM, t.name, t.rank + 1, self.learnGoal or t.maxRank), nil, t)
	else
		self:Learn(t)
	end
end

function TUI:Learn(t)
	local L = ns.L
	local goal = self.learnGoal or t.maxRank
	local ok, why = Tal:Learn(t)
	if ok then
		ns.Print(string.format(L.TAL_LEARN_DONE, t.name, t.rank + 1, goal))
	elseif why == "combat" then
		ns.Print(L.TAL_LEARN_COMBAT)
	else
		ns.Print(string.format(L.TAL_LEARN_FAIL, t.name))
	end
	if ns.API and ns.API.After then ns.API.After(0.5, function() TUI:Refresh() end) else self:Refresh() end
end

local function setNext(title, why, free, icon)
	local nx = frame.nextCard
	nx.icon:SetIcon(icon or "Interface\\Icons\\Ability_Marksmanship")
	nx.icon:SetGlow(icon ~= nil and (free or 0) > 0)
	nx.title:SetText(title or "")
	nx.why:SetText(why or "")
	if free and free > 0 then
		nx.free:SetText("|cffE9B520" .. free .. "|r")
		nx.freeLabel:SetText(ns.L.TAL_FREE_LABEL)
	else
		nx.free:SetText("")
		nx.freeLabel:SetText("")
	end
end

local function showColumns(on)
	for _, col in ipairs(frame.cols) do col:SetShown(on) end
	frame.wide:SetShown(not on)
	for _, fs in ipairs(frame.wide.rows) do fs:SetText("") end
end

local function planButtons(p, key)
	local hasRaid = p and p.plans.RAID ~= nil
	frame.raid:SetShown(hasRaid)
	frame.lvl:SetShown(hasRaid)
	if hasRaid and frame.raid.SetAlpha then
		frame.raid:SetAlpha(key == "RAID" and 1 or 0.6)
		frame.lvl:SetAlpha(key == "RAID" and 0.6 or 1)
	end
end

---------------------------------------------------------------------------
-- Árbol visual: iconos en su fila y columna, como la ventana de talentos del juego.
--   borde dorado = rango máximo; verde = empezado; brillo = siguiente punto recomendado;
--   esquina = rango actual / objetivo del plan (en dorado si está en el plan); gris = fuera del plan.
---------------------------------------------------------------------------
local GRID_TOP = 44

-- Descripción del juego para el rango que tienes y para el siguiente (no la del talento completo)
local function addRankText(t)
	local L = ns.L
	local d = Tal:Describe(t)
	if d.now then
		GameTooltip:AddLine(string.format(L.TAL_TT_NOW, t.rank, t.maxRank), 1, 0.82, 0)
		GameTooltip:AddLine(d.now, 1, 1, 1, true)
	end
	if d.next then
		GameTooltip:AddLine(string.format(L.TAL_TT_NEXT, t.rank + 1, t.maxRank), 0.34, 0.88, 0.42)
		GameTooltip:AddLine(d.next, 0.85, 0.85, 0.85, true)
	end
	if d.generic then GameTooltip:AddLine(L.TAL_TT_GENERIC, 0.5, 0.5, 0.55, true) end
	if not d.now and not d.next then GameTooltip:AddLine(L.TAL_TT_NODESC, 0.5, 0.5, 0.55, true) end
end
TUI.AddRankText = addRankText

local function gridTip(self)
	local t = self.talent
	if not t then return end
	local L = ns.L
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	GameTooltip:SetText(t.name, 1, 1, 1)
	GameTooltip:AddLine(string.format(L.TAL_TT_RANK, t.rank, t.maxRank), 0.8, 0.8, 0.8)
	addRankText(t)
	GameTooltip:AddLine(" ")
	local row = self.row
	if row then
		local want = math.min(row.e[2], t.maxRank)
		GameTooltip:AddLine(string.format(L.TAL_TT_PLAN, want) .. "  ·  " .. (L["TAL_STATE_" .. row.state:upper()] or row.state), 0.6, 0.8, 1)
		if row.e[5] then GameTooltip:AddLine(string.format(L.TAL_TT_WHY, row.e[5]), 0.7, 0.7, 0.75, true) end
	else
		GameTooltip:AddLine(L.TAL_TT_NOPLAN, 0.6, 0.6, 0.65, true)
	end
	GameTooltip:Show()
end

local function drawGrid(col, tab, tree, byTalent, nextTalent)
	local T = TS.Theme
	col.grid = col.grid or {}
	for _, ic in ipairs(col.grid) do ic:Hide() end
	local list = tree[tab] and tree[tab].talents or {}
	local maxTier, maxCol = 1, 4
	for _, t in ipairs(list) do
		maxTier = math.max(maxTier, t.tier or 1)
		maxCol = math.max(maxCol, t.column or 1)
	end
	local availH = col:GetHeight() - GRID_TOP - 6
	local availW = col:GetWidth() - 16
	local cell = math.floor(math.min(availH / maxTier, availW / maxCol))
	local size = math.max(16, math.min(38, cell - 6))
	local x0 = math.floor((col:GetWidth() - (maxCol * cell - (cell - size))) / 2)
	for i, t in ipairs(list) do
		local ic = col.grid[i]
		if not ic then
			ic = T.Icon(col, size)
			ic:SetScript("OnEnter", gridTip)
			ic:SetScript("OnLeave", function() GameTooltip:Hide() end)
			col.grid[i] = ic
		end
		ic:SetSize(size, size)
		ic:ClearAllPoints()
		ic:SetPoint("TOPLEFT", x0 + ((t.column or 1) - 1) * cell, -GRID_TOP - ((t.tier or 1) - 1) * cell)
		ic:SetIcon(t.icon)
		ic.talent = t
		local row = byTalent[t]
		ic.row = row
		local want = row and math.min(row.e[2], t.maxRank) or nil
		if t.rank >= t.maxRank and t.rank > 0 then
			ic:SetBorder(T.C.accent)
		elseif t.rank > 0 then
			ic:SetBorder(T.C.good)
		elseif row then
			ic:SetBorder(T.C.borderHi)
		else
			ic:SetBorder(T.C.border)
		end
		ic:SetDim(t.rank == 0 and not row)
		local rankText = want and (t.rank .. "/" .. want) or (t.rank > 0 and (t.rank .. "/" .. t.maxRank) or "")
		ic.corner:SetText(rankText)
		ic.corner:SetTextColor(unpack((want and t.rank < want) and T.C.accent2 or T.C.text))
		ic:SetGlow(t == nextTalent)
		ic:Show()
	end
	return #list
end

function TUI:Refresh()
	if not (frame and frame:IsVisible()) then return end
	local L = ns.L
	local p, spec, key = Tal:Plan()
	planButtons(p, key)
	frame.foot:SetText(L.TAL_WINDOW_HINT)
	frame.src:SetText(p and Tal.SourceLine(p) or "")
	frame.nextCard.learn:Hide()
	TUI.learnTarget, TUI.nextTalent = nil, nil
	if not p then
		frame.head:SetText(L.TAL_TITLE)
		frame.sub:SetText(L.TAL_NO_PLAN)
		setNext("-", "")
		showColumns(false)
		return
	end
	local plan = p.plans[key]
	frame.head:SetText(ns.SpecDisplayName(spec) .. "  |cff7a8290·|r  " .. plan.title)
	frame.sub:SetText(plan.note or "")

	if plan.hero then
		showColumns(false)
		local text, active, ok = Tal:HeroText(plan)
		local lvl = ns.PlayerLevel()
		if lvl < Tal.HERO_LEVEL then
			setNext(string.format(L.TAL_HERO_LATER, Tal.HERO_LEVEL), text)
		else
			setNext(text, active and string.format(L.TAL_HERO_YOURS, active) or "")
		end
		local rows = frame.wide.rows
		rows[1]:SetText((ok and STATE_COLOR.done or STATE_COLOR.next) .. L.TAL_HERO .. ": " .. text .. "|r")
		rows[2]:SetText("|cffd0d0d0" .. (active and string.format(L.TAL_HERO_YOURS, active) or "-") .. "|r")
		rows[3]:SetText("|cff7a8290" .. L.TAL_RETAIL_NOTE .. "|r")
		return
	end

	if plan.tiers then
		showColumns(false)
		local ev = Tal:EvaluateTiers(plan, Tal:ReadTiers())
		local STATE = { done = "done", next = "next", other = "next", locked = "locked", missing = "missing" }
		local r = ev.nextRow
		if r then
			setNext(string.format(L.TAL_TIER_ROW, r.tier, r.level) .. ": " .. ((r.talent and r.talent.name) or r.want[1]),
				(r.want[3] or "") .. (r.chosen and (" · " .. string.format(L.TAL_TIER_HAVE, r.chosen.name)) or ""))
		else
			setNext(L.TAL_ALL_GOOD, "")
		end
		for i, row in ipairs(ev.rows) do
			local st = STATE[row.state] or "ready"
			local name = (row.talent and row.talent.name) or (row.want and row.want[1]) or "-"
			local extra = (row.state == "other" and row.chosen) and (" · " .. string.format(L.TAL_TIER_HAVE, row.chosen.name)) or ""
			frame.wide.rows[i]:SetText(STATE_COLOR[st] .. STATE_MARK[st] .. " " .. string.format(L.TAL_TIER_ROW, row.tier, row.level)
				.. ": " .. name .. "|r   |cff7a8290" .. (row.want and row.want[3] or "") .. extra .. "|r")
		end
		return
	end

	-- Clásico (Forever, Classic Era, TBC, WotLK, Cata): reparto en tres árboles
	showColumns(true)
	local tree = Tal:Read()
	local readable = Tal.Readable(tree)
	Tal.owner = p
	local ev = Tal:Evaluate(plan, tree)
	local free = Tal:Unspent(tree)
	TUI.learnTarget, TUI.learnGoal = nil, nil
	if readable and free > 0 then
		if ev.nextRow then
			TUI.learnTarget, TUI.learnGoal = ev.nextRow.talent, math.min(ev.nextRow.e[2], ev.nextRow.talent.maxRank)
		elseif ev.fallback then
			TUI.learnTarget, TUI.learnGoal = ev.fallback, ev.fallback.maxRank
		end
	end
	frame.nextCard.learn:SetShown(TUI.learnTarget ~= nil)
	TUI.nextTalent = readable and ((ev.nextRow and ev.nextRow.talent) or ev.fallback) or nil
	if not readable then
		setNext(L.TAL_CANT_READ, L.TAL_UNREADABLE_SHORT)
	elseif ev.nextRow then
		local e, t = ev.nextRow.e, ev.nextRow.talent
		local d = Tal:Describe(t)
		local gain = d.next and string.format(L.TAL_WITH_POINT, Tal.FirstSentence(d.next, 150)) or e[5]
		setNext(t.name .. string.format("  %d/%d", t.rank + 1, math.min(e[2], t.maxRank)),
			Tal.TreeName(p, ev.nextRow.tab, tree) .. (gain and (" · " .. gain) or ""), free, t.icon)
	elseif ev.fallback then
		local nk = ev.nextKey
		local nkName = nk and ((nk.talent and nk.talent.name) or nk.e[3])
		local d = Tal:Describe(ev.fallback)
		local gain = d.next and (" · " .. string.format(L.TAL_WITH_POINT, Tal.FirstSentence(d.next, 110))) or ""
		setNext(ev.fallback.name .. string.format("  %d/%d", ev.fallback.rank + 1, ev.fallback.maxRank),
			Tal.TreeName(p, ev.fallbackTab or 1, tree) .. " · " .. (nkName and string.format(L.TAL_FILL_FOR, nkName) or L.TAL_FILL) .. gain,
			free, ev.fallback.icon)
	elseif free > 0 then
		setNext(string.format(L.TAL_FREE_NOPLAN, free), "", free)
	else
		setNext(L.TAL_ALL_GOOD, L.TAL_ALL_GOOD_SUB)
	end

	-- Un mismo talento puede estar dos veces en el plan: se muestra la copia que cuenta ahora
	local SCORE = { next = 4, ready = 3, done = 2, locked = 1, missing = 0 }
	local pick = {}
	for idx, row in ipairs(ev.rows) do
		local k = row.e[3]
		if not pick[k] or SCORE[row.state] > SCORE[ev.rows[pick[k]].state] then pick[k] = idx end
	end
	local used = { 0, 0, 0 }
	for _, col in ipairs(frame.cols) do
		for _, fs in ipairs(col.rows) do fs:SetText("") end
		for _, ic in ipairs(col.grid or {}) do ic:Hide() end
	end
	-- Árbol con iconos si se puede leer; si no, la lista del plan en texto
	if readable then
		local byTalent = {}
		for idx, row in ipairs(ev.rows) do
			if row.talent and pick[row.e[3]] == idx then byTalent[row.talent] = row end
		end
		local nextTalent = (ev.nextRow and ev.nextRow.talent) or ev.fallback
		for tab, col in ipairs(frame.cols) do
			used[tab] = drawGrid(col, tab, tree, byTalent, free > 0 and nextTalent or nil)
		end
	end
	for idx, row in ipairs(ev.rows) do
		if readable then break end
		local tab = row.tab or row.e[1]
		local col = frame.cols[tab]
		if col and pick[row.e[3]] == idx and used[tab] < COL_ROWS then
			used[tab] = used[tab] + 1
			local e, t = row.e, row.talent
			local name = t and t.name or (e[4] and e[4][1]) or e[3]
			local rank = t and string.format(" %d/%d", t.rank, math.min(e[2], t.maxRank)) or (" 0/" .. e[2])
			local state = readable and row.state or "locked"
			local tail = ""
			if state == "missing" then tail = "  |cff7a8290" .. L.TAL_STATE_MISSING .. "|r"
			elseif state == "next" then tail = "  |cffE9B520" .. L.TAL_STATE_NEXT .. "|r" end
			col.rows[used[tab]]:SetText(STATE_MARK[state] .. " " .. STATE_COLOR[state] .. name .. rank .. "|r" .. tail)
		end
	end
	-- Cabecera de cada árbol: puntos frente al reparto del plan
	local split = plan.split
	for tab, col in ipairs(frame.cols) do
		local have = tree[tab] and tree[tab].spent or 0
		local want = split and split[tab] or nil
		col.name:SetText(Tal.TreeName(p, tab, tree))
		if want then
			local done = have >= want and want > 0
			col.points:SetText((done and "|cff57e06a" or (ev.target == tab and "|cffE9B520" or "|cffd0d0d0")) .. have .. " / " .. want .. "|r")
			col.bar:SetValue(want > 0 and have / want or 0, done and { 0.34, 0.88, 0.42 } or nil)
		else
			col.points:SetText(have > 0 and tostring(have) or "|cff7a82900|r")
			col.bar:SetValue(have / 51)
		end
		if used[tab] == 0 then col.rows[1]:SetText("|cff7a8290" .. L.TAL_COL_EMPTY .. "|r") end
	end
	local foot = L.TAL_WINDOW_HINT
	if readable and #ev.missing > 0 then
		foot = "|cffff6650" .. string.format(L.TAL_MISSING, table.concat(ev.missing, ", ")) .. "|r"
	elseif readable then
		local lines = Tal:RoadmapLines(5)
		if #lines > 0 then
			local parts = {}
			for _, l in ipairs(lines) do parts[#parts + 1] = l.text end
			foot = string.format(L.TAL_ROADMAP_FOOT, table.concat(parts, "  ·  ")) .. "  |cff7a8290(" .. L.TAL_ROADMAP_TIP .. ": ↑)|r"
		end
	end
	frame.foot:SetText(foot)
end

-- Abre los talentos: en la ventana única si está encendida; si no, en su ventana suelta
function TUI:Open()
	if TS.Shell and TS.Shell:Route("TALENTS") then return true end
	return self:OpenWindow()
end

function TUI:OpenWindow()
	if not Window() then return false end
	self:Attach(window)
	window:Show()
	self:Refresh()
	return true
end

function TUI:Toggle()
	if TS.Shell and TS.Shell:Route("TALENTS", true) then return true end
	if window and window:IsShown() then window:Hide() return true end
	return self:OpenWindow()
end

-- Página Talentos de la ventana única: un marco vacío donde se pone el contenido al abrirla
function TUI:BuildPage(parent)
	return CreateFrame("Frame", nil, parent)
end

function TUI:ShowPage(holder)
	if self:Attach(holder) then self:Refresh() end
end

for _, ev in ipairs({ "CHARACTER_POINTS_CHANGED", "PLAYER_LEVEL_UP", "PLAYER_TALENT_UPDATE", "TRAIT_CONFIG_UPDATED" }) do
	ns:RegisterEvent(ev, function() TUI:Refresh() end)
end
TS:Listen("SUITE_TALENTS", function() TUI:Refresh() end, "GA")
