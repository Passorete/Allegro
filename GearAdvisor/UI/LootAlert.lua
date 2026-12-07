-- GearAdvisor - UI/LootAlert.lua
-- Aviso de botín: cuando ves caer (ventana de botín o tirada de grupo) una mejora para tu
-- especialización, para otra de tus especializaciones o un objeto de tu lista de deseos.
-- Solo informa: nunca tira ni recoge nada por ti.
local _, TS = ...; local ns = TS.GA
local W, API = ns.W, ns.API

local Alert = {}
ns.LootAlert = Alert

local MAX_ROWS = 4
local SHOW_SECONDS = 14
local recent = {} -- [enlace] = momento del último aviso (sin repetir en 60 s)

local TEX_STAR = "Interface\\TargetingFrame\\UI-RaidTargetingIcon_1"
local TEX_DICE = "Interface\\Buttons\\UI-GroupLoot-Dice-Up"

local function now() return GetTime and GetTime() or 0 end

local function blocked(res)
	if res.unusable then return true end
	for _, w in ipairs(res.warnings or {}) do
		if w == "WRONG_PRIMARY" or w == "ARMOR_LOW" then return true end
	end
	return false
end

-- ¿Merece aviso? Devuelve { text, color, wished } o nil
function Alert:Evaluate(link)
	if type(link) ~= "string" or ns.IsSecret(link) then return nil end
	local L = ns.L
	local itemID = tonumber(string.match(link, "item:(%d+)"))
	local wished = ns.Plan and ns.Plan:IsWished(itemID)
	local ctx = ns:GetContext()
	if not ctx then return nil end
	local res = ns.CompareCached(link, ctx)
	if wished then
		return { text = L.ALERT_WISH, color = W.COL.gold, wished = true }
	end
	if not res or res.status ~= "ok" then return nil end
	local v = ns.Verdict(res)
	if (v == "UP" or v == "EMPTY") and not blocked(res) and not res.uncertain then
		local pct = (v == "EMPTY" or res.zeroOld) and L.NEW or ("+" .. ns.Fmt(res.pct or 0, 1) .. "%")
		return { text = string.format(L.ALERT_UP, pct), color = W.COL.good }
	end
	if res.unusable then return nil end -- tu clase no puede usarlo: tampoco sirve a tus otras especializaciones
	-- Mejora para otra de tus especializaciones (útil para la segunda especialización)
	for _, key in ipairs(ns:GetClassSpecs()) do
		if key ~= ctx.specKey then
			local c2 = ns:GetContext(key)
			local r2 = c2 and ns.CompareCached(link, c2)
			local v2 = ns.Verdict(r2)
			if (v2 == "UP" or v2 == "EMPTY") and not blocked(r2) and not r2.uncertain then
				local pct = (v2 == "EMPTY" or r2.zeroOld) and L.NEW or ("+" .. ns.Fmt(r2.pct or 0, 1) .. "%")
				return { text = string.format(L.ALERT_OFFSPEC, ns.SpecDisplayName(key), pct), color = W.COL.accent }
			end
		end
	end
	return nil
end

