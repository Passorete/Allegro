-- Allegro - Core/Hub.lua
-- Punto de entrada común: comando /allegro, entrada del compartimento de addons, panel en las
-- opciones del juego y aviso cuando GearAdvisor o Quest Radar sueltos siguen activos.
local _, TS = ...
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local API = TS.API

---------------------------------------------------------------------------
-- Menú común (compartimento de addons y /allegro menu)
---------------------------------------------------------------------------
function TS:ShowHubMenu(owner)
	local T = TS.L
	local UI = TS.QR.UI
	local items = {
		{ text = TS.TITLE, isTitle = true },
		{ text = T.OPT_SHELL, icon = TS.MEDIA .. "logo", disabled = not (TS.Shell and TS.Shell:Enabled()),
			func = function() TS.Shell:Open("HOME") end },
		{ text = T.HUB_TEMPO, icon = TS.MEDIA .. "levelup", func = function() TS:OpenPanel("tempo") end },
		{ text = T.HUB_HUD, checked = TS.Tempo.db and TS.Tempo.db.hud.enabled,
			func = function() if TS.Tempo.HUD then TS.Tempo.HUD:Toggle() end end },
		{ text = T.HUB_GA, icon = "Interface\\Icons\\INV_Misc_Book_09", func = function() SlashCmdList["GEARADVISOR"]("") end },
		{ text = T.HUB_COMPARE, icon = TS.MEDIA .. "i_search", func = function() SlashCmdList["GEARADVISOR"]("comparar") end },
		{ text = T.HUB_TALENTS, icon = "Interface\\Icons\\Ability_Warrior_DefensiveStance", func = function() SlashCmdList["GEARADVISOR"]("talentos") end },
		{ text = T.HUB_QR, icon = TS.MEDIA .. "logo", func = function() SlashCmdList["QUESTRADAR"]("") end },
		{ text = T.HUB_QR_JOURNEY, icon = TS.MEDIA .. "i_journey", func = function() SlashCmdList["QUESTRADAR"]("diario") end },
		{ text = T.HUB_QR_HISTORY, icon = TS.MEDIA .. "i_check", func = function() SlashCmdList["QUESTRADAR"]("historial") end },
		{ text = T.HUB_QR_TRACKER, checked = TS.QR.db and TS.QR.db.tracker and TS.QR.db.tracker.enabled,
			func = function() SlashCmdList["QUESTRADAR"]("rastreador") end },
		{ text = T.HUB_MODULES, icon = TS.MEDIA .. "i_check", func = function() TS:OpenPanel("modules") end },
	}
	if TS.DG.active then
		table.insert(items, #items, { text = T.HUB_DG, icon = "Interface\\Icons\\INV_Misc_Map_01",
			func = function() TS.DG.UI:ToggleGuide() end })
		table.insert(items, #items, { text = T.HUB_DG_LIST, icon = TS.MEDIA .. "i_search",
			func = function() TS.DG.UI:ToggleBrowser() end })
	end
	if UI and UI.ShowMenu then
		UI.ShowMenu(owner, items, "cursor")
	else
		TS:OpenPanel()
	end
end

---------------------------------------------------------------------------
-- Botón del minimapa: uno solo para toda la suite
---------------------------------------------------------------------------
local mbtn
local function PlaceMinimapButton()
	local cfg = TS.db.suite.minimap
	local a = math.rad(cfg.angle or 218)
	local r = (Minimap:GetWidth() / 2) + 6
	mbtn:ClearAllPoints()
	mbtn:SetPoint("CENTER", Minimap, "CENTER", math.cos(a) * r, math.sin(a) * r)
end

