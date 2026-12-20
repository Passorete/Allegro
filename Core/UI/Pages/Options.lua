-- Allegro - Core/UI/Pages/Options.lua
-- Página "Opciones" de la ventana única: todas las opciones de la suite en un sitio, con buscador.
-- Secciones (a la izquierda) y, a la derecha, las opciones de la sección elegida:
--   Suite: Tempo y HUD, Ruta y bolsas, Sinergias, Módulos e idioma (Tempo/Options.lua)
--   Quest Radar: sus ocho secciones (QuestRadar/Config.lua)
--   GearAdvisor: sus opciones (GearAdvisor/UI/MainFrame.lua)
--   Guía de mazmorras: sus opciones (DungeonGuide/UI.lua)
-- Cada sección la construye el mismo código que las ventanas sueltas de opciones (que siguen ahí con
-- la ventana única apagada), así que no hay dos listas de opciones que mantener.
-- El buscador mira el texto y la explicación de cada opción de todas las secciones; clic en un
-- resultado: va a su sección y la señala.
local _, TS = ...
local K = TS.Kit
local C = K.C

local P = {}
TS.OptionsPage = P

local NAV_W = 196
local NAV_H = 26

local es, en = TS.LOCALES.es, TS.LOCALES.en
for k, v in pairs({
	SH_OPTIONS = "Opciones", SH_OPTIONS_TIP = "Todas las opciones de la suite, con buscador.",
	SH_OPTIONS_DESC = "Todo lo que se puede ajustar de Allegro, en un solo sitio. Escribe en el buscador para encontrar una opción.",
	OPT_SEARCH = "Buscar una opción", OPT_G_SUITE = "SUITE", OPT_G_QR = "QUEST RADAR", OPT_G_GA = "EQUIPO",
	OPT_G_DG = "MAZMORRAS", OPT_GA = "GearAdvisor", OPT_GA_INTRO = "Tooltips, flechas en las bolsas, avisos de botín, inspección y casa de subastas.",
	OPT_GA_RESET = "Centrar su ventana suelta", OPT_DG = "Guía de mazmorras",
	OPT_DG_INTRO = "Flecha, mapa, avisos y lo que se abre al entrar en una mazmorra.",
	OPT_DG_RESET = "Reiniciar posiciones", OPT_DG_CLEAR = "Borrar marcas de esta mazmorra",
	OPT_QR_RESET = "Opciones por defecto",
	OPT_RESULTS = "%d opciones encontradas", OPT_NO_RESULTS = "Ninguna opción coincide con \"%s\".",
	OPT_RESULT_HINT = "Clic: ir a la opción",
}) do es[k] = v end
for k, v in pairs({
	SH_OPTIONS = "Options", SH_OPTIONS_TIP = "Every option of the suite, with search.",
	SH_OPTIONS_DESC = "Everything you can adjust in Allegro, in one place. Type in the search box to find an option.",
	OPT_SEARCH = "Search an option", OPT_G_SUITE = "SUITE", OPT_G_QR = "QUEST RADAR", OPT_G_GA = "GEAR",
	OPT_G_DG = "DUNGEONS", OPT_GA = "GearAdvisor", OPT_GA_INTRO = "Tooltips, bag arrows, loot alerts, inspection and auction house.",
	OPT_GA_RESET = "Center its own window", OPT_DG = "Dungeon guide",
	OPT_DG_INTRO = "Arrow, map, alerts and what opens when you enter a dungeon.",
	OPT_DG_RESET = "Reset positions", OPT_DG_CLEAR = "Clear marks of this dungeon",
	OPT_QR_RESET = "Default options",
	OPT_RESULTS = "%d options found", OPT_NO_RESULTS = "No option matches \"%s\".",
	OPT_RESULT_HINT = "Click: go to the option",
}) do en[k] = v end

local function QRUI() return TS.QR and TS.QR.UI end
local function Norm(s)
	s = string.lower(tostring(s or ""))
	for a, b in pairs({ ["á"] = "a", ["é"] = "e", ["í"] = "i", ["ó"] = "o", ["ú"] = "u", ["ü"] = "u", ["ñ"] = "n" }) do
		s = s:gsub(a, b)
	end
	return s
