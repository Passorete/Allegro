-- Tempo Suite - Tempo/Bags.lua
-- Bag Saturation Predictor: mide a qué ritmo se llenan tus bolsas mientras juegas (huecos por
-- minuto y por combate) y predice cuándo se llenarán, para que vacíes antes de quedarte sin sitio
-- en mitad de una zona. Propone qué vender o tirar: basura gris y equipo que GearAdvisor dice que
-- no te mejora (nunca objetos de misión ni de tu lista de deseos).
local _, TS = ...; local ns = TS.Tempo
local API = TS.API

local Bags = {}
ns.Bags = Bags

local function Cfg() return ns.db.bags end

Bags.free, Bags.total = 0, 0
-- ritmo con olvido exponencial (ventana de unos 10 minutos de juego fuera de ciudades)
local gained, active = 0, 0     -- huecos ocupados y segundos jugados (con decaimiento)
local perFight = { n = 0 }      -- huecos ocupados por combate (botín)
local lastUsed
local fightUsedAt                -- huecos ocupados al acabar el último combate
local warned = false

---------------------------------------------------------------------------
-- Recuento de huecos (solo bolsas normales: familia 0)
---------------------------------------------------------------------------
function Bags:Count()
	local free, total = 0, 0
	for bag = API.BACKPACK, API.BACKPACK + API.NUM_BAGS do
		local slots = API.Call(API.GetContainerNumSlots, bag) or 0
		if slots > 0 then
			local f, family = API.GetContainerNumFreeSlots(bag)
			if family == 0 then
				free, total = free + f, total + slots
			end
		end
	end
	return free, total
end

function Bags:Update()
	local free, total = self:Count()
	self.free, self.total = free, total
	local used = total - free
	if lastUsed and used > lastUsed then
		-- solo cuentan los huecos que se ocupan; vender o tirar no es "ritmo de llenado"
		if not (_G.IsResting and _G.IsResting()) then gained = gained + (used - lastUsed) end
	end
	lastUsed = used
	self:CheckWarning()
	TS:Send("TEMPO_BAGS", self:Prediction())
end

-- Cada minuto, el pasado pesa un poco menos (ventana deslizante suave)
local decayTimer = 0
function Bags:Tick(dt)
	if not (_G.IsResting and _G.IsResting()) and not API.Call(_G.UnitIsDeadOrGhost, "player") then
		active = active + dt
	end
	decayTimer = decayTimer + dt
	if decayTimer >= 60 then
		decayTimer = 0
		gained, active = gained * 0.9, active * 0.9
	end
end

---------------------------------------------------------------------------
-- Predicción
---------------------------------------------------------------------------
-- Devuelve { free, total, perMinute, minutes, fights }
function Bags:Prediction()
	local p = { free = self.free, total = self.total }
	if active >= 120 and gained > 0.5 then
		p.perMinute = gained / (active / 60)
		p.minutes = self.free / p.perMinute
	end
	if perFight.mean and perFight.mean > 0.05 and (perFight.n or 0) >= 3 then
		p.perFight = perFight.mean
		p.fights = self.free / perFight.mean
	end
	return p
end

function Bags:CheckWarning()
	local cfg = Cfg()
	if not cfg.enabled or self.total == 0 then return end
	local p = self:Prediction()
	local critical = self.free <= cfg.warnSlots or (p.minutes and p.minutes <= cfg.warnMinutes)
	if critical and not warned then
		warned = true
		TS:Send("TEMPO_BAGS_WARNING", p)
		if cfg.sound and _G.PlaySound and _G.SOUNDKIT then
			pcall(_G.PlaySound, _G.SOUNDKIT.IG_BACKPACK_OPEN or _G.SOUNDKIT.IG_QUEST_LIST_OPEN, "Master")
		end
		local L = TS.L
		local when = p.minutes and string.format(L.BAGS_IN_MIN, math.max(1, math.floor(p.minutes + 0.5))) or ""
		TS.Print(string.format(L.BAGS_WARN_CHAT, self.free, when))
	elseif not critical and self.free > cfg.warnSlots + 2 then
		warned = false -- has vaciado: se puede volver a avisar
	end
end

---------------------------------------------------------------------------
-- Qué vender o tirar
---------------------------------------------------------------------------
local function IsWished(GA, itemID)
	return GA and GA.Plan and GA.Plan.IsWished and GA.Plan:IsWished(itemID)
