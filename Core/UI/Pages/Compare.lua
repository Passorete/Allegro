-- Tempo Suite - Core/UI/Pages/Compare.lua
-- Página "Comparar" de la ventana única, dibujada con el kit (Core/UI/Kit.lua).
-- Junta en una página lo que antes eran dos ventanas: la comparación de dos objetos (estadística por
-- estadística, peso de cada una, puntuación y veredicto) y la lista de candidatos ordenada de mejor a
-- peor. Las casillas aceptan objetos arrastrados o cogidos con el ratón; clic derecho las vacía.
-- Nuevo: cambiar los objetos de lado, poner a la izquierda lo que llevas puesto y vaciar las dos.
local _, TS = ...
local K = TS.Kit
local C = K.C

local P = {}
TS.ComparePage = P

local function GA() return TS:IsActive("GA") and TS.GA or nil end

local es, en = TS.LOCALES.es, TS.LOCALES.en
for k, v in pairs({
	CMP_TITLE = "Dos objetos, estadística por estadística",
	CMP_SUB = "Izquierda: lo que llevas · derecha: el nuevo · arrastra un objeto a una casilla · clic derecho: vaciarla",
	CMP_EMPTY_SLOT = "(vacío)", CMP_LOADING = "cargando...",
	CMP_SPEC = "Pesos de tu especialización: %s",
	CMP_COL_STAT = "Estadística", CMP_COL_LEFT = "Izquierda", CMP_COL_RIGHT = "Derecha",
	CMP_COL_DIFF = "Diferencia", CMP_COL_WEIGHT = "Peso", CMP_COL_VALUE = "Valor",
	CMP_SCORE = "Puntuación: %s  »  %s",
	CMP_UP = "Derecha: mejora del %s %%", CMP_DOWN = "Derecha: %s %% peor", CMP_SAME = "Prácticamente iguales",
	CMP_NOTHING = "No llevas nada en esa ranura",
	CMP_HELP = "Para comparar un objeto, arrástralo desde tus bolsas a la casilla de la derecha (o cógelo con el ratón y haz clic en ella). Luego devuélvelo a la bolsa con un clic: el addon no toca tu cursor.\n\nO haz Ctrl+Alt+clic en cualquier objeto: se pone solo, junto a lo que llevas puesto en esa ranura.\n\nEn la casa de subastas tienes además el panel \"Subasta: lo mejor para ti\".",
	CMP_SWAP = "Cambiar de lado", CMP_SWAP_TIP = "Pone el objeto de la izquierda a la derecha y al revés.",
	CMP_WORN = "Lo que llevas", CMP_WORN_TIP = "Pone a la izquierda lo que llevas puesto en la ranura del objeto de la derecha.",
	CMP_CLEAR = "Vaciar", CMP_CLEAR_TIP = "Vacía las dos casillas.",
	CMP_MORE = "y %d estadísticas más",
	CAND_TITLE = "Candidatos", CAND_SUB = "Cada objeto que comparas, de mejor a peor para ti",
	CAND_EMPTY = "Aún no hay candidatos.\n\nHaz Ctrl+Alt+clic en varios objetos (subasta, vendedor, botín, enlaces del chat) y aquí salen ordenados de mejor a peor.",
	CAND_HINT = "Clic: comparar · clic derecho: quitar",
	CAND_CLEAR = "Vaciar lista",
	CAND_VALUE = "valor %s", CAND_WORN = "lo llevas puesto", CAND_CANT = "tu clase no puede usarlo",
	CAND_LEVEL = "(nivel 40)", CAND_LEARN = "(aprender)", CAND_BEST = "El mejor para ti",
}) do es[k] = v end
for k, v in pairs({
	CMP_TITLE = "Two items, stat by stat",
	CMP_SUB = "Left: what you wear · right: the new one · drag an item onto a slot · right-click: empty it",
	CMP_EMPTY_SLOT = "(empty)", CMP_LOADING = "loading...",
	CMP_SPEC = "Weights of your specialization: %s",
	CMP_COL_STAT = "Stat", CMP_COL_LEFT = "Left", CMP_COL_RIGHT = "Right",
	CMP_COL_DIFF = "Difference", CMP_COL_WEIGHT = "Weight", CMP_COL_VALUE = "Value",
	CMP_SCORE = "Score: %s  »  %s",
	CMP_UP = "Right: %s %% better", CMP_DOWN = "Right: %s %% worse", CMP_SAME = "Practically the same",
	CMP_NOTHING = "You wear nothing in that slot",
	CMP_HELP = "To compare an item, drag it from your bags onto the right slot (or pick it up and click the slot). Then click your bag to put it back: the addon never touches your cursor.\n\nOr Ctrl+Alt+click any item: it goes in by itself, next to what you wear in that slot.\n\nAt the auction house you also get the \"Auction: best for you\" panel.",
	CMP_SWAP = "Swap sides", CMP_SWAP_TIP = "Moves the left item to the right and the other way round.",
	CMP_WORN = "What you wear", CMP_WORN_TIP = "Puts on the left what you wear in the slot of the right item.",
	CMP_CLEAR = "Clear", CMP_CLEAR_TIP = "Empties both slots.",
	CMP_MORE = "and %d more stats",
	CAND_TITLE = "Candidates", CAND_SUB = "Every item you compare, best to worst for you",
	CAND_EMPTY = "No candidates yet.\n\nCtrl+Alt+click several items (auction, vendor, loot, chat links) and they show up here from best to worst.",
	CAND_HINT = "Click: compare · right-click: remove",
	CAND_CLEAR = "Clear list",
	CAND_VALUE = "value %s", CAND_WORN = "you wear it", CAND_CANT = "your class can't use it",
	CAND_LEVEL = "(level 40)", CAND_LEARN = "(learn)", CAND_BEST = "Best for you",
}) do en[k] = v end

