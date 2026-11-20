-- GearAdvisor - Core/Init.lua
-- Espacio de nombres, detección de la versión del juego (flavor) y capa de
-- compatibilidad de la API para Retail (Midnight), MoP Classic, Cataclysm,
-- WotLK, TBC y Classic Era.
local ADDON_NAME, TS = ...; local ns = TS.GA

if _G.GearAdvisor == nil then _G.GearAdvisor = ns end -- Tempo Suite: respeta el addon suelto si también está cargado
ns.ADDON_NAME = ADDON_NAME
ns.VERSION = "2.3.0"
ns.DATA_DATE = "2026-11-18" -- fecha de la recopilación de datos (Wowhead, Icy Veins, Method, Archon...)

---------------------------------------------------------------------------
-- Detección de versión del cliente
---------------------------------------------------------------------------
local _, buildNumber, _, toc = GetBuildInfo()
toc = tonumber(toc) or 0
ns.TOC = toc
ns.BUILD = buildNumber

-- WoW Forever (noviembre 2026) usa el cliente "Camelot" 1.60.x (interfaz 16001)
local projectID = _G.WOW_PROJECT_ID
local isForever = (toc >= 16000 and toc < 20000)
	or (_G.WOW_PROJECT_CAMELOT ~= nil and projectID == _G.WOW_PROJECT_CAMELOT)
	or (_G.WOW_PROJECT_FOREVER ~= nil and projectID == _G.WOW_PROJECT_FOREVER)

local flavor
if toc >= 100000 then
	flavor = "RETAIL"
elseif isForever then
	flavor = "FOREVER"
elseif toc >= 50000 then
	flavor = "MISTS" -- 6xxxx-9xxxx (futuros Classic) usan los datos más cercanos
elseif toc >= 40000 then
	flavor = "CATA"
elseif toc >= 30000 then
	flavor = "WRATH"
elseif toc >= 20000 then
	flavor = "TBC"
else
	flavor = "VANILLA"
end
ns.FLAVOR = flavor
ns.FLAVOR_APPROX = (toc >= 60000 and toc < 100000) or false

-- FOREVER se sitúa entre Classic Era y TBC (mundo de 2004 con sistema propio)
ns.FLAVOR_ORDER = { VANILLA = 1, FOREVER = 1.5, TBC = 2, WRATH = 3, CATA = 4, MISTS = 5, RETAIL = 10 }
ns.FLAVOR_NAMES = {
	VANILLA = "Classic Era / Hardcore / Anniversary",
	FOREVER = "World of Warcraft: Forever",
	TBC = "Burning Crusade Classic",
	WRATH = "Wrath of the Lich King Classic",
	CATA = "Cataclysm Classic",
	MISTS = "Mists of Pandaria Classic",
	RETAIL = "Retail (Midnight)",
}
-- Versiones con sistema de estadísticas "clásico" (%, líneas Equipar:)
function ns.IsVanillaLike() return ns.FLAVOR == "VANILLA" or ns.FLAVOR == "FOREVER" end

function ns.AtLeast(f)
	return ns.FLAVOR_ORDER[ns.FLAVOR] >= (ns.FLAVOR_ORDER[f] or 99)
end
function ns.IsRetail() return ns.FLAVOR == "RETAIL" end
function ns.IsClassicStyleTalents() return not ns.AtLeast("MISTS") end

---------------------------------------------------------------------------
-- Utilidades generales
---------------------------------------------------------------------------
ns.COLORS = {
	title = "ffffd100",
	good = "ff20ff20",
	bad = "ffff3030",
	neutral = "ffcccccc",
	warn = "ffffa000",
	info = "ff33ccff",
	white = "ffffffff",
	grey = "ff909090",
	gold = "ffffcc00",
	epic = "ffa335ee",
	rare = "ff0070dd",
}

-- Iconos con texturas del juego (las fuentes de WoW no tienen símbolos Unicode)
ns.ICON_OK = "|TInterface\\RaidFrame\\ReadyCheck-Ready:14:14|t"
ns.ICON_NO = "|TInterface\\RaidFrame\\ReadyCheck-NotReady:14:14|t"
ns.ICON_WAIT = "|TInterface\\RaidFrame\\ReadyCheck-Waiting:14:14|t"

