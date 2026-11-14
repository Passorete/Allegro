-- Tempo Suite - Tempo/Engine.lua
-- Tempo Engine ("director de orquesta"): opciones, muestreo de regeneración, estadísticas de la
-- sesión y el bucle que alimenta a MVP (Pull.lua), Combat-Travel Interleaving (Interleave.lua),
-- el predictor de bolsas (Bags.lua) y el HUD.
local _, TS = ...; local ns = TS.Tempo
local API = TS.API

ns.DEFAULTS = {
	hud = { enabled = true, locked = false, scale = 1, alpha = 1, point = { "TOP", "TOP", 0, -210 },
		bars = true, route = true, bags = true, party = true, stats = true, xp = true, hideInCombat = false },
	mvp = { enabled = true, risk = "AUTO", sound = true, chat = false },
	cti = { enabled = true, travel = true, route = true },
	bags = { enabled = true, warnSlots = 4, warnMinutes = 8, sound = true },
	rewards = { enabled = true, tracker = true, pickUpgrade = true, tooltips = true, toast = true },
	party = { share = true },
	xp = { enabled = true },
	vendor = { sellJunk = true, repair = false, durability = true, warnPct = 25 },
}
ns.CHAR_DEFAULTS = {
	model = { n = 0 },   -- coste medio de un combate (vida y maná) y su variación
	regen = {},          -- velocidad de regeneración medida por situación
	rewards = {},        -- recompensas vistas (Retail: varían por clase y nivel)
}

local function Cfg() return ns.db end
ns.Cfg = Cfg

---------------------------------------------------------------------------
-- Estadística: media y varianza con olvido exponencial (EMA)
---------------------------------------------------------------------------
-- m = { n, mean, var }. Las primeras muestras pesan como una media normal; después, alfa fijo.
function ns.Update(m, x, alpha)
	m.n = (m.n or 0) + 1
	local a = math.max(alpha or 0.2, 1 / m.n)
	if not m.mean then
		m.mean, m.var = x, 0
		return m
	end
	local d = x - m.mean
	m.mean = m.mean + a * d
	m.var = (1 - a) * ((m.var or 0) + a * d * d)
	return m
end

function ns.SD(m) return math.sqrt(math.max(0, (m and m.var) or 0)) end

---------------------------------------------------------------------------
-- Comida y bebida: el jugador está "regenerando sentado"
---------------------------------------------------------------------------
local consumeNames
local CONSUME_WORDS = { "drink", "food", "bebida", "comida", "refrigerio", "refreshment", "beber", "comer" }
local function BuildConsumeNames()
	consumeNames = {}
	for _, id in ipairs({ 430, 431, 432, 433, 434, 435, 1133, 1137 }) do
		local name = API.SpellName(id)
		if type(name) == "string" and name ~= "" then consumeNames[name] = true end
	end
end
function ns.IsConsuming()
	if not consumeNames then BuildConsumeNames() end
	return API.ForEachPlayerBuff(function(name)
		if consumeNames[name] then return true end
		local l = string.lower(name)
		for i = 1, #CONSUME_WORDS do
			if string.find(l, CONSUME_WORDS[i], 1, true) then return true end
		end
		return false
	end)
end

---------------------------------------------------------------------------
-- Muestreo de regeneración (fuera de combate)
---------------------------------------------------------------------------
-- regen[situación][recurso] = { n, mean } en %/s; situación: "eat" | "idle" | "move"
local last
local function Situation()
	if ns.IsConsuming() then return "eat" end
	if API.Speed() > 0 then return "move" end
	return "idle"
end
ns.Situation = Situation

local function SampleRegen(now, hp, mp, situation)
	if last and not API.InCombat() then
		local dt = now - last.t
		if dt >= 0.4 and dt <= 3 then
			local regen = ns.char.regen
			local function feed(res, cur, prev)
				if not cur or not prev or prev >= 99.5 or cur >= 99.9 then return end
				local rate = (cur - prev) / dt
				if rate < 0 or rate > 25 then return end -- daño recibido, pociones, curas ajenas...
				if rate == 0 and situation ~= "eat" then return end -- regla de los 5 segundos, etc.
				regen[situation] = regen[situation] or {}
				regen[situation][res] = ns.Update(regen[situation][res] or {}, rate, 0.15)
			end
			if last.situation == situation then
				feed("hp", hp, last.hp)
				feed("mp", mp, last.mp)
			end
		end
	end
	last = { t = now, hp = hp, mp = mp, situation = situation }
end

