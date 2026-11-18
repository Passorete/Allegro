-- Tempo Suite - Core/ShellHome.lua
-- Página de inicio de la ventana única: un vistazo a todo (personaje, ritmo, bolsas y equipo,
-- talentos, misiones y estado) con botones para saltar a cada sección.
local _, TS = ...
local API = TS.API
local Shell = TS.Shell

local UI, C
local CARD_W, CARD_H, GAP = 302, 266, 12 -- 3 x 2 tarjetas: 930 x 544 (cabe en 948 x 548)

local function GA() return TS:IsActive("GA") and TS.GA or nil end
local function QR() return TS:IsActive("QR") and TS.QR or nil end
local function TEMPO() return TS:IsActive("TEMPO") and TS.Tempo or nil end

local function safe(fn, ...)
	local ok, a, b, c, d = pcall(fn, ...)
	if ok then return a, b, c, d end
	return nil
end

local function colorPct(p)
	if not p then return "|cff9aa4b0-|r" end
	local col = p >= 60 and "|cff57e06a" or (p >= 25 and "|cffffc040" or "|cffff6650")
	return col .. math.floor(p + 0.5) .. " %|r"
end

---------------------------------------------------------------------------
-- Tarjeta: título, filas "etiqueta · valor" y botones abajo
---------------------------------------------------------------------------
local function rowEnter(self)
	if not self.tip or self.tip == "" then return end
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	GameTooltip:SetText(self.label or "", 1, 0.82, 0)
	GameTooltip:AddLine(self.tip, 0.85, 0.85, 0.85, true)
	if self.extra then GameTooltip:AddLine(self.extra, 0.6, 0.8, 1, true) end
	GameTooltip:Show()
end

