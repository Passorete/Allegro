-- GearAdvisor - UI/Talents.lua
-- Talentos recomendados, a pantalla completa:
--   arriba, el SIGUIENTE PUNTO (qué talento, en qué árbol y por qué);
--   debajo, tus tres árboles en columnas: puntos que llevas frente al reparto del plan y la lista
--   de talentos del plan de cada árbol con su estado (hecho, siguiente, disponible, más adelante).
-- Botones para cambiar entre el plan de subida/mazmorras y el de banda y para mandarlo al chat.
local _, TS = ...; local ns = TS.GA
local Tal = ns.Talents

local TUI = {}
ns.TalentsUI = TUI

local WIN_W, WIN_H = 900, 592 -- en la ventana única se ve sin la barra de título: 900 x 539
local COL_ROWS, ROW_H = 18, 16
local QUI, C, frame

local STATE_COLOR = {
	done = "|cff57e06a", next = "|cffE9B520", ready = "|cffd0d0d0", locked = "|cff7a8290", missing = "|cffff6650",
}
local READY = "|TInterface\\RaidFrame\\ReadyCheck-Ready:12:12|t"
local WAIT = "|TInterface\\RaidFrame\\ReadyCheck-Waiting:12:12|t"
local STATE_MARK = { done = READY, next = "|cffE9B520>|r", ready = "·", locked = "·", missing = WAIT }

local function Card(parent)
	local c = CreateFrame("Frame", nil, parent, "BackdropTemplate")
	QUI.Backdrop(c, C.panel, C.border)
	return c
end

local function Bar(parent)
	local b = CreateFrame("Frame", nil, parent)
	b:SetHeight(6)
	b.bg = QUI.Solid(b, "BACKGROUND", C.off)
	b.bg:SetAllPoints()
	b.fill = QUI.Solid(b, "ARTWORK", C.accent)
	b.fill:SetPoint("TOPLEFT")
	b.fill:SetPoint("BOTTOMLEFT")
	function b:SetValue(v, color)
		v = math.max(0, math.min(1, v or 0))
		local w = (self:GetWidth() or 0) * v
		self.fill:SetWidth(math.max(0.01, w))
		self.fill:SetShown(v > 0)
		local c2 = color or C.accent
		self.fill:SetColorTexture(c2[1], c2[2], c2[3], 1)
	end
	return b
end

