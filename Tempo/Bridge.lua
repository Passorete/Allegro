-- Tempo Suite - Tempo/Bridge.lua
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
