-- Allegro - Core/TempoAPI.lua
-- Capa de compatibilidad multiversión (especificación §3).
-- Un único código fuente para Retail (Midnight), MoP Classic, Cataclysm Classic, WotLK Classic,
-- TBC Classic/Anniversary, Classic Era / Hardcore y WoW Forever: aquí se esconden las diferencias
-- de la API de Blizzard. Nunca se crean tablas C_* falsas en el entorno global: cada función
-- comprueba lo que existe en el cliente y elige la variante correcta.
local _, TS = ...

local _, buildNumber, _, buildVersion = GetBuildInfo()
buildVersion = tonumber(buildVersion) or 0

TempoAPI = {}
local API = TempoAPI
TS.API = API

API.BUILD = buildNumber
API.INTERFACE = buildVersion

local C_Container, C_QuestLog, C_AddOns, C_Item = _G.C_Container, _G.C_QuestLog, _G.C_AddOns, _G.C_Item

local function first(...)
	for i = 1, select("#", ...) do
		local f = select(i, ...)
		if type(f) == "function" then return f end
	end
	return nil
end
API.First = first

local function pass(ok, ...)
	if ok then return ... end
	return nil
end
-- Llama a fn de forma protegida; devuelve sus resultados o nil (también si fn no existe).
function API.Call(fn, ...)
	if type(fn) ~= "function" then return nil end
	return pass(pcall(fn, ...))
end
local Call = API.Call

---------------------------------------------------------------------------
-- Versión del cliente (misma clasificación que GearAdvisor)
---------------------------------------------------------------------------
local projectID = _G.WOW_PROJECT_ID
local isForever = (buildVersion >= 16000 and buildVersion < 20000)
	or (_G.WOW_PROJECT_CAMELOT ~= nil and projectID == _G.WOW_PROJECT_CAMELOT)
	or (_G.WOW_PROJECT_FOREVER ~= nil and projectID == _G.WOW_PROJECT_FOREVER)

local flavor
if buildVersion >= 100000 then flavor = "RETAIL"
elseif isForever then flavor = "FOREVER"
elseif buildVersion >= 50000 then flavor = "MISTS"
elseif buildVersion >= 40000 then flavor = "CATA"
elseif buildVersion >= 30000 then flavor = "WRATH"
elseif buildVersion >= 20000 then flavor = "TBC"
else flavor = "VANILLA" end
API.FLAVOR = flavor

function API.IsRetail() return flavor == "RETAIL" end
function API.IsClassic() return flavor ~= "RETAIL" end
-- Mundo de 2004 (Classic Era, Hardcore, Season of Discovery, WoW Forever)
function API.IsVanillaWorld() return flavor == "VANILLA" or flavor == "FOREVER" end

function API.IsHardcore()
	local GR = _G.C_GameRules
	if GR and GR.IsHardcoreActive then
		local v = Call(GR.IsHardcoreActive)
		if v ~= nil then return v and true or false end
	end
	return false
end

---------------------------------------------------------------------------
-- Valores "secretos" de Midnight (12.0+): nunca se comparan ni se indexan
---------------------------------------------------------------------------
local issecretvalue = _G.issecretvalue
function API.IsSecret(v)
	if issecretvalue then
		local ok, res = pcall(issecretvalue, v)
		return ok and res and true or false
	end
	return false
end
-- Devuelve v, o nil si es secreto
function API.Clean(v)
	if API.IsSecret(v) then return nil end
	return v
end

---------------------------------------------------------------------------
-- Bolsas (C_Container en clientes modernos; API heredada en los antiguos)
---------------------------------------------------------------------------
API.GetContainerNumSlots = first(C_Container and C_Container.GetContainerNumSlots, _G.GetContainerNumSlots)
API.GetContainerItemLink = first(C_Container and C_Container.GetContainerItemLink, _G.GetContainerItemLink)

local rawFreeSlots = first(C_Container and C_Container.GetContainerNumFreeSlots, _G.GetContainerNumFreeSlots)
-- Huecos libres y familia de la bolsa (0 = bolsa normal)
function API.GetContainerNumFreeSlots(bag)
	if not rawFreeSlots then return 0, 0 end
	local free, family = Call(rawFreeSlots, bag)
	if API.IsSecret(free) then free = nil end
	if API.IsSecret(family) then family = nil end
	return tonumber(free) or 0, tonumber(family) or 0
end

