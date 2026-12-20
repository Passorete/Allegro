-- GearAdvisor - UI/Upgrades.lua (Allegro)
-- 1) Flecha de mejora sobre los objetos de las bolsas, del vendedor y del botín que mejoran
--    lo que llevas para tu especialización (con la puntuación de GearAdvisor).
-- 2) Ventana "Comparar": dos objetos uno al lado del otro, estadística por estadística, con el
--    peso de cada una y lo que aporta a la puntuación.
-- Abrir la comparación: Ctrl+Alt+clic en un objeto (bolsas, chat, botín...) o /ga comparar.
local _, TS = ...; local ns = TS.GA
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local API = TS.API

local U = {}
ns.Upgrades = U

local cache = {}       -- enlace -> { verdict, pct } (se vacía al cambiar de equipo o de especialización)
local retry = false

local function Enabled() return ns.db and ns.db.bagArrows ~= false end

---------------------------------------------------------------------------
-- ¿Es una mejora?
---------------------------------------------------------------------------
function U:Check(link)
	if not link then return nil end
	local c = cache[link]
	if c then return c.up, c.pct, c.slot end
	local ok, res = pcall(ns.CompareItem, ns, link)
	if not ok or type(res) ~= "table" then return nil end
	if res.status == "loading" then
		-- los datos del objeto aún no han llegado: se vuelve a mirar en un momento
		if not retry then
			retry = true
			API.After(0.6, function() retry = false U:RefreshAll() end)
		end
		return nil
	end
	local up = false
	if res.status == "ok" then
		local v = ns.Verdict(res)
		up = (v == "UP" or v == "EMPTY")
		for _, w in ipairs(res.warnings or {}) do
			if w == "UNUSABLE" or w == "WRONG_PRIMARY" then up = false end
		end
	end
	local slot = res.slot or (res.data and res.data.equipLoc)
	cache[link] = { up = up, pct = res.pct, slot = slot }
	return up, res.pct, slot
end

function U:Wipe() wipe(cache) end

---------------------------------------------------------------------------
-- La flecha sobre un botón de objeto
---------------------------------------------------------------------------
-- best = es la mejor mejora de su ranura entre todo lo que llevas (flecha dorada)
local function Mark(button, link, best)
	if not button then return end
	local up, pct = false, nil
	if link and Enabled() then up, pct = U:Check(link) end
	local m = button.TempoUpgrade
	if not up then
		if m then m:Hide() end
		return
	end
	if not m then
		m = button:CreateTexture(nil, "OVERLAY", nil, 7)
		m:SetTexture(TS.MEDIA .. "levelup")
		m:SetSize(15, 15)
		m:SetPoint("TOPLEFT", button, "TOPLEFT", -2, 2)
		button.TempoUpgrade = m
	end
	-- más grande cuanto mayor es la mejora
	local s = (pct and pct >= 10) and 17 or 14
	m:SetSize(s, s)
	if best then m:SetVertexColor(1, 0.82, 0.25) else m:SetVertexColor(1, 1, 1) end
	button.TempoUpgradeBest = best and true or false
	m:Show()
end
U.Mark = Mark

-- Bolsas: marcos del juego (ContainerFrame1..N y la bolsa combinada de Retail)
local function ButtonBagSlot(frame, button)
	local bag = (button.GetBagID and button:GetBagID()) or (frame.GetID and frame:GetID())
	local slot = button.GetID and button:GetID()
	return bag, slot
end

