-- GearAdvisor - Core/GearScore.lua
-- GearScore clásico (por objeto y total del personaje) y nivel de objeto medio.
-- Fórmula de GearScore (Mirrikat45) tal como la usa TacoTip (MIT, AcidBomb): constantes de
-- ranura y calidad, tramos de color por versión (200 Classic/Forever, 400 TBC, 1000 el resto),
-- armas de dos manos con Empuñadura de titán (x0,5) y cazadores (cuerpo a cuerpo x0,3164,
-- distancia x5,3224). Implementación propia de GearAdvisor.
local _, TS = ...; local ns = TS.GA
local API = ns.API

local GS = {}
ns.GS = GS

local BRACKET = 1000
if ns.FLAVOR == "VANILLA" or ns.FLAVOR == "FOREVER" then BRACKET = 200 elseif ns.FLAVOR == "TBC" then BRACKET = 400 end
GS.BRACKET = BRACKET

local SLOT_MOD = {
	INVTYPE_RELIC = 0.3164, INVTYPE_TRINKET = 0.5625, INVTYPE_2HWEAPON = 2, INVTYPE_WEAPONMAINHAND = 1,
	INVTYPE_WEAPONOFFHAND = 1, INVTYPE_RANGED = 0.3164, INVTYPE_THROWN = 0.3164, INVTYPE_RANGEDRIGHT = 0.3164,
	INVTYPE_SHIELD = 1, INVTYPE_WEAPON = 1, INVTYPE_HOLDABLE = 1, INVTYPE_HEAD = 1, INVTYPE_NECK = 0.5625,
	INVTYPE_SHOULDER = 0.75, INVTYPE_CHEST = 1, INVTYPE_ROBE = 1, INVTYPE_WAIST = 0.75, INVTYPE_LEGS = 1,
	INVTYPE_FEET = 0.75, INVTYPE_WRIST = 0.5625, INVTYPE_HAND = 0.75, INVTYPE_FINGER = 0.5625, INVTYPE_CLOAK = 0.5625,
}

local FORMULA = {
	A = { [4] = { 91.45, 0.65 }, [3] = { 81.375, 0.8125 }, [2] = { 73, 1 } },
	B = { [4] = { 26, 1.2 }, [3] = { 0.75, 1.8 }, [2] = { 8, 2 }, [1] = { 0, 2.25 } },
	C = { [4] = { 0.25, 1.6275 } },
}

-- Colores por tramo: gris, blanco, verde, azul, morado, naranja, rojo
local BANDS = {
	{ 0.5, 0.5, 0.5 }, { 1, 1, 1 }, { 0.12, 0.81, 0.04 }, { 0.12, 0.4, 0.83 },
	{ 0.63, 0.2, 0.83 }, { 1, 0.63, 0 }, { 0.92, 0.1, 0.1 },
}

-- Color de un GearScore total (para un objeto suelto se usa itemScore x 11,25)
function GS.Color(score)
	score = tonumber(score) or 0
	local i = math.ceil(math.min(score, BRACKET * 7) / BRACKET)
	local c = BANDS[math.max(1, math.min(7, i))]
	return c[1], c[2], c[3]
end

function GS.Hex(score, isItem)
	local r, g, b = GS.Color(isItem and (score * 11.25) or score)
	return string.format("ff%02x%02x%02x", r * 255, g * 255, b * 255)
end

-- GearScore de un objeto: score, nivel de objeto, equipLoc (0 si no puntúa)
function GS.ItemScore(link)
	if type(link) ~= "string" or ns.IsSecret(link) then return 0, 0 end
	local _, _, rarity, baseIlvl, _, _, _, _, equipLoc = API.GetItemInfo(link)
	if not rarity or not equipLoc or not SLOT_MOD[equipLoc] then return 0, 0, equipLoc end
	local ilvl = API.GetItemLevel(link)
	if not ilvl or ilvl <= 0 then ilvl = baseIlvl or 0 end
	local qualityScale = 1
	if rarity == 5 then qualityScale, rarity = 1.3, 4
	elseif rarity == 0 or rarity == 1 then qualityScale, rarity = 0.005, 2
	elseif rarity == 7 then rarity = 3 end -- reliquias: como raras
	if rarity > 4 then rarity = 4 end
	local tbl
	if ilvl < 100 and rarity == 4 then tbl = FORMULA.C
	elseif (ilvl < 168 and rarity == 4) or (ilvl < 148 and rarity == 3) or (ilvl < 138 and rarity == 2) or ilvl <= 120 then tbl = FORMULA.B
	else tbl = FORMULA.A end
	local f = tbl[rarity]
	if not f or rarity < 2 then return 0, ilvl, equipLoc end
	local score = math.floor(((ilvl - f[1]) / f[2]) * SLOT_MOD[equipLoc] * 1.8618 * qualityScale)
	if score < 0 then score = 0 end
	return score, ilvl, equipLoc
end

--[[ GearScore total y nivel de objeto medio de una unidad ("player" o una unidad inspeccionada).
  Devuelve gs, ilvlMedio, listo (false si faltan datos de algún objeto y hay que reintentar). ]]
function GS.UnitScore(unit)
	local _, classFile = UnitClass(unit)
	local ready = true
	local function link(slot)
		local l = GetInventoryItemLink(unit, slot)
		if l and not API.GetItemInfo(l) then
			ready = false
			local id = tonumber(string.match(l, "item:(%d+)"))
			if id and ns.QueueItemRequest then ns.QueueItemRequest(id) end
			return nil
		end
		return l
	end
	local hunterMelee = 1
	if classFile == "HUNTER" and GetInventoryItemLink(unit, 18) then hunterMelee = 0.3164 end
	local mh, oh = link(16), link(17)
	local tgMain, tgOff = 1, 1
	if mh and oh then
		if select(9, API.GetItemInfo(mh)) == "INVTYPE_2HWEAPON" then tgMain = 0.5 end
		if select(9, API.GetItemInfo(oh)) == "INVTYPE_2HWEAPON" then tgOff = 0.5 end
	end
	local total, count, levels = 0, 0, 0
	for slot = 1, 18 do
		if slot ~= 4 then
			local l = (slot == 16 and mh) or (slot == 17 and oh) or ((slot ~= 16 and slot ~= 17) and link(slot)) or nil
			if l then
				local s, ilvl = GS.ItemScore(l)
				if classFile == "HUNTER" then
					if slot == 16 or slot == 17 then s = s * hunterMelee elseif slot == 18 then s = s * 5.3224 end
				end
				if slot == 16 then s = s * tgMain elseif slot == 17 then s = s * tgOff end
				total = total + s
				count = count + 1
				levels = levels + (ilvl or 0)
			end
		end
	end
	local gs = math.floor(total)
	if total > 0 and gs < 1 then gs = 1 end
	return gs, count > 0 and (levels / count) or 0, ready
end
