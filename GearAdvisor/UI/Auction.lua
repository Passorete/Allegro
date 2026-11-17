-- GearAdvisor - UI/Auction.lua
-- Casa de subastas: panel pegado a su ventana que lee los resultados de tu búsqueda y los ordena
-- de mejor a peor para tu especialización, con el precio. Lee los resultados con la API del juego
-- (ventana moderna: C_AuctionHouse; ventana clásica: GetAuctionItemLink), sin tocar sus botones.
local _, TS = ...; local ns = TS.GA
local API = ns.API

local AH = {}
ns.Auction = AH

local MAX_SCAN, PAGE_SIZE = 2000, 12
local QUI, frame
local lastItemKey
local pending = false
AH.page = 1
-- Subasta clásica: cada página de la subasta llega por separado; se acumulan las de la misma búsqueda
local classicSeen, classicList = {}, {}

local function Num(v)
	if math.abs(v) >= 100 then return string.format("%d", v + 0.5) end
	return string.format("%.1f", v)
end
local function Coins(v)
	if not v or v <= 0 then return "" end
	return TS.Money(v)
end

-- Resultados visibles ahora mismo: { { link, price }, ... }
function AH:Results()
	local out = {}
	local C = _G.C_AuctionHouse
	if C and C.GetBrowseResults then
		-- lista de una búsqueda concreta (enlaces reales, con su sufijo aleatorio)
		if lastItemKey and C.GetNumItemSearchResults and C.GetItemSearchResultInfo then
			local n = ns.Safe(C.GetNumItemSearchResults, lastItemKey) or 0
			for i = 1, math.min(n, MAX_SCAN) do
				local info = ns.Safe(C.GetItemSearchResultInfo, lastItemKey, i)
				if type(info) == "table" and info.itemLink then
					out[#out + 1] = { link = info.itemLink, price = info.buyoutAmount or info.bidAmount }
				end
			end
		end
		local list = ns.Safe(C.GetBrowseResults)
		if type(list) == "table" then
			for i = 1, math.min(#list, MAX_SCAN) do
				local r = list[i]
				local key = type(r) == "table" and r.itemKey
				if key and key.itemID then
					out[#out + 1] = { link = "item:" .. key.itemID, price = r.minPrice }
				end
			end
		end
	elseif _G.GetNumAuctionItems and _G.GetAuctionItemLink then
		local n = ns.Safe(_G.GetNumAuctionItems, "list") or 0
		for i = 1, n do
			local link = ns.Safe(_G.GetAuctionItemLink, "list", i)
			if link and #classicList < MAX_SCAN then
				local price
				if _G.GetAuctionItemInfo then
					local _, _, _, _, _, _, _, minBid, _, buyout = ns.Safe(_G.GetAuctionItemInfo, "list", i)
					price = (buyout and buyout > 0) and buyout or minBid
				end
				local key = link .. ":" .. tostring(price)
				if not classicSeen[key] then
					classicSeen[key] = true
					classicList[#classicList + 1] = { link = link, price = price }
				end
			end
		end
		for _, r in ipairs(classicList) do out[#out + 1] = r end
	end
	return out
end

-- Filas ordenadas de mejor a peor (un objeto repetido cuenta una vez, al precio más bajo).
-- Devuelve filas, objetos que aún cargan
function AH:Ranked()
	local ctx = ns:GetContext()
	local byKey, rows, loading = {}, {}, 0
	if not ctx then return rows, 0 end
	for _, r in ipairs(self:Results()) do
		local key = r.link:match("item:[%-%d:]+") or r.link
		local row = byKey[key]
		if row then
			if r.price and r.price > 0 and (not row.price or r.price < row.price) then row.price = r.price end
		else
			local ok, res = pcall(ns.CompareItem, ns, r.link, ctx)
			if ok and type(res) == "table" then
				if res.status == "loading" then
					loading = loading + 1
				elseif res.status == "ok" and (not res.unusable or res.unusableLater) and not res.equipped and (res.newScore or 0) > 0 then
					local verdict = ns.Verdict(res)
					row = { link = (res.data and res.data.link) or r.link, price = r.price, score = res.newScore or 0,
						gain = (res.newScore or 0) - (res.oldScore or 0), pct = res.pct, verdict = verdict,
						reqLevel = res.reqLevel, later = res.unusableLater and res.unusableKind,
						laterLevel = res.unusableExtra }
					byKey[key] = row
					rows[#rows + 1] = row
				end
			end
		end
	end
	for _, r in ipairs(rows) do
		r.isNew = (r.verdict == "EMPTY") or (r.pct == nil and r.gain > 0)
	end
	table.sort(rows, function(a, b)
		if a.isNew ~= b.isNew then return a.isNew end
		if a.isNew then
			-- nuevos: el que más vale para ti
			if a.score ~= b.score then return a.score > b.score end
		else
			-- el resto: el que más % mejora lo que llevas
			local pa, pb = a.pct or -math.huge, b.pct or -math.huge
			if pa ~= pb then return pa > pb end
		end
		return (a.price or math.huge) < (b.price or math.huge)
	end)
	return rows, loading
end

local function Row(i)
	local r = frame.rows[i]
	if r then return r end
	r = CreateFrame("Button", nil, frame)
	r:SetHeight(22)
	r:SetPoint("TOPLEFT", 10, frame.top - 30 - (i - 1) * 23)
	r:SetPoint("RIGHT", -10, 0)
	r:RegisterForClicks("LeftButtonUp")
	r.hl = r:CreateTexture(nil, "HIGHLIGHT")
	r.hl:SetAllPoints()
	r.hl:SetColorTexture(1, 1, 1, 0.06)
	r.rank = QUI.Font(r, 12, QUI.C.accent)
	r.rank:SetPoint("LEFT", 4, 0)
	r.rank:SetWidth(22)
	r.icon = r:CreateTexture(nil, "ARTWORK")
	r.icon:SetSize(18, 18)
	r.icon:SetPoint("LEFT", 28, 0)
	r.name = QUI.Font(r, 12, QUI.C.text)
	r.name:SetPoint("LEFT", 52, 0)
	r.name:SetPoint("RIGHT", -170, 0)
	r.name:SetJustifyH("LEFT")
	r.name:SetWordWrap(false)
	r.right = QUI.Font(r, 11, QUI.C.text)
	r.right:SetPoint("RIGHT", -4, 0)
	r.right:SetJustifyH("RIGHT")
	r:SetScript("OnClick", function(self)
		if self.link and TS.Wowhead:CtrlClickLink(self.link) then return end
		if self.link and ns.Upgrades then ns.Upgrades:Open(self.link) end
	end)
	r:SetScript("OnEnter", function(self)
		if not self.link then return end
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetHyperlink(self.link)
		GameTooltip:Show()
	end)
	r:SetScript("OnLeave", function() GameTooltip:Hide() end)
	frame.rows[i] = r
	return r
end

local function Build()
	QUI = TS.QR.UI
	frame = QUI.Window("TempoSuiteAuction", ns.L.AH_TITLE, 430, 150)
	frame.hint = QUI.Font(frame, 11, QUI.C.muted)
	frame.hint:SetPoint("TOPLEFT", 14, frame.top - 8)
	frame.hint:SetPoint("RIGHT", -14, 0)
	frame.hint:SetJustifyH("LEFT")
	frame.rows = {}
	frame.prev = QUI.Button(frame, "<", 34, function() AH.page = AH.page - 1 AH:Refresh() end)
	frame.next = QUI.Button(frame, ">", 34, function() AH.page = AH.page + 1 AH:Refresh() end)
	frame.pageText = QUI.Font(frame, 12, QUI.C.text)
	frame.pageText:SetPoint("BOTTOM", 0, 16)
	frame.prev:SetPoint("RIGHT", frame.pageText, "LEFT", -12, 0)
	frame.next:SetPoint("LEFT", frame.pageText, "RIGHT", 12, 0)
	frame:EnableMouseWheel(true)
	frame:SetScript("OnMouseWheel", function(_, delta) AH.page = AH.page - delta AH:Refresh() end)
	frame:Hide()
end

local function Host()
	local f = _G.AuctionHouseFrame
	if f and f:IsShown() then return f end
	f = _G.AuctionFrame
	if f and f:IsShown() then return f end
	return nil
end

function AH:Refresh()
	if ns.db.auctionPanel == false then
		if frame then frame:Hide() end
		return
	end
	if not frame then Build() end
	local L = ns.L
	local rows, loading = self:Ranked()
	local pages = math.max(1, math.ceil(#rows / PAGE_SIZE))
	self.page = math.max(1, math.min(self.page or 1, pages))
	local first = (self.page - 1) * PAGE_SIZE
	local shown = math.max(0, math.min(PAGE_SIZE, #rows - first))
	for i = 1, shown do
		local idx = first + i
		local d = rows[idx]
		local r = Row(i)
		r.link = d.link
		local name, link, _, _, _, _, _, _, _, icon = TS.API.Call(TS.API.GetItemInfo, d.link)
		r.icon:SetTexture(icon or 134400)
		r.name:SetText(link or name or "...")
		r.rank:SetText((idx == 1 and d.gain > 0) and "|cffE9B520★|r" or (idx .. "."))
		local diff
		if d.isNew then
			diff = "|cff57e06a" .. L.AH_NEW .. " · " .. L.AH_VALUE .. " " .. Num(d.score) .. "|r"
		elseif d.pct then
			local col = d.gain > 0 and "|cff57e06a" or (d.gain < 0 and "|cffff6650" or "|cffd0d0d0")
			diff = col .. string.format("%s%.1f%%", d.pct > 0 and "+" or "", d.pct) .. "|r"
		else
			diff = "|cffd0d0d0" .. L.AH_VALUE .. " " .. Num(d.score) .. "|r"
		end
		if d.reqLevel then diff = diff .. " |cffffc040(" .. string.format(L.AH_LEVEL, d.reqLevel) .. ")|r" end
		if d.later == "LEVEL" then
			diff = diff .. " |cffffc040(" .. string.format(L.AH_LEVEL, tonumber(d.laterLevel) or 40) .. ")|r"
		elseif d.later == "LEARN" then
			diff = diff .. " |cffffc040(" .. L.AH_LEARN .. ")|r"
		end
		r.right:SetText(diff .. "   " .. Coins(d.price))
		r:Show()
	end
	for i = shown + 1, #frame.rows do frame.rows[i]:Hide() end
	if #rows == 0 then
		frame.hint:SetText(loading > 0 and L.AH_LOADING or L.AH_EMPTY)
	else
		frame.hint:SetText(string.format(L.AH_HINT, #rows) .. (loading > 0 and ("  " .. L.AH_LOADING) or ""))
	end
	frame.pageText:SetText(string.format(L.AH_PAGE, self.page, pages))
	frame.prev:SetEnabled(self.page > 1)
	frame.next:SetEnabled(self.page < pages)
	local showPager = pages > 1
	frame.pageText:SetShown(showPager)
	frame.prev:SetShown(showPager)
	frame.next:SetShown(showPager)
	frame:SetHeight(-frame.top + 30 + math.max(shown, 1) * 23 + (showPager and 44 or 14))
	local host = Host()
	if not frame:IsShown() then
		frame:ClearAllPoints()
		if host then frame:SetPoint("TOPLEFT", host, "TOPRIGHT", 6, 0) else frame:SetPoint("CENTER", 320, 80) end
		frame:Show()
	end
	if loading > 0 then self:Queue(1) end
end

-- Búsqueda nueva: vuelta a la primera página (y, en la subasta clásica, se olvidan las páginas de antes)
function AH:NewSearch()
	self.page = 1
	classicSeen, classicList = {}, {}
end

function AH:Queue(delay)
	if pending then return end
	pending = true
	API.After(delay or 0.3, function()
		pending = false
		if AH.open then AH:Refresh() end
	end)
end

local function OnShow()
	AH.open = true
	lastItemKey = nil
	AH:NewSearch()
	AH:Queue(0.2)
end
local function OnClose()
	AH.open = false
	lastItemKey = nil
	if frame then frame:Hide() end
end

ns:RegisterEvent("AUCTION_HOUSE_SHOW", OnShow)
ns:RegisterEvent("AUCTION_HOUSE_CLOSED", OnClose)
for _, ev in ipairs({ "AUCTION_HOUSE_BROWSE_RESULTS_UPDATED", "AUCTION_HOUSE_BROWSE_RESULTS_ADDED", "AUCTION_ITEM_LIST_UPDATE" }) do
	ns:RegisterEvent(ev, function()
		if ev == "AUCTION_HOUSE_BROWSE_RESULTS_UPDATED" then AH:NewSearch() end
		if ev ~= "AUCTION_ITEM_LIST_UPDATE" then lastItemKey = nil end
		if AH.open then AH:Queue() end
	end)
end
ns:RegisterEvent("ITEM_SEARCH_RESULTS_UPDATED", function(_, itemKey)
	if type(itemKey) == "table" then lastItemKey = itemKey end
	if AH.open then AH:Queue() end
end)
ns:RegisterEvent("GET_ITEM_INFO_RECEIVED", function() if AH.open then AH:Queue(0.5) end end)
ns:On("CONTEXT_CHANGED", function() if AH.open then AH:Queue() end end)

-- Subasta clásica: la página 0 de QueryAuctionItems es una búsqueda nueva
if type(_G.QueryAuctionItems) == "function" then
	hooksecurefunc("QueryAuctionItems", function(_, _, _, page)
		if (tonumber(page) or 0) == 0 then AH:NewSearch() end
	end)
end