end

-- ¿Este objeto de equipo no le sirve a ninguna de tus especializaciones?
local function UselessGear(GA, link)
	if not GA or not GA.CompareCached or not GA.Verdict then return false end
	local ctx = ns.Bridge.Context(GA)
	if not ctx then return false end
	local ok, res = pcall(GA.CompareCached, link, ctx)
	if not ok or not res or res.status ~= "ok" or res.equipped then return false end
	local v = GA.Verdict(res)
	if v ~= "DOWN" and not res.unusable then return false end
	-- solo lo que tu clase no podrá usar nunca (las placas para el nivel 40 o un arma por aprender, no)
	if res.unusable then return res.unusableKind == "NEVER" end
	for _, key in ipairs(GA.GetClassSpecs and GA:GetClassSpecs() or {}) do
		if key ~= ctx.specKey then
			local c2 = GA:GetContext(key)
			local ok2, r2 = pcall(GA.CompareCached, link, c2)
			local v2 = ok2 and GA.Verdict(r2)
			if v2 == "UP" or v2 == "EMPTY" or v2 == "UNCERTAIN" then return false end
		end
	end
	return true
end

-- Herramientas de profesión y cañas de pescar: se equipan pero no son equipo de combate
local TOOLS = { [2901] = true, [5956] = true, [7005] = true, [6219] = true, [10498] = true, [9149] = true,
	[5060] = true, [6218] = true, [6339] = true, [11130] = true, [11145] = true, [16207] = true,
	[6256] = true, [6365] = true, [6366] = true, [6367] = true, [12225] = true, [19022] = true, [19970] = true }
Bags.TOOLS = TOOLS

-- Lista de candidatos ordenada de menos a más valiosa: { link, count, value, reason }
function Bags:Candidates(limit)
	local GA = ns.Bridge.GA()
	local out = {}
	for bag = API.BACKPACK, API.BACKPACK + API.NUM_BAGS do
		for slot = 1, (API.Call(API.GetContainerNumSlots, bag) or 0) do
			local info = API.GetContainerItemInfo(bag, slot)
			local link = info and info.hyperlink
			if link and not API.IsSecret(link) then
				local itemID = info.itemID or tonumber(string.match(link, "item:(%d+)"))
				local _, _, quality, _, _, _, _, _, equipLoc, _, price, classID = API.Call(API.GetItemInfo, link)
				local count = info.stackCount or 1
				local reason
				if quality == 0 then
					reason = "JUNK"
				elseif equipLoc and equipLoc ~= "" and (quality or 0) <= 3 and classID ~= 12 and not TOOLS[itemID or 0]
					and not IsWished(GA, itemID) and UselessGear(GA, link) then
					reason = "GEAR"
				end
				if reason and not info.isLocked then
					out[#out + 1] = { link = link, count = count, value = (price or 0) * count, reason = reason,
						bag = bag, slot = slot, noValue = info.hasNoValue }
				end
			end
		end
	end
	table.sort(out, function(a, b) return a.value < b.value end)
	if limit and #out > limit then
		for i = #out, limit + 1, -1 do out[i] = nil end
	end
	return out
end

function Bags:JunkValue()
	local total, n = 0, 0
	for _, c in ipairs(self:Candidates()) do
		total, n = total + c.value, n + 1
	end
	return total, n
end

---------------------------------------------------------------------------
-- Eventos
---------------------------------------------------------------------------
function Bags:OnLogin()
	TS:Listen("BAGS_CHANGED", function() Bags:Update() end, "TEMPO")
	TS:Listen("COMBAT_END", function()
		fightUsedAt = (self.total - self.free)
		-- el botín se recoge en los segundos siguientes al combate
		API.After(12, function()
			if not fightUsedAt then return end
			local used = Bags.total - Bags.free
			ns.Update(perFight, math.max(0, used - fightUsedAt), 0.2)
			fightUsedAt = nil
		end)
	end, "TEMPO")
	TS:Listen("COMBAT_START", function() fightUsedAt = nil end, "TEMPO")
	TS:Listen("TEMPO_UPDATE", function() Bags:Tick(0.5) end, "TEMPO")
	API.After(2, function() Bags:Update() end)
end
