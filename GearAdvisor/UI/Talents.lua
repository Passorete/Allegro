-- GearAdvisor - UI/Talents.lua
-- Ventana con el plan de talentos de tu especialización: qué tienes, cuál es el siguiente
-- y qué viene más adelante. Clic derecho: cambiar entre subida/mazmorras y banda.
local _, TS = ...; local ns = TS.GA
local Tal = ns.Talents

local TUI = {}
ns.TalentsUI = TUI

local ROW_H, MAX_ROWS = 17, 27 -- cabe en la ventana única (612 -> 595 de alto)
local QUI, frame

local STATE_COLOR = {
	done = "|cff57e06a", next = "|cffE9B520", ready = "|cffd0d0d0", locked = "|cff7a8290", missing = "|cffff6650",
}
local READY = "|TInterface\\RaidFrame\\ReadyCheck-Ready:12:12|t"
local WAIT = "|TInterface\\RaidFrame\\ReadyCheck-Waiting:12:12|t"
local STATE_MARK = { done = READY, next = ">", ready = "-", locked = "-", missing = WAIT }

local function Build()
	QUI = TS.QR and TS.QR.UI
	if not QUI then return false end
	frame = QUI.Window("TempoSuiteTalents", ns.L.TAL_TITLE, 520, 136 + MAX_ROWS * ROW_H)
	frame.head = QUI.Font(frame, 12, QUI.C.text)
	frame.head:SetPoint("TOPLEFT", 14, frame.top - 8)
	frame.head:SetPoint("RIGHT", -14, 0)
	frame.head:SetJustifyH("LEFT")
	frame.note = QUI.Font(frame, 11, QUI.C.muted)
	frame.note:SetPoint("TOPLEFT", frame.head, "BOTTOMLEFT", 0, -4)
	frame.note:SetPoint("RIGHT", -14, 0)
	frame.note:SetJustifyH("LEFT")
	frame.note:SetWordWrap(true)
	frame.rows = {}
	for i = 1, MAX_ROWS do
		local r = QUI.Font(frame, 12, QUI.C.text)
		r:SetPoint("TOPLEFT", 16, frame.top - 62 - (i - 1) * ROW_H)
		r:SetPoint("RIGHT", -14, 0)
		r:SetJustifyH("LEFT")
		r:SetWordWrap(false)
		frame.rows[i] = r
	end
	frame.hint = QUI.Font(frame, 11, QUI.C.muted)
	frame.hint:SetPoint("BOTTOMLEFT", 14, 12)
	frame.hint:SetPoint("RIGHT", -14, 0)
	frame.hint:SetJustifyH("LEFT")
	frame.hint:SetText(ns.L.TAL_WINDOW_HINT)
	frame:SetScript("OnMouseUp", function(_, button)
		if button ~= "RightButton" then return end
		ns.db.talentPlan = (ns.db.talentPlan == "RAID") and "AUTO" or "RAID"
		ns.Print(ns.db.talentPlan == "RAID" and ns.L.TAL_SET_RAID or ns.L.TAL_SET_AUTO)
		TUI:Refresh()
	end)
	frame:Hide()
	return true
end