function TS:UpdateMinimapButton()
	if not _G.Minimap or not (TS.db and TS.db.suite) then return end
	local cfg = TS.db.suite.minimap
	if not mbtn then
		if cfg.hide then return end
		mbtn = CreateFrame("Button", "AllegroMinimapButton", Minimap)
		mbtn:SetSize(32, 32)
		mbtn:SetFrameStrata("MEDIUM")
		mbtn:SetFrameLevel(Minimap:GetFrameLevel() + 10)
		mbtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
		mbtn:RegisterForDrag("LeftButton")
		local bg = mbtn:CreateTexture(nil, "BACKGROUND")
		bg:SetTexture(TS.MEDIA .. "circle")
		bg:SetVertexColor(0.05, 0.05, 0.07, 0.9)
		bg:SetSize(26, 26)
		bg:SetPoint("CENTER")
		local icon = mbtn:CreateTexture(nil, "ARTWORK")
		icon:SetTexture(TS.MEDIA .. "logo")
		icon:SetSize(26, 26)
		icon:SetPoint("CENTER")
		local hl = mbtn:CreateTexture(nil, "HIGHLIGHT")
		hl:SetTexture(TS.MEDIA .. "glow")
		hl:SetBlendMode("ADD")
		hl:SetVertexColor(0.91, 0.71, 0.13, 0.6)
		hl:SetSize(44, 44)
		hl:SetPoint("CENTER")
		mbtn:SetScript("OnClick", function(self, button)
			TS:HubClick(self, button)
		end)
		mbtn:SetScript("OnEnter", function(self)
			local T = TS.L
			local shell = TS.Shell and TS.Shell:Enabled()
			GameTooltip:SetOwner(self, "ANCHOR_LEFT")
			GameTooltip:SetText(TS.TITLE)
			GameTooltip:AddLine(shell and T.SH_TT_CLICK or T.HUB_TT_CLICK, 0.85, 0.85, 0.85)
			GameTooltip:AddLine(shell and T.SH_TT_RIGHT or T.HUB_TT_RIGHT, 0.85, 0.85, 0.85)
			GameTooltip:AddLine(T.HUB_TT_DRAG, 0.6, 0.62, 0.68)
			if TS:IsActive("GA") and TS.GA.ComputeGrade then
				local ok, grade = pcall(TS.GA.ComputeGrade, TS.GA)
				if ok and grade then
					GameTooltip:AddLine(" ")
					GameTooltip:AddDoubleLine(TS.GA.L.GRADE, "|c" .. grade.letterColor .. grade.letter .. "|r  "
						.. string.gsub(TS.GA.Fmt(grade.nota, 1), "%.", ",") .. "/10")
				end
			end
			GameTooltip:Show()
		end)
		mbtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
		mbtn:SetScript("OnDragStart", function(self)
			self:SetScript("OnUpdate", function()
				local mx, my = Minimap:GetCenter()
				local cx, cy = GetCursorPosition()
				local scale = Minimap:GetEffectiveScale()
				cfg.angle = math.deg(math.atan2(cy / scale - my, cx / scale - mx))
				PlaceMinimapButton()
			end)
		end)
		mbtn:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
	end
	PlaceMinimapButton()
	mbtn:SetShown(not cfg.hide)
end
TS:Listen("SUITE_READY", function() TS:UpdateMinimapButton() end, "CORE")

-- Clic en el botón del minimapa o del compartimento: con la ventana única, clic = abrirla y
-- clic derecho = menú rápido; sin ella, como siempre (menú y opciones de Tempo)
function TS:HubClick(owner, button)
	if TS.Shell and TS.Shell:Enabled() then
		if button == "RightButton" then TS:ShowHubMenu(owner) else TS.Shell:Toggle() end
		return
	end
	if button == "RightButton" then TS:OpenPanel("tempo") else TS:ShowHubMenu(owner) end
end

function Allegro_OnAddonCompartmentClick(_, button)
	TS:HubClick(nil, button)
end
function Allegro_OnAddonCompartmentEnter(_, button)
	local T = TS.L
	local shell = TS.Shell and TS.Shell:Enabled()
	GameTooltip:SetOwner(button or UIParent, "ANCHOR_LEFT")
	GameTooltip:SetText(TS.TITLE)
	GameTooltip:AddLine(shell and T.SH_TT_CLICK or T.HUB_TT_CLICK, 0.85, 0.85, 0.85)
	GameTooltip:AddLine(shell and T.SH_TT_RIGHT or T.HUB_TT_RIGHT, 0.85, 0.85, 0.85)
	GameTooltip:Show()
end
function Allegro_OnAddonCompartmentLeave()
	GameTooltip:Hide()
end

---------------------------------------------------------------------------
-- /allegro
---------------------------------------------------------------------------
local function Stats()
	local T = TS.L
	local ns = TS.Tempo
	local eff, total
	if ns.Efficiency then eff, total = ns.Efficiency() end
	local s = ns.session or {}
	TS.Print(string.format(T.STATS_CHAT, eff and math.floor(eff + 0.5) or 0, TS.FormatTime(total or 0),
		TS.FormatTime(s.combat), TS.FormatTime(s.travel), TS.FormatTime(s.regen), TS.FormatTime(s.idle), s.fights or 0))
	local P = ns.Progress
	local x = P and P.XP and P:XP()
	if x and x.perHour then
		TS.Print(string.format(T.XP_CHAT, P.Short(x.gained), P.Short(x.perHour), x.level + 1, TS.FormatTime(x.seconds)))
	end
