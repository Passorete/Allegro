-- GearAdvisor - Core/PawnLink.lua (Tempo Suite)
-- Si tienes Pawn instalado, GearAdvisor puede usar la escala que tengas visible en Pawn para tu
-- especialización actual. Se lee en el juego con las funciones públicas de Pawn
-- (PawnGetAllScalesEx / PawnGetScaleTag); Tempo Suite no incluye ninguna escala de Pawn.
-- No pisa pesos que hayas puesto tú a mano (/ga importar o /ga pawn <número>).
local _, TS = ...; local ns = TS.GA
local API = ns.API

local PL = {}
ns.PawnLink = PL

function PL:Available()
	return _G.PawnIsInitialized and type(_G.PawnGetAllScalesEx) == "function" and type(_G.PawnGetScaleTag) == "function"
end

-- Primera escala visible en Pawn para este personaje
function PL:VisibleScale()
	if not self:Available() then return nil end
	local ok, list = pcall(_G.PawnGetAllScalesEx)
	if not ok or type(list) ~= "table" then return nil end
	for _, sc in ipairs(list) do
		if sc.IsVisible and sc.Name then return sc end
	end
end

-- Copia la escala visible a la especialización actual. manual = el jugador lo ha pedido.
function PL:Sync(manual)
	if not ns.db then return false end
	if ns.db.pawnAuto == false and not manual then return false end
	local sc = self:VisibleScale()
	if not sc then
		if manual then ns.Print("Pawn no está instalado o no tiene ninguna escala visible.") end
		return false
	end
	local ok, tag = pcall(_G.PawnGetScaleTag, sc.Name)
	if not ok or type(tag) ~= "string" then return false end
	local spec = ns:DetectSpec()
	if not spec then return false end
	ns.db.pawnSynced = ns.db.pawnSynced or {}
	local key = ns.FLAVOR .. ":" .. spec
	local custom = ns.db.customWeights[ns.FLAVOR] and ns.db.customWeights[ns.FLAVOR][spec]
	-- pesos tuyos que no vienen de Pawn: no se tocan salvo que lo pidas
	if custom and not ns.db.pawnSynced[key] and not manual then return false end
	local name = sc.LocalizedName or sc.Name
	if not manual and ns.db.pawnSynced[key] == tag then return true end
	local imported, count = ns:ImportWeights(tag, spec)
	if not imported then return false end
	ns.db.pawnSynced[key] = tag
	ns.Print(string.format("Usando la escala de Pawn |cffffd200%s|r para %s (%d pesos).", name, ns.SpecDisplayName(spec), count or 0))
	return true
end

-- Dejar de usarla (vuelven los pesos de GearAdvisor)
function PL:Clear()
	local spec = ns:DetectSpec()
	if not spec then return end
	local key = ns.FLAVOR .. ":" .. spec
	if ns.db.pawnSynced and ns.db.pawnSynced[key] then
		ns.db.pawnSynced[key] = nil
		ns:ClearCustomWeights(spec)
		ns.Print("Vuelven los pesos de GearAdvisor para " .. ns.SpecDisplayName(spec) .. ".")
	end
end

local function Later() API.After(6, function() PL:Sync(false) end) end
ns:RegisterEvent("PLAYER_LOGIN", Later)
ns:RegisterEvent("ACTIVE_TALENT_GROUP_CHANGED", Later)
ns:RegisterEvent("PLAYER_SPECIALIZATION_CHANGED", function(_, unit) if unit == "player" then Later() end end)
