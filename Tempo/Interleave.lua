-- Allegro - Tempo/Interleave.lua
-- Combat-Travel Interleaving (CTI). Mientras la flecha de Quest Radar te guía:
--  1) Viajar mientras regeneras: si llegas al objetivo con lo justo para el siguiente pull
--     regenerando por el camino, no hace falta esperar sentado ("Sal ya"). Si no, te dice cuántos
--     segundos más regenerar antes de salir para llegar listo.
--  2) Enemigos en la ruta: si delante de ti, en la dirección de la flecha, hay enemigos que cuentan
--     para tus misiones (los iconos de Quest Radar), te dice si compensa atacarlos sin desviarte.
local _, TS = ...; local ns = TS.Tempo
local API = TS.API

local Interleave = {}
ns.Interleave = Interleave

local function Cfg() return ns.db.cti end

---------------------------------------------------------------------------
-- Velocidad de viaje (aprendida al moverse: a pie, montado...)
---------------------------------------------------------------------------
local speed = { n = 0 }
local function TravelSpeed(state)
	local cur = API.Speed()
	if cur > 0.5 then ns.Update(speed, cur, 0.1) end
	if state.situation == "move" and cur > 0.5 then return cur end
	return (speed.mean and speed.mean > 0.5) and speed.mean or API.RUN_SPEED
end
-- Velocidad por tierra aprendida (yardas/s), para el planificador de viaje
function Interleave.Speed()
	return (speed.mean and speed.mean > 0.5) and speed.mean or API.RUN_SPEED
end

---------------------------------------------------------------------------
-- Objetivo de la flecha de Quest Radar
---------------------------------------------------------------------------
function Interleave:Target()
	local QR = ns.Bridge.QR()
	local AR = QR and QR.Arrow
	local t = AR and AR.GetTarget and AR:GetTarget()
	-- sin flecha de Quest Radar: el destino de Polestar, si está instalado (opción "polestar")
	if not t and ns.Bridge.PolestarTarget then t = ns.Bridge.PolestarTarget() end
	if not t then return nil end
	local dist, bearing
	if AR and AR.Vector then
		local ok, d, b = pcall(AR.Vector, AR, t.uiMapID, t.x, t.y)
		if ok then dist, bearing = d, b end
	end
	if not dist and ns.Travel then
		-- sin Quest Radar: distancia en línea recta con las coordenadas del mundo
		local mapID, px, py = API.PlayerMapPosition()
		local a, b = mapID and ns.Travel.World(mapID, px, py), ns.Travel.World(t.uiMapID, t.x, t.y)
		if a and b and a.c == b.c then dist = math.sqrt((a.x - b.x) ^ 2 + (a.y - b.y) ^ 2) end
	end
	if not dist then return t, nil end
	return t, dist, bearing
end

-- Ángulo (radianes, -pi..pi) entre hacia dónde miras y la flecha
local function Relative(bearing)
	local facing = API.Clean(API.Call(_G.GetPlayerFacing))
	if not bearing or not facing then return nil end
	return ((bearing - facing + math.pi) % (2 * math.pi)) - math.pi
end

---------------------------------------------------------------------------
-- 1) Regenerar viajando
---------------------------------------------------------------------------
-- Segundos que hay que esperar regenerando antes de salir para llegar con "need" (0 = sal ya).
local function WaitBeforeLeaving(res, cur, need, travel, situation)
	if not cur or not need or cur >= need then return 0 end
	local rMove = ns.RegenRate(res, "move") or 0
	local arrival = cur + rMove * travel
	if arrival >= need then return 0 end
	local rStay = ns.RegenRate(res, situation == "eat" and "eat" or "idle")
	if not rStay or rStay <= 0 then return nil end
	return (need - arrival) / rStay
end

