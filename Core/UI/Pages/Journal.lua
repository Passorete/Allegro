-- Allegro - Core/UI/Pages/Journal.lua
-- Páginas "Diario" e "Historial" de la ventana única, dibujadas con el kit (Core/UI/Kit.lua).
-- Hacen lo que hacían las dos pestañas de la ventana del diario de Quest Radar:
--   Diario: totales (entregadas, aceptadas, abandonadas, niveles), cada entrada por días con su hora,
--           experiencia y dinero; filtro Todo / Misiones / Niveles; clic: flecha hasta la misión.
--   Historial: todas las misiones completadas por el personaje, también las de antes de instalar la
--           suite, con buscador por nombre o número; clic: abrir la misión en Wowhead.
-- Nuevo: el diario también se busca (misión o zona) y tiene un resumen de hoy.
local _, TS = ...
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local K = TS.Kit
local C = K.C

local P = {}
TS.JournalPages = P

local function QR() return TS:IsActive("QR") and TS.QR or nil end
local function JR() local qr = QR() return qr and qr.Journey end

local es, en = TS.LOCALES.es, TS.LOCALES.en
for k, v in pairs({
	JR_TURNIN = "Entregadas", JR_ACCEPT = "Aceptadas", JR_ABANDON = "Abandonadas", JR_LEVELS = "Niveles subidos",
	JR_TODAY = "Entregadas hoy", JR_TODAY_SUB = "Entregadas hoy · +%s PX",
	JR_ALL = "Todo", JR_QUESTS = "Misiones", JR_ONLY_LEVELS = "Niveles",
	JR_SEARCH = "Buscar misión o zona", JR_EMPTY = "Aún no hay nada en tu diario. ¡Acepta una misión!",
	JR_NO_MATCH = "Nada coincide con la búsqueda.",
	JR_E_accept = "Aceptada", JR_E_ready = "Terminada", JR_E_turnin = "Entregada", JR_E_abandon = "Abandonada",
	JR_LEVEL_UP = "¡Has subido al nivel %s!",
	JR_TT_LEVEL = "nivel %s", JR_TT_ARROW = "Clic: flecha hasta el objetivo",
	JR_TODAY_DAY = "Hoy", JR_YESTERDAY = "Ayer", JR_DATE = "%d de %s", JR_DATE_Y = "%d de %s de %d",
	JR_MONTHS = "enero,febrero,marzo,abril,mayo,junio,julio,agosto,septiembre,octubre,noviembre,diciembre",
	JR_GOLD = "o", JR_SILVER = "p", JR_COPPER = "c",
	HI_DONE = "Completadas", HI_DATED = "Con fecha", HI_OLD = "Anteriores a la suite",
	HI_NOTE = "El juego no guarda cuándo completaste las misiones antiguas: solo que están hechas.",
	HI_SEARCH = "Buscar por nombre o número", HI_EMPTY = "No hay misiones completadas que mostrar.",
	HI_WITH = "Entregadas con la suite", HI_BEFORE = "Antes de instalar la suite",
	HI_QUEST = "Misión n.º %d", HI_LOADING = "(cargando el nombre...)",
	HI_NO_DATE = "Completada antes de instalar la suite (sin fecha)", HI_WOWHEAD = "Clic: ver en Wowhead",
}) do es[k] = v end
for k, v in pairs({
	JR_TURNIN = "Turned in", JR_ACCEPT = "Accepted", JR_ABANDON = "Abandoned", JR_LEVELS = "Levels gained",
	JR_TODAY = "Turned in today", JR_TODAY_SUB = "Turned in today · +%s XP",
	JR_ALL = "All", JR_QUESTS = "Quests", JR_ONLY_LEVELS = "Levels",
	JR_SEARCH = "Search quest or zone", JR_EMPTY = "Your journal is empty. Accept a quest!",
	JR_NO_MATCH = "Nothing matches the search.",
	JR_E_accept = "Accepted", JR_E_ready = "Completed", JR_E_turnin = "Turned in", JR_E_abandon = "Abandoned",
	JR_LEVEL_UP = "You reached level %s!",
	JR_TT_LEVEL = "level %s", JR_TT_ARROW = "Click: arrow to the objective",
	JR_TODAY_DAY = "Today", JR_YESTERDAY = "Yesterday", JR_DATE = "%d %s", JR_DATE_Y = "%d %s %d",
	JR_MONTHS = "January,February,March,April,May,June,July,August,September,October,November,December",
	JR_GOLD = "g", JR_SILVER = "s", JR_COPPER = "c",
	HI_DONE = "Completed", HI_DATED = "With date", HI_OLD = "Before the suite",
	HI_NOTE = "The game doesn't keep when you completed old quests: only that they are done.",
	HI_SEARCH = "Search by name or number", HI_EMPTY = "No completed quests to show.",
	HI_WITH = "Turned in with the suite", HI_BEFORE = "Before installing the suite",
	HI_QUEST = "Quest #%d", HI_LOADING = "(loading the name...)",
	HI_NO_DATE = "Completed before installing the suite (no date)", HI_WOWHEAD = "Click: view on Wowhead",
}) do en[k] = v end

