-- Quest Radar · comprobación de versión
--  1) ¿Esta versión de Quest Radar está hecha para la versión del juego que tienes?
--  2) ¿Hay una versión más nueva de Quest Radar? (se sabe cuando alguien de tu grupo o
--     hermandad la usa: el juego no deja a los addons conectarse a internet)
--  3) ¿La base de datos de Questie (QuestieDB) es compatible?
local _, TS = ...; local ns = TS.QR
local VC = ns:NewModule("Version")

-- Versiones del juego para las que está preparada esta versión (igual que en TempoSuite.toc).
-- Tempo Suite lleva Quest Radar a todas las versiones que ya soportaba GearAdvisor.
VC.BUILT_FOR = { 120105, 120107, 50505, 50504, 40402, 30404, 20506, 20505, 16001, 11509, 11508 }

local function Cfg() return ns.db end

-- "1.10.2" -> {1, 10, 2}
local function Parse(v)
    local t = {}
    for n in tostring(v or ""):gmatch("%d+") do t[#t + 1] = tonumber(n) end
    return t
end

function VC.IsNewer(a, b)   -- ¿a es más nueva que b?
    local x, y = Parse(a), Parse(b)
    if #x == 0 then return false end
    for i = 1, math.max(#x, #y) do
        local p, q = x[i] or 0, y[i] or 0
        if p ~= q then return p > q end
    end
    return false
end

-- Familia del cliente: Forever (16xxx), Retail o cada Classic por separado (1.x, 2.x, 3.x...)
local function Family(iface)
    if iface >= 16000 and iface < 17000 then return "forever" end
    if iface >= 100000 then return "retail" end
    return "classic" .. math.floor(iface / 10000)
end

function VC:GameStatus()
    local _, build, _, iface = GetBuildInfo()
    iface = tonumber(iface) or 0
    local fam = Family(iface)
    local best
    for _, v in ipairs(self.BUILT_FOR) do
        if v == iface then return "ok", iface, v, build end
        if Family(v) == fam and (not best or v > best) then best = v end
    end
    if not best then return "unsupported", iface, nil, build end
    if iface > best then return "newer", iface, best, build end
    return "ok", iface, best, build
end

local function Pretty(iface)
    if not iface or iface == 0 then return "?" end
    return string.format("%d.%d.%d", math.floor(iface / 10000), math.floor(iface / 100) % 100, iface % 100)
end
VC.Pretty = Pretty

-- Líneas de estado para la ventana de opciones: { {texto, r, g, b}, ... }
function VC:StatusLines()
    local out = {}
    local st, iface, best = self:GameStatus()
    local game = (Family(iface) == "forever") and "WoW Forever" or "World of Warcraft"
    if st == "ok" then
        out[#out + 1] = { "Hecho para tu versión del juego (" .. game .. " " .. Pretty(iface) .. ").", 0.3, 0.85, 0.45 }
    elseif st == "newer" then
        out[#out + 1] = { "El juego se ha actualizado (" .. Pretty(iface) .. ") y Quest Radar está hecho para la " ..
            Pretty(best) .. ". Casi todo seguirá funcionando, pero busca una versión nueva.", 1, 0.75, 0.2 }
    else
        out[#out + 1] = { "Esta versión del juego (" .. Pretty(iface) .. ") no está entre las probadas.", 1, 0.45, 0.4 }
    end
    if self.newest then
        out[#out + 1] = { "Hay una versión más nueva de Quest Radar: " .. self.newest .. " (tú tienes " .. ns.version .. ").", 1, 0.75, 0.2 }
    else
        out[#out + 1] = { "Quest Radar " .. ns.version .. ": no se ha visto ninguna versión más nueva.", 0.6, 0.62, 0.68 }
    end
    local DB = ns.Database
    if DB then
        if DB.status == "ok" then
            out[#out + 1] = { "Base de datos de Questie: conectada.", 0.3, 0.85, 0.45 }
        elseif DB.status == "loading" then
            out[#out + 1] = { "Base de datos de Questie: preparando...", 0.6, 0.62, 0.68 }
        elseif DB.status == "old" then
            out[#out + 1] = { "Base de datos de Questie: versión no compatible. Actualiza QuestieDB.", 1, 0.45, 0.4 }
        else
            out[#out + 1] = { "Base de datos de Questie: no instalada (sin notas de misiones disponibles en el mapa).", 0.6, 0.62, 0.68 }
        end
    end
    return out
end

function VC:Report()
    for _, l in ipairs(self:StatusLines()) do
        ns:Print(string.format("|cff%02x%02x%02x%s|r", l[2] * 255, l[3] * 255, l[4] * 255, l[1]))
    end
end

function VC:OnPeerVersion(version, who)
    if not Cfg().versionCheck then return end
    if not VC.IsNewer(version, ns.version) then return end
    if self.newest and not VC.IsNewer(version, self.newest) then return end
    self.newest = version
    ns:Fire("VERSION_NEWER", version)
    if not self.warnedPeer then
        self.warnedPeer = true
        ns:Print("Hay una versión más nueva de Quest Radar (|cffE9B520" .. version .. "|r, la usa " ..
            tostring(who) .. "). Tú tienes " .. ns.version .. ".")
    end
end

function VC:OnLogin()
    -- aviso si el juego es más nuevo que lo que está probado (una vez por versión del juego)
    C_Timer.After(8, function()
        if not Cfg().versionCheck then return end
        local st, iface, best = VC:GameStatus()
        if st ~= "ok" and Cfg().versionWarned ~= iface then
            Cfg().versionWarned = iface
            if st == "newer" then
                ns:Print("|cffffbf33El juego se ha actualizado (" .. Pretty(iface) .. "). Esta versión de Quest Radar es para la " ..
                    Pretty(best) .. ". Si algo falla, busca una actualización.|r")
            else
                ns:Print("|cffff7366Esta versión del juego (" .. Pretty(iface) .. ") no está entre las probadas por Quest Radar.|r")
            end
        end
        local DB = ns.Database
        if DB and DB.status == "old" then
            ns:Print("|cffff7366La base de datos de Questie (QuestieDB) no es compatible con esta versión de Quest Radar.|r")
        end
    end)
    -- avisar de nuestra versión a la hermandad (solo una vez por sesión)
    C_Timer.After(20, function()
        if Cfg().versionCheck and IsInGuild and IsInGuild() and ns.Party then ns.Party:Hello("GUILD") end
    end)
end
