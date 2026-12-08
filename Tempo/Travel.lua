-- Allegro - Tempo/Travel.lua
-- Planificador de viaje. Mientras la flecha de Quest Radar te guía, compara ir andando (o montado)
-- con volar desde los puntos de vuelo que ya conoces y con usar la piedra de hogar, y te dice cuál
-- es más rápido: "Vuela de Villadorada a Ventormenta · ahorras ~3 min".
--  * Los puntos de vuelo se apuntan al abrir el mapa de vuelos (solo los que ya conoces).
--  * La posada se apunta al vincular la piedra de hogar (estás junto al posadero).
--  * La velocidad de vuelo se aprende en cada vuelo; hasta entonces se usa una aproximada.
-- No cuenta barcos ni zepelines: si el objetivo está en otro continente solo propone la piedra de hogar.
local _, TS = ...; local ns = TS.Tempo
local API = TS.API

local Travel = {}
ns.Travel = Travel

local HEARTHSTONE = 6948
local HEARTH_TIME = 22          -- 10 s de lanzamiento y la pantalla de carga
local FLIGHT_SPEED = 30         -- yardas/s en línea recta (aprox.; luego se aprende)
local FLIGHT_DETOUR = 1.2       -- las rutas no van en línea recta
local FLIGHT_OVERHEAD = 15      -- montar, despegar y aterrizar
local MIN_SAVE = 60             -- ahorro mínimo para proponer algo (s)
local MIN_RATIO = 0.8           -- y que tarde como mucho el 80 % de ir andando
local EVAL_EVERY = 2            -- s entre cálculos

local function Cfg() return ns.db.travel end
local function Char()
	local c = ns.char
	if type(c.flights) ~= "table" then c.flights = {} end
	return c
end

local function num(v) return tonumber(API.Clean(v)) end

---------------------------------------------------------------------------
-- Coordenadas del mundo (yardas) de un punto del mapa: continente, x, y
---------------------------------------------------------------------------
function Travel.World(uiMapID, x, y)
	local C_Map = _G.C_Map
	if not (uiMapID and x and y and C_Map and C_Map.GetWorldPosFromMapPos and _G.CreateVector2D) then return nil end
	local ok, cont, pos = pcall(C_Map.GetWorldPosFromMapPos, uiMapID, _G.CreateVector2D(x, y))
	if not ok or not cont or type(pos) ~= "table" or not pos.GetXY then return nil end
	local wx, wy = pos:GetXY()
	cont, wx, wy = num(cont), num(wx), num(wy)
	if not (cont and wx and wy) then return nil end
	return { c = cont, x = wx, y = wy }
end

local function PlayerWorld()
	local mapID, x, y = API.PlayerMapPosition()
	if not mapID then return nil end
	return Travel.World(mapID, x, y)
end

local function Dist(a, b)
	if not (a and b) or a.c ~= b.c then return nil end
	local dx, dy = a.x - b.x, a.y - b.y
	return math.sqrt(dx * dx + dy * dy)
end