local CMP_W = 590
local ROW_H = 18
local MAX_ROWS = 15
-- columnas de la tabla: texto, borde (izquierdo si LEFT, derecho si RIGHT), alineación
local COLS = {
	{ "CMP_COL_STAT", 0, "LEFT" }, { "CMP_COL_LEFT", 250, "RIGHT" }, { "CMP_COL_RIGHT", 330, "RIGHT" },
	{ "CMP_COL_DIFF", 420, "RIGHT" }, { "CMP_COL_WEIGHT", 490, "RIGHT" }, { "CMP_COL_VALUE", 566, "RIGHT" },
}

local function hex(c) return string.format("|cff%02x%02x%02x", c[1] * 255, c[2] * 255, c[3] * 255) end

-- número para la tabla: "-" si es cero, sin decimales si es entero
local function num(v)
	if not v or v == 0 then return "-" end
	if math.abs(v - math.floor(v + 0.5)) < 0.05 then return string.format("%d", math.floor(v + 0.5)) end
	return GA().Fmt(v, 1)
end
local function signed(v) return (v and v > 0 and "+" or "") .. num(v) end
local function signColor(v) return (v > 0 and C.good) or (v < 0 and C.bad) or C.muted end

local function U() return GA().Upgrades end

---------------------------------------------------------------------------
-- Casillas (arrastrar, coger y soltar con clic, clic derecho vacía)
---------------------------------------------------------------------------
-- objeto cogido con el ratón -> a la casilla (true si había uno)
local function take(side)
	if not _G.GetCursorInfo then return false end
	local kind, _, link = _G.GetCursorInfo()
	if kind ~= "item" or not link then return false end
	-- No se vacía el cursor: hacerlo desde un addon dispara la rejilla de las barras de acción en
	-- código del addon y el juego acaba bloqueando las barras (MultiBar...:SetShown) en combate.
	U():SetItem(side, link)
	return true
end

local function slot(parent, side)
	local s = K.ItemSlot(parent, { size = 40, onClick = function(self, button)
		-- el objeto se queda en el ratón: solo el clic izquierdo lo coge (el derecho vacía la casilla)
		if button ~= "RightButton" and take(side) then return end
		if self.link and TS.Wowhead and TS.Wowhead:CtrlClickLink(self.link) then return end
		if button == "RightButton" then U():SetItem(side, nil) end
	end })
	s:SetScript("OnReceiveDrag", function() take(side) end)
	s.side = side
	return s
end

