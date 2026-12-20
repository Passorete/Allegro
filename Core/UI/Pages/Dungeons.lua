-- Allegro - Core/UI/Pages/Dungeons.lua
-- Página "Guía de mazmorras" de la ventana única.
--   Izquierda: la lista de mazmorras (buscar, mostrar todas, nivel, distancia a la entrada, tu progreso,
--   tu mejor tiempo y cuántas mejoras de equipo hay dentro para ti).
--   Derecha: cabecera (nivel, zona, dentro o fuera, cronómetro) y tres pestañas:
--     Guía          paso actual con su táctica y peligros, botones, alas y todos los pasos
--     Mapa de ruta  el mismo mapa que la ventana suelta (DungeonGuide/RouteMap.lua), más grande
--     Botín         lo que suelta cada jefe, con lo que es mejora para ti según GearAdvisor
local _, TS = ...
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local K = TS.Kit
local C = K.C

local P = {}
TS.DungeonsPage = P

local LIST_W = 280
local X0 = LIST_W + 12
local ICON_DANGER = "|TInterface\\DialogFrame\\UI-Dialog-Icon-AlertNew:12|t"
-- solo iconos de textura: la fuente del juego no tiene flechas ni estrellas
local ICON_UP = "|TInterface\\Buttons\\UI-MicroStream-Green:12:12|t"
local ICON_STAR = "|TInterface\\TargetingFrame\\UI-RaidTargetingIcon_1:12:12|t"
local ICON_DONE = "|TInterface\\RaidFrame\\ReadyCheck-Ready:14|t"
local ICON_CURRENT = "|TInterface\\ChatFrame\\ChatFrameExpandArrow:14|t"
local ICON_FLAG = "|TInterface\\RaidFrame\\ReadyCheck-Ready:11|t"

local function DG() return TS.DG and TS.DG.active and TS.DG or nil end

local es, en = TS.LOCALES.es, TS.LOCALES.en
for k, v in pairs({
	DGP_SEARCH = "Buscar mazmorra o zona", DGP_ALL = "Mostrar todas",
	DGP_ALL_TIP = "También las que no son de tu nivel y las que no tienen entrada conocida.",
	DGP_EMPTY = "Ninguna mazmorra coincide.", DGP_HINT = "Clic: elegirla y ver su guía",
	DGP_TAB_GUIDE = "Guía", DGP_TAB_MAP = "Mapa de ruta", DGP_TAB_LOOT = "Botín",
	DGP_NONE = "Elige una mazmorra en la lista de la izquierda: la flecha te llevará hasta la entrada y aquí tendrás la guía paso a paso.",
	DGP_PREV = "Anterior", DGP_NEXT = "Siguiente", DGP_SAY = "Anunciar", DGP_RESET = "Reiniciar",
	DGP_SAY_TIP = "Envía el paso actual al chat del grupo (o a ti si vas solo).",
	DGP_RESET_TIP = "Borra el progreso de esta ala y vuelve a la entrada.",
	DGP_STEPS = "Pasos", DGP_INSIDE = "Dentro", DGP_BEST = "mejor",
	DGP_LOOT_NOGA = "Activa GearAdvisor para ver qué objetos son mejora para ti.",
	DGP_LOOT_UP = "%d mejoras para ti en esta ala", DGP_LOOT_NOUP = "Ningún objeto de esta ala mejora tu equipo actual.",
	DGP_LOOT_WAIT = " (cargando datos de objetos...)", DGP_LOOT_HINT = "Clic: lista de deseos · Mayús+clic: enlazar",
	DGP_LOOT_EMPTY = "No hay datos de botín para esta mazmorra.", DGP_ITEM = "Objeto %d (cargando...)",
}) do es[k] = v end
for k, v in pairs({
	DGP_SEARCH = "Search dungeon or zone", DGP_ALL = "Show all",
	DGP_ALL_TIP = "Also those outside your level and those without a known entrance.",
	DGP_EMPTY = "No dungeon matches.", DGP_HINT = "Click: pick it and see its guide",
	DGP_TAB_GUIDE = "Guide", DGP_TAB_MAP = "Route map", DGP_TAB_LOOT = "Loot",
	DGP_NONE = "Pick a dungeon from the list on the left: the arrow will lead you to the entrance and the step-by-step guide will be here.",
	DGP_PREV = "Previous", DGP_NEXT = "Next", DGP_SAY = "Announce", DGP_RESET = "Reset",
	DGP_SAY_TIP = "Sends the current step to group chat (or to you when solo).",
	DGP_RESET_TIP = "Clears this wing's progress and goes back to the entrance.",
	DGP_STEPS = "Steps", DGP_INSIDE = "Inside", DGP_BEST = "best",
	DGP_LOOT_NOGA = "Enable GearAdvisor to see which items are upgrades for you.",
	DGP_LOOT_UP = "%d upgrades for you in this wing", DGP_LOOT_NOUP = "No item in this wing beats your current gear.",
	DGP_LOOT_WAIT = " (loading item data...)", DGP_LOOT_HINT = "Click: wishlist · Shift+click: link",
	DGP_LOOT_EMPTY = "No loot data for this dungeon.", DGP_ITEM = "Item %d (loading...)",
}) do en[k] = v end

