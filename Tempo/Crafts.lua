-- Allegro - Tempo/Crafts.lua
-- Reutilizaciones largas de profesión (1.8): transmutaciones, Paño lunar, Salero... En los clientes donde duran
-- horas o días (Classic Era, TBC, Wrath y Forever) apunta cuándo vuelven a estar listas y avisa en el chat,
-- también de las de tus otros personajes.
--  * Se apunta al usarla: no hace falta una lista de recetas, vale para cualquier versión del juego.
--  * Lo compartido (las transmutaciones) sale una sola vez, con la última que hiciste.
local _, TS = ...; local ns = TS.Tempo
local API = TS.API

local Cr = {}
ns.Crafts = Cr

local FLAVORS = { VANILLA = true, TBC = true, WRATH = true, FOREVER = true }
local LONG = 10 * 3600 -- menos que esto no merece un aviso (la piedra de hogar y similares quedan fuera)
local FORGET = 14 * 86400 -- lista desde hace tanto: ese personaje ya no la usa

local es, en = TS.LOCALES.es, TS.LOCALES.en
for k, v in pairs({
	CR_READY = "Profesiones, ya puedes volver a hacer: %s.",
	CR_ITEM = "|cffffffff%s|r", CR_OTHER = "|cffffffff%s|r (%s)", CR_WAIT = "%s: en %s", CR_NOW = "%s: |cff40ff40lista|r",
	CR_NONE = "Aún no hay reutilizaciones de profesión apuntadas: se apuntan solas al usarlas (transmutar, Paño lunar...).",
	CR_NA = "En esta versión del juego no hay reutilizaciones largas de profesión que seguir.",
	CR_DAYS = "%d d %d h", CR_HOURS = "%d h %d min", CR_MINS = "%d min",
	OPT_LV_CRAFTS = "Avisar cuando una reutilización de profesión esté lista",
	OPT_LV_CRAFTS_D = "Transmutar, Paño lunar y otras de 10 horas o más, también las de tus otros personajes. Se apuntan al usarlas.",
	LP_CRAFTS_READY = "Profesiones, listas: %s", LP_CRAFTS_NEXT = "Profesiones: %s en %s",
}) do es[k] = v end
for k, v in pairs({
	CR_READY = "Professions, ready to craft again: %s.",
	CR_ITEM = "|cffffffff%s|r", CR_OTHER = "|cffffffff%s|r (%s)", CR_WAIT = "%s: in %s", CR_NOW = "%s: |cff40ff40ready|r",
	CR_NONE = "No profession cooldowns saved yet: they are saved when you use them (transmutes, Mooncloth...).",
	CR_NA = "There are no long profession cooldowns to track in this version of the game.",
	CR_DAYS = "%dd %dh", CR_HOURS = "%dh %dm", CR_MINS = "%dm",
	OPT_LV_CRAFTS = "Tell me when a profession cooldown is ready",
	OPT_LV_CRAFTS_D = "Transmutes, Mooncloth and others of 10 hours or more, on your other characters too. They are saved when you use them.",
	LP_CRAFTS_READY = "Professions, ready: %s", LP_CRAFTS_NEXT = "Professions: %s in %s",
}) do en[k] = v end

function Cr.Available() return FLAVORS[API.FLAVOR] == true end

local function On()
	local cfg = ns.db.leveling
	return cfg.enabled and cfg.crafts
end

local function Clock() return (_G.GetServerTime or _G.time)() end

local function Me()
	local id = API.Clean(API.Call(_G.UnitGUID, "player"))
	return type(id) == "string" and id or nil
end

-- Inicio y duración de la reutilización de un hechizo; nil si no hay o el juego no la deja leer
local function Cooldown(id)
	local CS, start, dur = _G.C_Spell, nil, nil
	if CS and CS.GetSpellCooldown then
		local info = API.Clean(API.Call(CS.GetSpellCooldown, id))
		if type(info) == "table" then start, dur = info.startTime, info.duration end
	else
		start, dur = API.Call(_G.GetSpellCooldown, id)
	end
	start, dur = API.Clean(start), API.Clean(dur)
	if type(start) == "number" and type(dur) == "number" and dur > 0 then return start, dur end
end

