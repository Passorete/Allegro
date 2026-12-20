-- Prueba de paridad: lo que la suite hace hoy tiene que seguir existiendo después de cualquier
-- reconstrucción. Comprueba comandos (con sus subcomandos), atajos de teclado, páginas de la
-- ventana única y opciones guardadas contra una foto tomada antes de reconstruir.
--   SIM_PARITY_WRITE=1 lua5.1 tools/sim/run.lua <PERFIL> full   -> vuelve a sacar la foto
-- Las fotos viven en tools/sim/parity/<PERFIL>.txt (una línea por cosa que debe existir).
local P = {}

-- Subcomandos de cada comando. Un subcomando "vive" si no da error y no cae en la ayuda
-- (cada comando imprime su ayuda cuando no entiende lo que le dices).
P.SLASH = {
	ALLEGRO = {
		help = "/allegro menu",
		cmds = { "", "", "menu", "hud", "hud", "bloquear", "bloquear", "stats", "reiniciar", "aprender", "bolsas", "modulos",
			"ga nota", "qr version", "diag", "debug", "debug", "rendimiento 5", "rendimiento parar", "errores", "version",
			"wowhead", "inicio", "equipo", "comparar", "talentos", "diario", "historial", "mazmorras", "misiones", "ajustes",
			"jefes", "profesiones", "macros", "ruta", "sinergias", "modulos", "gearadvisor", "radar",
			"datos", "datos exportar", "datos todo", "nota prueba de paridad", "datos off", "datos on",
			-- 2.0.0: los mismos en inglés
			"lock", "lock", "reset", "learn", "bags", "modules", "errors", "perf 5", "perf stop", "home", "gear", "compare",
			"talents", "journal", "history", "dungeons", "quests", "settings", "bosses", "professions", "route", "synergies",
			"data", "data export", "data all", "note parity test", "data off", "data on", "layer status" },
	},
	GEARADVISOR = {
		help = "/ga - abrir o cerrar",
		cmds = { "", "", "nota", "equipo", "jefes", "ilvl", "puntos", "plan", "deseo", "macros", "profesiones", "opciones",
			"spec auto", "rol auto", "idioma es", "comparar", "talentos", "talentos chat", "talentos diag", "candidato",
			"calibrar", "debug", "debug",
			-- 2.0.0: los mismos en inglés
			"grade", "gear", "bosses", "score", "wish", "professions", "options", "role auto", "compare", "talents",
			"talents chat", "candidate", "calibrate" },
	},
	QUESTRADAR = {
		help = "Comandos: /qr",
		cmds = { "", "", "diario", "historial", "rastreador", "rastreador", "flecha", "version", "test", "objetos misiones",
			-- 2.0.0: los mismos en inglés
			"options", "options", "journal", "history", "tracker", "tracker", "arrow", "objects all", "objects quest" },
	},
	-- 1.4.1: cambiador de capas (sin "" ni "canal": empezarían a buscar anfitrión); 1.4.2: panel,
	-- despedir y hermandad (en el simulador no hay hermandad: no busca)
	ALLEGROCAPA = {
		help = "/layer|r: cambiar de capa",
		cmds = { "estado", "barra", "barra", "anfitrion", "anfitrion", "opciones", "parar", "panel", "panel", "despedir",
			"hermandad",
			-- 2.0.0: los mismos en inglés
			"status", "bar", "bar", "host", "host", "options", "stop", "panel", "panel", "kick", "guild" },
	},
	ALLEGRODG = {
		help = "abre/cierra la gu",
		dg = true,
		cmds = { "", "", "lista", "sugerir", "mini", "mini", "sig", "ant", "flecha", "flecha", "mapa", "mapa", "avisos", "avisos",
			"sonido", "sonido", "editor", "editor", "waypoint", "ruta", "ruta", "decir", "opciones", "botin", "deseos",
			"exportar", "importar", "reiniciar", "quitar",
			-- 2.0.0: los mismos en inglés
			"list", "suggest", "next", "prev", "arrow", "arrow", "map", "map", "warnings", "warnings", "sound", "sound",
			"route", "route", "say", "options", "loot", "wishlist", "export", "import", "reset", "clear" },
	},
}

-- claves de opciones: hojas (número, texto, sí/no) con nombre de texto; se saltan listas y tablas por id
local SKIP = { errors = true, migrated = true, journey = true, history = true, stats = true, wish = true, wishlist = true,
	cache = true, model = true, session = true, customWeights = true, notes = true, entrances = true, marks = true,
	itemCache = true, calib = true, seen = true, tracked = true, collapsed = true, savedCVars = true, progress = true,
	runs = true, data = true, log = true, bests = true, learned = true, pos = true, points = true }
