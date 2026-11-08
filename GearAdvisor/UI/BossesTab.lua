-- GearAdvisor - UI/BossesTab.lua
-- Pestaña "Jefes": instancias -> jefes -> botín, con la probabilidad de cada objeto y si es
-- una mejora para ti. Arriba, "Para ti":
--   * Plan por ranura: la mejor pieza a tu alcance para cada hueco y quién la suelta.
--   * Lista de deseos: lo que has marcado (clic derecho en cualquier objeto de esta pestaña).
local _, TS = ...; local ns = TS.GA
local W, API, UI, Loot, Plan = ns.W, ns.API, ns.UI, ns.Loot, ns.Plan
local COL = W.COL

local COL1, COL2 = 210, 178
local BAR_H = 52 -- dos filas: temporada + dificultad / filtro + búsqueda
local UPGRADES = "UPGRADES"
local TEX_STAR = "Interface\\TargetingFrame\\UI-RaidTargetingIcon_1"

local VERDICT = {
	UP = function(r) return ns.C("good", r.res.zeroOld and ns.L.NEW or ("+" .. ns.Fmt(r.res.pct or 0, 1) .. "%")) end,
	EMPTY = function() return ns.C("good", ns.L.NEW) end,
	DOWN = function(r) return ns.C("bad", ns.Fmt(r.res.pct or 0, 1) .. "%") end,
	SIDE = function() return ns.C("grey", "=") end,
	UNCERTAIN = function() return ns.C("warn", "?") end,
	EQUIPPED = function() return ns.ICON_OK end,
}

local function blocked(res)
	if not res or res.status ~= "ok" then return false end
	if res.unusable then return true end
	for _, w in ipairs(res.warnings or {}) do
		if w == "WRONG_PRIMARY" or w == "ARMOR_LOW" then return true end
	end
	return false
end

local function matchesSearch(page, name)
	local search = page.search
	if not search or search == "" then return true end
	return name and string.find(string.lower(name), search, 1, true) and true or false
end