function Interleave:Plan(state, dist)
	local travel = dist / TravelSpeed(state)
	local plan = { travel = travel, dist = dist }
	local req = state.req
	if state.ready == nil or not req then
		plan.kind = "TRAVEL"
		return plan
	end
	if state.ready then
		plan.kind = "READY"
		return plan
	end
	local wHp = WaitBeforeLeaving("hp", state.hp, req.hp, travel, state.situation)
	local wMp = 0
	if state.mp then wMp = WaitBeforeLeaving("mp", state.mp, req.mp, travel, state.situation) end
	if wHp == nil or wMp == nil then
		plan.kind = "UNKNOWN"
		return plan
	end
	plan.wait = math.max(wHp, wMp)
	plan.kind = (plan.wait <= 0.5) and "LEAVE_NOW" or "WAIT"
	-- lo que tendrás al llegar si sales ya
	local rHp, rMp = ns.RegenRate("hp", "move") or 0, ns.RegenRate("mp", "move") or 0
	plan.arriveHp = state.hp and math.min(100, state.hp + rHp * travel)
	plan.arriveMp = state.mp and math.min(100, state.mp + rMp * travel)
	-- se informa del recurso que limita (el que falta para el pull)
	plan.arriveRes = (state.limiting == "mp") and "mp" or "hp"
	plan.arrive = (plan.arriveRes == "mp") and plan.arriveMp or plan.arriveHp
	return plan
end

---------------------------------------------------------------------------
-- 2) Enemigos de misión en la ruta (iconos de Quest Radar en las placas de nombre)
---------------------------------------------------------------------------
local ELITE = { elite = true, rareelite = true, worldboss = true }

local function OnScreenAhead(plate)
	if not (plate and plate.GetCenter) then return false end
	local x = plate:GetCenter()
	local w = _G.UIParent and _G.UIParent:GetWidth() or 0
	if not x or w <= 0 then return false end
	local s = (plate.GetEffectiveScale and plate:GetEffectiveScale() or 1) / ((_G.UIParent:GetEffectiveScale()) or 1)
	local dx = x * s - w / 2
	return math.abs(dx) < w * 0.22
end

function Interleave:RouteMobs(rel)
	local QR = ns.Bridge.QR()
	local plates = QR and QR.Plates and QR.Plates.results
	if not plates or not (_G.C_NamePlate and _G.C_NamePlate.GetNamePlateForUnit) then return nil end
	local facingRoute = rel and math.abs(rel) < 0.6
	local best
	local myLevel = API.UnitLevel("player") or 1
	for unit, result in pairs(plates) do
		local r = result and result[1]
		if r and (r.kind == "kill" or r.kind == "loot") then
			local hostile = API.Clean(API.Call(_G.UnitCanAttack, "player", unit))
			local dead = API.Clean(API.Call(_G.UnitIsDead, unit))
			if hostile and not dead then
				local plate = API.Call(_G.C_NamePlate.GetNamePlateForUnit, unit)
				local ahead = facingRoute and OnScreenAhead(plate)
				local lvl = API.UnitLevel(unit)
				local class = API.Clean(API.Call(_G.UnitClassification, unit))
				local danger = ELITE[class or ""] or (lvl and lvl > 0 and lvl - myLevel >= 3) or (lvl == -1)
				local entry = {
					unit = unit, name = API.Clean(API.Call(_G.UnitName, unit)) or "?",
					count = r.count, kind = r.kind, ahead = ahead, danger = danger and true or false,
				}
				-- prioridad: delante y seguro > delante peligroso > cerca
				local score = (ahead and 2 or 0) + (danger and 0 or 1)
				if not best or score > best.score then entry.score = score; best = entry end
			end
		end
	end
	return best
end

---------------------------------------------------------------------------
-- Evaluación en cada tic
---------------------------------------------------------------------------
local mobTimer = 0
function Interleave:Evaluate(state)
	local cfg = Cfg()
	if not cfg.enabled or state.inCombat then
		state.route, state.mob = nil, nil
		return
	end
	local target, dist, bearing = self:Target()
	if not target then
		state.route = nil
	elseif not dist then
		state.route = { kind = "OTHER_ZONE", title = target.title }
	elseif cfg.travel then
		state.route = self:Plan(state, dist)
		state.route.title = target.title
	else
		state.route = nil
	end
	-- los enemigos en ruta se miran una vez por segundo
	mobTimer = mobTimer + 1
	if cfg.route and mobTimer % 2 == 0 then
		state.mob = self:RouteMobs(target and Relative(bearing) or nil)
	elseif not cfg.route then
		state.mob = nil
	end
end
