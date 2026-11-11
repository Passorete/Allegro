-- Tempo Suite - Guides/Guide.lua
-- Módulo de guías de subida de nivel: registro de guías, cabeceras y filtros.
--
-- Las guías se escriben en un formato de texto por pasos (ver Guides/Content/LICENSE.txt).
-- Este archivo solo guarda cada guía (comprimida, ver Pack.lua) y lee su cabecera; los pasos se
-- descomprimen e interpretan al elegir la guía (Parser.lua). Las guías que no son para tu
-- facción, raza, clase o versión del juego no se guardan.
local _, TS = ...
local API = TS.API
local G = TS.Guide

-- Idioma de las guías: se decide al cargar el addon (antes que las variables guardadas),
-- porque cada archivo de guía comprueba este valor para no cargar el idioma que no se usa.
do
	local loc = GetLocale and GetLocale() or "enUS"
	G.lang = (loc == "esES" or loc == "esMX") and "es" or "en"
end

G.guides = {}     -- clave -> guía (cabecera + texto)
G.list = {}       -- guías en orden de registro
G.count = 0

---------------------------------------------------------------------------
-- Jugador y versión del juego (para los filtros "<< Horde Warrior", "#tbc"...)
---------------------------------------------------------------------------
local GAME_TAG = {
	VANILLA = "CLASSIC", TBC = "TBC", WRATH = "WOTLK", CATA = "CATA", MISTS = "MOP",
	RETAIL = "RETAIL", FOREVER = "FOREVER",
}
G.GAME = GAME_TAG[API.FLAVOR] or "CLASSIC"

-- etiquetas de versión que pueden llevar las guías y los pasos
local GAME_TAGS = {
	classic = "CLASSIC", era = "CLASSIC", som = "SOM", tbc = "TBC", wotlk = "WOTLK", cata = "CATA",
	mop = "MOP", retail = "RETAIL", df = "RETAIL", forever = "FOREVER",
}
G.GAME_TAGS = GAME_TAGS

local player = {}
G.player = player

function G:RefreshPlayer()
	local _, classFile = UnitClass("player")
	local _, raceFile = UnitRace("player")
	player.class = classFile and classFile:upper() or "WARRIOR"
	player.race = raceFile or "Human"
	player.faction = UnitFactionGroup("player") or "Neutral"
	player.level = UnitLevel("player") or 1
	player.sex = UnitSex and UnitSex("player") or 2
	player.locale = GetLocale and GetLocale() or "enUS"
	-- Temporada: 2 = Season of Discovery (algunas guías tienen pasos solo para ella)
	local season = 0
	if C_Seasons and C_Seasons.GetActiveSeason then
		season = tonumber(API.Call(C_Seasons.GetActiveSeason)) or 0
	end
	player.season = season
	player.hardcore = API.IsHardcore() or season == 3
end

---------------------------------------------------------------------------
-- Filtros: "Orc Warrior/Troll Warrior", "!Orc !Troll", "(Orc/Troll) !Warrior", "Horde 20"
-- "/" separa alternativas (basta una), los espacios unen condiciones (todas),
-- "!" niega y los paréntesis agrupan. Un número es "nivel mayor o igual".
---------------------------------------------------------------------------
local RACE_ALIAS = { UNDEAD = "SCOURGE", NIGHTELF = "NIGHTELF", BLOODELF = "BLOODELF" }

local function Token(tok)
	local up = tok:upper()
	up = RACE_ALIAS[up] or up
	local n = tonumber(tok)
	if n then return (player.level or 1) >= n end
	if not player.class then G:RefreshPlayer() end
	if up == player.class or up == player.race:upper() or up == player.faction:upper() then return true end
	if up == "DK" then return player.class == "DEATHKNIGHT" end
	if up == "MALE" then return player.sex == 2 end
	if up == "FEMALE" then return player.sex == 3 end
	if up == "SOD" then return player.season == 2 end
	if up == G.GAME or (up == "DF" and G.GAME == "RETAIL") then return true end
	if tok == player.locale then return true end
	return false
end

local Eval
local function EvalAnd(text)
	for tok in text:gmatch("%S+") do
		local neg = tok:sub(1, 1) == "!"
		if neg then tok = tok:sub(2) end
		local v
		if tok == "@TRUE" then v = true elseif tok == "@FALSE" then v = false else v = Token(tok) end
		if v == neg then return false end
	end
	return true
end

Eval = function(text)
	-- primero los paréntesis (de dentro afuera)
	text = text:gsub("(!?)%(([^()]*)%)", function(neg, inner)
		local v = Eval(inner)
		if neg == "!" then v = not v end
		return v and " @TRUE " or " @FALSE "
	end)
	for alt in text:gmatch("[^/]+") do
		if EvalAnd(alt) then return true end
	end
	return false
end

