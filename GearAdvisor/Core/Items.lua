-- GearAdvisor - Core/Items.lua
-- Extracción de datos de objetos: estadísticas (API oficial + lectura del
-- tooltip en Classic Era / TBC / Forever), nivel, tipo, ranuras, encantamientos,
-- gemas y si el personaje puede equiparlo.
local _, TS = ...; local ns = TS.GA
local API = ns.API

-- Caché de dos generaciones: al llenarse, la actual pasa a ser la antigua (las más usadas sobreviven)
local cache, oldCache = {}, {}
local cacheCount = 0
local MAX_CACHE = 800

function ns:ClearItemCache()
	ns.Wipe(cache)
	ns.Wipe(oldCache)
	cacheCount = 0
	if ns.InvalidateEquipped then ns:InvalidateEquipped() end
end

---------------------------------------------------------------------------
-- Enlaces
---------------------------------------------------------------------------
function ns.GetItemString(link)
	if type(link) ~= "string" then return nil end
	return string.match(link, "item:([%-%d:]+)")
end

-- Devuelve id, encantamiento y número de gemas engarzadas
function ns.ParseItemLink(link)
	local s = ns.GetItemString(link)
	if not s then return nil end
	local f = ns.SplitKeepEmpty(s, ":")
	local gems = 0
	for i = 3, 6 do
		if (tonumber(f[i]) or 0) > 0 then gems = gems + 1 end
	end
	return { itemID = tonumber(f[1]), enchant = tonumber(f[2]) or 0, gems = gems }
end

-- Enlace sin encantamiento ni gemas (para leer solo las estadísticas del objeto)
function ns.CleanLink(link)
	local s = ns.GetItemString(link)
	if not s then return link end
	local f = ns.SplitKeepEmpty(s, ":")
	for i = 2, 6 do
		if f[i] ~= nil then f[i] = "" end
	end
	return "item:" .. table.concat(f, ":")
end

---------------------------------------------------------------------------
-- Ranuras por tipo de equipo (INVTYPE_*)
---------------------------------------------------------------------------
ns.EQUIPLOC = {
	INVTYPE_HEAD = { 1 }, INVTYPE_NECK = { 2 }, INVTYPE_SHOULDER = { 3 },
	INVTYPE_CHEST = { 5 }, INVTYPE_ROBE = { 5 }, INVTYPE_WAIST = { 6 }, INVTYPE_LEGS = { 7 },
	INVTYPE_FEET = { 8 }, INVTYPE_WRIST = { 9 }, INVTYPE_HAND = { 10 },
	INVTYPE_FINGER = { 11, 12 }, INVTYPE_TRINKET = { 13, 14 }, INVTYPE_CLOAK = { 15 },
	INVTYPE_WEAPON = "WEAPON1H", INVTYPE_2HWEAPON = "WEAPON2H", INVTYPE_WEAPONMAINHAND = "MAINHAND",
	INVTYPE_WEAPONOFFHAND = "OFFHAND", INVTYPE_SHIELD = "OFFHAND", INVTYPE_HOLDABLE = "OFFHAND",
	INVTYPE_RANGED = "RANGED", INVTYPE_RANGEDRIGHT = "RANGED", INVTYPE_THROWN = "RANGED", INVTYPE_RELIC = "RELIC",
}
ns.ARMOR_SLOTS = { [1] = true, [3] = true, [5] = true, [6] = true, [7] = true, [8] = true, [9] = true, [10] = true }

-- ¿Existe la ranura de distancia/reliquia (18)? (eliminada en MoP)
function ns.HasRangedSlot()
	return not ns.AtLeast("MISTS")
end

---------------------------------------------------------------------------
-- Tooltip de escaneo
---------------------------------------------------------------------------
local scanTip
local function getScanTip()
	if not scanTip then
		scanTip = CreateFrame("GameTooltip", "GearAdvisorScanTooltip", nil, "GameTooltipTemplate")
	end
	scanTip:SetOwner(WorldFrame or UIParent, "ANCHOR_NONE")
	return scanTip
end