local function create()
	local L = ns.L
	local f = CreateFrame("Frame", "GearAdvisorLootAlert", UIParent)
	f:SetSize(300, 40)
	f:SetFrameStrata("HIGH")
	f:SetClampedToScreen(true)
	f:SetMovable(true)
	f:EnableMouse(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", function(self) self:StartMoving() end)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		local p, _, rp, x, y = self:GetPoint()
		if ns.db then ns.db.alertPos = { p, rp, x, y } end
	end)
	local pos = ns.db and ns.db.alertPos
	if pos then f:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4]) else f:SetPoint("TOP", UIParent, "TOP", 0, -150) end
	W.Fill(f, { 0.04, 0.04, 0.06, 0.95 })
	W.Border(f, { 1, 0.82, 0.2, 0.7 })
	f.icon = f:CreateTexture(nil, "ARTWORK")
	f.icon:SetSize(16, 16)
	f.icon:SetPoint("TOPLEFT", 8, -6)
	f.title = W.Text(f, 13, W.COL.gold, "LEFT", "OUTLINE")
	f.title:SetPoint("LEFT", f.icon, "RIGHT", 6, 0)
	f.title:SetText(L.ALERT_TITLE)
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", 3, 3)
	close:SetSize(24, 24)
	close:SetScript("OnClick", function() f:Hide() end)
	f.rows = {}
	for i = 1, MAX_ROWS do
		local r = W.Row(f)
		r:SetHeight(30)
		r:SetPoint("TOPLEFT", f, "TOPLEFT", 6, -26 - (i - 1) * 32)
		r:SetPoint("RIGHT", f, "RIGHT", -6, 0)
		r.icon = W.Icon(r, 26)
		r.icon:SetPoint("LEFT", 2, 0)
		r.icon:EnableMouse(false)
		r.star = r:CreateTexture(nil, "OVERLAY")
		r.star:SetSize(14, 14)
		r.star:SetPoint("TOPLEFT", r.icon, "TOPLEFT", -4, 4)
		r.star:SetTexture(TEX_STAR)
		r.name = W.Text(r, 12, W.COL.white)
		r.name:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", 6, -1)
		r.name:SetWidth(240)
		r.text = W.Text(r, 11, W.COL.good)
		r.text:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -2)
		r.text:SetWidth(240)
		r:SetScript("OnEnter", function(self) if self.link then W.ShowItemTooltip(self, self.link) end end)
		r:SetScript("OnLeave", function() GameTooltip:Hide() end)
		r:SetScript("OnClick", function(self) W.HandleItemClick(self.link) end)
		r:Hide()
		f.rows[i] = r
	end
	f:Hide()
	Alert.frame = f
	return f
end

-- Muestra los avisos: entries = { { link, info, roll } }
function Alert:Show(entries)
	if #entries == 0 then return end
	local f = self.frame or create()
	for i, r in ipairs(f.rows) do
		local e = entries[i]
		if e then
			local name, _, q, _, _, _, _, _, _, icon = API.GetItemInfo(e.link)
			r.link = e.link
			r.icon.icon:SetTexture(icon or W.TEX_QUESTION)
			W.SetQuality(r.icon, q)
			r.name:SetText(name or e.link)
			r.name:SetTextColor(W.QualityColor(q))
			r.text:SetText(e.info.text)
			W.SetColor(r.text, e.info.color)
			if e.info.wished then r.star:Show() else r.star:Hide() end
			r:Show()
		else
			r:Hide()
		end
	end
	local n = math.min(#entries, MAX_ROWS)
	f:SetHeight(30 + n * 32)
	local roll = false
	for _, e in ipairs(entries) do if e.roll then roll = true end end
	f.icon:SetTexture(roll and TEX_DICE or TEX_STAR)
	f:Show()
	local token = {}
	f.token = token
	API.After(SHOW_SECONDS, function() if f.token == token and not f:IsMouseOver() then f:Hide() end end)
	-- También en el chat (historial)
	for _, e in ipairs(entries) do ns.Print(e.link .. " " .. e.info.text) end
end

-- Revisa una lista de enlaces y avisa de los que interesan
function Alert:Check(links, roll)
	if not ns.db or ns.db.lootAlerts == false then return end
	local t = now()
	local entries = {}
	for _, link in ipairs(links) do
		if not recent[link] or t - recent[link] > 60 then
			local info = self:Evaluate(link)
			if info then
				recent[link] = t
				entries[#entries + 1] = { link = link, info = info, roll = roll }
			end
		end
	end
	-- Lista de deseos primero
	table.sort(entries, function(a, b) return (a.info.wished and 1 or 0) > (b.info.wished and 1 or 0) end)
	self:Show(entries)
end

ns:RegisterEvent("LOOT_OPENED", function()
	if not GetNumLootItems or not GetLootSlotLink then return end
	local links = {}
	for slot = 1, tonumber(ns.Safe(GetNumLootItems)) or 0 do
		local link = ns.Safe(GetLootSlotLink, slot)
		if type(link) == "string" and string.find(link, "|Hitem:", 1, true) then links[#links + 1] = link end
	end
	ns.Safe(Alert.Check, Alert, links, false)
end)

ns:RegisterEvent("START_LOOT_ROLL", function(_, rollID)
	if not GetLootRollItemLink then return end
	local link = ns.Safe(GetLootRollItemLink, rollID)
	if type(link) == "string" then ns.Safe(Alert.Check, Alert, { link }, true) end
end)