function TUI:Refresh()
	if not (frame and frame:IsShown()) then return end
	local L = ns.L
	local p, spec, key = Tal:Plan()
	for _, r in ipairs(frame.rows) do r:SetText("") end
	if not p then
		frame.head:SetText(L.TAL_NO_PLAN)
		frame.note:SetText("")
		return
	end
	local plan = p.plans[key]
	if plan.hero then
		local text, active, ok = Tal:HeroText(plan)
		frame.head:SetText(string.format(L.TAL_HEAD, ns.SpecDisplayName(spec), plan.title))
		frame.note:SetText(plan.note or "")
		frame.rows[1]:SetText((ok and STATE_COLOR.done or STATE_COLOR.next) .. L.TAL_HERO .. ": " .. text .. "|r")
		frame.rows[2]:SetText("|cffd0d0d0" .. (active and string.format(L.TAL_HERO_YOURS, active) or "-") .. "|r")
		frame.rows[3]:SetText("|cff7a8290" .. L.TAL_RETAIL_NOTE .. "|r")
		return
	end
	if plan.tiers then
		-- Mists: una elección por fila
		local ev = Tal:EvaluateTiers(plan, Tal:ReadTiers())
		frame.head:SetText(string.format(L.TAL_HEAD, ns.SpecDisplayName(spec), plan.title))
		frame.note:SetText(plan.note or "")
		local STATE = { done = "done", next = "next", other = "next", locked = "locked", missing = "missing" }
		for i, row in ipairs(ev.rows) do
			local st = STATE[row.state] or "ready"
			local name = (row.talent and row.talent.name) or (row.want and row.want[1]) or "-"
			local extra = (row.state == "other" and row.chosen) and (" · " .. string.format(L.TAL_TIER_HAVE, row.chosen.name)) or ""
			frame.rows[i]:SetText(STATE_COLOR[st] .. STATE_MARK[st] .. " " .. string.format(L.TAL_TIER_ROW, row.tier, row.level)
				.. ": " .. name .. "|r  |cff7a8290" .. (row.want and row.want[3] or "") .. extra .. "|r")
		end
		return
	end
	local tree = Tal:Read()
	Tal.owner = p
	local ev = Tal:Evaluate(plan, tree)
	local free = Tal:Unspent(tree)
	frame.head:SetText(string.format(L.TAL_HEAD, ns.SpecDisplayName(spec), plan.title)
		.. (free > 0 and ("  ·  |cffE9B520" .. string.format(L.TAL_FREE, free) .. "|r") or ""))
	local note = plan.note
	if plan.split then
		-- Reparto objetivo y lo que llevas en cada árbol
		local parts = {}
		for tab = 1, 3 do
			local want, have = plan.split[tab] or 0, tree[tab] and tree[tab].spent or 0
			local col = (have >= want) and "|cff57e06a" or ((ev.target == tab) and "|cffE9B520" or "|cffd0d0d0")
			parts[#parts + 1] = col .. Tal.TreeName(p, tab, tree) .. " " .. have .. "/" .. want .. "|r"
		end
		note = note .. "\n" .. L.TAL_SPLIT .. ": " .. table.concat(parts, "  ·  ")
	end
	frame.note:SetText(note)
	local i = 0
	-- el relleno (si no hay nada del plan disponible) va arriba
	if not ev.nextRow and ev.fallback then
		i = 1
		local nk = ev.nextKey
		local nkName = nk and ((nk.talent and nk.talent.name) or nk.e[3])
		frame.rows[1]:SetText(STATE_COLOR.next .. "> " .. ev.fallback.name .. " (" .. (ev.fallback.rank + 1) .. "/" .. ev.fallback.maxRank
			.. ")|r  |cff9aa4b0" .. Tal.TreeName(p, ev.fallbackTab or 1, tree) .. " · "
			.. (nkName and string.format(L.TAL_FILL_FOR, nkName) or L.TAL_FILL) .. "|r")
	end
	-- Un mismo talento puede estar dos veces en el plan (relleno antes y después de Embate con
	-- escudo): se muestra una sola vez, la copia que cuenta ahora
	local SCORE = { next = 4, ready = 3, done = 2, locked = 1, missing = 0 }
	local pick = {}
	for idx, row in ipairs(ev.rows) do
		local k = row.e[3]
		if not pick[k] or SCORE[row.state] > SCORE[ev.rows[pick[k]].state] then pick[k] = idx end
	end
	for idx, row in ipairs(ev.rows) do
		if pick[row.e[3]] == idx then
			i = i + 1
			if i > MAX_ROWS then break end
			local e, t = row.e, row.talent
			local name = t and t.name or (e[4] and e[4][1]) or e[3]
			local rank = t and string.format(" %d/%d", t.rank, math.min(e[2], t.maxRank)) or (" 0/" .. e[2])
			local treeLabel = Tal.TreeName(p, row.tab or e[1], tree)
			frame.rows[i]:SetText(STATE_COLOR[row.state] .. STATE_MARK[row.state] .. " " .. name .. rank .. "|r"
				.. "  |cff7a8290" .. treeLabel .. " · " .. (L["TAL_STATE_" .. row.state:upper()] or row.state)
				.. ((row.state == "next" and e[5]) and (" · " .. e[5]) or "") .. "|r")
		end
	end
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