end
local function strip(t) return (tostring(t or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T.-|t", "")) end

---------------------------------------------------------------------------
-- Secciones
--   { key, group, title, intro, icon, build = function(page) end, button = { text, fn } }
---------------------------------------------------------------------------
local function sections()
	local L = TS.L
	local list = {}
	local Tempo = TS.Tempo and TS.Tempo.Options
	if Tempo and Tempo.PAGES then
		local ICON = { tempo = "levelup", route = "arrow", synergy = "levelup", modules = "i_check", layers = "party" }
		for _, def in ipairs(Tempo.PAGES) do
			if not def.available or def.available() then
				local up = string.upper(def.key)
				list[#list + 1] = { key = def.key, group = "SUITE", title = L["SH_" .. up] or L["TAB_" .. up],
					intro = L["SH_" .. up .. "_DESC"], icon = TS.MEDIA .. (ICON[def.key] or "logo"),
					build = function(p) Tempo.UseUI() def.build(p, TS.L) end }
			end
		end
	end
	local qr = TS:IsActive("QR") and TS.QR
	if qr and qr.ConfigPages then
		for _, def in ipairs(qr.ConfigPages) do
			list[#list + 1] = { key = "qr:" .. def.key, group = "QR", title = TS.T(def.title), intro = TS.T(def.intro),
				icon = def.iconPath or (qr.KindIcon and qr.KindIcon(def.icon)), build = def.build,
				button = { L.OPT_QR_RESET, function() if qr.ConfirmReset then qr:ConfirmReset() else _G.StaticPopup_Show("ALLEGRO_QR_RESET") end end } }
		end
	end
	local ga = TS:IsActive("GA") and TS.GA
	if ga and ga.UI and ga.UI.OptionItems then
		list[#list + 1] = { key = "ga", group = "GA", title = L.OPT_GA, intro = L.OPT_GA_INTRO,
			icon = "Interface\\Icons\\INV_Misc_Gear_01",
			build = function(p)
				local UI = QRUI()
				for _, it in ipairs(ga.UI.OptionItems()) do
					p:Add(UI.Toggle(p, it[2], nil, function() return ga.db[it[1]] and true or false end,
						function(v) ga.UI.SetOption(it, v) end))
				end
			end,
			button = { L.OPT_GA_RESET, function() ga.UI.ResetPosition() end } }
	end
	local dg = TS.DG and TS.DG.active and TS.DG
	if dg and dg.UI and dg.UI.OPTIONS then
		list[#list + 1] = { key = "dg", group = "DG", title = L.OPT_DG, intro = L.OPT_DG_INTRO,
			icon = "Interface\\Icons\\INV_Misc_Map_01",
			build = function(p)
				local UI = QRUI()
				for _, opt in ipairs(dg.UI.OPTIONS) do
					p:Add(UI.Toggle(p, TS.T(opt[2]), nil, function() return dg.db.profile[opt[1]] and true or false end,
						function(v)
							dg.db.profile[opt[1]] = v and true or false
							dg:Fire("SETTINGS_CHANGED", opt[1])
						end))
				end
				local row = CreateFrame("Frame", nil, p)
				row:SetHeight(40)
				local b = UI.Button(row, L.OPT_DG_CLEAR, 240, function() dg.UI.ClearCustomMarks() end)
				b:SetPoint("LEFT", 10, 0)
				p:Add(row, 10)
			end,
			button = { L.OPT_DG_RESET, function() dg.UI.ResetFrames() end } }
	end
	return list
end

local GROUPS = { { "SUITE", "OPT_G_SUITE" }, { "QR", "OPT_G_QR" }, { "GA", "OPT_G_GA" }, { "DG", "OPT_G_DG" } }

---------------------------------------------------------------------------
-- Índice para el buscador: cada opción que se añade a una sección
---------------------------------------------------------------------------
local function texts(w)
	local out = {}
	for _, k in ipairs({ "label", "desc", "text" }) do
		local fs = w[k]
		if type(fs) == "table" and fs.GetText then
			local t = fs:GetText()
			if t and t ~= "" then out[#out + 1] = strip(t) end
		end
	end
	return out
end

local function track(page, sec)
	local add = page.Add
	page.entries = {}
	function page:Add(w, gap)
		local r = add(self, w, gap)
		local t = texts(w)
		if #t > 0 and not w.isNote then
			-- títulos de apartado (UI.Section): se recuerdan para dar contexto a lo que viene debajo
			if w.isSection then
				self.heading = t[1]
			else
				self.entries[#self.entries + 1] = { sec = sec, widget = w, title = t[1], desc = t[2],
					heading = self.heading, hay = Norm(table.concat(t, " ") .. " " .. (self.heading or "") .. " " .. (sec.title or "")) }
			end
		end
		return r
	end
end

---------------------------------------------------------------------------
-- Construcción
---------------------------------------------------------------------------
local function navButton(parent, sec)
	local b = CreateFrame("Button", nil, parent)
	b:SetHeight(NAV_H)
	b.sel = K.Fill(b, C.panel2)
	b.bar = b:CreateTexture(nil, "ARTWORK")
	b.bar:SetPoint("TOPLEFT")
	b.bar:SetPoint("BOTTOMLEFT")
	b.bar:SetWidth(3)
	b.bar:SetColorTexture(K.unpack(C.accent))
	b.hl = b:CreateTexture(nil, "HIGHLIGHT")
	b.hl:SetAllPoints()
	b.hl:SetColorTexture(1, 1, 1, 0.04)
	b.icon = b:CreateTexture(nil, "ARTWORK")
	b.icon:SetSize(16, 16)
	b.icon:SetPoint("LEFT", 10, 0)
	if sec.icon then b.icon:SetTexture(sec.icon) end
	b.text = K.Text(b, { text = sec.title })
	b.text:SetPoint("LEFT", b.icon, "RIGHT", 8, 0)
	b.text:SetPoint("RIGHT", -4, 0)
	b.key = sec.key
	b:SetScript("OnClick", function() P.Select(sec.key) end)
	return b
end

local function resultRow(r)
	r.title = K.Text(r, { size = "md" })
	r.title:SetPoint("TOPLEFT", 10, -5)
	r.title:SetPoint("RIGHT", -10, 0)
	r.sub = K.Text(r, { size = "sm", color = C.muted })
	r.sub:SetPoint("TOPLEFT", r.title, "BOTTOMLEFT", 0, -3)
	r.sub:SetPoint("RIGHT", -10, 0)
	r:SetScript("OnClick", function(self) if self.entry then P.GoTo(self.entry) end end)
	r:SetScript("OnEnter", function(self)
		if not self.entry then return end
		K.Tip(self, self.entry.title, { self.entry.desc or "", "|cff73ccff" .. TS.L.OPT_RESULT_HINT .. "|r" })
	end)
	r:SetScript("OnLeave", K.HideTip)
end

local function resultUpdate(r, e)
	r.entry = e
	r.title:SetText(e.title)
	local where = e.sec.title .. (e.heading and ("  ·  " .. e.heading) or "")
	r.sub:SetText("|cffe8b521" .. where .. "|r" .. (e.desc and ("  ·  " .. e.desc) or ""))
end

function P.Build(parent)
	local L = TS.L
	local f = CreateFrame("Frame", nil, parent)
	P.frame = f
	f.sections, f.byKey, f.pages, f.nav = sections(), {}, {}, {}
	for _, sec in ipairs(f.sections) do f.byKey[sec.key] = sec end

	-- izquierda: buscador y secciones
	f.search = K.Input(f, { width = NAV_W, placeholder = L.OPT_SEARCH, onChange = function(t) P.Search(t) end })
	f.search:SetPoint("TOPLEFT", 0, 0)
	local side = K.Box(f, { bg = C.side })
	side:SetPoint("TOPLEFT", 0, -34)
	side:SetPoint("BOTTOMLEFT", 0, 0)
	side:SetWidth(NAV_W)
	f.side = side
	local y = -6
	for _, g in ipairs(GROUPS) do
		local first = true
		for _, sec in ipairs(f.sections) do
			if sec.group == g[1] then
				if first then
					local h = K.Text(side, { size = "xs", color = C.dim, text = L[g[2]] })
					h:SetPoint("TOPLEFT", 10, y - 4)
					y = y - 18
					first = false
				end
				local b = navButton(side, sec)
				b:SetPoint("TOPLEFT", 1, y)
				b:SetPoint("TOPRIGHT", -1, y)
				f.nav[sec.key] = b
				y = y - NAV_H
			end
		end
		if not first then y = y - 4 end
	end

	-- derecha: título de la sección, su botón y sus opciones
	local main = CreateFrame("Frame", nil, f)
	main:SetPoint("TOPLEFT", NAV_W + 12, 0)
	main:SetPoint("BOTTOMRIGHT", 0, 0)
	f.main = main
	f.title = K.Text(main, { size = "lg", color = C.accent2 })
	f.title:SetPoint("TOPLEFT", 2, -2)
	f.title:SetPoint("RIGHT", -200, 0)
	f.intro = K.Text(main, { size = "sm", color = C.muted })
	f.intro:SetPoint("TOPLEFT", f.title, "BOTTOMLEFT", 0, -4)
	f.intro:SetPoint("RIGHT", -200, 0)
	f.button = K.Button(main, { text = "", width = 190, kind = "ghost", onClick = function()
		local sec = f.byKey[P.section or ""]
		if sec and sec.button then sec.button[2]() end
	end })
	f.button:SetPoint("TOPRIGHT", 0, 0)
	f.area = K.Box(main, { bg = C.bg2 })
	f.area:SetPoint("TOPLEFT", 0, -44)
	f.area:SetPoint("BOTTOMRIGHT", 0, 0)

	-- resultados del buscador (en el sitio de las opciones)
	f.results = K.List(f.area, { rowHeight = 42, build = resultRow, update = resultUpdate })
	f.results:SetPoint("TOPLEFT", 4, -4)
	f.results:SetPoint("BOTTOMRIGHT", -4, 4)
	f.results:Hide()
	f.noResults = K.Empty(f.area, "")
	f.noResults:SetPoint("TOP", 0, -40)
	f.noResults:SetWidth(460)
	f.noResults:Hide()
	return f
end

-- La sección se construye la primera vez que hace falta (verla o buscar en ella)
local function pageFor(key)
	local f = P.frame
	local page = f.pages[key]
	if page then return page end
	local sec = f.byKey[key]
	local UI = QRUI()
	if not (sec and UI) then return nil end
	page = UI.Page(f.area)
	page:ClearAllPoints()
	page:SetPoint("TOPLEFT", 2, -2)
	page:SetPoint("BOTTOMRIGHT", -2, 2)
	-- el ancho del contenido llega con OnSizeChanged; si el área ya tiene tamaño, se pone ya
	local w = f.area:GetWidth()
	if w and w > 4 then page.child:SetWidth(w - 4) end
	track(page, sec)
	local ok, err = pcall(sec.build, page)
	if not ok then TS.Print("|cffff6650" .. tostring(err) .. "|r") end
	page:Hide()
	f.pages[key] = page
	return page
end

function P.Select(key)
	local f = P.frame
	if not f then P.section = key return end
	if not f.byKey[key] then key = f.sections[1] and f.sections[1].key end
	if not key then return end
	P.section = key
	if (f.search:GetText() or "") ~= "" then
		f.search:SetText("")
		P.Search("")
	end
	local sec = f.byKey[key]
	for k, b in pairs(f.nav) do
		local on = k == key
		b.sel:SetShown(on)
		b.bar:SetShown(on)
		b.text:SetTextColor(K.unpack(on and C.text or C.muted))
	end
	f.title:SetText(sec.title or "")
	f.intro:SetText(sec.intro or "")
	f.button:SetShown(sec.button ~= nil)
	if sec.button then f.button:SetLabel(sec.button[1]) end
	for k, p in pairs(f.pages) do p:SetShown(k == key) end
	local page = pageFor(key)
	if page then
		page:Show()
		page:Refresh()
		TS.API.After(0, function() if page:IsVisible() then page:Layout() end end)
	end
end

-- Todas las opciones que coinciden con el texto, en todas las secciones
function P.Find(text)
	local f = P.frame
	local q = Norm(text)
	local out = {}
	if q == "" or not f then return out end
	for _, sec in ipairs(f.sections) do
		local page = pageFor(sec.key)
		for _, e in ipairs(page and page.entries or {}) do
			if e.hay:find(q, 1, true) then out[#out + 1] = e end
		end
	end
	return out
end

function P.Search(text)
	local f = P.frame
	if not f then return end
	local L = TS.L
	local searching = (text or "") ~= ""
	f.results:SetShown(searching)
	for k, p in pairs(f.pages) do p:SetShown(not searching and k == P.section) end
	if not searching then
		f.noResults:Hide()
		local sec = f.byKey[P.section or ""]
		f.title:SetText(sec and sec.title or "")
		f.intro:SetText(sec and sec.intro or "")
		f.button:SetShown(sec ~= nil and sec.button ~= nil)
		return
	end
	local found = P.Find(text)
	f.results:SetData(found)
	f.results:ScrollToTop()
	f.title:SetText(L.OPT_RESULTS:format(#found))
	f.intro:SetText("")
	f.button:Hide()
	f.noResults:SetShown(#found == 0)
	f.noResults:SetText(L.OPT_NO_RESULTS:format(text))
end

-- Ir a una opción encontrada: su sección, desplazada hasta ella y señalada un momento
function P.GoTo(e)
	P.Select(e.sec.key)
	local page = P.frame.pages[e.sec.key]
	if not page then return end
	page:Layout()
	local y = 0
	for _, w in ipairs(page.items) do
		if w == e.widget then break end
		local _, _, _, _, oy = w:GetPoint(1)
		y = y + (w:GetHeight() or 0) + math.abs(oy or 0)
	end
	local max = math.max(0, (page.child:GetHeight() or 0) - (page:GetHeight() or 0))
	page:SetVerticalScroll(math.max(0, math.min(max, y - 20)))
	local w = e.widget
	if not w.flash then
		w.flash = w:CreateTexture(nil, "BACKGROUND")
		w.flash:SetAllPoints()
		w.flash:SetColorTexture(C.accent[1], C.accent[2], C.accent[3], 0.16)
	end
	w.flash:Show()
	TS.API.After(1.6, function() w.flash:Hide() end)
	P.found = e
end

function P.Refresh(f)
	f = f or P.frame
	if not f then return end
	if not P.section or not f.byKey[P.section] then P.section = f.sections[1] and f.sections[1].key end
	if (f.search:GetText() or "") == "" then P.Select(P.section) end
end

function P.Shown() return P.frame ~= nil and P.frame:IsVisible() end

-- Rehacer secciones (cambiar a modo sencillo o avanzado hace aparecer o desaparecer opciones)
function P.Rebuild(key)
	local f = P.frame
	if not f then return end
	for k, page in pairs(f.pages) do
		if not key or k == key or (key == "tempo" and f.byKey[k] and f.byKey[k].group == "SUITE") then
			page:Hide()
			f.pages[k] = nil
		end
	end
	P.Select(P.section)
end

-- Cambió una opción por otro camino (comando, menú, otra ventana): se repinta lo que se ve
local function changed()
	local f = P.frame
	local page = f and P.section and f.pages[P.section]
	if page and page:IsVisible() then page:Refresh() end
end
TS:Listen("TEMPO_CONFIG", changed, "CORE")
if TS.QR and TS.QR.Listen then TS.QR:Listen("CONFIG", changed) end

if TS.Shell then
	local L = TS.L
	local S = TS.Shell
	local function hasUI() return QRUI() ~= nil end
	S:Register({ key = "OPTIONS", group = "AJUSTES", order = 10, icon = "Interface\\Icons\\INV_Misc_Gear_01",
		label = L.SH_OPTIONS, tip = L.SH_OPTIONS_TIP, desc = L.SH_OPTIONS_DESC,
		keywords = "opciones ajustes tempo hud ruta bolsas sinergias modulos idioma quest radar rastreador flecha placas gearadvisor tooltip mazmorras options settings route bags synergies modules language tracker arrow nameplates dungeons",
		available = hasUI, build = P.Build, refresh = P.Refresh,
		popout = function()
			local sec = P.section or "tempo"
			if sec:find("^qr:") then TS.QR:ToggleConfig(sec:sub(4))
			elseif sec == "ga" then
				local ui = TS.GA.UI
				ui:Create()
				ui.frame:Show()
				ui:SelectTab(ui.tab or "GEAR")
				ui:SetOptionsPage(true)
			elseif sec == "dg" then TS.DG.UI:OpenOptions()
			else TS:OpenPanel(sec) end
		end })
	-- las claves de antes: atajos a su sección
	local function alias(key, section, avail, redirect)
		S:Register({ key = key, alias = "OPTIONS", label = L["SH_" .. key] or key, redirect = redirect,
			available = avail or hasUI,
			onAlias = function() P.Select(section) end,
			isCurrent = function() return P.section == section end })
	end
	alias("TEMPO", "tempo")
	alias("ROUTE", "route")
	alias("SYNERGY", "synergy")
	alias("MODULES", "modules")
	alias("COMFORT", "comfort")
	alias("LAYERS", "layers", function() return hasUI() and TS.Tempo.Layers ~= nil and TS.Tempo.Layers.Supported() end)
	alias("QR_OPTIONS", "qr:plates", function() return TS:IsActive("QR") end, { "QuestRadarConfig" })
	alias("GA_OPTIONS", "ga", function() return TS:IsActive("GA") end)
end
