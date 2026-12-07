-- Quest Radar · comprobación de versión (Allegro)
-- Las comprobaciones son de toda la suite (Core/Version.lua); aquí solo se conecta lo que llega
-- por el canal de Quest Radar (grupo y hermandad) y se mantiene la pestaña "Versión" de /qr.
local _, TS = ...; local ns = TS.QR
local VC = ns:NewModule("Version")

-- Mensaje de versión: "AL" + versión de Allegro. Las versiones antiguas mandaban la de Quest Radar
-- (1.x) o, con "TS", la de Tempo Suite (hasta la 5.2.0): esas se ignoran, porque Allegro volvió a
-- empezar en la 1.0.0 y no dicen nada de su versión.
VC.TAG = "AL"
function VC.Outgoing() return VC.TAG .. tostring(TS.VERSION) end

function VC:StatusLines() return TS.Version:StatusLines() end
function VC:Report() TS.Version:Report() end
function VC.IsNewer(a, b) return TS.Version.IsNewer(a, b) end
VC.Pretty = function(i) return TS.Version.Pretty(i) end

function VC:OnPeerVersion(text, who)
    if type(text) ~= "string" then return end
    local v = text:match("^" .. VC.TAG .. "(%d[%d%.]*)$")
    if v then TS.Version:OnPeer(v, who) end
end

function VC:OnLogin()
    -- avisar de nuestra versión a la hermandad (solo una vez por sesión)
    C_Timer.After(20, function()
        if TS.db.suite.versionCheck ~= false and IsInGuild and IsInGuild() and ns.Party then ns.Party:Hello("GUILD") end
    end)
end
