-- Allegro - Tempo/Hunt.lua
-- Caza:
--  * Botón de objetivo: selecciona al enemigo de misión más a mano (los que marca Quest Radar con
--    su icono) y, si quieres, le pone una marca de banda. Se le puede asignar una tecla.
--  * Avisos de raros: cuando aparece cerca un enemigo raro o élite raro, aviso en pantalla y sonido.
local _, TS = ...; local ns = TS.Tempo
local API = TS.API

local Hunt = {}
ns.Hunt = Hunt

local function num(v) return tonumber(API.Clean(v)) end
local function Cfg() return ns.db.hunt end

---------------------------------------------------------------------------
-- Botón de objetivo (seguro: /targetexact con el nombre del enemigo)
---------------------------------------------------------------------------
local btn
local current        -- nombre del enemigo que selecciona el botón
local dirty = false

local function Candidate()
	if not (ns.Interleave and ns.Interleave.RouteMobs) then return nil end
	local mob = ns.Interleave:RouteMobs(nil)
	if mob and type(mob.name) == "string" and mob.name ~= "?" and mob.name ~= "" then return mob end
	return nil
end

local function UpdateHotkey()
	if not btn then return end
	local key = API.Call(_G.GetBindingKey, "CLICK AllegroTargetButton:LeftButton")
	if type(key) == "string" then
		btn.hotkey:SetText((key:gsub("SHIFT%-", "S-"):gsub("CTRL%-", "C-"):gsub("ALT%-", "A-")))
	else
		btn.hotkey:SetText("")
	end
end

local function Create()
	local cfg = Cfg()
	btn = CreateFrame("Button", "AllegroTargetButton", UIParent, "SecureActionButtonTemplate, BackdropTemplate")
	btn:SetSize(cfg.size, cfg.size)
	btn:RegisterForClicks("AnyUp", "AnyDown")
	btn:SetAttribute("type", "macro")
	btn:SetMovable(true)
	btn:SetClampedToScreen(true)
	btn:RegisterForDrag("LeftButton")
	if btn.SetBackdrop then
		btn:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
		btn:SetBackdropColor(0.06, 0.06, 0.08, 0.9)
		btn:SetBackdropBorderColor(0.90, 0.28, 0.30, 0.9)
	end
	btn.icon = btn:CreateTexture(nil, "ARTWORK")
	btn.icon:SetPoint("TOPLEFT", 4, -4)
	btn.icon:SetPoint("BOTTOMRIGHT", -4, 4)
	btn.icon:SetTexture(TS.MEDIA .. "kill")
	btn.hotkey = btn:CreateFontString(nil, "OVERLAY")
	btn.hotkey:SetFont(STANDARD_TEXT_FONT, 11, "OUTLINE")
	btn.hotkey:SetPoint("TOPRIGHT", -3, -3)
	btn.label = btn:CreateFontString(nil, "OVERLAY")
	btn.label:SetFont(STANDARD_TEXT_FONT, 10, "OUTLINE")
	btn.label:SetPoint("TOP", btn, "BOTTOM", 0, -3)
	btn.label:SetWidth(140)
	btn.label:SetWordWrap(false)
	btn.label:SetTextColor(0.95, 0.45, 0.45)
	local hl = btn:CreateTexture(nil, "HIGHLIGHT")
	hl:SetTexture("Interface\\Buttons\\WHITE8X8")
	hl:SetVertexColor(1, 1, 1, 0.12)
	hl:SetAllPoints(btn.icon)
	btn:SetScript("OnDragStart", function(self)
		if IsShiftKeyDown() and not InCombatLockdown() then self:StartMoving() end
	end)
	btn:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		local p, _, rp, x, y = self:GetPoint(1)
		Cfg().point = { p, rp, math.floor((x or 0) + 0.5), math.floor((y or 0) + 0.5) }
	end)
	btn:SetScript("OnEnter", function(self)
		local T = TS.L
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText(T.HUNT_BTN, 1, 0.82, 0)
		if current then GameTooltip:AddLine(current, 1, 1, 1) end
		GameTooltip:AddLine(T.HUNT_BTN_TT, 0.6, 0.62, 0.68, true)
		GameTooltip:Show()
	end)
	btn:SetScript("OnLeave", function() GameTooltip:Hide() end)
	-- después del /targetexact: marca de banda sobre el objetivo, si no tiene ya una
	btn:SetScript("PostClick", function() Hunt:Mark() end)
	local p = Cfg().point
	btn:SetPoint(p[1] or "CENTER", UIParent, p[2] or "CENTER", p[3] or 0, p[4] or -280)
	btn:Hide()