function ns.C(colorKey, text)
	local c = ns.COLORS[colorKey] or colorKey
	return "|c" .. c .. tostring(text) .. "|r"
end

function ns.Print(...)
	local parts = {}
	for i = 1, select("#", ...) do
		parts[#parts + 1] = tostring((select(i, ...)))
	end
	local msg = table.concat(parts, " ")
	local frame = DEFAULT_CHAT_FRAME or ChatFrame1
	if frame and frame.AddMessage then
		frame:AddMessage("|cff33ccffGearAdvisor|r: " .. msg)
	else
		print("GearAdvisor: " .. msg)
	end
end

function ns.Round(x, decimals)
	local m = 10 ^ (decimals or 0)
	return math.floor(x * m + 0.5) / m
end

function ns.Clamp(x, lo, hi)
	if x < lo then return lo end
	if x > hi then return hi end
	return x
end

-- Número con decimales para mostrar (coma decimal en español)
function ns.Fmt(x, decimals)
	local s = string.format("%." .. (decimals or 1) .. "f", x or 0)
	if ns.lang ~= "en" then s = (string.gsub(s, "%.", ",")) end
	return s
end

function ns.CopyTable(t)
	if type(t) ~= "table" then return t end
	local r = {}
	for k, v in pairs(t) do r[k] = ns.CopyTable(v) end
	return r
end

function ns.Wipe(t)
	for k in pairs(t) do t[k] = nil end
	return t
end

-- Divide "a:b::c" conservando los campos vacíos.
function ns.SplitKeepEmpty(s, sep)
	local out = {}
	sep = sep or ":"
	local start = 1
	while true do
		local i = string.find(s, sep, start, true)
		if not i then
			out[#out + 1] = string.sub(s, start)
			break
		end
		out[#out + 1] = string.sub(s, start, i - 1)
		start = i + 1
	end
	return out
end

-- Llama a una función de forma segura y devuelve sus resultados (o nil).
local function passResults(ok, ...)
	if ok then return ... end
	return nil
end
function ns.Safe(fn, ...)
	if type(fn) ~= "function" then return nil end
	return passResults(pcall(fn, ...))
end

-- Valores "secretos" de Midnight (12.0+): no se pueden usar en lógica de addon.
function ns.IsSecret(v)
	if issecretvalue then
		local ok, res = pcall(issecretvalue, v)
		return ok and res
	end
	return false
end

---------------------------------------------------------------------------
-- Capa de compatibilidad de la API
---------------------------------------------------------------------------
local API = {}
ns.API = API

local function first(...)
	for i = 1, select("#", ...) do
		local f = select(i, ...)
		if type(f) == "function" then return f end
	end
	return nil
end

local C_Item = _G.C_Item
local C_Container = _G.C_Container
local C_AddOns = _G.C_AddOns
local C_Spec = _G.C_SpecializationInfo

API.GetItemInfo = first(C_Item and C_Item.GetItemInfo, _G.GetItemInfo)
API.GetItemInfoInstant = first(C_Item and C_Item.GetItemInfoInstant, _G.GetItemInfoInstant)
API.GetItemStats = first(C_Item and C_Item.GetItemStats, _G.GetItemStats)
API.GetDetailedItemLevelInfo = first(C_Item and C_Item.GetDetailedItemLevelInfo, _G.GetDetailedItemLevelInfo)
API.IsEquippableItem = first(C_Item and C_Item.IsEquippableItem, _G.IsEquippableItem)
API.RequestLoadItemDataByID = first(C_Item and C_Item.RequestLoadItemDataByID)
API.GetContainerNumSlots = first(C_Container and C_Container.GetContainerNumSlots, _G.GetContainerNumSlots)
API.GetContainerItemLink = first(C_Container and C_Container.GetContainerItemLink, _G.GetContainerItemLink)
API.LoadAddOn = first(C_AddOns and C_AddOns.LoadAddOn, _G.LoadAddOn)
API.IsAddOnLoaded = first(C_AddOns and C_AddOns.IsAddOnLoaded, _G.IsAddOnLoaded)
API.GetSpecialization = first(C_Spec and C_Spec.GetSpecialization, _G.GetSpecialization)
API.GetSpecializationInfo = first(C_Spec and C_Spec.GetSpecializationInfo, _G.GetSpecializationInfo)
API.GetSpecializationInfoByID = first(_G.GetSpecializationInfoByID, C_Spec and C_Spec.GetSpecializationInfoByID)
API.GetNumSpecializations = first(C_Spec and C_Spec.GetNumSpecializations, _G.GetNumSpecializations)
-- Documentados en todas las versiones (Blizzard_APIDocumentationGenerated, nov 2026)
API.GetNumSpecializationsForClassID = first(C_Spec and C_Spec.GetNumSpecializationsForClassID, _G.GetNumSpecializationsForClassID)
API.GetActiveSpecGroup = first(C_Spec and C_Spec.GetActiveSpecGroup, _G.GetActiveSpecGroup, _G.GetActiveTalentGroup)
API.GetSpecializationInfoForClassID = first(_G.GetSpecializationInfoForClassID)
API.GetItemNumSockets = first(C_Item and C_Item.GetItemNumSockets)
API.GetItemGem = first(C_Item and C_Item.GetItemGem, _G.GetItemGem)
-- Defensa: Forever usa UnitDefenseSkill; los Classic, UnitDefense (código oficial de la hoja de personaje)
API.UnitDefense = first(_G.UnitDefenseSkill, _G.UnitDefense)
API.GetExpertise = first(_G.GetExpertise)
API.RatingBonusForValue = first(_G.GetCombatRatingBonusForCombatRatingValue)
API.GetMinItemLevel = first(_G.C_PaperDollInfo and _G.C_PaperDollInfo.GetMinItemLevel)
API.GetItemQualityByID = first(C_Item and C_Item.GetItemQualityByID)
API.GetItemIconByID = first(C_Item and C_Item.GetItemIconByID, _G.GetItemIcon)
API.EquipItemByName = first(C_Item and C_Item.EquipItemByName, _G.EquipItemByName)

-- Hechizos por ID (C_Spell en todas las versiones actuales; GetSpellInfo como respaldo)
local C_Spell = _G.C_Spell
function API.GetSpellName(id)
	if C_Spell and C_Spell.GetSpellName then
		if C_Spell.DoesSpellExist and not ns.Safe(C_Spell.DoesSpellExist, id) then return nil end
		return (ns.Safe(C_Spell.GetSpellName, id))
	end
	if _G.GetSpellInfo then return (ns.Safe(_G.GetSpellInfo, id)) end
	return nil
end
function API.GetSpellTexture(id)
	if C_Spell and C_Spell.GetSpellTexture then return (ns.Safe(C_Spell.GetSpellTexture, id)) end
	if _G.GetSpellTexture then return (ns.Safe(_G.GetSpellTexture, id)) end
	return nil
end

function API.GetItemInfoTable(item)
	if not API.GetItemInfo or not item then return nil end
	local name, link, quality, ilvl, minLevel, itemType, itemSubType, stack, equipLoc, icon, sellPrice, classID, subclassID, bindType, expansionID, setID =
		API.GetItemInfo(item)
	if not name then return nil end
	return {
		name = name, link = link, quality = quality, baseIlvl = ilvl, minLevel = minLevel,
		itemType = itemType, itemSubType = itemSubType, equipLoc = equipLoc, icon = icon,
		classID = classID, subclassID = subclassID, bindType = bindType,
		expansionID = expansionID, setID = (type(setID) == "number" and setID > 0) and setID or nil,
	}
end

-- Habilidad con el arma de la mano derecha (Classic Era: UnitAttackBothHands;
-- Forever: C_SkillInfo.GetSkillLineInfoByID, como hace su hoja de personaje oficial)
local WEAPON_SUBCLASS_TO_SKILL_ID = {
	[7] = 43, [0] = 44, [2] = 45, [3] = 46, [4] = 54, [8] = 55, [10] = 136, [5] = 160,
	[1] = 172, [15] = 173, [16] = 176, [18] = 226, [19] = 228, [6] = 229, [13] = 162,
}
function API.GetWeaponSkill(slot)
	slot = slot or 16
	if _G.UnitAttackBothHands then
		local mhBase, mhMod, ohBase, ohMod = ns.Safe(_G.UnitAttackBothHands, "player")
		if slot == 17 then mhBase, mhMod = ohBase, ohMod end
		if type(mhBase) == "number" and mhBase > 0 then return mhBase + (tonumber(mhMod) or 0) end
	end
	local C_SkillInfo = _G.C_SkillInfo
	if C_SkillInfo and C_SkillInfo.GetSkillLineInfoByID and _G.GetInventoryItemLink then
		local link = _G.GetInventoryItemLink("player", slot)
		local skillID = 162 -- sin arma
		if link and API.GetItemInfoInstant then
			local _, _, _, _, _, classID, subclassID = API.GetItemInfoInstant(link)
			if classID ~= 2 then return nil end
			skillID = WEAPON_SUBCLASS_TO_SKILL_ID[subclassID]
		end
		if not skillID then return nil end
		local info = ns.Safe(C_SkillInfo.GetSkillLineInfoByID, skillID)
		if type(info) == "table" and type(info.rank) == "number" and info.rank > 0 then
			return info.rank + (tonumber(info.modifier) or 0)
		end
	end
	return nil
end

-- Diario de encuentros: solo se carga en Retail, MoP y Cata (TOC oficial de Blizzard_EncounterJournal)
function ns.HasJournal()
	return ns.FLAVOR == "RETAIL" or ns.FLAVOR == "MISTS" or ns.FLAVOR == "CATA"
end

function API.GetItemInstant(item)
	if not API.GetItemInfoInstant or not item then return nil end
	local itemID, itemType, itemSubType, equipLoc, icon, classID, subclassID = API.GetItemInfoInstant(item)
	if not itemID then return nil end
	return { itemID = itemID, equipLoc = equipLoc, icon = icon, classID = classID, subclassID = subclassID }
end

-- Nivel de objeto. Classic Era y Forever no tienen mejoras ni escalado: el nivel es el de la base de
-- datos del juego (el que muestra Wowhead); la API moderna de nivel "efectivo" puede no coincidir.
function API.GetItemLevel(link)
	local info = API.GetItemInfoTable(link)
	local base = info and info.baseIlvl
	if ns.IsVanillaLike() and base and base > 0 then return base end
	if API.GetDetailedItemLevelInfo then
		local ilvl = ns.Safe(API.GetDetailedItemLevelInfo, link)
		if ilvl and ilvl > 0 then return ilvl end
	end
	return base or 0
end

function API.GetEquippedItemLevel(slot)
	if ns.IsVanillaLike() then
		local l = GetInventoryItemLink("player", slot)
		return l and API.GetItemLevel(l) or 0
	end
	-- Retail: nivel real del objeto equipado (mejoras, escalado...)
	if C_Item and C_Item.GetCurrentItemLevel and ItemLocation and ItemLocation.CreateFromEquipmentSlot then
		local loc = ns.Safe(ItemLocation.CreateFromEquipmentSlot, ItemLocation, slot)
		if loc and ns.Safe(loc.IsValid, loc) then
			local ilvl = ns.Safe(C_Item.GetCurrentItemLevel, loc)
			if ilvl and ilvl > 0 then return ilvl end
		end
	end
	local link = GetInventoryItemLink("player", slot)
	return link and API.GetItemLevel(link) or 0
end

function API.GetMaxLevel()
	local lvl
	if GetMaxLevelForPlayerExpansion then lvl = ns.Safe(GetMaxLevelForPlayerExpansion) end
	if (not lvl or lvl <= 0) and GetMaxPlayerLevel then lvl = ns.Safe(GetMaxPlayerLevel) end
	local defaults = { VANILLA = 60, FOREVER = 60, TBC = 70, WRATH = 80, CATA = 85, MISTS = 90, RETAIL = 90 }
	if not lvl or lvl <= 0 then lvl = defaults[ns.FLAVOR] end
	return lvl
end

function API.After(seconds, fn)
	if C_Timer and C_Timer.After then
		C_Timer.After(seconds, fn)
	else
		-- Respaldo para clientes sin C_Timer
		local f = CreateFrame("Frame")
		local t = 0
		f:SetScript("OnUpdate", function(self, elapsed)
			t = t + elapsed
			if t >= seconds then
				self:SetScript("OnUpdate", nil)
				fn()
			end
		end)
	end
end

function API.InCombat()
	return (InCombatLockdown and InCombatLockdown()) or (UnitAffectingCombat and UnitAffectingCombat("player")) or false
end

-- Constantes de índices de combate (CR_*) con respaldo numérico
ns.CR = {
	DEFENSE = _G.CR_DEFENSE_SKILL or 2,
	DODGE = _G.CR_DODGE or 3,
	PARRY = _G.CR_PARRY or 4,
	BLOCK = _G.CR_BLOCK or 5,
	HIT_MELEE = _G.CR_HIT_MELEE or 6,
	HIT_RANGED = _G.CR_HIT_RANGED or 7,
	HIT_SPELL = _G.CR_HIT_SPELL or 8,
	CRIT_MELEE = _G.CR_CRIT_MELEE or 9,
	CRIT_RANGED = _G.CR_CRIT_RANGED or 10,
	CRIT_SPELL = _G.CR_CRIT_SPELL or 11,
	HASTE_MELEE = _G.CR_HASTE_MELEE or 18,
	HASTE_RANGED = _G.CR_HASTE_RANGED or 19,
	HASTE_SPELL = _G.CR_HASTE_SPELL or 20,
	EXPERTISE = _G.CR_EXPERTISE or 24,
	ARMOR_PEN = _G.CR_ARMOR_PENETRATION or 25,
	MASTERY = _G.CR_MASTERY or 26,
	VERSATILITY = _G.CR_VERSATILITY_DAMAGE_DONE or 29,
}

function API.CombatRating(cr)
	if not GetCombatRating then return 0 end
	local v = ns.Safe(GetCombatRating, cr)
	if ns.IsSecret(v) then return 0 end
	return tonumber(v) or 0
end

function API.CombatRatingBonus(cr)
	if not GetCombatRatingBonus then return 0 end
	local v = ns.Safe(GetCombatRatingBonus, cr)
	if ns.IsSecret(v) then return 0 end
	return tonumber(v) or 0
end

-- Tempo Suite: las tablas de botín (Data/Loot_*.lua) se cargan antes que Core/Loot.lua
-- ("bases de datos primero"). Se guardan aquí hasta que Loot.lua las registre.
ns.pendingLootSets = {}
function ns.RegisterLootSet(name, list)
	ns.pendingLootSets[#ns.pendingLootSets + 1] = { name, list }
end

-- Pequeño sistema de eventos (Tempo Suite: sobre el motor de eventos combinado del núcleo)
ns.eventFrame = TS.Events.frame
function ns:RegisterEvent(event, fn)
	return TS.Events:Register(event, fn, "GA")
end
TS.Events:SetErrorHandler("GA", function(err, event)
	if ns.debug then ns.Print("|cffff3030error|r", event, err) end
end)

-- Mensajería interna entre módulos (invalidaciones de caché, refrescos de UI)
local callbacks = {}
function ns:On(message, fn)
	callbacks[message] = callbacks[message] or {}
	table.insert(callbacks[message], fn)
end
function ns:Fire(message, ...)
	local list = callbacks[message]
	if list then
		for i = 1, #list do
			local ok, err = pcall(list[i], ...)
			if not ok and ns.debug then ns.Print("|cffff3030error|r", message, err) end
		end
	end
	-- Tempo Suite: los demás módulos también se enteran ("GA_CALIBRATED", "GA_WISHLIST_CHANGED"...)
	TS:Send("GA_" .. message, ...)
end
