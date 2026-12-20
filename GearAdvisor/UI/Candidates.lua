-- GearAdvisor - UI/Candidates.lua
-- Candidatos: cada objeto que comparas (Ctrl+Alt+clic) se apunta en una lista ordenada de mejor
-- a peor para tu especialización. Sirve para elegir entre varios objetos que no llevas puestos
-- (subasta, vendedor, botín), también cuando la ranura está vacía y todos salen como "nuevo".
local _, TS = ...; local ns = TS.GA
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local U = ns.Upgrades

local Cand = { list = {} }
ns.Candidates = Cand

local MAX = 12
local QUI, frame

local function Num(v)
	if not v then return "-" end
	if math.abs(v) >= 100 then return string.format("%d", v + 0.5) end
	return string.format("%.1f", v)
end

-- Filas ordenadas: { link, score, gain, pct, unusable, equipped, slot }
function Cand:Ranked()
	local ctx = ns:GetContext()
	local rows = {}
	for _, link in ipairs(self.list) do
		local ok, res = pcall(ns.CompareItem, ns, link, ctx)
		local row = { link = link, score = 0, gain = 0 }
		if ok and type(res) == "table" and res.status == "ok" then
			row.score = res.newScore or 0
			row.gain = (res.newScore or 0) - (res.oldScore or 0)
			row.pct, row.equipped, row.slot = res.pct, res.equipped, res.slot
			row.unusable = res.unusable and not res.unusableLater
			row.later = res.unusableLater and res.unusableKind
			if res.equipped and ctx and res.data then
				row.score = ns:ScoreItem(res.data, ctx, { slot = res.slot })
				row.gain = 0
			end
		elseif ok and type(res) == "table" and res.status == "loading" then
			row.loading = true
		else
			row.unusable = true
		end
		rows[#rows + 1] = row
	end
	table.sort(rows, function(a, b)
		if (a.unusable and true or false) ~= (b.unusable and true or false) then return not a.unusable end
		if a.gain ~= b.gain then return a.gain > b.gain end
		return a.score > b.score
	end)
	return rows
end

function Cand:Add(link)
	if type(link) ~= "string" or not link:find("item:") then return end
	local id = link:match("item:(%d+)")
	for i, l in ipairs(self.list) do
		if l == link or (id and l:match("item:(%d+)") == id and l:match("item:[%d:%-]+") == link:match("item:[%d:%-]+")) then
			table.remove(self.list, i)
			break
		end
	end
	table.insert(self.list, 1, link)
	while #self.list > MAX do table.remove(self.list) end
	self:Refresh()
end

function Cand:Remove(link)
	for i, l in ipairs(self.list) do
		if l == link then table.remove(self.list, i) break end
	end
	self:Refresh()
end

function Cand:Clear()
	self.list = {}
	self:Refresh()
end

local function Build()
	QUI = TS.QR.UI
	frame = QUI.Window("AllegroCandidates", Tr("Candidatos: ¿cuál es mejor?"), 400, 150)
	frame:SetFrameStrata("DIALOG")
	frame.hint = QUI.Font(frame, 11, QUI.C.muted)
	frame.hint:SetPoint("TOPLEFT", 14, frame.top - 8)
	frame.hint:SetPoint("RIGHT", -14, 0)
	frame.hint:SetJustifyH("LEFT")
	frame.hint:SetText(Tr("Ctrl+Alt+clic en cada objeto para añadirlo. Clic: ver el detalle · clic derecho: quitar."))
	frame.rows = {}
	frame.clear = QUI.Button(frame, "Vaciar", 90, function() Cand:Clear() end)
	frame.clear:SetPoint("BOTTOMRIGHT", -12, 10)
	frame:Hide()
end

local function Row(i)
	local r = frame.rows[i]
	if r then return r end
	r = CreateFrame("Button", nil, frame)
	r:SetHeight(22)
	r:SetPoint("TOPLEFT", 10, frame.top - 30 - (i - 1) * 23)
	r:SetPoint("RIGHT", -10, 0)
	r:RegisterForClicks("LeftButtonUp", "RightButtonUp")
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
	r.name:SetPoint("RIGHT", -150, 0)
	r.name:SetJustifyH("LEFT")
	r.name:SetWordWrap(false)
	r.right = QUI.Font(r, 11, QUI.C.text)
	r.right:SetPoint("RIGHT", -4, 0)
	r.right:SetJustifyH("RIGHT")
	r:SetScript("OnClick", function(self, button)
		if not self.link then return end
		if TS.Wowhead:CtrlClickLink(self.link) then return end
		if button == "RightButton" then Cand:Remove(self.link) else U:Open(self.link) end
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

function Cand:Refresh()
	local page = TS.ComparePage
	if page and page.RefreshIfShown then page.RefreshIfShown() end
	-- con la ventana única, los candidatos van en la página Comparar (no en su ventana)
	if U.InShell() then
		if frame then frame:Hide() end
		return
	end
	if not frame then
		if #self.list < 2 then return end -- con un solo objeto basta la ventana de comparar
		Build()
	end
	if #self.list == 0 then frame:Hide() return end
	local rows = self:Ranked()
	for i, d in ipairs(rows) do
		local r = Row(i)
		r.link = d.link
		local name, _, _, _, _, _, _, _, _, icon = TS.API.Call(TS.API.GetItemInfo, d.link)
		r.icon:SetTexture(icon or 134400)
		r.name:SetText(name and d.link or "...")
		local best = (i == 1 and not d.unusable and not d.loading)
		r.rank:SetText(best and "|cffE9B520★|r" or (i .. "."))
		local right
		if d.loading then
			right = "|cff999999cargando…|r"
		elseif d.unusable then
			right = Tr("|cffff6650tu clase no puede usarlo|r")
		elseif d.equipped then
			right = Tr("valor ") .. Num(d.score) .. Tr("  ·  |cffd0d0d0lo llevas puesto|r")
		else
			local diff
			if d.pct then
				diff = string.format("%s%.1f%%", d.pct > 0 and "+" or "", d.pct)
			else
				diff = "+" .. Num(d.gain)
			end
			local col = d.gain > 0 and "|cff57e06a" or (d.gain < 0 and "|cffff6650" or "|cffd0d0d0")
			right = Tr("valor ") .. Num(d.score) .. "  ·  " .. col .. diff .. "|r"
			if d.later == "LEVEL" then right = right .. Tr("  |cffffc040(nivel 40)|r")
			elseif d.later == "LEARN" then right = right .. Tr("  |cffffc040(aprender)|r") end
		end
		r.right:SetText(right)
		r:Show()
	end
	for i = #rows + 1, #frame.rows do frame.rows[i]:Hide() end
	frame:SetHeight(-frame.top + 30 + #rows * 23 + 48)
	if not frame:IsShown() then
		frame:ClearAllPoints()
		local cmp = _G.AllegroCompare
		if cmp and cmp:IsShown() then
			frame:SetPoint("TOPLEFT", cmp, "TOPRIGHT", 8, 0)
		else
			frame:SetPoint("CENTER", 300, 60)
		end
		frame:Show()
	end
end

-- Todo lo que se abre en la ventana de comparar entra en la lista
local open = U.Open
function U:Open(link)
	open(self, link)
	if link then Cand:Add(link) end
end

ns:On("CONTEXT_CHANGED", function() if frame and frame:IsShown() then Cand:Refresh() end end)
ns:RegisterEvent("GET_ITEM_INFO_RECEIVED", function() if frame and frame:IsShown() then Cand:Refresh() end end)

-- Objeto bajo el ratón (tooltip abierto): para el atajo de teclado y /ga candidato.
-- Funciona en cualquier ventana, también donde el Ctrl+Alt+clic no llega a los addons.
function Cand:AddHovered()
	local link
	local tt = _G.GameTooltip
	if tt and tt:IsShown() and tt.GetItem then
		local ok, _, l = pcall(tt.GetItem, tt)
		if ok then link = l end
	end
	if type(link) == "string" and link:find("item:") then
		U:Open(link)
		return true
	end
	ns.Print(ns.L.CAND_NO_HOVER)
	return false
end
local function Bindings() _G.BINDING_NAME_ALLEGRO_COMPARE_HOVER = TS.T("Comparar el objeto bajo el ratón (candidatos)") end
Bindings()
TS:Listen("SUITE_LOADED", Bindings, "GA")
