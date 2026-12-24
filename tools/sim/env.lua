-- Entorno simulado del juego para Allegro: funciones globales, estado del personaje, objetos,
-- registro de misiones, bolsas y placas de nombre.
-- Perfiles: RETAIL (12.x), MISTS (5.5), WRATH (3.4), TBC (2.5), VANILLA (1.15), FOREVER (1.60) y
-- LEGACY (cliente Classic sin C_Container, C_TooltipInfo ni C_AddOns: prueba las rutas de respaldo).
local M = require("wowmock")

local E = {}
local PROFILES = {
	RETAIL  = { iface = 120107, project = 1, modernLog = true, container = true, tooltipInfo = true, addons = true, settings = true, spec = true, journal = true },
	MISTS   = { iface = 50505,  project = 19, modernLog = false, container = true, tooltipInfo = true, addons = true, settings = true, spec = true, journal = true },
	WRATH   = { iface = 30404,  project = 11, modernLog = false, container = true, tooltipInfo = false, addons = true, settings = true },
	TBC     = { iface = 20506,  project = 5, modernLog = false, container = true, tooltipInfo = false, addons = true, settings = true },
	VANILLA = { iface = 11508,  project = 2, modernLog = false, container = true, tooltipInfo = false, addons = true, settings = true, hardcore = true },
	FOREVER = { iface = 16001,  project = 2, modernLog = false, container = true, tooltipInfo = true, addons = true, settings = true },
	LEGACY  = { iface = 11506,  project = 2, modernLog = false, container = false, tooltipInfo = false, addons = false, settings = false },
}