local function flatten(t, prefix, out, depth)
	if depth > 6 then return end
	for k, v in pairs(t) do
		if type(k) == "string" and not SKIP[k] and not k:match("^%d") and not k:match("[:@ ]") then
			local key = prefix .. "." .. k
			local tv = type(v)
			if tv == "table" then
				local numeric = next(v) ~= nil and type(next(v)) == "number"
				if not numeric then flatten(v, key, out, depth + 1) end
			elseif tv == "boolean" or tv == "number" or tv == "string" then
				out[#out + 1] = "opcion " .. key
			end
		end
	end
end

function P.Snapshot(TS, flavor)
	local lines = {}
	for name, def in pairs(P.SLASH) do
		if _G.SlashCmdList[name] then
			for _, c in ipairs(def.cmds) do lines[#lines + 1] = "comando " .. name .. " " .. c end
		end
	end
	for l in io.lines("Bindings.xml") do
		local n = l:match('<Binding name="([^"]+)"')
		if n then lines[#lines + 1] = "atajo " .. n end
	end
	if TS.Shell then
		for key, def in pairs(TS.Shell.pages) do
			local ok, v = true, true
			if def.available then ok, v = pcall(def.available) end
			if ok and v ~= false then lines[#lines + 1] = "pagina " .. key end
		end
	end
	local opts = {}
	if type(AllegroDB) == "table" then flatten(AllegroDB, "cuenta", opts, 0) end
	if type(AllegroCharDB) == "table" then flatten(AllegroCharDB, "personaje", opts, 0) end
	for _, o in ipairs(opts) do lines[#lines + 1] = o end
	table.sort(lines)
	local uniq, seen = {}, {}
	for _, l in ipairs(lines) do if not seen[l] then seen[l] = true uniq[#uniq + 1] = l end end
	return uniq
end

local function fileFor(flavor) return "tools/sim/parity/" .. flavor .. ".txt" end

-- Foto de las opciones justo después de entrar (antes de que el escenario las cambie)
function P.TakeOptions(TS, flavor)
	P.early = P.Snapshot(TS, flavor)
end

-- Ejecuta los comandos y compara con la foto guardada
function P.Run(ctx)
	local TS, M, check, flavor = ctx.TS, ctx.M, ctx.check, ctx.flavor
	-- 1) cada subcomando: sin errores y sin caer en la ayuda
	for name, def in pairs(P.SLASH) do
		local fn = _G.SlashCmdList[name]
		if fn and (not def.dg or (TS.DG and TS.DG.active)) then
			for _, c in ipairs(def.cmds) do
				-- en inglés (SIM_LANG=en) no se pasa GearAdvisor al español a mitad de partida
				if os.getenv("SIM_LANG") == "en" and c == "idioma es" then c = "idioma en" end
				local errs, chat = #M.errors, #M.chat
				local ok, err = pcall(fn, c)
				M.advance(0.3, 0.1)
				local helped = false
				for i = chat + 1, #M.chat do
					if tostring(M.chat[i]):find(def.help, 1, true) then helped = true break end
				end
				check(ok and #M.errors == errs and (not helped or c == "ayuda"),
					("paridad: %s '%s' funciona%s"):format(name, c, ok and "" or (": " .. tostring(err))))
			end
		end
	end
	-- 2) atajos: el código de cada uno se ejecuta sin errores
	local body, name = nil, nil
	for l in io.lines("Bindings.xml") do
		local n = l:match('<Binding name="([^"]+)"')
		if n then name, body = n, {} elseif l:match("</Binding>") then
			local code = table.concat(body or {}, "\n")
			if code:match("%S") then
				local chunk, cerr = loadstring(code)
				local errs = #M.errors
				local ok, err = false, cerr
				if chunk then ok, err = pcall(chunk, "down") end
				M.advance(0.3, 0.1)
				check(ok and #M.errors == errs, ("paridad: atajo %s funciona%s"):format(tostring(name), ok and "" or (": " .. tostring(err))))
			end
			name, body = nil, nil
		elseif body then body[#body + 1] = l end
	end
	-- 3) foto: todo lo que existía sigue existiendo
	local now = {}
	for _, l in ipairs(P.Snapshot(TS, flavor)) do now[l] = true end
	for _, l in ipairs(P.early or {}) do now[l] = true end
	if os.getenv("SIM_PARITY_WRITE") then
		local list = {}
		for l in pairs(now) do list[#list + 1] = l end
		table.sort(list)
		local f = assert(io.open(fileFor(flavor), "w"))
		f:write(table.concat(list, "\n"), "\n")
		f:close()
		return
	end
	local f = io.open(fileFor(flavor), "r")
	check(f ~= nil, "paridad: hay foto de " .. flavor)
	if not f then return end
	local missing = {}
	for l in f:lines() do
		if l ~= "" and not now[l] then missing[#missing + 1] = l end
	end
	f:close()
	check(#missing == 0, "paridad: falta lo que había (" .. table.concat(missing, "; ") .. ")")
end

return P
