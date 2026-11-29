-- Tempo Suite - Core/Init.lua
-- Espacio de nombres de la suite, registro de módulos, variables guardadas y utilidades comunes.
-- Cada módulo vive en su propio sub-espacio para que los nombres de GearAdvisor y Quest Radar
-- nunca choquen: TS.GA (GearAdvisor), TS.QR (Quest Radar) y TS.Tempo (motor Tempo).
local ADDON_NAME, TS = ...
local API = TS.API

_G.TempoSuite = TS
TS.NAME = ADDON_NAME
TS.TITLE = "Tempo Suite"
TS.VERSION = (API.GetAddOnMetadata and API.Call(API.GetAddOnMetadata, ADDON_NAME, "Version")) or "4.5.0"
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
	TEMPO = { key = "TEMPO", title = "Tempo Engine", sv = "tempo" },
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
	local text = "|c" .. TS.COLOR .. "Tempo|r: " .. table.concat(parts, " ")
	if frame and frame.AddMessage then frame:AddMessage(text) else print(text) end
end

---------------------------------------------------------------------------
-- Registro de errores de la suite
-- Un fallo dentro de la suite no debe abrir la ventana de error de Lua del
-- juego una y otra vez: se guarda (TempoSuiteDB.errors, un apunte por error
-- distinto con las veces que ha pasado) y se avisa una sola vez por sesión en
-- el chat. /tempo errores los muestra y /tempo errores borrar los limpia.
---------------------------------------------------------------------------
local MAX_ERRORS = 40       -- errores distintos guardados
local MAX_CHAT = 3          -- avisos en el chat por sesión
local pendingErrors = {}    -- antes de cargar las variables guardadas
local warnedErrors, chatWarnings = {}, 0

local function ErrorStore()
	local db = _G.TempoSuiteDB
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
		TS.Print(("|cffff8040fallo interno en %s|r (no se abre la ventana de error del juego). " ..
			"Escribe |cffE9B520/tempo errores|r para verlo."):format(owner or "?"))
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

-- Envuelve un script periódico (OnUpdate, ticker): tras varios fallos seguidos
-- se detiene solo, para no repetir el error cada fotograma.
function TS.GuardScript(owner, where, fn, maxFails)
	local fails, stopped = 0, false
	maxFails = maxFails or 5
	return function(...)
		if stopped then return end
		local ok, err = pcall(fn, ...)
		if ok then
			fails = 0
		else
			fails = fails + 1
			TS.ReportError(owner, err, where)
			if fails >= maxFails then
				stopped = true
				TS.ReportError(owner, "detenido tras " .. maxFails .. " fallos seguidos", where)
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
	if g > 0 then return string.format("%do %dp", g, sv) end
	if sv > 0 then return string.format("%dp %dc", sv, c) end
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
-- TempoSuiteDB      = { ga = {...}, qr = {...}, tempo = {...}, suite = {...}, rewards = {...} }
-- TempoSuiteCharDB  = { ga = {...}, qr = {...}, tempo = {...} }
TS.SUITE_DEFAULTS = {
	modules = { GA = true, QR = true, TEMPO = true },
	lang = nil, -- nil = el de GearAdvisor (español por defecto)
	welcomed = false,
	minimap = { hide = false, angle = 218 },
	mode = "simple",
	versionCheck = true,
	wowheadHint = true,
	shell = { enabled = true, page = "HOME", scale = 1 }, -- ventana única
}

function TS:InitSavedVariables()
	if self.svReady then return end
	TempoSuiteDB = type(TempoSuiteDB) == "table" and TempoSuiteDB or {}
	TempoSuiteCharDB = type(TempoSuiteCharDB) == "table" and TempoSuiteCharDB or {}
	local acct, char = TempoSuiteDB, TempoSuiteCharDB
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
function TS:ApplyLanguage()
	local lang = (self.db and self.db.suite and self.db.suite.lang)
		or (self.GA.db and self.GA.db.lang) or "es"
	self.lang = (lang == "en") and "en" or "es"
	local L = self.LOCALES[self.lang]
	-- lo que falte en inglés se toma del español
	setmetatable(L, { __index = self.LOCALES.es })
	self.L = L
end