---------------------------------------------------------------------------
-- Construcción
---------------------------------------------------------------------------
local function buildCompare(f)
	local L = TS.L
	local card = K.Card(f, { title = L.CMP_TITLE, sub = L.CMP_SUB, icon = TS.MEDIA .. "i_search" })
	card:SetPoint("TOPLEFT", 0, 0)
	card:SetPoint("BOTTOMLEFT", 0, 0)
	card:SetWidth(CMP_W)
	f.cmp = card
	local b = card.body

	-- las dos casillas con su nombre
	card.left = slot(b, "left")
	card.left:SetPoint("TOPLEFT", 0, -2)
	card.leftName = K.Text(b, { size = "md", wrap = true, valign = "TOP" })
	card.leftName:SetPoint("TOPLEFT", card.left, "TOPRIGHT", 8, -2)
	card.leftName:SetSize(220, 36)
	card.right = slot(b, "right")
	card.right:SetPoint("TOPRIGHT", 0, -2)
	card.rightName = K.Text(b, { size = "md", wrap = true, valign = "TOP", justify = "RIGHT" })
	card.rightName:SetPoint("TOPRIGHT", card.right, "TOPLEFT", -8, -2)
	card.rightName:SetSize(220, 36)
	card.vs = K.Text(b, { size = "lg", color = C.dim, justify = "CENTER", text = "»" })
	card.vs:SetPoint("TOP", 0, -12)

	card.spec = K.Text(b, { size = "sm", color = C.accent, justify = "CENTER" })
	card.spec:SetPoint("TOPLEFT", 0, -50)
	card.spec:SetPoint("TOPRIGHT", 0, -50)

	-- tabla
	card.head = {}
	for i, c in ipairs(COLS) do
		local h = K.Text(b, { size = "sm", color = C.muted, justify = c[3], text = L[c[1]] })
		if c[3] == "LEFT" then h:SetPoint("TOPLEFT", c[2], -72) else h:SetPoint("TOPRIGHT", b, "TOPLEFT", c[2], -72) end
		card.head[i] = h
	end
	card.line = K.Divider(b)
	card.line:SetPoint("TOPLEFT", 0, -88)
	card.line:SetPoint("TOPRIGHT", 0, -88)
	card.rows = {}
	for i = 1, MAX_ROWS do
		local r = {}
		local y = -92 - (i - 1) * ROW_H
		for k, c in ipairs(COLS) do
			local fs = K.Text(b, { size = "md", justify = c[3] })
			if c[3] == "LEFT" then
				fs:SetPoint("TOPLEFT", c[2], y)
				fs:SetWidth(COLS[2][2] - 70)
			else
				fs:SetPoint("TOPRIGHT", b, "TOPLEFT", c[2], y)
			end
			r[k] = fs
		end
		card.rows[i] = r
	end
	card.more = K.Text(b, { size = "sm", color = C.muted })
	card.more:SetPoint("TOPLEFT", 0, -92 - MAX_ROWS * ROW_H)

	card.help = K.Empty(b, L.CMP_HELP, TS.MEDIA .. "i_search")
	card.help:SetPoint("TOP", 0, -100)
	card.help:SetSize(460, 220)

	-- pie: puntuación, veredicto y botones
	card.total = K.Text(b, { size = "lg" })
	card.total:SetPoint("BOTTOMLEFT", 0, 40)
	card.verdict = K.Pill(b, "", C.muted)
	card.verdict:SetPoint("BOTTOMRIGHT", 0, 40)
	card.swap = K.Button(b, { text = L.CMP_SWAP, width = 140, tip = L.CMP_SWAP_TIP,
		onClick = function() U():Swap() end })
	card.swap:SetPoint("BOTTOMLEFT", 0, 0)
	card.worn = K.Button(b, { text = L.CMP_WORN, width = 140, tip = L.CMP_WORN_TIP,
		onClick = function() local u = U() u:SetItem("left", u:EquippedFor(u.sel.right)) end })
	card.worn:SetPoint("LEFT", card.swap, "RIGHT", 8, 0)
	card.clear = K.Button(b, { text = L.CMP_CLEAR, width = 100, kind = "ghost", tip = L.CMP_CLEAR_TIP,
		onClick = function() local u = U() u.sel.left = nil u:SetItem("right", nil) end })
	card.clear:SetPoint("BOTTOMRIGHT", 0, 0)
end

