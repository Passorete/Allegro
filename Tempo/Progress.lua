-- Tempo Suite - Tempo/Progress.lua
-- Progreso de la sesión y mantenimiento: experiencia por hora y tiempo hasta el siguiente nivel,
-- aviso de durabilidad baja, y en el vendedor vender la basura gris y reparar.
local _, TS = ...; local ns = TS.Tempo
local API = TS.API

local Progress = {}
ns.Progress = Progress

local function num(v) return tonumber(API.Clean(v)) end

---------------------------------------------------------------------------
-- Experiencia
---------------------------------------------------------------------------
local xp = { gained = 0 }
Progress.xp = xp

local function MaxLevel()
	local fn = _G.GetMaxLevelForPlayerExpansion or _G.GetMaxPlayerLevel
	return fn and num(API.Call(fn)) or 60
end

local function ReadXP()
	if not (_G.UnitXP and _G.UnitXPMax) then return nil end
	local cur, max = num(API.Call(_G.UnitXP, "player")), num(API.Call(_G.UnitXPMax, "player"))
	if not cur or not max or max <= 0 then return nil end
	return cur, max
end

function Progress:ResetXP()
	xp.gained, xp.started = 0, API.Now()
	xp.last, xp.lastMax = ReadXP()
end

local function OnXP()
	local cur, max = ReadXP()
	if not cur then return end
	if xp.last then
		if cur >= xp.last and max == xp.lastMax then
			xp.gained = xp.gained + (cur - xp.last)
		else
			-- subida de nivel: lo que faltaba del nivel anterior más lo que llevas del nuevo
			xp.gained = xp.gained + math.max(0, (xp.lastMax or 0) - xp.last) + cur
		end
	end
	xp.last, xp.lastMax = cur, max
end

-- Devuelve nil al nivel máximo o sin datos; si no { perHour, toLevel, seconds, rested, pct, level }
function Progress:XP()
	if not ns.db or not ns.db.xp.enabled then return nil end
	local level = num(API.Call(_G.UnitLevel, "player")) or 0
	if level >= MaxLevel() then return nil end
	if _G.IsXPUserDisabled and API.Call(_G.IsXPUserDisabled) then return nil end
	local cur, max = ReadXP()
	if not cur then return nil end
	local r = { toLevel = max - cur, pct = cur / max * 100, level = level, gained = xp.gained }
	r.rested = _G.GetXPExhaustion and num(API.Call(_G.GetXPExhaustion)) or nil
	local elapsed = API.Now() - (xp.started or API.Now())
	if elapsed >= 60 and xp.gained > 0 then
		r.perHour = xp.gained / elapsed * 3600
		r.seconds = r.toLevel / r.perHour * 3600
	end
	return r
end

function Progress.Short(n)
	n = n or 0
	if n >= 1000000 then return string.format("%.1fM", n / 1000000) end
	if n >= 10000 then return string.format("%.0fk", n / 1000) end
	if n >= 1000 then return string.format("%.1fk", n / 1000) end
	return string.format("%d", n)
end

---------------------------------------------------------------------------
-- Durabilidad
---------------------------------------------------------------------------
local durWarned = false
Progress.durability = nil -- % de la pieza más gastada (nil = sin piezas con durabilidad)

function Progress:ScanDurability()
	local lowest
	if _G.GetInventoryItemDurability then
		for slot = 1, 18 do
			local cur, max = API.Call(_G.GetInventoryItemDurability, slot)
			cur, max = num(cur), num(max)
			if cur and max and max > 0 then
				local pct = cur / max * 100
				if not lowest or pct < lowest then lowest = pct end
			end
		end
	end
	self.durability = lowest
	local cfg = ns.db.vendor
	if lowest and cfg.durability and lowest <= cfg.warnPct then
		if not durWarned then
			durWarned = true
			TS.Print(string.format(TS.L.DUR_WARN_CHAT, math.floor(lowest + 0.5)))
		end
	elseif not lowest or lowest > cfg.warnPct + 5 then
		durWarned = false
	end
	return lowest
