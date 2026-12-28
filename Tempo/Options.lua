-- Allegro - Tempo/Options.lua
-- Ventana de la suite (/allegro): opciones de Tempo, sinergias y estado de los módulos, con el
-- mismo estilo que las opciones de Quest Radar. GearAdvisor (/ga) y Quest Radar (/qr) conservan
-- sus propias ventanas, a las que se llega desde la pestaña Módulos.
local _, TS = ...; local ns = TS.Tempo
local API = TS.API

local Options = {}
ns.Options = Options

local UI
local frame, tabs, pages = nil, nil, {}

local function G(section, key) return function() return ns.db[section][key] end end
local function S(section, key)
	return function(v)
		ns.db[section][key] = v
		TS:Send("TEMPO_CONFIG", section, key, v)
	end
end

---------------------------------------------------------------------------
-- Páginas
---------------------------------------------------------------------------
local PAGES = {
	{
		key = "tempo", icon = "levelup",
		build = function(p, T)
			local adv = TS.Advanced()
			p:Add(UI.Segmented(p, T.OPT_MODE, T.OPT_MODE_D, {
				{ value = "simple", text = T.MODE_SIMPLE },
				{ value = "advanced", text = T.MODE_ADVANCED },
			}, function() return TS.Advanced() and "advanced" or "simple" end, function(v)
				if (v == "advanced") == TS.Advanced() then return end
				TS.db.suite.mode = v
				TS:Send("TEMPO_CONFIG", "suite", "mode", v)
				Options:Rebuild()
			end))
			p:Add(UI.Section(p, T.OPT_HUD))
			p:Add(UI.Toggle(p, T.OPT_HUD_SHOW, T.OPT_HUD_SHOW_D, G("hud", "enabled"), S("hud", "enabled")))
			if adv then
				p:Add(UI.Toggle(p, T.OPT_HUD_LOCK, nil, G("hud", "locked"), S("hud", "locked")))
			end
			if adv then
				p:Add(UI.Toggle(p, T.OPT_HUD_COMBAT, nil, G("hud", "hideInCombat"), S("hud", "hideInCombat")))
			end
			if adv then
				p:Add(UI.Slider(p, T.OPT_HUD_SCALE, 0.6, 1.6, 0.05, G("hud", "scale"), S("hud", "scale"),
					function(v) return string.format("%d%%", math.floor(v * 100 + 0.5)) end))
			end
			if adv then
				p:Add(UI.Slider(p, T.OPT_HUD_ALPHA, 0.3, 1, 0.05, G("hud", "alpha"), S("hud", "alpha"),
					function(v) return string.format("%d%%", math.floor(v * 100 + 0.5)) end))
			end
			if adv then
				p:Add(UI.Toggle(p, T.OPT_HUD_BARS, nil, G("hud", "bars"), S("hud", "bars")))
			end
			if adv then
				p:Add(UI.Toggle(p, T.OPT_HUD_STATS, T.OPT_HUD_STATS_D, G("hud", "stats"), S("hud", "stats")))
			end
			p:Add(UI.Toggle(p, T.OPT_HUD_XP, T.OPT_HUD_XP_D, G("hud", "xp"), S("hud", "xp")))

			p:Add(UI.Section(p, T.OPT_MVP), 10)
			p:Add(UI.Note(p, T.OPT_MVP_NOTE, TS.MEDIA .. "levelup"))
			p:Add(UI.Toggle(p, T.OPT_MVP_ON, T.OPT_MVP_ON_D, G("mvp", "enabled"), S("mvp", "enabled")))
			if adv then
				p:Add(UI.Segmented(p, T.OPT_RISK, T.OPT_RISK_D, {
					{ value = "AUTO", text = T.RISK_AUTO },
					{ value = "SAFE", text = T.RISK_SAFE },
					{ value = "NORMAL", text = T.RISK_NORMAL },
					{ value = "BOLD", text = T.RISK_BOLD },
				}, G("mvp", "risk"), S("mvp", "risk")))
			end
			p:Add(UI.Toggle(p, T.OPT_MVP_SOUND, nil, G("mvp", "sound"), S("mvp", "sound")))
			if adv then
				p:Add(UI.Toggle(p, T.OPT_MVP_CHAT, nil, G("mvp", "chat"), S("mvp", "chat")))
			end
			local reset = UI.Button(p, T.MENU_RESET_MODEL, 220, function()
				ns.Pull:ResetModel()
				TS.Print(T.MODEL_RESET_DONE)
			end)
			p:Add(reset, 8)
		end,
	},
	{
		key = "route", icon = "arrow",
		build = function(p, T)
			local adv = TS.Advanced()
			p:Add(UI.Section(p, T.OPT_CTI))
			p:Add(UI.Note(p, T.OPT_CTI_NOTE, TS.MEDIA .. "arrow"))
			p:Add(UI.Toggle(p, T.OPT_CTI_ON, nil, G("cti", "enabled"), S("cti", "enabled")))
			if adv then
				p:Add(UI.Toggle(p, T.OPT_CTI_TRAVEL, T.OPT_CTI_TRAVEL_D, G("cti", "travel"), S("cti", "travel")))
			end
			if adv then
				p:Add(UI.Toggle(p, T.OPT_CTI_ROUTE, T.OPT_CTI_ROUTE_D, G("cti", "route"), S("cti", "route")))
			end
			if adv then
				p:Add(UI.Toggle(p, T.OPT_HUD_ROUTE, nil, G("hud", "route"), S("hud", "route")))
			end

			p:Add(UI.Section(p, T.OPT_TRAVEL), 10)
			p:Add(UI.Note(p, T.OPT_TRAVEL_NOTE, "Interface\\Icons\\Ability_Mount_Gryphon_01"))
			p:Add(UI.Toggle(p, T.OPT_TRAVEL_ON, nil, G("travel", "enabled"), S("travel", "enabled")))
			p:Add(UI.Toggle(p, T.OPT_TRAVEL_HEARTH, nil, G("travel", "hearth"), S("travel", "hearth")))
			if adv then
				p:Add(UI.Toggle(p, T.OPT_TRAVEL_CHAT, T.OPT_TRAVEL_CHAT_D, G("travel", "chat"), S("travel", "chat")))
			end
			p:Add(UI.Toggle(p, T.OPT_POLESTAR, T.OPT_POLESTAR_D, G("polestar", "use"), S("polestar", "use")))

			p:Add(UI.Section(p, T.OPT_HUNT), 10)
			p:Add(UI.Toggle(p, T.OPT_HUNT_BTN, T.OPT_HUNT_BTN_D, G("hunt", "button"), function(v)
				S("hunt", "button")(v)
				if ns.Hunt then ns.Hunt:Update() end
			end))
			p:Add(UI.Toggle(p, T.OPT_HUNT_MARK, nil, G("hunt", "mark"), S("hunt", "mark")))
			p:Add(UI.Toggle(p, T.OPT_HUNT_RARES, nil, G("hunt", "rares"), S("hunt", "rares")))
			if adv then
				p:Add(UI.Toggle(p, T.OPT_HUNT_SOUND, nil, G("hunt", "sound"), S("hunt", "sound")))
			end

			p:Add(UI.Section(p, T.OPT_BAGS), 10)
			p:Add(UI.Note(p, T.OPT_BAGS_NOTE, "Interface\\Buttons\\Button-Backpack-Up"))
			p:Add(UI.Toggle(p, T.OPT_BAGS_ON, nil, G("bags", "enabled"), S("bags", "enabled")))
			if adv then
				p:Add(UI.Toggle(p, T.OPT_HUD_BAGS, nil, G("hud", "bags"), S("hud", "bags")))
			end
			if adv then
				p:Add(UI.Slider(p, T.OPT_BAGS_SLOTS, 0, 16, 1, G("bags", "warnSlots"), S("bags", "warnSlots"),
					function(v) return string.format(T.SLOTS_FMT, v) end))
			end
			if adv then
				p:Add(UI.Slider(p, T.OPT_BAGS_MIN, 0, 30, 1, G("bags", "warnMinutes"), S("bags", "warnMinutes"),
					function(v) return string.format(T.MIN_FMT, v) end))
			end
			p:Add(UI.Toggle(p, T.OPT_BAGS_SOUND, nil, G("bags", "sound"), S("bags", "sound")))

			p:Add(UI.Section(p, T.OPT_VENDOR), 10)
			p:Add(UI.Note(p, T.OPT_VENDOR_NOTE, "Interface\\Icons\\Trade_BlackSmithing"))
			p:Add(UI.Toggle(p, T.OPT_VENDOR_SELL, T.OPT_VENDOR_SELL_D, G("vendor", "sellJunk"), S("vendor", "sellJunk")))
			p:Add(UI.Toggle(p, T.OPT_VENDOR_REPAIR, T.OPT_VENDOR_REPAIR_D, G("vendor", "repair"), S("vendor", "repair")))
			p:Add(UI.Toggle(p, T.OPT_VENDOR_DUR, nil, G("vendor", "durability"), function(v)
				S("vendor", "durability")(v)
				if ns.Progress then ns.Progress:ScanDurability() end
			end))
			if adv then
				p:Add(UI.Slider(p, T.OPT_VENDOR_PCT, 5, 60, 5, G("vendor", "warnPct"), function(v)
					S("vendor", "warnPct")(v)
					if ns.Progress then ns.Progress:ScanDurability() end
				end, function(v) return string.format("%d%%", v) end))
			end

			p:Add(UI.Section(p, T.OPT_SUPPLIES), 10)
			p:Add(UI.Note(p, T.OPT_SUPPLIES_NOTE, "Interface\\Icons\\INV_Misc_Food_15"))
			p:Add(UI.Toggle(p, T.OPT_SUPPLIES_RESTOCK, nil, G("supplies", "restock"), S("supplies", "restock")))
			if adv then
				p:Add(UI.Slider(p, T.OPT_SUPPLIES_FOOD, 0, 60, 5, G("supplies", "food"), S("supplies", "food"),
					function(v) return tostring(v) end))
				p:Add(UI.Slider(p, T.OPT_SUPPLIES_AMMO, 0, 2000, 200, G("supplies", "ammo"), S("supplies", "ammo"),
					function(v) return tostring(v) end))
			end
			p:Add(UI.Toggle(p, T.OPT_SUPPLIES_TRAIN, nil, G("supplies", "train"), S("supplies", "train")))
			p:Add(UI.Toggle(p, T.OPT_SUPPLIES_HINT, nil, G("supplies", "levelHint"), S("supplies", "levelHint")))
			if adv then
				p:Add(UI.Slider(p, T.OPT_SUPPLIES_RESERVE, 0, 100, 5, G("supplies", "reserve"), S("supplies", "reserve"),
					function(v) return string.format(T.GOLD_FMT, v) end))
			end
		end,
	},
	{
		key = "synergy", icon = "upgrade",
		build = function(p, T)
			local adv = TS.Advanced()
			p:Add(UI.Section(p, T.OPT_REWARDS))
			p:Add(UI.Note(p, T.OPT_REWARDS_NOTE, TS.MEDIA .. "levelup"))
			p:Add(UI.Toggle(p, T.OPT_REWARDS_ON, nil, G("rewards", "enabled"), S("rewards", "enabled")))
			if adv then
				p:Add(UI.Toggle(p, T.OPT_REWARDS_TRACKER, T.OPT_REWARDS_TRACKER_D, G("rewards", "tracker"), function(v)
					S("rewards", "tracker")(v)
					if ns.Rewards then ns.Rewards:Changed() end
				end))
			end
			if adv then
				p:Add(UI.Toggle(p, T.OPT_REWARDS_TT, nil, G("rewards", "tooltips"), S("rewards", "tooltips")))
			end
			p:Add(UI.Toggle(p, T.OPT_REWARDS_PICK, T.OPT_REWARDS_PICK_D, G("rewards", "pickUpgrade"), S("rewards", "pickUpgrade")))
			if adv then
				p:Add(UI.Toggle(p, T.OPT_REWARDS_TOAST, nil, G("rewards", "toast"), S("rewards", "toast")))
			end

			p:Add(UI.Section(p, T.OPT_PARTY), 10)
			if adv then
				p:Add(UI.Toggle(p, T.OPT_PARTY_SHARE, T.OPT_PARTY_SHARE_D, G("party", "share"), S("party", "share")))
			end
			if adv then
				p:Add(UI.Toggle(p, T.OPT_HUD_PARTY, nil, G("hud", "party"), S("hud", "party")))
			end
		end,
	},
	{
		key = "comfort", icon = "levelup",
		build = function(p, T)
			local adv = TS.Advanced()
			p:Add(UI.Section(p, T.OPT_LEVELING))
			p:Add(UI.Note(p, T.OPT_LEVELING_NOTE, TS.MEDIA .. "levelup"))
			p:Add(UI.Toggle(p, T.OPT_LV_ON, nil, G("leveling", "enabled"), S("leveling", "enabled")))
			p:Add(UI.Toggle(p, T.OPT_LV_TOOLTIP, T.OPT_LV_TOOLTIP_D, G("leveling", "tooltip"), S("leveling", "tooltip")))
			p:Add(UI.Toggle(p, T.OPT_LV_DING, nil, G("leveling", "ding"), S("leveling", "ding")))
			p:Add(UI.Toggle(p, T.OPT_LV_STEPS, T.OPT_LV_STEPS_D, G("leveling", "milestones"), S("leveling", "milestones")))
			p:Add(UI.Toggle(p, T.OPT_LV_GREY, nil, G("leveling", "greyWarn"), S("leveling", "greyWarn")))
			p:Add(UI.Toggle(p, T.OPT_LV_TURNIN, T.OPT_LV_TURNIN_D, G("leveling", "turnIn"), S("leveling", "turnIn")))
			if ns.Ranks and ns.Ranks.Available() then
				p:Add(UI.Toggle(p, T.OPT_LV_RANKS, T.OPT_LV_RANKS_D, G("leveling", "ranks"), S("leveling", "ranks")))
			end
			if ns.Crafts and ns.Crafts.Available() then
				p:Add(UI.Toggle(p, T.OPT_LV_CRAFTS, T.OPT_LV_CRAFTS_D, G("leveling", "crafts"), S("leveling", "crafts")))
			end
			if API.IsClassic() then
				p:Add(UI.Toggle(p, T.OPT_LV_WEAPON, nil, G("leveling", "weaponWarn"), S("leveling", "weaponWarn")))
				p:Add(UI.Toggle(p, T.OPT_LV_PET, nil, G("leveling", "petWarn"), S("leveling", "petWarn")))
			end
			if adv then
				p:Add(UI.Toggle(p, T.OPT_LV_SHOT, nil, G("leveling", "screenshot"), S("leveling", "screenshot")))
				p:Add(UI.Toggle(p, T.OPT_LV_ANNOUNCE, nil, G("leveling", "announce"), S("leveling", "announce")))
			end

			p:Add(UI.Section(p, T.OPT_COMFORT), 10)
			p:Add(UI.Note(p, T.OPT_COMFORT_NOTE, "Interface\\Icons\\INV_Misc_Bag_08"))
			p:Add(UI.Toggle(p, T.OPT_CF_GOSSIP, T.OPT_CF_GOSSIP_D, G("comfort", "gossip"), S("comfort", "gossip")))
			p:Add(UI.Toggle(p, T.OPT_CF_DISMOUNT, T.OPT_CF_DISMOUNT_D, G("comfort", "dismount"), S("comfort", "dismount")))
			p:Add(UI.Toggle(p, T.OPT_CF_LOOT, T.OPT_CF_LOOT_D, G("comfort", "fastLoot"), S("comfort", "fastLoot")))
			p:Add(UI.Toggle(p, T.OPT_CF_DUELS, nil, G("comfort", "declineDuels"), S("comfort", "declineDuels")))
			p:Add(UI.Toggle(p, T.OPT_CF_INVITES, nil, G("comfort", "acceptInvites"), S("comfort", "acceptInvites")))
		end,
	},
	{
		-- 1.4.1: cambiador de capas (Tempo/Layers.lua)
		key = "layers", icon = "party",
		-- solo en las versiones con capas (Forever, Classic Era y TBC)
		available = function() return ns.Layers ~= nil and ns.Layers.Supported() end,
		build = function(p, T)
			local LY = ns.Layers
			p:Add(UI.Section(p, T.OPT_LAYERS))
			p:Add(UI.Note(p, LY.conflict and string.format(T.LY_CONFLICT, LY.conflict) or T.OPT_LAYERS_NOTE, TS.MEDIA .. "party"))
			p:Add(UI.Toggle(p, T.OPT_LY_ON, nil, G("layers", "enabled"), S("layers", "enabled")))
			p:Add(UI.Toggle(p, T.OPT_LY_BAR, nil, G("layers", "bar"), S("layers", "bar")))
			p:Add(UI.Toggle(p, T.OPT_LY_LEAVE, T.OPT_LY_LEAVE_D, G("layers", "autoLeave"), S("layers", "autoLeave")))
			p:Add(UI.Toggle(p, T.OPT_LY_GUILDLAST, T.OPT_LY_GUILDLAST_D, G("layers", "guildLast"), S("layers", "guildLast")))
			p:Add(UI.Toggle(p, T.OPT_LY_SOUND, nil, G("layers", "sound"), S("layers", "sound")))
			p:Add(UI.Toggle(p, T.OPT_LY_HOST, T.OPT_LY_HOST_D, G("layers", "host"), S("layers", "host")))
			p:Add(UI.Toggle(p, T.OPT_LY_NEAR, T.OPT_LY_NEAR_D, G("layers", "skipNear"), S("layers", "skipNear")))
			p:Add(UI.Toggle(p, T.OPT_LY_ELITE, T.OPT_LY_ELITE_D, G("layers", "pauseElite"), S("layers", "pauseElite")))
			local reset = UI.Button(p, T.OPT_LY_RESET, 160, function()
				LY.ResetOptions()
				if p.Refresh then p:Refresh() end
			end)
			p:Add(reset, 8)
		end,
	},
	{
		key = "modules", icon = "logo",
		build = function(p, T)
			p:Add(UI.Section(p, T.OPT_MODULES))
			p:Add(UI.Note(p, T.OPT_MODULES_NOTE))
			for _, key in ipairs(TS.MODULE_ORDER) do
				local m = TS.MODULES[key]
				local row = UI.Toggle(p, m.title, T["MOD_DESC_" .. key],
					function() return TS.db.suite.modules[key] ~= false end,
					function(v)
						TS:SetModuleWanted(key, v)
						TS.Print(T.RELOAD_NEEDED)
					end)
				local base = row.Refresh
				function row:Refresh(instant)
					base(self, instant)
					if TS.conflicts[key] and self.desc then
						self.desc:SetText("|cffff7366" .. string.format(T.MODULE_CONFLICT_SHORT, m.title, TS.conflicts[key]) .. "|r")
					end
				end
				p:Add(row)
			end
			p:Add(UI.Toggle(p, T.OPT_MINIMAP_BTN, T.OPT_MINIMAP_BTN_D,
				function() return not TS.db.suite.minimap.hide end,
				function(v) TS.db.suite.minimap.hide = not v TS:UpdateMinimapButton() end), 10)
			p:Add(UI.Toggle(p, T.OPT_SHELL, T.OPT_SHELL_D,
				function() return TS.Shell and TS.Shell:Enabled() end,
				function(v) if TS.Shell then TS.Shell:SetEnabled(v) end end), 6)
			p:Add(UI.Toggle(p, T.OPT_WH_HINT, T.OPT_WH_HINT_D,
				function() return TS.db.suite.wowheadHint ~= false end,
				function(v) TS.db.suite.wowheadHint = v end), 6)
			p:Add(UI.Section(p, T.OPT_OPEN), 10)
			local ga = UI.Button(p, T.OPEN_GA, 220, function()
				if frame then frame:Hide() end
				SlashCmdList["GEARADVISOR"]("")
			end, true)
			p:Add(ga, 6)
			local qr = UI.Button(p, T.OPEN_QR, 220, function()
				if frame then frame:Hide() end
				SlashCmdList["QUESTRADAR"]("")
			end, true)
			p:Add(qr, 6)
			local journey = UI.Button(p, T.OPEN_QR_JOURNEY, 220, function()
				if frame then frame:Hide() end
				SlashCmdList["QUESTRADAR"]("diario")
			end)
			p:Add(journey, 6)
			p:Add(UI.Section(p, T.OPT_LANG), 10)
			p:Add(UI.Segmented(p, T.OPT_LANG, T.OPT_LANG_D, {
				{ value = "es", text = "Español" },
				{ value = "en", text = "English" },
			}, function() return TS.lang end, function(v)
				TS.db.suite.lang = v
				if TS.GA.db then TS.GA.db.lang = v end
				TS:ApplyLanguage()
				TS.Print(TS.L.RELOAD_NEEDED)
			end))
			p:Add(UI.Note(p, string.format(T.VERSION_NOTE, TS.VERSION, TS.GA.VERSION or "?", TS.QR.version or "?",
				API.FLAVOR, API.INTERFACE)))
		end,
	},
}