---------------------------------------------------------------------------
-- Puntos de vuelo conocidos (por personaje)
---------------------------------------------------------------------------
-- Lee los nodos del mapa de vuelos abierto: { name, world, current }
local function ReadTaxiNodes()
	local nodes = {}
	local mapID = num(API.Call(_G.GetTaxiMapID))
	local TM = _G.C_TaxiMap
	if mapID and TM and TM.GetAllTaxiNodes then
		local list = API.Call(TM.GetAllTaxiNodes, mapID)
		local states = _G.Enum and _G.Enum.FlightPathState or { Current = 0, Reachable = 1, Unreachable = 2 }
		if type(list) == "table" then
			for _, n in ipairs(list) do
				local state = type(n) == "table" and num(n.state)
				local pos = type(n) == "table" and n.position
				if state and state ~= states.Unreachable and type(n.name) == "string" and type(pos) == "table" and pos.GetXY then
					local x, y = pos:GetXY()
					nodes[#nodes + 1] = { name = n.name, world = Travel.World(mapID, num(x), num(y)),
						current = state == states.Current, slot = num(n.slotIndex) }
				end
			end
			return nodes, mapID
		end
	end
	local count = num(API.Call(_G.NumTaxiNodes))
	if not (mapID and count) then return nodes, mapID end
	for i = 1, count do
		local kind = API.Clean(API.Call(_G.TaxiNodeGetType, i))
		local name = API.Clean(API.Call(_G.TaxiNodeName, i))
		if (kind == "REACHABLE" or kind == "CURRENT") and type(name) == "string" then
			local x, y = API.Call(_G.TaxiNodePosition, i)
			nodes[#nodes + 1] = { name = name, world = Travel.World(mapID, num(x), num(y)), current = kind == "CURRENT", slot = i }
		end
	end
	return nodes, mapID
end

function Travel:LearnTaxi()
	local flights = Char().flights
	local nodes = ReadTaxiNodes()
	local n = 0
	for _, node in ipairs(nodes) do
		if node.world then
			flights[node.name] = { c = node.world.c, x = node.world.x, y = node.world.y }
			n = n + 1
		end
	end
	return n
end

local function NearestFlight(point, exclude)
	local best, bestD
	for name, w in pairs(Char().flights) do
		if name ~= exclude and type(w) == "table" then
			local d = Dist(point, w)
			if d and (not bestD or d < bestD) then best, bestD = name, d end
		end
	end
	return best, bestD
end

---------------------------------------------------------------------------
-- Velocidad de vuelo aprendida (vuelos de verdad: distancia en línea recta / tiempo)
---------------------------------------------------------------------------
local flying -- { from = world, t = momento }

local function FlightSpeed()
	local m = Char().flightSpeed
	if type(m) == "table" and m.mean and m.n and m.n >= 1 then return m.mean end
	return FLIGHT_SPEED / FLIGHT_DETOUR
end

function Travel:FlightTime(a, b)
	local d = Dist(a, b)
	if not d then return nil end
	return d / FlightSpeed() + FLIGHT_OVERHEAD
end

local function CheckTaxi()
	local onTaxi = API.Clean(API.Call(_G.UnitOnTaxi, "player"))
	if onTaxi and not flying then
		flying = { from = PlayerWorld(), t = API.Now() }
	elseif not onTaxi and flying then
		local to, secs = PlayerWorld(), API.Now() - flying.t
		local d = Dist(flying.from, to)
		if d and d > 300 and secs > 20 then
			local c = Char()
			c.flightSpeed = ns.Update(type(c.flightSpeed) == "table" and c.flightSpeed or {}, d / secs, 0.3)
		end
		flying = nil
	end
end

---------------------------------------------------------------------------
-- Piedra de hogar
---------------------------------------------------------------------------
local function HearthReady()
	local count = num(API.Call(_G.GetItemCount, HEARTHSTONE)) or 0
	if count <= 0 then return false end
	local getCD = (_G.C_Container and _G.C_Container.GetItemCooldown) or _G.GetItemCooldown
	local start, duration = API.Call(getCD, HEARTHSTONE)
	start, duration = num(start) or 0, num(duration) or 0
	if start > 0 and duration > 1.5 and start + duration - API.Now() > 5 then return false end
	return true
end

-- Posada: la posición se guarda al vincular la piedra; si el nombre ya no coincide, no se sabe dónde
local function HearthPoint()
	local h = Char().hearth
	if type(h) ~= "table" then return nil end
	local bind = API.Clean(API.Call(_G.GetBindLocation))
	if type(bind) == "string" and h.name and bind ~= h.name then return nil end
	return h
end

function Travel:LearnHearth()
	local w = PlayerWorld()
	if not w then return end
	local bind = API.Clean(API.Call(_G.GetBindLocation))
	w.name = type(bind) == "string" and bind or nil
	Char().hearth = w
end

---------------------------------------------------------------------------
-- Plan: la opción más rápida entre andar, volar y la piedra
---------------------------------------------------------------------------
-- Opciones desde "from" (punto del mundo) a "to": tiempo de volar entre los puntos más cercanos
local function FlyLeg(from, to, speed)
	local a, da = NearestFlight(from)
	if not a then return nil end
	local fa = Char().flights[a]
	local b, db = NearestFlight(to)
	if not b or b == a then return nil end
	local fb = Char().flights[b]
	if fa.c ~= fb.c or fb.c ~= to.c then return nil end
	local ft = Travel:FlightTime(fa, fb)
	if not ft then return nil end
	return da / speed + ft + db / speed, a, b
end

-- p y t: puntos del mundo del jugador y del objetivo; speed: yardas/s por tierra
function Travel:Best(p, t, speed, hearthOK)
	if not (p and t and speed and speed > 0) then return nil end
	local walkD = Dist(p, t)
	local walk = walkD and walkD / speed or nil
	local best
	local function consider(opt)
		if opt and opt.time and (not best or opt.time < best.time) then best = opt end
	end
	local ft, a, b = FlyLeg(p, t, speed)
	if ft and p.c == t.c then consider({ kind = "FLY", time = ft, from = a, to = b }) end
	local h = hearthOK and HearthPoint() or nil
	if h and h.c == t.c then
		local dh = Dist(h, t)
		local hd = Dist(p, h)
		-- ya estás junto a la posada: la piedra no sirve
		if dh and not (hd and hd < 200) then
			consider({ kind = "HEARTH", time = HEARTH_TIME + dh / speed, inn = h.name })
			local hf, ha, hb = FlyLeg(h, t, speed)
			if hf then consider({ kind = "HEARTH_FLY", time = HEARTH_TIME + hf, inn = h.name, from = ha, to = hb }) end
		end
	end
	if not best then return nil end
	if walk then
		local save = walk - best.time
		if save < MIN_SAVE or best.time > walk * MIN_RATIO then return nil end
		best.save, best.walk = save, walk
	else
		best.otherContinent = true
	end
	return best
end

local timer = 0
local announced = {} -- título del objetivo -> momento del último aviso en el chat
function Travel:Evaluate(state)
	local cfg = Cfg()
	if not cfg.enabled or state.inCombat or flying then
		state.travel = nil
		return
	end
	timer = timer - 1
	if timer > 0 then return end
	timer = EVAL_EVERY * 2 -- el motor va cada 0,5 s
	local target = ns.Interleave and ns.Interleave:Target()
	-- Polestar ya planifica sus propios viajes: con su destino no se propone nada
	if not target or target.source == "polestar" then
		state.travel = nil
		return
	end
	local inInstance = API.Clean(API.Call(_G.IsInInstance))
	if inInstance then state.travel = nil return end
	local p, t = PlayerWorld(), Travel.World(target.uiMapID, target.x, target.y)
	local speed = ns.Interleave.Speed and ns.Interleave.Speed() or API.RUN_SPEED
	local plan = self:Best(p, t, speed, cfg.hearth and HearthReady())
	if plan then plan.title = target.title end
	state.travel = plan
	local key = plan and (plan.title or "?") .. ":" .. plan.kind
	if plan and cfg.chat and (not announced[key] or API.Now() - announced[key] > 600) then
		announced[key] = API.Now()
		TS.Print(Travel.Text(plan))
	end
end

function Travel.Text(plan)
	local T = TS.L
	local save = plan.save and string.format(T.TRAVEL_SAVE, TS.FormatTime(plan.save)) or T.TRAVEL_OTHER_CONT
	if plan.kind == "FLY" then
		return string.format(T.TRAVEL_FLY, plan.from, plan.to, save)
	elseif plan.kind == "HEARTH" then
		return string.format(T.TRAVEL_HEARTH, plan.inn or T.TRAVEL_INN, save)
	end
	return string.format(T.TRAVEL_HEARTH_FLY, plan.inn or T.TRAVEL_INN, plan.to, save)
end

-- Versión corta para el panel de Metronome (cabe en una línea)
function Travel.Short(plan)
	local T = TS.L
	local save = plan.save and string.format(T.TRAVEL_SHORT_SAVE, TS.FormatTime(plan.save)) or ""
	if plan.kind == "FLY" then return string.format(T.TRAVEL_SHORT_FLY, plan.to, save) end
	if plan.kind == "HEARTH" then return string.format(T.TRAVEL_SHORT_HEARTH, save) end
	return string.format(T.TRAVEL_SHORT_HEARTH_FLY, plan.to, save)
end

---------------------------------------------------------------------------
-- Mapa de vuelos: apunta los nodos y recuerda adónde volar
---------------------------------------------------------------------------
local function OnTaxiOpen()
	Travel:LearnTaxi()
	local plan = ns.state and ns.state.travel
	if Cfg().enabled and plan and plan.to and (plan.kind == "FLY" or plan.kind == "HEARTH_FLY") then
		TS.Print(string.format(TS.L.TRAVEL_TAXI, plan.to))
	end
end

function Travel:OnLogin()
	TS.Events:Register("TAXIMAP_OPENED", OnTaxiOpen, "TEMPO")
	TS.Events:Register("HEARTHSTONE_BOUND", function() API.After(0.5, function() Travel:LearnHearth() end) end, "TEMPO")
	TS.Events:Register("PLAYER_CONTROL_LOST", function() API.After(1, CheckTaxi) end, "TEMPO")
	TS.Events:Register("PLAYER_CONTROL_GAINED", function() API.After(0.5, CheckTaxi) end, "TEMPO")
	TS.Events:Register("PLAYER_ENTERING_WORLD", function() API.After(2, CheckTaxi) end, "TEMPO")
end
