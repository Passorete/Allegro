-- Allegro - Tempo/Supplies.lua
-- Reabastecer y entrenar:
--  * En el vendedor compra la comida, la bebida y la munición que ya llevas encima hasta tener las
--    que digas (solo lo que ya usas: nunca compra nada nuevo por su cuenta).
--  * En el instructor de tu clase aprende todos los hechizos disponibles que puedas pagar.
--  * Al subir a un nivel par te recuerda que hay hechizos nuevos en el instructor.
-- Mayús al abrir el vendedor o el instructor: no hace nada.
local _, TS = ...; local ns = TS.Tempo
local API = TS.API

local Supplies = {}
ns.Supplies = Supplies

local function num(v) return tonumber(API.Clean(v)) end
local function Cfg() return ns.db.supplies end

-- Clases de objeto (Enum.ItemClass): consumible 0 (comida y bebida: subclase 5), proyectil 6
local CLASS_CONSUMABLE, SUB_FOOD, CLASS_PROJECTILE = 0, 5, 6

---------------------------------------------------------------------------
-- Qué hay que reponer: itemID -> { kind, have, want }
---------------------------------------------------------------------------
local function ItemKind(itemID)
	local _, _, _, _, _, classID, subID = API.Call(API.GetItemInfoInstant, itemID)
	classID, subID = num(classID), num(subID)
	if classID == CLASS_PROJECTILE then return "ammo" end
	if classID == CLASS_CONSUMABLE and subID == SUB_FOOD then return "food" end
	return nil
end

-- Lo que llevas en las bolsas: itemID -> tipo (comida/bebida/munición)
function Supplies:Carried()
	local carried = {}
	for bag = API.BACKPACK, API.NUM_BAGS do
		local slots = num(API.Call(API.GetContainerNumSlots, bag)) or 0
		for slot = 1, slots do
			local info = API.GetContainerItemInfo(bag, slot)
			local id = info and num(info.itemID)
			if id and not carried[id] then carried[id] = ItemKind(id) or false end
		end
	end
	return carried
end

-- Cuántas querrías de un objeto (comida y bebida comparten objetivo: el juego no las distingue)
local function Want(kind)
	local cfg = Cfg()
	if kind == "ammo" then return cfg.ammo end
	if kind == "food" then return cfg.food end
	return 0
end

-- Lista de compra en el vendedor abierto: { index, itemID, name, buy (unidades), cost }
function Supplies:ShoppingList()
	local list = {}
	local n = num(API.Call(_G.GetMerchantNumItems)) or 0
	if n <= 0 then return list end
	local carried = self:Carried()
	local done = {}
	for i = 1, n do
		local link = API.Clean(API.Call(_G.GetMerchantItemLink, i))
		local id = type(link) == "string" and tonumber(link:match("item:(%d+)"))
		local kind = id and carried[id]
		if kind and not done[id] then
			done[id] = true
			local name, _, price, quantity, available = API.Call(_G.GetMerchantItemInfo, i)
			price, quantity, available = num(price) or 0, math.max(1, num(quantity) or 1), num(available) or -1
			local have = num(API.Call(_G.GetItemCount, id)) or 0
			local want = Want(kind) or 0
			local need = want - have
			if need > 0 and price > 0 then
				local lots = math.ceil(need / quantity)
				if available >= 0 then lots = math.min(lots, available) end
				if lots > 0 then
					list[#list + 1] = { index = i, itemID = id, name = API.Clean(name), kind = kind,
						lots = lots, quantity = quantity, units = lots * quantity, cost = lots * price, price = price }
				end
			end
		end
	end
	return list
end