---------------------------------------------------------------------------
-- Lista de mazmorras
---------------------------------------------------------------------------
local function row(r)
	r.sel = r:CreateTexture(nil, "BACKGROUND", nil, 1)
	r.sel:SetAllPoints()
	r.sel:SetColorTexture(C.accent[1], C.accent[2], C.accent[3], 0.14)
	r.mark = r:CreateTexture(nil, "ARTWORK")
	r.mark:SetPoint("TOPLEFT")
	r.mark:SetPoint("BOTTOMLEFT")
	r.mark:SetWidth(2)
	r.mark:SetColorTexture(K.unpack(C.accent))
	r.extra = K.Text(r, { size = "sm", color = C.muted, justify = "RIGHT" })
	r.extra:SetPoint("TOPRIGHT", -6, -5)
	r.text = K.Text(r, { size = "md" })
	r.text:SetPoint("TOPLEFT", 8, -4)
	r.text:SetPoint("RIGHT", r.extra, "LEFT", -4, 0)
	r.sub = K.Text(r, { size = "sm", color = C.muted, fit = 10, lines = 2, valign = "TOP" })
	r.sub:SetPoint("TOPLEFT", r.text, "BOTTOMLEFT", 0, -2)
	r.sub:SetPoint("RIGHT", -6, 0)
	r:SetScript("OnClick", function(self)
		local dg = DG()
		if dg and self.dungeon then dg.UI:PickDungeon(self.dungeon) end
	end)
	-- el texto entero al pasar el ratón (la entrada puede no caber en dos líneas)
	r:SetScript("OnEnter", function(self)
		if not self.dungeon then return end
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText(self.text:GetText() or "", 1, 1, 1)
		if (self.sub:GetText() or "") ~= "" then GameTooltip:AddLine(self.sub:GetText(), 0.8, 0.8, 0.8, true) end
		GameTooltip:AddLine(TS.L.DGP_HINT, 0.6, 0.8, 1)
		GameTooltip:Show()
	end)
	r:SetScript("OnLeave", function() GameTooltip:Hide() end)
end

local function update(r, it)
	r.dungeon = it.dungeon
	r.text:SetText(it.text)
	r.sub:SetText(it.sub)
	r.extra:SetText(it.extra or "")
	r.sel:SetShown(it.selected)
	r.mark:SetShown(it.selected)
end