end

local function Modules()
	local T = TS.L
	for _, key in ipairs(TS.MODULE_ORDER) do
		local m = TS.MODULES[key]
		local why = TS.disabled[key]
		local status = (why == "conflict" and ("|cffff7366" .. string.format(T.MODULE_CONFLICT_SHORT, m.title, TS.conflicts[key]) .. "|r"))
			or (why == "user" and ("|cff999999" .. T.MODULE_STATE_OFF .. "|r"))
			or ("|cff4ce65c" .. T.MODULE_STATE_ON .. "|r")
		TS.Print(m.title .. ": " .. status)
	end
end

local function slash(msg)
	local T = TS.L
	local raw = string.match(msg or "", "^%s*%S*%s*(.-)%s*$") or "" -- sin pasar a minúsculas (enlaces del chat)
	msg = string.lower(msg or "")
	local cmd, rest = string.match(msg, "^%s*(%S*)%s*(.-)%s*$")
	local ns = TS.Tempo
	local SECTIONS = { inicio = "HOME", home = "HOME", ventana = "HOME", equipo = "GEAR", gear = "GEAR",
		comparar = "COMPARE", compare = "COMPARE", talentos = "TALENTS", talents = "TALENTS", diario = "JOURNAL",
		journal = "JOURNAL", historial = "HISTORY", history = "HISTORY", mazmorras = "DUNGEONS", dungeons = "DUNGEONS",
		misiones = "QR_OPTIONS", quests = "QR_OPTIONS", ajustes = "OPTIONS", settings = "OPTIONS", opciones = "OPTIONS",
		options = "OPTIONS", jefes = "BOSSES", bosses = "BOSSES", botin = "BOSSES", loot = "BOSSES",
		profesiones = "PROFS", professions = "PROFS", macros = "MACROS", ruta = "ROUTE", route = "ROUTE",
		sinergias = "SYNERGY", synergies = "SYNERGY", modulos = "MODULES", modules = "MODULES",
		gearadvisor = "GA_OPTIONS", radar = "QR_OPTIONS", datos = "DATA", data = "DATA",
		subida = "LEVELING", leveling = "LEVELING", nivel = "LEVELING", comodidad = "COMFORT", comfort = "COMFORT" }
	-- 5.0: datos para mejorar la suite y notas
	if cmd == "datos" or cmd == "data" then
		local D, P = TS.Data, TS.DataPage
		if rest == "" then
			if P then P.Open() end
		elseif rest == "exportar" or rest == "copiar" or rest == "export" then
			if P then P.ShowExport(true) end
		elseif rest == "todo" or rest == "all" then
			if P then P.ShowExport(false) end
		elseif rest == "borrar" or rest == "clear" then
			D:Clear()
			TS.Print(T.DATA_CLEARED)
		elseif rest == "off" or rest == "apagar" then
			D:SetOn(false)
			TS.Print(T.DATA_OFF)
		elseif rest == "on" or rest == "encender" then
			D:SetOn(true)
			TS.Print(T.DATA_ONMSG)
		else
			TS.Print(Tr("/allegro data [export | all | clear | on | off]"))
		end
		return
	elseif cmd == "nota" or cmd == "note" then
		if raw == "" then
			if TS.DataPage then TS.DataPage.AskNote() end
		elseif TS.Data:Note(raw) then
			TS.Print(T.DATA_NOTE_DONE)
		end
		return
	end
	if TS.Shell and TS.Shell:Enabled() and (cmd == "" or SECTIONS[cmd]) then
		if cmd == "" then TS.Shell:Toggle() else TS.Shell:Open(SECTIONS[cmd]) end
		return
	end
	if cmd == "" or cmd == "opciones" or cmd == "options" or cmd == "panel" then
		TS:OpenPanel()
	elseif cmd == "menu" then
		TS:ShowHubMenu(nil)
	elseif cmd == "hud" then
		if ns.HUD then ns.HUD:Toggle() end
	elseif cmd == "bloquear" or cmd == "lock" then
		if ns.db then ns.db.hud.locked = not ns.db.hud.locked end
		TS.Print(ns.db and ns.db.hud.locked and T.HUD_LOCKED or T.HUD_UNLOCKED)
	elseif cmd == "stats" or cmd == "estadisticas" or cmd == "sesion" then
		Stats()
	elseif cmd == "reset" or cmd == "reiniciar" or cmd == "resetsesion" then
		if ns.ResetSession then ns:ResetSession() end
		TS.Print(T.SESSION_RESET_DONE)
	elseif cmd == "learn" or cmd == "aprender" or cmd == "resetmvp" then
		if ns.Pull then ns.Pull:ResetModel() end
		TS.Print(T.MODEL_RESET_DONE)
	elseif cmd == "bolsas" or cmd == "bags" then
		if ns.Bags then
			local p = ns.Bags:Prediction()
			local value, n = ns.Bags:JunkValue()
			TS.Print(string.format(T.BAGS_CHAT, p.free or 0, p.total or 0,
				p.minutes and string.format(T.BAGS_FULL_MIN, math.floor(p.minutes + 0.5)) or T.BAGS_NO_RATE,
				n, TS.Money(value)))
		end
	elseif cmd == "subida" or cmd == "leveling" or cmd == "falta" or cmd == "left" then
		if ns.Leveling then
			TS.Print(ns.Leveling:RemainingText())
			local ready = ns.Leveling:TurnInText()
			if ready then TS.Print(ready) end
		end
	elseif cmd == "zonas" or cmd == "zones" then
		if ns.Zones then ns.Zones:PrintSuggest(tonumber(rest)) end
	elseif cmd == "grises" or cmd == "grey" or cmd == "gray" then
		if ns.Leveling then
			if rest == "abandonar" or rest == "abandon" then ns.Leveling:AskAbandonGrey() else ns.Leveling:PrintGrey() end
		end
	elseif cmd == "rangos" or cmd == "ranks" then
		if ns.Ranks then ns.Ranks:Print() end
	elseif cmd == "fabricar" or cmd == "crafts" then
		if ns.Crafts then ns.Crafts:Print() end
	elseif cmd == "capa" or cmd == "capas" or cmd == "layer" or cmd == "layers" then
		if ns.Layers then ns.Layers.Slash(rest) end
	elseif cmd == "modulos" or cmd == "modules" or cmd == "estado" then
		Modules()
	elseif cmd == "ga" then
		SlashCmdList["GEARADVISOR"](rest)
	elseif cmd == "qr" then
		SlashCmdList["QUESTRADAR"](rest)
	elseif cmd == "diag" or cmd == "diagnostico" or cmd == "diagnostics" then
		local d = ns.diag or { errors = {}, ticks = 0, readable = 0 }
		local function kind(fn, ...)
			if not fn then return Tr("no existe") end
			local ok, v = pcall(fn, ...)
			if not ok then return "error" end
			if API.IsSecret(v) then return Tr("oculto") end
			return type(v) == "number" and "ok" or type(v)
		end
		TS.Print(T.DIAG_HEAD)
		TS.Print(string.format(Tr("v%s · %s %s · tics %d · con vida %d · modo %s"), TS.VERSION, API.FLAVOR, tostring(API.INTERFACE),
			d.ticks or 0, d.readable or 0, TS.Advanced() and Tr("avanzado") or Tr("sencillo")))
		local _, build = API.Call(_G.GetBuildInfo)
		TS.Print(Tr("cliente ") .. tostring(build) .. Tr(" · secretos: ") .. (_G.issecretvalue and Tr("sí") or "no")
			.. Tr(" · combate: ") .. tostring(API.InCombat()))
		TS.Print(Tr("vida: ") .. kind(_G.UnitHealth, "player") .. Tr(" · máx: ") .. kind(_G.UnitHealthMax, "player")
			.. " · %: " .. kind(_G.UnitHealthPercent, "player") .. Tr(" · retrato: ") .. (API.PlayerBar("hp") and kind(function()
				local b = API.PlayerBar("hp") return b:GetValue() end) or Tr("no existe")))
		TS.Print(Tr("maná: ") .. kind(_G.UnitPower, "player", API.POWER_MANA) .. Tr(" · máx: ") .. kind(_G.UnitPowerMax, "player", API.POWER_MANA)
			.. " · %: " .. kind(_G.UnitPowerPercent, "player", API.POWER_MANA))
		local hp = API.HealthPct("player")
		local mp = API.PowerPct("player")
		local function Src(s) return s == "barra del retrato" and Tr(s) or s or Tr("ninguna") end
		TS.Print(string.format(Tr("leído: vida %s (%s) · maná %s (%s)"), hp and string.format("%.0f%%", hp) or "-",
			Src(API.readSource.hp), mp and string.format("%.0f%%", mp) or "-", Src(API.readSource.mp)))
		if ns.Bags then
			local free, total = ns.Bags:Count()
			TS.Print(string.format(Tr("bolsas: %d libres de %d"), free or 0, total or 0))
		end
		local m = ns.char and ns.char.model or {}
		TS.Print(string.format(Tr("combates aprendidos: %d · vida %s · maná %s"), m.n or 0,
			m.hp and m.hp.mean and string.format("%.0f%%", m.hp.mean) or "-", m.mp and m.mp.mean and string.format("%.0f%%", m.mp.mean) or "-"))
		local any = false
		for name, err in pairs(d.errors or {}) do any = true TS.Print(Tr("error en ") .. name .. ": " .. err) end
		if not any then TS.Print(Tr("sin errores en el bucle")) end
	elseif cmd == "debug" then
		TS.debug = not TS.debug
		TS.Print("debug: " .. tostring(TS.debug) .. " · " .. API.FLAVOR .. " " .. API.INTERFACE)
		if not TS.debug then
			local rows = {}
			for ev, st in pairs(TS.Events.stats) do rows[#rows + 1] = { ev, st.n, st.ms } end
			table.sort(rows, function(a, b) return a[3] > b[3] end)
			for i = 1, math.min(8, #rows) do
				TS.Print(string.format("  %s: %d · %.1f ms", rows[i][1], rows[i][2], rows[i][3]))
			end
		end
	elseif cmd == "rendimiento" or cmd == "perf" or cmd == "performance" then
		if rest == "stop" or rest == "parar" then
			if TS.profiling then TS.ProfileReport() else TS.Print(Tr("no hay ninguna medición en marcha.")) end
		else
			TS.StartProfiling(rest)
		end
	elseif cmd == "errores" or cmd == "errors" or cmd == "error" then
		if rest == "borrar" or rest == "clear" then
			TS.ClearErrors()
			TS.Print(Tr("registro de errores vacío"))
			return
		end
		local list = TS.GetErrors()
		if #list == 0 then
			TS.Print(Tr("sin errores de Allegro apuntados. Si te sale una ventana de error de Lua, mira la ruta que muestra: ") ..
				Tr("Interface\\AddOns\\<carpeta>\\... dice qué addon falla."))
			return
		end
		TS.Print((Tr("%d errores distintos (los más recientes al final):")):format(#list))
		for i = math.max(1, #list - 9), #list do
			local e = list[i]
			local when = e.last and date and date(Tr("%d/%m %H:%M"), e.last) or "?"
			TS.Print(("|cffff8040%s|r ×%d · %s%s · v%s"):format(e.owner or "?", e.n or 1, when,
				e.where and (" · " .. e.where) or "", e.version or "?"))
			TS.Print("   " .. tostring(e.msg):gsub("\n.*", ""))
		end
		TS.Print(Tr("|cffE9B520/allegro errors clear|r para vaciarlo."))
	elseif cmd == "version" or cmd == "versión" then
		TS.Version:Report()
	elseif cmd == "wowhead" or cmd == "wh" then
		TS.Wowhead:Slash(raw)
	else
		for _, line in ipairs(T.HELP) do TS.Print(line) end
	end
end

SLASH_ALLEGRO1 = "/allegro"
SlashCmdList["ALLEGRO"] = slash
TS.Slash = slash

---------------------------------------------------------------------------
-- Aviso: GearAdvisor o Quest Radar sueltos siguen activos
---------------------------------------------------------------------------
StaticPopupDialogs["ALLEGRO_CONFLICT"] = {
	text = "%s",
	button1 = _G.ACCEPT or "Aceptar",
	button2 = _G.CANCEL or "Cancelar",
	OnAccept = function()
		local me = API.Clean(API.Call(_G.UnitName, "player"))
		for _, addon in pairs(TS.conflicts) do
			if API.DisableAddOn then pcall(API.DisableAddOn, addon, me) end
		end
		_G.ReloadUI()
	end,
	timeout = 0,
	whileDead = true,
	hideOnEscape = true,
	preferredIndex = 3,
}

local function CheckConflicts()
	if not next(TS.conflicts) then return end
	local T = TS.L
	local names = {}
	for _, key in ipairs(TS.MODULE_ORDER) do
		if TS.conflicts[key] then names[#names + 1] = TS.conflicts[key] end
	end
	local list = table.concat(names, ", ")
	TS.Print(string.format(T.CONFLICT_CHAT, list))
	local dlg = StaticPopupDialogs["ALLEGRO_CONFLICT"] -- 2.0.0: botones en el idioma de Allegro
	dlg.button1, dlg.button2 = Tr("Aceptar"), Tr("Cancelar")
	StaticPopup_Show("ALLEGRO_CONFLICT", string.format(T.CONFLICT_POPUP, list))
end

-- Este archivo es el último del TOC: su PLAYER_LOGIN llega después del de todos los módulos
TS.Events:Register("PLAYER_LOGIN", function() TS:Send("SUITE_READY") end, "CORE")

-- Si el juego bloquea una acción de Allegro, decir cuál (una vez por función) para poder arreglarla
local blockedSeen = {}
local function OnBlocked(event, addon, fn)
	if addon ~= TS.NAME or not fn or blockedSeen[fn] then return end
	blockedSeen[fn] = true
	TS.Print(Tr("El juego ha bloqueado una acción del addon: ") .. tostring(fn)
		.. Tr(". Si las barras o la interfaz se quedan a medias, escribe /reload al salir de combate.")
		.. Tr(" Por favor, avisa con este mensaje para corregirlo."))
	-- también queda en /allegro errores (y en los datos para mejorar), con la zona y si estabas en combate
	local where = (GetRealZoneText and GetRealZoneText() or "?")
		.. ((InCombatLockdown and InCombatLockdown()) and Tr(" · en combate") or "")
	local list = TS.GetErrors and TS.GetErrors()
	if list then
		local key = "CORE:" .. tostring(event) .. ":" .. tostring(fn)
		local now = time and time() or 0
		local found
		for _, e in ipairs(list) do if e.key == key then found = e break end end
		if found then
			found.n, found.last, found.where = (found.n or 1) + 1, now, where
		else
			table.insert(list, { key = key, owner = "CORE", msg = tostring(event) .. ": " .. tostring(fn),
				where = where, n = 1, first = now, last = now, version = TS.VERSION })
		end
	end
end
TS.Events:Register("ADDON_ACTION_BLOCKED", OnBlocked, "CORE")
TS.Events:Register("ADDON_ACTION_FORBIDDEN", OnBlocked, "CORE")

TS:Listen("SUITE_READY", function()
	local T = TS.L
	if TS.Tempo.Options then pcall(TS.Tempo.Options.RegisterBlizzardPanel, TS.Tempo.Options) end
	API.After(4, CheckConflicts)
	API.After(2, function()
		local suite = TS.db and TS.db.suite
		if suite and not suite.welcomed then
			suite.welcomed = true
			TS.Print(T.WELCOME)
			local migrated = {}
			for k, v in pairs(TS.db.migrated or {}) do if v then migrated[#migrated + 1] = k end end
			if #migrated > 0 then TS.Print(T.MIGRATED) end
		end
		-- versión nueva instalada: se dice una vez (así se sabe que el juego cargó la nueva)
		if suite and suite.lastVersion ~= TS.VERSION then
			suite.lastVersion = TS.VERSION
			TS.Print(string.format(Tr("Allegro |cffE9B520%s|r cargado."), tostring(TS.VERSION)))
		end
	end)
end, "CORE")

-- Textos de atajos de teclado de la suite (Bindings.xml): se vuelven a poner cuando se sabe el idioma de Allegro
local function Bindings()
	BINDING_HEADER_ALLEGRO = "Allegro"
	BINDING_NAME_ALLEGRO_PANEL = Tr("Abrir / cerrar Allegro")
	BINDING_NAME_ALLEGRO_HUD = Tr("Mostrar / ocultar el panel de Metronome")
	BINDING_NAME_ALLEGRO_LAYER_SWAP = Tr("Cambiar de capa (pedir invitación)")
	BINDING_NAME_ALLEGRO_LAYER_PANEL = Tr("Mostrar / ocultar el panel de capas")
end
Bindings()
TS:Listen("SUITE_LOADED", Bindings, "CORE")
