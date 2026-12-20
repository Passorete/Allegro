-- DungeonGuide - Locator.lua (Allegro 2.0.0)
-- Tu posición en tiempo real dentro de las mazmorras de WoW Forever.
--
-- Dentro de las instancias el juego no da a los addons ni tus coordenadas ni hacia dónde miras, pero su sistema de
-- navegación sí dice a cuántos metros está el punto que sigues (C_Navigation.GetDistance), y mide esa distancia en
-- línea recta con las coordenadas del mundo también desde dentro. El localizador hace que el juego siga, uno tras
-- otro, unos maestros de vuelo cuya posición se conoce (Data/TaxiNodes.lua), lee la distancia a cada uno y busca el
-- punto cuyas distancias a ellos encajan mejor con las medidas (mínimos cuadrados en 3D). Si no encajan, no se
-- enseña nada: mejor ningún sitio que uno falso.
-- La idea es la del addon Dungeon Maps Navigation (Stiven_RS), que también usan Dungeon Maps (KullThran) y Forever
-- Dungeon Routes (Checkov23); este código está escrito desde cero para Allegro.
--  * Solo dentro de una mazmorra que Allegro conoce, fuera de combate y vivo, con la opción encendida
--    (/dg locator) y mientras algo enseña tu sitio: el mapa de ruta, la flecha, el camino del minimapa o tu grupo
--    con Allegro. Ciérralo todo y lo que seguías vuelve. En combate se queda tu último sitio, más tenue.
--  * Hacia dónde miras: el marcador del juego del último maestro de la ronda sigue en la pantalla (oculto); por lo
--    que se aparta del centro se sabe hacia dónde mira la cámara, también si giras sin moverte.
--  * Lo que seguías (una misión, un punto de ruta...) se guarda y vuelve en cuanto el localizador para. Si eliges
--    seguir otra cosa mientras mide, se respeta y espera hasta que lo cambies.
--  * Con el mapa del mundo abierto no cambia nada (cada cambio cerraría la misión que estás leyendo).
--  * Mientras mide, el marcador de navegación del juego se oculta para que no salte de maestro en maestro.
--  * Andando, una ronda cada cuarto de segundo; quieto, un vistazo cada pocos segundos.
--  * Tu grupo: los que también llevan Allegro se ven en el mapa de ruta (cada uno manda su sitio por el grupo).
--  * Si un parche del juego cierra esta puerta, el localizador se apaga solo, sin errores.
local _, TS = ...; local ns = TS.DG
local Try, Clean, Tr = ns.Try, ns.Clean, TS.T

local Loc = {}
ns.Locator = Loc

local TAXI = (Enum and Enum.SuperTrackingMapPinType and Enum.SuperTrackingMapPinType.TaxiNode) or 2
local KIND = (Enum and Enum.SuperTrackingType) or { Quest = 0, UserWaypoint = 1, Corpse = 2, Scenario = 3, Content = 4,
	PartyMember = 5, MapPin = 6, Vignette = 7 }

-- Ajustes (yardas, grados y segundos)
Loc.ANCHORS = 6          -- maestros de vuelo por ronda
Loc.SPARES = 3           -- de reserva, para los que el juego no quiera seguir
Loc.SPREAD = 40          -- vistos desde la instancia, los de una ronda quedan al menos así de separados
Loc.MIN_FIX = 5          -- distancias para un sitio (con 4, el ruido encaja a veces en otro sitio)
Loc.MAX_MISFIT = 3       -- distancias del mismo momento que no casan más que esto no dan sitio
Loc.MAX_MISFIT_SLOW = 10 -- una a una mientras andas (son de momentos distintos)
Loc.BURST = 0.25         -- entre rondas
Loc.STILL_CHECK = 5      -- quieto: una ronda cada tanto, por si algo te movió
Loc.SETTLE = 0.3         -- quieto tanto tiempo antes de la ronda que vale para el sitio quieto
Loc.STEP_WAIT = 0.1      -- una a una: tras cambiar, antes de leer la distancia
Loc.STEP_TIMEOUT = 0.8   -- una a una: sin distancia en este tiempo, el siguiente
Loc.AGE_MOVING, Loc.AGE_STILL = 1.2, 6 -- una a una: lo que vale una distancia andando y quieto
Loc.SAME = 2             -- una distancia que casi no cambia al cambiar de maestro es la del anterior
Loc.SILENT = 40          -- cambios seguidos sin ninguna distancia: el juego ya no contesta
Loc.BAD = 30             -- rondas seguidas que no casan: en esta instancia no funciona
Loc.FRESH_MOVING = 2     -- lo que vale un sitio mientras andas
Loc.RUN = 14             -- yardas por segundo como mucho (con montura): un sitio de cuatro cae cerca del anterior
Loc.HEIGHTS = { -600, -200, 200, 600 } -- alturas de salida del cálculo, alrededor de los maestros
Loc.QUEST_UPKEEP = 1     -- un cambio de lo que sigues tan poco después de un aviso de misiones lo hizo el juego

