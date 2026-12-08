-- Allegro - Tempo/Bridge.lua
-- Puente entre Tempo y los otros módulos. Tempo habla con GearAdvisor y Quest Radar a través de
-- estas funciones: usan el módulo de la suite si está activo o, si el jugador sigue usando el
-- addon suelto, el de ese addon (expone los mismos objetos en _G.GearAdvisor / _G.QuestRadar).
local _, TS = ...; local ns = TS.Tempo

local Bridge = {}
ns.Bridge = Bridge

local function usable(t, field)
	return type(t) == "table" and t[field] ~= nil
end

-- Espacio de nombres de GearAdvisor listo para comparar objetos, o nil
function Bridge.GA()
	if TS:IsActive("GA") and TS.GA.db and TS.GA.CompareItem then return TS.GA end
	local g = _G.GearAdvisor
	if g ~= TS.GA and usable(g, "CompareItem") and g.db then return g end
	return nil
end

-- Espacio de nombres de Quest Radar (flecha, registro, placas), o nil
function Bridge.QR()
	if TS:IsActive("QR") and TS.QR.db and TS.QR.QuestData then return TS.QR end
	local q = _G.QuestRadar
	if q ~= TS.QR and usable(q, "QuestData") and q.db then return q end
	return nil
end

-- ¿Las sinergias visuales (rastreador, notas, marca de recompensa) están disponibles?
-- Solo con el Quest Radar de la suite: el addon suelto no tiene los ganchos.
function Bridge.QRHooks()
	return TS:IsActive("QR") and TS.QR.db ~= nil
end

-- Contexto de GearAdvisor (especialización, pesos, topes) o nil
function Bridge.Context(GA)
	GA = GA or Bridge.GA()
	if not GA or not GA.GetContext then return nil end
	local ok, ctx = pcall(GA.GetContext, GA)
	if ok then return ctx end
	return nil
end

---------------------------------------------------------------------------
-- Polestar (opcional): si está instalado, su destino sirve cuando la flecha de Quest Radar no
-- tiene ninguno. Solo se usa su interfaz pública Polestar.Nav.API (Target), nada de su código.
---------------------------------------------------------------------------
function Bridge.Polestar()
	if not (ns.db and ns.db.polestar and ns.db.polestar.use) then return nil end
	local P = rawget(_G, "Polestar")
	local api = type(P) == "table" and type(P.Nav) == "table" and P.Nav.API
	if type(api) ~= "table" or type(api.Target) ~= "function" then return nil end
	return api
end

function Bridge.PolestarTarget()
	local api = Bridge.Polestar()
	if not api then return nil end
	local ok, t = pcall(api.Target)
	if not ok or type(t) ~= "table" then return nil end
	local map, x, y = tonumber(TS.API.Clean(t.map)), tonumber(TS.API.Clean(t.x)), tonumber(TS.API.Clean(t.y))
	if not (map and x and y) then return nil end
	local title = TS.API.Clean(t.title)
	return { uiMapID = map, x = x, y = y, title = type(title) == "string" and title or "Polestar", source = "polestar" }
end