-- La página Opciones de la ventana única construye estas mismas secciones
Options.PAGES = PAGES
function Options.UseUI() UI = TS.QR.UI return UI end

---------------------------------------------------------------------------
-- Ventana
---------------------------------------------------------------------------
local function Select(key)
	for k, p in pairs(pages) do p:SetShown(k == key) end
	local page = pages[key]
	if page then
		page:Refresh()
		API.After(0, function() page:Layout() end)
	end
	frame.current = key
	TS:Send("SUITE_WINDOW_TAB", "AllegroPanel", frame)
end

local function Build()
	UI = TS.QR.UI
	local T = TS.L
	frame = UI.Window("AllegroPanel", TS.TITLE, 640, 560)
	frame:SetFrameStrata("DIALOG")
	local defs = {}
	for _, def in ipairs(PAGES) do
		if not def.available or def.available() then
			local icon = (def.icon == "upgrade") and (TS.MEDIA .. "levelup") or (TS.MEDIA .. def.icon)
			defs[#defs + 1] = { key = def.key, text = T["TAB_" .. string.upper(def.key)], icon = icon }
		end
	end
	tabs = UI.Tabs(frame, defs, Select)
	tabs:SetPoint("TOPLEFT", 0, frame.top)
	tabs:SetPoint("TOPRIGHT", 0, frame.top)
	local area = CreateFrame("Frame", nil, frame)
	area:SetPoint("TOPLEFT", 8, frame.top - 38)
	area:SetPoint("BOTTOMRIGHT", -8, 10)
	for _, def in ipairs(PAGES) do
		if not def.available or def.available() then
			local p = UI.Page(area)
			def.build(p, T)
			p:Hide()
			pages[def.key] = p
		end
	end
	frame:SetScript("OnShow", function()
		tabs:Select(frame.current or "tempo")
	end)
	if not Options.listening then
		Options.listening = true
		TS:Listen("TEMPO_CONFIG", function()
			if frame and frame:IsShown() and frame.current and pages[frame.current] then pages[frame.current]:Refresh() end
		end, "CORE")
	end
	frame:Hide()
end

-- Cambiar de modo rehace la ventana (unas opciones aparecen y otras desaparecen)
function Options:Rebuild()
	local page = TS.OptionsPage
	if page and page.Shown() then page.Rebuild("tempo") return end
	local key = frame and frame.current
	if frame then frame:Hide() end
	frame, tabs, pages = nil, nil, {}
	API.After(0, function() TS:OpenPanel(key or "tempo") end)
end

-- Con la ventana única encendida abre su página Opciones en esa sección (sin sección: abre o cierra)
local SHELL_PAGE = { tempo = "TEMPO", route = "ROUTE", synergy = "SYNERGY", modules = "MODULES" }
function TS:OpenPanel(key)
	if not TS.QR.UI then return end
	if TS.Shell and TS.Shell:Route(SHELL_PAGE[key or ""] or "TEMPO", key == nil) then return end
	if not frame then Build() end
	if key and pages[key] then
		frame.current = key
		if frame:IsShown() then tabs:Select(key) return end
		frame:Show()
		return
	end
	frame:SetShown(not frame:IsShown())
end

-- Entrada en Opciones > AddOns del juego
function Options:RegisterBlizzardPanel()
	local T = TS.L
	local p = CreateFrame("Frame")
	p.name = TS.TITLE
	local UIk = TS.QR.UI
	local logo = p:CreateTexture(nil, "ARTWORK")
	logo:SetTexture(TS.MEDIA .. "logo")
	logo:SetSize(64, 64)
	logo:SetPoint("TOPLEFT", 20, -20)
	local t = UIk.Font(p, 22, UIk.C.text)
	t:SetPoint("TOPLEFT", logo, "TOPRIGHT", 14, -8)
	t:SetText(TS.TITLE)
	local d = UIk.Font(p, 12, UIk.C.muted)
	d:SetPoint("TOPLEFT", t, "BOTTOMLEFT", 0, -6)
	d:SetText(T.PANEL_DESC)
	local b = UIk.Button(p, T.PANEL_OPEN, 180, function()
		if _G.SettingsPanel and _G.SettingsPanel:IsShown() then HideUIPanel(_G.SettingsPanel) end
		if _G.InterfaceOptionsFrame and _G.InterfaceOptionsFrame:IsShown() then HideUIPanel(_G.InterfaceOptionsFrame) end
		TS:OpenPanel()
	end, true)
	b:SetPoint("TOPLEFT", logo, "BOTTOMLEFT", 0, -20)
	local Settings = _G.Settings
	if Settings and Settings.RegisterCanvasLayoutCategory and Settings.RegisterAddOnCategory then
		local ok, category = pcall(Settings.RegisterCanvasLayoutCategory, p, TS.TITLE)
		if ok and category then pcall(Settings.RegisterAddOnCategory, category) return end
	end
	if _G.InterfaceOptions_AddCategory then pcall(_G.InterfaceOptions_AddCategory, p) end
end
