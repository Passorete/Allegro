-- Tempo Suite - Core/ShellHome.lua
-- Página de inicio de la ventana única: un vistazo a todo (personaje, ritmo, bolsas y equipo,
-- talentos, misiones y estado) con botones para saltar a cada sección.
local _, TS = ...
local API = TS.API
local Shell = TS.Shell

local UI, C
local CARD_W, CARD_H, GAP = 302, 268, 12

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
local function Card(parent, title, icon)
	local f = CreateFrame("Frame", nil, parent, "BackdropTemplate")
	f:SetSize(CARD_W, CARD_H)
	UI.Backdrop(f, C.panel, C.border)
	f.icon = f:CreateTexture(nil, "ARTWORK")
	f.icon:SetSize(20, 20)
	f.icon:SetPoint("TOPLEFT", 12, -12)
	f.icon:SetTexture(icon)
	if icon and icon:find("Interface\\Icons", 1, true) then f.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92) end
	f.title = UI.Font(f, 13, C.accent)
	f.title:SetPoint("LEFT", f.icon, "RIGHT", 8, 0)
	f.title:SetText(title)
	local line = UI.Solid(f, "ARTWORK", C.border)
	line:SetPoint("TOPLEFT", 10, -40)
	line:SetPoint("TOPRIGHT", -10, -40)
	line:SetHeight(1)
	f.rows = {}
	for i = 1, 6 do
		local l = UI.Font(f, 12, C.muted)
		l:SetPoint("TOPLEFT", 14, -50 - (i - 1) * 22)
		local v = UI.Font(f, 12, C.text)
		v:SetPoint("TOPRIGHT", -14, -50 - (i - 1) * 22)
		v:SetPoint("LEFT", l, "RIGHT", 8, 0)
		v:SetJustifyH("RIGHT")
		v:SetWordWrap(false)
		f.rows[i] = { l = l, v = v }
	end
	f.big = UI.Font(f, 12, C.text)
	f.big:SetPoint("TOPLEFT", 14, -50)
	f.big:SetPoint("RIGHT", -14, 0)
	f.big:SetWordWrap(true)
	f.big:SetJustifyV("TOP")
	f.big:Hide()
	f.buttons = {}
	function f:Set(i, label, value)
		local r = self.rows[i]
		r.l:SetText(label or "")
		r.v:SetText(value or "")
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
	card:Set(1, L.SH_H_CLASS, string.format("%s %s · %s", race, className or "", string.format(L.SH_LEVEL, level)))
	local ga = GA()
	if ga then
		local key = safe(ga.DetectSpec, ga)
		card:Set(2, L.SH_H_SPEC, key and ga.SpecDisplayName(key) or "-")
		local grade = safe(ga.ComputeGrade, ga)
		card:Set(3, L.SH_H_GRADE, grade and ("|c" .. grade.letterColor .. grade.letter .. "|r  " .. string.gsub(ga.Fmt(grade.nota, 1), "%.", ",") .. "/10") or "-")
		local tv, _, ready, tq = safe(ga.Score.Unit, "player")
		card:Set(4, L.SH_H_SCORE, (tv and ready ~= false) and ga.Score.Text(tv, tq) or "-")
	else
		for i = 2, 4 do card:Set(i) end
	end
	local ilvl = _G.GetAverageItemLevel and select(2, safe(_G.GetAverageItemLevel))
	card:Set(5, L.SH_H_ILVL, ilvl and tostring(math.floor(ilvl + 0.5)) or "-")
	local best = ga and ga.BEST_RACE and ga.BEST_RACE[ga.FLAVOR] and ga.BEST_RACE[ga.FLAVOR][classFile or ""]
	card:Set(6, L.SH_H_RACE, best and ("|cff9aa4b0" .. best .. "|r") or "-")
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
		card:Set(1, L.SH_H_XPH, x.perHour and P.Short(x.perHour) or L.SH_H_MEASURING)
		card:Set(2, L.SH_H_TOLEVEL, x.seconds and TS.FormatTime(x.seconds) or "-")
		card:Set(3, L.SH_H_LEVELPCT, string.format("%.1f %%", x.pct or 0) .. ((x.rested and x.rested > 0) and ("  |cff6fb4ff+" .. P.Short(x.rested) .. "|r") or ""))
	else
		card:Set(1, L.SH_H_XPH, L.SH_H_MAXLEVEL)
		card:Set(2)
		card:Set(3)
	end
	local eff = t.Efficiency and safe(t.Efficiency)
	card:Set(4, L.SH_H_EFF, eff and (math.floor(eff + 0.5) .. " %") or L.SH_H_MEASURING)
	local s = t.session or {}
	card:Set(5, L.SH_H_FIGHTS, tostring(s.fights or 0))
	local status = t.HUD and t.HUD.StatusText and safe(t.HUD.StatusText, t.state or {})
	card:Set(6, L.SH_H_STATE, status or "-")