function E.setup(flavor, opts)
	opts = opts or {}
	local P = assert(PROFILES[flavor], "perfil desconocido " .. tostring(flavor))
	E.P = P
	local G = _G

	-------------------------------------------------------------------
	-- Lua de WoW
	-------------------------------------------------------------------
	G.strsplit = function(sep, s, limit)
		local out, start = {}, 1
		while true do
			if limit and #out == limit - 1 then out[#out + 1] = s:sub(start) break end
			local i, j = s:find(sep, start, true)
			if not i then out[#out + 1] = s:sub(start) break end
			out[#out + 1] = s:sub(start, i - 1)
			start = j + 1
		end
		return unpack(out)
	end
	G.strjoin = function(sep, ...) return table.concat({ ... }, sep) end
	G.strtrim = function(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end
	G.strmatch, G.strfind, G.strsub, G.strlower, G.strupper, G.strlen = string.match, string.find, string.sub, string.lower, string.upper, string.len
	G.strrep, G.gsub, G.format = string.rep, string.gsub, string.format
	G.tinsert, G.tremove, G.tconcat = table.insert, table.remove, table.concat
	G.floor, G.ceil, G.abs, G.max, G.min, G.sqrt, G.mod = math.floor, math.ceil, math.abs, math.max, math.min, math.sqrt, math.fmod
	G.wipe = function(t) for k in pairs(t) do t[k] = nil end return t end
	G.table.wipe = G.wipe
	G.tContains = function(t, v) for _, x in pairs(t) do if x == v then return true end end return false end
	G.tInvert = function(t) local r = {} for k, v in pairs(t) do r[v] = k end return r end
	G.CopyTable = function(t) local r = {} for k, v in pairs(t) do r[k] = type(v) == "table" and G.CopyTable(v) or v end return r end
	G.Mixin = function(o, ...) for i = 1, select("#", ...) do for k, v in pairs((select(i, ...))) do o[k] = v end end return o end
	G.CreateFromMixins = function(...) return G.Mixin({}, ...) end
	G.BackdropTemplateMixin = {}
	G.CreateColor = function(r, g, b, a)
		return { r = r, g = g, b = b, a = a or 1, GetRGB = function(c) return c.r, c.g, c.b end,
			GetRGBA = function(c) return c.r, c.g, c.b, c.a end,
			GenerateHexColor = function(c) return string.format("ff%02x%02x%02x", c.r * 255, c.g * 255, c.b * 255) end,
			WrapTextInColorCode = function(c, t) return "|c" .. c:GenerateHexColor() .. t .. "|r" end }
	end
	G.bit = { band = function(a, b) local r, p = 0, 1 while a > 0 and b > 0 do if a % 2 == 1 and b % 2 == 1 then r = r + p end a, b, p = math.floor(a / 2), math.floor(b / 2), p * 2 end return r end,
		bor = function(a, b) local r, p = 0, 1 while a > 0 or b > 0 do if a % 2 == 1 or b % 2 == 1 then r = r + p end a, b, p = math.floor(a / 2), math.floor(b / 2), p * 2 end return r end,
		lshift = function(a, n) return a * 2 ^ n end, rshift = function(a, n) return math.floor(a / 2 ^ n) end }
	G.geterrorhandler = function() return M.report end
	G.seterrorhandler = function() end
	G.securecall = function(fn, ...) return pcall(fn, ...) end
	G.hooksecurefunc = function(a, b, c)
		local tbl, name, hook = G, a, b
		if type(a) == "table" then tbl, name, hook = a, b, c end
		local orig = tbl[name]
		if type(orig) ~= "function" then error("hooksecurefunc: " .. tostring(name) .. " no es una función") end
		tbl[name] = function(...) local r = { orig(...) } hook(...) return unpack(r) end
	end
	G.issecurevariable = function() return true end
	G.debugprofilestop = function() return os.clock() * 1000 end
	G.GetTime = function() return M.clock end
	G.GetServerTime = function() return 1762600000 + math.floor(M.clock) end
	G.time = function(t) if t then return os.time(t) end return 1762600000 + math.floor(M.clock) end
	G.date = function(fmt, t) return os.date(fmt, t) end
	G.Ambiguate = function(n) return (n:gsub("%-.*$", "")) end
	G.print = function(...) local t = {} for i = 1, select("#", ...) do t[i] = tostring((select(i, ...))) end M.chat[#M.chat + 1] = table.concat(t, " ") end
	-- Valores secretos (Midnight y Forever): E.secret(tipo) crea uno que, como en el juego, falla al
	-- compararlo, operarlo, convertirlo a texto o usar sus métodos; issecretvalue los reconoce
	E.secrets = setmetatable({}, { __mode = "k" })
	function E.secret(kind)
		local u = newproxy(true)
		local mt = getmetatable(u)
		local function boom(what)
			return function() error(("attempt to %s a secret %s value"):format(what, kind), 2) end
		end
		mt.__index = boom("index")
		mt.__tostring = boom("perform string conversion on")
		mt.__concat = boom("concatenate")
		mt.__lt, mt.__le, mt.__eq = boom("compare"), boom("compare"), boom("compare")
		for _, op in ipairs({ "__add", "__sub", "__mul", "__div", "__mod", "__pow", "__unm", "__len", "__call" }) do
			mt[op] = boom("perform arithmetic on")
		end
		E.secrets[u] = kind
		return u
	end
	G.issecretvalue = (flavor == "RETAIL" or flavor == "FOREVER") and function(v) return E.secrets[v] ~= nil end or nil

	-------------------------------------------------------------------
	-- Interfaz
	-------------------------------------------------------------------
	G.CreateFrame = function(kind, name, parent, template) return M.createFrame(kind, name, parent, template) end
	G.UIParent = M.createFrame("Frame", "UIParent")
	G.UIParent:SetSize(1024, 768)
	G.WorldFrame = M.createFrame("Frame", "WorldFrame")
	G.Minimap = M.createFrame("Frame", "Minimap", G.UIParent)
	G.Minimap:SetSize(140, 140)
	G.Minimap.GetZoom = function() return 0 end
	G.GameTooltip = M.createFrame("GameTooltip", "GameTooltip", G.UIParent)
	G.GameTooltipTextLeft1 = M.newObject("FontString", "GameTooltipTextLeft1", G.GameTooltip)
	G.ItemRefTooltip = M.createFrame("GameTooltip", "ItemRefTooltip", G.UIParent)
	G.ShoppingTooltip1 = M.createFrame("GameTooltip", "ShoppingTooltip1", G.UIParent)
	G.ShoppingTooltip2 = M.createFrame("GameTooltip", "ShoppingTooltip2", G.UIParent)
	G.WorldMapFrame = M.createFrame("Frame", "WorldMapFrame", G.UIParent)
	G.WorldMapFrame:Hide()
	E.worldMapID = 1429
	G.WorldMapFrame.GetMapID = function() return E.worldMapID end
	G.WorldMapFrame.canvas = M.createFrame("Frame", nil, G.WorldMapFrame)
	G.WorldMapFrame.GetCanvas = function(self) return self.canvas end
	G.WorldMapFrame.providers = {}
	G.WorldMapFrame.pins = {}
	G.WorldMapFrame.AddDataProvider = function(self, p) p.owningMap = self table.insert(self.providers, p) end
	G.WorldMapFrame.GetCanvasScale = function() return 1 end
	G.MapCanvasDataProviderMixin = { GetMap = function(self) return self.owningMap end }
	G.MapCanvasPinMixin = { UseFrameLevelType = function() end, SetScalingLimits = function() end,
		SetPosition = function(self, x, y) self.pos = { x, y } end, GetMap = function(self) return self.owningMap end,
		ApplyFrameLevel = function(self) self:SetFrameLevel(20) end }
	-- niveles del mapa: los tipos que no existen en un cliente dan error, como en el juego
	local LEVELS = { PIN_FRAME_LEVEL_AREA_POI = 20, PIN_FRAME_LEVEL_QUEST_BLOB = 30, PIN_FRAME_LEVEL_ACTIVE_QUEST = 40 }
	E.pinLevels = LEVELS
	G.WorldMapFrame.GetPinFrameLevelsManager = function()
		return { GetValidFrameLevel = function(_, t) return LEVELS[t] + 0 end }
	end
	G.CreateFramePool = function() return {} end
	G.WorldMapFrame.RemoveDataProvider = function() end
	G.WorldMapFrame.ScrollContainer = M.createFrame("Frame", nil, G.WorldMapFrame)
	G.WorldMapFrame.ScrollContainer.Child = M.createFrame("Frame", nil, G.WorldMapFrame.ScrollContainer)
	G.WorldMapFrame.OnMapChanged = function() end
	G.WorldMapFrame.AcquirePin = function(self, template, ...)
		if E.brokenPins then error("pin template not found: " .. tostring(template)) end
		local pool = self.pinPools[template]
		local pin = pool and (pool.createFunc or pool.creationFunc)(pool) or M.createFrame("Frame", nil, self)
		if pin.OnLoad then pin:OnLoad() end
		pin.owningMap = self
		if pin.OnAcquired then pin:OnAcquired(...) end
		if pin.ApplyFrameLevel then pin:ApplyFrameLevel() end
		table.insert(self.pins, pin)
		return pin
	end
	G.WorldMapFrame.RemoveAllPinsByTemplate = function(self) for _, p in ipairs(self.pins) do p:Hide() end self.pins = {} end
	G.WorldMapFrame.EnumeratePinsByTemplate = function() return function() end end
	G.WorldMapFrame.pinPools = {}
	G.CharacterFrame = M.createFrame("Frame", "CharacterFrame", G.UIParent)
	G.CharacterFrame:Hide()
	G.PaperDollFrame = M.createFrame("Frame", "PaperDollFrame", G.CharacterFrame)
	G.QuestInfoFrame = M.createFrame("Frame", "QuestInfoFrame", G.UIParent)
	G.QuestInfoFrame.rewardsFrame = M.createFrame("Frame", nil, G.QuestInfoFrame)
	G.QuestInfoFrame.rewardsFrame.RewardButtons = {}
	for i = 1, 2 do
		local b = M.createFrame("Button", "QuestInfoRewardsFrameQuestInfoItem" .. i, G.QuestInfoFrame.rewardsFrame)
		b.type = "choice"
		b:SetID(i)
		b.Icon = b:CreateTexture()
		G.QuestInfoFrame.rewardsFrame.RewardButtons[i] = b
	end
	if P.modernLog then
		G.QuestMapFrame = M.createFrame("Frame", "QuestMapFrame", G.WorldMapFrame)
		G.ObjectiveTrackerFrame = M.createFrame("Frame", "ObjectiveTrackerFrame", G.UIParent)
	else
		G.QuestLogFrame = M.createFrame("Frame", "QuestLogFrame", G.UIParent)
		G.QuestLogFrame:Hide()
		G.QuestWatchFrame = M.createFrame("Frame", "QuestWatchFrame", G.UIParent)
	end
	G.DEFAULT_CHAT_FRAME = M.createFrame("Frame", "ChatFrame1", G.UIParent)
	G.DEFAULT_CHAT_FRAME.AddMessage = function(_, msg) M.chat[#M.chat + 1] = tostring(msg) end
	G.ChatFrame1 = G.DEFAULT_CHAT_FRAME
	G.ChatEdit_InsertLink = function() return true end
	G.ChatFrame_OpenChat = function() end
	G.SlashCmdList = {}
	G.UISpecialFrames = {}
	G.StaticPopupDialogs = {}
	G.StaticPopup_Show = function(name, a1, a2, data)
		M.popups = M.popups or {}
		M.popups[#M.popups + 1] = name
		local d = G.StaticPopupDialogs[name]
		if not d then error("StaticPopup_Show: diálogo " .. tostring(name) .. " no existe") end
		M.lastPopup = { name = name, text = a1, data = data }
		return { data = data }
	end
	G.StaticPopup_Hide = function() end
	G.ShowUIPanel = function(f) if f then f:Show() end end
	G.HideUIPanel = function(f) if f then f:Hide() end end
	G.ToggleQuestLog = function() end
	G.OpenWorldMap = function() end
	G.QuestMapFrame_OpenToQuestDetails = function() end
	G.ReloadUI = function() M.reloaded = true end
	G.GetCursorPosition = function() return 600, 400 end
	G.IsShiftKeyDown = function() return E.shift == true end
	G.IsControlKeyDown = function() return false end
	G.IsAltKeyDown = function() return false end
	G.IsModifiedClick = function() return false end
	G.GetMouseFocus = function() return nil end
	G.STANDARD_TEXT_FONT = "Fonts\\FRIZQT__.TTF"
	G.GameFontNormal, G.GameFontHighlight, G.GameFontNormalLarge = {}, {}, {}
	G.YES, G.NO, G.ACCEPT, G.CANCEL, G.OKAY, G.CLOSE = "Sí", "No", "Aceptar", "Cancelar", "Vale", "Cerrar"
	G.SOUNDKIT = setmetatable({}, { __index = function(_, k) return 1000 end })
	G.PlaySound = function() return true end
	G.PlaySoundFile = function() return true end
	G.GetCoinTextureString = function(v) return tostring(v) .. "c" end
	-- SIM_LANG=en: cliente en inglés (Allegro sale en inglés; ver el final de run.lua)
	G.GetLocale = function() return os.getenv("SIM_LANG") == "en" and "enUS" or "esES" end
	G.GetBindingKey = function(name) return E.bindings and E.bindings[name] end
	G.GetBindingText = function(key) return key end
	G.InCombatLockdown = function() return E.combat == true end
	G.CreateVector2D = function(x, y) return { x = x, y = y, GetXY = function(self) return self.x, self.y end } end
	G.Enum = {
		PowerType = { Mana = 0, Rage = 1, Energy = 3 },
		TooltipDataType = { Item = 0, Spell = 1, Unit = 2, Object = 7 },
		TooltipDataLineType = { QuestObjective = 8, QuestTitle = 17, QuestPlayer = 18 },
		ItemClass = { Weapon = 2, Armor = 4, Questitem = 12 },
		ItemQuality = { Poor = 0, Common = 1, Uncommon = 2, Rare = 3, Epic = 4 },
	}
	G.LE_PARTY_CATEGORY_HOME, G.LE_PARTY_CATEGORY_INSTANCE = 1, 2
	G.NUM_BAG_SLOTS, G.BACKPACK_CONTAINER = 4, 0
	G.BASE_MOVEMENT_SPEED = 7
	G.WOW_PROJECT_ID = P.project
	G.WOW_PROJECT_MAINLINE, G.WOW_PROJECT_CLASSIC = 1, 2
	G.GetBuildInfo = function() return "sim", "99999", "Nov 8 2026", P.iface end
	G.IsLoggedIn = function() return E.loggedIn == true end

	-------------------------------------------------------------------
	-- Personaje
	-------------------------------------------------------------------
	E.player = { name = "Ana", level = 20, hp = 1000, hpMax = 1000, mp = 800, mpMax = 800, speed = 0, facing = 0,
		x = 0.40, y = 0.50, mapID = 1429, resting = false, dead = false, buffs = {} }
	local p = E.player
	local units = {}  -- placas: "nameplate1" -> { name, guid, level, hostile, classification }
	E.units = units
	function M.unitName(unit) if unit == "player" then return p.name end local u = units[unit] return u and u.name end
	G.UnitName = function(unit) return M.unitName(unit) end
	G.UnitFullName = function(unit) return M.unitName(unit), "Reino" end
	G.UnitClass = function(unit) if unit == "player" then return "Paladín", "PALADIN", 2 end return "Guerrero", "WARRIOR", 1 end
	G.UnitClassBase = function() return "PALADIN", 2 end
	G.UnitRace = function() return "Humano", "Human", 1 end
	G.UnitSex = function() return 3 end
	G.UnitFactionGroup = function() return "Alliance", "Alianza" end
	G.UnitLevel = function(unit) if unit == "player" then return p.level end local u = units[unit] return u and u.level or 1 end
	G.UnitEffectiveLevel = G.UnitLevel
	G.UnitGUID = function(unit) if unit == "player" then return "Player-1-00000001" end local u = units[unit] return u and u.guid end
	G.UnitExists = function(unit) return unit == "player" or units[unit] ~= nil end
	G.UnitIsUnit = function(a, b) return a == b end
	G.UnitIsPlayer = function(unit) return unit == "player" end
	G.UnitPlayerControlled = function(unit) return unit == "player" end
	G.UnitIsDead = function(unit) if unit == "player" then return p.dead end local u = units[unit] return u and u.dead or false end
	G.UnitIsDeadOrGhost = function(unit) return G.UnitIsDead(unit) end
	G.UnitIsGameObject = function() return false end
	E.raidMarks = {}
	G.GetRaidTargetIndex = function(unit) return E.raidMarks[unit] end
	G.SetRaidTarget = function(unit, idx) if E.raidMarks[unit] == idx then E.raidMarks[unit] = nil else E.raidMarks[unit] = idx end end
	G.UnitCanAttack = function(_, unit) local u = units[unit] return u and u.hostile or false end
	G.UnitCanCooperate = function() return false end
	G.UnitIsFriend = function(_, unit) local u = units[unit] return not (u and u.hostile) end
	G.UnitClassification = function(unit) local u = units[unit] return u and u.classification or "normal" end
	G.UnitIsQuestBoss = function() return false end
	G.UnitHealth = function(unit) if unit == "player" then return p.hp end return 100 end
	G.UnitHealthMax = function(unit) if unit == "player" then return p.hpMax end return 100 end
	G.UnitPower = function(unit, t) if unit == "player" and (t == nil or t == 0) then return p.mp end return 0 end
	G.UnitPowerMax = function(unit, t) if unit == "player" and (t == nil or t == 0) then return p.mpMax end return 0 end
	G.UnitPowerType = function() return 0, "MANA" end
	G.UnitAffectingCombat = function(unit) return unit == "player" and E.combat == true end
	G.UnitInParty = function() return false end
	G.UnitInRaid = function() return nil end
	G.UnitInRange = function() return false end
	G.UnitStat = function(_, i) local base = ({ 30, 20, 25, 18, 22 })[i] or 10 return base, base, 0, 0 end
	G.UnitArmor = function() return 900, 900, 900, 0, 0 end
	G.UnitAttackPower = function() return 120, 0, 0 end
	G.UnitRangedAttackPower = function() return 20, 0, 0 end
	G.UnitAttackSpeed = function() return 2.6, 0 end
	G.UnitDamage = function() return 30, 45, 0, 0, 0, 0, 1 end
	G.UnitDefense = function() return 100, 0 end
	G.UnitAttackBothHands = function() return 100, 0, 0, 0 end
	G.UnitBuff = function(_, i) local b = p.buffs[i] if b then return b.name, 136000, 1, nil, 30, M.clock + 20, "player", false, false, b.spellId end end
	G.UnitAura = G.UnitBuff
	G.GetUnitSpeed = function() return p.speed, 7, 7, 4.7 end
	G.GetPlayerFacing = function() return p.facing end
	-- Posición en el mundo (norte, oeste, altura, mapa); nil = oculta (p. ej. dentro de instancias)
	G.UnitPosition = function(unit)
		if unit == "player" and p.world then return p.world[1], p.world[2], p.world[3] or 0, p.world[4] end
	end
	G.CombatLogGetCurrentEventInfo = function() return unpack(E.cleu or {}) end
	G.IsResting = function() return p.resting end
	G.IsFalling = function() return false end
	G.IsMounted = function() return false end
	G.IsInInstance = function() return false, "none" end
	G.IsInGroup = function() return false end
	G.IsInRaid = function() return false end
	G.IsInGuild = function() return false end
	G.GetNumGroupMembers = function() return 0 end
	G.GetRealZoneText = function() return "Bosque de Elwynn" end
	G.GetZoneText = G.GetRealZoneText
	G.GetSubZoneText = function() return "" end
	G.GetMinimapZoneText = G.GetRealZoneText
	G.GetMaxPlayerLevel = function() return ({ RETAIL = 90, MISTS = 90, WRATH = 80, TBC = 70 })[flavor] or 60 end
	G.GetMaxLevelForPlayerExpansion = (flavor == "RETAIL") and G.GetMaxPlayerLevel or nil
	G.GetXPExhaustion = function() return nil end
	G.UnitXP = function() return 1000 end
	G.UnitXPMax = function() return 5000 end
	G.GetMoney = function() return 12345 end
	G.GetPowerRegen = function() return 4, 2 end
	G.GetManaRegen = G.GetPowerRegen
	G.GetCritChance = function() return 5 end
	G.GetRangedCritChance = function() return 5 end
	G.GetSpellCritChance = function() return 4 end
	G.GetHitModifier = function() return 0 end
	G.GetSpellHitModifier = function() return 0 end
	G.GetDodgeChance = function() return 5 end
	G.GetParryChance = function() return 5 end
	G.GetBlockChance = function() return 5 end
	G.GetCombatRating = function() return 0 end
	G.GetCombatRatingBonus = function() return 0 end
	G.GetCombatRatingBonusForCombatRatingValue = function(_, v) return (v or 0) / 10 end
	G.GetExpertise = function() return 0, 0 end
	G.GetHaste = function() return 0 end
	G.GetMastery = function() return 0 end
	G.GetMasteryEffect = function() return 0 end
	G.GetVersatilityBonus = function() return 0 end
	G.GetSpellBonusDamage = function() return 0 end
	G.GetSpellBonusHealing = function() return 0 end
	G.GetShapeshiftForm = function() return 0 end
	G.GetShapeshiftFormID = function() return nil end
	G.GetInventorySlotInfo = function(name) local map = { HeadSlot = 1, NeckSlot = 2, ShoulderSlot = 3, ChestSlot = 5, WaistSlot = 6, LegsSlot = 7, FeetSlot = 8, WristSlot = 9, HandsSlot = 10, Finger0Slot = 11, Finger1Slot = 12, Trinket0Slot = 13, Trinket1Slot = 14, BackSlot = 15, MainHandSlot = 16, SecondaryHandSlot = 17, RangedSlot = 18, TabardSlot = 19, ShirtSlot = 4 } return map[name] or 1, "" end
	G.GetInventoryItemDurability = function() return 50, 60 end
	G.GetInventoryItemID = function(_, slot) local l = G.GetInventoryItemLink("player", slot) return l and tonumber(l:match("item:(%d+)")) end
	G.GetInventoryItemTexture = function() return 134400 end
	G.GetInventoryItemQuality = function() return 2 end
	G.CanInspect = function() return false end
	G.NotifyInspect = function() end
	G.CheckInteractDistance = function() return false end
	G.GetNumSkillLines = function() return 0 end
	G.GetSkillLineInfo = function() return nil end
	G.GetProfessions = function() return nil end
	-- Macros de personaje con estado (nombre -> cuerpo) y cursor
	local macros = {}
	E.macros = macros
	G.GetNumMacros = function() return 0, #macros end
	G.GetMacroIndexByName = function(name)
		for i, m in ipairs(macros) do if m.name == name then return 120 + i end end
		return 0
	end
	G.CreateMacro = function(name, icon, body) macros[#macros + 1] = { name = name, body = body } return 120 + #macros end
	G.EditMacro = function(idx, name, icon, body)
		local m = macros[idx - 120]
		if not m then error("macro no encontrada") end
		if name then m.name = name end
		if body then m.body = body end
		return idx
	end
	G.GetMacroBody = function(idx) local m = macros[idx - 120] return m and m.body end
	G.PickupMacro = function(name) E.cursor = { "macro", name } end
	G.GetCursorInfo = function() if E.cursor then return unpack(E.cursor) end end
	G.IsPlayerSpell = function(id) return E.knownSpells ~= nil and E.knownSpells[id] == true end
	G.GetTalentTabInfo = function(i) return ({ "Sagrado", "Protección", "Reprensión" })[i], 0, 0, ({ 0, 5, 15 })[i], 0, 0 end
	G.GetNumTalentTabs = function() return 3 end
	G.GetActiveTalentGroup = function() return 1 end
	G.GetNumTalentGroups = function() return 1 end
	G.GetPrimaryTalentTree = function() return 3 end
	if P.spec then
		G.GetSpecialization = function() return 3 end
		G.GetSpecializationInfo = function(i) return ({ 65, 66, 70 })[i], ({ "Sagrado", "Protección", "Reprensión" })[i], "", 135920, ({ "HEALER", "TANK", "DAMAGER" })[i] end
		G.GetNumSpecializations = function() return 3 end
		G.GetSpecializationInfoByID = function(id) local i = ({ [65] = 1, [66] = 2, [70] = 3 })[id] return id, ({ "Sagrado", "Protección", "Reprensión" })[i or 3], "", 135920, ({ "HEALER", "TANK", "DAMAGER" })[i or 3], "PALADIN" end
		G.GetSpecializationInfoForClassID = function(_, i) return ({ 65, 66, 70 })[i], ({ "Sagrado", "Protección", "Reprensión" })[i], "", 135920, ({ "HEALER", "TANK", "DAMAGER" })[i] end
		G.GetNumSpecializationsForClassID = function() return 3 end
		G.GetSpecializationRole = function(i) return ({ "HEALER", "TANK", "DAMAGER" })[i] end
		G.GetActiveSpecGroup = function() return 1 end
	end
	if P.hardcore then
		G.C_GameRules = { IsHardcoreActive = function() return true end }
	end

	-------------------------------------------------------------------
	-- Objetos
	-------------------------------------------------------------------
	local ITEMS = {
		[2000] = { "Yelmo de la frontera", 2, 22, 15, "Armadura", "Placas", 1, "INVTYPE_HEAD", 133071, 520, 4, 4, { ITEM_MOD_STRENGTH_SHORT = 6, ITEM_MOD_STAMINA_SHORT = 5, RESISTANCE0_NAME = 300 } },
		[2001] = { "Yelmo viejo", 1, 10, 5, "Armadura", "Placas", 1, "INVTYPE_HEAD", 133071, 40, 4, 4, { ITEM_MOD_STAMINA_SHORT = 1, RESISTANCE0_NAME = 120 } },
		[2002] = { "Espada de guardia", 2, 20, 15, "Arma", "Espadas de una mano", 1, "INVTYPE_WEAPON", 135274, 800, 2, 7, { ITEM_MOD_STRENGTH_SHORT = 3, ITEM_MOD_DAMAGE_PER_SECOND_SHORT = 12 } },
		[2003] = { "Túnica de aprendiz", 2, 18, 12, "Armadura", "Tela", 1, "INVTYPE_ROBE", 132656, 300, 4, 1, { ITEM_MOD_INTELLECT_SHORT = 5, ITEM_MOD_SPIRIT_SHORT = 3 } },
		[2004] = { "Piel de lobo rota", 0, 5, 0, "Basura", "Basura", 20, "", 134367, 12, 15, 0, {} },
		[2005] = { "Carne de lobo dura", 1, 1, 0, "Misión", "Misión", 20, "", 133970, 0, 12, 0, {} },
		[2006] = { "Botas gastadas", 1, 8, 3, "Armadura", "Placas", 1, "INVTYPE_FEET", 132535, 25, 4, 4, { ITEM_MOD_STAMINA_SHORT = 1 } },
		[2007] = { "Guantes de seda", 2, 16, 10, "Armadura", "Tela", 1, "INVTYPE_HAND", 132939, 150, 4, 1, { ITEM_MOD_INTELLECT_SHORT = 4 } },
	}
	E.ITEMS = ITEMS
	local function itemID(item)
		if type(item) == "number" then return item end
		if type(item) == "string" then return tonumber(item:match("item:(%d+)")) or tonumber(item) end
	end
	function E.link(id)
		local it = ITEMS[id]
		local color = ({ [0] = "ff9d9d9d", [1] = "ffffffff", [2] = "ff1eff00", [3] = "ff0070dd", [4] = "ffa335ee" })[it[2]]
		return "|c" .. color .. "|Hitem:" .. id .. "::::::::" .. p.level .. ":::::|h[" .. it[1] .. "]|h|r"
	end
	local function GetItemInfo(item)
		local id = itemID(item)
		local it = id and ITEMS[id]
		if not it then return nil end
		return it[1], E.link(id), it[2], it[3], it[4], it[5], it[6], it[7], it[8], it[9], it[10], it[11], it[12], 1, 0, nil, false
	end
	local function GetItemInfoInstant(item)
		local id = itemID(item)
		local it = id and ITEMS[id]
		if not it then return nil end
		return id, it[5], it[6], it[8], it[9], it[11], it[12]
	end
	local function GetItemStats(link)
		local id = itemID(link)
		local it = id and ITEMS[id]
		if not it then return nil end
		local r = {}
		for k, v in pairs(it[13]) do r[k] = v end
		return r
	end
	G.GetItemInfo, G.GetItemInfoInstant, G.GetItemStats = GetItemInfo, GetItemInfoInstant, GetItemStats
	G.GetDetailedItemLevelInfo = function(link) local id = itemID(link) return ITEMS[id] and ITEMS[id][3] end
	G.GetItemIcon = function(id) return ITEMS[itemID(id)] and ITEMS[itemID(id)][9] end
	G.GetItemQualityColor = function() return 1, 1, 1, "ffffffff" end
	G.GetItemCount = function(id) return E.itemCounts and E.itemCounts[id] or 0 end
	G.GetItemSpell = function() return nil end
	G.GetItemGem = function() return nil end
	G.IsEquippableItem = function(item) local id = itemID(item) return ITEMS[id] and ITEMS[id][8] ~= "" end
	G.EquipItemByName = function() end
	G.GetItemClassInfo = function(c) return ({ [2] = "Arma", [4] = "Armadura", [12] = "Misión" })[c] or "?" end
	G.GetItemSubClassInfo = function() return "?" end
	if flavor ~= "LEGACY" then
		G.C_Item = {
			GetItemInfo = GetItemInfo, GetItemInfoInstant = GetItemInfoInstant, GetItemStats = GetItemStats,
			GetDetailedItemLevelInfo = G.GetDetailedItemLevelInfo, IsEquippableItem = G.IsEquippableItem,
			GetItemQualityByID = function(id) local it = ITEMS[itemID(id)] return it and it[2] end,
			GetItemQualityColor = G.GetItemQualityColor, GetItemIconByID = G.GetItemIcon,
			RequestLoadItemDataByID = function() end, GetItemNumSockets = function() return 0 end,
			GetItemGem = function() return nil end, EquipItemByName = function() end,
			GetItemNameByID = function(id) local it = ITEMS[itemID(id)] return it and it[1] end,
			DoesItemExistByID = function(id) return ITEMS[itemID(id)] ~= nil end,
			IsItemDataCachedByID = function() return true end,
			GetItemCount = function(id) return E.itemCounts and E.itemCounts[id] or 0 end,
			GetCurrentItemLevel = function() return nil end,
		}
	end
	-- Clientes modernos (Midnight y Forever): las funciones antiguas de objetos ya no existen; solo C_Item
	if flavor == "RETAIL" or flavor == "FOREVER" then
		for _, name in ipairs({ "GetItemInfo", "GetItemInfoInstant", "GetItemStats", "GetItemQualityColor",
			"GetItemIcon", "IsEquippableItem", "GetItemCount", "GetItemSpell", "GetItemGem", "EquipItemByName",
			"GetDetailedItemLevelInfo" }) do
			G[name] = nil
		end
	end
	-- equipo puesto: yelmo viejo y botas
	E.equipped = { [1] = 2001, [8] = 2006 }
	G.GetInventoryItemLink = function(unit, slot)
		if unit ~= "player" then return nil end
		local id = E.equipped[slot]
		return id and E.link(id) or nil
	end

	-------------------------------------------------------------------
	-- Bolsas
	-------------------------------------------------------------------
	E.bags = { [0] = { size = 16, items = { [1] = { 2004, 3 }, [2] = { 2005, 3 }, [3] = { 2003, 1 } } }, [1] = { size = 10, items = {} } }
	function M.bagLink(bag, slot) local b = E.bags[bag] local it = b and b.items[slot] return it and E.link(it[1]) end
	local function numSlots(bag) local b = E.bags[bag] return b and b.size or 0 end
	local function freeSlots(bag)
		local b = E.bags[bag]
		if not b then return 0, 0 end
		local used = 0
		for _ in pairs(b.items) do used = used + 1 end
		return b.size - used, 0
	end
	local function itemInfoTable(bag, slot)
		local b = E.bags[bag]
		local it = b and b.items[slot]
		if not it then return nil end
		return { iconFileID = ITEMS[it[1]][9], stackCount = it[2], isLocked = false, quality = ITEMS[it[1]][2],
			isReadable = false, hasLoot = false, hyperlink = E.link(it[1]), isFiltered = false, hasNoValue = ITEMS[it[1]][10] == 0,
			itemID = it[1], isBound = false }
	end
	if P.container then
		G.C_Container = {
			GetContainerNumSlots = numSlots, GetContainerNumFreeSlots = freeSlots,
			GetContainerItemLink = function(bag, slot) return M.bagLink(bag, slot) end,
			GetContainerItemInfo = itemInfoTable,
			GetContainerItemID = function(bag, slot) local i = itemInfoTable(bag, slot) return i and i.itemID end,
		}
	else
		G.GetContainerNumSlots = numSlots
		G.GetContainerNumFreeSlots = freeSlots
		G.GetContainerItemLink = function(bag, slot) return M.bagLink(bag, slot) end
		G.GetContainerItemInfo = function(bag, slot)
			local t = itemInfoTable(bag, slot)
			if not t then return nil end
			return t.iconFileID, t.stackCount, t.isLocked, t.quality, t.isReadable, t.hasLoot, t.hyperlink, t.isFiltered, t.hasNoValue, t.itemID
		end
	end

	-------------------------------------------------------------------
	-- Registro de misiones
	-------------------------------------------------------------------
	E.quests = {
		{ header = "Bosque de Elwynn" },
		{ id = 101, title = "Los lobos cruzan la frontera", level = 10, objectives = { { text = "Carne de lobo dura: 3/8", type = "item", have = 3, need = 8 } },
			choices = { 2000, 2003 } },
		{ id = 102, title = "Un mensaje urgente", level = 12, objectives = { { text = "Habla con el capitán Rojas", type = "event", have = 0, need = 1 } } },
	}
	local selected = 0
	local function logRows()
		local rows = {}
		for _, q in ipairs(E.quests) do rows[#rows + 1] = q end
		return rows
	end
	local function questByID(id) for _, q in ipairs(E.quests) do if q.id == id then return q end end end
	local function objText(o) return o.text:gsub("%d+/%d+", o.have .. "/" .. o.need) end
	local function complete(q)
		if not q.objectives then return false end
		for _, o in ipairs(q.objectives) do if o.have < o.need then return false end end
		return true
	end
	E.completeQuest = function(id) local q = questByID(id) for _, o in ipairs(q.objectives) do o.have = o.need end end
	G.GetNumQuestLogEntries = function() local n = 0 for _, q in ipairs(E.quests) do if q.id then n = n + 1 end end return #E.quests, n end
	G.GetQuestLogTitle = function(i)
		local q = logRows()[i]
		if not q then return nil end
		if q.header then return q.header, 0, nil, true, false, nil, 0, 0 end
		return q.title, q.level, nil, false, false, complete(q) and 1 or nil, 0, q.id
	end
	G.GetNumQuestLeaderBoards = function(i) local q = logRows()[i] return q and q.objectives and #q.objectives or 0 end
	G.GetQuestLogLeaderBoard = function(j, i)
		local q = logRows()[i]
		local o = q and q.objectives and q.objectives[j]
		if not o then return nil end
		return objText(o), o.type, o.have >= o.need
	end
	G.SelectQuestLogEntry = function(i) selected = i end
	G.GetQuestLogSelection = function() return selected end
	G.GetQuestLogQuestText = function() return "", "" end
	G.GetQuestLogSpecialItemInfo = (flavor ~= "VANILLA" and flavor ~= "LEGACY") and function() return nil end or nil
	E.turnedIn, E.itemCounts, E.calls = {}, {}, {}
	G.IsQuestFlaggedCompleted = function(id) return E.turnedIn[id] == true end
	G.GetQuestsCompleted = function() return { [50] = true } end
	G.GetQuestLink = function(id) return "|cffffff00|Hquest:" .. tostring(id) .. ":10|h[Misión]|h|r" end
	G.GetQuestGreenRange = function() return 8 end
	G.GetQuestDifficultyColor = function() return { r = 1, g = 1, b = 0 } end
	G.QuestLogPushQuest = function() end
	G.SetAbandonQuest = function() end
	G.AbandonQuest = function() end
	-- recompensas de la misión seleccionada
	local function selectedQuest()
		if P.modernLog then return questByID(selected) end
		local q = logRows()[selected]
		return q
	end
	G.GetNumQuestLogChoices = function() local q = selectedQuest() return q and q.choices and #q.choices or 0 end
	G.GetNumQuestLogRewards = function() return 0 end
	-- como el juego: responde por la misión seleccionada, no por la que se le pase
	G.GetQuestLogRewardXP = function() local q = selectedQuest() return q and q.xp or 0 end
	G.GetQuestLogItemLink = function(kind, i)
		local q = selectedQuest()
		if kind == "choice" and q and q.choices and q.choices[i] then return E.link(q.choices[i]) end
	end
	G.GetQuestLogChoiceInfo = function() return nil end
	G.C_QuestLog = {
		IsQuestFlaggedCompleted = function(id) return E.turnedIn[id] == true end,
		IsOnQuest = function(id) return questByID(id) ~= nil end,
		GetQuestObjectives = P.modernLog and function(id)
			local q = questByID(id)
			if not q then return {} end
			local out = {}
			for i, o in ipairs(q.objectives or {}) do
				out[i] = { text = objText(o), type = o.type, finished = o.have >= o.need, numFulfilled = o.have, numRequired = o.need }
			end
			return out
		end or nil,
		GetTitleForQuestID = function(id) local q = questByID(id) return q and q.title end,
		IsComplete = function(id) local q = questByID(id) return q and complete(q) or false end,
		ReadyForTurnIn = function(id) local q = questByID(id) return q and complete(q) or false end,
		IsWorldQuest = function() return false end,
		-- en Classic el juego no tiene puntos ni zonas de misión en el mapa
		GetQuestsOnMap = function() if not P.modernLog then return {} end return { { questID = 101, x = 0.4, y = 0.5 }, { questID = 102, x = 0.3, y = 0.6 }, { questID = 999, x = 0.5, y = 0.5 } } end,
		GetQuestWatchType = function() return nil end,
		GetDistanceSqToQuest = function() return 10000 end,
		GetAllCompletedQuestIDs = P.modernLog and function() return { 50 } end or nil,
		GetMaxNumQuestsCanAccept = function() return 25 end,
	}
	if P.modernLog then
		local CQ = G.C_QuestLog
		CQ.GetNumQuestLogEntries = function() return #E.quests end
		CQ.GetInfo = function(i)
			local q = E.quests[i]
			if not q then return nil end
			if q.header then return { title = q.header, isHeader = true } end
			return { title = q.title, questID = q.id, isHeader = false, level = q.level, frequency = 0, isTask = false, isHidden = false }
		end
		CQ.GetSelectedQuest = function() return selected end
		CQ.SetSelectedQuest = function(id) selected = id end
		CQ.SetAbandonQuest = function() end
		CQ.AbandonQuest = function() end
		CQ.RequestLoadQuestByID = function() end
		G.HaveQuestRewardData = function() return true end
		G.C_SuperTrack = { SetSuperTrackedQuestID = function() end, GetSuperTrackedQuestID = function() return 0 end }
		G.C_TaskQuest = { GetQuestsOnMap = function() return {} end }
	end
	-- ventana de misión (QUEST_DETAIL / QUEST_COMPLETE)
	E.questFrame = { id = 101, choices = { 2000, 2003 } }
	function M.questFrameLink(kind, i) if kind == "choice" and E.questFrame.choices[i] then return E.link(E.questFrame.choices[i]) end end
	G.GetQuestID = function() return E.questFrame.id end
	G.GetNumQuestChoices = function() return #E.questFrame.choices end
	G.GetNumQuestRewards = function() return 0 end
	G.GetQuestItemLink = function(kind, i) return M.questFrameLink(kind, i) end
	G.GetQuestItemInfo = function() return nil end
	G.GetQuestMoneyToGet = function() return 0 end
	G.GetQuestReward = function(i) E.pickedReward = i end
	G.IsQuestCompletable = function() return true end
	G.CompleteQuest = function() E.calls.complete = (E.calls.complete or 0) + 1 end
	G.AcceptQuest = function() E.calls.accept = (E.calls.accept or 0) + 1 end
	G.UnitOnTaxi = function() return false end
	G.QuestGetAutoAccept = function() return false end
	G.GetNumActiveQuests = function() return 0 end
	G.GetNumAvailableQuests = function() return 0 end
	G.C_GossipInfo = { GetActiveQuests = function() return {} end, GetAvailableQuests = function() return {} end,
		SelectActiveQuest = function() end, SelectAvailableQuest = function() end }

	-------------------------------------------------------------------
	-- Mapa, placas de nombre, tooltips, chat, CVars, addons, opciones
	-------------------------------------------------------------------
	G.C_Map = {
		GetBestMapForUnit = function() return p.mapID end,
		GetPlayerMapPosition = function() return G.CreateVector2D(p.x, p.y) end,
		GetMapInfo = function(id)
			local names = { [1415] = "Reinos del Este", [1455] = "Forjaz", [1437] = "Los Humedales", [1416] = "Montañas de Alterac" }
			return { mapID = id, name = names[id] or "Bosque de Elwynn", mapType = id == 1415 and 2 or 3, parentMapID = 1415 }
		end,
		-- Mundo simulado: oeste = x * -3000, norte = y * -2000 (las mismas cuentas al revés abajo).
		-- El vector del mundo va como en el juego: 1º norte, 2º oeste.
		GetWorldPosFromMapPos = function(_, pos) return 0, G.CreateVector2D(pos.y * -2000, pos.x * -3000) end,
		GetMapPosFromWorldPos = function(cont, pos, uiMapID) return uiMapID, G.CreateVector2D(pos.y / -3000, pos.x / -2000) end,
		GetAreaInfo = function() return "Bosque de Elwynn" end,
		GetMapChildrenInfo = function() return {} end,
	}
	G.C_Minimap = (flavor == "RETAIL") and { GetViewRadius = function() return 200 end } or nil
	local plates = {}
	E.plates = plates
	G.C_NamePlate = {
		GetNamePlateForUnit = function(unit) return plates[unit] end,
		GetNamePlates = function() local out = {} for _, pl in pairs(plates) do out[#out + 1] = pl end return out end,
	}
	function E.addPlate(unit, data)
		units[unit] = data
		local pl = M.createFrame("Frame", nil, G.WorldFrame)
		pl.namePlateUnitToken = unit
		pl.UnitFrame = M.createFrame("Frame", nil, pl)
		plates[unit] = pl
		M.fire("NAME_PLATE_UNIT_ADDED", unit)
	end
	if P.tooltipInfo then
		G.C_TooltipInfo = {
			GetUnit = function(unit)
				local u = units[unit]
				if not u then return nil end
				local lines = { { type = 2, leftText = u.name } }
				for _, l in ipairs(u.tooltip or {}) do lines[#lines + 1] = l end
				return { lines = lines }
			end,
		}
	end
	local postCalls = {}
	function M.tooltipPost(kind, tt)
		for _, fn in ipairs(postCalls[kind] or {}) do
			local ok, err = pcall(fn, tt, { type = kind, lines = {}, id = tt.__link and tonumber(tt.__link:match("item:(%d+)")) })
			if not ok then M.report("TooltipPostCall " .. kind .. ": " .. tostring(err)) end
		end
	end
	if flavor == "RETAIL" or flavor == "MISTS" or flavor == "FOREVER" then
		G.TooltipDataProcessor = { AddTooltipPostCall = function(t, fn)
			local kind = ({ [0] = "Item", [2] = "Unit", [7] = "Object" })[t] or tostring(t)
			postCalls[kind] = postCalls[kind] or {}
			table.insert(postCalls[kind], fn)
		end }
	end
	G.C_CVar = { GetCVar = function(n) return E.cvars[n] end, SetCVar = function(n, v) E.cvars[n] = tostring(v) return true end,
		GetCVarBool = function(n) return E.cvars[n] == "1" end }
	E.cvars = { nameplateShowEnemies = "0", SoftTargetInteract = "1", SoftTargetInteractArc = "0", SoftTargetInteractRange = "10",
		SoftTargetIconInteract = "1", SoftTargetIconGameObject = "0", SoftTargetNameplateInteract = "0", nameplateMaxDistance = "20" }
	G.GetCVar = G.C_CVar.GetCVar
	G.SetCVar = G.C_CVar.SetCVar
	G.C_ChatInfo = { SendAddonMessage = function(prefix, msg, channel) E.sent = E.sent or {} table.insert(E.sent, { prefix, msg, channel }) return true end,
		RegisterAddonMessagePrefix = function() return true end, SendChatMessage = function() end }
	G.SendChatMessage = function() end
	do -- versión real (la de tools/build_toc.py), como haría el TOC
		local fh = io.open("tools/build_toc.py", "r")
		local src = fh and fh:read("*a") or ""
		if fh then fh:close() end
		E.tocVersion = src:match('VERSION%s*=%s*"([^"]+)"')
	end
	E.loadedAddons = { Allegro = true }
	for _, a in ipairs(opts.standalone or {}) do E.loadedAddons[a] = true end
	local function isLoaded(name) return E.loadedAddons[name] == true end
	if P.addons then
		G.C_AddOns = { IsAddOnLoaded = isLoaded, LoadAddOn = function(name) return isLoaded(name) end,
			GetAddOnMetadata = function(name, field) if field == "Version" then return E.tocVersion or "0.0.0" end end,
			DisableAddOn = function(name) E.disabledAddons = E.disabledAddons or {} E.disabledAddons[name] = true end,
			GetAddOnEnableState = function() return 2 end }
	else
		G.IsAddOnLoaded = isLoaded
		G.LoadAddOn = function(name) return isLoaded(name) end
		G.GetAddOnMetadata = function(name, field) if field == "Version" then return E.tocVersion or "0.0.0" end end
		G.DisableAddOn = function() end
		G.InterfaceOptions_AddCategory = function() end
	end
	if P.settings then
		G.Settings = { RegisterCanvasLayoutCategory = function(frame, name) return { ID = name, GetID = function(self) return self.ID end } end,
			RegisterAddOnCategory = function() end, OpenToCategory = function() end }
		G.SettingsPanel = M.createFrame("Frame", "SettingsPanel", G.UIParent)
		G.SettingsPanel:Hide()
	end
	G.C_Spell = (flavor ~= "LEGACY") and {
		GetSpellName = function(id) return ({ [430] = "Bebida", [433] = "Comida" })[id] or ("Hechizo " .. id) end,
		DoesSpellExist = function() return true end, GetSpellTexture = function() return 136000 end,
		GetSpellInfo = function(id)
			-- Con E.knownSpells, buscar por nombre solo encuentra los hechizos que conoces (como el libro de hechizos)
			if E.knownSpells and type(id) == "string" then
				local n = tonumber(id:match("^Hechizo (%d+)$"))
				if not E.knownSpells[n or id] then return nil end
			end
			return { name = "Hechizo " .. id }
		end,
	} or nil
	G.GetSpellInfo = function(id)
		if E.knownSpells and type(id) == "string" then
			local n = tonumber(id:match("^Hechizo (%d+)$"))
			if not E.knownSpells[n or id] then return nil end
		end
		return ({ [430] = "Bebida", [433] = "Comida" })[id] or ("Hechizo " .. tostring(id)), nil, 136000
	end
	G.GetSpellTexture = function() return 136000 end
	G.IsSpellKnown = function() return false end
	G.C_UnitAuras = (flavor == "RETAIL") and {
		GetAuraDataByIndex = function(_, i) local b = p.buffs[i] if b then return { name = b.name, spellId = b.spellId } end end,
	} or nil
	G.C_Timer = { After = function(s, fn) M.after(s, fn) end, NewTicker = function(s, fn, n) return M.ticker(s, fn, n) end,
		NewTimer = function(s, fn) return M.ticker(s, fn, 1) end }
	G.C_Reputation = nil
	G.GetFactionInfoByID = function() return nil end
	G.GetDifficultyInfo = function() return "Normal" end
	G.GetInstanceInfo = function()
		if E.instance then return unpack(E.instance) end
		return "Bosque de Elwynn", "none", 0, "", 5, 0, false, 0
	end
	G.EJ_GetNumTiers = nil
	G.C_PaperDollInfo = nil
	G.ItemLocation = nil
	G.CR_HIT_MELEE = 6
	G.ITEM_MOD_STRENGTH_SHORT = "Fuerza"
	G.ITEM_SET_BONUS = "Conjunto: %s"
	return E
end

return E