-- Compra la lista con el oro que haya (por tandas). Devuelve unidades y coste.
function Supplies:Restock()
	local list = self:ShoppingList()
	local money = num(API.Call(_G.GetMoney)) or 0
	local reserve = (Cfg().reserve or 0) * 10000
	local units, total = 0, 0
	local buy = Supplies._buy or _G.BuyMerchantItem
	if not buy then return 0, 0 end
	for _, it in ipairs(list) do
		local lots = it.lots
		local afford = math.floor((money - reserve - total) / it.price)
		if afford < lots then lots = math.max(0, afford) end
		if lots > 0 then
			if it.quantity > 1 then
				-- se vende por lotes (flechas, balas): una compra por lote
				for _ = 1, lots do API.Call(buy, it.index, 1) end
			else
				local maxStack = num(API.Call(_G.GetMerchantItemMaxStack, it.index)) or 20
				local left = lots
				while left > 0 do
					local q = math.min(left, math.max(1, maxStack))
					API.Call(buy, it.index, q)
					left = left - q
				end
			end
			units = units + lots * it.quantity
			total = total + lots * it.price
		end
	end
	return units, total
end

local function OnMerchant()
	if not ns.db or not Cfg().restock or (_G.IsShiftKeyDown and _G.IsShiftKeyDown()) then return end
	-- después de vender la basura (deja sitio en las bolsas)
	API.After(0.6, function()
		local units, total = Supplies:Restock()
		if units > 0 then TS.Print(string.format(TS.L.SUPPLIES_BOUGHT, units, TS.Money(total))) end
	end)
end

---------------------------------------------------------------------------
-- Instructor
---------------------------------------------------------------------------
-- Servicios disponibles del instructor de clase: { index, name, cost }
function Supplies:TrainerServices()
	local list = {}
	if API.Clean(API.Call(_G.IsTradeskillTrainer)) then return list end
	local n = num(API.Call(_G.GetNumTrainerServices)) or 0
	for i = 1, n do
		local name, rank, category = API.Call(_G.GetTrainerServiceInfo, i)
		if API.Clean(category) == "available" then
			local cost = num(API.Call(_G.GetTrainerServiceCost, i)) or 0
			name, rank = API.Clean(name), API.Clean(rank)
			local label = type(name) == "string" and name or "?"
			if type(rank) == "string" and rank ~= "" then label = label .. " (" .. rank .. ")" end
			list[#list + 1] = { index = i, name = label, cost = cost }
		end
	end
	return list
end

local training = false
function Supplies:Train()
	if training then return 0, 0 end
	local buy = Supplies._train or _G.BuyTrainerService
	if not buy then return 0, 0 end
	local list = self:TrainerServices()
	local money = num(API.Call(_G.GetMoney)) or 0
	local reserve = (Cfg().reserve or 0) * 10000
	local queue, total = {}, 0
	for _, s in ipairs(list) do
		if money - reserve - total >= s.cost then
			queue[#queue + 1] = s
			total = total + s.cost
		end
	end
	if #queue == 0 then return 0, 0, #list end
	-- de atrás hacia delante: aprender uno no cambia el índice de los anteriores
	training = true
	local i = #queue
	local function step()
		local s = queue[i]
		if not s then training = false return end
		API.Call(buy, s.index)
		i = i - 1
		if queue[i] then API.After(0.25, step) else training = false end
	end
	step()
	return #queue, total, #list
end

local function OnTrainer()
	if not ns.db or not Cfg().train or (_G.IsShiftKeyDown and _G.IsShiftKeyDown()) then return end
	API.After(0.3, function()
		local n, total, avail = Supplies:Train()
		if n > 0 then
			TS.Print(string.format(TS.L.TRAIN_LEARNED, n, TS.Money(total)))
		elseif avail and avail > 0 then
			TS.Print(string.format(TS.L.TRAIN_NO_MONEY, avail))
		end
	end)
end

local function OnLevelUp(_, level)
	level = num(level)
	if not (ns.db and Cfg().levelHint and level) then return end
	-- en los clientes clásicos los instructores enseñan hechizos nuevos en los niveles pares
	if API.IsClassic() and level % 2 == 0 then
		TS.Print(string.format(TS.L.TRAIN_LEVEL_HINT, level))
	end
end

function Supplies:OnLogin()
	TS.Events:Register("MERCHANT_SHOW", OnMerchant, "TEMPO")
	TS.Events:Register("TRAINER_SHOW", OnTrainer, "TEMPO")
	TS.Events:Register("TRAINER_CLOSED", function() training = false end, "TEMPO")
	TS.Events:Register("PLAYER_LEVEL_UP", OnLevelUp, "TEMPO")
end