-- Información de un hueco SIEMPRE con la forma de C_Container.GetContainerItemInfo (tabla o nil),
-- también en clientes que solo tienen la función heredada de varios valores.
local modernItemInfo = C_Container and C_Container.GetContainerItemInfo
local legacyItemInfo = _G.GetContainerItemInfo
function API.GetContainerItemInfo(bag, slot)
	if modernItemInfo then
		local info = Call(modernItemInfo, bag, slot)
		if type(info) == "table" then return info end
		return nil
	end
	if legacyItemInfo then
		local icon, count, locked, quality, readable, lootable, link, filtered, noValue, itemID, isBound = Call(legacyItemInfo, bag, slot)
		if not icon and not link then return nil end
		return {
			iconFileID = icon, stackCount = count or 1, isLocked = locked and true or false,
			quality = quality, isReadable = readable and true or false, hasLoot = lootable and true or false,
			hyperlink = link, isFiltered = filtered and true or false, hasNoValue = noValue and true or false,
			itemID = itemID or (link and tonumber(string.match(link, "item:(%d+)"))), isBound = isBound and true or false,
		}
	end
	return nil
end

-- Bolsas que cuentan como inventario (mochila + 4 bolsas; la de componentes de Retail aparte)
API.BACKPACK = _G.BACKPACK_CONTAINER or 0
API.NUM_BAGS = _G.NUM_BAG_SLOTS or 4

---------------------------------------------------------------------------
-- Misiones
---------------------------------------------------------------------------
-- Especificación §3: ¿esta misión ya está hecha?
function API.IsQuestCompleted(questID)
	if not questID then return false end
	if C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted then
		return Call(C_QuestLog.IsQuestFlaggedCompleted, questID) and true or false
	end
	if _G.IsQuestFlaggedCompleted then
		return Call(_G.IsQuestFlaggedCompleted, questID) and true or false
	end
	return false
end

-- Registro de misiones al estilo moderno (C_QuestLog.GetInfo) o clásico (GetQuestLogTitle)
function API.HasModernQuestLog()
	return (C_QuestLog and C_QuestLog.GetInfo) and true or false
end

function API.GetQuestTitle(questID)
	if C_QuestLog and C_QuestLog.GetTitleForQuestID then
		local t = Call(C_QuestLog.GetTitleForQuestID, questID)
		if t then return t end
	end
	if C_QuestLog and C_QuestLog.GetQuestInfo then
		local t = Call(C_QuestLog.GetQuestInfo, questID)
		if type(t) == "string" then return t end
	end
	return nil
end

-- Selección del registro de misiones (guardar y restaurar sin que se note)
local function currentSelection()
	if API.HasModernQuestLog() and C_QuestLog.GetSelectedQuest then
		return "id", Call(C_QuestLog.GetSelectedQuest)
	end
	if _G.GetQuestLogSelection then return "index", Call(_G.GetQuestLogSelection) end
	return nil
end
local function restoreSelection(kind, value)
	if kind == "id" and C_QuestLog and C_QuestLog.SetSelectedQuest then
		Call(C_QuestLog.SetSelectedQuest, value or 0)
	elseif kind == "index" and _G.SelectQuestLogEntry then
		Call(_G.SelectQuestLogEntry, value or 0)
	end
end

-- ¿Se puede tocar la selección del registro ahora? (no con el registro o el mapa abiertos)
function API.QuestLogBusy()
	for _, name in ipairs({ "QuestLogFrame", "QuestLogExFrame", "ClassicQuestLog", "QuestMapFrame", "WorldMapFrame" }) do
		local f = _G[name]
		if f and f.IsVisible and f:IsVisible() then return true end
	end
	return false
end

--[[ Enlaces de las recompensas de objeto de una misión del registro.
  Devuelve { { link =, kind = "choice"|"reward" }, ... }, o nil si aún no hay datos.
  Usa la selección del registro (como el propio panel de detalles del juego) y la deja como estaba. ]]