-- Apunta el hechizo que acabas de usar si tiene una reutilización larga
function Cr:Save(id)
	local start, dur = Cooldown(id)
	local key, name = Me(), API.Clean(API.SpellName(id))
	if not (start and dur >= LONG and key and type(name) == "string") then return false end
	local chars = ns.db.crafts
	local c = chars[key] or { list = {} }
	chars[key] = c
	c.name = API.Clean(API.Call(_G.UnitName, "player")) or c.name or "?"
	-- las que comparten reutilización con esta (misma hora de inicio y duración) se sustituyen
	for other in pairs(c.list) do
		local s, d = Cooldown(other)
		if s and math.abs(s - start) < 1 and math.abs(d - dur) < 1 then c.list[other] = nil end
	end
	-- recién usada: si el reloj del juego no cuadra, cuenta la duración entera
	local left = start + dur - API.Now()
	if left <= 0 or left > dur then left = dur end
	c.list[id] = { name = name, at = math.floor(Clock() + left) }
	self:Schedule()
	return true
end

-- { { name, who, mine, left, entry } }: primero las listas (left 0), luego las que antes acaban
function Cr:List()
	local out, now, me = {}, Clock(), Me()
	for key, c in pairs(ns.db.crafts) do
		for id, e in pairs(c.list) do
			if now - e.at > FORGET then
				c.list[id] = nil
			else
				out[#out + 1] = { name = e.name, who = c.name, mine = key == me, left = math.max(0, e.at - now), entry = e }
			end
		end
		if not next(c.list) then ns.db.crafts[key] = nil end
	end
	table.sort(out, function(a, b)
		if a.left ~= b.left then return a.left < b.left end
		if a.mine ~= b.mine then return a.mine end
		if a.who ~= b.who then return a.who < b.who end
		return a.name < b.name
	end)
	return out
end

local function Label(s, plain)
	local T = TS.L
	if plain then return s.mine and s.name or (s.name .. " (" .. s.who .. ")") end
	return string.format(s.mine and T.CR_ITEM or T.CR_OTHER, s.name, s.who)
end

local function Left(sec)
	local T = TS.L
	local m = math.ceil(sec / 60)
	if m >= 1440 then return string.format(T.CR_DAYS, math.floor(m / 1440), math.floor(m / 60) % 24) end
	if m >= 60 then return string.format(T.CR_HOURS, math.floor(m / 60), m % 60) end
	return string.format(T.CR_MINS, m)
end

-- Una línea para la página Subida: las listas o, si no hay, la próxima. Segundo valor: true si hay listas.
function Cr:Line()
	if not (On() and Cr.Available()) then return nil end
	local T, list, ready = TS.L, self:List(), {}
	for _, s in ipairs(list) do
		if s.left == 0 then ready[#ready + 1] = Label(s, true) end
	end
	if #ready > 0 then return string.format(T.LP_CRAFTS_READY, table.concat(ready, ", ")), true end
	if list[1] then return string.format(T.LP_CRAFTS_NEXT, Label(list[1], true), Left(list[1].left)), false end
end

function Cr:Print()
	local T = TS.L
	if not Cr.Available() then return TS.Print(T.CR_NA) end
	local list = self:List()
	if #list == 0 then return TS.Print(T.CR_NONE) end
	for _, s in ipairs(list) do
		TS.Print(string.format(s.left == 0 and T.CR_NOW or T.CR_WAIT, Label(s), Left(s.left)))
	end
end

-- Avisa una vez de cada una; las de otro personaje, otra vez más cuando entras con él
function Cr:Check()
	if not (On() and Cr.Available()) then return false end
	local new = {}
	for _, s in ipairs(self:List()) do
		local flag = s.mine and "toldMe" or "told"
		if s.left == 0 and not s.entry[flag] and not (flag == "told" and s.entry.toldMe) then
			s.entry[flag] = true
			new[#new + 1] = Label(s)
		end
	end
	if #new > 0 then TS.Print(string.format(TS.L.CR_READY, table.concat(new, ", "))) end
	return #new > 0
end

-- Programa el aviso de la próxima que acabe en esta sesión
local token = 0
function Cr:Schedule()
	token = token + 1
	local mine, wait = token, nil
	for _, s in ipairs(self:List()) do
		if s.left > 0 then wait = s.left break end
	end
	if not wait then return end
	API.After(wait + 1, function()
		if mine ~= token then return end
		Cr:Check()
		TS:Send("LEVELING_CHANGED")
		Cr:Schedule()
	end)
end

function Cr:OnLogin()
	if not Cr.Available() then return end
	TS.Events:Register("UNIT_SPELLCAST_SUCCEEDED", function(_, unit, _, id)
		if API.Clean(unit) ~= "player" then return end
		id = API.Clean(id)
		if type(id) ~= "number" or API.InCombat() then return end
		-- el juego pone la reutilización un momento después de fabricar
		API.After(1, function()
			if Cr:Save(id) then TS:Send("LEVELING_CHANGED") end
		end)
	end, "TEMPO")
	API.After(15, function()
		Cr:Check()
		Cr:Schedule()
	end)
end