local function Build()
	QUI = TS.QR and TS.QR.UI
	if not QUI then return false end
	C = QUI.C
	local L = ns.L
	frame = QUI.Window("TempoSuiteTalents", L.TAL_TITLE, WIN_W, WIN_H)
	local top = frame.top - 10

	-- Cabecera: especialización y plan, con botones
	frame.head = QUI.Font(frame, 14, C.text)
	frame.head:SetPoint("TOPLEFT", 16, top)
	frame.head:SetPoint("RIGHT", -360, 0)
	frame.head:SetWordWrap(false)
	frame.sub = QUI.Font(frame, 11, C.muted)
	frame.sub:SetPoint("TOPLEFT", frame.head, "BOTTOMLEFT", 0, -4)
	frame.sub:SetPoint("RIGHT", -360, 0)
	frame.sub:SetWordWrap(true)
	frame.sub:SetMaxLines(2)
	frame.chat = QUI.Button(frame, L.TAL_BTN_CHAT, 110, function() Tal:Report() end)
	frame.chat:SetPoint("TOPRIGHT", -16, top + 2)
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
	local nx = Card(frame)
	nx:SetPoint("TOPLEFT", 14, top - 46)
	nx:SetPoint("RIGHT", -14, 0)
	nx:SetHeight(74)
	nx.accent = QUI.Solid(nx, "ARTWORK", C.accent)
	nx.accent:SetPoint("TOPLEFT", 1, -1)
	nx.accent:SetPoint("BOTTOMLEFT", 1, 1)
	nx.accent:SetWidth(3)
	nx.label = QUI.Font(nx, 10, C.muted)
	nx.label:SetPoint("TOPLEFT", 16, -10)
	nx.label:SetText(L.TAL_NEXT_LABEL)
	nx.title = QUI.Font(nx, 18, C.accent)
	nx.title:SetPoint("TOPLEFT", nx.label, "BOTTOMLEFT", 0, -4)
	nx.title:SetPoint("RIGHT", -200, 0)
	nx.title:SetWordWrap(false)
	nx.why = QUI.Font(nx, 11, C.text)
	nx.why:SetPoint("TOPLEFT", nx.title, "BOTTOMLEFT", 0, -4)
	nx.why:SetPoint("RIGHT", -200, 0)
	nx.why:SetWordWrap(false)
	nx.free = QUI.Font(nx, 26, C.text, nil)
	nx.free:SetPoint("TOPRIGHT", -18, -12)
	nx.free:SetJustifyH("RIGHT")
	nx.freeLabel = QUI.Font(nx, 10, C.muted)
	nx.freeLabel:SetPoint("TOPRIGHT", nx.free, "BOTTOMRIGHT", 0, -2)
	nx.freeLabel:SetJustifyH("RIGHT")
	frame.nextCard = nx

	-- Tres árboles
	frame.cols = {}
	local colW = math.floor((WIN_W - 28 - 24) / 3)
	for i = 1, 3 do
		local col = Card(frame)
		col:SetPoint("TOPLEFT", 14 + (i - 1) * (colW + 12), top - 132)
		col:SetSize(colW, 46 + COL_ROWS * ROW_H + 8)
		col.name = QUI.Font(col, 14, C.text)
		col.name:SetPoint("TOPLEFT", 12, -10)
		col.name:SetPoint("RIGHT", -70, 0)
		col.name:SetWordWrap(false)
		col.points = QUI.Font(col, 14, C.text)
		col.points:SetPoint("TOPRIGHT", -12, -10)
		col.points:SetJustifyH("RIGHT")
		col.bar = Bar(col)
		col.bar:SetPoint("TOPLEFT", 12, -32)
		col.bar:SetWidth(colW - 24)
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
	frame.wide:SetPoint("TOPLEFT", 14, top - 132)
	frame.wide:SetPoint("RIGHT", -14, 0)
	frame.wide:SetHeight(46 + COL_ROWS * ROW_H + 8)
	frame.wide.rows = {}
	for r = 1, 12 do
		local fs = QUI.Font(frame.wide, 13, C.text)
		fs:SetPoint("TOPLEFT", 16, -14 - (r - 1) * 26)
		fs:SetPoint("RIGHT", -16, 0)
		fs:SetWordWrap(false)
		frame.wide.rows[r] = fs
	end

	frame.foot = QUI.Font(frame, 11, C.muted)
	frame.foot:SetPoint("BOTTOMLEFT", 16, 12)
	frame.foot:SetPoint("RIGHT", -16, 0)
	frame.foot:SetWordWrap(true)
	frame:Hide()
	return true
end

local function setNext(title, why, free)
	local nx = frame.nextCard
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

function TUI:Refresh()
	if not (frame and frame:IsShown()) then return end
	local L = ns.L
	local p, spec, key = Tal:Plan()
	planButtons(p, key)
	frame.foot:SetText(L.TAL_WINDOW_HINT)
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
	if not readable then
		setNext(L.TAL_CANT_READ, L.TAL_UNREADABLE_SHORT)
	elseif ev.nextRow then
		local e, t = ev.nextRow.e, ev.nextRow.talent
		setNext(t.name .. string.format("  %d/%d", t.rank + 1, math.min(e[2], t.maxRank)),
			Tal.TreeName(p, ev.nextRow.tab, tree) .. (e[5] and (" · " .. e[5]) or ""), free)
	elseif ev.fallback then
		local nk = ev.nextKey
		local nkName = nk and ((nk.talent and nk.talent.name) or nk.e[3])
		setNext(ev.fallback.name .. string.format("  %d/%d", ev.fallback.rank + 1, ev.fallback.maxRank),
			Tal.TreeName(p, ev.fallbackTab or 1, tree) .. " · " .. (nkName and string.format(L.TAL_FILL_FOR, nkName) or L.TAL_FILL), free)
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
	for _, col in ipairs(frame.cols) do for _, fs in ipairs(col.rows) do fs:SetText("") end end
	for idx, row in ipairs(ev.rows) do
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
	end
	frame.foot:SetText(foot)
end

function TUI:Open()
	if not frame and not Build() then return false end
	frame:Show()
	self:Refresh()
	return true
end

function TUI:Toggle()
	if frame and frame:IsShown() then frame:Hide() return true end
	return self:Open()
end

for _, ev in ipairs({ "CHARACTER_POINTS_CHANGED", "PLAYER_LEVEL_UP", "PLAYER_TALENT_UPDATE" }) do
	ns:RegisterEvent(ev, function() TUI:Refresh() end)
end
TS:Listen("SUITE_TALENTS", function() TUI:Refresh() end, "GA")