local ENTRY = {
	accept = { icon = "quest", color = C.text },
	ready = { icon = "i_check", color = C.good },
	turnin = { icon = "turnin", color = C.accent },
	abandon = { icon = "abandon", color = C.muted },
	level = { icon = "levelup", color = C.good },
}

local function hex(c) return string.format("|cff%02x%02x%02x", c[1] * 255, c[2] * 255, c[3] * 255) end

local function short(n)
	local qr = QR()
	return qr and qr.Short and qr.Short(n) or tostring(n)
end

local function dayLabel(t)
	local L = TS.L
	local d = date("*t", t)
	local today = date("*t", time())
	if d.year == today.year and d.yday == today.yday then return L.JR_TODAY_DAY end
	local y = date("*t", time() - 86400)
	if d.year == y.year and d.yday == y.yday then return L.JR_YESTERDAY end
	local months = {}
	for m in L.JR_MONTHS:gmatch("[^,]+") do months[#months + 1] = m end
	if d.year ~= today.year then return L.JR_DATE_Y:format(d.day, months[d.month] or "?", d.year) end
	return L.JR_DATE:format(d.day, months[d.month] or "?")
end

local function money(copper)
	local L = TS.L
	copper = tonumber(copper)
	if not copper or copper <= 0 then return nil end
	local g, s, c = math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100
	if g > 0 then return g .. L.JR_GOLD .. " " .. s .. L.JR_SILVER end
	if s > 0 then return s .. L.JR_SILVER .. " " .. c .. L.JR_COPPER end
	return c .. L.JR_COPPER
end

-- Tarjeta pequeña con icono, número y texto
local function statCard(parent, icon, label)
	local c = K.Box(parent, {})
	c:SetHeight(58)
	c.icon = c:CreateTexture(nil, "ARTWORK")
	c.icon:SetTexture(icon)
	c.icon:SetSize(26, 26)
	c.icon:SetPoint("LEFT", 12, 0)
	c.num = K.Text(c, { size = "xl" })
	c.num:SetPoint("TOPLEFT", c.icon, "TOPRIGHT", 10, 4)
	c.label = K.Text(c, { size = "sm", color = C.muted, text = label, fit = 9, lines = 2 })
	c.label:SetPoint("TOPLEFT", c.num, "BOTTOMLEFT", 0, -2)
	c.label:SetPoint("RIGHT", -8, 0)
	return c
end

local function cardRow(f, cards, y)
	local function layout(_, w)
		local n = #cards
		local cw = ((w or 0) - (n - 1) * 10) / n
		if cw <= 0 then return end
		for i, c in ipairs(cards) do
			c:ClearAllPoints()
			c:SetPoint("TOPLEFT", (i - 1) * (cw + 10), y)
			c:SetWidth(cw)
		end
	end
	f:SetScript("OnSizeChanged", layout)
	layout(f, TS.Shell and TS.Shell.CONTENT_W or 946)
end

-- Filas con cabecera de día: las dos listas las comparten
local function dayRowParts(row)
	row.day = K.Text(row, { size = "sm", color = C.accent })
	row.day:SetPoint("BOTTOMLEFT", 6, 5)
	row.line = K.Divider(row)
	row.line:SetPoint("LEFT", row.day, "RIGHT", 8, 0)
	row.line:SetPoint("RIGHT", -6, 0)
end

local function showDay(row, item)
	local isDay = item.day ~= nil
	row.day:SetShown(isDay)
	row.line:SetShown(isDay)
	row.hl:SetShown(not isDay)
	if row.zebra then row.zebra:SetShown(not isDay) end
	if isDay then row.day:SetText(TS.Upper(item.day)) end
	return isDay
end

---------------------------------------------------------------------------
-- Diario
---------------------------------------------------------------------------
local journal = { filter = "ALL", search = "" }

local function journalRow(row)
	dayRowParts(row)
	row.icon = row:CreateTexture(nil, "ARTWORK")
	row.icon:SetSize(18, 18)
	row.icon:SetPoint("LEFT", 8, 0)
	row.time = K.Text(row, { size = "sm", color = C.muted })
	row.time:SetPoint("LEFT", 34, 0)
	row.text = K.Text(row, { size = "md" })
	row.text:SetPoint("LEFT", 78, 0)
	row.text:SetPoint("RIGHT", -170, 0)
	row.right = K.Text(row, { size = "sm", color = C.accent, justify = "RIGHT" })
	row.right:SetPoint("RIGHT", -10, 0)
	row:SetScript("OnEnter", function(self)
		local e = self.item
		local qr = QR()
		if not (e and qr) or e.day or not e.q then return end
		local L = TS.L
		local name = e.n or JR().QuestTitle(e.q)
		TS.Wowhead:Hover("quest", e.q, e.n)
		local tt = _G.GameTooltip
		tt:SetOwner(self, "ANCHOR_RIGHT")
		tt:SetText(name, 1, 0.82, 0)
		tt:AddLine(date(Tr("%d/%m/%Y %H:%M"), e.t) .. "  ·  " .. L.JR_TT_LEVEL:format(e.l or "?"), 0.8, 0.8, 0.8)
		if e.z then tt:AddLine(e.z, 0.6, 0.62, 0.68) end
		if qr.QuestData and qr.QuestData.quests[e.q] then tt:AddLine(L.JR_TT_ARROW, 0.45, 0.8, 1) end
		tt:AddLine(L.WH_CTRL, 0.45, 0.8, 1)
		tt:Show()
	end)
	row:SetScript("OnLeave", function() TS.Wowhead:Hover(nil) K.HideTip() end)
	row:SetScript("OnClick", function(self)
		local e = self.item
		local qr = QR()
		if not (e and e.q and qr) then return end
		if TS.Wowhead:CtrlClick("quest", e.q, e.n) then return end
		if qr.QuestData.quests[e.q] and qr.Arrow then qr.Arrow:PointToQuest(e.q) end
	end)
end

local function journalUpdate(row, e)
	row.item = e
	local isDay = showDay(row, e)
	row.icon:SetShown(not isDay)
	row.time:SetShown(not isDay)
	row.text:SetShown(not isDay)
	row.right:SetShown(not isDay)
	if isDay then return end
	local L = TS.L
	local kind = e.e or "accept"
	local d = ENTRY[kind] or ENTRY.accept
	row.icon:SetTexture(TS.MEDIA .. d.icon)
	row.time:SetText(date("%H:%M", e.t))
	if e.e == "level" then
		row.text:SetText(L.JR_LEVEL_UP:format(e.l or "?") .. (e.z and ("  ·  " .. e.z) or ""))
	else
		row.text:SetText((L["JR_E_" .. kind] or kind) .. ": " .. (e.n or JR().QuestTitle(e.q)))
	end
	row.text:SetTextColor(K.unpack(d.color))
	local right = {}
	if e.x and e.x > 0 then right[#right + 1] = "+" .. short(e.x) .. Tr(" PX") end
	local m = money(e.m)
	if m then right[#right + 1] = m end
	row.right:SetText(table.concat(right, "  "))
end

function P.BuildJournal(parent)
	local L = TS.L
	local f = CreateFrame("Frame", nil, parent)
	P.journal = f
	f.cards = {
		statCard(f, TS.MEDIA .. "turnin", L.JR_TURNIN), statCard(f, TS.MEDIA .. "quest", L.JR_ACCEPT),
		statCard(f, TS.MEDIA .. "abandon", L.JR_ABANDON), statCard(f, TS.MEDIA .. "levelup", L.JR_LEVELS),
		statCard(f, TS.MEDIA .. "i_journey", L.JR_TODAY),
	}
	f.cards[1].key, f.cards[2].key, f.cards[3].key, f.cards[4].key = "turnin", "accept", "abandon", "level"
	cardRow(f, f.cards, 0)
	f.seg = K.Segmented(f, { items = {
		{ key = "ALL", text = L.JR_ALL, width = 90 }, { key = "QUESTS", text = L.JR_QUESTS, width = 100 },
		{ key = "LEVELS", text = L.JR_ONLY_LEVELS, width = 90 },
	}, onSelect = function(key) journal.filter = key P.RefreshJournal(f, true) end })
	f.seg:SetPoint("TOPLEFT", 0, -70)
	f.search = K.Input(f, { width = 260, placeholder = L.JR_SEARCH,
		onChange = function(text) journal.search = text P.RefreshJournal(f, true) end })
	f.search:SetPoint("TOPRIGHT", 0, -71)
	f.box = K.Box(f, { bg = C.bg2 })
	f.box:SetPoint("TOPLEFT", 0, -108)
	f.box:SetPoint("BOTTOMRIGHT", 0, 0)
	f.list = K.List(f.box, { rowHeight = 26, build = journalRow, update = journalUpdate })
	f.list:SetPoint("TOPLEFT", 4, -4)
	f.list:SetPoint("BOTTOMRIGHT", -4, 4)
	f.empty = K.Empty(f.box, L.JR_EMPTY, TS.MEDIA .. "i_journey")
	f.empty:SetPoint("CENTER", 0, 10)
	return f
end

function P.RefreshJournal(f, top)
	f = f or P.journal
	local jr = JR()
	if not (f and jr and QR().char) then return end
	local L = TS.L
	local st = QR().char.stats or {}
	for _, c in ipairs(f.cards) do if c.key then c.num:SetText(st[c.key] or 0) end end
	local today = jr:Today()
	f.cards[5].num:SetText(today.turnin)
	f.cards[5].label:SetText(today.xp > 0 and L.JR_TODAY_SUB:format(short(today.xp)) or L.JR_TODAY)
	local items = jr:Entries(journal.filter, journal.search, dayLabel)
	f.list:SetData(items)
	if top then f.list:ScrollToTop() end
	f.empty:SetShown(#items == 0)
	f.empty:SetText((journal.search ~= "" or journal.filter ~= "ALL") and L.JR_NO_MATCH or L.JR_EMPTY)
end

---------------------------------------------------------------------------
-- Historial
---------------------------------------------------------------------------
local history = { search = "" }

local function historyRow(row)
	dayRowParts(row)
	row.icon = row:CreateTexture(nil, "ARTWORK")
	row.icon:SetSize(16, 16)
	row.icon:SetPoint("LEFT", 8, 0)
	row.icon:SetTexture(TS.MEDIA .. "turnin")
	row.text = K.Text(row, { size = "md" })
	row.text:SetPoint("LEFT", 34, 0)
	row.text:SetPoint("RIGHT", -240, 0)
	row.right = K.Text(row, { size = "sm", color = C.muted, justify = "RIGHT" })
	row.right:SetPoint("RIGHT", -10, 0)
	row:SetScript("OnEnter", function(self)
		local e = self.item
		local jr = JR()
		if not (e and jr) or e.day then return end
		local L = TS.L
		local name = e.n or jr.QuestNames()[e.q]
		TS.Wowhead:Hover("quest", e.q, name)
		local tt = _G.GameTooltip
		tt:SetOwner(self, "ANCHOR_RIGHT")
		tt:SetText(name or L.HI_QUEST:format(e.q), 1, 0.82, 0)
		tt:AddLine(L.HI_QUEST:format(e.q), 0.6, 0.62, 0.68)
		if e.t then
			tt:AddLine(date(Tr("%d/%m/%Y %H:%M"), e.t) .. "  ·  " .. L.JR_TT_LEVEL:format(e.l or "?"), 0.8, 0.8, 0.8)
		else
			tt:AddLine(L.HI_NO_DATE, 0.8, 0.8, 0.8)
		end
		tt:AddLine(L.HI_WOWHEAD, 0.45, 0.8, 1)
		tt:Show()
	end)
	row:SetScript("OnLeave", function() TS.Wowhead:Hover(nil) K.HideTip() end)
	row:SetScript("OnClick", function(self)
		local e = self.item
		local jr = JR()
		if e and e.q and not e.day and jr then TS.Wowhead:Open("quest", e.q, e.n or jr.QuestNames()[e.q]) end
	end)
end

local function historyUpdate(row, e)
	row.item = e
	local isDay = showDay(row, e)
	row.icon:SetShown(not isDay)
	row.text:SetShown(not isDay)
	row.right:SetShown(not isDay)
	if isDay then return end
	local L = TS.L
	local title = e.n or JR().HistoryTitle(e.q)
	row.text:SetText(title or (L.HI_QUEST:format(e.q) .. "  " .. L.HI_LOADING))
	row.text:SetTextColor(K.unpack(title and C.text or C.muted))
	local right = {}
	if e.t then right[#right + 1] = date("%d/%m/%Y", e.t) end
	if e.l then right[#right + 1] = L.JR_TT_LEVEL:format(e.l) end
	if e.x and e.x > 0 then right[#right + 1] = hex(C.accent) .. "+" .. short(e.x) .. Tr(" PX|r") end
	row.right:SetText(table.concat(right, "  ·  "))
end

function P.BuildHistory(parent)
	local L = TS.L
	local f = CreateFrame("Frame", nil, parent)
	P.history = f
	f.cards = {
		statCard(f, TS.MEDIA .. "i_check", L.HI_DONE), statCard(f, TS.MEDIA .. "turnin", L.HI_DATED),
		statCard(f, TS.MEDIA .. "quest", L.HI_OLD),
	}
	cardRow(f, f.cards, 0)
	f.note = K.Text(f, { size = "sm", color = C.muted, text = L.HI_NOTE })
	f.note:SetPoint("TOPLEFT", 0, -78)
	f.note:SetPoint("RIGHT", -280, 0)
	f.search = K.Input(f, { width = 260, placeholder = L.HI_SEARCH,
		onChange = function(text) history.search = text P.RefreshHistory(f) end })
	f.search:SetPoint("TOPRIGHT", 0, -71)
	f.box = K.Box(f, { bg = C.bg2 })
	f.box:SetPoint("TOPLEFT", 0, -108)
	f.box:SetPoint("BOTTOMRIGHT", 0, 0)
	f.list = K.List(f.box, { rowHeight = 24, build = historyRow, update = historyUpdate })
	f.list:SetPoint("TOPLEFT", 4, -4)
	f.list:SetPoint("BOTTOMRIGHT", -4, 4)
	f.empty = K.Empty(f.box, L.HI_EMPTY, TS.MEDIA .. "i_check")
	f.empty:SetPoint("CENTER", 0, 10)
	return f
end

-- keepScroll: al llegar nombres de misiones no se vuelve arriba
function P.RefreshHistory(f, keepScroll)
	f = f or P.history
	local jr = JR()
	if not (f and jr) then return end
	local L = TS.L
	local rows, total, dated = jr:History(history.search)
	for _, r in ipairs(rows) do
		-- las cabeceras de la lista, en el idioma de la suite
		if r.key == "with" then r.day = L.HI_WITH elseif r.key == "before" then r.day = L.HI_BEFORE end
	end
	f.cards[1].num:SetText(total)
	f.cards[2].num:SetText(dated)
	f.cards[3].num:SetText(total - dated)
	f.list:SetData(rows)
	if not keepScroll then f.list:ScrollToTop() end
	f.empty:SetShown(#rows == 0)
end

---------------------------------------------------------------------------
-- Desde Quest Radar: repintar si la página se ve
---------------------------------------------------------------------------
function P.Shown(key)
	local f = key == "HISTORY" and P.history or P.journal
	return f ~= nil and f:IsVisible()
end

function P.RefreshIfShown(key, keepScroll)
	if not P.Shown(key) then return end
	if key == "HISTORY" then P.RefreshHistory(nil, keepScroll) else P.RefreshJournal() end
end

if TS.Shell then
	local L = TS.L
	local function available() return JR() ~= nil end
	TS.Shell:Register({ key = "JOURNAL", group = "MISIONES", order = 10, icon = TS.MEDIA .. "i_journey",
		label = L.SH_JOURNAL, tip = L.SH_JOURNAL_TIP, desc = L.SH_JOURNAL_DESC, keywords = "diario misiones quest radar journal quests",
		available = available, build = P.BuildJournal, refresh = function(f) P.RefreshJournal(f) end,
		redirect = { "QuestRadarJourney" },
		popout = function() QR():OpenJourney("journey") end,
		badge = function() return TS.Shell.QuestCount() end })
	TS.Shell:Register({ key = "HISTORY", group = "MISIONES", order = 20, icon = TS.MEDIA .. "i_check",
		label = L.SH_HISTORY, tip = L.SH_HISTORY_TIP, desc = L.SH_HISTORY_DESC, keywords = "historial completadas history completed",
		available = available, build = P.BuildHistory, refresh = function(f) P.RefreshHistory(f) end,
		popout = function() QR():OpenJourney("history") end })
end