local cache = {}
function G.Applies(expr)
	if not expr or expr == "" then return true end
	local v = cache[expr]
	if v == nil then
		v = Eval(expr)
		-- los filtros con nivel cambian al subir de nivel: no se guardan
		if not expr:find("%d") then cache[expr] = v end
	end
	return v
end

-- Sube cada vez que cambian los filtros o los pasos a la vista: los cálculos guardados por paso
-- (puntos del mapa) se rehacen solo entonces.
G.viewVersion = 0

function G:ResetFilterCache()
	wipe(cache)
	G.viewVersion = G.viewVersion + 1
end

-- Separa "texto << filtro" en (texto, filtro)
function G.SplitFilter(line)
	local body, filter = line:match("^(.-)%s*<<%s*(.-)%s*$")
	if body then return body, filter end
	return line, nil
end

---------------------------------------------------------------------------
-- Registro
---------------------------------------------------------------------------
local function Trim(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end
G.Trim = Trim

-- quita los comentarios "-- ..." del final de una línea
local function StripComment(line)
	if line:sub(1, 2) == "--" then return "" end
	return (line:gsub("%s%-%-.*$", ""))
end
G.StripComment = StripComment

-- Lee la cabecera (lo que va antes del primer "step")
local function ParseHeader(text)
	local h = { tags = {}, filters = {}, nexts = {}, displayNames = {}, defaultFor = {} }
	for raw in text:gmatch("[^\r\n]+") do
		local line = Trim(StripComment(raw))
		if line:match("^step") then break end
		if line ~= "" then
			if line:sub(1, 2) == "<<" then
				h.filters[#h.filters + 1] = Trim(line:sub(3))
			elseif line:sub(1, 1) == "#" then
				local key, rest = line:match("^#(%S+)%s*(.-)$")
				if key then
					key = key:lower()
					local value, filter = G.SplitFilter(rest or "")
					if key == "name" then h.name = value
					elseif key == "displayname" then h.displayNames[#h.displayNames + 1] = { value, filter }
					elseif key == "group" then h.group = value
					elseif key == "subgroup" then h.subgroup = value
					elseif key == "next" then h.nexts[#h.nexts + 1] = { value, filter }
					elseif key == "defaultfor" then h.defaultFor[#h.defaultFor + 1] = value
					elseif key == "version" then h.version = tonumber(value)
					elseif key == "xprate" then h.xprate = value
					elseif key == "season" then h.season = tonumber(value)
					else h.tags[key] = value ~= "" and value or true end
				end
			end
		end
	end
	return h
end
G.ParseHeader = ParseHeader

-- Lo que no cambia en todo el juego (facción, raza y clase) se decide al cargar: así las guías
-- que no son para este personaje no ocupan memoria.
local STATIC = {}
for tok in ([[ALLIANCE HORDE WARRIOR PALADIN HUNTER ROGUE PRIEST DEATHKNIGHT DK SHAMAN MAGE WARLOCK
	MONK DRUID DEMONHUNTER EVOKER HUMAN ORC DWARF NIGHTELF SCOURGE UNDEAD TAUREN GNOME TROLL GOBLIN
	BLOODELF DRAENEI WORGEN PANDAREN DRACTHYR]]):gmatch("%S+") do
	STATIC[tok] = true
end

local function StaticOnly(expr)
	for tok in expr:gsub("[()!/]", " "):gmatch("%S+") do
		if not STATIC[tok:upper()] then return false end
	end
	return true
end

local known -- ¿el juego ya sabe la facción, raza y clase? (se mira una vez al cargar)
local function PlayerKnown()
	if known == nil then
		local ok, class, race, faction = pcall(function()
			return select(2, UnitClass("player")), select(2, UnitRace("player")), UnitFactionGroup("player")
		end)
		known = ok and class ~= nil and race ~= nil and (faction == "Alliance" or faction == "Horde") or false
		if known then G:RefreshPlayer() end
	end
	return known
end

local function Keep(h)
	if not G.GameOk(h.tags) then return false end
	if not PlayerKnown() then return true end
	for _, f in ipairs(h.filters) do
		if StaticOnly(f) and not Eval(f) then return false end
	end
	return true
end

local function Store(self, h)
	if not h.name or not Keep(h) then return nil end
	h.group = h.group or "Otras guías"
	h.key = h.group .. "\\" .. h.name
	if not self.guides[h.key] then
		self.list[#self.list + 1] = h
		self.count = self.count + 1
	else
		-- la misma guía otra vez (otra variante): se queda la última
		for i, g in ipairs(self.list) do if g.key == h.key then self.list[i] = h break end end
	end
	self.guides[h.key] = h
	return h
end

-- Guía en texto normal (pruebas, guías propias)
function G:Register(text)
	if type(text) ~= "string" then return end
	local h = ParseHeader(text)
	h.text = text
	return Store(self, h)
end

-- Guía de Guides/Content: cabecera en texto normal y pasos comprimidos
function G:Add(header, packed)
	if type(header) ~= "string" or type(packed) ~= "string" then return end
	local h = ParseHeader(header)
	h.packed = packed
	return Store(self, h)
end

-- Texto de los pasos (se descomprime cada vez: solo se usa al elegir la guía)
function G.Text(h)
	return h.text or G.Unpack(h.packed)
end

-- Una clave guardada que ya no existe porque la guía cambió de grupo: se busca la guía cuya clave
-- ("Grupo\\Nombre") es el final de la antigua.
function G:ResolveKey(key)
	if type(key) ~= "string" or self.guides[key] then return key end
	local best
	for k in pairs(self.guides) do
		local n = #k
		if n < #key and key:sub(-n) == k and key:sub(-n - 1, -n - 1):find("%s") and (not best or n > #best) then
			best = k
		end
	end
	return best
end

-- Ritmo de experiencia que se supone (las guías tienen variantes para ritmos x1.5 o x2)
local function XPRateOk(spec)
	if not spec then return true end
	local rate = (G.db and G.db.xprate) or 1
	local op, n = spec:match("^([<>]?)%s*([%d%.]+)")
	n = tonumber(n)
	if not n then return true end
	if op == "<" then return rate < n end
	if op == ">" then return rate > n end
	return rate == n
end
G.XPRateOk = XPRateOk

-- ¿Las etiquetas de versión (#classic #tbc...) incluyen esta versión del juego?
local function GameOk(tags)
	local any = false
	for tag in pairs(tags) do
		local game = GAME_TAGS[tag]
		if game then
			any = true
			if game == G.GAME then return true end
		end
	end
	return not any
end
G.GameOk = GameOk

-- ¿Esta guía sirve para este personaje?
function G:Available(h)
	if not GameOk(h.tags) then return false end
	if not XPRateOk(h.xprate) then return false end
	if h.season and h.season ~= (player.season == 2 and 2 or 0) then return false end
	for _, f in ipairs(h.filters) do
		if not G.Applies(f) then return false end
	end
	return true
end

-- Primer valor de una lista { valor, filtro } cuyo filtro se cumple
local function Pick(list)
	for _, e in ipairs(list) do
		if G.Applies(e[2]) then return e[1] end
	end
end

function G:DisplayName(h)
	return Pick(h.displayNames) or h.name
end

function G:NextName(h)
	return Pick(h.nexts)
end

-- Niveles de una guía a partir del nombre ("12-17 The Barrens" -> 12, 17)
function G:LevelRange(h)
	local a, b = self:DisplayName(h):match("^(%d+)%s*%-%s*(%d+)")
	return tonumber(a), tonumber(b)
end

-- ¿Es la guía recomendada para tu raza/clase?
function G:IsDefaultFor(h)
	for _, f in ipairs(h.defaultFor) do
		if G.Applies(f) then return true end
	end
	return false
end

-- Busca la guía siguiente: "#next 6-10 Durotar" (mismo grupo) o "#next Grupo\Nombre"
function G:FindNext(h)
	local nextName = self:NextName(h)
	if not nextName then return nil end
	local g = self.guides[nextName] or self.guides[h.group .. "\\" .. nextName]
	if g then return g end
	-- el nombre puede venir sin grupo y estar en otro grupo
	for _, other in ipairs(self.list) do
		if other.name == nextName and self:Available(other) then return other end
	end
	return nil
end

-- Guías disponibles agrupadas: { { group = "Horda 1-22", guides = { ... } }, ... }
function G:Catalog()
	local groups, byName = {}, {}
	for _, h in ipairs(self.list) do
		if self:Available(h) then
			local grp = byName[h.group]
			if not grp then
				grp = { group = h.group, guides = {} }
				byName[h.group] = grp
				groups[#groups + 1] = grp
			end
			grp.guides[#grp.guides + 1] = h
		end
	end
	for _, grp in ipairs(groups) do
		table.sort(grp.guides, function(a, b)
			local la = self:LevelRange(a) or 0
			local lb = self:LevelRange(b) or 0
			if la ~= lb then return la < lb end
			return self:DisplayName(a) < self:DisplayName(b)
		end)
	end
	return groups
end

-- Guía recomendada para empezar: la de tu raza y nivel (la de subida rápida antes que la de
-- supervivencia, salvo en Hardcore)
function G:Suggest()
	local level = player.level or 1
	local best, bestScore
	for _, h in ipairs(self.list) do
		local lo, hi = self:LevelRange(h)
		-- las guías de niveles que ya has pasado no se recomiendan
		if self:Available(h) and not (hi and level >= hi) then
			local score = 0
			if lo and hi and level >= lo and level < hi then score = score + 10 end
			if self:IsDefaultFor(h) then score = score + 5 end
			local survival = h.tags.hardcore ~= nil
			if survival == (player.hardcore and true or false) then score = score + 3
			elseif survival then score = score - 2 end
			if lo and level < lo then score = score - (lo - level) end
			if score > 0 and (not bestScore or score > bestScore) then best, bestScore = h, score end
		end
	end
	return best
end