-- Prepara las filas de botín (enlace, comparación y filtros)
local function makeRows(page, ctx, list, bossEntry, rows, seenIds)
	local mine = page.mine
	for _, e in ipairs(list) do
		if not (seenIds and seenIds[e.id]) then
			local link = e.link or W.ItemLink(e.id)
			local inst = API.GetItemInstant(e.id)
			local r = { e = e, id = e.id, link = link, icon = e.icon or (inst and inst.icon), boss = bossEntry }
			r.equippable = inst and inst.equipLoc and inst.equipLoc ~= "" and inst.equipLoc ~= "INVTYPE_NON_EQUIP_IGNORE"
			if link then
				local name, _, q = API.GetItemInfo(link)
				r.name, r.quality = name or e.name, q or e.quality
				if r.equippable then
					r.res = ns.CompareCached(link, ctx)
					r.verdict = ns.Verdict(r.res)
				end
			else
				r.name, r.pending = e.name, true
			end
			local keep = true
			if mine and (not r.equippable or blocked(r.res) or (r.res and r.res.status == "ok" and (r.res.newScore or 0) <= 0)) then keep = false end
			if keep then keep = matchesSearch(page, r.name) end
			if keep then
				rows[#rows + 1] = r
				if seenIds then seenIds[e.id] = true end
			end
		end
	end
end

local function lootRows(page, ctx)
	local rows = {}
	if not page.inst then return rows end
	if page.boss == UPGRADES then
		local all, seen = {}, {}
		for _, b in ipairs(Loot:GetBosses(page.inst)) do
			makeRows(page, ctx, (Loot:GetLoot(b, page.diff)), b, all, seen)
		end
		for _, r in ipairs(all) do
			if (r.verdict == "UP" or r.verdict == "EMPTY") and not blocked(r.res) then rows[#rows + 1] = r end
		end
		table.sort(rows, function(a, b)
			local pa = a.res.zeroOld and 999 or (a.res.pct or 999)
			local pb = b.res.zeroOld and 999 or (b.res.pct or 999)
			return pa > pb
		end)
	elseif page.boss then
		makeRows(page, ctx, (Loot:GetLoot(page.boss, page.diff)), nil, rows)
	end
	return rows
end

-- Filas del plan para una ranura
local function planRows(page)
	local rows = {}
	local list = page.plan and page.plan.bySlot[page.planSlot] or {}
	for _, p in ipairs(list) do
		if matchesSearch(page, p.s.name) then
			local where = Loot:BossLabel(p.boss) .. " · " .. Loot:InstanceLabel(p.inst) .. ((p.diff == 2 and not p.boss.ej) and (" (" .. ns.L.HEROIC .. ")") or "")
			rows[#rows + 1] = {
				id = p.id, link = p.link, icon = p.s.icon, name = p.s.name, quality = p.s.quality, e = p.e, boss = p.boss,
				res = { status = "ok", pct = p.s.pct, zeroOld = p.s.zero }, verdict = p.s.verdict, subText = where,
			}
		end
	end
	return rows
end

-- Filas de la lista de deseos
local function wishRows(page, ctx)
	local rows = {}
	for _, w in ipairs(Plan:WishItems()) do
		local info = API.GetItemInstant(w.id)
		local r = { id = w.id, link = w.link, icon = info and info.icon, pending = not w.link }
		if w.link then
			local name, _, q = API.GetItemInfo(w.link)
			r.name, r.quality = name, q
			if info and info.equipLoc and info.equipLoc ~= "" then
				r.res = ns.CompareCached(w.link, ctx)
				r.verdict = ns.Verdict(r.res)
			end
		end
		r.subText = w.src and ((w.src.boss or "?") .. " · " .. (w.src.inst or "")) or ns.L.UNKNOWN_SOURCE
		r.chanceText = w.src and w.src.text or ""
		if matchesSearch(page, r.name) then rows[#rows + 1] = r end
	end
	return rows
end

local function chanceColor(e)
	if not e then return COL.grey end
	if e.kind == "db" then return COL.white end
	if e.kind == "seen" then return COL.accent end
	return COL.grey
end

---------------------------------------------------------------------------
-- Construcción
---------------------------------------------------------------------------
local function build(page)
	local L = ns.L
	local H = UI.CONTENT_H

	-- Barra superior: temporada (diario), dificultad, filtro y búsqueda
	local bar = CreateFrame("Frame", nil, page)
	bar:SetPoint("TOPLEFT")
	bar:SetPoint("TOPRIGHT")
	bar:SetHeight(22)
	page.bar = bar
	local bar2 = CreateFrame("Frame", nil, page)
	bar2:SetPoint("TOPLEFT", bar, "BOTTOMLEFT", 0, -4)
	bar2:SetPoint("TOPRIGHT", bar, "BOTTOMRIGHT", 0, -4)
	bar2:SetHeight(22)

	local tierPrev = W.Button(bar, "<", 22, 20)
	tierPrev:SetPoint("LEFT", 0, 0)
	local tierText = W.Text(bar, 12, COL.gold)
	tierText:SetPoint("LEFT", tierPrev, "RIGHT", 6, 0)
	tierText:SetWidth(130)
	local tierNext = W.Button(bar, ">", 22, 20)
	tierNext:SetPoint("LEFT", tierText, "RIGHT", 4, 0)
	local function shiftTier(d)
		local tiers = Loot:Tiers() or {}
		if #tiers == 0 then return end
		page.tier = ns.Clamp((page.tier or #tiers) + d, 1, #tiers)
		page.inst, page.boss, page.special = nil, nil, nil
		UI:Refresh()
	end
	tierPrev:SetScript("OnClick", function() shiftTier(-1) end)
	tierNext:SetScript("OnClick", function() shiftTier(1) end)
	page.tierWidgets = { tierPrev, tierText, tierNext }
	page.tierText = tierText

	page.diffChips = {}

	local search = CreateFrame("EditBox", nil, bar2, "InputBoxTemplate")
	search:SetSize(170, 20)
	search:SetPoint("RIGHT", bar2, "RIGHT", -4, 0)
	search:SetAutoFocus(false)
	search:SetScript("OnTextChanged", function(self)
		page.search = string.lower(self:GetText() or "")
		page:RefreshLoot()
	end)
	search:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
	search:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
	local sl = W.Text(bar2, 11, COL.grey, "RIGHT")
	sl:SetPoint("RIGHT", search, "LEFT", -8, 0)
	sl:SetText(L.SEARCH)

	local mine = W.Check(bar2, L.ONLY_FOR_ME, function(v)
		page.mine = v
		if ns.db then ns.db.lootMine = v end
		page:RefreshLoot()
	end)
	mine:SetPoint("LEFT", bar2, "LEFT", 0, 0)
	page.mineCheck = mine
	page.mine = ns.db and ns.db.lootMine or false

	-- Columna 1: "Para ti" + instancias
	local listH = H - BAR_H - 20
	page.instList = W.List(page, COL1, listH, 22, function(list)
		local r = W.Row(list)
		r.icon = r:CreateTexture(nil, "ARTWORK")
		r.icon:SetSize(14, 14)
		r.icon:SetPoint("LEFT", 4, 0)
		r.text = W.Text(r, 12, COL.white)
		r.text:SetPoint("LEFT", 6, 0)
		r.text:SetWidth(COL1 - 60)
		r.info = W.Text(r, 10, COL.grey, "RIGHT")
		r.info:SetPoint("RIGHT", -4, 0)
		r:SetScript("OnClick", function(self)
			local item = self.item
			if item.header then return end
			if item.special then
				page.special, page.inst, page.boss = item.special, nil, nil
			else
				page.special = nil
				page.inst, page.boss = item, nil
				page.diff = Loot:DefaultDifficulty(item)
			end
			UI:Refresh()
		end)
		return r
	end, function(r, item)
		r.item = item
		r.icon:Hide()
		r.text:ClearAllPoints()
		r.text:SetPoint("LEFT", 6, 0)
		if item.header then
			r.text:SetText(item.header)
			W.SetColor(r.text, COL.gold)
			r.info:SetText("")
			r:SetSelected(false)
			r:EnableMouse(false)
			return
		end
		r:EnableMouse(true)
		if item.special then
			r.icon:SetTexture(item.special == "WISH" and TEX_STAR or W.TEX_UP)
			r.icon:SetDesaturated(item.special ~= "WISH")
			if item.special == "WISH" then r.icon:SetVertexColor(1, 1, 1) else r.icon:SetVertexColor(0.3, 1, 0.35) end
			r.icon:Show()
			r.text:ClearAllPoints()
			r.text:SetPoint("LEFT", r.icon, "RIGHT", 4, 0)
			r.text:SetText(item.special == "WISH" and L.WISHLIST or L.PLAN)
			W.SetColor(r.text, item.special == "WISH" and COL.gold or COL.good)
			r.info:SetText(item.special == "WISH" and tostring(Plan:WishCount()) or "")
			r:SetSelected(page.special == item.special)
			return
		end
		r.text:SetText(Loot:InstanceLabel(item))
		W.SetColor(r.text, item.forYou and COL.good or COL.white)
		r.info:SetText(item.lvMin and item.lvMin > 0 and (item.lvMin .. "-" .. item.lvMax) or (item.size and (item.size .. "") or ""))
		r:SetSelected(not page.special and item == page.inst)
	end)
	page.instList:SetPoint("TOPLEFT", page, "TOPLEFT", 0, -BAR_H)
	local sep1 = W.Solid(page, "ARTWORK", COL.line)
	sep1:SetPoint("TOPLEFT", page.instList, "TOPRIGHT", 3, 0)
	sep1:SetSize(1, listH)

	-- Columna 2: jefes (o ranuras en el plan)
	page.bossList = W.List(page, COL2, listH, 22, function(list)
		local r = W.Row(list)
		r.text = W.Text(r, 12, COL.white)
		r.text:SetPoint("LEFT", 6, 0)
		r.text:SetWidth(COL2 - 64)
		r.info = W.Text(r, 11, COL.good, "RIGHT")
		r.info:SetPoint("RIGHT", -4, 0)
		r.info:SetWidth(56)
		r:SetScript("OnClick", function(self)
			local item = self.item
			if item.slot then
				page.planSlot = item.slot
			elseif item.wishAll then
				return
			else
				page.boss = item.upgrades and UPGRADES or item
			end
			page:RefreshBosses()
			page:RefreshLoot()
		end)
		return r
	end, function(r, item)
		r.item = item
		r.info:SetText("")
		if item.slot then
			r.text:SetText(ns.SlotName(item.slot))
			local best = item.best
			if best then
				W.SetColor(r.text, COL.white)
				r.info:SetText(best.s.zero and L.NEW or ("+" .. ns.Fmt(best.s.pct or 0, 1) .. "%"))
			else
				W.SetColor(r.text, COL.dim)
				r.info:SetText(ns.C("grey", "-"))
			end
			r:SetSelected(page.planSlot == item.slot)
		elseif item.wishAll then
			r.text:SetText(L.ALL .. " (" .. Plan:WishCount() .. ")")
			W.SetColor(r.text, COL.gold)
			r:SetSelected(true)
		elseif item.upgrades then
			r.text:SetText(L.UPGRADES_FOR_YOU)
			W.SetColor(r.text, COL.good)
			r:SetSelected(page.boss == UPGRADES)
		else
			r.text:SetText(Loot:BossLabel(item))
			W.SetColor(r.text, COL.white)
			r:SetSelected(page.boss == item)
		end
	end)
	page.bossList:SetPoint("TOPLEFT", page.instList, "TOPRIGHT", 8, 0)
	local sep2 = W.Solid(page, "ARTWORK", COL.line)
	sep2:SetPoint("TOPLEFT", page.bossList, "TOPRIGHT", 3, 0)
	sep2:SetSize(1, listH)

	-- Columna 3: botín
	local lootW = UI.CONTENT_W - COL1 - COL2 - 20
	local head = W.Text(page, 14, COL.gold)
	head:SetPoint("TOPLEFT", page.bossList, "TOPRIGHT", 12, 0)
	head:SetWidth(lootW - 10)
	page.lootHead = head
	local headSub = W.Text(page, 11, COL.grey)
	headSub:SetPoint("TOPLEFT", head, "BOTTOMLEFT", 0, -2)
	headSub:SetWidth(lootW - 10)
	page.lootSub = headSub
	page.lootList = W.List(page, lootW, listH - 36, 30, function(list)
		local r = W.Row(list)
		r:RegisterForClicks("LeftButtonUp", "RightButtonUp")
		r.iconTex = r:CreateTexture(nil, "ARTWORK")
		r.iconTex:SetSize(26, 26)
		r.iconTex:SetPoint("LEFT", 2, 0)
		r.iconTex:SetTexCoord(0.07, 0.93, 0.07, 0.93)
		r.star = r:CreateTexture(nil, "OVERLAY")
		r.star:SetSize(13, 13)
		r.star:SetPoint("TOPLEFT", r.iconTex, "TOPLEFT", -3, 3)
		r.star:SetTexture(TEX_STAR)
		r.name = W.Text(r, 12, COL.white)
		r.name:SetPoint("TOPLEFT", r.iconTex, "TOPRIGHT", 6, -1)
		r.name:SetWidth(lootW - 140)
		r.sub = W.Text(r, 10, COL.grey)
		r.sub:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -2)
		r.sub:SetWidth(lootW - 140)
		r.verdict = W.Text(r, 12, COL.white, "RIGHT")
		r.verdict:SetPoint("RIGHT", -6, 0)
		r.verdict:SetWidth(58)
		r.chance = W.Text(r, 12, COL.white, "RIGHT")
		r.chance:SetPoint("RIGHT", r.verdict, "LEFT", -4, 0)
		r.chance:SetWidth(54)
		r:SetScript("OnEnter", function(self)
			local it = self.item
			W.ShowItemTooltip(self, it.link, it.id)
			local e = it.e
			if e and e.kind == "db" then
				GameTooltip:AddLine(string.format(L.CHANCE_DB, Loot.ChanceText(e)), 0.9, 0.9, 0.9)
			elseif e and e.kind == "seen" then
				GameTooltip:AddLine(string.format(L.CHANCE_SEEN, e.seen or 0, e.kills or 0), 0.4, 0.75, 1)
			elseif e and e.n and e.n > 0 then
				GameTooltip:AddLine(string.format(L.CHANCE_EST, e.n), 0.7, 0.7, 0.7, true)
			end
			if it.boss then GameTooltip:AddLine(L.DROPS_FROM .. " " .. Loot:BossLabel(it.boss), 1, 0.82, 0) end
			GameTooltip:AddLine(Plan:IsWished(it.id) and L.RIGHT_CLICK_UNWISH or L.RIGHT_CLICK_WISH, 0.6, 0.6, 0.6)
			GameTooltip:Show()
		end)
		r:SetScript("OnLeave", function() GameTooltip:Hide() end)
		r:SetScript("OnClick", function(self, button)
			if button == "RightButton" then
				local added = Plan:ToggleWish(self.item.id)
				if added ~= nil then
					ns.Print(string.format(added and L.WISH_ADDED or L.WISH_REMOVED, self.item.link or ("item:" .. self.item.id)))
				end
				UI:Refresh()
				return
			end
			W.HandleItemClick(self.item.link)
		end)
		return r
	end, function(r, it)
		r.item = it
		r.iconTex:SetTexture(it.icon or W.TEX_QUESTION)
		if Plan:IsWished(it.id) then r.star:Show() else r.star:Hide() end
		r.name:SetText(it.name or ("item " .. it.id))
		r.name:SetTextColor(W.QualityColor(it.quality))
		local sub = it.subText
		if not sub then
			if it.boss then
				sub = Loot:BossLabel(it.boss)
			elseif it.res and it.res.status == "ok" and it.res.slot then
				sub = ns.SlotName(it.res.slot)
			elseif it.e and it.e.observed then
				sub = L.OBSERVED
			end
			if it.e and it.e.observed and it.boss then sub = sub .. " · " .. L.OBSERVED end
		end
		r.sub:SetText(sub or "")
		r.chance:SetText(it.chanceText or (it.e and Loot.ChanceText(it.e)) or "")
		W.SetColor(r.chance, chanceColor(it.e))
		if it.pending then
			r.verdict:SetText(ns.C("grey", "..."))
		elseif it.res and it.res.unusable then
			r.verdict:SetText(ns.ICON_NO)
		elseif it.verdict and VERDICT[it.verdict] then
			r.verdict:SetText(VERDICT[it.verdict](it))
		else
			r.verdict:SetText("")
		end
	end)
	page.lootList:SetPoint("TOPLEFT", headSub, "BOTTOMLEFT", -2, -8)

	local legend = W.Text(page, 10, COL.dim)
	legend:SetPoint("BOTTOMLEFT", page, "BOTTOMLEFT", 0, 0)
	legend:SetWidth(UI.CONTENT_W)
	page.legend = legend

	page.msg = W.Text(page, 12, COL.warn, "CENTER")
	page.msg:SetPoint("CENTER", page.lootList, "CENTER", 0, 0)
	page.msg:SetWidth(lootW - 20)
	if page.msg.SetWordWrap then page.msg:SetWordWrap(true) end

	function page:RefreshBosses()
		if self.special == "PLAN" then
			local data = {}
			for _, s in ipairs(Plan.SLOT_ORDER) do
				if s ~= 18 or ns.HasRangedSlot() then
					local list = self.plan and self.plan.bySlot[s]
					data[#data + 1] = { slot = s, best = list and list[1] }
				end
			end
			self.bossList:SetData(data, true)
			return
		elseif self.special == "WISH" then
			self.bossList:SetData({ { wishAll = true } }, true)
			return
		end
		if not self.inst then self.bossList:SetData({}) return end
		local data = { { upgrades = true } }
		for _, b in ipairs(Loot:GetBosses(self.inst)) do data[#data + 1] = b end
		self.bossList:SetData(data, true)
	end

	function page:RefreshLoot()
		local L2 = ns.L
		local ctx = UI:Context()
		if not ctx then return end
		self.msg:SetText("")
		if self.special == "PLAN" then
			local slot = self.planSlot or 1
			self.lootHead:SetText(L2.PLAN .. ": " .. ns.SlotName(slot))
			local rows = planRows(self)
			local p = self.plan or { pending = 0, scanned = 0 }
			self.lootSub:SetText(string.format(L2.PLAN_SUB, p.scanned or 0) .. ((p.pending or 0) > 0 and ("  ·  " .. L2.LOADING) or ""))
			self.lootList:SetData(rows, true)
			if #rows == 0 then self.msg:SetText((p.pending or 0) > 0 and L2.PLAN_LOADING or L2.PLAN_NONE) end
			return
		elseif self.special == "WISH" then
			self.lootHead:SetText(L2.WISHLIST)
			local rows = wishRows(self, ctx)
			self.lootSub:SetText(string.format(L2.N_ITEMS, #rows))
			self.lootList:SetData(rows, true)
			if #rows == 0 then self.msg:SetText(L2.WISH_EMPTY) end
			return
		end
		if not self.inst then
			self.lootHead:SetText("")
			self.lootSub:SetText("")
			self.lootList:SetData({})
			return
		end
		if self.boss == UPGRADES then
			self.lootHead:SetText(L2.UPGRADES_FOR_YOU)
		elseif self.boss then
			self.lootHead:SetText(Loot:BossLabel(self.boss))
		else
			self.lootHead:SetText(Loot:InstanceLabel(self.inst))
		end
		local rows = lootRows(self, ctx)
		local pending = 0
		for _, r in ipairs(rows) do if r.pending then pending = pending + 1 end end
		self.lootSub:SetText(Loot:InstanceLabel(self.inst) .. "  ·  " .. string.format(L2.N_ITEMS, #rows)
			.. (pending > 0 and ("  ·  " .. L2.LOADING) or ""))
		self.lootList:SetData(rows, true)
		if #rows == 0 then
			self.msg:SetText((self.boss and (self.boss == UPGRADES and L2.NO_UPGRADES_HERE or L2.NOTHING_FOR_YOU)) or L2.PICK_BOSS)
		end
	end
end

---------------------------------------------------------------------------
-- Refresco
---------------------------------------------------------------------------
local function instanceData(page, ctx)
	local L = ns.L
	local mode = Loot:Mode()
	local list = Loot:GetInstances(page.tier) or {}
	local level = ctx.level
	local data = { { header = L.FOR_YOU }, { special = "PLAN" }, { special = "WISH" } }
	local lastGroup
	local multiSet = false
	for _, e in ipairs(list) do if e.prio and e.prio > 1 then multiSet = true end end
	for _, e in ipairs(list) do
		local group = e.observed and 0 or ((e.prio or 1) * 10 + (e.isRaid and 0 or 1))
		if group ~= lastGroup then
			local label = e.isRaid and L.RAIDS or L.DUNGEONS
			if e.observed then
				label = L.DISCOVERED
			elseif multiSet then
				label = label .. " · " .. ((e.prio == 1) and "TBC" or "Classic")
			end
			data[#data + 1] = { header = label }
			lastGroup = group
		end
		if mode == "STATIC" then
			e.forYou = e.lvMin and e.lvMin > 0 and level >= e.lvMin - 2 and level <= e.lvMax + 2
		end
		data[#data + 1] = e
	end
	return data, #list
end

local function refreshDiffChips(page)
	for _, c in ipairs(page.diffChips) do c:Hide() end
	if not page.inst or page.special then return end
	local diffs = Loot:GetDifficulties(page.inst)
	local anchor = page.tierWidgets[1]:IsShown() and page.tierWidgets[3] or nil
	local x = anchor and 12 or 0
	for i, d in ipairs(diffs) do
		local c = page.diffChips[i]
		if not c then
			c = W.Chip(page.bar, "")
			page.diffChips[i] = c
		end
		c.text:SetText(d.name)
		c:SetWidth(math.max(28, c.text:GetStringWidth() + 16))
		c:ClearAllPoints()
		if anchor then c:SetPoint("LEFT", anchor, "RIGHT", x, 0) else c:SetPoint("LEFT", page.bar, "LEFT", x, 0) end
		x = x + c:GetWidth() + 4
		c:SetActive(page.diff == d.id)
		c:SetScript("OnClick", function()
			page.diff = d.id
			refreshDiffChips(page)
			page:RefreshLoot()
		end)
		c:Show()
	end
end

local function refresh(page, ctx)
	local L = ns.L
	local mode = Loot:Mode()
	page.mineCheck:SetChecked(page.mine and true or false)
	if not mode then
		for _, w in ipairs(page.tierWidgets) do w:Hide() end
		page.instList:SetData({})
		page.bossList:SetData({})
		page.lootList:SetData({})
		page.lootHead:SetText("")
		page.lootSub:SetText("")
		page.msg:SetText(L.NO_LOOT_DATA)
		page.legend:SetText("")
		return
	end
	if mode == "EJ" then
		local tiers = Loot:Tiers() or {}
		page.tier = page.tier or #tiers
		for _, w in ipairs(page.tierWidgets) do w:Show() end
		local t = tiers[page.tier]
		page.tierText:SetText(t and t.name or "")
		page.legend:SetText(L.LEGEND_EJ)
	else
		for _, w in ipairs(page.tierWidgets) do w:Hide() end
		page.legend:SetText(L.LEGEND_STATIC)
	end
	-- Desde la pestaña Equipo (clic en una ranura): abrir el plan de esa ranura
	if UI.pendingPlanSlot then
		page.special = "PLAN"
		page.planSlot = (UI.pendingPlanSlot ~= 0) and UI.pendingPlanSlot or nil -- 0 = la primera ranura con mejora
		UI.pendingPlanSlot = nil
	end
	local data, nInst = instanceData(page, ctx)
	-- Selección por defecto: la primera instancia recomendada para tu nivel (o la primera)
	if not page.inst and not page.special then
		local first, best
		for _, e in ipairs(data) do
			if not e.header and not e.special then
				first = first or e
				if e.forYou and not best then best = e end
			end
		end
		page.inst = best or first
		if page.inst then page.diff = Loot:DefaultDifficulty(page.inst) end
	end
	if page.inst and not page.boss then page.boss = UPGRADES end
	if page.special == "PLAN" then
		local bySlot, pending, scanned = Plan:Compute(ctx)
		page.plan = { bySlot = bySlot, pending = pending, scanned = scanned }
		if not page.planSlot then
			for _, s in ipairs(Plan.SLOT_ORDER) do
				if bySlot[s] then page.planSlot = s break end
			end
			page.planSlot = page.planSlot or 1
		end
	end
	page.instList:SetData(data, true)
	refreshDiffChips(page)
	page:RefreshBosses()
	page:RefreshLoot()
	if mode == "EJ" and EncounterJournal and EncounterJournal.IsShown and EncounterJournal:IsShown() then
		page.msg:SetText(L.CLOSE_JOURNAL)
	elseif nInst == 0 and not page.special then
		page.msg:SetText(L.NO_LOOT_DATA)
	end
end

UI:RegisterTab("BOSSES", build, refresh)
