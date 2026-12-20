-- Allegro - Core/Init.lua
-- Espacio de nombres de la suite, registro de módulos, variables guardadas y utilidades comunes.
-- Cada módulo vive en su propio sub-espacio para que los nombres de GearAdvisor y Quest Radar
-- nunca choquen: TS.GA (GearAdvisor), TS.QR (Quest Radar) y TS.Tempo (motor Tempo).
local ADDON_NAME, TS = ...
local function Tr(s) return TS.T(s) end -- 2.0.0: textos en inglés (Locales/); TS.T se define más abajo
local API = TS.API

_G.Allegro = TS
TS.NAME = ADDON_NAME
TS.TITLE = "Allegro"
TS.VERSION = (API.GetAddOnMetadata and API.Call(API.GetAddOnMetadata, ADDON_NAME, "Version")) or "1.0.0"
TS.FLAVOR = API.FLAVOR
TS.MEDIA = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Media\\"
TS.COLOR = "ffE9B520" -- dorado de la suite (mismo acento que Quest Radar)

-- Sub-espacios de nombres: los archivos de cada módulo empiezan con
--   local _, TS = ...; local ns = TS.GA   (o TS.QR / TS.Tempo)
TS.GA = {}
TS.QR = {}
TS.Tempo = {}
TS.DG = {}  -- Dungeon Guide (solo en los clientes cuyo TOC carga sus archivos)

---------------------------------------------------------------------------
-- Módulos
---------------------------------------------------------------------------
-- key -> { title, standalone (addon suelto equivalente), sv (clave en las variables guardadas) }
TS.MODULES = {
	GA = { key = "GA", title = "GearAdvisor", standalone = "GearAdvisor", sv = "ga",
		svGlobals = { "GearAdvisorDB", "GearAdvisorCharDB" } },
	QR = { key = "QR", title = "Quest Radar", standalone = "QuestRadar", sv = "qr",
		svGlobals = { "QuestRadarDB", "QuestRadarCharDB" } },
	TEMPO = { key = "TEMPO", title = "Metronome", sv = "tempo" },
}
TS.MODULE_ORDER = { "GA", "QR", "TEMPO" }
TS.conflicts = {}   -- key -> nombre del addon suelto que también está cargado
TS.disabled = {}    -- key -> motivo ("user" | "conflict")

function TS:IsActive(key)
	return self.disabled[key] == nil
end