local function Card(parent, title, icon, sub)
	local f = CreateFrame("Frame", nil, parent, "BackdropTemplate")
	f:SetSize(CARD_W, CARD_H)
	UI.Backdrop(f, C.panel, C.border)
	f.icon = f:CreateTexture(nil, "ARTWORK")
	f.icon:SetSize(22, 22)
	f.icon:SetPoint("TOPLEFT", 12, -11)
	f.icon:SetTexture(icon)
	if icon and icon:find("Interface\\Icons", 1, true) then f.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92) end
	f.title = UI.Font(f, 13, C.accent)
	f.title:SetPoint("TOPLEFT", f.icon, "TOPRIGHT", 8, 1)
	f.title:SetPoint("RIGHT", -12, 0)
	f.title:SetWordWrap(false)
	f.title:SetText(title)
	f.subtitle = UI.Font(f, 10, C.muted)
	f.subtitle:SetPoint("TOPLEFT", f.title, "BOTTOMLEFT", 0, -2)
	f.subtitle:SetPoint("RIGHT", -12, 0)
	f.subtitle:SetWordWrap(false)
	f.subtitle:SetText(sub or "")
	local line = UI.Solid(f, "ARTWORK", C.border)
	line:SetPoint("TOPLEFT", 10, -44)
	line:SetPoint("TOPRIGHT", -10, -44)
	line:SetHeight(1)
	f.rows = {}
	for i = 1, 6 do
		local y = -52 - (i - 1) * 21
		local l = UI.Font(f, 12, C.muted)
		l:SetPoint("TOPLEFT", 14, y)
		local v = UI.Font(f, 12, C.text)
		v:SetPoint("TOPRIGHT", -14, y)
		v:SetPoint("LEFT", l, "RIGHT", 8, 0)
		v:SetJustifyH("RIGHT")
		v:SetWordWrap(false)
		-- zona invisible encima de la fila: al pasar el ratón explica el dato
		local hit = CreateFrame("Frame", nil, f)
		hit:SetPoint("TOPLEFT", 8, y + 3)
		hit:SetPoint("RIGHT", -8, 0)
		hit:SetHeight(19)
		hit:EnableMouse(true)
		hit:SetScript("OnEnter", rowEnter)
		hit:SetScript("OnLeave", function() GameTooltip:Hide() end)
		hit.hl = UI.Solid(hit, "HIGHLIGHT", { 1, 1, 1, 0.04 })
		hit.hl:SetAllPoints()
		f.rows[i] = { l = l, v = v, hit = hit }
	end
	f.big = UI.Font(f, 13, C.text)
	f.big:SetPoint("TOPLEFT", 14, -54)
	f.big:SetPoint("RIGHT", -14, 0)
	f.big:SetWordWrap(true)
	f.big:SetJustifyV("TOP")
	f.big:Hide()
	f.buttons = {}
	-- label, valor, explicación (tooltip) y una línea extra opcional
	function f:Set(i, label, value, tip, extra)
		local r = self.rows[i]
		r.l:SetText(label or "")
		r.v:SetText(value or "")
		r.hit.label, r.hit.tip, r.hit.extra = label, tip, extra
		r.hit:SetShown(label ~= nil and label ~= "")
	end
	function f:AddButton(text, onClick, primary)
		local b = UI.Button(self, text, 132, onClick, primary)
		local n = #self.buttons
		local col, row = n % 2, math.floor(n / 2)
		b:SetPoint("BOTTOMLEFT", 14 + col * 142, 12 + row * 34)
		self.buttons[#self.buttons + 1] = b
		return b
	end
	return f
end

---------------------------------------------------------------------------
-- Contenido de cada tarjeta
---------------------------------------------------------------------------
-- "Alianza: Humano · Horda: Orco" -> la parte de tu facción (y la otra para el tooltip)
local function raceForFaction(text)
	if not text then return nil end
	local faction = API.Call(UnitFactionGroup, "player")
	local mine, other
	for part in (text .. " · "):gmatch("(.-)%s*·%s+") do
		local f, rest = part:match("^%s*([^:]+):%s*(.+)$")
		if f then
			local isMine = (faction == "Horde" and f:find("Horda")) or (faction == "Alliance" and f:find("Alianza"))
				or (faction and f:lower():find(faction:lower()))
			if isMine then mine = rest else other = (other and (other .. " · ") or "") .. part end
		end
	end
	return mine or text, mine and other or nil
end

local function FillCharacter(card, L)
	local name = API.Call(UnitName, "player") or "?"
	local level = API.Call(UnitLevel, "player") or 0
	local race = API.Call(UnitRace, "player") or ""
	local className, classFile = API.Call(UnitClass, "player")
	local coords = classFile and CLASS_ICON_TCOORDS and CLASS_ICON_TCOORDS[classFile]
	if coords then
		card.icon:SetTexture("Interface\\TargetingFrame\\UI-Classes-Circles")
		card.icon:SetTexCoord(coords[1], coords[2], coords[3], coords[4])
	end
	local col = classFile and RAID_CLASS_COLORS and RAID_CLASS_COLORS[classFile]
	local hex = col and string.format("|cff%02x%02x%02x", col.r * 255, col.g * 255, col.b * 255) or "|cffffffff"
	card.title:SetText(hex .. name .. "|r")
	card:Set(1, L.SH_H_CLASS, string.format("%s %s · %s", race, className or "", string.format(L.SH_LEVEL, level)), L.SH_HT_CLASS)
	local ga = GA()
	if ga then
		local key = safe(ga.DetectSpec, ga)
		card:Set(2, L.SH_H_SPEC, key and ga.SpecDisplayName(key) or "-", L.SH_HT_SPEC)
		local grade = safe(ga.ComputeGrade, ga)
		card:Set(3, L.SH_H_GRADE, grade and ("|c" .. grade.letterColor .. grade.letter .. "|r  " .. string.gsub(ga.Fmt(grade.nota, 1), "%.", ",") .. " / 10"
			.. (grade.notaLabel and ("  |cff9aa4b0" .. grade.notaLabel .. "|r") or "")) or "-", L.SH_HT_GRADE)
		local tv, _, ready, tq = safe(ga.Score.Unit, "player")
		card:Set(4, L.SH_H_SCORE, (tv and ready ~= false) and ga.Score.Text(tv, tq) or L.SH_H_CALC, L.SH_HT_SCORE)
	else
		for i = 2, 4 do card:Set(i) end
	end
	local ilvl = _G.GetAverageItemLevel and select(2, safe(_G.GetAverageItemLevel))
	card:Set(5, L.SH_H_ILVL, ilvl and tostring(math.floor(ilvl + 0.5)) or "-", L.SH_HT_ILVL)
	local best = ga and ga.BEST_RACE and ga.BEST_RACE[ga.FLAVOR] and ga.BEST_RACE[ga.FLAVOR][classFile or ""]
	local mine, other = raceForFaction(best)
	card:Set(6, L.SH_H_RACE, mine and ("|cffd0d0d0" .. mine .. "|r") or "-", L.SH_HT_RACE, other)
end

local function FillTempo(card, L)
	local t = TEMPO()
	if not t then
		for i = 1, 6 do card:Set(i) end
		card:Set(1, L.SH_H_OFF, "")
		return
	end
	local P = t.Progress
	local x = P and P.XP and safe(P.XP, P)
	if x then
		card:Set(1, L.SH_H_XPH, x.perHour and P.Short(x.perHour) or L.SH_H_MEASURING, L.SH_HT_XPH)
		card:Set(2, L.SH_H_TOLEVEL, x.seconds and TS.FormatTime(x.seconds) or L.SH_H_CALC, L.SH_HT_TOLEVEL)
		local pct = string.format("%.1f %%", x.pct or 0):gsub("%.", ",")
		card:Set(3, L.SH_H_LEVELPCT, pct .. ((x.rested and x.rested > 0) and ("  |cff6fb4ff+" .. P.Short(x.rested) .. " " .. L.SH_H_RESTED .. "|r") or ""), L.SH_HT_LEVELPCT)
	else
		card:Set(1, L.SH_H_XPH, L.SH_H_MAXLEVEL, L.SH_HT_XPH)
		card:Set(2)
		card:Set(3)
	end
	local eff = t.Efficiency and safe(t.Efficiency)
	card:Set(4, L.SH_H_EFF, eff and (math.floor(eff + 0.5) .. " %") or L.SH_H_MEASURING, L.SH_HT_EFF)
	local s = t.session or {}
	card:Set(5, L.SH_H_FIGHTS, tostring(s.fights or 0), L.SH_HT_FIGHTS)
	local started = s.started
	card:Set(6, L.SH_H_SESSION, started and TS.FormatTime(math.max(0, API.Now() - started)) or "-", L.SH_HT_SESSION)
end

local function FillBags(card, L)
	local t = TEMPO()
	local B = t and t.Bags
	if B then
		local free, total = safe(B.Count, B)
		local p = safe(B.Prediction, B) or {}
		local full = p.minutes and ("  |cff9aa4b0" .. string.format(L.SH_H_FULLIN, TS.FormatTime(p.minutes * 60)) .. "|r") or ""
		card:Set(1, L.SH_H_BAGS, free and (free .. " / " .. (total or 0) .. full) or "-", L.SH_HT_BAGS)
		local junk, n = safe(B.JunkValue, B)
		card:Set(2, L.SH_H_JUNK, (n and n > 0) and (n .. " · " .. TS.Money(junk)) or ("|cff9aa4b0" .. L.SH_H_NOJUNK .. "|r"), L.SH_HT_JUNK)
	else
		card:Set(1, L.SH_H_BAGS, "-", L.SH_HT_BAGS)
		card:Set(2)
	end
	local P = t and t.Progress
	if P then safe(P.ScanDurability, P) end
	card:Set(3, L.SH_H_DUR, colorPct(P and P.durability), L.SH_HT_DUR)
	local ups = Shell.UpgradeCount()
	card:Set(4, L.SH_H_UPS, ups and (ups > 0 and ("|cff57e06a" .. ups .. "|r") or "0") or "-", L.SH_HT_UPS)
	local ga = GA()
	local cand = ga and ga.Candidates and #ga.Candidates.list or 0
	card:Set(5, L.SH_H_CANDS, tostring(cand), L.SH_HT_CANDS)
	card:Set(6)
end

local function FillTalents(card, L)
	local ga = GA()
	local Tal = ga and ga.Talents
	if not Tal then
		card.big:SetText(L.SH_H_OFF)
		return
	end
	local sum = Shell.Cached("talsum", 3, function() return { Tal:Summary() } end) or {}
	local text, pending = sum[1], sum[2]
	text = text or L.TAL_NO_PLAN
	text = text:gsub("^Talentos:%s*", "", 1):gsub("^Talents:%s*", "", 1)
	text = text:gsub("^%l", string.upper)
	card.big:SetText((pending and "|cffE9B520" or "|cffd0d0d0") .. text .. "|r")
	local p, spec, key = safe(Tal.Plan, Tal)
	if p then
		local plan = p.plans[key]
		card.subtitle:SetText((spec and ga.SpecDisplayName(spec) .. " · " or "") .. (plan.title or ""))
		card.sub:SetText(plan.note or "")
	else
		card.subtitle:SetText(L.SH_H_TAL_SUB)
		card.sub:SetText(spec and ga.SpecDisplayName(spec) or "")
	end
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

local function FillQuests(card, L)
	local qr = QR()
	if not qr then
		for i = 1, 6 do card:Set(i) end
		card:Set(1, L.SH_H_OFF, "")
		return
	end
	card:Set(1, L.SH_H_INLOG, tostring(Shell.QuestCount() or 0), L.SH_HT_INLOG)
	local ready = 0
	for _, q in ipairs(qr.QuestData and qr.QuestData.list or {}) do if q.complete or q.isComplete then ready = ready + 1 end end
	card:Set(2, L.SH_H_READY, ready > 0 and ("|cff57e06a" .. ready .. "|r") or "0", L.SH_HT_READY)
	local list = qr.char and qr.char.journey or {}
	card:Set(3, L.SH_H_TODAY, tostring(todayCount(list, "turnin")), L.SH_HT_TODAY)
	local total = Shell.Cached("hist", 60, function()
		local ids = _G.C_QuestLog and _G.C_QuestLog.GetAllCompletedQuestIDs and _G.C_QuestLog.GetAllCompletedQuestIDs()
		if type(ids) == "table" then return #ids end
		local t = _G.GetQuestsCompleted and _G.GetQuestsCompleted()
		local n = 0
		if type(t) == "table" then for _ in pairs(t) do n = n + 1 end end
		return n
	end)
	card:Set(4, L.SH_H_TOTAL, tostring(total or 0), L.SH_HT_TOTAL)
	local tr = qr.db and qr.db.tracker
	card:Set(5, L.SH_H_TRACKER, (tr and tr.enabled) and ("|cff57e06a" .. L.SH_ON .. "|r") or ("|cff9aa4b0" .. L.SH_OFF .. "|r"), L.SH_HT_TRACKER)
	card:Set(6)
end

local function FillStatus(card, L)
	local V = TS.Version
	local st = V and safe(V.GameStatus, V)
	local stText = (st == "ok" and ("|cff57e06a" .. L.SH_H_UPTODATE .. "|r")) or (st == "newer" and ("|cffffc040" .. L.SH_H_GAMENEWER .. "|r"))
		or (st and ("|cffff6650" .. L.SH_H_UNSUPPORTED .. "|r")) or "-"
	card:Set(1, L.SH_H_GAME, (V and V.GameName and safe(V.GameName, API.INTERFACE) or "") .. " " .. (V and V.Pretty and safe(V.Pretty, API.INTERFACE) or ""), L.SH_HT_GAME)
	card:Set(2, L.SH_H_VERSION, "v" .. tostring(TS.VERSION) .. "  " .. stText, L.SH_HT_VERSION)
	card:Set(3, L.SH_H_NEWER, (V and V.newest) and ("|cffffc040" .. V.newest .. "|r") or "-", L.SH_HT_NEWER)
	local on, total = 0, 0
	for _, key in ipairs(TS.MODULE_ORDER or {}) do
		total = total + 1
		if TS:IsActive(key) then on = on + 1 end
	end
	if TS.DG then
		total = total + 1
		if TS.DG.active then on = on + 1 end
	end
	card:Set(4, L.SH_H_MODULES, on .. " / " .. total, L.SH_HT_MODULES)
	card:Set(5, L.SH_H_MODE, TS.Advanced() and L.MODE_ADVANCED or L.MODE_SIMPLE, L.SH_HT_MODE)
	local zone = API.Call(GetRealZoneText) or ""
	card:Set(6, L.SH_H_ZONE, zone, L.SH_HT_ZONE)
end

---------------------------------------------------------------------------
-- Página
---------------------------------------------------------------------------
local function Build(parent)
	UI = TS.QR.UI
	C = UI.C
	local L = TS.L
	local f = CreateFrame("Frame", nil, parent)
	f:SetAllPoints(parent)
	local cards = {}
	local defs = {
		{ "char", L.SH_H_CHAR, "Interface\\Icons\\INV_Misc_Book_09", FillCharacter, L.SH_H_CHAR_SUB },
		{ "tempo", L.SH_H_TEMPO, TS.MEDIA .. "levelup", FillTempo, L.SH_H_TEMPO_SUB },
		{ "bags", L.SH_H_BAGSCARD, "Interface\\Icons\\INV_Misc_Bag_08", FillBags, L.SH_H_BAGS_SUB },
		{ "talents", L.SH_TALENTS, "Interface\\Icons\\Ability_Marksmanship", FillTalents, L.SH_H_TAL_SUB },
		{ "quests", L.SH_H_QUESTS, TS.MEDIA .. "i_journey", FillQuests, L.SH_H_QUESTS_SUB },
		{ "status", L.SH_H_STATUS, TS.MEDIA .. "logo", FillStatus, L.SH_H_STATUS_SUB },
	}
	local x0 = math.floor((Shell.CONTENT_W - (3 * CARD_W + 2 * GAP)) / 2)
	for i, d in ipairs(defs) do
		local card = Card(f, d[2], d[3], d[5])
		local col, row = (i - 1) % 3, math.floor((i - 1) / 3)
		card:SetPoint("TOPLEFT", x0 + col * (CARD_W + GAP), -row * (CARD_H + GAP))
		card.fill = d[4]
		cards[d[1]] = card
	end
	-- Talentos: texto largo en vez de filas
	local tc = cards.talents
	for _, r in ipairs(tc.rows) do r.l:Hide() r.v:Hide() r.hit:Hide() end
	tc.big:Show()
	tc.sub = UI.Font(tc, 11, C.muted)
	tc.sub:SetPoint("TOPLEFT", tc.big, "BOTTOMLEFT", 0, -10)
	tc.sub:SetPoint("RIGHT", -14, 0)
	tc.sub:SetWordWrap(true)

	-- Botones
	local function go(key) return function() Shell:Open(key) end end
	cards.char:AddButton(L.SH_GEAR, go("GEAR"), true)
	cards.char:AddButton(L.SH_H_GRADEBTN, function() local ga = GA() if ga then ga:PrintGrade() end end)
	cards.tempo:AddButton(L.SH_H_HUD, function() local t = TEMPO() if t and t.HUD then t.HUD:Toggle() end Shell:Refresh() end, true)
	cards.tempo:AddButton(L.SH_H_RESET, function() local t = TEMPO() if t and t.ResetSession then t:ResetSession() end Shell:Refresh() end)
	cards.tempo:AddButton(L.SH_TEMPO, go("TEMPO"))
	cards.bags:AddButton(L.SH_COMPARE, go("COMPARE"), true)
	cards.bags:AddButton(L.SH_H_SELL, function()
		local t = TEMPO()
		if t and t.Progress and _G.MerchantFrame and _G.MerchantFrame:IsShown() then t.Progress:SellJunk() else TS.Print(L.SH_H_SELL_TIP) end
	end)
	cards.talents:AddButton(L.SH_H_OPENTAL, go("TALENTS"), true)
	cards.talents:AddButton(L.SH_H_CHATTAL, function() local ga = GA() if ga and ga.Talents then ga.Talents:Report() end end)
	cards.quests:AddButton(L.SH_JOURNAL, go("JOURNAL"), true)
	cards.quests:AddButton(L.SH_HISTORY, go("HISTORY"))
	cards.quests:AddButton(L.SH_H_TRACKERBTN, function()
		local qr = QR()
		if qr then qr:Set("tracker.enabled", not qr.db.tracker.enabled) end
		Shell:Refresh()
	end)
	cards.quests:AddButton(L.SH_QR, go("QR_OPTIONS"))
	cards.status:AddButton(L.SH_MODULES, go("MODULES"), true)
	cards.status:AddButton(L.SH_H_VERSIONBTN, function() if TS.Version then TS.Version:Report() end end)
	if TS.DG and TS.DG.active then cards.status:AddButton(L.SH_DUNGEONS, go("DUNGEONS")) end
	cards.status:AddButton(L.SH_H_DIAG, function() SlashCmdList["TEMPOSUITE"]("diag") end)
	f.cards = cards
	return f
end

local function Refresh(f)
	local L = TS.L
	for _, card in pairs(f.cards) do
		local ok, err = pcall(card.fill, card, L)
		if not ok and TS.debug then TS.Print("inicio: " .. tostring(err)) end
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