local function candRow(row)
	row:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	row.rank = K.Text(row, { size = "md", color = C.accent, justify = "CENTER" })
	row.rank:SetPoint("LEFT", 0, 0)
	row.rank:SetWidth(22)
	row.icon = K.ItemSlot(row, { size = 30 })
	row.icon:SetPoint("LEFT", 24, 0)
	row.icon:EnableMouse(false)
	row.name = K.Text(row, { size = "md" })
	row.name:SetPoint("TOPLEFT", row.icon, "TOPRIGHT", 8, 0)
	row.name:SetPoint("RIGHT", -6, 0)
	row.info = K.Text(row, { size = "sm", color = C.muted })
	row.info:SetPoint("BOTTOMLEFT", row.icon, "BOTTOMRIGHT", 8, 0)
	row.info:SetPoint("RIGHT", -6, 0)
	row:SetScript("OnClick", function(self, button)
		if not self.link then return end
		if TS.Wowhead and TS.Wowhead:CtrlClickLink(self.link) then return end
		if button == "LeftButton" and _G.IsShiftKeyDown and _G.IsShiftKeyDown() and _G.HandleModifiedItemClick then
			pcall(_G.HandleModifiedItemClick, self.link)
			return
		end
		local ga = GA()
		if button == "RightButton" then ga.Candidates:Remove(self.link) else ga.Upgrades:Open(self.link) end
	end)
	row:SetScript("OnEnter", function(self)
		local tt = _G.GameTooltip
		if not (self.link and tt) then return end
		tt:SetOwner(self, "ANCHOR_RIGHT")
		pcall(tt.SetHyperlink, tt, self.link)
		tt:Show()
	end)
	row:SetScript("OnLeave", K.HideTip)
end

local function candUpdate(row, d, i)
	local L = TS.L
	local name, icon, quality = U().ItemInfo(d.link)
	row.link = d.link
	row.icon:SetItem(d.link, icon, quality)
	row.name:SetText(name and d.link or L.CMP_LOADING)
	local best = i == 1 and not d.unusable and not d.loading
	row.rank:SetText(best and "1" or tostring(i))
	row.rank:SetTextColor(K.unpack(best and C.accent2 or C.muted))
	local info
	if d.loading then
		info = L.CMP_LOADING
	elseif d.unusable then
		info = hex(C.bad) .. L.CAND_CANT .. "|r"
	elseif d.equipped then
		info = L.CAND_VALUE:format(num(d.score)) .. "  ·  " .. L.CAND_WORN
	else
		local diff = d.pct and (GA().Fmt(d.pct, 1) .. " %") or num(d.gain)
		if (d.pct or d.gain or 0) > 0 then diff = "+" .. diff end
		info = L.CAND_VALUE:format(num(d.score)) .. "  ·  " .. hex(signColor(d.gain or 0)) .. diff .. "|r"
		if d.later == "LEVEL" then info = info .. "  " .. hex(C.warn) .. L.CAND_LEVEL .. "|r"
		elseif d.later == "LEARN" then info = info .. "  " .. hex(C.warn) .. L.CAND_LEARN .. "|r" end
		if best then info = info .. "  " .. hex(C.accent2) .. L.CAND_BEST .. "|r" end
	end
	row.info:SetText(info)
end

local function buildCandidates(f)
	local L = TS.L
	local card = K.Card(f, { title = L.CAND_TITLE, sub = L.CAND_SUB, icon = "Interface\\Icons\\INV_Misc_Note_02" })
	card:SetPoint("TOPLEFT", f.cmp, "TOPRIGHT", 10, 0)
	card:SetPoint("BOTTOMRIGHT", 0, 0)
	f.cand = card
	local b = card.body
	card.list = K.List(b, { rowHeight = 40, build = candRow, update = candUpdate })
	card.list:SetPoint("TOPLEFT", 0, 0)
	card.list:SetPoint("BOTTOMRIGHT", 0, 36)
	card.empty = K.Empty(b, L.CAND_EMPTY, "Interface\\Icons\\INV_Misc_Note_02")
	card.empty:SetPoint("TOP", 0, -40)
	card.empty:SetSize(290, 200)
	card.hint = K.Text(b, { size = "sm", color = C.muted, text = L.CAND_HINT })
	card.hint:SetPoint("BOTTOMLEFT", 0, 7)
	card.clear = K.Button(b, { text = L.CAND_CLEAR, width = 110, kind = "ghost",
		onClick = function() GA().Candidates:Clear() end })
	card.clear:SetPoint("BOTTOMRIGHT", 0, 0)
end

function P.Build(parent)
	local f = CreateFrame("Frame", nil, parent)
	P.frame = f
	buildCompare(f)
	buildCandidates(f)
	return f
end

---------------------------------------------------------------------------
-- Pintar
---------------------------------------------------------------------------
local function paintSlot(s, nameFs, link, loading)
	local L = TS.L
	local name, icon, quality = U().ItemInfo(link)
	s:SetItem(link, link and icon or nil, quality)
	if not link then
		nameFs:SetText(L.CMP_EMPTY_SLOT)
		nameFs:SetTextColor(K.unpack(C.dim))
	else
		nameFs:SetText(name and link or L.CMP_LOADING)
		nameFs:SetTextColor(K.unpack(loading and C.muted or C.text))
	end