function API.GetQuestLogRewardLinks(questID, logIndex)
	if not questID then return nil end
	local getLink = _G.GetQuestLogItemLink
	if not getLink then return nil end
	if _G.HaveQuestRewardData and Call(_G.HaveQuestRewardData, questID) == false then
		if C_QuestLog and C_QuestLog.RequestLoadQuestByID then Call(C_QuestLog.RequestLoadQuestByID, questID) end
		return nil
	end
	local kind, prev = currentSelection()
	if API.HasModernQuestLog() and C_QuestLog.SetSelectedQuest then
		Call(C_QuestLog.SetSelectedQuest, questID)
	elseif logIndex and _G.SelectQuestLogEntry and _G.GetQuestLogTitle then
		-- en Classic el índice cambia al aceptar o abandonar: se comprueba que sea esta misión
		if select(8, Call(_G.GetQuestLogTitle, logIndex)) ~= questID then return nil end
		Call(_G.SelectQuestLogEntry, logIndex)
	else
		return nil
	end
	local out, missing = {}, false
	local nChoices = Call(_G.GetNumQuestLogChoices, questID, false) or Call(_G.GetNumQuestLogChoices) or 0
	for i = 1, nChoices do
		local link = Call(getLink, "choice", i)
		if link then out[#out + 1] = { link = link, kind = "choice", index = i } else missing = true end
	end
	local nRewards = Call(_G.GetNumQuestLogRewards, questID) or Call(_G.GetNumQuestLogRewards) or 0
	for i = 1, nRewards do
		local link = Call(getLink, "reward", i)
		if link then out[#out + 1] = { link = link, kind = "reward", index = i } else missing = true end
	end
	restoreSelection(kind, prev)
	if missing then return nil end
	return out
end

-- Experiencia que da al entregarla una misión del registro (nil si el juego aún no la dice).
-- Se lee con la misión seleccionada, que vale en todas las versiones, y se deja la selección como estaba.
function API.GetQuestLogXP(questID, logIndex)
	if not questID or not _G.GetQuestLogRewardXP then return nil end
	if _G.HaveQuestRewardData and Call(_G.HaveQuestRewardData, questID) == false then
		if C_QuestLog and C_QuestLog.RequestLoadQuestByID then Call(C_QuestLog.RequestLoadQuestByID, questID) end
		return nil
	end
	local kind, prev = currentSelection()
	if API.HasModernQuestLog() and C_QuestLog.SetSelectedQuest then
		Call(C_QuestLog.SetSelectedQuest, questID)
	elseif logIndex and _G.SelectQuestLogEntry and _G.GetQuestLogTitle then
		if select(8, Call(_G.GetQuestLogTitle, logIndex)) ~= questID then return nil end
		Call(_G.SelectQuestLogEntry, logIndex)
	else
		return nil
	end
	local xp = tonumber(API.Clean(Call(_G.GetQuestLogRewardXP)))
	restoreSelection(kind, prev)
	return xp and xp > 0 and xp or nil
end

-- Recompensas de la ventana de misión abierta (QUEST_DETAIL / QUEST_COMPLETE): igual en todas las versiones
function API.GetQuestFrameRewardLinks()
	local out = {}
	for i = 1, (Call(_G.GetNumQuestChoices) or 0) do
		local link = Call(_G.GetQuestItemLink, "choice", i)
		out[#out + 1] = { link = link, kind = "choice", index = i }
	end
	for i = 1, (Call(_G.GetNumQuestRewards) or 0) do
		local link = Call(_G.GetQuestItemLink, "reward", i)
		out[#out + 1] = { link = link, kind = "reward", index = i }
	end
	return out
end

function API.GetQuestFrameID()
	return Call(_G.GetQuestID)
end

---------------------------------------------------------------------------
-- Objetos
---------------------------------------------------------------------------
API.GetItemInfo = first(C_Item and C_Item.GetItemInfo, _G.GetItemInfo)
API.GetItemInfoInstant = first(C_Item and C_Item.GetItemInfoInstant, _G.GetItemInfoInstant)

function API.ItemSellPrice(link)
	if not API.GetItemInfo or not link then return nil end
	return (select(11, API.GetItemInfo(link)))
end

---------------------------------------------------------------------------
-- Addons, mensajes de addon y tiempo
---------------------------------------------------------------------------
API.IsAddOnLoaded = first(C_AddOns and C_AddOns.IsAddOnLoaded, _G.IsAddOnLoaded)
API.LoadAddOn = first(C_AddOns and C_AddOns.LoadAddOn, _G.LoadAddOn)
API.GetAddOnMetadata = first(C_AddOns and C_AddOns.GetAddOnMetadata, _G.GetAddOnMetadata)
API.DisableAddOn = first(C_AddOns and C_AddOns.DisableAddOn, _G.DisableAddOn)
API.GetAddOnEnableState = first(C_AddOns and C_AddOns.GetAddOnEnableState, _G.GetAddOnEnableState)

function API.AddOnLoaded(name)
	if not API.IsAddOnLoaded then return false end
	local loaded = Call(API.IsAddOnLoaded, name)
	return loaded and true or false
end

local C_ChatInfo = _G.C_ChatInfo
API.SendAddonMessage = first(C_ChatInfo and C_ChatInfo.SendAddonMessage, _G.SendAddonMessage)
API.RegisterAddonMessagePrefix = first(C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix, _G.RegisterAddonMessagePrefix)

function API.After(seconds, fn)
	if _G.C_Timer and _G.C_Timer.After then
		_G.C_Timer.After(seconds, fn)
		return
	end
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

function API.Now() return GetTime and GetTime() or 0 end

function API.InCombat()
	if _G.InCombatLockdown and _G.InCombatLockdown() then return true end
	if _G.UnitAffectingCombat then
		local v = _G.UnitAffectingCombat("player")
		if API.IsSecret(v) then return true end
		return v and true or false
	end
	return false
end

---------------------------------------------------------------------------
-- Unidades: vida, poder y movimiento (protegido contra valores secretos)
---------------------------------------------------------------------------
API.POWER_MANA = (_G.Enum and _G.Enum.PowerType and _G.Enum.PowerType.Mana) or 0

local function num(v)
	if API.IsSecret(v) then return nil end
	return tonumber(v)
end

-- Vida y maná: el juego puede devolverlos como "valores secretos" (clientes basados en Midnight,
-- también Forever). Se prueban varias fuentes en orden y se usa la primera que se pueda leer:
--   1) UnitHealth/UnitHealthMax   2) UnitHealthPercent (0-100 con la curva del juego, o 0-1)
--   3) la barra de vida del retrato del jugador.
-- API.readSource dice qué fuente funcionó la última vez (para /allegro diag).
API.readSource = {}
local SCALE100 = _G.CurveConstants and _G.CurveConstants.ScaleTo100

local function playerBar(kind)
	local pf = _G.PlayerFrame
	if kind == "hp" then
		local b = _G.PlayerFrame_GetHealthBar and Call(_G.PlayerFrame_GetHealthBar)
		return b or _G.PlayerFrameHealthBar or (pf and pf.healthbar)
	end
	local b = _G.PlayerFrame_GetManaBar and Call(_G.PlayerFrame_GetManaBar)
	return b or _G.PlayerFrameManaBar or (pf and pf.manabar)
end
API.PlayerBar = playerBar

local function clamp100(v)
	if v < 0 then return 0 elseif v > 100 then return 100 end
	return v
end

local function barPct(bar)
	if not (bar and bar.GetValue and bar.GetMinMaxValues) then return nil end
	local v = num(Call(bar.GetValue, bar))
	local lo, hi = Call(bar.GetMinMaxValues, bar)
	lo, hi = num(lo), num(hi)
	if v and lo and hi and hi > lo then return clamp100((v - lo) / (hi - lo) * 100) end
	return nil
end

local function percentFn(fn, ...)
	if type(fn) ~= "function" then return nil end
	if SCALE100 then
		local v = num(Call(fn, ...))
		if v then return v end
	end
	return nil
end

-- Porcentaje de vida (0-100) o nil
function API.HealthPct(unit)
	unit = unit or "player"
	local cur = num(Call(_G.UnitHealth, unit))
	local max = num(Call(_G.UnitHealthMax, unit))
	if cur and max and max > 0 then
		API.readSource.hp = "UnitHealth"
		return cur / max * 100, cur, max
	end
	local fn = _G.UnitHealthPercent
	if type(fn) == "function" then
		local v = SCALE100 and percentFn(fn, unit, false, SCALE100)
		if v then API.readSource.hp = "UnitHealthPercent" return clamp100(v) end
		v = num(Call(fn, unit))
		if v then API.readSource.hp = "UnitHealthPercent(0-1)" return clamp100(v * 100) end
	end
	if unit == "player" then
		local v = barPct(playerBar("hp"))
		if v then API.readSource.hp = "barra del retrato" return v end
	end
	API.readSource.hp = nil
	return nil
end

-- Porcentaje de un tipo de poder (por defecto, maná) o nil si la unidad no lo usa
function API.PowerPct(unit, powerType)
	unit = unit or "player"
	powerType = powerType or API.POWER_MANA
	local max = num(Call(_G.UnitPowerMax, unit, powerType))
	if max and max <= 0 then return nil end
	if not max and unit ~= "player" then return nil end -- (del jugador, con el máximo oculto se prueban las otras fuentes)
	local cur = num(Call(_G.UnitPower, unit, powerType))
	if cur and max and max > 0 then
		API.readSource.mp = "UnitPower"
		return cur / max * 100, cur, max
	end
	local fn = _G.UnitPowerPercent
	if type(fn) == "function" then
		local v = SCALE100 and percentFn(fn, unit, powerType, false, SCALE100)
		if v then API.readSource.mp = "UnitPowerPercent" return clamp100(v) end
		v = num(Call(fn, unit, powerType))
		if v then API.readSource.mp = "UnitPowerPercent(0-1)" return clamp100(v * 100) end
	end
	if unit == "player" and powerType == API.POWER_MANA then
		local v = barPct(playerBar("mp"))
		if v then API.readSource.mp = "barra del retrato" return v end
	end
	API.readSource.mp = nil
	return nil
end

-- Pinta en una StatusBar la vida o el maná aunque el juego los dé como valores secretos
-- (las barras del juego sí aceptan valores secretos). Devuelve true si se pudo.
function API.FillSecretBar(bar, kind)
	if not (bar and bar.SetMinMaxValues and bar.SetValue) then return false end
	local cur, max
	if kind == "hp" then
		cur, max = Call(_G.UnitHealth, "player"), Call(_G.UnitHealthMax, "player")
	else
		cur, max = Call(_G.UnitPower, "player", API.POWER_MANA), Call(_G.UnitPowerMax, "player", API.POWER_MANA)
	end
	if cur == nil or max == nil then return false end
	local ok = pcall(bar.SetMinMaxValues, bar, 0, max)
	ok = ok and pcall(bar.SetValue, bar, cur)
	return ok and true or false
end

-- ¿La unidad usa maná? (druidas en forma, paladines, chamanes... también cuentan)
function API.UsesMana(unit)
	unit = unit or "player"
	local raw = Call(_G.UnitPowerMax, unit, API.POWER_MANA)
	local max = num(raw)
	if max then return max > 0 end
	if raw ~= nil and unit == "player" then
		-- máximo oculto: el tipo de poder principal sí se puede leer
		local ptype = num(Call(_G.UnitPowerType, unit))
		return ptype == API.POWER_MANA or API.PowerPct(unit) ~= nil
	end
	return false
end

-- Velocidad actual en yardas/s (0 parado)
function API.Speed()
	local s = num(Call(_G.GetUnitSpeed, "player"))
	return s or 0
end
API.RUN_SPEED = _G.BASE_MOVEMENT_SPEED or 7

function API.UnitLevel(unit)
	local l = num(Call(_G.UnitLevel, unit))
	return l
end

-- ID de PNJ a partir de la unidad ("Creature-0-...-npcID-...")
function API.NpcID(unit)
	local guid = API.Clean(Call(_G.UnitGUID, unit))
	if type(guid) ~= "string" then return nil end
	local kind, _, _, _, _, id = strsplit("-", guid)
	if kind == "Creature" or kind == "Vehicle" then return tonumber(id) end
	return nil
end

-- Auras de ayuda del jugador: nombre y spellID (C_UnitAuras moderno o UnitBuff clásico)
function API.ForEachPlayerBuff(fn)
	local UA = _G.C_UnitAuras
	if UA and UA.GetAuraDataByIndex then
		for i = 1, 40 do
			local a = Call(UA.GetAuraDataByIndex, "player", i, "HELPFUL")
			if type(a) ~= "table" or API.IsSecret(a) then break end
			local name, spellId = API.Clean(a.name), API.Clean(a.spellId)
			if name and fn(name, spellId) then return true end
		end
		return false
	end
	if _G.UnitBuff then
		for i = 1, 40 do
			local name, _, _, _, _, _, _, _, _, spellId = Call(_G.UnitBuff, "player", i)
			if not name then break end
			if fn(name, spellId) then return true end
		end
	end
	return false
end

-- Nombre de un hechizo por ID (C_Spell en clientes actuales; GetSpellInfo como respaldo)
function API.SpellName(id)
	local C_Spell = _G.C_Spell
	if C_Spell and C_Spell.GetSpellName then return Call(C_Spell.GetSpellName, id) end
	if _G.GetSpellInfo then return (Call(_G.GetSpellInfo, id)) end
	return nil
end

---------------------------------------------------------------------------
-- Mapa: posición del jugador (uiMapID, x, y en 0..1)
---------------------------------------------------------------------------
function API.PlayerMapPosition()
	local C_Map = _G.C_Map
	if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition) then return nil end
	local mapID = Call(C_Map.GetBestMapForUnit, "player")
	if not mapID then return nil end
	local pos = Call(C_Map.GetPlayerMapPosition, mapID, "player")
	if not pos or not pos.GetXY then return nil end
	local x, y = pos:GetXY()
	if not x or (x == 0 and y == 0) then return nil end
	return mapID, x, y
end