-- Velocidad de regeneración (%/s) de un recurso en una situación, con respaldos razonables
function ns.RegenRate(res, situation)
	local regen = ns.char and ns.char.regen or {}
	local m = regen[situation] and regen[situation][res]
	if m and m.mean and (m.n or 0) >= 3 then return m.mean end
	-- sin datos aún: lo que haya de otra situación parecida
	if situation == "move" then
		m = regen.idle and regen.idle[res]
		if m and m.mean and (m.n or 0) >= 3 then return m.mean end
	elseif situation == "idle" then
		m = regen.move and regen.move[res]
		if m and m.mean and (m.n or 0) >= 3 then return m.mean end
	elseif situation == "eat" then
		-- comiendo/bebiendo sin muestras: la regeneración normal es una estimación por lo bajo
		return ns.RegenRate(res, "idle")
	end
	if res == "mp" and _G.GetPowerRegen then
		local base = API.Call(_G.GetPowerRegen)
		local _, _, max = API.PowerPct("player")
		if type(base) == "number" and base > 0 and max and max > 0 then return base / max * 100 end
	end
	return nil
end

---------------------------------------------------------------------------
-- Estadísticas de la sesión: combate, viaje, regeneración y tiempo muerto
---------------------------------------------------------------------------
ns.session = { combat = 0, travel = 0, regen = 0, idle = 0, fights = 0, started = nil }

local function Account(dt, state)
	local s = ns.session
	if API.InCombat() then s.combat = s.combat + dt return end
	if _G.UnitIsDeadOrGhost and API.Clean(_G.UnitIsDeadOrGhost("player")) then return end
	if _G.IsResting and _G.IsResting() then return end -- ciudades y posadas: no cuenta
	if state.situation == "move" then
		s.travel = s.travel + dt
	elseif state.ready == false then
		s.regen = s.regen + dt
	else
		s.idle = s.idle + dt
	end
end

function ns.Efficiency()
	local s = ns.session
	local total = s.combat + s.travel + s.regen + s.idle
	if total < 30 then return nil end
	return (s.combat + s.travel) / total * 100, total
end

function ns:ResetSession()
	ns.session = { combat = 0, travel = 0, regen = 0, idle = 0, fights = 0, started = API.Now() }
	if ns.Progress then ns.Progress:ResetXP() end
	TS:Send("TEMPO_UPDATE", ns.state)
end

---------------------------------------------------------------------------
-- Bucle principal: cada medio segundo se calcula el estado y se avisa al HUD
---------------------------------------------------------------------------
ns.state = {}
local TICK = 0.5
local elapsed = 0
local ticker = CreateFrame("Frame")

local function Tick()
	local now = API.Now()
	local hp = API.HealthPct("player")
	local mp = API.UsesMana("player") and API.PowerPct("player") or nil
	local state = ns.state
	state.now, state.hp, state.mp = now, hp, mp
	state.inCombat = API.InCombat()
	state.situation = state.inCombat and "combat" or Situation()
	if not state.inCombat then SampleRegen(now, hp, mp, state.situation) else last = nil end
	if ns.Pull then ns.Pull:Evaluate(state) end
	if ns.Interleave then ns.Interleave:Evaluate(state) end
	Account(TICK, state)
	TS:Send("TEMPO_UPDATE", state)
end
ns.Tick = Tick

function ns:Start()
	ticker:SetScript("OnUpdate", function(_, dt)
		elapsed = elapsed + dt
		if elapsed < TICK then return end
		elapsed = 0
		local ok, err = pcall(Tick)
		if not ok and TS.debug then TS.Print("|cffff3030Tempo|r", err) end
	end)
end
function ns:Stop() ticker:SetScript("OnUpdate", nil) end

---------------------------------------------------------------------------
-- Arranque
---------------------------------------------------------------------------
TS.Events:SetErrorHandler("TEMPO", function(err, event)
	if TS.debug then TS.Print("|cffff3030error|r", "Tempo", event, err) end
end)

TS:Listen("SUITE_LOADED", function()
	local db, char = TS:ModuleDB("tempo")
	TS.ApplyDefaults(db, ns.DEFAULTS)
	TS.ApplyDefaults(char, ns.CHAR_DEFAULTS)
	ns.db, ns.char = db, char
	ns.session.started = API.Now()
end, "CORE") -- las opciones de Tempo existen aunque el motor esté desactivado

-- SUITE_READY llega después del PLAYER_LOGIN de GearAdvisor y Quest Radar
TS:Listen("SUITE_READY", function()
	if not ns.db then return end
	for _, m in ipairs({ ns.Pull, ns.Interleave, ns.Bags, ns.Rewards, ns.Party, ns.Progress, ns.HUD }) do
		if m and m.OnLogin then
			local ok, err = pcall(m.OnLogin, m)
			if not ok then TS.Print("|cffff3030Tempo|r", err) end
		end
	end
	ns:Start()
end, "TEMPO")

TS:Listen("COMBAT_END", function()
	ns.session.fights = ns.session.fights + 1
end, "TEMPO")