local fix            -- { n, w, z, inst, t, misfit, count }
local session        -- { anchors, saved, start, inst, mn, mw }
local paused         -- lo que elegiste seguir mientras medía: espera hasta que lo cambies
local mode = "burst" -- "burst": una ronda entera en un fotograma (el juego contesta al momento) · "step": una a una
local readings = {}  -- una a una: [nodo] = { d, t }
local cur, switchedAt, lastValue = 0, 0, nil
local lastBurst = -100
local refused, missed = {}, {} -- maestros que el juego no sigue · rondas seguidas en que no lo siguió
local silent, failedBursts, bad = 0, 0, 0
local blocked        -- por qué se apagó (para toda la sesión de juego)
local blockedIn = {} -- [instancia] = por qué no funciona allí
local waitUntil, idle, questAt = 0, 0, -100
local moving, stillSince = false, 0
local stale = false  -- te has movido o has luchado desde el último sitio sin poder medir
local markerHidden = false
local last           -- última ronda, para /dg pos: { why, count, misfit, mode }
local anchorCache = {}
local view = { since = 0, facing = nil, at = -100, tries = 0, last = nil, lastAt = -100 } -- hacia dónde miras
local party = {}     -- tu grupo con Allegro: [nombre] = { n, w, inst, t }

local function Now() return GetTime and GetTime() or 0 end

local function Call(fn, ...)
	if type(fn) ~= "function" then return nil end
	local r = { pcall(fn, ...) }
	if not r[1] then return nil end
	return unpack(r, 2, table.maxn(r))
end

---------------------------------------------------------------------------
-- El cálculo: el punto cuyas distancias a los maestros casan mejor con las medidas
---------------------------------------------------------------------------
local function Det3(a, b, c, d, e, f, g, h, i)
	return a * (e * i - f * h) - b * (d * i - f * g) + c * (d * h - e * g)
end

-- Sistema simétrico 3x3 (s11 s12 s13 / s22 s23 / s33) · x = (r1, r2, r3), por la regla de Cramer
local function Cramer(s11, s12, s13, s22, s23, s33, r1, r2, r3)
	local det = Det3(s11, s12, s13, s12, s22, s23, s13, s23, s33)
	if det == 0 or det ~= det then return nil end
	return Det3(r1, s12, s13, r2, s22, s23, r3, s23, s33) / det,
		Det3(s11, r1, s13, s12, r2, s23, s13, r3, s33) / det,
		Det3(s11, s12, r1, s12, s22, r2, s13, s23, r3) / det
end