-- Devuelve las líneas del tooltip de un enlace: { {text, r, g, b, right, rr, rg, rb}, ... }
-- La columna derecha importa: ahí aparece en rojo el tipo de armadura/arma que no puedes usar.
function ns.GetTooltipLines(link)
	local out = {}
	if C_TooltipInfo and C_TooltipInfo.GetHyperlink then
		local data = ns.Safe(C_TooltipInfo.GetHyperlink, link)
		if data and data.lines then
			for _, line in ipairs(data.lines) do
				if TooltipUtil and TooltipUtil.SurfaceArgs and not line.leftText then
					ns.Safe(TooltipUtil.SurfaceArgs, line)
				end
				local c, rc = line.leftColor, line.rightColor
				local text, right = line.leftText, line.rightText
				if ns.IsSecret(text) then text = nil end
				if ns.IsSecret(right) then right = nil end
				if text or right then
					out[#out + 1] = {
						text = text or "", r = c and c.r or 1, g = c and c.g or 1, b = c and c.b or 1,
						right = right, rr = rc and rc.r or 1, rg = rc and rc.g or 1, rb = rc and rc.b or 1,
					}
				end
			end
			if #out > 0 then return out end
		end
	end
	local tip = getScanTip()
	tip:ClearLines()
	if not pcall(tip.SetHyperlink, tip, link) then return out end
	local n = tip:NumLines() or 0
	for i = 1, n do
		local fs = _G["GearAdvisorScanTooltipTextLeft" .. i]
		local fr = _G["GearAdvisorScanTooltipTextRight" .. i]
		local text = fs and fs:GetText()
		local right = fr and fr:IsShown() ~= false and fr:GetText() or nil
		if text or right then
			local r, g, b = 1, 1, 1
			if fs then r, g, b = fs:GetTextColor() end
			local rr, rg, rb = 1, 1, 1
			if fr and right then rr, rg, rb = fr:GetTextColor() end
			out[#out + 1] = { text = text or "", r = r or 1, g = g or 1, b = b or 1, right = right, rr = rr or 1, rg = rg or 1, rb = rb or 1 }
		end
	end
	return out
end

local function red(r, g, b) return r > 0.9 and g < 0.25 and b < 0.25 end
local function isWhite(l) return l.r > 0.95 and l.g > 0.95 and l.b > 0.95 end
local function isGreen(l) return l.g > 0.85 and l.r < 0.3 and l.b < 0.3 end

local function prefixes(globalName, fallbacks)
	local t = {}
	local g = _G[globalName]
	if type(g) == "string" and g ~= "" then t[#t + 1] = g end
	for _, p in ipairs(fallbacks) do t[#t + 1] = p end
	return t
end
local equipPrefixes, effectPrefixes, skipPrefixes
local function initPrefixes()
	if equipPrefixes then return end
	equipPrefixes = prefixes("ITEM_SPELL_TRIGGER_ONEQUIP", { "Equip:", "Equipar:", "Equipado:" })
	-- Efectos que no son estadísticas (no se pueden valorar sin simular)
	effectPrefixes = prefixes("ITEM_SPELL_TRIGGER_ONUSE", { "Use:", "Uso:", "Usar:" })
	for _, p in ipairs(prefixes("ITEM_SPELL_TRIGGER_ONPROC", { "Chance on hit:", "Probabilidad al acertar:", "Probabilidad al golpear:" })) do
		effectPrefixes[#effectPrefixes + 1] = p
	end
	-- Bonificaciones de ranura y de conjunto: no forman parte del objeto en sí
	skipPrefixes = prefixes("ITEM_SOCKET_BONUS", { "Socket Bonus:", "Bonus de ranura:", "Bonificación de ranura:" })
	for i = 1, #skipPrefixes do
		skipPrefixes[i] = string.gsub(skipPrefixes[i], "%%s.*$", "")
	end
end

local function startsWith(text, list)
	for _, p in ipairs(list) do
		if p ~= "" and string.sub(text, 1, #p) == p then return p end
	end
	return nil
end

local minLevelPattern
local function isLevelLine(text)
	if not minLevelPattern then
		minLevelPattern = ns.FormatToPattern(_G.ITEM_MIN_LEVEL or "Requires Level %d") or "^Requires Level (%d+)$"
	end
	if string.match(text, minLevelPattern) then return true end
	local lower = string.lower(text)
	return string.find(lower, "requires level", 1, true) or string.find(lower, "requiere nivel", 1, true)
end

--[[ Analiza las líneas del tooltip.
  mode = nil       -> solo restricciones y efectos
  mode = "equip"   -> + líneas "Equipar:" y estadísticas blancas (Classic Era / Forever / TBC)
  mode = "full"    -> + cualquier línea blanca o verde con formato de estadística (respaldo si
                      GetItemStats no existe o no devuelve nada)
  Devuelve: stats, unusable, reason, hasEffect ]]
function ns.AnalyzeTooltip(link, mode)
	initPrefixes()
	local lines = ns.GetTooltipLines(link)
	local stats = {}
	local unusable, reason, hasEffect
	for i = 2, #lines do
		local l = lines[i]
		local text = l.text or ""
		-- Requisitos en rojo (izquierda: clase, raza, profesión; derecha: tipo de armadura/arma)
		if text ~= "" and red(l.r, l.g, l.b) and not isLevelLine(text) then
			unusable, reason = true, reason or text
		end
		if l.right and l.right ~= "" and red(l.rr, l.rg, l.rb) then
			unusable, reason = true, reason or l.right
		end
		if text ~= "" then
			if startsWith(text, effectPrefixes) then
				hasEffect = true
			elseif mode and not startsWith(text, skipPrefixes) and string.sub(text, 1, 1) ~= "(" then
				local prefix = startsWith(text, equipPrefixes)
				if prefix then
					local stripped = string.gsub(string.sub(text, #prefix + 1), "^%s+", "")
					local parsed = ns.ParseGlobalStatLine(stripped, false, stats) or ns.ParseEquipText(stripped, stats)
					if not parsed then
						hasEffect = true -- "Equipar:" que no es una estadística (proc, aura...)
						if ns.NoteUnparsed then ns.NoteUnparsed("equipar", text, link) end
					end
				elseif isWhite(l) or (mode == "full" and isGreen(l)) then
					if not ns.ParseGlobalStatLine(text, true, stats) and ns.NoteUnparsed and string.find(text, "%d") then
						ns.NoteUnparsed(isGreen(l) and "verde" or "blanca", text, link)
					end
				end
			end
		end
	end
	return stats, unusable, reason, hasEffect
end

---------------------------------------------------------------------------
-- Datos de objeto (con caché)
---------------------------------------------------------------------------
local FOLD_WRATH = { SPELLHIT = "HIT", SPELLCRIT = "CRIT", SPELLHASTE = "HASTE" }

function ns:GetItemData(link)
	if type(link) ~= "string" or ns.IsSecret(link) then return nil end
	local cached = cache[link]
	if cached then return cached end
	cached = oldCache[link]
	if cached then
		cache[link] = cached
		cacheCount = cacheCount + 1
		return cached
	end

	local info = API.GetItemInfoTable(link)
	if not info then
		local inst = API.GetItemInstant(link)
		if inst and API.RequestLoadItemDataByID then ns.Safe(API.RequestLoadItemDataByID, inst.itemID) end
		return nil, "loading"
	end

	local clean = ns.CleanLink(link)
	local parsedLink = ns.ParseItemLink(link) or { enchant = 0, gems = 0 }
	local data = {
		link = link, name = info.name, quality = info.quality, icon = info.icon,
		equipLoc = info.equipLoc, classID = info.classID, subclassID = info.subclassID,
		minLevel = info.minLevel or 0, itemID = parsedLink.itemID,
		enchant = parsedLink.enchant, gems = parsedLink.gems,
	}
	data.ilvl = API.GetItemLevel(link)
	if (data.ilvl or 0) <= 0 then data.ilvl = info.baseIlvl or 0 end

	local raw = API.GetItemStats and ns.Safe(API.GetItemStats, clean)
	if not raw and API.GetItemStats then raw = ns.Safe(API.GetItemStats, link) end
	local stats, sockets = ns.ConvertItemStats(raw)

	-- Classic Era / Forever / TBC: muchos bonos son líneas "Equipar:" del tooltip.
	-- En cualquier versión, si la API no devuelve estadísticas se lee el tooltip completo.
	local equippable = (info.classID == 2 or info.classID == 4) and info.equipLoc and info.equipLoc ~= ""
		and info.equipLoc ~= "INVTYPE_BODY" and info.equipLoc ~= "INVTYPE_TABARD" and info.equipLoc ~= "INVTYPE_NON_EQUIP_IGNORE"
	local mode = (ns.IsVanillaLike() or ns.FLAVOR == "TBC") and "equip" or nil
	if equippable and next(stats) == nil then mode = "full" end
	local parsed, unusable, reason, hasEffect = ns.AnalyzeTooltip(clean, mode)
	if mode then
		for stat, v in pairs(parsed) do
			if (stats[stat] or 0) < v then stats[stat] = v end
		end
		data.statsFromTooltip = (mode == "full")
	end
	data.unusable, data.unusableReason, data.hasEffect = unusable, reason, hasEffect
	data.setID = info.setID

	-- Ranuras y gemas exactas (C_Item.GetItemNumSockets / C_Item.GetItemGem, todas las versiones)
	if API.GetItemNumSockets then
		local n = tonumber(ns.Safe(API.GetItemNumSockets, link))
		if n and n > (sockets or 0) then sockets = n end
	end
	if API.GetItemGem and (sockets or 0) > 0 then
		local filled = 0
		for i = 1, sockets do
			local gemName, gemLink = ns.Safe(API.GetItemGem, link, i)
			if gemName or gemLink then filled = filled + 1 end
		end
		data.gems = math.max(data.gems or 0, filled)
	end

	-- Forever: golpe y crítico fusionados (sirven para hechizos y ataques)
	if ns.FLAVOR == "FOREVER" then
		if stats.SPELLHITPCT then stats.HITPCT = math.max(stats.HITPCT or 0, stats.SPELLHITPCT); stats.SPELLHITPCT = nil end
		if stats.SPELLCRITPCT then stats.CRITPCT = math.max(stats.CRITPCT or 0, stats.SPELLCRITPCT); stats.SPELLCRITPCT = nil end
	end
	-- WotLK+: los índices de hechizo se unificaron con los generales
	if ns.AtLeast("WRATH") then
		for from, to in pairs(FOLD_WRATH) do
			if stats[from] then stats[to] = math.max(stats[to] or 0, stats[from]); stats[from] = nil end
		end
		if stats.SPELLDMG and not stats.SP then stats.SP = stats.SPELLDMG; stats.SPELLDMG = nil end
	end

	data.stats = stats
	data.sockets = sockets or 0
	data.isWeapon = (info.classID == 2)
	data.isArmor = (info.classID == 4)
	data.armorType = (data.isArmor and info.subclassID and info.subclassID >= 1 and info.subclassID <= 4) and info.subclassID or nil
	data.isShield = (data.equipLoc == "INVTYPE_SHIELD")
	data.isRangedWeapon = data.isWeapon and (ns.RANGED_WEAPONS[info.subclassID] or info.subclassID == ns.WEAPON.WAND or info.subclassID == ns.WEAPON.THROWN) or false
	data.isTwoHand = (data.equipLoc == "INVTYPE_2HWEAPON")
		or (not ns.HasRangedSlot() and (data.equipLoc == "INVTYPE_RANGED" or data.equipLoc == "INVTYPE_RANGEDRIGHT") and info.subclassID ~= ns.WEAPON.WAND)
	data.isTrinket = (data.equipLoc == "INVTYPE_TRINKET")
	data.isHeirloom = (info.quality == 7)

	cacheCount = cacheCount + 1
	if cacheCount > MAX_CACHE then
		oldCache, cache = cache, oldCache
		ns.Wipe(cache)
		cacheCount = 0
	end
	cache[link] = data
	return data
end

-- Tipo de ranura del objeto para la versión actual
function ns.GetSlotKind(data)
	if not data or not data.equipLoc then return nil end
	local kind = ns.EQUIPLOC[data.equipLoc]
	if kind == "RANGED" or kind == "RELIC" then
		if ns.HasRangedSlot() then return { 18 } end
		if kind == "RELIC" then return nil end
		if data.subclassID == ns.WEAPON.WAND then return "MAINHAND" end
		return "WEAPON2H"
	end
	return kind
end

function ns.IsEquippable(data)
	return ns.GetSlotKind(data) ~= nil
end

-- Objeto equipado en una ranura (con caché: los tooltips lo consultan continuamente)
local equipCache = {}
function ns:InvalidateEquipped()
	ns.Wipe(equipCache)
end
function ns:GetEquipped(slot)
	local link = GetInventoryItemLink("player", slot)
	if not link then return nil end
	local c = equipCache[slot]
	if c and c.link == link then return c.data, link end
	local data = ns:GetItemData(link)
	if data and slot then
		local real = API.GetEquippedItemLevel(slot)
		if real and real > 0 then data.ilvl = real end
		equipCache[slot] = { link = link, data = data }
	end
	return data, link
end

-- Estadística principal del objeto (para avisos)
function ns.ItemPrimaryStats(data)
	local p = {}
	for stat in pairs(ns.PRIMARY_STATS) do
		if data.stats[stat] and data.stats[stat] > 0 then p[#p + 1] = stat end
	end
	return p
end
