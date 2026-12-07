-- GearAdvisor - Core/Score.lua
-- Puntuación de equipo: cuánto vale cada objeto y el equipo entero, y nivel de objeto medio.
--   objeto = nivel de objeto x peso de la ranura x factor de calidad
--   equipo = suma de sus objetos (cazadores: el arma a distancia pesa como una de dos manos)
-- El color es el de la calidad media del equipo (gris, blanco, verde, azul, morado, naranja).
local _, TS = ...; local ns = TS.GA
local API = ns.API

local Score = {}
ns.Score = Score

-- Peso de cada ranura: lo que suele aportar al personaje comparado con una pieza grande
local SLOT = {
	INVTYPE_HEAD = 1, INVTYPE_CHEST = 1, INVTYPE_ROBE = 1, INVTYPE_LEGS = 1,
	INVTYPE_SHOULDER = 0.8, INVTYPE_HAND = 0.8, INVTYPE_WAIST = 0.8, INVTYPE_FEET = 0.8,
	INVTYPE_WRIST = 0.6, INVTYPE_NECK = 0.6, INVTYPE_CLOAK = 0.6, INVTYPE_FINGER = 0.6, INVTYPE_TRINKET = 0.7,
	INVTYPE_2HWEAPON = 2, INVTYPE_WEAPONMAINHAND = 1.2, INVTYPE_WEAPON = 1.2,
	INVTYPE_WEAPONOFFHAND = 0.8, INVTYPE_SHIELD = 0.8, INVTYPE_HOLDABLE = 0.8,
	INVTYPE_RANGED = 0.4, INVTYPE_RANGEDRIGHT = 0.4, INVTYPE_THROWN = 0.4, INVTYPE_RELIC = 0.4,
}
Score.SLOT = SLOT

-- Factor por calidad: 0 pobre, 1 común, 2 poco común, 3 raro, 4 épico, 5 legendario, 6 artefacto, 7 reliquia
local QUALITY = { [0] = 0.2, [1] = 0.4, [2] = 0.8, [3] = 1, [4] = 1.15, [5] = 1.3, [6] = 1.3, [7] = 1 }

-- Colores de calidad propios por si el juego no da los suyos
local COLORS = {
	[0] = { 0.62, 0.62, 0.62 }, [1] = { 1, 1, 1 }, [2] = { 0.12, 1, 0 }, [3] = { 0, 0.44, 0.87 },
	[4] = { 0.64, 0.21, 0.93 }, [5] = { 1, 0.5, 0 }, [6] = { 0.9, 0.8, 0.5 }, [7] = { 0, 0.8, 1 },
}

function Score.Color(quality)
	quality = math.max(0, math.min(7, math.floor((tonumber(quality) or 1) + 0.5)))
	local q = _G.ITEM_QUALITY_COLORS and _G.ITEM_QUALITY_COLORS[quality]
	if q and q.r then return q.r, q.g, q.b end
	local c = COLORS[quality]
	return c[1], c[2], c[3]
end

function Score.Hex(quality)
	local r, g, b = Score.Color(quality)
	return string.format("ff%02x%02x%02x", r * 255, g * 255, b * 255)
end

-- "1234" con el color de la calidad
function Score.Text(value, quality)
	return "|c" .. Score.Hex(quality) .. tostring(value or 0) .. "|r"
end

-- Puntuación de un objeto: valor, nivel de objeto, equipLoc, calidad (valor 0 si no se equipa)
function Score.Item(link)
	if type(link) ~= "string" or ns.IsSecret(link) then return 0, 0 end
	local _, _, quality, baseIlvl, _, _, _, _, equipLoc = API.GetItemInfo(link)
	local slot = equipLoc and SLOT[equipLoc]
	if not quality or not slot then return 0, 0, equipLoc, quality end
	local ilvl = API.GetItemLevel(link)
	if not ilvl or ilvl <= 0 then ilvl = baseIlvl or 0 end
	local value = math.floor(ilvl * slot * (QUALITY[quality] or 1) + 0.5)
	return value, ilvl, equipLoc, quality
end

--[[ Puntuación del equipo de una unidad ("player" o una unidad inspeccionada).
  Devuelve total, nivel de objeto medio, listo (false si falta información de algún objeto y hay
  que reintentar) y calidad media (para el color). ]]
function Score.Unit(unit)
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
	local mh, oh = link(16), link(17)
	-- dos armas de dos manos (Empuñadura de titán): cada una cuenta algo menos
	local twoTwo = mh and oh and select(9, API.GetItemInfo(mh)) == "INVTYPE_2HWEAPON"
		and select(9, API.GetItemInfo(oh)) == "INVTYPE_2HWEAPON"
	-- cazadores con arma a distancia: es su arma principal
	local hunterRanged = classFile == "HUNTER" and GetInventoryItemLink(unit, 18) ~= nil
	local total, count, levels, qsum, wsum = 0, 0, 0, 0, 0
	for slot = 1, 18 do
		if slot ~= 4 then
			local l = (slot == 16 and mh) or (slot == 17 and oh) or ((slot ~= 16 and slot ~= 17) and link(slot)) or nil
			if l then
				local v, ilvl, equipLoc, quality = Score.Item(l)
				local w = SLOT[equipLoc or ""] or 0
				if twoTwo and (slot == 16 or slot == 17) then v, w = v * 0.6, w * 0.6 end
				if hunterRanged then
					if slot == 18 and w > 0 then v, w = v * 5, w * 5
					elseif slot == 16 or slot == 17 then v, w = v * 0.4, w * 0.4 end
				end
				total = total + v
				count = count + 1
				levels = levels + (ilvl or 0)
				-- igual que la media del equipo: un arma de dos manos sin nada en la otra mano cuenta doble
				if slot == 16 and equipLoc == "INVTYPE_2HWEAPON" and not oh then
					count = count + 1
					levels = levels + (ilvl or 0)
				end
				if quality and w > 0 then qsum, wsum = qsum + quality * w, wsum + w end
			end
		end
	end
	local value = math.floor(total + 0.5)
	return value, count > 0 and (levels / count) or 0, ready, wsum > 0 and (qsum / wsum) or 1
end
