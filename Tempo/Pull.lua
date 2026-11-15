-- Tempo Suite - Tempo/Pull.lua
-- Minimum Viable Pull (MVP): aprende cuánta vida y maná te cuesta un combate normal y, al
-- regenerar, te avisa en cuanto tienes lo justo para el siguiente pull (con margen de seguridad).
-- Así no esperas a llenar las barras al 100 % si no hace falta.
local _, TS = ...; local ns = TS.Tempo
local API = TS.API

local Pull = {}
ns.Pull = Pull

-- Margen según el riesgo: k desviaciones típicas + colchón fijo; mínimos absolutos
local RISK = {
	SAFE   = { k = 2.0, buffer = 15, minHp = 60, minMp = 25, label = "RISK_SAFE" },
	NORMAL = { k = 1.0, buffer = 8,  minHp = 40, minMp = 12, label = "RISK_NORMAL" },
	BOLD   = { k = 0.4, buffer = 3,  minHp = 25, minMp = 5,  label = "RISK_BOLD" },
}
Pull.RISK = RISK
local MIN_FIGHTS = 3
-- Mientras no hay combates suficientes se usa un umbral prudente fijo
local DEFAULT_REQ = { SAFE = { hp = 85, mp = 70 }, NORMAL = { hp = 70, mp = 50 }, BOLD = { hp = 55, mp = 35 } }

local function Cfg() return ns.db.mvp end

function Pull:RiskKey()
	local r = Cfg().risk
	if r == "AUTO" or not RISK[r] then
		return API.IsHardcore() and "SAFE" or "NORMAL"
	end
	return r
end

---------------------------------------------------------------------------
-- Aprendizaje: coste de cada combate (PLAYER_REGEN_DISABLED -> PLAYER_REGEN_ENABLED)
---------------------------------------------------------------------------
function Pull:Learn(duration, startSnap, endSnap)
	if not (startSnap and endSnap) then return end
	if duration < 2 or duration > 180 then return end -- tirones larguísimos o falsos combates
	if _G.UnitIsDeadOrGhost and API.Clean(_G.UnitIsDeadOrGhost("player")) then return end
	if not (startSnap.hp and endSnap.hp) and not (startSnap.mp and endSnap.mp) then return end -- sin lecturas
	local model = ns.char.model
	model.n = (model.n or 0) + 1
	if startSnap.hp and endSnap.hp then
		model.hp = ns.Update(model.hp or {}, math.max(0, startSnap.hp - endSnap.hp), 0.25)
	end
	if startSnap.mp and endSnap.mp then
		model.mp = ns.Update(model.mp or {}, math.max(0, startSnap.mp - endSnap.mp), 0.25)
	end
	model.duration = ns.Update(model.duration or {}, duration, 0.25)
	model.updated = time and time() or 0
end

function Pull:ResetModel()
	ns.char.model = { n = 0 }
end

---------------------------------------------------------------------------
-- Umbral: vida y maná mínimos para empezar el siguiente combate
---------------------------------------------------------------------------
function Pull:Requirement()
	local key = self:RiskKey()
	local risk = RISK[key]
	local model = ns.char.model
	local req = {}
	if (model.n or 0) < MIN_FIGHTS then
		req.hp, req.mp, req.learning = DEFAULT_REQ[key].hp, DEFAULT_REQ[key].mp, true
	else
		local function need(m, minimum)
			if not (m and m.mean) then return minimum end
			return TS.Clamp(m.mean + risk.k * ns.SD(m) + risk.buffer, minimum, 100)
		end
		req.hp = need(model.hp, risk.minHp)
		req.mp = need(model.mp, risk.minMp)
	end
	req.risk = key
	return req
end

-- Segundos hasta tener lo necesario en la situación actual (nil si no se sabe)
function Pull:ETA(state, req)
	local situation = (state.situation == "combat") and "idle" or state.situation
	local function eta(res, cur, needed)
		if not cur or not needed or cur >= needed then return 0 end
		local rate = ns.RegenRate(res, situation)
		if not rate or rate <= 0 then return nil end
		return (needed - cur) / rate
	end
	local tHp = eta("hp", state.hp, req.hp)
	local tMp = 0
	if state.mp then tMp = eta("mp", state.mp, req.mp) end
	if tHp == nil or tMp == nil then return nil end
	return math.max(tHp, tMp)
end

---------------------------------------------------------------------------
-- Evaluación en cada tic del motor
---------------------------------------------------------------------------
function Pull:Evaluate(state)
	if not Cfg().enabled then
		state.ready, state.req, state.eta = nil, nil, nil
		return
	end
	local req = self:Requirement()
	state.req = req
	if state.inCombat or not state.hp then
		state.ready, state.eta = nil, nil
		return
	end
	local okHp = state.hp >= req.hp
	local okMp = (not state.mp) or state.mp >= req.mp
	state.ready = okHp and okMp
	state.limiting = (not okHp and "hp") or (not okMp and "mp") or nil
	if state.ready then state.eta = 0 else state.eta = self:ETA(state, req) end -- nil = no se sabe aún
	-- Aviso: estabas regenerando tras un combate y ya tienes lo justo para el siguiente pull.
	-- Si al acabar el combate ya estabas listo, no hace falta avisar.
	if self.watch then
		if state.ready and self.wasReady == false then
			self:Announce(state)
			self.watch = false
		elseif state.ready and self.wasReady == nil then
			self.watch = false
		end
	end
	self.wasReady = state.ready
end

function Pull:Announce(state)
	local L = TS.L
	TS:Send("TEMPO_PULL_READY", state)
	if Cfg().sound and _G.PlaySound and _G.SOUNDKIT then
		pcall(_G.PlaySound, _G.SOUNDKIT.READY_CHECK or _G.SOUNDKIT.IG_QUEST_LIST_COMPLETE, "Master")
	end
	if Cfg().chat then
		local parts = { string.format(L.HP_PCT, math.floor(state.hp or 0)) }
		if state.mp then parts[#parts + 1] = string.format(L.MP_PCT, math.floor(state.mp)) end
		TS.Print(L.PULL_READY_CHAT .. " (" .. table.concat(parts, ", ") .. ")")
	end
end

function Pull:OnLogin()
	TS:Listen("COMBAT_START", function()
		Pull.watch, Pull.wasReady = false, nil
	end, "TEMPO")
	TS:Listen("COMBAT_END", function()
		-- (el coste del combate lo aprende el motor con las lecturas de antes y después)
		-- tras el combate se vigila la regeneración: el aviso salta al llegar al umbral
		Pull.watch, Pull.wasReady = true, nil
	end, "TEMPO")
end