-- Desajuste medio (raíz del error cuadrático medio) de un punto con las distancias medidas
local function Misfit(list, n, w, z)
	local sq = 0
	for i = 1, #list do
		local p = list[i]
		local e = math.sqrt((n - p.n) ^ 2 + (w - p.w) ^ 2 + (z - p.z) ^ 2) - p.d
		sq = sq + e * e
	end
	return math.sqrt(sq / #list)
end

-- Gauss-Newton con un poco de amortiguación (el plano de los maestros deja la altura mal fijada)
local function Fit(list, n, w, z)
	for _ = 1, 40 do
		local s11, s12, s13, s22, s23, s33 = 1e-4, 0, 0, 1e-4, 0, 1e-4
		local r1, r2, r3 = 0, 0, 0
		for i = 1, #list do
			local p = list[i]
			local a, b, c = n - p.n, w - p.w, z - p.z
			local range = math.sqrt(a * a + b * b + c * c)
			if range < 1e-3 then return nil end
			a, b, c = a / range, b / range, c / range
			local e = range - p.d
			s11, s12, s13 = s11 + a * a, s12 + a * b, s13 + a * c
			s22, s23, s33 = s22 + b * b, s23 + b * c, s33 + c * c
			r1, r2, r3 = r1 + a * e, r2 + b * e, r3 + c * e
		end
		local dn, dw, dz = Cramer(s11, s12, s13, s22, s23, s33, r1, r2, r3)
		if not dn then return nil end
		n, w, z = n - dn, w - dw, z - dz
		if n ~= n or w ~= w or z ~= z then return nil end
		if dn * dn + dw * dw + dz * dz < 1e-6 then break end
	end
	return n, w, z, Misfit(list, n, w, z)
end

-- Punto de partida a la altura z0: restando a cada ecuación de distancia la media de todas, quedan rectas en
-- (norte, oeste), que se resuelven por mínimos cuadrados (2x2)
local function Start(list, z0)
	local k = #list
	local an, aw, aq = 0, 0, 0
	local q = {}
	for i = 1, k do
		local p = list[i]
		q[i] = p.n * p.n + p.w * p.w + (z0 - p.z) ^ 2 - p.d * p.d
		an, aw, aq = an + p.n, aw + p.w, aq + q[i]
	end
	an, aw, aq = an / k, aw / k, aq / k
	local snn, snw, sww, bn, bw = 0, 0, 0, 0, 0
	for i = 1, k do
		local p = list[i]
		local x, y, rhs = p.n - an, p.w - aw, (q[i] - aq) / 2
		snn, snw, sww = snn + x * x, snw + x * y, sww + y * y
		bn, bw = bn + x * rhs, bw + y * rhs
	end
	local det = snn * sww - snw * snw
	if det == 0 or det ~= det then return an, aw end
	return (bn * sww - snw * bw) / det, (snn * bw - snw * bn) / det
end

-- list: { { n, w, z, d }, ... } -> norte, oeste, altura, desajuste medio · nil si hay menos de cuatro
function Loc.Solve(list)
	if #list < 4 then return nil end
	local zm = 0
	for i = 1, #list do zm = zm + list[i].z end
	zm = zm / #list
	local bn, bw, bz, bm
	for _, h in ipairs(Loc.HEIGHTS) do
		local z0 = zm + h
		local sn, sw = Start(list, z0)
		local n, w, z, m = Fit(list, sn, sw, z0)
		if n and (not bm or m < bm) then bn, bw, bz, bm = n, w, z, m end
	end
	if not bn then return nil end
	return bn, bw, bz, bm
end

---------------------------------------------------------------------------
-- El juego: qué sigues, su marcador de navegación y las distancias
---------------------------------------------------------------------------
function Loc:Supported()
	return C_SuperTrack ~= nil and C_Navigation ~= nil and type(C_SuperTrack.SetSuperTrackedMapPin) == "function"
		and type(C_SuperTrack.GetSuperTrackedMapPin) == "function" and type(C_Navigation.GetDistance) == "function"
		and ns.TaxiNodes ~= nil
end

local function Distance()
	local d = Clean(Call(C_Navigation.GetDistance))
	if type(d) == "number" and d > 0 and d < 1e6 then return d end
end

local function TrackedTaxi()
	local kind, id = Call(C_SuperTrack.GetSuperTrackedMapPin)
	kind, id = Clean(kind), Clean(id)
	if kind == TAXI then return id end
end

local lastTracked
local function Track(id)
	if id ~= lastTracked then view.since = Now() end
	lastTracked = id
	Call(C_SuperTrack.SetSuperTrackedMapPin, TAXI, id)
end

-- Lo que sigues ahora, para devolvértelo (nil si el juego lo esconde)
local function Note()
	local st = C_SuperTrack
	local s = {}
	s.kind = Call(st.GetHighestPrioritySuperTrackingType)
	s.pinType, s.pinID = Call(st.GetSuperTrackedMapPin)
	s.quest = Call(st.GetSuperTrackedQuestID)
	s.waypoint = Call(st.IsSuperTrackingUserWaypoint)
	s.contentType, s.contentID = Call(st.GetSuperTrackedContent)
	s.vignette = Call(st.GetSuperTrackedVignette)
	for _, v in pairs(s) do
		if ns.IsSecret(v) then return nil end
	end
	return s
end

local function Same(a, b)
	if not (a and b) then return false end
	return a.kind == b.kind and a.pinType == b.pinType and a.pinID == b.pinID and a.quest == b.quest
		and a.waypoint == b.waypoint and a.contentType == b.contentType and a.contentID == b.contentID
		and a.vignette == b.vignette
end

local function IsAnchor(s, id)
	if not (s and id) then return false end
	for _, a in ipairs(s.anchors) do
		if a == id then return true end
	end
	return false
end

local function Restore(s)
	local st = C_SuperTrack
	if not s then return end
	local quest = type(s.quest) == "number" and s.quest > 0 and s.quest or nil
	-- una misión que ya no está en el registro no se vuelve a seguir
	if quest and C_QuestLog and C_QuestLog.GetLogIndexForQuestID and Clean(Call(C_QuestLog.GetLogIndexForQuestID, quest)) == nil then
		quest = nil
	end
	if s.kind == KIND.MapPin and s.pinType and s.pinID then
		Call(st.SetSuperTrackedMapPin, s.pinType, s.pinID)
		return
	end
	if TrackedTaxi() then Call(st.ClearSuperTrackedMapPin) end
	if s.waypoint and (s.kind == KIND.UserWaypoint or s.kind == nil) then
		Call(st.SetSuperTrackedUserWaypoint, true)
	elseif s.kind == KIND.Content and s.contentType and s.contentID then
		Call(st.SetSuperTrackedContent, s.contentType, s.contentID)
	elseif s.kind == KIND.Vignette and s.vignette then
		Call(st.SetSuperTrackedVignette, s.vignette)
	elseif quest then
		Call(st.SetSuperTrackedQuestID, quest)
	end
end

-- El marcador del juego (la flecha o el rombo del punto que sigues): oculto mientras mide
local NAV_ALPHA = { Occluded = 0.6, InRange = 1.0 }
local function ShowMarker(shown)
	if markerHidden ~= shown then return end
	local states, marker = Enum and Enum.NavigationState, _G.SuperTrackedFrame
	if states and marker and type(marker.SetTargetAlphaForState) == "function" then
		for name, alpha in pairs(NAV_ALPHA) do
			if states[name] then Call(marker.SetTargetAlphaForState, marker, states[name], shown and alpha or 0) end
		end
	end
	markerHidden = not shown
end

---------------------------------------------------------------------------
-- Dónde medir: el centro de la instancia y los maestros de vuelo alrededor
---------------------------------------------------------------------------
local function InstanceID()
	return Clean(select(8, Try(GetInstanceInfo)))
end

-- Centro de lo que Allegro sabe de la instancia: sus plantas (Data/Maps.lua) o el inicio de la ruta (Data/Geo.lua)
function Loc:Middle()
	local route = ns.state and ns.state.route
	if not route then return nil end
	local sn, sw, k = 0, 0, 0
	local md = route.map
	for _, fl in ipairs(md and md.floors or {}) do
		local n, w = ns.Nav.FloorToWorld(fl, 0.5, 0.5)
		if n then sn, sw, k = sn + n, sw + w, k + 1 end
	end
	if k == 0 then
		local gw = route.geoWing
		local s = gw and gw.start
		if s and s[1] then sn, sw, k = s[1], s[2], 1 end
	end
	if k == 0 then return nil end
	return sn / k, sw / k
end

local function Side()
	local f = Clean(Try(UnitFactionGroup, "player"))
	return f == "Alliance" and 1 or f == "Horde" and 2 or 3
end

-- Los maestros de tu bando más cercanos, bien repartidos alrededor (cuanto más rodeen el sitio, mejor casa el
-- cálculo), y después los de reserva
function Loc:Anchors(mn, mw)
	local side = Side()
	local key = ("%d:%d:%d"):format(math.floor(mn), math.floor(mw), side)
	if anchorCache[key] then return anchorCache[key] end
	local cands = {}
	for id, node in pairs(ns.TaxiNodes) do
		if node[2] == 3 or side == 3 or node[2] == side then
			local dn, dw = node[3] - mn, node[4] - mw
			cands[#cands + 1] = { id = id, d = dn * dn + dw * dw, deg = math.deg(math.atan2(dw, dn)) % 360 }
		end
	end
	table.sort(cands, function(a, b)
		if a.d ~= b.d then return a.d < b.d end
		return a.id < b.id
	end)
	local chosen = {}
	for _, c in ipairs(cands) do
		if #chosen >= self.ANCHORS then break end
		local apart = true
		for _, o in ipairs(chosen) do
			local diff = math.abs(c.deg - o.deg)
			if math.min(diff, 360 - diff) < self.SPREAD then apart = false break end
		end
		if apart then
			chosen[#chosen + 1] = c
			c.used = true
		end
	end
	local list = {}
	for _, c in ipairs(chosen) do list[#list + 1] = c.id end
	for _, c in ipairs(cands) do
		if #list >= self.ANCHORS + self.SPARES then break end
		if not c.used then list[#list + 1] = c.id end
	end
	anchorCache[key] = list
	return list
end

---------------------------------------------------------------------------
-- ¿Hace falta medir?
---------------------------------------------------------------------------
local function InCombat()
	return Clean(Try(InCombatLockdown)) == true or Clean(Try(UnitAffectingCombat, "player")) == true
end

function Loc:Enabled() return ns.db ~= nil and ns.db.profile.locator ~= false end

-- Dentro de una mazmorra que Allegro conoce, donde el juego no da tu posición
function Loc:Needed()
	if blocked or not self:Enabled() or not self:Supported() then return false end
	if not (ns.state.inInstance and ns:IsInsideSelected()) then return false end
	local inst = InstanceID()
	if not inst or blockedIn[inst] then return false end
	local Nav = ns.Nav
	if Nav:GameWorld() then return false end
	local uiMap, x, y = Nav:PlayerMapPos()
	if uiMap and x then
		local _, n = Nav:MapToWorld(uiMap, x, y)
		if n then return false end
	end
	return true
end

-- ¿Algo enseña tu sitio? El mapa de ruta, la flecha, el camino del minimapa o tu grupo con Allegro. Si no, lo
-- que seguías vuelve (como en Dungeon Maps Navigation al cerrar su mapa).
-- Compañeros con Allegro que han mandado su sitio hace poco (los demás se olvidan)
local PARTY_AGE = 8
local function PartyFresh()
	local t = Now()
	for name, p in pairs(party) do
		if t - p.t > PARTY_AGE then party[name] = nil end
	end
	return next(party) ~= nil
end

function Loc:Watched()
	local rm = ns.RouteMap and ns.RouteMap.content
	if rm and rm:IsVisible() then return true end
	local af = _G.AllegroDGArrowFrame
	if af and af:IsVisible() then return true end
	if PartyFresh() then return true end
	if ns.db.profile.minimapPath and ns.Arrow and ns.Arrow.ComputeTarget then
		local tg = ns.Arrow:ComputeTarget()
		if tg and tg.mode == "path" then return true end
	end
	return false
end

-- Además, ahora: fuera de combate, vivo y con algo que enseñe tu sitio
function Loc:Wanted()
	if not self:Needed() then return false end
	if InCombat() or Clean(Try(UnitIsDeadOrGhost, "player")) then return false end
	return self:Watched()
end

local function IsMoving()
	local m = IsPlayerMoving and Clean(Try(IsPlayerMoving))
	if type(m) == "boolean" then return m end
	local speed = GetUnitSpeed and tonumber(Clean(Try(GetUnitSpeed, "player")))
	return speed ~= nil and speed > 0
end

local function SetMoving(on, t)
	if on == moving then return end
	moving = on
	view.tries = 0
	if on then
		if fix and not session then stale = true end
	else
		stillSince = t
	end
end

---------------------------------------------------------------------------
-- La sesión: guarda lo que sigues, mide y te lo devuelve
---------------------------------------------------------------------------
local function Stop(giveBack)
	local s = session
	if not s then return end
	session = nil
	if moving and fix then stale = true end
	if giveBack ~= false then
		Restore(s.saved)
		-- si el juego no devolvió lo tuyo, que al menos no se quede un maestro de vuelo
		local id = TrackedTaxi()
		if IsAnchor(s, id) and not (s.saved and s.saved.pinType == TAXI and s.saved.pinID == id) then
			Call(C_SuperTrack.ClearSuperTrackedMapPin)
		end
	end
	ShowMarker(true)
end

local function Begin(t)
	local inst = InstanceID()
	local mn, mw = Loc:Middle()
	if not (inst and mn) then
		waitUntil = t + 5
		return
	end
	local anchors = Loc:Anchors(mn, mw)
	if #anchors < 4 then
		blockedIn[inst] = "no hay bastantes maestros de vuelo"
		return
	end
	-- el marcador del juego de la flecha de Allegro (Nav.Beacon) deja paso al localizador, y vuelve lo tuyo
	if ns.Nav.Beacon and ns.Nav.Beacon.owned then ns.Nav.Beacon:Release() end
	local saved = Note()
	if not saved then
		waitUntil = t + 10
		return
	end
	local s = { anchors = anchors, inst = inst, mn = mn, mw = mw }
	-- un maestro de vuelo que quedó seguido de antes (/reload a mitad de una ronda) no es tuyo
	if saved.kind == KIND.MapPin and saved.pinType == TAXI and (IsAnchor(s, saved.pinID) or saved.pinID == lastTracked) then
		saved.kind, saved.pinType, saved.pinID = nil, nil, nil
	end
	s.saved, s.start = saved, Note()
	session = s
	readings, cur, lastValue, failedBursts = {}, 0, nil, 0
	ShowMarker(false)
end

-- Has elegido seguir otra cosa (o lo ha hecho el juego al avanzar una misión)
local function Foreign()
	local s = session
	if Now() - questAt <= Loc.QUEST_UPKEEP then
		-- el juego al día con tus misiones: eso es lo que se te devolverá después
		local now = Note()
		if now then s.saved, s.start = now, now end
		return true
	end
	Stop(false)
	paused = Note() or { kind = -1 }
	return false
end

-- ¿Sigue el juego un maestro nuestro o lo que había al empezar? Si no, Foreign
local function StillOurs()
	local s = session
	if not s then return false end
	if IsAnchor(s, TrackedTaxi()) or Same(Note(), s.start) then return true end
	return Foreign()
end

local function SetFix(n, w, z, misfit, count, inst, t)
	fix = { n = n, w = w, z = z, inst = inst, t = t, misfit = misfit, count = count }
	stale, silent, bad = false, 0, 0
end

local function Usable(s)
	local list = {}
	for _, id in ipairs(s.anchors) do
		if not refused[id] then list[#list + 1] = id end
	end
	return list
end

local function NoFix(s, why)
	bad = bad + 1
	if bad >= Loc.BAD then
		blockedIn[s.inst] = why
		Stop()
	end
end

-- Los de la ronda, con el que queda más hacia donde miras (o vas) al final: su marcador (oculto) se queda en la
-- pantalla hasta la ronda siguiente y dice hacia dónde mira la cámara
local function Order(usable, k)
	local list = {}
	for i = 1, k do list[i] = usable[i] end
	local look = (view.last and Now() - view.lastAt < 2 and view.last) or ns.Nav:MoveHeading()
	if look and fix then
		local best, bestDiff
		for i, id in ipairs(list) do
			local node = ns.TaxiNodes[id]
			local b = math.atan2(node[4] - fix.w, node[3] - fix.n)
			local d = math.abs((b - look + math.pi) % (2 * math.pi) - math.pi)
			if not bestDiff or d < bestDiff then best, bestDiff = i, d end
		end
		if best then table.insert(list, table.remove(list, best)) end
	end
	return list
end

-- Una ronda entera en un fotograma: cada maestro y su distancia justo después de cambiar
local function Burst(t)
	local s = session
	if not StillOurs() then return end
	lastBurst = t
	view.tries = 0
	local usable = Usable(s)
	local list, prev, answered = {}, Distance(), 0
	local order = Order(usable, math.min(#usable, Loc.ANCHORS))
	for i = 1, #order do
		local id = order[i]
		Track(id)
		if session ~= s then return end
		if TrackedTaxi() == id then
			local d = Distance()
			if d and (not prev or math.abs(d - prev) > Loc.SAME) then
				local node = ns.TaxiNodes[id]
				list[#list + 1] = { n = node[3], w = node[4], z = node[5], d = d, id = id }
				answered = answered + 1
			end
			missed[id] = nil
			prev = d or prev
		else
			missed[id] = (missed[id] or 0) + 1
		end
	end
	-- uno que el juego nunca sigue mientras los demás sí: fuera (entra uno de reserva)
	if answered >= 3 then
		for id, n in pairs(missed) do
			if n >= 3 then refused[id], missed[id] = true, nil end
		end
	end
	local need = math.max(4, math.min(Loc.MIN_FIX, #usable))
	local n, w, z, misfit = Loc.Solve(list)
	local good = n ~= nil and #list >= need and misfit <= Loc.MAX_MISFIT
	if good then
		SetFix(n, w, z, misfit, #list, s.inst, t)
		failedBursts = 0
	elseif answered < 3 then
		-- el juego no contesta dentro del mismo fotograma: una a una, con un momento entre cambios
		failedBursts = failedBursts + 1
		if failedBursts >= 3 then mode, cur = "step", 0 end
	elseif n then
		NoFix(s, "las distancias no casan aquí")
	end
	last = { why = good and "sitio" or (n and "no casan" or "pocas"), count = #list, misfit = misfit, mode = "ronda" }
end

-- Una a una: el siguiente maestro que el juego siga
local function SwitchNext(s, t)
	if not StillOurs() then return end
	local k = #s.anchors
	for _ = 1, k do
		cur = cur % k + 1
		local id = s.anchors[cur]
		if not refused[id] then
			lastValue = Distance()
			Track(id)
			switchedAt = t
			return
		end
	end
end

local function SolveRecent(s, t)
	local since = moving and (t - Loc.AGE_MOVING) or math.max(stillSince, t - Loc.AGE_STILL)
	local list = {}
	for _, id in ipairs(s.anchors) do
		local r = readings[id]
		if r and r.t >= since and not refused[id] then
			local node = ns.TaxiNodes[id]
			list[#list + 1] = { n = node[3], w = node[4], z = node[5], d = r.d, id = id }
		end
	end
	local need = moving and 4 or math.max(4, math.min(Loc.MIN_FIX, #Usable(s)))
	if #list < need then return end
	local n, w, z, misfit = Loc.Solve(list)
	local good = n ~= nil and misfit <= (moving and Loc.MAX_MISFIT_SLOW or Loc.MAX_MISFIT)
	-- con menos de MIN_FIX, solo cerca del último sitio (lo que se puede haber andado desde entonces)
	if good and #list < Loc.MIN_FIX then
		good = fix ~= nil and not stale and fix.inst == s.inst
			and math.sqrt((n - fix.n) ^ 2 + (w - fix.w) ^ 2) <= 3 + Loc.RUN * (t - fix.t)
	end
	if good then
		SetFix(n, w, z, misfit, #list, s.inst, t)
	elseif n and #list >= Loc.MIN_FIX then
		NoFix(s, "las distancias no casan aquí")
	end
	last = { why = good and "sitio" or (n and "no casan" or "pocas"), count = #list, misfit = misfit, mode = "una a una" }
end

local function Step(s, t)
	if cur == 0 then return SwitchNext(s, t) end
	if t - switchedAt < Loc.STEP_WAIT then return end
	local id = s.anchors[cur]
	local d = Distance()
	if TrackedTaxi() == id and d and (not lastValue or math.abs(d - lastValue) > 0.01) then
		readings[id] = { d = d, t = t }
		silent = 0
		SolveRecent(s, t)
		if session ~= s then return end
		return SwitchNext(s, t)
	end
	if t - switchedAt >= Loc.STEP_WAIT + Loc.STEP_TIMEOUT then
		if not StillOurs() then return end
		if TrackedTaxi() ~= id then refused[id] = true end
		silent = silent + 1
		if silent >= Loc.SILENT then
			blocked = "el juego no da distancias"
			Stop()
			return
		end
		if #Usable(s) < 4 then
			blocked = "el juego no sigue a bastantes maestros de vuelo"
			Stop()
			return
		end
		SwitchNext(s, t)
	end
end

---------------------------------------------------------------------------
-- Hacia dónde miras (2.0.0, idea de Dungeon Maps Navigation). El juego pone en la pantalla el marcador (oculto) del
-- maestro que sigue: si cae dentro, lo que se aparta del centro es el ángulo entre hacia dónde mira la cámara y
-- hacia dónde queda ese maestro, que se sabe por tu sitio. Fuera de la pantalla (detrás de ti) el juego lo sujeta
-- en un borde: entonces no vale.
---------------------------------------------------------------------------
local function ScreenOffset()
	local nav = C_Navigation.GetFrame and Call(C_Navigation.GetFrame)
	if type(nav) ~= "table" or type(nav.GetCenter) ~= "function" then return nil end
	if Clean(Call(C_Navigation.WasClampedToScreen)) == true then return nil end
	local world = _G.WorldFrame or _G.UIParent
	if not world then return nil end
	local x, y = Call(nav.GetCenter, nav)
	x, y = Clean(x), Clean(y)
	local w, h = Call(world.GetWidth, world), Call(world.GetHeight, world)
	if type(x) ~= "number" or type(y) ~= "number" or type(w) ~= "number" or type(h) ~= "number" or w <= 0 or h <= 0 then
		return nil
	end
	local s1 = tonumber(Call(nav.GetEffectiveScale, nav)) or 1
	local s2 = tonumber(Call(world.GetEffectiveScale, world)) or 1
	local W, H = w * s2, h * s2
	local xn, py = (x * s1 - W / 2) / (W / 2), y * s1
	if math.abs(xn) > 0.96 or py < H * 0.02 or py > H * 0.98 then return nil end -- pegado a un borde
	return xn
end

-- Tangente de la mitad del campo de visión horizontal (ajuste cameraFov del juego, 90 por defecto)
local function FovTan()
	local fov = tonumber(Clean(Call(GetCVar, "cameraFov")))
	if not fov or fov < 30 or fov > 150 then fov = 90 end
	return math.tan(math.rad(fov) / 2)
end

-- Hacia dónde mira la cámara: radianes desde el norte en sentido antihorario (como GetPlayerFacing), o nil
function Loc:ViewFacing()
	if not (session and fix and not stale) then return nil end
	local t = Now()
	if view.at == t then return view.facing end
	view.at, view.facing = t, nil
	local id = TrackedTaxi()
	local node = id and ns.TaxiNodes[id]
	-- el marcador se coloca al dibujar: vale desde el fotograma siguiente al cambio
	if not node or id ~= lastTracked or t <= view.since then return nil end
	local xn = ScreenOffset()
	if not xn then return nil end
	local bearing = math.atan2(node[4] - fix.w, node[3] - fix.n)
	view.facing = (bearing + math.atan(xn * FovTan())) % (2 * math.pi)
	view.last, view.lastAt = view.facing, t
	return view.facing
end

-- Quieto: si el maestro seguido no está en la pantalla, se prueba con otro (uno cada poco), una vuelta como mucho
local function LookAround(t)
	if not (session and C_Navigation.GetFrame) then return end
	if Loc:ViewFacing() then
		view.tries = 0
		return
	end
	local usable = Usable(session)
	if #usable == 0 or view.tries >= #usable or t - view.since < 0.15 then return end
	view.tries = view.tries + 1
	local i = 1
	for k, id in ipairs(usable) do
		if id == lastTracked then i = k % #usable + 1 break end
	end
	Track(usable[i])
end

-- ¿Vale el sitio que hay? Quieto y medido después de pararte, hace poco
local function Holds(t)
	if moving or not fix or stale or fix.inst ~= session.inst then return false end
	return fix.t >= stillSince + Loc.SETTLE and t - fix.t < Loc.STILL_CHECK
end

local function MapOpen()
	return WorldMapFrame ~= nil and WorldMapFrame:IsShown()
end

local function TooltipShown()
	return GameTooltip ~= nil and GameTooltip:IsShown()
end

function Loc:OnUpdate(elapsed)
	local t = Now()
	SetMoving(IsMoving(), t)
	-- con el mapa del mundo abierto no se toca nada (cada cambio cerraría la misión que lees)
	if MapOpen() then return end
	if not session then
		idle = idle + (elapsed or 0)
		if idle < 0.25 then return end
		idle = 0
		if t < waitUntil or not self:Wanted() or TooltipShown() then return end
		if paused then
			-- esperando a que dejes de seguir lo que elegiste
			if Same(Note(), paused) then return end
			paused = nil
		end
		Begin(t)
		if not session then return end
	elseif not self:Wanted() then
		Stop()
		return
	end
	if TooltipShown() then return end -- no se cambia con una descripción a la vista
	if Holds(t) then
		LookAround(t)
		return
	end
	if mode == "burst" then
		if t - lastBurst >= self.BURST then Burst(t) end
	else
		Step(session, t)
	end
end

---------------------------------------------------------------------------
-- Lo que usan la flecha, el mapa de ruta y el minimapa
---------------------------------------------------------------------------
-- Tu sitio en la instancia en la que estás: norte, oeste, altura, instancia, segundos desde que se midió y si es
-- tu último sitio conocido (en combate, o te has movido sin poder medir)
function Loc:Get()
	if not fix or not self:Enabled() then return nil end
	if fix.inst ~= InstanceID() then return nil end
	local age = Now() - fix.t
	local old = stale or InCombat() or (moving and age > self.FRESH_MOVING)
	return fix.n, fix.w, fix.z, fix.inst, age, old
end

function Loc:Running() return session ~= nil end
-- Midiendo o a punto (la flecha no pone entonces el marcador del juego, que usa lo mismo)
function Loc:Busy() return session ~= nil or (self.frame:IsShown() and not paused and self:Wanted()) end
function Loc:Blocked() return blocked or blockedIn[InstanceID() or 0] end
function Loc:Mode() return mode end
function Loc:Paused() return paused ~= nil end

-- Para /dg pos
function Loc:Describe()
	if not self:Supported() then return Tr("Localizador: |cff999999este cliente no lo permite|r") end
	if not self:Enabled() then return Tr("Localizador: |cff999999apagado|r (/dg locator)") end
	local why = self:Blocked()
	if why then return Tr("Localizador: |cffff6060parado|r (%s)"):format(Tr(why)) end
	local parts = { session and Tr("|cff00ff00midiendo|r")
		or (paused and Tr("en pausa: sigues otra cosa (vuelve cuando la dejes)") or Tr("en espera")) }
	if fix then
		parts[#parts + 1] = Tr("sitio de hace %.1f s, error %.1f m con %d distancias"):format(Now() - fix.t, fix.misfit or 0, fix.count or 0)
	end
	if last then
		parts[#parts + 1] = Tr("última ronda (%s): %s, %d distancias"):format(Tr(last.mode), Tr(last.why), last.count or 0)
	end
	local nref = 0
	for _ in pairs(refused) do nref = nref + 1 end
	if nref > 0 then parts[#parts + 1] = Tr("%d maestros de vuelo rechazados"):format(nref) end
	if self:ViewFacing() then parts[#parts + 1] = Tr("sabe hacia dónde miras") end
	if InCombat() then parts[#parts + 1] = Tr("espera al final del combate") end
	return Tr("Localizador: ") .. table.concat(parts, " · ")
end

-- Línea de estado del mapa de ruta: texto y color (r, g, b), o nil donde no hace falta (fuera, o el juego da tu sitio)
function Loc:StatusLine()
	if not (self:Supported() and ns.state.inInstance and ns:IsInsideSelected()) or ns.Nav:GameWorld() then return nil end
	if not self:Enabled() then return Tr("Sin tu posición: actívala con /dg locator"), 0.6, 0.6, 0.6 end
	local why = self:Blocked()
	if why then return Tr("Sin tu posición: %s"):format(Tr(why)), 1, 0.4, 0.4 end
	if paused then return Tr("Posición en pausa: sigues otra cosa (vuelve cuando la dejes)"), 1, 0.82, 0 end
	local n, _, _, _, _, old = self:Get()
	if InCombat() then return Tr("En combate: tu último sitio"), 0.6, 0.6, 0.6 end
	if n and not old then return Tr("Posición en directo"), 0.35, 1, 0.35 end
	if n then return Tr("Tu último sitio: se vuelve a medir enseguida"), 0.6, 0.6, 0.6 end
	if session then return Tr("Buscando tu posición..."), 1, 0.82, 0 end
	return Tr("Sin tu posición todavía"), 0.6, 0.6, 0.6
end

---------------------------------------------------------------------------
-- Tu grupo: cada uno con Allegro manda su sitio (como mucho dos veces por segundo, solo si ha cambiado)
---------------------------------------------------------------------------
Loc.PREFIX = "AllegroPos"
local sent = { t = -100 }

-- Canal del grupo: el de la búsqueda de grupo, la banda o el grupo
local function GroupChannel()
	local function In(cat) return IsInGroup and Clean(Try(IsInGroup, cat)) == true end
	if In(LE_PARTY_CATEGORY_INSTANCE or 2) and not In(LE_PARTY_CATEGORY_HOME or 1) then return "INSTANCE_CHAT" end
	if IsInRaid and Clean(Try(IsInRaid)) == true then return "RAID" end
	if In() then return "PARTY" end
end

local function SendPosition(t)
	if not (ns.db and ns.db.profile.partyPos ~= false and ns.state.inInstance) or t - sent.t < 0.5 then return end
	local channel = GroupChannel()
	if not channel then return end
	local n, w, _, map = ns.Nav:PlayerWorld()
	if not (n and map) then return end
	if sent.n and math.abs(sent.n - n) < 1 and math.abs(sent.w - w) < 1 and t - sent.t < 4 then return end
	local send = TS.API and TS.API.SendAddonMessage
	if not send then return end
	local CI = C_ChatInfo
	if CI and CI.InChatMessagingLockdown and Clean(Call(CI.InChatMessagingLockdown)) then return end
	local msg = ("P:%d:%.1f:%.1f"):format(map, n, w)
	if pcall(send, Loc.PREFIX, msg, channel) then sent.t, sent.n, sent.w = t, n, w end
end

function Loc.OnAddon(_, prefix, text, _, sender)
	if Clean(prefix) ~= Loc.PREFIX then return end
	text, sender = Clean(text), Clean(sender)
	if type(text) ~= "string" or type(sender) ~= "string" then return end
	local inst, n, w = text:match("^P:(%d+):(%-?[%d%.]+):(%-?[%d%.]+)$")
	if not inst then return end
	local short = sender:match("^([^%-]+)") or sender
	if short == Clean(Try(UnitName, "player")) then return end
	party[short] = { n = tonumber(n), w = tonumber(w), inst = tonumber(inst), t = Now() }
end

-- Compañeros con Allegro en tu instancia con sitio de hace poco: { name, n, w, r, g, b }
function Loc:Party()
	local out, t, inst = {}, Now(), InstanceID()
	for name, p in pairs(party) do
		if t - p.t > PARTY_AGE then
			party[name] = nil
		elseif p.inst == inst and p.n and p.w then
			local _, class = Try(UnitClass, name)
			local c = class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[Clean(class)]
			out[#out + 1] = { name = name, n = p.n, w = p.w, r = c and c.r or 0.55, g = c and c.g or 0.78, b = c and c.b or 1 }
		end
	end
	table.sort(out, function(a, b) return a.name < b.name end)
	return out
end

---------------------------------------------------------------------------
-- Para las pruebas: todo de cero
---------------------------------------------------------------------------
function Loc:Reset()
	Stop()
	fix, session, paused, mode, readings, cur, switchedAt, lastValue = nil, nil, nil, "burst", {}, 0, 0, nil
	lastBurst, refused, missed, silent, failedBursts, bad = -100, {}, {}, 0, 0, 0
	blocked, blockedIn, waitUntil, idle, questAt = nil, {}, 0, 0, -100
	moving, stillSince, stale, last, anchorCache, lastTracked = false, 0, false, nil, {}, nil
	view.since, view.facing, view.at, view.tries, view.last, view.lastAt = 0, nil, -100, 0, nil, -100
	for k in pairs(party) do party[k] = nil end
	sent = { t = -100 }
end

---------------------------------------------------------------------------
-- Arranque: solo corre dentro de las instancias (fuera no gasta nada)
---------------------------------------------------------------------------
local frame = CreateFrame("Frame")
Loc.frame = frame
frame:Hide()
frame:SetScript("OnUpdate", TS.GuardScript("DG", "localizador", function(_, elapsed)
	Loc:OnUpdate(elapsed)
	SendPosition(Now())
end))

function Loc:Refresh()
	local inside = ns.active and ns.state.inInstance and self:Enabled() and self:Supported() and not blocked
	if inside then
		frame:Show()
	else
		Stop()
		frame:Hide()
		fix, stale, paused = nil, false, nil
	end
end

local events = CreateFrame("Frame")
Loc.events = events
local QUEST_EVENTS = { QUEST_ACCEPTED = true, QUEST_TURNED_IN = true, QUEST_REMOVED = true, QUEST_WATCH_UPDATE = true,
	QUEST_LOG_UPDATE = true }
events:SetScript("OnEvent", function(_, event)
	if QUEST_EVENTS[event] then
		questAt = Now()
	elseif event == "SUPER_TRACKING_CHANGED" then
		-- mientras mide solo se siguen sus maestros; otra cosa la has elegido tú (o el juego, con tus misiones)
		if session and not IsAnchor(session, TrackedTaxi()) and not Same(Note(), session.start) then Foreign() end
	elseif event == "PLAYER_LEAVING_WORLD" then
		Stop()
		fix, stale, paused = nil, false, nil
	else
		-- combate o muerte: vuelve lo que seguías y el último sitio se queda, más tenue
		Stop()
		if fix then stale = true end
	end
end)

ns:On("DB_READY", function()
	for _, e in ipairs({ "PLAYER_REGEN_DISABLED", "PLAYER_DEAD", "PLAYER_LEAVING_WORLD", "SUPER_TRACKING_CHANGED",
		"QUEST_ACCEPTED", "QUEST_TURNED_IN", "QUEST_REMOVED", "QUEST_WATCH_UPDATE", "QUEST_LOG_UPDATE" }) do
		pcall(events.RegisterEvent, events, e)
	end
	TS.Events:Register("CHAT_MSG_ADDON", Loc.OnAddon, "DG")
	if TS.API.RegisterAddonMessagePrefix then pcall(TS.API.RegisterAddonMessagePrefix, Loc.PREFIX) end
end)
ns:On("INSTANCE_STATE", function() Loc:Refresh() end)
ns:On("SETTINGS_CHANGED", function(key)
	if key == nil or key == "locator" then Loc:Refresh() end
end)