---------------------------------------------------------------------------
-- Utilidades
---------------------------------------------------------------------------
function TS.Print(msg, ...)
	local parts = { tostring(msg) }
	for i = 1, select("#", ...) do parts[#parts + 1] = tostring((select(i, ...))) end
	local frame = _G.DEFAULT_CHAT_FRAME
	local text = "|c" .. TS.COLOR .. "Allegro|r: " .. table.concat(parts, " ")
	if frame and frame.AddMessage then frame:AddMessage(text) else print(text) end
end

-- Mayúsculas que también cambian las letras con tilde (string.upper solo cambia a-z:
-- "Predicción" saldría "PREDICCIóN"). Vale para á é í ó ú ñ ü ç y demás letras latinas.
local function upAccent(b)
	if b ~= "\183" then return "\195" .. string.char(b:byte() - 32) end -- \195\183 es ÷
end
function TS.Upper(s)
	return (tostring(s or ""):upper():gsub("\195([\160-\190])", upAccent))
end

---------------------------------------------------------------------------
-- Registro de errores de la suite
-- Un fallo dentro de la suite no debe abrir la ventana de error de Lua del
-- juego una y otra vez: se guarda (AllegroDB.errors, un apunte por error
-- distinto con las veces que ha pasado) y se avisa una sola vez por sesión en
-- el chat. /allegro errores los muestra y /allegro errores borrar los limpia.
---------------------------------------------------------------------------
local MAX_ERRORS = 40       -- errores distintos guardados
local MAX_CHAT = 3          -- avisos en el chat por sesión
local pendingErrors = {}    -- antes de cargar las variables guardadas
local warnedErrors, chatWarnings = {}, 0

local function ErrorStore()
	local db = _G.AllegroDB
	if type(db) ~= "table" then return pendingErrors end
	if type(db.errors) ~= "table" then db.errors = {} end
	if #pendingErrors > 0 then
		local pend = pendingErrors
		pendingErrors = {}
		for _, e in ipairs(pend) do table.insert(db.errors, e) end
	end
	return db.errors
end

-- owner = "GA" | "QR" | "TEMPO" | "DG" | "CORE"; where = evento o mensaje en el que pasó
function TS.ReportError(owner, err, where)
	local msg = tostring(err or "?")
	-- La primera línea identifica el error; los números de tabla cambian entre sesiones
	local key = (owner or "?") .. ":" .. (msg:match("^[^\n]*") or msg):gsub("0x%x+", "0x")
	local list = ErrorStore()
	local now = time and time() or 0
	local found
	for _, e in ipairs(list) do
		if e.key == key then found = e break end
	end
	if found then
		found.n = (found.n or 1) + 1
		found.last = now
		found.where = where and tostring(where) or found.where
		found.version = TS.VERSION
	else
		table.insert(list, { key = key, owner = owner, msg = msg:sub(1, 600), where = where and tostring(where) or nil,
			n = 1, first = now, last = now, version = TS.VERSION })
		while #list > MAX_ERRORS do table.remove(list, 1) end
	end
	if TS.debug then
		TS.Print("|cffff3030error|r", owner, where, msg)
	elseif not warnedErrors[key] and chatWarnings < MAX_CHAT then
		warnedErrors[key] = true
		chatWarnings = chatWarnings + 1
		TS.Print((Tr("|cffff8040fallo interno en %s|r (no se abre la ventana de error del juego). ") ..
			Tr("Escribe |cffE9B520/allegro errors|r para verlo.")):format(owner or "?"))
	end
end

function TS.GetErrors()
	return ErrorStore()
end

function TS.ClearErrors()
	local list = ErrorStore()
	for i = #list, 1, -1 do list[i] = nil end
	warnedErrors, chatWarnings = {}, 0
end

-- Llama a fn protegida; si falla lo apunta en el registro (y devuelve false)
function TS.SafeCall(owner, where, fn, ...)
	local ok, err = pcall(fn, ...)
	if not ok then TS.ReportError(owner, err, where) end
	return ok, err
end

---------------------------------------------------------------------------
-- Medición de rendimiento (/allegro rendimiento): mientras dura, cada manejador
-- de eventos, mensaje y script periódico suma su tiempo a su módulo. Solo se
-- mide el nivel de arriba (lo que se llama desde dentro ya cuenta en él).
---------------------------------------------------------------------------
local profileClock = _G.debugprofilestop
local profileDepth = 0

local function profileDone(owner, what, t0, ...)
	local ms = profileClock() - t0
	profileDepth = 0
	local prof = TS.profiling
	if prof then
		owner = tostring(owner or "?")
		local o = prof.owners[owner] or { ms = 0, n = 0 }
		o.ms, o.n = o.ms + ms, o.n + 1
		prof.owners[owner] = o
		local key = owner .. " · " .. tostring(what or "?")
		local e = prof.items[key] or { ms = 0, n = 0, max = 0 }
		e.ms, e.n = e.ms + ms, e.n + 1
		if ms > e.max then e.max = ms end
		prof.items[key] = e
	end
	return ...
end

-- Llama a fn(...) protegida (devuelve lo mismo que pcall) y, si hay una medición en marcha, suma su tiempo
function TS.ProfiledCall(owner, what, fn, ...)
	if not TS.profiling or profileDepth > 0 or not profileClock then return pcall(fn, ...) end
	profileDepth = 1
	local t0 = profileClock()
	return profileDone(owner, what, t0, pcall(fn, ...))
end

local PROFILE_NAMES = { GA = "GearAdvisor", QR = "Quest Radar", TEMPO = "Metronome", DG = "Mazmorras", CORE = "Núcleo" }

-- Informe de la medición: tiempo por módulo, lo que más gasta, memoria y errores
function TS.ProfileReport(prof)
	prof = prof or TS.profiling
	if not prof then return end
	TS.profiling = nil
	if prof.frame then prof.frame:SetScript("OnUpdate", nil) end
	local elapsed = math.max(0.001, API.Now() - prof.start)
	local owners, total = {}, 0
	for k, o in pairs(prof.owners) do
		owners[#owners + 1] = { k = k, ms = o.ms, n = o.n }
		total = total + o.ms
	end
	table.sort(owners, function(a, b) return a.ms > b.ms end)
	local perSec = total / elapsed
	local verdict = (perSec < 1 and Tr("|cff57e06amuy ligero|r")) or (perSec < 5 and Tr("|cff57e06aligero|r"))
		or (perSec < 15 and "|cffffd100normal|r") or Tr("|cffff5050pesado: copia este informe y mándamelo|r")
	TS.Print((Tr("rendimiento en %.0f s: %.1f ms de CPU (%.2f ms por segundo, %s) · %.0f FPS de media")):format(
		elapsed, total, perSec, verdict, prof.frames / elapsed))
	for _, o in ipairs(owners) do
		TS.Print((Tr("  %s: %.1f ms (%.2f ms/s, %d llamadas)")):format(Tr(PROFILE_NAMES[o.k] or o.k), o.ms, o.ms / elapsed, o.n))
	end
	local items = {}
	for k, e in pairs(prof.items) do items[#items + 1] = { k = k, ms = e.ms, n = e.n, max = e.max } end
	table.sort(items, function(a, b) return a.ms > b.ms end)
	if #items > 0 then TS.Print(Tr("  lo que más gasta:")) end
	for i = 1, math.min(6, #items) do
		local e = items[i]
		local own, what = e.k:match("^(.-) · (.*)$")
		local label = own and (Tr(PROFILE_NAMES[own] or own) .. " · " .. TS.TData(what)) or e.k
		TS.Print((Tr("    %s: %.1f ms en %d veces (máx. %.2f ms)")):format(label, e.ms, e.n, e.max))
	end
	if _G.UpdateAddOnMemoryUsage and _G.GetAddOnMemoryUsage then
		pcall(_G.UpdateAddOnMemoryUsage)
		local ok, kb = pcall(_G.GetAddOnMemoryUsage, TS.NAME)
		if ok and type(kb) == "number" then TS.Print((Tr("  memoria: %.1f MB")):format(kb / 1024)) end
	end
	local maps = TS.DG and TS.DG.Maps
	if maps and maps.Loaded then
		local n, t = maps.Loaded()
		TS.Print((Tr("  mapas de mazmorras en memoria: %d de %d (se cargan al abrirlos)")):format(n, t))
	end
	local nErr = #TS.GetErrors()
	TS.Print((Tr("  errores apuntados: %d%s")):format(nErr, nErr > 0 and Tr(" (|cffE9B520/allegro errors|r)") or ""))
	TS.lastProfile = { perSec = perSec, total = total, when = time and time() or 0 }
	return { total = total, perSec = perSec, owners = owners, items = items }
end

-- Empieza a medir durante `seconds` segundos (5-300; 30 si no se dice)
function TS.StartProfiling(seconds)
	if TS.profiling then TS.Print(Tr("ya hay una medición en marcha.")) return false end
	if not profileClock then TS.Print(Tr("este cliente no deja medir tiempos.")) return false end
	seconds = math.max(5, math.min(300, tonumber(seconds) or 30))
	local prof = { owners = {}, items = {}, start = API.Now(), seconds = seconds, frames = 0 }
	prof.frame = TS.profileFrame or CreateFrame("Frame")
	TS.profileFrame = prof.frame
	prof.frame:SetScript("OnUpdate", function() prof.frames = prof.frames + 1 end)
	TS.profiling = prof
	TS.Print((Tr("midiendo el rendimiento %d s: juega con normalidad y espera el informe en el chat.")):format(seconds))
	API.After(seconds, function()
		if TS.profiling == prof then TS.ProfileReport(prof) end
	end)
	return true
end

-- Envuelve un script periódico (OnUpdate, ticker): tras varios fallos seguidos
-- se detiene solo, para no repetir el error cada fotograma.
function TS.GuardScript(owner, where, fn, maxFails)
	local fails, stopped = 0, false
	maxFails = maxFails or 5
	return function(...)
		if stopped then return end
		local ok, err = TS.ProfiledCall(owner, where, fn, ...)
		if ok then
			fails = 0
		else
			fails = fails + 1
			TS.ReportError(owner, err, where)
			if fails >= maxFails then
				stopped = true
				TS.ReportError(owner, Tr("detenido tras ") .. maxFails .. Tr(" fallos seguidos"), where)
			end
		end
	end
end

function TS.DeepCopy(t, seen)
	if type(t) ~= "table" then return t end
	seen = seen or {}
	if seen[t] then return seen[t] end
	local r = {}
	seen[t] = r
	for k, v in pairs(t) do r[TS.DeepCopy(k, seen)] = TS.DeepCopy(v, seen) end
	return r
end

-- Copia los valores por defecto que falten (sin pisar los del jugador)
function TS.ApplyDefaults(db, defaults)
	for k, v in pairs(defaults) do
		if type(v) == "table" then
			if type(db[k]) ~= "table" then db[k] = {} end
			TS.ApplyDefaults(db[k], v)
		elseif db[k] == nil then
			db[k] = v
		end
	end
	return db
end

function TS.Clamp(x, lo, hi)
	if x < lo then return lo end
	if x > hi then return hi end
	return x
end

-- 75 -> "1:15"
function TS.FormatTime(sec)
	sec = math.max(0, math.floor((sec or 0) + 0.5))
	if sec >= 3600 then
		return string.format("%d:%02d:%02d", math.floor(sec / 3600), math.floor(sec / 60) % 60, sec % 60)
	end
	return string.format("%d:%02d", math.floor(sec / 60), sec % 60)
end

-- Dinero legible: con iconos si el cliente los da; si no, "3o 45p 12c"
function TS.Money(copper)
	copper = math.floor(tonumber(copper) or 0)
	if _G.GetCoinTextureString then
		local ok, text = pcall(_G.GetCoinTextureString, copper)
		if ok and type(text) == "string" and text ~= "" then return text end
	end
	local g, sv, c = math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100
	if g > 0 then return string.format(Tr("%do %dp"), g, sv) end
	if sv > 0 then return string.format(Tr("%dp %dc"), sv, c) end
	return string.format("%dc", c)
end

-- Modo de la suite: "simple" (lo justo, en lenguaje llano) o "advanced" (todos los números y opciones)
function TS.Advanced()
	return TS.db and TS.db.suite and TS.db.suite.mode == "advanced"
end

-- Define una función global solo si nadie la ha definido antes. Si el addon suelto
-- (GearAdvisor o Quest Radar) también está cargado, sus globales se respetan.
function TS.DefineGlobal(name, fn)
	if _G[name] == nil then
		_G[name] = fn
		return true
	end
	return false
end

---------------------------------------------------------------------------
-- Variables guardadas
---------------------------------------------------------------------------
-- AllegroDB      = { ga = {...}, qr = {...}, tempo = {...}, suite = {...}, rewards = {...} }
-- AllegroCharDB  = { ga = {...}, qr = {...}, tempo = {...} }
TS.SUITE_DEFAULTS = {
	modules = { GA = true, QR = true, TEMPO = true },
	lang = nil, -- nil = el de GearAdvisor o, sin él, el del juego (2.0.0: inglés salvo cliente en español)
	welcomed = false,
	minimap = { hide = false, angle = 218 },
	mode = "simple",
	versionCheck = true,
	wowheadHint = true,
	shell = { enabled = true, page = "HOME", scale = 1 }, -- ventana única
}

function TS:InitSavedVariables()
	if self.svReady then return end
	AllegroDB = type(AllegroDB) == "table" and AllegroDB or {}
	AllegroCharDB = type(AllegroCharDB) == "table" and AllegroCharDB or {}
	local acct, char = AllegroDB, AllegroCharDB
	acct.migrated = acct.migrated or {}
	char.migrated = char.migrated or {}
	-- Migración desde los addons sueltos: si siguen activos en esta sesión, sus variables
	-- guardadas están cargadas y se copian (una sola vez por cuenta y por personaje).
	for _, key in ipairs(self.MODULE_ORDER) do
		local m = self.MODULES[key]
		if m.svGlobals then
			local accountData, charData = _G[m.svGlobals[1]], _G[m.svGlobals[2]]
			if acct[m.sv] == nil and type(accountData) == "table" then
				acct[m.sv] = TS.DeepCopy(accountData)
				acct.migrated[m.sv] = time and time() or true
			end
			if char[m.sv] == nil and type(charData) == "table" then
				char[m.sv] = TS.DeepCopy(charData)
				char.migrated[m.sv] = time and time() or true
			end
		end
	end
	-- 3.5: ya no hay módulo de guías; se borran sus datos guardados
	acct.guide, char.guide = nil, nil
	if type(acct.suite) == "table" and type(acct.suite.modules) == "table" then acct.suite.modules.GUIDE = nil end
	acct.suite = TS.ApplyDefaults(type(acct.suite) == "table" and acct.suite or {}, self.SUITE_DEFAULTS)
	self.db, self.charDB = acct, char
	self.svReady = true
end

-- Tablas de un módulo (cuenta, personaje). Se crean vacías si no existen.
function TS:ModuleDB(svKey)
	if not self.svReady then self:InitSavedVariables() end
	if type(self.db[svKey]) ~= "table" then self.db[svKey] = {} end
	if type(self.charDB[svKey]) ~= "table" then self.charDB[svKey] = {} end
	return self.db[svKey], self.charDB[svKey]
end

-- Vacía la tabla de cuenta de un módulo (para "restablecer") y la devuelve
function TS:ResetModuleDB(svKey)
	if not self.svReady then self:InitSavedVariables() end
	self.db[svKey] = {}
	return self.db[svKey]
end

---------------------------------------------------------------------------
-- Activación de módulos (por el jugador o por conflicto con el addon suelto)
---------------------------------------------------------------------------
function TS:ResolveModules()
	local wanted = self.db and self.db.suite and self.db.suite.modules or {}
	for _, key in ipairs(self.MODULE_ORDER) do
		local m = self.MODULES[key]
		if m.standalone and API.AddOnLoaded(m.standalone) then
			self.conflicts[key] = m.standalone
			self.disabled[key] = "conflict"
		elseif wanted[key] == false then
			self.disabled[key] = "user"
		end
		if self.disabled[key] and self.Events then self.Events:SetMuted(key, true) end
	end
end

function TS:SetModuleWanted(key, on)
	if not (self.db and self.db.suite) then return end
	self.db.suite.modules[key] = on and true or false
end

function TS:ModuleOffMessage(key)
	local m = self.MODULES[key]
	local why = self.disabled[key]
	if why == "conflict" then
		TS.Print(string.format(TS.L.MODULE_CONFLICT_SHORT, m.title, m.standalone))
	else
		TS.Print(string.format(TS.L.MODULE_OFF, m.title))
	end
end

---------------------------------------------------------------------------
-- Textos de la suite (Tempo y el núcleo). GearAdvisor y Quest Radar tienen los suyos.
---------------------------------------------------------------------------
TS.LOCALES = { es = {}, en = {} }
TS.L = TS.LOCALES.es

-- 2.0.0: el inglés es el idioma principal y el español el segundo. Sin elegir idioma, el del juego: español si el
-- cliente está en español, inglés en todos los demás.
function TS.DefaultLanguage()
	local loc = API.Call(_G.GetLocale)
	if type(loc) == "string" and loc:sub(1, 2) == "es" then return "es" end
	return "en"
end

-- 2.0.0: textos sueltos (los que no están en las tablas de Locales.lua): el texto en español es la clave de TS.EN,
-- que trae su traducción (Locales/*.lua). En español se enseña tal cual; lo que falte en inglés, también.
TS.EN = {}
TS.missingEN = {}
function TS.T(s)
	if TS.lang ~= "en" or type(s) ~= "string" then return s end
	local en = TS.EN[s]
	if en then return en end
	TS.missingEN[s] = true
	return s
end

-- Textos de los datos (consejos de mazmorras, rotaciones, talentos...): con Allegro en inglés se traducen una
-- vez, en la propia tabla, al cargar (SUITE_LOADED). fields dice qué campos son texto visible: true = la cadena
-- (o, si es una tabla, se entra en ella), "list" = las cadenas de esa lista, false = no se toca (nombres que
-- sirven para reconocer cosas del juego). Lo que no está en fields se recorre si es una tabla.
local SPANISH_WORDS = { " de ", " la ", " el ", " los ", " las ", " del ", " y ", " con ", " para ", " que ",
	" en ", " por ", " sin ", " tu ", " se ", " al " }
local function looksSpanish(s)
	if s:find("[\194\195]") then return true end -- á é í ó ú ñ ¿ ¡ ...
	local p = " " .. s:lower() .. " "
	for _, w in ipairs(SPANISH_WORDS) do if p:find(w, 1, true) then return true end end
	return false
end
-- como TS.T, pero solo apunta como «sin traducir» lo que parece español (los datos llevan nombres en inglés)
function TS.TData(s)
	if TS.lang ~= "en" or type(s) ~= "string" then return s end
	local en = TS.EN[s]
	if en then return en end
	if looksSpanish(s) then TS.missingEN[s] = true end
	return s
end

function TS.TranslateFields(t, fields, tr, seen)
	if TS.lang ~= "en" or type(t) ~= "table" then return end
	tr, seen = tr or TS.TData, seen or {}
	if seen[t] then return end
	seen[t] = true
	for k, v in pairs(t) do
		local f = fields[k]
		if type(v) == "string" then
			if f == true then t[k] = tr(v) end
		elseif type(v) == "table" and f ~= false then
			if f == "list" then
				for i, s in ipairs(v) do if type(s) == "string" then v[i] = tr(s) end end
			else
				TS.TranslateFields(v, fields, tr, seen)
			end
		end
	end
end

function TS:ApplyLanguage()
	local lang = (self.db and self.db.suite and self.db.suite.lang)
		or (self.GA.db and self.GA.db.lang) or TS.DefaultLanguage()
	self.lang = (lang == "en") and "en" or "es"
	local L = self.LOCALES[self.lang]
	-- lo que falte en inglés se toma del español (el español no puede apuntarse a sí mismo: bucle)
	if L ~= self.LOCALES.es then setmetatable(L, { __index = self.LOCALES.es }) end
	self.L = L
end