local function UpdateContainer(frame)
	if not (frame and frame.IsShown and frame:IsShown()) then return end
	local name = frame.GetName and frame:GetName()
	local buttons = {}
	if frame.EnumerateValidItems then
		for _, b in frame:EnumerateValidItems() do buttons[#buttons + 1] = b end
	elseif frame.Items then
		for _, b in ipairs(frame.Items) do buttons[#buttons + 1] = b end
	elseif name then
		for i = 1, 40 do
			local b = _G[name .. "Item" .. i]
			if not b then break end
			buttons[#buttons + 1] = b
		end
	end
	for _, b in ipairs(buttons) do
		if b:IsShown() then
			local bag, slot = ButtonBagSlot(frame, b)
			local link = bag and slot and API.Call(ns.API.GetContainerItemLink, bag, slot)
			Mark(b, link, link and U.bestLinks[link])
		end
	end
end

-- Mejor mejora de cada ranura entre todas las bolsas (para la flecha dorada)
U.bestLinks = {}
function U:ComputeBest()
	wipe(self.bestLinks)
	if not Enabled() then return end
	local bestBySlot = {}
	local lastBag = _G.NUM_TOTAL_EQUIPPED_BAG_SLOTS or NUM_BAG_SLOTS or 4
	for bag = 0, lastBag do
		local n = API.Call(ns.API.GetContainerNumSlots, bag) or 0
		for slot = 1, n do
			local link = API.Call(ns.API.GetContainerItemLink, bag, slot)
			if link then
				local up, pct, where = self:Check(link)
				if up and where then
					local cur = bestBySlot[where]
					local p = pct or 999
					if not cur or p > cur.p then bestBySlot[where] = { link = link, p = p } end
				end
			end
		end
	end
	for _, b in pairs(bestBySlot) do self.bestLinks[b.link] = true end
end

local function ContainerFrames()
	local list = {}
	for i = 1, (NUM_CONTAINER_FRAMES or 13) do
		local f = _G["ContainerFrame" .. i]
		if f then list[#list + 1] = f end
	end
	if _G.ContainerFrameCombinedBags then list[#list + 1] = _G.ContainerFrameCombinedBags end
	return list
end

function U:RefreshBags()
	self:ComputeBest()
	for _, f in ipairs(ContainerFrames()) do UpdateContainer(f) end
end

-- Vendedor
function U:RefreshMerchant()
	local mf = _G.MerchantFrame
	if not (mf and mf:IsShown()) or not GetMerchantItemLink then return end
	local perPage = MERCHANT_ITEMS_PER_PAGE or 10
	local page = mf.page or 1
	for i = 1, perPage do
		local b = _G["MerchantItem" .. i .. "ItemButton"]
		if b then
			local index = (page - 1) * perPage + i
			local link = (mf.selectedTab or 1) == 1 and API.Call(GetMerchantItemLink, index) or nil
			Mark(b, link)
		end
	end
end

-- Botín (ventana clásica de botín: LootButton1..4)
function U:RefreshLoot()
	if not GetLootSlotLink then return end
	for i = 1, (LOOTFRAME_NUMBUTTONS or 4) do
		local b = _G["LootButton" .. i]
		if b then
			local link = b:IsShown() and b.slot and API.Call(GetLootSlotLink, b.slot) or nil
			Mark(b, link)
		end
	end
end

function U:RefreshAll()
	self:RefreshBags()
	self:RefreshMerchant()
	self:RefreshLoot()
end

local hooked = false
function U:Hook()
	if hooked then return end
	hooked = true
	for _, f in ipairs(ContainerFrames()) do
		f:HookScript("OnShow", function(cf) API.After(0, function() U:ComputeBest() UpdateContainer(cf) end) end)
		if f.UpdateItems then hooksecurefunc(f, "UpdateItems", function(cf) U:ComputeBest() UpdateContainer(cf) end) end
	end
	if type(_G.ContainerFrame_Update) == "function" then
		hooksecurefunc("ContainerFrame_Update", function(cf) U:ComputeBest() UpdateContainer(cf) end)
	end
	if type(_G.MerchantFrame_UpdateMerchantInfo) == "function" then
		hooksecurefunc("MerchantFrame_UpdateMerchantInfo", function() U:RefreshMerchant() end)
	end
	if type(_G.LootFrame_Update) == "function" then
		hooksecurefunc("LootFrame_Update", function() U:RefreshLoot() end)
	end
end

---------------------------------------------------------------------------
-- Comparación: lo que hay en cada casilla y la cuenta, compartido por la página Comparar de la
-- ventana única y por la ventana suelta "Comparar objetos"
---------------------------------------------------------------------------
U.sel = { left = nil, right = nil }

-- ¿Se compara en la página de la ventana única (y no en la ventana suelta)?
function U.InShell()
	local S = TS.Shell
	return S ~= nil and S:Enabled() and S:IsNative("COMPARE")
end

-- nombre, icono y calidad (lo que el cliente ya sepa)
function U.ItemInfo(link)
	if not link then return nil end
	local name, icon, quality
	if API.GetItemInfo then
		local ok, n, _, q, _, _, _, _, _, _, tex = pcall(API.GetItemInfo, link)
		if ok then name, icon, quality = n, tex, q end
	end
	if not icon and API.GetItemInfoInstant then
		local ok, _, _, _, _, tex = pcall(API.GetItemInfoInstant, link)
		if ok then icon = tex end
	end
	return name, icon or 134400, quality
end

-- Estadística por estadística y puntuación de los dos objetos (con huecos, topes y penalizaciones)
--   { left, right, A, B, loading, spec, rows = { { stat, name, a, b, d, w, v } }, sa, sb, pct, verdict }
--   verdict: "UP", "DOWN", "SAME", "EMPTY" (nada a la izquierda) o nil
function U:Comparison()
	local ctx = ns:GetContext()
	local la, ra = self.sel.left, self.sel.right
	local A = la and ns:GetItemData(la)
	local B = ra and ns:GetItemData(ra)
	local out = { left = la, right = ra, A = A, B = B, rows = {}, sa = 0, sb = 0 }
	out.loading = (la and not A) or (ra and not B) or false
	out.spec = ctx and ((ns.SpecDisplayName and ctx.specKey and ns.SpecDisplayName(ctx.specKey))
		or (ctx.def and (ctx.def[ns.lang or "es"] or ctx.def.es)))
	local stats = {}
	if A then for st in pairs(A.stats or {}) do stats[st] = true end end
	if B then for st in pairs(B.stats or {}) do stats[st] = true end end
	local w = ctx and ctx.weights or {}
	for _, st in ipairs(ns.STAT_ORDER) do
		if stats[st] then
			local a = A and A.stats[st] or 0
			local b = B and B.stats[st] or 0
			local wt = w[st] or 0
			out.rows[#out.rows + 1] = { stat = st, name = ns.StatName(st), a = a, b = b, d = b - a, w = wt, v = (b - a) * wt }
		end
	end
	out.sa = A and ctx and ns:ScoreItem(A, ctx) or 0
	out.sb = B and ctx and ns:ScoreItem(B, ctx) or 0
	if A and B and out.sa > 0 then
		out.pct = (out.sb - out.sa) / out.sa * 100
		out.verdict = out.pct > 1 and "UP" or (out.pct < -1 and "DOWN" or "SAME")
	elseif B and not la then
		out.verdict = "EMPTY"
	end
	return out
end

-- Lo que llevas puesto en la ranura del objeto de la derecha
function U:EquippedFor(link)
	if not link then return nil end
	local ok, res = pcall(ns.CompareItem, ns, link)
	local old = ok and type(res) == "table" and res.replaced and res.replaced[1]
	return old and old.link or nil
end

---------------------------------------------------------------------------
-- Ventana suelta "Comparar objetos" (con la ventana única apagada)
---------------------------------------------------------------------------
local frame
local QUI

local function SlotButton(parent, side)
	local b = CreateFrame("Button", nil, parent, "BackdropTemplate")
	b:SetSize(40, 40)
	QUI.Backdrop(b, { 0, 0, 0, 0.6 }, QUI.C.border)
	b.icon = b:CreateTexture(nil, "ARTWORK")
	b.icon:SetPoint("TOPLEFT", 2, -2)
	b.icon:SetPoint("BOTTOMRIGHT", -2, 2)
	b.empty = QUI.Font(b, 22, QUI.C.muted)
	b.empty:SetPoint("CENTER", 0, 1)
	b.empty:SetText("+")
	b:EnableMouse(true)
	b.name = QUI.Font(parent, 12, QUI.C.text)
	b.name:SetWidth(170)
	b.name:SetWordWrap(true)
	b.side = side
	b:RegisterForClicks("AnyUp")
	local function take()
		local kind, _, link = GetCursorInfo()
		if kind == "item" and link then
			-- sin vaciar el cursor (ver Core/UI/Pages/Compare.lua: bloquearía las barras de acción)
			U:SetItem(side, link)
		end
	end
	b:SetScript("OnReceiveDrag", take)
	b:SetScript("OnClick", function(_, button)
		if button ~= "RightButton" and GetCursorInfo() then take() return end
		if b.link and TS.Wowhead:CtrlClickLink(b.link) then return end
		if button == "RightButton" then U:SetItem(side, nil) end
	end)
	b:SetScript("OnEnter", function(self)
		if self.link then
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetHyperlink(self.link)
			GameTooltip:Show()
		end
	end)
	b:SetScript("OnLeave", function() GameTooltip:Hide() end)
	return b
end

local function Build()
	QUI = TS.QR.UI
	frame = QUI.Window("AllegroCompare", Tr("Comparar objetos"), 520, 470)
	frame:SetFrameStrata("DIALOG")
	frame.left = SlotButton(frame, "left")
	frame.left:SetPoint("TOPLEFT", 16, frame.top - 14)
	frame.left.name:SetPoint("TOPLEFT", frame.left, "TOPRIGHT", 8, 0)
	frame.right = SlotButton(frame, "right")
	frame.right:SetPoint("TOPRIGHT", -16, frame.top - 14)
	frame.right.name:SetPoint("TOPRIGHT", frame.right, "TOPLEFT", -8, 0)
	frame.right.name:SetJustifyH("RIGHT")
	frame.hint = QUI.Font(frame, 11, QUI.C.muted)
	frame.hint:SetPoint("TOP", 0, frame.top - 66)
	frame.hint:SetText(Tr("Izquierda: lo que llevas · Derecha: el objeto nuevo. Clic derecho en una casilla: vaciarla."))
	frame.spec = QUI.Font(frame, 11, QUI.C.accent)
	frame.spec:SetPoint("TOP", frame.hint, "BOTTOM", 0, -4)
	-- tabla
	local cols = { { Tr("Estadística"), 16, "LEFT" }, { Tr("Izquierda"), 190, "RIGHT" }, { Tr("Derecha"), 270, "RIGHT" },
		{ Tr("Diferencia"), 350, "RIGHT" }, { "Peso", 410, "RIGHT" }, { "Valor", 490, "RIGHT" } }
	frame.cols = cols
	local y = frame.top - 106
	for _, c in ipairs(cols) do
		local h = QUI.Font(frame, 11, QUI.C.muted)
		if c[3] == "LEFT" then h:SetPoint("TOPLEFT", c[2], y) else h:SetPoint("TOPRIGHT", frame, "TOPLEFT", c[2], y) end
		h:SetText(c[1])
	end
	frame.rowY = y - 18
	frame.rows = {}
	frame.total = QUI.Font(frame, 13, QUI.C.text)
	frame.total:SetPoint("BOTTOMLEFT", 16, 44)
	frame.total:SetPoint("BOTTOMRIGHT", -16, 44)
	frame.verdict = QUI.Font(frame, 14, QUI.C.text, "OUTLINE")
	frame.verdict:SetPoint("BOTTOM", 0, 18)
	frame.placeholder = QUI.Font(frame, 13, QUI.C.muted)
	frame.placeholder:SetPoint("CENTER", 0, -20)
	frame.placeholder:SetWidth(440)
	frame.placeholder:SetJustifyH("CENTER")
	frame.placeholder:SetSpacing(6)
	frame.placeholder:SetText(Tr("Para comparar un objeto:\n\n")
		.. Tr("· Arrástralo desde tus bolsas a la casilla de la derecha\n")
		.. Tr("  (o cógelo con el ratón y haz clic en la casilla).\n")
		.. Tr("· O haz Ctrl+Alt+clic en cualquier objeto: se pone solo,\n")
		.. Tr("  junto a lo que llevas puesto en esa ranura.\n\n")
		.. Tr("En la casa de subastas tienes además el panel\n\"Subasta: lo mejor para ti\"."))
	frame.left.name:SetText(Tr("(vacío)"))
	frame.right.name:SetText(Tr("(vacío)"))
	frame:Hide()
end

local function Row(i)
	local r = frame.rows[i]
	if r then return r end
	r = {}
	for k, c in ipairs(frame.cols) do
		local fs = QUI.Font(frame, 12, QUI.C.text)
		fs:SetJustifyH(c[3])
		r[k] = fs
	end
	frame.rows[i] = r
	return r
end

local function Num(v)
	if not v or v == 0 then return "-" end
	if math.abs(v - math.floor(v)) < 0.05 then return string.format("%d", v) end
	return string.format("%.1f", v)
end

local function PaintSlot(side)
	if not frame then return end
	local link = U.sel[side]
	local name, icon = U.ItemInfo(link)
	frame[side].link = link
	frame[side].icon:SetTexture(link and icon or nil)
	frame[side].empty:SetShown(not link)
	frame[side].name:SetText(name and link or (link and "..." or Tr("(vacío)")))
end

-- Algo cambió en la comparación: se repinta donde se vea (ventana suelta o página)
function U:Changed()
	self:RefreshCompare()
	local page = TS.ComparePage
	if page and page.RefreshIfShown then page.RefreshIfShown() end
end

function U:SetItem(side, link)
	self.sel[side] = link
	PaintSlot(side)
	self:Changed()
end

function U:Swap()
	self.sel.left, self.sel.right = self.sel.right, self.sel.left
	PaintSlot("left")
	PaintSlot("right")
	self:Changed()
end

-- Mete un objeto a la derecha y, a la izquierda, lo que llevas en esa ranura.
-- Con la ventana única encendida se abre su página Comparar; si no, la ventana suelta.
function U:Open(link)
	if link then
		self.sel.left = self:EquippedFor(link)
		self.sel.right = link
	end
	if not (TS.Shell and TS.Shell:Route("COMPARE")) then
		if not frame then Build() end
		frame:Show()
	end
	PaintSlot("left")
	PaintSlot("right")
	self:Changed()
end

function U:RefreshCompare()
	if not (frame and frame:IsShown()) then return end
	local cmp = self:Comparison()
	frame.spec:SetText(cmp.spec and (Tr("Pesos de tu especialización: ") .. cmp.spec) or "")
	local y = frame.rowY
	local n = 0
	for _, d in ipairs(cmp.rows) do
		if n >= 16 then break end
		n = n + 1
		local r = Row(n)
		local vals = { d.name, Num(d.a), Num(d.b), (d.d > 0 and "+" or "") .. Num(d.d), d.w ~= 0 and string.format("%.2f", d.w) or "-",
			(d.v > 0 and "+" or "") .. Num(d.v) }
		for k, fs in ipairs(r) do
			local c = frame.cols[k]
			fs:ClearAllPoints()
			if c[3] == "LEFT" then fs:SetPoint("TOPLEFT", c[2], y) else fs:SetPoint("TOPRIGHT", frame, "TOPLEFT", c[2], y) end
			fs:SetText(vals[k])
			if k >= 4 then
				local sign = k == 4 and d.d or d.v
				if sign > 0 then fs:SetTextColor(0.35, 0.9, 0.45)
				elseif sign < 0 then fs:SetTextColor(1, 0.4, 0.35)
				else fs:SetTextColor(0.6, 0.62, 0.68) end
			else
				fs:SetTextColor(unpack(QUI.C.text))
			end
			fs:Show()
		end
		y = y - 17
	end
	for i = n + 1, #frame.rows do for _, fs in ipairs(frame.rows[i]) do fs:Hide() end end
	frame.placeholder:SetShown(not (cmp.left or cmp.right))
	if cmp.A or cmp.B then
		frame.total:SetText(string.format(Tr("Puntuación:  %s  →  %s"), Num(cmp.sa), Num(cmp.sb)))
		if cmp.verdict == "UP" then
			frame.verdict:SetText(string.format(Tr("|cff57e06aDerecha: mejora del %.1f%%|r"), cmp.pct))
		elseif cmp.verdict == "DOWN" then
			frame.verdict:SetText(string.format(Tr("|cffff6650Derecha: %.1f%% peor|r"), cmp.pct))
		elseif cmp.verdict == "SAME" then
			frame.verdict:SetText(Tr("|cffd0d0d0Prácticamente iguales|r"))
		elseif cmp.verdict == "EMPTY" then
			frame.verdict:SetText(Tr("|cff57e06aNo llevas nada en esa ranura|r"))
		else
			frame.verdict:SetText("")
		end
	else
		frame.total:SetText("")
		frame.verdict:SetText("")
	end
end

---------------------------------------------------------------------------
-- Arranque
---------------------------------------------------------------------------
ns:On("CONTEXT_CHANGED", function()
	U:Wipe()
	API.After(0.2, function() U:RefreshAll() U:Changed() end)
end)

ns:RegisterEvent("PLAYER_LOGIN", function()
	U:Hook()
	-- Ctrl+Alt+clic en cualquier objeto: comparar
	if type(_G.HandleModifiedItemClick) == "function" then
		hooksecurefunc("HandleModifiedItemClick", function(link)
			if link and IsControlKeyDown() and IsAltKeyDown() and type(link) == "string" and link:find("|Hitem:") then
				U:Open(link)
			end
		end)
	end
end)
ns:RegisterEvent("BAG_UPDATE_DELAYED", function() U:RefreshBags() end)
ns:RegisterEvent("PLAYER_EQUIPMENT_CHANGED", function() U:Wipe() API.After(0.3, function() U:RefreshAll() end) end)
ns:RegisterEvent("MERCHANT_SHOW", function() API.After(0, function() U:RefreshMerchant() end) end)
ns:RegisterEvent("LOOT_OPENED", function() API.After(0, function() U:RefreshLoot() end) end)
-- Llegan nombres e iconos que faltaban (muchos seguidos): se repinta una vez
local itemInfoPending
ns:RegisterEvent("GET_ITEM_INFO_RECEIVED", function()
	if itemInfoPending or not (U.sel.left or U.sel.right) then return end
	itemInfoPending = true
	API.After(0.2, function()
		itemInfoPending = nil
		PaintSlot("left")
		PaintSlot("right")
		U:Changed()
	end)
end)