end

local function FillBags(card, L)
	local t = TEMPO()
	local B = t and t.Bags
	if B then
		local free, total = safe(B.Count, B)
		local p = safe(B.Prediction, B) or {}
		local full = p.minutes and (" · " .. string.format(L.SH_H_FULLIN, TS.FormatTime(p.minutes * 60))) or ""
		card:Set(1, L.SH_H_BAGS, free and (free .. "/" .. (total or 0) .. full) or "-")
		local junk, n = safe(B.JunkValue, B)
		card:Set(2, L.SH_H_JUNK, (n and n > 0) and (n .. " · " .. TS.Money(junk)) or "0")
	else
		card:Set(1, L.SH_H_BAGS, "-")
		card:Set(2)
	end
	local P = t and t.Progress
	if P then safe(P.ScanDurability, P) end
	card:Set(3, L.SH_H_DUR, colorPct(P and P.durability))
	local ups = Shell.UpgradeCount()
	card:Set(4, L.SH_H_UPS, ups and (ups > 0 and ("|cff57e06a" .. ups .. "|r") or "0") or "-")
	local ga = GA()
	local cand = ga and ga.Candidates and #ga.Candidates.list or 0
	card:Set(5, L.SH_H_CANDS, tostring(cand))
	card:Set(6)
end

local function FillTalents(card, L)
	local ga = GA()
	local Tal = ga and ga.Talents
	if not Tal then
		card.big:SetText(L.SH_H_OFF)
		return
	end
	local sum = Shell.Cached("talsum", 5, function() return { Tal:Summary() } end) or {}
	local text, pending = sum[1], sum[2]
	text = text or L.TAL_NO_PLAN
	text = text:gsub("^[^:]+:%s*", "", 1)
	text = text:gsub("^%l", string.upper)
	card.big:SetText((pending and "|cffE9B520" or "|cffd0d0d0") .. text .. "|r")
	local p, spec, key = safe(Tal.Plan, Tal)
	if p then
		local plan = p.plans[key]
		card.title:SetText(L.SH_TALENTS .. " · |cffd0d0d0" .. (plan.title or "") .. "|r")
		card.sub:SetText(plan.note or "")
	else
		card.title:SetText(L.SH_TALENTS)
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

local histCount
local function FillQuests(card, L)
	local qr = QR()
	if not qr then
		for i = 1, 6 do card:Set(i) end
		card:Set(1, L.SH_H_OFF, "")
		return
	end
	card:Set(1, L.SH_H_INLOG, tostring(Shell.QuestCount() or 0))
	local ready = 0
	for _, q in ipairs(qr.QuestData and qr.QuestData.list or {}) do if q.complete or q.isComplete then ready = ready + 1 end end
	card:Set(2, L.SH_H_READY, ready > 0 and ("|cff57e06a" .. ready .. "|r") or "0")
	local list = qr.char and qr.char.journey or {}
	card:Set(3, L.SH_H_TODAY, tostring(todayCount(list, "turnin")))
	if not histCount then
		histCount = Shell.Cached("hist", 60, function()
			local ids = _G.C_QuestLog and _G.C_QuestLog.GetAllCompletedQuestIDs and _G.C_QuestLog.GetAllCompletedQuestIDs()
			if type(ids) == "table" then return #ids end
			local t = _G.GetQuestsCompleted and _G.GetQuestsCompleted()
			local n = 0
			if type(t) == "table" then for _ in pairs(t) do n = n + 1 end end
			return n
		end)
	end
	card:Set(4, L.SH_H_TOTAL, tostring(histCount or 0))
	local tr = qr.db and qr.db.tracker
	card:Set(5, L.SH_H_TRACKER, (tr and tr.enabled) and ("|cff57e06a" .. L.SH_ON .. "|r") or ("|cff9aa4b0" .. L.SH_OFF .. "|r"))
	card:Set(6)
	histCount = nil