end

function Hunt:Mark()
	local cfg = Cfg()
	if not (cfg.mark and current) then return end
	if not API.Clean(API.Call(_G.UnitExists, "target")) then return end
	if API.Clean(API.Call(_G.UnitName, "target")) ~= current then return end
	if num(API.Call(_G.GetRaidTargetIndex, "target")) then return end
	-- en grupo solo el líder o un ayudante pueden marcar
	local inGroup = API.Clean(API.Call(_G.IsInGroup))
	if inGroup and not (API.Clean(API.Call(_G.UnitIsGroupLeader, "player")) or API.Clean(API.Call(_G.UnitIsGroupAssistant, "player"))) then return end
	API.Call(_G.SetRaidTarget, "target", cfg.icon or 8)
end

function Hunt:Update()
	if not btn then return end
	if InCombatLockdown() then dirty = true return end
	dirty = false
	local cfg = Cfg()
	local mob = cfg.button and Candidate() or nil
	if not mob then
		if btn:IsShown() then btn:Hide() end
		if current then btn:SetAttribute("macrotext", nil) current = nil end
		return
	end
	if mob.name ~= current then
		current = mob.name
		btn:SetAttribute("macrotext", "/targetexact " .. mob.name)
		btn.label:SetText(mob.name)
	end
	btn:SetSize(cfg.size, cfg.size)
	if not btn:IsShown() then btn:Show() UpdateHotkey() end
end
function Hunt:Current() return current end

---------------------------------------------------------------------------
-- Raros cerca
---------------------------------------------------------------------------
local RARE = { rare = true, rareelite = true }
local seen = {}       -- nombre -> momento del último aviso
local RARE_REPEAT = 600

function Hunt:CheckRare(unit)
	local cfg = Cfg()
	if not (cfg.rares and unit) then return false end
	local class = API.Clean(API.Call(_G.UnitClassification, unit))
	if not RARE[class or ""] then return false end
	if API.Clean(API.Call(_G.UnitIsDead, unit)) then return false end
	if API.Clean(API.Call(_G.UnitIsPlayer, unit)) then return false end
	local name = API.Clean(API.Call(_G.UnitName, unit))
	if type(name) ~= "string" or name == "" then return false end
	local now = API.Now()
	if seen[name] and now - seen[name] < RARE_REPEAT then return false end
	seen[name] = now
	local lvl = API.UnitLevel(unit)
	local T = TS.L
	local sub = (lvl and lvl > 0) and string.format(T.RARE_LEVEL, lvl) or T.RARE_SKULL
	if class == "rareelite" then sub = sub .. " · " .. T.RARE_ELITE end
	local QR = ns.Bridge.QR()
	local toasts = QR and QR.Toasts
	if toasts and toasts.Show then
		pcall(toasts.Show, toasts, { kind = "kill", title = string.format(T.RARE_TOAST, name), sub = sub, duration = 6, key = "rare" })
	end
	TS.Print(string.format(T.RARE_CHAT, name, sub))
	if cfg.sound then API.Call(_G.PlaySound, (_G.SOUNDKIT and _G.SOUNDKIT.RAID_WARNING) or 8959, "Master") end
	return true
end

---------------------------------------------------------------------------
-- Eventos
---------------------------------------------------------------------------
function Hunt:OnLogin()
	Create()
	TS.Events:Register("PLAYER_REGEN_ENABLED", function() if dirty then Hunt:Update() end end, "TEMPO")
	TS.Events:Register("UPDATE_BINDINGS", UpdateHotkey, "TEMPO")
	TS.Events:Register("NAME_PLATE_UNIT_ADDED", function(_, unit) Hunt:CheckRare(unit) end, "TEMPO")
	TS.Events:Register("PLAYER_TARGET_CHANGED", function() Hunt:CheckRare("target") end, "TEMPO")
	TS.Events:Register("UPDATE_MOUSEOVER_UNIT", function() Hunt:CheckRare("mouseover") end, "TEMPO")
	-- el enemigo más a mano cambia al moverse: cada segundo, fuera de combate
	local acc = 0
	TS:Listen("TEMPO_UPDATE", function()
		acc = acc + 1
		if acc >= 2 then acc = 0 Hunt:Update() end
	end, "TEMPO")
end

local function Bindings() _G["BINDING_NAME_CLICK AllegroTargetButton:LeftButton"] = TS.T("Allegro: seleccionar al enemigo de misión") end
Bindings()
TS:Listen("SUITE_LOADED", Bindings, "TEMPO")
