-- Tempo Suite - Core/Version.lua
-- ¿Está Tempo Suite hecho para tu versión del juego? ¿Se ha actualizado el cliente? ¿Hay una
-- Tempo Suite más nueva? El juego no deja a los addons conectarse a internet: lo último solo se
-- sabe cuando alguien de tu grupo o hermandad usa una versión más nueva (Quest Radar la comparte).
local _, TS = ...
local API = TS.API

local V = {}
TS.Version = V

local function Parse(v)
	local t = {}
	for n in tostring(v or ""):gmatch("%d+") do t[#t + 1] = tonumber(n) end
	return t
end

-- ¿a es más nueva que b? ("3.12.0" frente a "3.11.4")
function V.IsNewer(a, b)
	local x, y = Parse(a), Parse(b)
	if #x == 0 then return false end
	for i = 1, math.max(#x, #y) do
		local p, q = x[i] or 0, y[i] or 0
		if p ~= q then return p > q end
	end
	return false
end

-- Familia del cliente: Forever (16xxx), Retail o cada Classic por separado
local function Family(iface)
	iface = tonumber(iface) or 0
	if iface >= 16000 and iface < 17000 then return "forever" end
	if iface >= 100000 then return "retail" end
	return "classic" .. math.floor(iface / 10000)
end
V.Family = Family

function V.Pretty(iface)
	iface = tonumber(iface) or 0
	if iface == 0 then return "?" end
	return string.format("%d.%d.%d", math.floor(iface / 10000), math.floor(iface / 100) % 100, iface % 100)
end

function V.GameName(iface)
	return Family(iface) == "forever" and "WoW Forever" or "World of Warcraft"
end

-- "ok" | "newer" (el juego es más nuevo que lo probado) | "unsupported"; y la versión más cercana
function V:GameStatus(iface)
	iface = tonumber(iface or API.INTERFACE) or 0
	local fam, best = Family(iface), nil
	for _, v in ipairs(TS.BUILT_FOR or {}) do
		if v == iface then return "ok", iface, v end
		if Family(v) == fam and (not best or v > best) then best = v end
	end
	if not best then return "unsupported", iface, nil end
	if iface > best then return "newer", iface, best end
	return "ok", iface, best
end

local function Cfg() return TS.db and TS.db.suite end

-- Líneas de estado: { {texto, r, g, b}, ... }
function V:StatusLines()
	local T = TS.L
	local out = {}
	local st, iface, best = self:GameStatus()
	local game = V.GameName(iface)
	if st == "ok" then
		out[#out + 1] = { string.format(T.VER_OK, TS.VERSION, game, V.Pretty(iface)), 0.3, 0.85, 0.45 }
	elseif st == "newer" then
		out[#out + 1] = { string.format(T.VER_GAME_NEWER, game, V.Pretty(iface), TS.VERSION, V.Pretty(best)), 1, 0.75, 0.2 }
	else
		out[#out + 1] = { string.format(T.VER_UNSUPPORTED, game, V.Pretty(iface)), 1, 0.45, 0.4 }
	end
	out[#out + 1] = { string.format(T.VER_BUILD, tostring(API.BUILD or "?")), 0.6, 0.62, 0.68 }
	if self.newest then
		out[#out + 1] = { string.format(T.VER_PEER_NEWER, self.newest, tostring(self.newestFrom or "?"), TS.VERSION), 1, 0.75, 0.2 }
	else
		out[#out + 1] = { string.format(T.VER_PEER_NONE, TS.VERSION), 0.6, 0.62, 0.68 }
	end
	return out
end

function V:Report()
	for _, l in ipairs(self:StatusLines()) do
		TS.Print(string.format("|cff%02x%02x%02x%s|r", l[2] * 255, l[3] * 255, l[4] * 255, l[1]))
	end
end

-- Alguien del grupo o la hermandad nos ha dicho su versión de Tempo Suite
function V:OnPeer(version, who)
	local cfg = Cfg()
	if cfg and cfg.versionCheck == false then return end
	if not V.IsNewer(version, TS.VERSION) then return end
	if self.newest and not V.IsNewer(version, self.newest) then return end
	self.newest, self.newestFrom = version, who
	TS:Send("SUITE_VERSION_NEWER", version)
	if not self.warnedPeer then
		self.warnedPeer = true
		TS.Print("|cffffbf33" .. string.format(TS.L.VER_PEER_CHAT, version, tostring(who), TS.VERSION) .. "|r")
	end
end

-- Al entrar: versión del juego frente a lo probado (una vez por versión) y cambio de compilación
function V:Check()
	local cfg = Cfg()
	if not cfg then return end
	local T = TS.L
	local st, iface, best = self:GameStatus()
	local build = tostring(API.BUILD or "")
	local warnOn = cfg.versionCheck ~= false
	if warnOn and st ~= "ok" and cfg.versionWarned ~= iface then
		cfg.versionWarned = iface
		if st == "newer" then
			TS.Print("|cffffbf33" .. string.format(T.VER_GAME_NEWER, V.GameName(iface), V.Pretty(iface), TS.VERSION, V.Pretty(best)) .. "|r")
		else
			TS.Print("|cffff7366" .. string.format(T.VER_UNSUPPORTED, V.GameName(iface), V.Pretty(iface)) .. "|r")
		end
	end
	-- Mismo número de versión pero cliente nuevo (otra compilación): parche del cliente
	local key = tostring(iface)
	cfg.lastBuild = type(cfg.lastBuild) == "table" and cfg.lastBuild or {}
	local prev = cfg.lastBuild[key]
	if build ~= "" then
		if warnOn and prev and prev ~= build and st == "ok" then
			TS.Print("|cffffbf33" .. string.format(T.VER_BUILD_CHANGED, V.GameName(iface), prev, build, TS.VERSION) .. "|r")
		end
		cfg.lastBuild[key] = build
	end
end

TS:Listen("SUITE_READY", function()
	API.After(8, function() V:Check() end)
end, "CORE")