end

local function FillStatus(card, L)
	local V = TS.Version
	local st = V and safe(V.GameStatus, V)
	local stText = (st == "ok" and ("|cff57e06a" .. L.SH_H_UPTODATE .. "|r")) or (st == "newer" and ("|cffffc040" .. L.SH_H_GAMENEWER .. "|r"))
		or (st and ("|cffff6650" .. L.SH_H_UNSUPPORTED .. "|r")) or "-"
	card:Set(1, L.SH_H_GAME, (V and V.GameName and safe(V.GameName, API.INTERFACE) or "") .. " " .. (V and V.Pretty and safe(V.Pretty, API.INTERFACE) or ""))
	card:Set(2, L.SH_H_VERSION, "v" .. tostring(TS.VERSION) .. "  " .. stText)
	if V and V.newest then card:Set(3, L.SH_H_NEWER, "|cffffc040" .. V.newest .. "|r") else card:Set(3, L.SH_H_NEWER, "-") end
	local on, total = 0, 0
	for _, key in ipairs(TS.MODULE_ORDER or {}) do
		total = total + 1
		if TS:IsActive(key) then on = on + 1 end
	end
	if TS.DG then
		total = total + 1
		if TS.DG.active then on = on + 1 end
	end
	card:Set(4, L.SH_H_MODULES, on .. "/" .. total)
	card:Set(5, L.SH_H_MODE, TS.Advanced() and L.MODE_ADVANCED or L.MODE_SIMPLE)
	local zone = API.Call(GetRealZoneText) or ""
	card:Set(6, L.SH_H_ZONE, zone)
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
	f.title = UI.Font(f, 20, C.text)
	f.title:SetPoint("TOPLEFT", 4, -2)
	f.sub = UI.Font(f, 12, C.muted)
	f.sub:SetPoint("TOPLEFT", f.title, "BOTTOMLEFT", 0, -4)
	f.sub:SetPoint("RIGHT", -4, 0)
	local cards = {}
	local defs = {
		{ "char", L.SH_H_CHAR, "Interface\\Icons\\INV_Misc_Book_09", FillCharacter },
		{ "tempo", L.SH_H_TEMPO, TS.MEDIA .. "levelup", FillTempo },
		{ "bags", L.SH_H_BAGSCARD, "Interface\\Icons\\INV_Misc_Bag_08", FillBags },
		{ "talents", L.SH_TALENTS, "Interface\\Icons\\Ability_Marksmanship", FillTalents },
		{ "quests", L.SH_H_QUESTS, TS.MEDIA .. "i_journey", FillQuests },
		{ "status", L.SH_H_STATUS, TS.MEDIA .. "logo", FillStatus },
	}
	for i, d in ipairs(defs) do
		local card = Card(f, d[2], d[3])
		local col, row = (i - 1) % 3, math.floor((i - 1) / 3)
		card:SetPoint("TOPLEFT", col * (CARD_W + GAP), -52 - row * (CARD_H + GAP))
		card.fill = d[4]
		cards[d[1]] = card
	end
	-- Talentos: texto largo en vez de filas
	local tc = cards.talents
	for _, r in ipairs(tc.rows) do r.l:Hide() r.v:Hide() end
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
	local hour = tonumber(date("%H")) or 12
	local greet = (hour < 6 and L.SH_H_NIGHT) or (hour < 14 and L.SH_H_MORNING) or (hour < 21 and L.SH_H_AFTERNOON) or L.SH_H_NIGHT
	f.title:SetText(string.format(greet, API.Call(UnitName, "player") or ""))
	f.sub:SetText(L.SH_H_SUB)
	for _, card in pairs(f.cards) do
		local ok, err = pcall(card.fill, card, L)
		if not ok and TS.debug then TS.Print("inicio: " .. tostring(err)) end
	end
end

Shell.pages.HOME.build = Build
Shell.pages.HOME.refresh = Refresh