end

local function refreshCompare(card)
	local L = TS.L
	local cmp = U():Comparison()
	paintSlot(card.left, card.leftName, cmp.left, cmp.left and not cmp.A)
	paintSlot(card.right, card.rightName, cmp.right, cmp.right and not cmp.B)
	card.spec:SetText(cmp.spec and L.CMP_SPEC:format(cmp.spec) or "")
	local any = (cmp.left or cmp.right) and true or false
	card.help:SetShown(not any)
	for _, h in ipairs(card.head) do h:SetShown(any) end
	card.line:SetShown(any)
	for i, r in ipairs(card.rows) do
		local d = cmp.rows[i]
		if d then
			local vals = { d.name, num(d.a), num(d.b), signed(d.d), d.w ~= 0 and GA().Fmt(d.w, 2) or "-", signed(d.v) }
			for k, fs in ipairs(r) do
				fs:SetText(vals[k])
				if k == 4 then fs:SetTextColor(K.unpack(signColor(d.d)))
				elseif k == 6 then fs:SetTextColor(K.unpack(signColor(d.v)))
				elseif k == 5 then fs:SetTextColor(K.unpack(C.muted))
				else fs:SetTextColor(K.unpack(C.text)) end
				fs:Show()
			end
		else
			for _, fs in ipairs(r) do fs:Hide() end
		end
	end
	local extra = #cmp.rows - MAX_ROWS
	card.more:SetText(extra > 0 and L.CMP_MORE:format(extra) or "")
	if cmp.A or cmp.B then
		card.total:SetText(L.CMP_SCORE:format(num(cmp.sa), hex(C.accent2) .. num(cmp.sb) .. "|r"))
	else
		card.total:SetText("")
	end
	local v = cmp.verdict
	if v == "UP" then card.verdict:Set(L.CMP_UP:format(GA().Fmt(cmp.pct, 1)), C.good)
	elseif v == "DOWN" then card.verdict:Set(L.CMP_DOWN:format(GA().Fmt(-cmp.pct, 1)), C.bad)
	elseif v == "SAME" then card.verdict:Set(L.CMP_SAME, C.muted)
	elseif v == "EMPTY" then card.verdict:Set(L.CMP_NOTHING, C.good) end
	card.verdict:SetShown(v ~= nil)
	card.swap:SetDisabled(not any)
	card.worn:SetDisabled(not cmp.right)
	card.clear:SetDisabled(not any)
end

local function refreshCandidates(card)
	local ga = GA()
	local rows = ga.Candidates:Ranked()
	card.list:SetData(rows)
	card.empty:SetShown(#rows == 0)
	card.hint:SetShown(#rows > 0)
	card.clear:SetShown(#rows > 0)
end

function P.Refresh(f)
	f = f or P.frame
	if not (f and GA() and GA().Upgrades and GA().Candidates) then return end
	refreshCompare(f.cmp)
	refreshCandidates(f.cand)
end

-- La llaman la comparación y los candidatos cuando cambian; solo trabaja si la página se ve
function P.RefreshIfShown()
	if P.frame and P.frame:IsVisible() then P.Refresh(P.frame) end
end

if TS.Shell then
	local L = TS.L
	TS.Shell:Register({ key = "COMPARE", group = "PERSONAJE", order = 30, icon = TS.MEDIA .. "i_search",
		label = L.SH_COMPARE, tip = L.SH_COMPARE_TIP, desc = L.SH_COMPARE_DESC, keywords = "comparar candidatos subasta objeto",
		available = function() return GA() ~= nil end, build = P.Build, refresh = P.Refresh,
		redirect = { "TempoSuiteCompare", "TempoSuiteCandidates" },
		popout = function()
			local ga = GA()
			ga.Upgrades:Open()
			if #ga.Candidates.list >= 2 then ga.Candidates:Refresh() end
		end,
		badge = function() local ga = GA() local n = ga and ga.Candidates and #ga.Candidates.list return (n and n > 0) and n or nil end })
end

-- El valor de cada objeto depende del equipo y de la especialización
local pending
local function soon()
	if pending or not (P.frame and P.frame:IsVisible()) then return end
	pending = true
	TS.API.After(0.3, function() pending = nil P.RefreshIfShown() end)
end
TS.Events:Register("PLAYER_EQUIPMENT_CHANGED", soon, "CORE")