end

-- % a mostrar en el panel, o nil si no hace falta avisar
function Progress:DurabilityWarning()
	local cfg = ns.db.vendor
	local d = self.durability
	if cfg.durability and d and d <= cfg.warnPct then return d end
	return nil
end

---------------------------------------------------------------------------
-- Vendedor: vender la basura gris y reparar (Mayús al abrir: no hacer nada)
---------------------------------------------------------------------------
local useItem = (_G.C_Container and _G.C_Container.UseContainerItem) or _G.UseContainerItem
local function Coins(v)
	return (_G.GetCoinTextureString and _G.GetCoinTextureString(v)) or tostring(v)
end

local merchantOpen = false

function Progress:SellJunk()
	if not (ns.Bags and (Progress._use or useItem)) then return 0, 0 end
	local queue = {}
	for _, c in ipairs(ns.Bags:Candidates()) do
		if c.reason == "JUNK" and not c.noValue and c.value > 0 then queue[#queue + 1] = c end
	end
	local total = 0
	for _, c in ipairs(queue) do total = total + c.value end
	-- por tandas, para no saturar al servidor con bolsas llenas de basura
	local i = 0
	local function step()
		if not merchantOpen then return end
		for _ = 1, 10 do
			i = i + 1
			local c = queue[i]
			if not c then return end
			-- el hueco puede haber cambiado desde que se hizo la lista
			local info = API.GetContainerItemInfo(c.bag, c.slot)
			if info and info.hyperlink == c.link and not info.isLocked then API.Call(Progress._use or useItem, c.bag, c.slot) end
		end
		if queue[i + 1] then API.After(0.3, step) end
	end
	step()
	return #queue, total
end

function Progress:Repair()
	if not (_G.CanMerchantRepair and _G.GetRepairAllCost and _G.RepairAllItems) then return nil end
	if not API.Call(_G.CanMerchantRepair) then return nil end
	local cost, can = API.Call(_G.GetRepairAllCost)
	cost = num(cost) or 0
	if not can or cost <= 0 then return nil end
	local money = num(API.Call(_G.GetMoney)) or 0
	if money < cost then return cost, false end
	API.Call(_G.RepairAllItems, false)
	return cost, true
end

local function OnMerchant()
	merchantOpen = true
	if not ns.db or (_G.IsShiftKeyDown and _G.IsShiftKeyDown()) then return end
	local cfg, T = ns.db.vendor, TS.L
	if cfg.sellJunk then
		local n, total = Progress:SellJunk()
		if n > 0 then TS.Print(string.format(T.VENDOR_SOLD, n, Coins(total))) end
	end
	if cfg.repair then
		local cost, done = Progress:Repair()
		if cost and done then
			TS.Print(string.format(T.VENDOR_REPAIRED, Coins(cost)))
		elseif cost then
			TS.Print(string.format(T.VENDOR_NO_MONEY, Coins(cost)))
		end
	end
end

---------------------------------------------------------------------------
-- Eventos
---------------------------------------------------------------------------
function Progress:OnLogin()
	self:ResetXP()
	TS.Events:Register("PLAYER_XP_UPDATE", OnXP, "TEMPO")
	TS.Events:Register("PLAYER_LEVEL_UP", function() API.After(0.5, OnXP) end, "TEMPO")
	TS.Events:Register("MERCHANT_SHOW", OnMerchant, "TEMPO")
	TS.Events:Register("MERCHANT_CLOSED", function() merchantOpen = false end, "TEMPO")
	local function scan() API.After(0.5, function() Progress:ScanDurability() end) end
	TS.Events:Register("UPDATE_INVENTORY_DURABILITY", scan, "TEMPO")
	TS.Events:Register("PLAYER_DEAD", scan, "TEMPO")
	scan()
end