-- Progreso guardado, mejor tiempo y mejoras de equipo de una mazmorra (texto corto a la derecha)
local function extraFor(dg, d)
	local parts = {}
	local ups = dg.Gear and dg.Gear:DungeonUpgrades(d)
	if ups and ups > 0 then parts[#parts + 1] = (ICON_UP .. "|cff57e06a%d|r"):format(ups) end
	local saved = dg.db.progress[d.key]
	if saved and saved.wings then
		local done = 0
		for _, w in pairs(saved.wings) do
			for _ in pairs(w.done or {}) do done = done + 1 end
		end
		if done > 0 then parts[#parts + 1] = ("|cffE9B520%d|r" .. ICON_FLAG):format(done) end
	end
	local best
	for k, v in pairs(dg.db.best or {}) do
		if type(v) == "number" and k:sub(1, #d.key + 1) == d.key .. ":" then best = math.min(best or v, v) end
	end
	if best then parts[#parts + 1] = dg.Route.FormatTime(best) end
	return table.concat(parts, "  ")
end

---------------------------------------------------------------------------
-- Pestaña Guía
---------------------------------------------------------------------------
local function stepRow(r)
	r.icon = K.Text(r, { size = "md", justify = "CENTER" })
	r.icon:SetPoint("LEFT", 4, 0)
	r.icon:SetWidth(18)
	r.text = K.Text(r, { size = "md" })
	r.text:SetPoint("LEFT", 26, 0)
	r.text:SetPoint("RIGHT", -110, 0)
	r.right = K.Text(r, { size = "sm", color = C.muted, justify = "RIGHT" })
	r.right:SetPoint("RIGHT", -8, 0)
	r.right:SetWidth(100)
	r.sel = r:CreateTexture(nil, "BACKGROUND", nil, 1)
	r.sel:SetAllPoints()
	r.sel:SetColorTexture(C.accent[1], C.accent[2], C.accent[3], 0.12)
	r:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	r:SetScript("OnClick", function(self)
		local dg = DG()
		local route = dg and dg.state.route
		if route and self.index then dg.Route:SetStep(route, self.index) end
	end)
	r:SetScript("OnEnter", function(self)
		local dg = DG()
		if dg and self.step then dg.UI:ShowStepTooltip(self, self.step) end
	end)
	r:SetScript("OnLeave", K.HideTip)
end

local function stepUpdate(r, it)
	local s, i = it.step, it.index
	r.step, r.index = s, i
	local current = it.current
	r.icon:SetText(s.completed and ICON_DONE or current and ICON_CURRENT or "|cff555a66·|r")
	local label
	if s.kind == "boss" then
		label = ("%d. %s"):format(s.bossIndex or 0, s.title or "?")
	elseif s.kind == "waypoint" then
		label = "|cff66ccff" .. (s.title or "") .. "|r"
	else
		label = "|cffE9B520" .. (s.title or "") .. "|r"
	end
	if s.dangers and #s.dangers > 0 then label = label .. " " .. ICON_DANGER end
	if s.wishItems then label = label .. " " .. ICON_STAR end
	r.text:SetText(label)
	local a = s.completed and 0.55 or 1
	r.text:SetAlpha(a)
	local right = {}
	if s.upgrades and s.upgrades > 0 then right[#right + 1] = (ICON_UP .. "|cff57e06a%d|r"):format(s.upgrades) end
	if s.leg and s.legLen then right[#right + 1] = TS.DG.Nav.FormatDist(s.legLen) end
	r.right:SetText(table.concat(right, "  "))
	r.sel:SetShown(current)
end

local function BuildGuide(parent)
	local L = TS.L
	local g = CreateFrame("Frame", nil, parent)
	g:SetAllPoints()
	g.wings = CreateFrame("Frame", nil, g)
	g.wings:SetPoint("TOPLEFT", 0, 0)
	g.wings:SetPoint("RIGHT", 0, 0)
	g.wings:SetHeight(24)
	g.wingButtons = {}

	g.card = K.Box(g, { bg = C.bg2 })
	g.card:SetHeight(214)
	g.counter = K.Text(g.card, { size = "sm", color = C.muted, justify = "RIGHT" })
	g.counter:SetPoint("TOPRIGHT", -12, -12)
	g.title = K.Text(g.card, { size = "lg", color = C.accent2 })
	g.title:SetPoint("TOPLEFT", 12, -10)
	g.title:SetPoint("RIGHT", g.counter, "LEFT", -8, 0)
	-- texto del paso y peligros: con desplazamiento (la Entrada lleva consejos y misiones)
	g.scroll = K.Scroll(g.card, { gutter = 12, step = 30 })
	g.scroll:SetPoint("TOPLEFT", 12, -32)
	g.scroll:SetPoint("BOTTOMRIGHT", -6, 44)
	local c = g.scroll.content
	g.text = K.Text(c, { size = "md", wrap = true, valign = "TOP" })
	g.text:SetPoint("TOPLEFT", 0, 0)
	g.text:SetPoint("RIGHT", 0, 0)
	g.danger = K.Text(c, { size = "sm", color = C.bad, wrap = true, valign = "TOP" })
	g.danger:SetPoint("TOPLEFT", g.text, "BOTTOMLEFT", 0, -6)
	g.danger:SetPoint("RIGHT", 0, 0)
	local function route() local dg = DG() return dg and dg.state.route, dg end
	g.prev = K.Button(g.card, { text = "< " .. L.DGP_PREV, width = 104, onClick = function()
		local r, dg = route() if r then dg.Route:Step(r, -1) end end })
	g.prev:SetPoint("BOTTOMLEFT", 12, 10)
	g.next = K.Button(g.card, { text = L.DGP_NEXT .. " >", kind = "primary", width = 104, onClick = function()
		local r, dg = route() if r then dg.Route:Step(r, 1) end end })
	g.next:SetPoint("LEFT", g.prev, "RIGHT", 6, 0)
	g.say = K.Button(g.card, { text = L.DGP_SAY, width = 96, tip = L.DGP_SAY_TIP, onClick = function()
		local r, dg = route() if r then dg.Route:AnnounceToParty(r) end end })
	g.say:SetPoint("LEFT", g.next, "RIGHT", 6, 0)
	g.reset = K.Button(g.card, { text = L.DGP_RESET, kind = "ghost", width = 90, tip = L.DGP_RESET_TIP, onClick = function()
		local r, dg = route() if r then dg.Route:Reset(r) end end })
	g.reset:SetPoint("BOTTOMRIGHT", -12, 10)

	g.listLabel = K.Text(g, { size = "sm", color = C.muted, text = L.DGP_STEPS })
	g.box = K.Box(g, { bg = C.bg2 })
	g.box:SetPoint("BOTTOMRIGHT", 0, 0)
	g.list = K.List(g.box, { rowHeight = 24, build = stepRow, update = stepUpdate })
	g.list:SetPoint("TOPLEFT", 4, -4)
	g.list:SetPoint("BOTTOMRIGHT", -4, 4)
	return g
end

local function LayoutGuide(g, hasWings)
	g.card:ClearAllPoints()
	g.card:SetPoint("TOPLEFT", 0, hasWings and -30 or 0)
	g.card:SetPoint("RIGHT", 0, 0)
	g.listLabel:ClearAllPoints()
	g.listLabel:SetPoint("TOPLEFT", g.card, "BOTTOMLEFT", 2, -8)
	g.box:ClearAllPoints()
	g.box:SetPoint("TOPLEFT", g.card, "BOTTOMLEFT", 0, -24)
	g.box:SetPoint("BOTTOMRIGHT", 0, 0)
end

local function UpdateWings(g, route)
	for _, b in ipairs(g.wingButtons) do b:Hide() end
	local n = route and #route.wings or 0
	g.wings:SetShown(n > 1)
	if n < 2 then return false end
	local x = 0
	for i, wing in ipairs(route.wings) do
		local b = g.wingButtons[i]
		if not b then
			b = K.Button(g.wings, { kind = "ghost", width = 120, height = 24, onClick = function(self)
				local dg = DG()
				if dg and dg.state.route then dg.Route:SetWing(dg.state.route, self.wingIndex) end
			end })
			g.wingButtons[i] = b
		end
		b.wingIndex = i
		local label = wing.name or (Tr("Ala ") .. i)
		b:SetLabel(i == route.wingIndex and ("|cffE9B520" .. label .. "|r") or label)
		b:SetWidth(math.max(80, #label * 7 + 20))
		b:ClearAllPoints()
		b:SetPoint("LEFT", x, 0)
		x = x + b:GetWidth() + 4
		b:Show()
	end
	return true
end

function P.RefreshGuide()
	local f = P.frame
	local dg = DG()
	if not (f and dg and f.guide:IsVisible()) then return end
	local g = f.guide
	local route, d = dg.state.route, dg.state.dungeon
	if not (route and d) then return end
	LayoutGuide(g, UpdateWings(g, route))
	local step = dg.Route:GetCurrent(route)
	g.counter:SetFormattedText("%d/%d", route.current, #route.steps)
	g.title:SetText(step and step.title or "")
	local text = ""
	if step then
		if step.kind == "boss" then
			text = dg.Route.StepNote(step)
			if text == "" then text = step.description or "" end
			if step.leg and step.legLen then
				text = text .. (Tr("\n|cff66ccffCamino: %s · %s|r")):format(dg.Nav.FormatDist(step.legLen), dg.Nav:Summary(step.leg, 5))
			end
		else
			text = step.text or ""
			if step.kind == "start" and not dg:IsInsideSelected() then
				local dist, e = dg.Nav:DistanceToEntrance(d)
				if dist then text = (Tr("|cff66ccffEntrada a %s%s|r\n")):format(e.approx and "~" or "", dg.Nav.FormatDist(dist)) .. text end
			end
		end
	end
	g.text:SetText(text)
	local dangers = {}
	for _, dgr in ipairs(step and step.dangers or {}) do dangers[#dangers + 1] = ICON_DANGER .. " " .. dgr.text end
	if step and step.wishItems then
		local names = {}
		for _, w in ipairs(step.wishItems) do names[#names + 1] = w.name or "?" end
		dangers[#dangers + 1] = ICON_STAR .. " |cffffd100" .. table.concat(names, ", ") .. "|r"
	end
	g.danger:SetText(table.concat(dangers, "\n"))
	local th = text ~= "" and (g.text:GetStringHeight() or 0) or 0
	local dh = #dangers > 0 and (g.danger:GetStringHeight() or 0) or 0
	g.text:SetHeight(math.max(1, th))
	g.danger:SetHeight(math.max(1, dh))
	g.scroll:SetContentHeight(th + dh + 10)
	if P.lastStep ~= step then P.lastStep = step g.scroll:ScrollToTop() end
	g.prev:SetDisabled(route.current <= 1)
	g.next:SetDisabled(route.current >= #route.steps)
	local items = {}
	for i, s in ipairs(route.steps) do items[i] = { step = s, index = i, current = i == route.current } end
	g.list:SetData(items)
end

---------------------------------------------------------------------------
-- Pestaña Botín
---------------------------------------------------------------------------
local function lootRow(r)
	r.slot = K.ItemSlot(r, { size = 20, onClick = function(self, button)
		local it = self:GetParent().item
		local dg = DG()
		if not (it and dg and it.id) then return end
		local route = dg.state.route
		dg.Loot:ToggleWish({ itemID = it.id, name = it.name, link = it.link, icon = it.icon }, self:GetParent().step)
		if route then dg.Gear:ScanRoute(route) end
		P.RefreshLoot()
	end })
	r.slot:SetPoint("LEFT", 14, 0)
	r.head = K.Text(r, { size = "md", color = C.accent2 })
	r.head:SetPoint("LEFT", 6, 0)
	r.head:SetPoint("RIGHT", -8, 0)
	r.name = K.Text(r, { size = "md" })
	r.name:SetPoint("LEFT", r.slot, "RIGHT", 8, 0)
	r.name:SetPoint("RIGHT", -170, 0)
	r.chance = K.Text(r, { size = "sm", color = C.muted, justify = "RIGHT" })
	r.chance:SetPoint("RIGHT", -110, 0)
	r.chance:SetWidth(56)
	r.verdict = K.Text(r, { size = "sm", justify = "RIGHT" })
	r.verdict:SetPoint("RIGHT", -8, 0)
	r.verdict:SetWidth(100)
	r:SetScript("OnClick", function(self)
		local dg = DG()
		if self.kind == "boss" and dg and self.index and dg.state.route then dg.Route:SetStep(dg.state.route, self.index) end
	end)
end

local function lootUpdate(r, it)
	r.kind, r.item, r.step, r.index = it.kind, it.item, it.step, it.index
	local isBoss = it.kind == "boss"
	r.head:SetShown(isBoss)
	r.slot:SetShown(not isBoss)
	r.name:SetShown(not isBoss)
	r.chance:SetShown(not isBoss)
	r.verdict:SetShown(not isBoss)
	if isBoss then
		r.head:SetText(it.text)
		return
	end
	local item = it.item
	r.slot:SetItem(item.link, item.icon, item.quality)
	local name = item.link or item.name or (item.id and ("|cff999999" .. TS.L.DGP_ITEM:format(item.id) .. "|r")) or "?"
	if item.wish then name = ICON_STAR .. " " .. name end
	r.name:SetText(name)
	r.chance:SetText(item.chance or "")
	r.verdict:SetText(TS.DG.Gear.VerdictText(item.s))
end

local function BuildLoot(parent)
	local L = TS.L
	local l = CreateFrame("Frame", nil, parent)
	l:SetAllPoints()
	l.summary = K.Text(l, { size = "md" })
	l.summary:SetPoint("TOPLEFT", 2, -4)
	l.hint = K.Text(l, { size = "sm", color = C.muted, justify = "RIGHT", text = L.DGP_LOOT_HINT })
	l.hint:SetPoint("TOPRIGHT", -2, -5)
	l.box = K.Box(l, { bg = C.bg2 })
	l.box:SetPoint("TOPLEFT", 0, -24)
	l.box:SetPoint("BOTTOMRIGHT", 0, 0)
	l.list = K.List(l.box, { rowHeight = 26, build = lootRow, update = lootUpdate })
	l.list:SetPoint("TOPLEFT", 4, -4)
	l.list:SetPoint("BOTTOMRIGHT", -4, 4)
	l.empty = K.Empty(l.box, L.DGP_LOOT_EMPTY)
	l.empty:SetPoint("TOP", 0, -40)
	return l
end

function P.RefreshLoot()
	local f = P.frame
	local dg = DG()
	if not (f and dg and f.loot:IsVisible()) then return end
	local L = TS.L
	local l = f.loot
	local route = dg.state.route
	if not route then return end
	local rows, ups, pending = {}, 0, false
	for i, st in ipairs(route.steps) do
		if st.kind == "boss" then
			local items, wait = dg.Gear:BossLoot(route, st)
			pending = pending or wait
			local n = 0
			for _, it in ipairs(items) do if it.s and it.s.ok then n = n + 1 end end
			st.upgrades = n
			ups = ups + n
			if #items > 0 then
				rows[#rows + 1] = { kind = "boss", index = i, step = st,
					text = ("%d. %s%s"):format(st.bossIndex or 0, st.displayName or st.bossName or "?",
						n > 0 and ("  " .. ICON_UP .. "|cff57e06a%d|r"):format(n) or "") }
				-- primero lo que te sirve
				table.sort(items, function(a, b)
					local ua, ub = a.s and a.s.ok and 1 or 0, b.s and b.s.ok and 1 or 0
					if ua ~= ub then return ua > ub end
					return (a.s and a.s.pct or 0) > (b.s and b.s.pct or 0)
				end)
				for _, it in ipairs(items) do rows[#rows + 1] = { kind = "item", item = it, step = st, index = i } end
			end
		end
	end
	route.upgrades = ups
	local hasGA = TS.GA and TS:IsActive("GA")
	local summary
	if not hasGA then
		summary = "|cff999999" .. L.DGP_LOOT_NOGA .. "|r"
	elseif ups > 0 then
		summary = "|cff57e06a" .. L.DGP_LOOT_UP:format(ups) .. "|r"
	elseif pending then
		summary = ""
	else
		summary = L.DGP_LOOT_NOUP
	end
	l.summary:SetText(summary .. (pending and ("|cff999999" .. L.DGP_LOOT_WAIT:gsub("^%s+", "") .. "|r") or ""))
	f.tabs:SetBadge("loot", ups > 0 and tostring(ups) or "")
	l.list:SetData(rows)
	l.empty:SetShown(#rows == 0)
	-- los datos de objetos llegan del servidor poco a poco: se vuelve a mirar en un momento
	-- (como mucho 15 veces seguidas: un objeto que el servidor no conoce no se espera para siempre)
	if not pending or P.lootRoute ~= route then P.lootTries, P.lootRoute = 0, route end
	if pending and not P.lootRetry and C_Timer and P.lootTries < 15 then
		P.lootRetry = true
		P.lootTries = P.lootTries + 1
		C_Timer.After(1, function() P.lootRetry = nil P.RefreshLoot() end)
	end
end

---------------------------------------------------------------------------
-- Página
---------------------------------------------------------------------------
local function ShowTab(key)
	local f = P.frame
	if not f then return end
	f.tab = key
	f.tabs:Select(key)
	f.guide:SetShown(key == "guide")
	f.map:SetShown(key == "map")
	f.loot:SetShown(key == "loot")
	local dg = DG()
	if key == "map" and dg then
		if dg.RouteMap.content and dg.RouteMap.content:GetParent() == f.map then dg.RouteMap:Refresh()
		else dg.RouteMap:Attach(f.map, "page") end
	elseif key == "guide" then
		P.RefreshGuide()
	elseif key == "loot" then
		P.RefreshLoot()
	end
end

function P.ShowTab(key)
	if P.frame then ShowTab(key) else P.pendingTab = key end
end

function P.Build(parent)
	local L = TS.L
	local f = CreateFrame("Frame", nil, parent)
	P.frame = f
	f.search = K.Input(f, { width = LIST_W, placeholder = L.DGP_SEARCH, onChange = function() P.RefreshList(true) end })
	f.search:SetPoint("TOPLEFT", 0, 0)
	f.all = K.Toggle(f, { label = L.DGP_ALL,
		get = function() local dg = DG() return dg and dg.db.profile.showAll end,
		set = function(v)
			local dg = DG()
			if not dg then return end
			dg.db.profile.showAll = v and true or false
			dg:Fire("SETTINGS_CHANGED", "showAll")
			P.RefreshList(true)
		end })
	f.all:SetScript("OnEnter", function(self) K.Tip(self, L.DGP_ALL, L.DGP_ALL_TIP) end)
	f.all:SetScript("OnLeave", K.HideTip)
	f.all:SetPoint("TOPLEFT", 0, -34)
	f.all:SetWidth(LIST_W)
	f.box = K.Box(f, { bg = C.bg2 })
	f.box:SetPoint("TOPLEFT", 0, -64)
	f.box:SetPoint("BOTTOMLEFT", 0, 22)
	f.box:SetWidth(LIST_W)
	f.list = K.List(f.box, { rowHeight = 46, build = row, update = update })
	f.list:SetPoint("TOPLEFT", 4, -4)
	f.list:SetPoint("BOTTOMRIGHT", -4, 4)
	f.empty = K.Empty(f.box, L.DGP_EMPTY)
	f.empty:SetPoint("TOP", 0, -30)
	f.empty:SetWidth(LIST_W - 40)
	f.hint = K.Text(f, { size = "sm", color = C.muted, text = L.DGP_HINT })
	f.hint:SetPoint("BOTTOMLEFT", 0, 4)
	f.hint:SetWidth(LIST_W)

	-- Cabecera de la mazmorra elegida
	f.name = K.Text(f, { size = "xl", color = C.accent2 })
	f.name:SetPoint("TOPLEFT", X0, -2)
	f.name:SetPoint("RIGHT", -170, 0)
	f.timer = K.Text(f, { size = "md", justify = "RIGHT" })
	f.timer:SetPoint("TOPRIGHT", 0, -6)
	f.timer:SetWidth(166)
	f.info = K.Text(f, { size = "sm", color = C.muted })
	f.info:SetPoint("TOPLEFT", X0, -26)
	f.info:SetPoint("RIGHT", 0, 0)
	f.tabs = K.Segmented(f, { items = {
		{ key = "guide", text = L.DGP_TAB_GUIDE, width = 110 },
		{ key = "map", text = L.DGP_TAB_MAP, width = 130 },
		{ key = "loot", text = L.DGP_TAB_LOOT, width = 110 },
	}, onSelect = ShowTab })
	f.tabs:SetPoint("TOPLEFT", X0, -46)
	f.body = CreateFrame("Frame", nil, f)
	f.body:SetPoint("TOPLEFT", X0, -82)
	f.body:SetPoint("BOTTOMRIGHT", 0, 0)
	f.guide = BuildGuide(f.body)
	f.map = CreateFrame("Frame", nil, f.body)
	f.map:SetAllPoints()
	f.loot = BuildLoot(f.body)
	f.none = K.Empty(f, TS.L.DGP_NONE, "Interface\\Icons\\INV_Misc_Map_01")
	f.none:SetPoint("TOPLEFT", X0 + 40, -120)
	f.none:SetPoint("RIGHT", -40, 0)
	f.none:SetHeight(120)

	-- cronómetro
	local acc = 0
	f:SetScript("OnUpdate", function(_, el)
		acc = acc + el
		if acc < 0.5 then return end
		acc = 0
		P.RefreshTimer()
	end)
	f.tab = P.pendingTab or "guide"
	P.pendingTab = nil
	return f
end

function P.RefreshTimer()
	local f = P.frame
	local dg = DG()
	if not (f and dg) then return end
	local route = dg.state.route
	if not route or not dg.db.profile.timer then f.timer:SetText("") return end
	local fmt = dg.Route.FormatTime
	local best = dg.db.best[dg.Route:BestKey(route)]
	local text = ""
	if route.finished and route.duration then
		text = "|cff57e06a" .. fmt(route.duration) .. "|r"
	elseif route.start and not route.finished and dg:IsInsideSelected() then
		text = fmt(time() - route.start)
	end
	if best then text = text .. (text ~= "" and "  " or "") .. "|cff999999" .. TS.L.DGP_BEST .. " " .. fmt(best) .. "|r" end
	f.timer:SetText(text)
end

function P.RefreshHeader()
	local f = P.frame
	local dg = DG()
	if not (f and dg) then return end
	local d, route = dg.state.dungeon, dg.state.route
	local has = d ~= nil and route ~= nil
	f.tabs:SetShown(has)
	f.body:SetShown(has)
	f.none:SetShown(not has)
	if not has then
		f.name:SetText("")
		f.info:SetText("")
		f.timer:SetText("")
		return
	end
	f.name:SetText(d.name or "?")
	local info = {}
	if d.minLevel then info[#info + 1] = (Tr("Nivel %d-%d")):format(d.minLevel, d.maxLevel or d.minLevel) end
	-- la zona sin la explicación entre paréntesis (cabe en una línea; entera en la lista)
	if d.zone then info[#info + 1] = (d.zone:gsub("%s*%b()", "")) end
	if dg:IsInsideSelected() then info[#info + 1] = "|cff57e06a" .. TS.L.DGP_INSIDE .. "|r" end
	if d.static and d.static.only then info[#info + 1] = "|cff66ccffForever|r" end
	f.info:SetText(table.concat(info, " · "))
	P.RefreshTimer()
end

function P.RefreshList(top)
	local f = P.frame
	local dg = DG()
	if not (f and dg) then return end
	local items = dg.UI:BrowserItems(f.search:GetText())
	for _, it in ipairs(items) do it.extra = extraFor(dg, it.dungeon) end
	f.list:SetData(items)
	if top then f.list:ScrollToTop() end
	f.empty:SetShown(#items == 0)
	f.all:Refresh()
end

function P.Refresh(f)
	f = f or P.frame
	local dg = DG()
	if not (f and dg) then return end
	P.RefreshList()
	P.RefreshHeader()
	if dg.state.route then ShowTab(f.tab or "guide") end
end

-- La lista de la Guía de mazmorras la llama al cambiar el destino
function P.RefreshIfShown()
	if P.frame and P.frame:IsVisible() then
		P.RefreshList()
		P.RefreshHeader()
	end
end

-- Mensajes de la guía: refrescar lo que se ve
local function hook()
	local dg = TS.DG
	if not (dg and dg.On) or P.hooked then return end
	P.hooked = true
	for _, msg in ipairs({ "ROUTE_CHANGED", "STEP_CHANGED", "DUNGEON_SELECTED", "INSTANCE_STATE", "LOOT_CHANGED" }) do
		dg:On(msg, function()
			local f = P.frame
			if not (f and f:IsVisible()) then return end
			P.RefreshHeader()
			if dg.state.route then
				if f.tab == "map" then ShowTab("map") elseif f.tab == "loot" then P.RefreshLoot() else P.RefreshGuide() end
			end
		end)
	end
end
TS:Listen("SUITE_READY", hook)

if TS.Shell then
	local L = TS.L
	TS.Shell:Register({ key = "DUNGEONS", group = "MAZMORRAS", order = 10, icon = "Interface\\Icons\\INV_Misc_Map_01",
		label = L.SH_DUNGEONS, tip = L.SH_DUNGEONS_TIP, desc = L.SH_DUNGEONS_DESC, keywords = "mazmorras dungeon guia ruta entrada botin tactica dungeons guide route entrance loot tactics",
		available = function() return DG() ~= nil end, build = P.Build, refresh = P.Refresh,
		-- (el mapa de ruta no: su ventana suelta sale aparte al entrar en una mazmorra y desde la mini guía;
		-- /dg ruta y el botón de la guía siguen abriendo esta página)
		redirect = { "AllegroDGBrowser", "AllegroDGFrame" },
		popout = function()
			local dg = DG()
			dg.UI:ToggleBrowserWindow(true)
			dg.UI:ShowGuide()
			dg.RouteMap:OpenWindow()
		end })
end
