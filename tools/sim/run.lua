-- Ejecuta Allegro en el simulador.
--   lua5.1 tools/sim/run.lua <PERFIL> [escenario] [toc]
-- PERFIL: RETAIL | MISTS | WRATH | TBC | VANILLA | FOREVER | LEGACY
-- escenario: full (por defecto) | conflict | migrate
package.path = "tools/sim/?.lua;" .. package.path
local out = print -- el entorno simulado sustituye print (va al chat)
local flavor = arg[1] or "RETAIL"
local scenario = arg[2] or "full"
local M = require("wowmock")
local E = require("env")

local TOCS = { RETAIL = "Allegro_Mainline.toc", MISTS = "Allegro_Mists.toc", WRATH = "Allegro_Wrath.toc",
	TBC = "Allegro_TBC.toc", VANILLA = "Allegro_Vanilla.toc", FOREVER = "Allegro_Forever.toc", LEGACY = "Allegro.toc" }
local tocName = arg[3] or TOCS[flavor]

local standalone = (scenario == "conflict") and { "GearAdvisor", "QuestRadar" } or nil
E.setup(flavor, { standalone = standalone })

local failures = {}
local function check(cond, what)
	if os.getenv("SIM_VERBOSE") and tostring(what):find(os.getenv("SIM_VERBOSE"), 1, true) then io.stderr:write((cond and "ok   " or "FALLO ") .. tostring(what) .. "\n") end
	if not cond then failures[#failures + 1] = what end
end

---------------------------------------------------------------------------
-- Addons sueltos simulados (escenario conflicto / migración)
---------------------------------------------------------------------------
if scenario == "conflict" or scenario == "migrate" then
	GearAdvisorDB = { lang = "es", minimap = false, wish = { [2000] = true },
		customWeights = { RETAIL = { PALADIN_RETRIBUTION = { STR = 3 }, PALADIN_HOLY = { INT = 2 } } },
		oldSync = { ["RETAIL:PALADIN_RETRIBUTION"] = "x" }, oldOption = true }
	GearAdvisorCharDB = { specOverride = "AUTO", roleOverride = "AUTO", wishlist = { [2000] = true } }
	QuestRadarDB = { tracker = { width = 300 }, welcomed = true }
	QuestRadarCharDB = { journey = { { t = 1, kind = "accept", id = 50 } }, tracked = {}, collapsed = {}, stats = {} }
end
if scenario == "migrate" then
	-- datos de una versión con guías
	AllegroDB = { guide = { imported = { x = "texto" } }, suite = { modules = { GA = true, QR = true, TEMPO = true, GUIDE = true } } }
	AllegroCharDB = { guide = { progress = {} } }
end
if scenario == "conflict" then
	SlashCmdList.GEARADVISOR = function(msg) E.standaloneGA = (E.standaloneGA or 0) + 1 end
	SlashCmdList.QUESTRADAR = function(msg) E.standaloneQR = (E.standaloneQR or 0) + 1 end
	_G.GearAdvisor = { standalone = true }
	_G.QuestRadar = { standalone = true, ToggleConfig = function() end }
end

-- Globales del juego antes de cargar el addon: el código del addon no debe reasignar ninguna. Reasignar
-- una tabla o función de Blizzard (aunque sea con el mismo valor, como "StaticPopupDialogs =
-- StaticPopupDialogs or {}") la contamina, y el juego bloquea sus acciones protegidas culpando al addon.
-- Se guardan aparte para que cada escritura pase por __newindex y se sepa desde qué archivo se hizo.
local shadow, blizzWrites = {}, {}
local LUA_STD = {}
for w in ("_G string table math os io debug coroutine package pairs ipairs type tostring tonumber select next rawget rawset "
	.. "rawequal setmetatable getmetatable pcall xpcall error assert unpack loadstring loadfile load dofile require print "
	.. "collectgarbage gcinfo getfenv setfenv module newproxy arg"):gmatch("%S+") do LUA_STD[w] = true end
for k, v in pairs(_G) do
	-- las variables guardadas del propio addon sí las reescribe él (escenario "migrate")
	if type(k) == "string" and (type(v) == "table" or type(v) == "function") and not LUA_STD[k]
		and k ~= "AllegroDB" and k ~= "AllegroCharDB" then shadow[k] = v end
end
for k in pairs(shadow) do rawset(_G, k, nil) end
setmetatable(_G, {
	__index = shadow,
	__newindex = function(t, k, v)
		if shadow[k] ~= nil then
			local info = debug.getinfo(2, "S")
			local src = info and info.source or "?"
			-- hooksecurefunc del juego sustituye la función por una envoltura segura: está permitido
			if not src:find("tools/sim", 1, true) and src:sub(1, 1) == "@" then blizzWrites[#blizzWrites + 1] = k .. " (" .. src:sub(2) .. ")" end
			shadow[k] = v
			return
		end
		rawset(t, k, v)
	end,
})

if os.getenv("SIM_LANG") == "en" then M.textLog = {} end

---------------------------------------------------------------------------
-- Carga del TOC
---------------------------------------------------------------------------
local files = {}
-- un .xml del TOC: se cargan sus <Script file="..."/> con ruta relativa al XML
local function AddFile(path)
	if path:match("%.xml$") then
		local dir = path:match("^(.*)/[^/]*$") or "."
		for l in io.lines(path) do
			local f = l:match('<Script file="([^"]+)"')
			if f then AddFile(dir .. "/" .. f:gsub("\\", "/")) end
		end
	else
		files[#files + 1] = path
	end
end
for line in io.lines(tocName) do
	line = line:gsub("\r", "")
	if line ~= "" and not line:match("^#") then AddFile((line:gsub("\\", "/"))) end
end
local ns = {}
-- tiempo de carga y memoria que queda después
local perf = { code = 0 }
local memByFile = os.getenv("SIM_MEMFILES") and {}
for _, f in ipairs(files) do
	if memByFile then collectgarbage("collect") memByFile[f] = collectgarbage("count") end
	local t0 = os.clock()
	local chunk, err = loadfile(f)
	if not chunk then
		M.report("SINTAXIS " .. f .. ": " .. tostring(err))
	else
		local ok, e = pcall(chunk, "Allegro", ns)
		if not ok then M.report("CARGA " .. f .. ": " .. tostring(e)) end
	end
	perf.code = perf.code + (os.clock() - t0)
	if memByFile then collectgarbage("collect") memByFile[f] = { f = f, kb = collectgarbage("count") - memByFile[f], ms = (os.clock() - t0) * 1000 } end
end
collectgarbage("collect")
perf.mem = collectgarbage("count")
if memByFile then
	local list = {}
	for _, e in pairs(memByFile) do list[#list + 1] = e end
	table.sort(list, function(a, b) return a.kb > b.kb end)
	for i = 1, math.min(25, #list) do io.stderr:write(("  %7.0f KB %6.1f ms  %s\n"):format(list[i].kb, list[i].ms, list[i].f)) end
end
local TS = ns
-- 1.4.0: SIM_CONSENSO=1 escribe qué pesos movió el consenso de las guías (para el informe y la documentación)
if os.getenv("SIM_CONSENSO") and TS.GA and TS.GA.CONSENSUS_APPLIED then
	local keys = {}
	for k in pairs(TS.GA.CONSENSUS_APPLIED) do keys[#keys + 1] = k end
	table.sort(keys)
	for _, sk in ipairs(keys) do
		local a, ks, parts = TS.GA.CONSENSUS_APPLIED[sk], {}, {}
		for k in pairs(a.changed or {}) do ks[#ks + 1] = k end
		table.sort(ks)
		for _, k in ipairs(ks) do
			local c = a.changed[k]
			parts[#parts + 1] = ("%s %+.0f%% (%s→%s)"):format(k, (c[2] / c[1] - 1) * 100, c[1], c[2])
		end
		io.stderr:write(("%s [%s]: %s\n"):format(sk, table.concat(a.sources, ","), table.concat(parts, ", ")))
	end
end
-- Los fallos internos van al registro de la suite (sin ventana del juego); aquí cuentan como error
if TS.ReportError then
	local report = TS.ReportError
	TS.ReportError = function(owner, err, where)
		if not TS.__simExpectErrors then M.report("[" .. tostring(owner) .. " " .. tostring(where) .. "] " .. tostring(err)) end
		return report(owner, err, where)
	end
end
check(TS.API and TS.API.FLAVOR, "TempoAPI cargado")
check(_G.TempoAPI == TS.API, "TempoAPI global")

---------------------------------------------------------------------------
-- Arranque
---------------------------------------------------------------------------
M.fire("ADDON_LOADED", "Allegro")
E.loggedIn = true
M.fire("PLAYER_LOGIN")
M.fire("PLAYER_ENTERING_WORLD", true, false)
M.fire("SPELLS_CHANGED")
do
	check(#blizzWrites == 0, "ninguna global del juego reasignada por el addon (" .. table.concat(blizzWrites, ", ") .. ")")
end
-- Nada del addon coge, suelta ni vacía el cursor, ni coloca acciones: el juego dispara entonces la rejilla
-- de las barras de acción dentro del código del addon, sus campos quedan marcados y en combate bloquea
-- MultiBar...Button:SetShown() (barras a medias hasta /reload)
do
	local banned = { "ClearCursor", "PickupMacro", "PickupSpell", "PickupSpellBookItem", "PickupContainerItem",
		"PickupInventoryItem", "PickupItem", "PickupAction", "PlaceAction", "PickupPetAction", "PickupCompanion",
		"PickupEquipmentSet", "PickupEquipmentSetByName", "PickupMerchantItem", "PickupBagFromSlot", "PickupMount",
		"PickupToy", "PickupGuildBankItem", "PickupPlayerMoney", "PutItemInBag", "PutItemInBackpack",
		"DeleteCursorItem", "EquipCursorItem", "AutoEquipCursorItem", "DropItemOnUnit", "SplitContainerItem" }
	local hits = {}
	for _, path in ipairs(files) do
		local n = 0
		for l in io.lines(path) do
			n = n + 1
			local code = l:gsub("%-%-.*$", "")
			if code:find("Pick", 1, true) or code:find("Cursor", 1, true) or code:find("Put", 1, true)
				or code:find("Place", 1, true) or code:find("Drop", 1, true) or code:find("Split", 1, true) then
				for _, fn in ipairs(banned) do
					if code:find("%f[%w_]" .. fn .. "%f[^%w_]") then hits[#hits + 1] = path .. ":" .. n .. " " .. fn end
				end
			end
		end
	end
	check(#hits == 0, "el addon no toca el cursor ni las barras de acción (" .. table.concat(hits, ", ") .. ")")
end
-- Acción bloqueada por el juego: aviso en el chat y apunte en /allegro errores (una vez por función)
do
	local before = #TS.GetErrors()
	M.fire("ADDON_ACTION_FORBIDDEN", "OtroAddon", "Algo()")
	M.fire("ADDON_ACTION_FORBIDDEN", TS.NAME, "DeleteCursorItem()")
	M.fire("ADDON_ACTION_FORBIDDEN", TS.NAME, "DeleteCursorItem()")
	local list = TS.GetErrors()
	local last = list[#list]
	check(#list == before + 1 and last and last.msg == "ADDON_ACTION_FORBIDDEN: DeleteCursorItem()",
		"acción bloqueada: queda apuntada en /allegro errores (" .. tostring(last and last.msg) .. ")")
	if #list == before + 1 then table.remove(list) end
end
-- Quest Radar: /decir solo dentro de instancias (fuera exige una pulsación y el juego bloquea al addon)
if TS:IsActive("QR") and TS.QR.db and TS.QR.db.announce then
	local QR = TS.QR
	local cfg = QR.db.announce
	local oldEnabled, oldChannel = cfg.enabled, cfg.channel
	local sent = {}
	local cap = function(_, ch) sent[#sent + 1] = ch end
	local oldA, oldB = _G.SendChatMessage, _G.C_ChatInfo and _G.C_ChatInfo.SendChatMessage
	_G.SendChatMessage = cap
	if _G.C_ChatInfo then _G.C_ChatInfo.SendChatMessage = cap end
	cfg.enabled, cfg.channel = true, "SAY"
	local AN = QR.modules and QR.modules.Announce or QR.Announce
	if AN and AN.Send then
		AN:Send("prueba fuera", "simsay1")
		M.advance(1, 0.5)
		local outside = table.concat(sent, ",")
		local oldInst = _G.IsInInstance
		_G.IsInInstance = function() return true, "party" end
		AN:Send("prueba dentro", "simsay2")
		M.advance(1, 0.5)
		_G.IsInInstance = oldInst
		check(not outside:find("SAY", 1, true) and sent[#sent] == "SAY",
			"Quest Radar: /decir solo dentro de instancias (fuera: " .. outside .. "; total: " .. table.concat(sent, ", ") .. ")")
	else
		check(false, "Quest Radar: módulo de anuncios accesible")
	end
	cfg.enabled, cfg.channel = oldEnabled, oldChannel
	_G.SendChatMessage = oldA
	if _G.C_ChatInfo then _G.C_ChatInfo.SendChatMessage = oldB end
end
-- 5.0: los talentos se ven en la ventana única (o en su ventana suelta si está apagada)
local function talShown()
	local T = TS.GA and TS.GA.TalentsUI
	return T and T.content and T.content:IsVisible() or false
end
local function talHide()
	if TS.Shell and TS.Shell.frame then TS.Shell:Close() end
	if _G.AllegroTalents then _G.AllegroTalents:Hide() end
end
-- las ventanas sueltas se prueban con la ventana única apagada
local function noShell(fn)
	local S = TS.Shell
	local was = S and S:Enabled()
	if was then S:SetEnabled(false) end
	fn()
	if was then S:SetEnabled(true) end
end
M.advance(12)
check(TS.svReady and AllegroDB and AllegroCharDB, "variables guardadas creadas")
check(TS.GA.db ~= nil or scenario == "conflict", "GearAdvisor inicializado")
local Parity = require("parity")
if scenario == "full" then Parity.TakeOptions(TS, flavor) end

if scenario == "conflict" then
	check(not TS:IsActive("GA") and not TS:IsActive("QR"), "GA y QR desactivados por conflicto")
	check(TS:IsActive("TEMPO"), "Tempo activo con addons sueltos")
	SlashCmdList.GEARADVISOR("")
	SlashCmdList.QUESTRADAR("")
	check(E.standaloneGA == 1 and E.standaloneQR == 1, "/ga y /qr van al addon suelto")
	check(M.popups and M.popups[1] == "ALLEGRO_CONFLICT", "aviso de conflicto mostrado")
	check(AllegroDB.ga and AllegroDB.ga.lang == "es", "migración de GearAdvisorDB")
	check(AllegroCharDB.qr and AllegroCharDB.qr.journey and #AllegroCharDB.qr.journey == 1, "migración del diario de Quest Radar")
	StaticPopupDialogs.ALLEGRO_CONFLICT.OnAccept()
	check(M.reloaded, "recarga tras desactivar el addon suelto")
	check(_G.GearAdvisor.standalone and _G.QuestRadar.standalone, "globales del addon suelto respetadas")
	SlashCmdList.ALLEGRO("")
	SlashCmdList.ALLEGRO("modulos")
	M.advance(5)
elseif scenario == "migrate" then
	check(TS.GA.db and TS.GA.db.lang == "es" and TS.GA.db.minimap == false, "opciones de GearAdvisor migradas")
	if flavor == "RETAIL" then
		local cw = TS.GA.db.customWeights.RETAIL
		check(TS.GA.db.oldSync == nil and TS.GA.db.oldOption == nil and cw.PALADIN_RETRIBUTION == nil and cw.PALADIN_HOLY.INT == 2,
			"3.4: fuera las opciones viejas y los pesos copiados solos; se quedan los tuyos")
	end
	check(TS.QR.db and TS.QR.db.tracker.width == 300, "opciones de Quest Radar migradas")
	check(TS.QR.char and #TS.QR.char.journey == 1, "diario migrado")
	check(AllegroDB.guide == nil and AllegroCharDB.guide == nil, "3.5: fuera los datos del módulo de guías")
else
	local function step(name, fn)
		local ok, err = xpcall(fn, function(e) return tostring(e) .. "\n" .. debug.traceback("", 2) end)
		if not ok then M.report("PASO " .. name .. ": " .. err) end
	end
	step("escenario", function()
	-----------------------------------------------------------------------
	-- Comandos y ventanas
	-----------------------------------------------------------------------
	for _, cmd in ipairs({ "", "menu", "ayuda", "stats", "bolsas", "modulos", "version", "debug", "debug", "ga gs", "qr version" }) do
		SlashCmdList.ALLEGRO(cmd)
	end
	for _, tab in ipairs({ "tempo", "route", "synergy", "modules" }) do TS:OpenPanel(tab) end
	noShell(function()
		for _, tab in ipairs({ "tempo", "route", "synergy", "modules" }) do TS:OpenPanel(tab) end
		_G.AllegroPanel:Hide()
	end)
	for _, cmd in ipairs({ "", "equipo", "jefes", "macros", "profesiones", "plan", "gs", "nota", "deseo", "opciones", "debug", "debug" }) do
		SlashCmdList.GEARADVISOR(cmd)
	end
	for _, cmd in ipairs({ "", "diario", "zona", "buscar lobo", "version", "test", "rastreador", "rastreador", "objetos todos", "objetos misiones" }) do
		SlashCmdList.QUESTRADAR(cmd)
	end
	M.advance(3)
	Allegro_OnAddonCompartmentClick(nil, "LeftButton")
	Allegro_OnAddonCompartmentEnter(nil, UIParent)
	if _G.QuestRadarMinimapButton then _G.QuestRadarMinimapButton:Click("LeftButton") end
	if _G.GearAdvisorMinimapButton then _G.GearAdvisorMinimapButton:Click("LeftButton") end

	-----------------------------------------------------------------------
	-- Misiones: registro, ventana de misión y recompensas (GearAdvisor + Quest Radar)
	-----------------------------------------------------------------------
	M.fire("QUEST_LOG_UPDATE")
	M.advance(3)
	check(TS.QR.QuestData and #TS.QR.QuestData.list == 2, "Quest Radar lee el registro (" .. tostring(TS.QR.QuestData and #TS.QR.QuestData.list) .. ")")
	M.fire("QUEST_DETAIL")
	M.advance(1)
	local known = TS.Tempo.Rewards:Known(101)
	check(known and #known.links == 2, "recompensas de la ventana de misión guardadas")
	local badge = TS.QR.RewardBadge and TS.QR.RewardBadge(101)
	check(badge and badge.result and badge.result.kind == "UP", "la recompensa de la misión 101 es una mejora (" .. tostring(badge and badge.result and badge.result.kind) .. ")")
	if badge then out("  insignia: " .. badge.short .. "   " .. badge.text) end
	M.fire("QUEST_ACCEPTED", 101)
	M.advance(2)
	local hl
	for _, c in ipairs(_G.QuestRadarTracker and _G.QuestRadarTracker.__children or {}) do
		for _, sc in ipairs(c.__children or {}) do
			for _, l in ipairs(sc.__children or {}) do
				if l.quest and l.quest.id == 101 and l.upgrade and l.upgrade.__shown and l.right.__text and l.right.__text:find("levelup") then hl = l end
			end
		end
	end
	check(hl, "misión con mejora resaltada en el rastreador")
	-- tooltip del rastreador con las recompensas
	GameTooltip:SetOwner(UIParent)
	TS.QR.RewardTooltip(GameTooltip, 101)
	check(GameTooltip:NumLines() >= 2, "líneas de recompensa en el tooltip")
	-- entrega: la marca pasa a la mejora
	M.fire("QUEST_COMPLETE")
	M.advance(1)
	local marker
	for _, b in ipairs(QuestInfoFrame.rewardsFrame.RewardButtons) do
		for _, c in ipairs(b.__children) do if c.text and c.text.__text then marker = c end end
	end
	check(marker and marker.text.__text and marker.text.__text:find("Mejora"), "marca de recompensa = Mejora (" .. tostring(marker and marker.text.__text) .. ")")
	M.fire("QUEST_FINISHED")
	-- lectura de recompensas desde el registro (misión sin ventana vista)
	TS.Tempo.Rewards:Forget()
	local store = TS.API.IsRetail() and TS.Tempo.char.rewards or AllegroDB.tempo.rewardCache[TS.API.FLAVOR]
	store[101] = nil
	TS.Tempo.Rewards:QueueLog()
	M.advance(5)
	check(TS.Tempo.Rewards:Known(101), "recompensas leídas del registro de misiones")

	-----------------------------------------------------------------------
	-- Objetos: tooltip de GearAdvisor
	-----------------------------------------------------------------------
	GameTooltip:SetOwner(UIParent)
	GameTooltip:SetHyperlink(E.link(2000))
	GameTooltip:SetOwner(UIParent)
	GameTooltip:SetHyperlink(E.link(2004))

	-----------------------------------------------------------------------
	-- Tempo: cuatro combates con regeneración (MVP)
	-----------------------------------------------------------------------
	local p = E.player
	local announced = 0
	TS:Listen("TEMPO_PULL_READY", function() announced = announced + 1 end)
	for fight = 1, 4 do
		E.combat = true
		M.fire("PLAYER_REGEN_DISABLED")
		M.advance(6)
		p.hp, p.mp = 560 - fight * 10, 330
		E.combat = false
		M.fire("PLAYER_REGEN_ENABLED")
		-- regenera sentado: 2 %/s de vida y 1,5 %/s de maná
		for _ = 1, 50 do
			p.hp = math.min(p.hpMax, p.hp + 10)
			p.mp = math.min(p.mpMax, p.mp + 6)
			M.advance(0.5)
		end
	end
	local st = TS.Tempo.state
	check(TS.Tempo.char.model.n == 4, "MVP aprendió de 4 combates (" .. tostring(TS.Tempo.char.model.n) .. ")")
	check(st.req and not st.req.learning, "umbral calculado tras aprender")
	check(announced >= 1, "aviso de listo para el pull (" .. announced .. ")")
	check(TS.Tempo.RegenRate("mp", "idle") and math.abs(TS.Tempo.RegenRate("mp", "idle") - 1.5) < 0.3, "regeneración de maná medida (" .. tostring(TS.Tempo.RegenRate("mp", "idle")) .. ")")
	out(string.format("  MVP: vida %.0f%%  maná %.0f%%  riesgo %s", st.req.hp, st.req.mp, st.req.risk))
	-- otro combate y a medio regenerar: ETA y consejo de ruta con la flecha de Quest Radar
	E.combat = true
	M.fire("PLAYER_REGEN_DISABLED")
	M.advance(5)
	p.hp, p.mp = 520, 300
	E.combat = false
	M.fire("PLAYER_REGEN_ENABLED")
	M.advance(1)
	check(st.ready == false and st.eta and st.eta > 0, "regenerando con tiempo estimado (" .. tostring(st.eta) .. ")")
	TS.QR.Arrow:SetTarget(1429, 0.41, 0.51, "Alguacil Dughan", 101)
	M.advance(1)
	check(st.route and st.route.kind, "plan de ruta calculado (" .. tostring(st.route and st.route.kind) .. ")")
	out("  ruta: " .. tostring(st.route and st.route.kind) .. " viaje " .. tostring(st.route and st.route.travel) .. " espera " .. tostring(st.route and st.route.wait))
	TS.QR.Arrow:SetTarget(1429, 0.90, 0.10, "Lejos", 101)
	M.advance(1)
	out("  ruta lejana: " .. tostring(st.route and st.route.kind) .. " viaje " .. tostring(st.route and st.route.travel) .. " espera " .. tostring(st.route and st.route.wait))

	-----------------------------------------------------------------------
	-- Enemigo de misión en una placa de nombre (tooltip moderno o, en Classic, por su nombre)
	-----------------------------------------------------------------------
	-- Classic (sin líneas de misión en el tooltip): por el nombre, con un objetivo de matar
	local killQuest = not E.P.tooltipInfo
	if killQuest then
		table.insert(E.quests, { id = 104, title = "Limpieza de lobos", level = 10,
			objectives = { { text = "Lobo joven matado: 2/6", type = "monster", have = 2, need = 6 } } })
		M.fire("QUEST_LOG_UPDATE")
		M.advance(1)
	end
	E.addPlate("nameplate1", { name = "Lobo joven", guid = "Creature-0-1-2-3-299-00001", level = 10, hostile = true,
		tooltip = { { type = 17, leftText = "Los lobos cruzan la frontera", id = 101 }, { type = 8, leftText = "Carne de lobo dura: 3/8" } } })
	M.advance(2)
	local res = TS.QR.Plates and TS.QR.Plates.results.nameplate1
	if killQuest then
		check(res and res[1] and res[1].kind == "kill" and res[1].count == 4, "icono de matar sobre el lobo, por su nombre (" .. tostring(res and res[1] and res[1].kind) .. " " .. tostring(res and res[1] and res[1].count) .. ")")
	else
		check(res and res[1] and res[1].kind == "loot" and res[1].count == 5, "icono de botín sobre el lobo (" .. tostring(res and res[1] and res[1].kind) .. " " .. tostring(res and res[1] and res[1].count) .. ")")
	end
	TS.QR.Arrow:SetTarget(1429, 0.41, 0.51, "Alguacil Dughan", 101)
	M.advance(2)
	check(st.mob and st.mob.name == "Lobo joven", "Tempo ve el lobo en la ruta")
	-- tooltip de un enemigo de misión: en Classic, tu objetivo por su nombre
	if killQuest then
		GameTooltip:SetOwner(UIParent)
		GameTooltip:SetUnit("nameplate1")
		local found = false
		for _, l in ipairs(GameTooltip.__lines) do if l:find("Lobo joven matado: 2/6", 1, true) then found = true end end
		check(found, "tooltip: tu objetivo en el enemigo (Classic, por su nombre)")
		-- objeto del mundo (una caja): su nombre coincide con un objetivo de tu registro
		table.insert(E.quests, { id = 105, title = "Cajas perdidas", level = 10,
			objectives = { { text = "Caja de suministros: 0/1", type = "object", have = 0, need = 1 } } })
		M.fire("QUEST_LOG_UPDATE")
		M.advance(1)
		GameTooltip:Hide()
		GameTooltip:SetOwner(UIParent)
		GameTooltip:SetText("Caja de suministros")
		GameTooltipTextLeft1:SetText("Caja de suministros")
		GameTooltip:Show()
		local found2 = false
		for _, l in ipairs(GameTooltip.__lines) do if l:find("Caja de suministros: 0/1", 1, true) then found2 = true end end
		check(found2, "tooltip: tu objetivo en un objeto del mundo (Classic)")
		GameTooltip:Hide()
		for i, q in ipairs(E.quests) do if q.id == 105 then table.remove(E.quests, i) break end end
		M.fire("QUEST_LOG_UPDATE")
		M.advance(1)
	end
	M.fire("NAME_PLATE_UNIT_REMOVED", "nameplate1")
	if killQuest then
		for i, q in ipairs(E.quests) do if q.id == 104 then table.remove(E.quests, i) break end end
		M.fire("QUEST_LOG_UPDATE")
		M.advance(1)
	end
	-- En grupo: el tooltip trae el progreso de cada miembro bajo su nombre (con color y reino)
	if E.P.tooltipInfo then
		E.addPlate("nameplate2", { name = "Lobo joven", guid = "Creature-0-1-2-3-299-00002", level = 10, hostile = true,
			tooltip = { { type = 17, leftText = "Los lobos cruzan la frontera", id = 101 },
				{ type = 18, leftText = "Luis" }, { type = 8, leftText = "Carne de lobo dura: 6/8" } } })
		E.addPlate("nameplate3", { name = "Lobo joven", guid = "Creature-0-1-2-3-299-00003", level = 10, hostile = true,
			tooltip = { { type = 17, leftText = "Los lobos cruzan la frontera", id = 101 },
				{ type = 18, leftText = "Luis" }, { type = 8, leftText = "Carne de lobo dura: 6/8" },
				{ type = 18, leftText = "|cfff58cbaAna-Reino|r" }, { type = 8, leftText = "Carne de lobo dura: 3/8" } } })
		E.addPlate("nameplate4", { name = "Jabalí", guid = "Creature-0-1-2-3-300-00004", level = 10, hostile = true,
			tooltip = { { type = 17, leftText = "Misión de Luis", id = 555 },
				{ type = 18, leftText = "Luis" }, { type = 8, leftText = "Jabalíes muertos: 1/6" } } })
		M.advance(2)
		local r2, r3 = TS.QR.Plates.results.nameplate2, TS.QR.Plates.results.nameplate3
		check(r2 and r2[1] and r2[1].count == 5, "en grupo: icono aunque la línea sea de un compañero (" .. tostring(r2 and r2[1] and r2[1].count) .. ")")
		check(r3 and r3[1] and r3[1].count == 5, "en grupo: tu nombre con color y reino")
		check(TS.QR.Plates.results.nameplate4 == nil, "en grupo: sin icono para misiones que solo tiene un compañero")
		for _, u in ipairs({ "nameplate2", "nameplate3", "nameplate4" }) do M.fire("NAME_PLATE_UNIT_REMOVED", u) end
	end
	-- Allegro es independiente: solo datos del juego y propios
	check(TS.QR.Database == nil and TS.QR.MapNotes == nil and _G.QuestRadarHunt == nil, "independiente: solo datos del juego")
	-- Objetos del mundo: un cofre brilla y avisa; distancias ampliadas
	do
		local QR = TS.QR
		local toasts = {}
		local origShow = QR.Toasts.Show
		QR.Toasts.Show = function(self, d) toasts[#toasts + 1] = d return origShow(self, d) end
		QR.db.objects.mode = "ALL"
		E.addPlate("nameplate9", { name = "Cofre maltrecho", guid = "GameObject-0-1-2-3-1000-00009", level = 1 })
		M.advance(0.5)
		local pl = E.plates.nameplate9
		check(pl.QuestRadarAura and pl.QuestRadarAura:IsShown(), "objetos: el cofre brilla")
		local found = false
		for _, d in ipairs(toasts) do if d.title == "Cofre cerca" then found = true end end
		check(found, "objetos: aviso al encontrar un cofre")
		local n = #toasts
		M.fire("NAME_PLATE_UNIT_REMOVED", "nameplate9")
		E.addPlate("nameplate9", { name = "Cofre maltrecho", guid = "GameObject-0-1-2-3-1000-00009", level = 1 })
		M.advance(0.5)
		check(#toasts == n, "objetos: no repite el aviso del mismo cofre")
		M.fire("NAME_PLATE_UNIT_REMOVED", "nameplate9")
		E.plates.nameplate9, E.units.nameplate9 = nil, nil
		-- 2.0.0: solo avisan los objetos de misión, los cofres y la recolección de tu profesión
		local function toastFor(name)
			for _, d in ipairs(toasts) do if d.sub and tostring(d.sub):find(name, 1, true) then return d end end
		end
		local function plateObj(unit, name, entry)
			E.addPlate(unit, { name = name, guid = "GameObject-0-1-2-3-" .. entry .. "-0000" .. unit:sub(-1), level = 1 })
			M.advance(0.5)
			return E.plates[unit]
		end
		local function dropPlate(unit)
			M.fire("NAME_PLATE_UNIT_REMOVED", unit)
			E.plates[unit], E.units[unit] = nil, nil
		end
		local pl2 = plateObj("nameplate8", "Buzón", 144011)
		check(pl2.QuestRadarAura and pl2.QuestRadarAura:IsShown() and toastFor("Buzón") == nil, "objetos: un buzón brilla con «Todos» pero no avisa")
		dropPlate("nameplate8")
		local savedSI, savedIPS = rawget(_G, "C_SkillInfo"), rawget(_G, "IsPlayerSpell")
		local skill = {}
		_G.C_SkillInfo = { GetSkillLineInfoByID = function(id) return skill[id] and { rank = skill[id], modifier = 0 } or nil end }
		_G.IsPlayerSpell = function() return false end
		QR.Gather.Refresh()
		pl2 = plateObj("nameplate7", "Flor de paz", 1618)
		check(toastFor("Flor de paz") == nil and select(1, QR.QuestData:ClassifyObject("nameplate7")) == "object", "objetos: sin Herboristería, una hierba no avisa")
		dropPlate("nameplate7")
		skill[182] = 60
		QR.Gather.Refresh()
		pl2 = plateObj("nameplate6", "Raíz de tierra", 1619)
		local t = toastFor("Raíz de tierra")
		check(t and t.title == "Hierba cerca" and tostring(t.sub):find("15", 1, true), "objetos: con Herboristería, aviso de hierba con el nivel que pide (" .. tostring(t and t.sub) .. ")")
		dropPlate("nameplate6")
		pl2 = plateObj("nameplate5", "Sangrerregia", 1624)
		local lbl = pl2.QuestRadarAura and pl2.QuestRadarAura.label
		check(toastFor("Sangrerregia") == nil and lbl and lbl:IsShown() and tostring(lbl:GetText()):find("125", 1, true), "objetos: hierba de más nivel: brilla con el nivel en rojo, sin aviso")
		dropPlate("nameplate5")
		skill[186] = 80
		QR.Gather.Refresh()
		pl2 = plateObj("nameplate4", "Filón de estaño", 1732)
		t = toastFor("Filón de estaño")
		check(t and t.title == "Mineral cerca", "objetos: con Minería, aviso de mineral")
		dropPlate("nameplate4")
		-- 1.6.1: «ader» (veta en alemán) está dentro de «madera»; los muebles no son mineral ni cofre
		QR.db.objects.mode = "USEFUL"
		for _, name in ipairs({ "Silla de madera", "Wooden Chair", "Barrel Chair", "Mailbox", "Barca", "Escalera de madera" }) do
			pl2 = plateObj("nameplate4", name, 999998)
			check(select(1, QR.QuestData:ClassifyObject("nameplate4")) == "object" and toastFor(name) == nil
				and not (pl2.QuestRadarAura and pl2.QuestRadarAura:IsShown()), "objetos: «" .. name .. "» ni brilla ni avisa")
			dropPlate("nameplate4")
		end
		for name, want in pairs({ ["Veta de torio rica"] = "ore", ["Bismuth Deposit"] = "ore", ["豐富的礦脈"] = "ore",
			["Caja de suministros"] = "treasure", ["Supply Crates"] = "treasure" }) do
			plateObj("nameplate4", name, 999997)
			local got = QR.QuestData:ClassifyObject("nameplate4")
			check(got == want, "objetos: «" .. name .. "» es " .. want .. " (" .. tostring(got) .. ")")
			dropPlate("nameplate4")
		end
		local savedMatch = QR.QuestData.MatchObjectName
		QR.QuestData.MatchObjectName = function() return { label = "Silla", have = 0, need = 1 } end
		plateObj("nameplate4", "Silla de misión", 999996)
		check(toastFor("Silla de misión") ~= nil, "objetos: un mueble de misión sí avisa")
		dropPlate("nameplate4")
		QR.QuestData.MatchObjectName = savedMatch
		QR.db.objects.mode = "ALL"
		QR.db.objects.alertGather = false
		pl2 = plateObj("nameplate3", "Filón de cobre", 1731)
		check(toastFor("Filón de cobre") == nil, "objetos: la opción de avisos de recolección se respeta")
		dropPlate("nameplate3")
		QR.db.objects.alertGather = true
		QR.db.objects.mode = "USEFUL"
		pl2 = plateObj("nameplate8", "Silla", 999999)
		check(not (pl2.QuestRadarAura and pl2.QuestRadarAura:IsShown()), "objetos: con «Útiles» una silla no brilla")
		dropPlate("nameplate8")
		_G.C_SkillInfo, _G.IsPlayerSpell = savedSI, savedIPS
		QR.Gather.Refresh()
		QR.Toasts.Show = origShow
		check(tonumber(E.cvars.SoftTargetInteractRange) >= 40, "objetos: distancia de detección ampliada (" .. tostring(E.cvars.SoftTargetInteractRange) .. ")")
		check(E.cvars.SoftTargetNameplateInteract == "0", "objetos: sin placa de enemigo en los PNJ amistosos (se respeta el valor del jugador)")
		-- quien venía de la 3.0.5 (que la activaba) recupera su valor original
		E.cvars.SoftTargetNameplateInteract = "1"
		TS.QR.db.savedCVars.SoftTargetNameplateInteract = "0"
		TS.QR.Objects:ApplyCVars()
		check(E.cvars.SoftTargetNameplateInteract == "0", "objetos: se devuelve el valor original tras la 3.0.5")
		check(tonumber(E.cvars.nameplateMaxDistance) >= 41, "placas: iconos de misión desde más lejos (" .. tostring(E.cvars.nameplateMaxDistance) .. ")")
	end
	-- Mapa del mundo (M): zonas solo en mapas de zona, solo misiones del registro sin terminar
	WorldMapFrame:Show()
	TS.QR.QuestShapes:UpdateWorldMap()
	local wmf
	for _, c in ipairs(WorldMapFrame.canvas.__children) do if c.blobs then wmf = c end end
	if wmf then check(not wmf:IsShown(), "zonas del mapa: ocultas por defecto (solo iconos)") end
	TS.QR.db.minimap.worldMapMode = "ALL"
	TS.QR.QuestShapes:UpdateWorldMap()
	if wmf and E.P.modernLog then
		check(wmf.blobs[101] and wmf.blobs[102] and not wmf.blobs[999], "zonas del mapa: solo tus misiones")
		E.worldMapID = 1415
		TS.QR.QuestShapes:UpdateWorldMap()
		check(not wmf:IsShown(), "zonas del mapa: ocultas en el mapa del continente")
		E.worldMapID = 1429
		TS.QR.QuestShapes:UpdateWorldMap()
		check(wmf:IsShown(), "zonas del mapa: vuelven en el mapa de zona")
	end
	TS.QR.db.minimap.worldMapMode = "NONE"
	WorldMapFrame:Hide()

	-----------------------------------------------------------------------
	-- Bolsas: se van llenando y se predice cuándo se llenan
	-----------------------------------------------------------------------
	local bag = E.bags[1]
	for i = 1, 8 do
		bag.items[i] = { 2004, 1 }
		M.fire("BAG_UPDATE_DELAYED")
		M.advance(40)
	end
	local pred = TS.Tempo.Bags:Prediction()
	check(pred.minutes and pred.minutes > 0, "predicción de bolsas (" .. tostring(pred.minutes) .. " min, " .. tostring(pred.free) .. " libres)")
	local cands = TS.Tempo.Bags:Candidates(5)
	check(#cands >= 1, "candidatos para vender o tirar (" .. #cands .. ")")
	_G.AllegroHUD:__fire("OnEnter")
	_G.AllegroHUD:Click("RightButton")
	TS.Tempo.HUD:Update(TS.Tempo.state)
	out("  HUD: " .. tostring(_G.AllegroHUD.status.__text))

	-----------------------------------------------------------------------
	-- Grupo: mensaje de otro jugador con Allegro
	-----------------------------------------------------------------------
	UnitInParty = function(n) return n == "Luis" end
	M.fire("CHAT_MSG_ADDON", "Allegro1", "R|0|60|35|12", "PARTY", "Luis-Reino")
	local sum = TS.Tempo.Party:Summary()
	check(sum and sum.total == 1 and sum.slowest and sum.slowest.name == "Luis", "resumen de listos del grupo")

	-- Opciones de Quest Radar y GearAdvisor (todas las páginas)
	for _, page in ipairs({ "plates", "objects", "minimap", "tracker", "toasts", "party", "auto", "version" }) do
		TS.QR:ToggleConfig(page)
	end
	M.advance(2)
	end)
end

---------------------------------------------------------------------------
-- Informe
---------------------------------------------------------------------------
local unknown = {}
for k in pairs(M.unknownMethods) do unknown[#unknown + 1] = k end
table.sort(unknown)
---------------------------------------------------------------------------
-- GearAdvisor: flechas de mejora en las bolsas y ventana de comparar
---------------------------------------------------------------------------
if TS:IsActive("GA") and TS.GA.Upgrades then
	local GA = TS.GA
	E.bags[0].items[5] = { 2000, 1 }
	E.bags[0].items[6] = { 2006, 1 }
	E.bags[0].items[7] = { 2007, 1 }
	local cf = _G.ContainerFrame1 or M.createFrame("Frame", "ContainerFrame1", _G.UIParent)
	cf:SetID(0)
	for i = 1, 16 do
		local b = _G["ContainerFrame1Item" .. i] or M.createFrame("Button", "ContainerFrame1Item" .. i, cf)
		b:SetID(i)
		b:Show()
	end
	cf:Show()
	GA.Upgrades:Wipe()
	M.fire("BAG_UPDATE_DELAYED")
	M.advance(1)
	local ups = GA:ScanBags() or {}
	local want = {}
	for _, r in ipairs(ups) do if r.bag == 0 then want[r.bagSlot] = true end end
	local same, marked = true, 0
	for i = 1, 16 do
		local b = _G["ContainerFrame1Item" .. i]
		local on = b.TempoUpgrade and b.TempoUpgrade:IsShown() or false
		if on then marked = marked + 1 end
		if on ~= (want[i] == true) then same = false end
	end
	check(same, "GearAdvisor: flechas de mejora en las mismas casillas que la lista de mejoras (" .. marked .. ")")
	out("  bolsas: " .. marked .. " flechas de mejora")
	GA.db.bagArrows = false
	GA.Upgrades:RefreshBags()
	local anyOn = false
	for i = 1, 16 do local b = _G["ContainerFrame1Item" .. i] if b.TempoUpgrade and b.TempoUpgrade:IsShown() then anyOn = true end end
	check(not anyOn, "GearAdvisor: sin flechas si se desactivan")
	GA.db.bagArrows = true
	-- flecha dorada: como mucho una por ranura (la mejor mejora de esa ranura)
	local perSlot, golds = {}, 0
	GA.Upgrades:RefreshBags()
	for i = 1, 16 do
		local b = _G["ContainerFrame1Item" .. i]
		if b.TempoUpgrade and b.TempoUpgrade:IsShown() and b.TempoUpgradeBest then
			golds = golds + 1
			local link = M.bagLink(0, i)
			local _, _, where = GA.Upgrades:Check(link)
			perSlot[where] = (perSlot[where] or 0) + 1
		end
	end
	local oneEach = true
	for _, n in pairs(perSlot) do if n > 1 then oneEach = false end end
	check((marked == 0 or golds > 0) and oneEach, "GearAdvisor: flecha dorada en la mejor mejora de cada ranura (" .. golds .. ")")
	-- gemas: respetar colores con bono o la mejor en todos
	if GA.FLAVOR == "TBC" then
		local p1 = GA.Gems:Plan({ sockets = 2 }, { weights = { STR = 1, STA = 0.5 } }, { R = 1, B = 1 }, { STR = 3 })
		check(p1.matched and math.abs(p1.value - 18) < 0.01, "GearAdvisor: gemas por color + bono (" .. tostring(p1.value) .. ")")
		local p2 = GA.Gems:Plan({ sockets = 2 }, { weights = { STR = 1 } }, { R = 1, B = 1 }, { STR = 3 })
		check(not p2.matched and math.abs(p2.value - 16) < 0.01, "GearAdvisor: sin bono si no compensa (" .. tostring(p2.value) .. ")")
		local adv = GA.Gems:Advice({ sockets = 2, gemInfo = { colors = { R = 1, B = 1 }, bonus = { STR = 3 } } }, { weights = { STR = 1, STA = 0.5 } })
		check(adv and adv:find("Gemas:") and adv:find("con bono"), "GearAdvisor: consejo de gemas en el tooltip (" .. tostring(adv) .. ")")
	end
	-- especialización por talentos con C_SpecializationInfo (Classic Era / Forever), guardada
	if not GA.AtLeast("MISTS") then
		local oldCSI, oldTab = _G.C_SpecializationInfo, _G.GetTalentTabInfo
		_G.GetTalentTabInfo = nil
		_G.C_SpecializationInfo = { GetSpecializationInfo = function(i) return i, "x", "", 0, "DAMAGER", 1, ({ 0, 7, 0 })[i] end }
		GA.charDB.lastSpec, GA.charDB.specOverride = nil, "AUTO"
		local k1, src1 = GA:DetectSpec()
		check(src1 == "talents" and k1 == GA.CLASSIC_TAB_TO_SPEC.PALADIN[2] and GA.charDB.lastSpec == k1, "GearAdvisor: detecta la especialización por talentos (" .. tostring(k1) .. ")")
		_G.C_SpecializationInfo = { GetSpecializationInfo = function() return nil end }
		local k2, src2 = GA:DetectSpec()
		check(k2 == k1 and src2 == "talents", "GearAdvisor: recuerda la especialización si los talentos aún no han cargado")
		_G.C_SpecializationInfo, _G.GetTalentTabInfo = oldCSI, oldTab
		GA.charDB.specOverride = GA:GetClassSpecs()[1]
		check(GA:DetectSpec() == GA:GetClassSpecs()[1], "GearAdvisor: especialización elegida a mano se guarda")
		GA.charDB.specOverride, GA.charDB.lastSpec = "AUTO", nil
		GA:InvalidateContext()
	end
	-- pesos importados con una cadena "( Nombre: v1: ... )" o una lista "Estadística=valor"
	local spec = GA:DetectSpec()
	local okW, nW = GA:ImportWeights('( Simulación: v1: "X": Class=Paladin, Strength=2.5, Stamina=1 )', spec)
	local cw = GA.db.customWeights[GA.FLAVOR] and GA.db.customWeights[GA.FLAVOR][spec]
	check(okW and nW == 2 and cw and cw.STR == 2.5 and cw.STA == 1, "GearAdvisor: importa una cadena de pesos")
	GA:ClearCustomWeights(spec)
	check(GA:ExportWeights(spec):find("^%( Allegro: v1:"), "GearAdvisor: exporta sus pesos")
	-- 3.5.1: pesos de Forever revisados con las guías publicadas tras el lanzamiento
	if GA.FLAVOR == "FOREVER" then
		local W = GA.WEIGHTS.FOREVER
		-- 4.1: la pericia solo cuenta por la mascota (MythicSim): siempre por detrás del crítico
		check((W.HUNTER_MARKSMANSHIP.EXPPCT or 0) < W.HUNTER_MARKSMANSHIP.CRITPCT and (W.HUNTER_BEASTMASTERY.EXPPCT or 0) < W.HUNTER_BEASTMASTERY.CRITPCT,
			"GearAdvisor: cazadores con la pericia por detrás del crítico (solo la aprovecha la mascota)")
		check(W.PRIEST_SHADOW.SPELLHITPCT == nil and W.MAGE_FIRE.SPELLCRITPCT == nil,
			"GearAdvisor: golpe y crítico fusionados sin claves antiguas")
		-- 1.1.0: MythicSim mide el poder con hechizos de Reprensión cerca de la Fuerza (1.4.5: referencia del 17 dic,
		-- «Strength ≈ Spell damage», 0,98 de Fuerza por punto; antes 1,77); el golpe sigue al menos al nivel del crítico
		-- 1.6.0: 0,86 de Fuerza por punto: desde el mantenimiento del 22 dic los aceites y el chile no escalan con él
		check(math.abs(W.PALADIN_RETRIBUTION.SP / W.PALADIN_RETRIBUTION.STR - 0.862) < 0.05
			and W.PALADIN_RETRIBUTION.HITPCT >= W.PALADIN_RETRIBUTION.CRITPCT,
			"GearAdvisor: Reprensión con poder con hechizos ≈ fuerza (MythicSim) y golpe >= crítico")
		check(W.WARRIOR_FURY.EXPPCT >= W.WARRIOR_FURY.CRITPCT and W.WARRIOR_FURY.HITPCT >= W.WARRIOR_FURY.EXPPCT, -- 1.1.0: >= (crítico de MythicSim)
			"GearAdvisor: Furia con golpe >= pericia > crítico")
		-- 1.1.0: los pesos de daño de MythicSim llegan a las 20 especializaciones de daño, y el hotfix del Aguante a todas
		local nSim = 0
		for _ in pairs(GA.SIM_APPLIED or {}) do nSim = nSim + 1 end
		check(nSim == 20 and math.abs(W.SHAMAN_ELEMENTAL.HASTEPCT - 11.847) < 0.01 and W.SHAMAN_ELEMENTAL.HITPCT == 14.5 -- 1.7.0: MythicSim y ForeverDB del 26 dic
			and math.abs(W.MAGE_ARCANE.STA - 0) < 1 and math.abs(W.WARRIOR_ARMS.STA - 0.6 * 15 / 13.5) < 0.001
			and math.abs(W.WARRIOR_PROTECTION.DEF - 2.52 / (15 / 13.5)) < 0.001 and W.WARRIOR_PROTECTION.STA == 2.1,
			"GearAdvisor: pesos de daño de MythicSim (" .. nSim .. " especializaciones) y hotfix del Aguante")
		-- 4.9.2: los tanques de Forever, con la escala de referencia corregida (Defensa del guardián ~0,9 de Aguante)
		check(W.SHAMAN_ENHANCEMENT.STR > W.SHAMAN_ENHANCEMENT.INT and W.PALADIN_PROTECTION.STA > 1
			and W.DRUID_GUARDIAN.DEF / W.DRUID_GUARDIAN.STA > 0.77 and W.DRUID_GUARDIAN.DEF / W.DRUID_GUARDIAN.STA < 0.86, -- 1.1.0: x0,9 (hotfix del Aguante)
			"GearAdvisor: ajustes de Mejora (arreglo del 12 nov) y de los tanques de Forever")
		-- 4.9.0: el equilibrado de todas las especializaciones respeta lo que dan las estadísticas (cliente, nivel 60)
		local bad = {}
		for sk, w in pairs(W) do
			local cls = sk:match("^(%u+)_")
			if w.STR and w.AP and (cls == "WARRIOR" or cls == "PALADIN" or cls == "SHAMAN" or cls == "DRUID") then
				local r = w.STR / (2 * w.AP)
				if r < 0.95 or r > 1.1 then bad[#bad + 1] = ("%s Fuerza/2PA %.2f"):format(sk, r) end
			end
			if cls == "ROGUE" and w.STR ~= w.AP then bad[#bad + 1] = sk .. " Fuerza ~= PA" end
			-- 4.9.2: lo que da la Agilidad según el cliente (foreverdb/stats/<clase>), incluida su armadura (2 por punto);
			-- en el cazador, la Fuerza da poder de ataque cuerpo a cuerpo y un objeto de poder de ataque da los dos
			local mech
			local arm = 2 * (w.ARMOR or 0)
			if cls == "ROGUE" then mech = w.AP + w.CRITPCT / 29 + arm
			elseif cls == "HUNTER" then
				mech = 2 * w.RAP + (w.STR or 0) + w.CRITPCT / 52.9 + arm
				if math.abs(w.AP - w.RAP - (w.STR or 0)) > 0.01 * w.AP then bad[#bad + 1] = sk .. " PA ~= a distancia + cuerpo a cuerpo" end
			elseif sk == "DRUID_FERAL" then mech = w.FERALAP + w.CRITPCT / 20 + arm end
			-- 4.9.3: 14 de poder de ataque = 1 de DPS en cada golpe del arma (cliente), así que el poder de ataque vale al
			-- menos lo que el DPS del arma / 14
			if cls == "HUNTER" and w.RAP * 14 < w.RDPS * 0.995 then bad[#bad + 1] = sk .. " PA a distancia < DPS a distancia/14" end
			if cls == "ROGUE" and w.AP * 14 < w.DPS * 0.995 then bad[#bad + 1] = sk .. " PA < DPS/14" end
			if mech and (w.AGI / mech < 0.99 or w.AGI / mech > 1.01) then
				bad[#bad + 1] = ("%s Agilidad x%.2f de lo que da"):format(sk, w.AGI / mech)
			end
			if w.HITPCT and w.CRITPCT and w.HITPCT < w.CRITPCT then bad[#bad + 1] = sk .. " golpe < crítico" end
		end
		table.sort(bad)
		check(#bad == 0, "GearAdvisor: pesos de Forever coherentes con lo que da cada estadística (" .. table.concat(bad, ", ") .. ")")
		-- 1.4.0: consenso de fuentes (tools/consensus/update.py). Las guías mueven cada peso como mucho x0,5-x2 (la
		-- mecánica se comprueba arriba); los planes de talentos de consenso suman 51 con el reparto de cada árbol y
		-- respetan los requisitos; el legado cabe en 16 puntos y se puede comprar en ese orden
		local nCons, cBad = 0, {}
		for sk, a in pairs(GA.CONSENSUS_APPLIED or {}) do
			nCons = nCons + 1
			for k, ch in pairs(a.changed or {}) do
				if ch[2] < ch[1] * 0.499 or ch[2] > ch[1] * 2.001 then cBad[#cBad + 1] = sk .. " " .. k end
				if W[sk] and W[sk][k] == nil then cBad[#cBad + 1] = sk .. " " .. k .. " sin peso" end
			end
		end
		table.sort(cBad)
		check(nCons >= 25 and #cBad == 0, "GearAdvisor: consenso de pesos con las guías (" .. nCons .. " especializaciones"
			.. (#cBad > 0 and ("; " .. table.concat(cBad, ", ")) or "") .. ")")
		local nPlans, tBad = 0, {}
		for sk, plan in pairs(GA.TALENT_PLANS.FOREVER or {}) do
			if plan.consensus then
				nPlans = nPlans + 1
				local pl = plan.plans.RAID or plan.plans.LEVELING
				local per = { 0, 0, 0 }
				for _, e in ipairs(pl.list or {}) do per[e[1]] = per[e[1]] + e[2] end
				local sp = pl.split or {}
				if (sp[1] or 0) + (sp[2] or 0) + (sp[3] or 0) ~= 51 then tBad[#tBad + 1] = sk .. " reparto" end
				for i = 1, 3 do if per[i] ~= (sp[i] or 0) then tBad[#tBad + 1] = sk .. " árbol " .. i end end
				if not (plan.src or ""):find("^Consenso de ") or not plan.date then tBad[#tBad + 1] = sk .. " fuente/fecha" end
				for _, e in ipairs(pl.list or {}) do
					if type(e[5]) ~= "string" or not e[5]:find("fuentes") then tBad[#tBad + 1] = sk .. " " .. tostring(e[3]) .. " sin motivo" break end
				end
			end
		end
		table.sort(tBad)
		check(nPlans >= 25 and #tBad == 0, "GearAdvisor: planes de talentos por consenso (" .. nPlans .. " especializaciones"
			.. (#tBad > 0 and ("; " .. table.concat(tBad, ", ")) or "") .. ")")
		local LP = TS.LevelingPage
		local lg = LP and LP.Legacy and LP.Legacy()
		local lBad = {}
		if lg then
			local by = {}
			for _, pk in ipairs(lg.perks) do by[pk[3]] = pk end
			for goal, b in pairs(lg.builds) do
				local have, tree, total = {}, {}, 0
				for _, step in ipairs(b.order or {}) do
					for _ = 1, step[2] do
						local pk = by[step[1]]
						if not pk then lBad[#lBad + 1] = goal .. " " .. tostring(step[1]) break end
						local r = have[pk[3]] or 0
						if r >= pk[2] then lBad[#lBad + 1] = goal .. " " .. pk[3] .. " por encima del máximo" end
						if (tree[pk[1]] or 0) - r < pk[4] then lBad[#lBad + 1] = goal .. " " .. pk[3] .. " sin los puntos del árbol" end
						if pk[5] and (have[pk[5]] or 0) < (by[pk[5]] and by[pk[5]][2] or 99) then lBad[#lBad + 1] = goal .. " " .. pk[3] .. " sin " .. pk[5] end
						have[pk[3]] = r + 1
						tree[pk[1]] = (tree[pk[1]] or 0) + 1
						total = total + 1
					end
				end
				if total ~= (lg.cap or 16) then lBad[#lBad + 1] = goal .. " " .. total .. " puntos" end
			end
			local rows, n = LP.LegacyRows("LEVELING")
			if #rows == 0 or n ~= (lg.cap or 16) then lBad[#lBad + 1] = "filas de la página" end
		end
		table.sort(lBad)
		check(lg and lg.builds.LEVELING and lg.builds.ENDGAME and #lBad == 0,
			"Subida: builds de legado de 16 puntos que se pueden comprar en su orden (" .. table.concat(lBad, ", ") .. ")")
	end
	-- puntuación de equipo propia (valor y color de la calidad)
	local v, il, _, ql = GA.Score.Item(E.link(2000))
	local tv, til, ready, tq = GA.Score.Unit("player")
	check(v > 0 and il > 0 and ql and tv > 0 and til > 0 and ready and tq >= 0, "GearAdvisor: puntuación del objeto y del equipo (" .. v .. ", " .. tv .. ")")
	check(GA.Score.Text(tv, tq):find("^|cff%x%x%x%x%x%x"), "GearAdvisor: puntuación con el color de la calidad")
	-- comparar (ventana suelta)
	noShell(function()
		SlashCmdList["GEARADVISOR"]("comparar " .. E.link(2000))
		local cw = _G.AllegroCompare
		check(cw and cw:IsShown(), "GearAdvisor: ventana de comparar")
		local rows = 0
		for _, r in ipairs(cw and cw.rows or {}) do if r[1]:IsShown() then rows = rows + 1 end end
		check(rows >= 2 and cw.right.link ~= nil, "GearAdvisor: comparar muestra estadística por estadística (" .. rows .. ")")
		check(cw.total:GetText() and cw.total:GetText():find("Puntuación"), "GearAdvisor: comparar muestra la puntuación")
		cw:Hide()
	end)
	-- comparar (página de la ventana única)
	if TS.Shell and TS.Shell:Enabled() then
		local S = TS.Shell
		SlashCmdList["GEARADVISOR"]("comparar " .. E.link(2000))
		local pg = TS.ComparePage.frame
		check(S.frame:IsShown() and S.current == "COMPARE" and pg and S.native.COMPARE == pg and pg:IsVisible(),
			"comparar: /ga comparar abre la página Comparar")
		check(not (_G.AllegroCompare and _G.AllegroCompare:IsShown()), "comparar: sin la ventana suelta con la ventana única")
		local c = pg.cmp
		local rows = 0
		for _, r in ipairs(c.rows) do if r[1]:IsShown() then rows = rows + 1 end end
		check(rows >= 2 and c.right.link == E.link(2000) and GA.Upgrades.sel.right == E.link(2000),
			"comparar: la página muestra estadística por estadística (" .. rows .. ")")
		check((c.total:GetText() or ""):find("Puntuación") and not c.help:IsShown(), "comparar: la página muestra la puntuación")
		local _, _, _, x1 = pg.cmp:GetPoint(1)
		local _, rel = pg.cand:GetPoint(1)
		check(rel == pg.cmp and x1 == 0, "comparar: candidatos a la derecha de la comparación")
		check(pg.cand.list.rows[1] and pg.cand.list.rows[1]:IsShown() and pg.cand.list.rows[1].link == E.link(2000),
			"comparar: el objeto entra en la lista de candidatos de la página")
		-- cambiar de lado, lo que llevas y vaciar
		local left = GA.Upgrades.sel.left
		c.swap:GetScript("OnClick")(c.swap, "LeftButton")
		check(GA.Upgrades.sel.left == E.link(2000) and GA.Upgrades.sel.right == left, "comparar: cambiar de lado")
		c.swap:GetScript("OnClick")(c.swap, "LeftButton")
		GA.Upgrades:SetItem("left", nil)
		c.worn:GetScript("OnClick")(c.worn, "LeftButton")
		check(GA.Upgrades.sel.left == left, "comparar: poner a la izquierda lo que llevas")
		-- arrastrar y vaciar con clic derecho
		local cursor = E.link(2006)
		local oldCursor, oldClear = _G.GetCursorInfo, _G.ClearCursor
		_G.GetCursorInfo = function() if cursor then return "item", 2006, cursor end end
		local cleared = false
		_G.ClearCursor = function() cleared = true cursor = nil end
		c.right:GetScript("OnReceiveDrag")(c.right)
		check(GA.Upgrades.sel.right == E.link(2006) and not cleared and c.right.link == E.link(2006), "comparar: arrastrar a la casilla de la página (sin tocar el cursor)")
		cursor = E.link(2001)
		c.left:GetScript("OnMouseUp")(c.left, "LeftButton")
		check(GA.Upgrades.sel.left == E.link(2001) and not cleared, "comparar: clic con un objeto en el cursor (página, sin tocar el cursor)")
		-- con el objeto aún en el ratón, el clic derecho vacía la casilla (no la vuelve a llenar)
		c.right:GetScript("OnMouseUp")(c.right, "RightButton")
		_G.GetCursorInfo, _G.ClearCursor = oldCursor, oldClear
		check(GA.Upgrades.sel.right == nil and c.rightName:GetText() == TS.L.CMP_EMPTY_SLOT, "comparar: clic derecho vacía la casilla de la página")
		c.clear:GetScript("OnClick")(c.clear, "LeftButton")
		check(GA.Upgrades.sel.left == nil and c.help:IsShown(), "comparar: vaciar las dos casillas muestra la ayuda")
		GA.Candidates:Clear()
		check(pg.cand.empty:IsShown(), "comparar: lista de candidatos vacía con su explicación")
		S.frame:Hide()
	end
	E.bags[0].items[5], E.bags[0].items[6], E.bags[0].items[7] = nil, nil, nil
end

-- 3.12: versión del juego, compilación del cliente y versión de la suite de los compañeros
do
	local V, A = TS.Version, TS.API
	local function chatHas(pat)
		for i = #M.chat, math.max(1, #M.chat - 6), -1 do
			if tostring(M.chat[i]):find(pat) then return true end
		end
		return false
	end
	check(TS.BUILT_FOR and V:GameStatus() == "ok", "versión: hecho para esta versión del juego (" .. tostring(A.INTERFACE) .. ")")
	local st, _, best = V:GameStatus(16002)
	check(st == "newer" and best == 16001, "versión: Forever 1.60.2 se ve como más nueva que la 1.60.1")
	check(V:GameStatus(90000) == "unsupported", "versión: cliente desconocido")
	check(V.IsNewer("3.12.1", "3.12.0") and not V.IsNewer("3.9.0", "3.12.0"), "versión: comparar 3.12.1 > 3.12.0 > 3.9.0")
	-- el juego sube de versión: un aviso, una sola vez
	local realIface, realBuild = A.INTERFACE, A.BUILD
	local top = A.INTERFACE or 0
	for _, v in ipairs(TS.BUILT_FOR) do
		if V.Family(v) == V.Family(top) and v > top then top = v end
	end
	A.INTERFACE = top + 1
	local n0 = #M.chat
	V:Check()
	check(#M.chat > n0 and chatHas("se ha actualizado"), "versión: avisa si el juego es más nuevo")
	local n1 = #M.chat
	V:Check()
	check(#M.chat == n1, "versión: el aviso del juego más nuevo sale una sola vez")
	A.INTERFACE = realIface
	-- misma versión, compilación nueva del cliente
	A.BUILD = "1000"
	V:Check()
	A.BUILD = "1001"
	local n2 = #M.chat
	V:Check()
	check(#M.chat > n2 and chatHas("compilación 1000 %-> 1001"), "versión: avisa si cambia la compilación del cliente")
	A.BUILD = realBuild
	V:Check()
	-- compañeros: versión de Allegro (los mensajes antiguos de Quest Radar 1.x se ignoran)
	if TS:IsActive("QR") then
		local QV = TS.QR.Version
		check(QV.Outgoing() == "AL" .. TS.VERSION, "versión: se comparte la versión de Allegro")
		QV:OnPeerVersion("1.9.0", "Viejo")
		check(V.newest == nil, "versión: un mensaje antiguo de Quest Radar no cuenta")
		QV:OnPeerVersion("AL99.1.0", "Luis")
		check(V.newest == "99.1.0" and chatHas("99.1.0"), "versión: avisa de una versión más nueva de Allegro de un compañero")
		SlashCmdList["QUESTRADAR"]("version")
		V.newest, V.warnedPeer = nil, nil
	end
	SlashCmdList["ALLEGRO"]("version")
end

-- 3.14: guerrero protección en Forever (guías de Forever)
if TS.FLAVOR == "FOREVER" and TS:IsActive("GA") then
	local GA = TS.GA
	local maxLevel = GA.API.GetMaxLevel()
	local lv = GA:GetContext("WARRIOR_PROTECTION", 30)
	local w = lv and lv.weights or {}
	check(lv and lv.levelingWeights and (w.STR or 0) > (w.DEF or 0) and (w.DPS or 0) > 0,
		"prot: subiendo de nivel manda la Fuerza y el daño del arma sobre la Defensa")
	-- 4.8.4: el guerrero protección se valora como tanque desde el nivel 1: el Aguante manda también al subir
	check((w.STA or 0) > (w.STR or 0) and (w.STA or 0) > (w.AGI or 0) and (w.AGI or 0) > (w.DEF or 0) and (w.STR or 0) > (w.DEF or 0),
		"prot: orden de subida Aguante > Fuerza y Agilidad > Defensa")
	local mx = GA:GetContext("WARRIOR_PROTECTION", maxLevel)
	local m = mx and mx.weights or {}
	local order = {}
	for _, e in ipairs(GA:GetStatPriority(mx, 6, true)) do order[#order + 1] = e.stat end
	-- 4.9.2: escala de referencia corregida: la Defensa (1,2 de Aguante por punto) por delante del Aguante
	check(mx and not mx.levelingWeights and order[1] == "DEF" and order[2] == "STA",
		"prot: al máximo Defensa > Aguante (" .. table.concat(order, " > ") .. ")")
	check((m.AGI or 0) > (m.STR or 0) and (m.STR or 0) >= (m.BLOCKVALUE or 0), "prot: al máximo Agilidad > Fuerza >= Valor de bloqueo")
	check(GA.CAPS.FOREVER.exp.parryPct == 14, "prot: la pericia de tanque vale hasta el 14 % (paradas)")
	local fury = GA:GetContext("WARRIOR_FURY", 30)
	check(fury and not fury.levelingWeights, "prot: las demás especializaciones no cambian al subir")
	-- 4.3.2: la Agilidad del tanque que sube vale lo que da (crítico + esquiva + armadura)
	for _, spec in ipairs({ "WARRIOR_PROTECTION", "PALADIN_PROTECTION" }) do
		local raw = GA.LEVELING_WEIGHTS.FOREVER[spec]
		local parts = (raw.CRITPCT or 0) / 20 + (raw.DODGEPCT or 0) / 20 + 2 * (raw.ARMOR or 0)
		check((raw.AGI or 0) >= parts * 0.95, "prot: la Agilidad de " .. spec .. " cuenta crítico, esquiva y armadura ("
			.. tostring(raw.AGI) .. " frente a " .. string.format("%.2f", parts) .. ")")
	end
	-- El caso real: Hombreras Arcometal (+9 Agi, +5 Agu) frente a Bufas de riña (+8 Fue, +2 Agi, +6 Agu),
	-- las dos de 167 de armadura, guerrero protección nivel 28: peor, pero no un tercio menos
	local c28 = GA:GetContext("WARRIOR_PROTECTION", 28)
	local old = GA:ScoreItem({ stats = { STR = 8, AGI = 2, STA = 6, ARMOR = 167 } }, c28)
	local new = GA:ScoreItem({ stats = { AGI = 9, STA = 5, ARMOR = 167 } }, c28)
	local pct = (new - old) / old * 100
	check(new < old and pct > -15 and pct < -5, "prot: hombreras de Agilidad frente a Fuerza al 28 (" .. string.format("%.1f", pct) .. " %, escala de tanque corregida: -11 %)")
	-- 4.4: subiendo, los % (crítico, golpe...) valen según tu nivel y el maná importa más (guías de subida)
	local arms30 = GA:GetContext("WARRIOR_ARMS", 30).weights
	local arms60 = GA:GetContext("WARRIOR_ARMS", maxLevel).weights
	-- 4.8.3: con la tabla del cliente (10,4 de Agilidad = 1 % de crítico al 30) la Agilidad del guerrero vale lo que da,
	-- algo más que el Aguante de subida; la Fuerza sigue mandando
	check(arms30.STR > arms30.AGI and arms30.STR > arms30.STA and arms30.AGI > arms30.STA * 0.8 and arms30.AGI < arms30.STR * 0.7, -- 1.1.0: crítico de MythicSim
		("subida: guerrero Fuerza por delante; Agilidad (%.2f) junto al Aguante (%.2f) al 30"):format(arms30.AGI, arms30.STA))
	check(arms30.CRITPCT < arms60.CRITPCT * 0.5 and arms60.CRITPCT == GA.WEIGHTS.FOREVER.WARRIOR_ARMS.CRITPCT,
		"subida: el crítico vale menos al 30 que al 60, y al 60 no cambia")
	local hunter30 = GA:GetContext("HUNTER_BEASTMASTERY", 30).weights
	check(hunter30.INT > hunter30.STA, "subida: cazador Intelecto > Aguante (maná)")
	local mage30, mage60 = GA:GetContext("MAGE_FROST", 30).weights, GA:GetContext("MAGE_FROST", maxLevel).weights
	-- 4.9.2: en Forever, sin Intelecto extra al subir (misma escala de referencia a todos los niveles)
	check(math.abs(mage30.INT - mage60.INT) < 1e-9 and mage30.INT > (mage30.CRITPCT or 0) / 10,
		"subida: el Intelecto del mago es el del 60 y vale más que su crítico al 30")
	local shadow30 = GA:GetContext("PRIEST_SHADOW", 30).weights
	check(shadow30.CRITPCT < GA:GetContext("PRIEST_SHADOW", maxLevel).weights.CRITPCT, "subida: también en el perfil de subida del sacerdote")
	if os.getenv("SIM_CASES") then
		local cases = {
			{ "Hombreras", 28, { STR = 8, AGI = 2, STA = 6, ARMOR = 167 }, { AGI = 9, STA = 5, ARMOR = 167 } },
			{ "Escudo", 40, { STR = 7, ARMOR = 711, BLOCKVALUE = 14 }, { STA = 8, ARMOR = 678, BLOCKVALUE = 14 } },
			{ "Escudo sin encantar", 40, { STR = 7, ARMOR = 661, BLOCKVALUE = 14 }, { STA = 8, ARMOR = 678, BLOCKVALUE = 14 } },
			{ "Peto", 40, { AGI = 6, STA = 6, ARMOR = 186 }, { STA = 9, FIRERES = 9, ARMOR = 48 } },
		}
		for _, c in ipairs(cases) do
			local parts = {}
			for _, spec in ipairs({ "WARRIOR_PROTECTION", "WARRIOR_ARMS", "WARRIOR_FURY" }) do
				local ctx = GA:GetContext(spec, c[2])
				local o, n = GA:ScoreItem({ stats = c[3] }, ctx), GA:ScoreItem({ stats = c[4] }, ctx)
				parts[#parts + 1] = spec:gsub("WARRIOR_", "") .. string.format(" %+.1f%%", (n - o) / o * 100)
			end
			io.stderr:write("CASE ", c[1], " (", c[2], "): ", table.concat(parts, "  "), "\n")
		end
	end
	-- 4.8: pesos de subida revisados: golpe con tope contra tu nivel y tanques que se mezclan con su perfil de tanque (ver docs/GearAdvisor_SOURCES.md)
	do
		local oldLevel = E.player.level
		E.player.level = 40
		GA:InvalidateContext()
		local arms = GA:GetContext("WARRIOR_ARMS", 40)
		local w = arms.weights
		-- 4.9.2: al 60, 1 % de golpe vale al menos (1 + 0,25 x 1,2) / 1,2 = 1,08 veces 1 % de crítico (Armas, crítico x2,2);
		-- subiendo, contra monstruos de tu nivel, el golpe queda a 0,8 de esa relación
		local a60 = GA:GetContext("WARRIOR_ARMS", maxLevel).weights
		local hc60, hc40 = a60.HITPCT / a60.CRITPCT, w.HITPCT / w.CRITPCT
		check(hc60 > 1.08 * 0.95 and math.abs(hc40 - 0.8 * hc60) < 1e-6,
			("pesos al subir: golpe / crítico del Armas %.2f al 60 y %.2f al 40"):format(hc60, hc40))
		local hitCap, expCap
		for _, c in ipairs(arms.caps or {}) do
			if c.stat == "HITPCT" then hitCap = c end
			if c.stat == "EXPPCT" then expCap = c end
		end
		check(hitCap and hitCap.cap == 5 and expCap and expCap.cap == 5 and expCap.cap2 == 10,
			"pesos al subir: topes contra monstruos de tu nivel (golpe 5 %, pericia 5 % + paradas hasta 10 %)")
		-- por encima del tope el golpe ya casi no suma
		local under = GA:ScoreItem({ stats = { HITPCT = 1 } }, arms, { capBase = { HITPCT = 0 } })
		local over = GA:ScoreItem({ stats = { HITPCT = 1 } }, arms, { capBase = { HITPCT = 5 } })
		check(under > 0 and over < under * 0.1, "pesos al subir: el golpe por encima del 5 % casi no suma")
		local mage = GA:GetContext("MAGE_FIRE", 40)
		local spellCap
		for _, c in ipairs(mage.caps or {}) do if c.stat == "HITPCT" then spellCap = c end end
		check(spellCap and spellCap.cap == 4, "pesos al subir: tope de golpe con hechizos 4 % contra tu nivel")
		-- el tanque que sube se mezcla con el de tanque según el nivel
		local function ratio(lv)
			local cw = GA:GetContext("WARRIOR_PROTECTION", lv).weights
			return cw.STR / cw.STA
		end
		local r20, r40, r55, r60 = ratio(20), ratio(40), ratio(55), ratio(60)
		check(math.abs(r20 - r60) < 1e-9 and math.abs(r40 - r60) < 1e-9 and math.abs(r55 - r60) < 1e-9,
			("pesos al subir: el prot es tanque desde el nivel 1 (Fuerza/Aguante %.2f = %.2f = %.2f = %.2f)"):format(r20, r40, r55, r60))
		local pal20, pal60 = GA:GetContext("PALADIN_PROTECTION", 20).weights, GA:GetContext("PALADIN_PROTECTION", 60).weights
		-- 4.9.1: el paladín protección también es tanque desde el nivel 1 (misma relación Fuerza / Aguante que al 60)
		check(math.abs(pal20.STR / pal20.STA - pal60.STR / pal60.STA) < 1e-6, "pesos al subir: el paladín protección, tanque desde el nivel 1")
		local c40p = GA:GetContext("WARRIOR_PROTECTION", 40)
		check(#(c40p.caps or {}) > 0, "pesos al subir: el prot también tiene topes al subir")
		for _, c in ipairs(c40p.caps or {}) do
			check(c.stat ~= "DEF", "pesos al subir: sin tope de defensa mientras subes (solo cuenta contra jefes)")
		end
		-- el escudo de tus capturas (+7 Fuerza por +8 Aguante y 33 de armadura menos): mejora pequeña para el tanque
		local oldShield = GA:ScoreItem({ stats = { STR = 7, ARMOR = 711, BLOCKVALUE = 14 } }, c40p)
		local newShield = GA:ScoreItem({ stats = { STA = 8, ARMOR = 678, BLOCKVALUE = 14 } }, c40p)
		local dShield = (newShield - oldShield) / oldShield
		check(dShield > 0.05 and dShield < 0.15,
			("pesos al subir: el escudo de +8 Aguante es una mejora a nivel 40 (%+.1f %%)"):format(dShield * 100))
		-- Furia y Armas valoran igual la armadura (antes el Furia no la contaba)
		local fury40 = GA:GetContext("WARRIOR_FURY", 40)
		check((fury40.weights.ARMOR or 0) > 0 and fury40.weights.ARMOR == arms.weights.ARMOR,
			"pesos al subir: el Furia valora la armadura como el Armas")
		-- las resistencias se leen de GetItemStats (RESISTANCE2_NAME = Fuego, 4 = Escarcha...)
		local conv = GA.ConvertItemStats({ RESISTANCE2_NAME = 9, RESISTANCE4_NAME = 5, RESISTANCE0_NAME = 48, ITEM_MOD_STAMINA_SHORT = 9 })
		check(conv.FIRERES == 9 and conv.FROSTRES == 5 and conv.ARMOR == 48 and conv.STA == 9,
			"pesos al subir: las resistencias de los objetos se leen (Fuego 9, Escarcha 5)")
		-- las resistencias cuentan (fórmula: 0,078 de Aguante por punto mientras subes, 15 de vida por Aguante)
		local resSta = (c40p.weights.FIRERES or 0) / c40p.weights.STA
		check(math.abs(resSta - 0.078) < 1e-6, ("pesos al subir: 1 de resistencia = %.3f de Aguante (fórmula 0,078)"):format(resSta))
		-- 4.8.1: la armadura del tanque que sube sale de la fórmula de reducción (≈0,04 de Aguante por punto)
		local armorSta = c40p.weights.ARMOR / c40p.weights.STA
		check(armorSta > 0.03 and armorSta < 0.05,
			("pesos al subir: 1 de armadura del tanque = %.3f de Aguante (fórmula: 0,031-0,044)"):format(armorSta))
		-- 4.8.1: coherencia del guerrero: Fuerza = 2 de poder de ataque; el crítico del tanque por punto de Fuerza,
		-- al menos el de Armas (el crítico multiplica todo el daño; la Fuerza solo la parte del poder de ataque)
		local pw = c40p.weights
		local strAp = pw.STR / (2 * pw.AP)
		check(strAp > 0.9 and strAp < 1.2, ("pesos al subir: Fuerza = 2 de poder de ataque en el prot (x%.2f)"):format(strAp))
		-- 4.8.3: los % del tanque también se escalan con el nivel: el crítico, como los de los demás, y 1 % de esquiva
		-- cerca de la vida efectiva (vida / 1.000 de Aguante, 60 de vida por nivel)
		local p28 = GA:GetContext("WARRIOR_PROTECTION", 28).weights
		local base = GA.WEIGHTS.FOREVER.WARRIOR_PROTECTION
		local f28 = (28 / maxLevel) ^ 1.5
		check(math.abs(p28.CRITPCT / p28.STA - base.CRITPCT / base.STA * f28) < 1e-9,
			("pesos al subir: 1 %% de crítico del prot al 28 = el del 60 por (28/60)^1,5 (%.2f de Aguante)"):format(p28.CRITPCT / p28.STA))
		for _, lvl in ipairs({ 28, 40 }) do
			local pl = GA:GetContext("WARRIOR_PROTECTION", lvl).weights
			-- 4.9.2: la esquiva del 60 (escala de referencia corregida) por (nivel / 60)^1,5
			local dodgeSta, want = pl.DODGEPCT / pl.STA, base.DODGEPCT / base.STA * (lvl / maxLevel) ^ 1.5
			check(math.abs(dodgeSta - want) < 1e-6,
				("pesos al subir: 1 %% de esquiva del prot al %d = %.2f de Aguante (la del 60 por el nivel: %.2f)"):format(lvl, dodgeSta, want))
			local def = 0.04 * (3 * pl.DODGEPCT + (pl.PARRYPCT or 0) + (pl.BLOCKPCT or 0))
			-- (4.9.1: con más esquiva, parada y bloqueo la Defensa alcanza a la Agilidad al 40; el Aguante sigue primero)
			check(math.abs(pl.DEF - def) < 1e-9 and pl.DEF < pl.STA,
				("pesos al subir: Defensa del prot al %d = 0,04 %% de esquiva, parada, bloqueo, fallo y crítico (%.3f)"):format(lvl, pl.DEF))
		end
		local p60 = GA:GetContext("WARRIOR_PROTECTION", maxLevel).weights
		check(p60.DEF == GA.WEIGHTS.FOREVER.WARRIOR_PROTECTION.DEF and p60.DODGEPCT == GA.WEIGHTS.FOREVER.WARRIOR_PROTECTION.DODGEPCT,
			"pesos al subir: al 60 la Defensa y la esquiva del prot no cambian")
		-- 4.8.3: la Agilidad por 1 % de crítico de tu nivel sale de la tabla del cliente de Forever (PlayerExpectedStat)
		local plain = GA:GetContext("WARRIOR_ARMS", 40)
		local apc = GA.AgiPerCrit
		check(plain.agiPerCrit == 13.2 and apc("WARRIOR", 1) == 4 and apc("WARRIOR", 28) == 9.8 and apc("WARRIOR", maxLevel) == 20
			and apc("WARRIOR", 85) == 20 and apc("PALADIN", 60) == 19.8 and apc("ROGUE", 60) == 29 and apc("HUNTER", 60) == 52.9,
			"pesos al subir: Agilidad por 1 % de crítico de la tabla del cliente (4 al 1, 9,8 al 28, 13,2 al 40, 20 al 60)")
		-- el guerrero no saca poder de ataque de la Agilidad: vale su crítico y su esquiva (13,2 = 1 % al 40) y 2 de armadura
		for _, spec in ipairs({ "WARRIOR_ARMS", "WARRIOR_FURY", "WARRIOR_PROTECTION" }) do
			for _, lvl in ipairs({ 28, 40, maxLevel }) do
				local cw = GA:GetContext(spec, lvl).weights
				local per = apc("WARRIOR", lvl)
				local parts = (cw.CRITPCT or 0) / per + (cw.DODGEPCT or 0) / per + 2 * (cw.ARMOR or 0)
				check(math.abs(cw.AGI - parts) < 1e-9, ("pesos al subir: Agilidad de %s al %d = lo que da (%.3f = %.3f)"):format(spec, lvl, cw.AGI, parts))
			end
		end
		-- lo que mide el juego (GetCritChanceFromAgility) se sigue leyendo, pero en Forever manda la tabla del cliente
		local oldStat, oldFn = _G.UnitStat, _G.GetCritChanceFromAgility
		_G.UnitStat = function(_, i) if i == 2 then return 70, 70, 0, 0 end return oldStat(_, i) end
		_G.GetCritChanceFromAgility = function() return 5 end -- 70 de Agilidad = 5 % -> 14 por 1 %
		GA:InvalidateContext()
		local measured = GA:GetContext("WARRIOR_ARMS", 40)
		check(math.abs(GA.MeasuredAgiPerCrit() - 14) < 1e-6 and measured.agiPerCrit == 13.2
			and math.abs(measured.weights.AGI - plain.weights.AGI) < 1e-9,
			"pesos al subir: con la tabla del cliente, la medida del juego (14) no cambia nada")
		_G.GetCritChanceFromAgility = function() return 0 end -- dato no creíble: se ignora
		GA:InvalidateContext()
		check(GA.MeasuredAgiPerCrit() == nil and GA:GetContext("WARRIOR_ARMS", 40).agiPerCrit == 13.2,
			"pesos al subir: un dato del juego no creíble se ignora")
		_G.UnitStat, _G.GetCritChanceFromAgility = oldStat, oldFn
		E.player.level = oldLevel
		GA:InvalidateContext()
	end
	-- 4.3.3: la armadura base cuenta para el tanque (un peto de tela no mejora uno de malla por +3 de Aguante)
	local c40 = GA:GetContext("WARRIOR_PROTECTION", 40)
	local mail = GA:ScoreItem({ stats = { AGI = 6, STA = 6, ARMOR = 186 } }, c40)
	local cloth = GA:ScoreItem({ stats = { STA = 9, FIRERES = 9, ARMOR = 48 } }, c40)
	check(cloth < mail * 0.8, "prot: un peto de tela con más Aguante no mejora uno de malla (armadura base)")
end

-- 1.1.0: cada plan de talentos de esta versión trae fuente y fecha, y la ventana las enseña
if TS:IsActive("GA") and TS.GA.TALENT_PLANS and TS.GA.TALENT_PLANS[TS.GA.FLAVOR] then
	local GA, bad, n = TS.GA, {}, 0
	for spec, p in pairs(GA.TALENT_PLANS[GA.FLAVOR]) do
		n = n + 1
		local line = GA.Talents.SourceLine(p)
		if not (p.date and p.date:match("^%d%d%d%d%-%d%d%-%d%d$") and line:find(p.date:sub(1, 4), 1, true) and line:find(p.src or "?", 1, true)) then
			bad[#bad + 1] = spec
		end
	end
	table.sort(bad)
	check(n > 0 and #bad == 0, "GearAdvisor: fuente y fecha en los " .. n .. " planes de talentos (" .. table.concat(bad, ", ") .. ")")
	local es = GA.Talents.FormatDate("2026-12-08")
	check(es == "8 dic 2026" or es == "Dec 8, 2026", "GearAdvisor: fecha del plan legible (" .. tostring(es) .. ")")
end

-- 3.15: talentos recomendados (guerrero protección en Forever) con un árbol simulado en español
if TS.FLAVOR == "FOREVER" and TS:IsActive("GA") then
	local GA = TS.GA
	local Tal = GA.Talents
	local plan = GA.TALENT_PLANS.FOREVER.WARRIOR_PROTECTION
	local function T(name, maxRank, tier) return { name = name, norm = Tal.Norm(name), rank = 0, maxRank = maxRank, tier = tier, meets = true } end
	local function newTree()
		return {
			[1] = { talents = { T("Golpe heroico mejorado", 3, 1), T("Desviación", 5, 1), T("Desgarrar mejorado", 3, 1),
				T("Táctico", 5, 2), T("Heridas profundas", 3, 3), T("Empalar", 2, 4) } },
			[2] = { talents = { T("Voz resonante", 5, 1), T("Crueldad", 5, 1), T("Cólera desenfrenada", 5, 2),
				T("Grito desmoralizador mejorado", 5, 2), T("Enfurecer", 5, 3) } },
			[3] = { talents = { T("Especialización en escudos", 5, 1), T("Ira sangrienta mejorada", 2, 1),
				T("Anticipación", 5, 2), T("Revancha mejorada", 3, 2), T("Dureza", 5, 2),
				T("Desafío", 3, 3), T("Maestro de defensa", 2, 3), T("Atronar mejorado", 3, 3), T("Desarmar mejorado", 3, 3),
				T("Vanguardia", 1, 4), T("Último recurso", 1, 4), T("Muro de escudo mejorado", 2, 4),
				T("Golpe conmocionador", 1, 5), T("Hender armadura mejorado", 3, 5),
				T("Bastión", 5, 6), T("Ira concentrada", 1, 6), T("Embate con escudo", 1, 7) } },
		}
	end
	local function spend(tree)
		local total = 0
		for tab = 1, 3 do
			local n = 0
			for _, t in ipairs(tree[tab].talents) do n = n + t.rank end
			tree[tab].spent = n
			total = total + n
		end
		tree.spent = total
	end
	local function level(planKey, fromLevel, toLevel, tree)
		Tal.owner = plan
		local order, bad = {}, nil
		for lv = fromLevel, toLevel do
			spend(tree)
			local ev = Tal:Evaluate(plan.plans[planKey], tree, lv)
			local t = (ev.nextRow and ev.nextRow.talent) or ev.fallback
			if not t then break end
			local tab
			for i = 1, 3 do for _, x in ipairs(tree[i].talents) do if x == t then tab = i end end end
			if tree[tab].spent < (t.tier - 1) * 5 or t.rank >= t.maxRank then bad = lv end
			t.rank = t.rank + 1
			order[lv] = t.name
		end
		spend(tree)
		return order, bad
	end
	local tree = newTree()
	local order, bad = level("LEVELING", 10, 60, tree)
	if os.getenv("SIM_TALENT_ORDER") then for lv = 10, 60 do io.stderr:write(lv, " ", tostring(order[lv]), "\n") end end
	check(not bad, "talentos: nunca propone un talento bloqueado (" .. tostring(bad) .. ")")
	check(order[10] == "Especialización en escudos" and order[14] == "Especialización en escudos", "talentos: 10-14 Especialización en escudos")
	local function levelOf(name) for lv = 10, 60 do if order[lv] == name then return lv end end end
	check(levelOf("Vanguardia") == 25, "talentos: Vanguardia al 25 (" .. tostring(levelOf("Vanguardia")) .. ")")
	check(levelOf("Embate con escudo") == 40, "talentos: Embate con escudo al 40 (" .. tostring(levelOf("Embate con escudo")) .. ")")
	check(levelOf("Bastión") and levelOf("Bastión") >= 35 and levelOf("Bastión") < 40, "talentos: Bastión en los 35-39")
	check(order[41] == "Crueldad", "talentos: del 41 en adelante, Furia (" .. tostring(order[41]) .. ")")
	-- 4.3.1: la hoja de ruta respeta las flechas del árbol (requisitos)
	do
		local t2 = newTree()
		local spec, bloodrage
		for _, x in ipairs(t2[3].talents) do
			if x.name == "Especialización en escudos" then spec = x end
			if x.name == "Ira sangrienta mejorada" then bloodrage = x end
		end
		spec.reqs = { { list = { bloodrage } } }
		spec.meets = false
		spend(t2)
		local realDetect, realLevel = GA.DetectSpec, GA.PlayerLevel
		GA.DetectSpec = function() return "WARRIOR_PROTECTION", "manual" end
		GA.PlayerLevel = function() return 10 end
		Tal.reader, Tal.unspentReader = function() return t2 end, function() return 1 end
		local road = Tal:Roadmap(4)
		check(road[1] and road[1].name == "Ira sangrienta mejorada" and road[2].name == "Ira sangrienta mejorada"
			and road[3].name == "Especialización en escudos",
			"talentos: la hoja de ruta no propone un talento antes de completar el que lo abre ("
			.. tostring(road[1] and road[1].name) .. ", " .. tostring(road[3] and road[3].name) .. ")")
		check(not Tal.ReqsMet(spec) and bloodrage.rank == 0, "talentos: la simulación no toca tu árbol real")
		Tal.reader, Tal.unspentReader = nil, nil
		GA.DetectSpec, GA.PlayerLevel = realDetect, realLevel
	end
	check(tree[3].spent >= 31 and tree[2].spent >= 15 and tree.spent == 51, "talentos: al 60, Protección hasta Embate y 15 en Furia ("
		.. tree[1].spent .. "/" .. tree[2].spent .. "/" .. tree[3].spent .. ")")
	-- banda: reparto de cero al 60
	local raid = newTree()
	-- (1.4.0) El plan de banda sale ahora del consenso de fuentes; la mecánica se prueba con el plan hecho a mano
	local consRaid = plan.plans.RAID
	if plan.hand and plan.hand.RAID then plan.plans.RAID = plan.hand.RAID end
	local _, badR = level("RAID", 60, 110, raid)
	plan.plans.RAID = consRaid
	local function rank(tr, tab, name) for _, x in ipairs(tr[tab].talents) do if x.name == name then return x.rank end end end
	check(not badR and rank(raid, 3, "Embate con escudo") == 1 and rank(raid, 1, "Heridas profundas") == 3 and rank(raid, 1, "Empalar") == 2
		and (rank(raid, 3, "Atronar mejorado") or 0) == 0,
		"talentos: plan de banda con Embate, Heridas profundas y Empalar, sin Atronar mejorado ("
		.. raid[1].spent .. "/" .. raid[2].spent .. "/" .. raid[3].spent .. ")")
	-- plan de reparto (Reprensión 12/8/31): llena Reprensión, luego Sagrado y luego Protección
	do
		local ret = GA.TALENT_PLANS.FOREVER.PALADIN_RETRIBUTION
		-- (1.4.0) La mecánica del plan de reparto se prueba con el plan hecho a mano (el de verdad sale del consenso)
		if ret.hand and ret.hand.LEVELING then ret = { fill = ret.fill, plans = { LEVELING = ret.hand.LEVELING } } end
		local pt = {
			[1] = { talents = { T("Fuerza divina", 5, 1), T("Intelecto divino", 5, 1), T("Sentencia santificada", 3, 2), T("Sello mejorado", 5, 2), T("Conducto sagrado", 1, 3) } },
			[2] = { talents = { T("Precisión", 3, 1), T("Dureza", 5, 1), T("Bloqueo mejorado", 5, 2) } },
			[3] = { talents = { T("Bendición", 5, 1), T("Sentencia mejorada", 5, 1), T("Desviación", 5, 2), T("Sello de orden", 1, 3),
				T("Convicción", 5, 3), T("Árbitro sagrado", 1, 4), T("Venganza", 5, 4), T("Escudo de vengador", 5, 5),
				T("Arrepentimiento", 1, 6), T("Fervor", 5, 6), T("Ira sin sello", 1, 7) } },
		}
		Tal.owner = ret
		local badSplit, firstHoly, lastRet
		for lv = 10, 60 do
			spend(pt)
			local ev = Tal:Evaluate(ret.plans.LEVELING, pt, lv)
			local t = (ev.nextRow and ev.nextRow.talent) or ev.fallback
			if not t then break end
			local tab
			for i = 1, 3 do for _, x in ipairs(pt[i].talents) do if x == t then tab = i end end end
			if pt[tab].spent < (t.tier - 1) * 5 or t.rank >= t.maxRank then badSplit = lv end
			if tab == 1 and not firstHoly then firstHoly = lv end
			if tab == 3 then lastRet = lv end
			t.rank = t.rank + 1
		end
		spend(pt)
		local function rk(tab, name) for _, x in ipairs(pt[tab].talents) do if x.name == name then return x.rank end end end
		check(not badSplit and pt[1].spent == 12 and pt[2].spent == 8 and pt[3].spent == 31,
			"talentos: reparto 12/8/31 de Reprensión (" .. pt[1].spent .. "/" .. pt[2].spent .. "/" .. pt[3].spent .. ")")
		check(lastRet == 40 and firstHoly == 41, "talentos: Reprensión primero hasta el 40 y Sagrado desde el 41")
		check(rk(3, "Ira sin sello") == 1 and rk(3, "Sello de orden") == 1 and rk(2, "Precisión") == 3, "talentos: talentos clave cogidos (Ira sin sello, Sello de orden, Precisión)")
	end
	-- nombres del cliente en inglés también valen; un talento que no existe se avisa
	local en = { [3] = { spent = 0, talents = { T("Shield Specialization", 5, 1) } }, [1] = { spent = 0, talents = {} }, [2] = { spent = 0, talents = {} }, spent = 0 }
	local ev = Tal:Evaluate(plan.plans.LEVELING, en, 10)
	check(ev.nextRow and ev.nextRow.talent.name == "Shield Specialization" and #ev.missing > 0, "talentos: cliente en inglés y talentos no encontrados")
	-- aviso en el chat con el árbol simulado
	Tal.reader = function() local t = newTree() spend(t) return t end
	Tal.unspentReader = function() return 1 end
	local realDetect = GA.DetectSpec
	GA.DetectSpec = function() return "WARRIOR_PROTECTION", "manual" end
	local n = #M.chat
	SlashCmdList["GEARADVISOR"]("talentos chat")
	local said = table.concat(M.chat, "\n", n + 1)
	check(said:find("Especialización en escudos", 1, true) ~= nil, "talentos: /ga talentos dice el siguiente punto")
	SlashCmdList["GEARADVISOR"]("talentos")
	check(talShown(), "talentos: la ventana se abre")
	talHide()
	Tal.reader, Tal.unspentReader = nil, nil
	GA.DetectSpec = realDetect
end

-- 3.19: Forever lee los talentos del árbol moderno (C_Traits): un árbol por clase con tres grupos
if TS.FLAVOR == "FOREVER" and TS:IsActive("GA") then
	local GA = TS.GA
	local Tal = GA.Talents
	-- Guerrero nivel 28 con 19 puntos gastados en Protección, cliente en español
	local nodes, info, names, nextID = {}, {}, {}, 100
	local function node(group, row, col, name, maxR, rank)
		nextID = nextID + 1
		nodes[#nodes + 1] = nextID
		names[nextID] = name
		info[nextID] = { ID = nextID, posX = col * 600, posY = 1200 + (row - 1) * 600, isVisible = true, groupIDs = { group },
			entryIDs = { nextID }, activeEntry = rank > 0 and { entryID = nextID, rank = rank } or nil,
			currentRank = rank, activeRank = rank, ranksPurchased = rank, maxRanks = maxR, meetsEdgeRequirements = true }
	end
	node(11, 1, 1, "Golpe heroico mejorado", 3, 0)
	node(11, 1, 2, "Desviación", 5, 0)
	node(12, 1, 2, "Crueldad", 5, 0)
	node(12, 2, 2, "Cólera desenfrenada", 5, 0)
	node(13, 1, 2, "Especialización en escudo", 5, 5) -- singular: debe casar igual
	node(13, 1, 3, "Ira sangrienta mejorada", 2, 0)
	node(13, 2, 1, "Revancha mejorada", 3, 3)
	node(13, 2, 2, "Anticipación", 5, 0)
	node(13, 2, 3, "Dureza", 5, 2)
	node(13, 3, 1, "Desafío", 3, 3)
	node(13, 3, 2, "Atronar mejorado", 3, 3)
	node(13, 4, 1, "Vanguardia", 1, 1)
	node(13, 4, 2, "Último recurso", 1, 0)
	node(13, 5, 2, "Golpe conmocionador", 1, 1)
	node(13, 5, 3, "Hender armadura mejorado", 3, 1)
	node(13, 6, 2, "Bastión", 5, 0)
	node(13, 7, 2, "Embate con escudo", 1, 0)
	info[999] = { ID = 999, posX = 0, posY = 0, isVisible = false, groupIDs = { 13 }, entryIDs = { 999 }, currentRank = 0, maxRanks = 1 }
	nodes[#nodes + 1] = 999
	local old = { _G.C_Traits, _G.C_ClassTalents, _G.C_Spell, _G.C_TooltipInfo }
	_G.C_ClassTalents = { GetActiveConfigID = function() return 77 end }
	-- Descripción del juego por rango (cada rango dice cuál es)
	_G.C_TooltipInfo = setmetatable({ GetTraitEntry = function(entryID, rank)
		return { lines = { { leftText = names[entryID] }, { leftText = "Pasivo" },
			{ leftText = ("Efecto del rango %d de %s, con su texto completo."):format(rank or 0, tostring(names[entryID])) } } }
	end }, { __index = old[4] })
	_G.C_Traits = {
		GetConfigInfo = function(id) return id == 77 and { ID = 77, treeIDs = { 900 } } or nil end,
		GetGroupDisplayInfoByTreeID = function() return {
			{ groupID = 13, treeID = 900, orderIndex = 3, displayName = "Protección" },
			{ groupID = 11, treeID = 900, orderIndex = 1, displayName = "Armas" },
			{ groupID = 12, treeID = 900, orderIndex = 2, displayName = "Furia" } } end,
		GetTreeNodes = function() return nodes end,
		GetNodeInfo = function(_, id) return info[id] end,
		GetEntryInfo = function(_, id) return { definitionID = id, maxRanks = 1 } end,
		GetDefinitionInfo = function(id) return { spellID = id } end,
		GetTreeCurrencyInfo = function() return { { traitCurrencyID = 1, quantity = 0, spent = 19 } } end,
	}
	_G.C_Spell = setmetatable({ GetSpellName = function(id) return names[id] end }, { __index = old[3] })
	local realDetect, realLevel = GA.DetectSpec, GA.PlayerLevel
	GA.DetectSpec = function() return "WARRIOR_PROTECTION", "manual" end
	GA.PlayerLevel = function() return 28 end
	Tal.traitsCache = nil
	local tree = Tal:Read()
	check(tree.traits and tree[3].name == "Protección" and tree[1].name == "Armas", "talentos Forever: lee los tres árboles del árbol moderno en orden")
	check(tree.spent == 19 and tree[3].spent == 19 and Tal:Unspent(tree) == 0, "talentos Forever: 19 puntos gastados y ninguno libre ("
		.. tostring(tree.spent) .. ", " .. tostring(Tal:Unspent(tree)) .. ")")
	local bast
	for _, t in ipairs(tree[3].talents) do if t.name == "Bastión" then bast = t end end
	check(bast and bast.tier == 6, "talentos Forever: la fila sale de la posición del nodo (" .. tostring(bast and bast.tier) .. ")")
	check(#tree[3].talents == 13, "talentos Forever: los nodos ocultos no cuentan")
	check(GA.GetTalentTabPoints(3) == 19 and GA.GetTalentTabPoints(1) == 0, "talentos Forever: la especialización se detecta por el árbol moderno")
	local t = Tal.Find(tree, { 3, 5, "Shield Specialization" })
	check(t and t.rank == 5, "talentos Forever: los nombres casan aunque cambie el plural")
	local msg = Tal:Summary()
	check(not msg:find("completo", 1, true) and not msg:find("quedan", 1, true), "talentos Forever: no dice plan completo ni puntos libres (" .. msg .. ")")
	local p = Tal:Plan()
	Tal.owner = p
	local ev = Tal:Evaluate(p.plans.LEVELING, tree, 28)
	local done = 0
	for _, r in ipairs(ev.rows) do if r.state == "done" then done = done + 1 end end
	check(done >= 4, "talentos Forever: marca como hechos los talentos que ya tienes (" .. done .. ")")
	-- con un punto libre, recomienda uno de verdad
	_G.C_Traits.GetTreeCurrencyInfo = function() return { { traitCurrencyID = 1, quantity = 1, spent = 19 } } end
	Tal.traitsCache = nil
	local nt = Tal:Next()
	check(nt ~= nil and Tal:Unspent(Tal:Read()) == 1, "talentos Forever: con un punto libre recomienda dónde ponerlo (" .. tostring(nt and nt.name) .. ")")
	GA.TalentsUI:Open()
	check(talShown(), "talentos Forever: la ventana nueva se abre")
	local prot = GA.TalentsUI.content.cols[3]
	local shown, glowing, bastion = 0, 0, nil
	for _, ic in ipairs(prot.grid or {}) do
		if ic:IsShown() then shown = shown + 1 end
		if ic.glow:IsShown() then glowing = glowing + 1 end
		if ic.talent and ic.talent.name == "Bastión" then bastion = ic end
	end
	local bx, by
	if bastion then _, _, _, bx, by = bastion:GetPoint(1) end
	check(shown == 13 and glowing == 1, "talentos Forever: árbol con iconos y el siguiente punto brillando (" .. shown .. ", " .. glowing .. ")")
	check(by and by < -150 and bx, "talentos Forever: cada talento en su fila (" .. tostring(by) .. ")")
	-- 4.3.1: la descripción es la del rango que tienes y la del siguiente, no la del talento completo
	local function talentNamed(name) for _, x in ipairs(Tal:Read()[3].talents) do if x.name == name then return x end end end
	local dur = talentNamed("Dureza")
	local dd = Tal:Describe(dur)
	check(dd.now and dd.now:find("rango 2 ", 1, true) and dd.next and dd.next:find("rango 3 ", 1, true),
		"talentos: descripción del rango actual (2/5) y del siguiente (3/5) (" .. tostring(dd.now) .. " / " .. tostring(dd.next) .. ")")
	local slam = Tal:Describe(talentNamed("Embate con escudo"))
	check(not slam.now and slam.next and slam.next:find("rango 1 ", 1, true), "talentos: sin puntos, solo lo que da el primero")
	local rev = Tal:Describe(talentNamed("Revancha mejorada"))
	check(rev.now and rev.now:find("rango 3 ", 1, true) and not rev.next, "talentos: al máximo, sin siguiente rango")
	local durIcon
	for _, ic in ipairs(prot.grid or {}) do if ic.talent and ic.talent.name == "Dureza" then durIcon = ic end end
	if durIcon then durIcon:GetScript("OnEnter")(durIcon) end
	local tip = table.concat(GameTooltip.__lines or {}, "\n")
	check(tip:find("Ahora (2/5):", 1, true) and tip:find("rango 2 de Dureza", 1, true) and tip:find("Siguiente rango (3/5):", 1, true)
		and tip:find("rango 3 de Dureza", 1, true) and not tip:find("rango 5 de", 1, true),
		"talentos: el tooltip del árbol enseña tu rango y el siguiente")
	GameTooltip:Hide()
	-- 4.5: el tooltip de la tarjeta "Siguiente punto" no falla (función definida más abajo)
	local okTip, errTip = pcall(GA.TalentsUI.content.nextCard:GetScript("OnEnter"), GA.TalentsUI.content.nextCard)
	check(okTip and table.concat(GameTooltip.__lines or {}, "\n"):find("Siguiente rango", 1, true) ~= nil,
		"talentos: el tooltip de la tarjeta Siguiente punto funciona (" .. tostring(errTip) .. ")")
	GameTooltip:Hide()
	local why = GA.TalentsUI.content.nextCard.why:GetText() or ""
	check(nt and why:find("Con este punto:", 1, true) and why:find(("rango %d de"):format(nt.rank + 1), 1, true),
		"talentos: el siguiente punto dice lo que da ESE punto (" .. why .. ")")
	-- 4.3: hoja de ruta nivel a nivel y aprender el punto recomendado con confirmación
	local road = Tal:Roadmap()
	check(#road >= 10 and road[1].level == 28 and nt and road[1].name == nt.name and road[#road].level <= 60,
		"talentos Forever: hoja de ruta desde el punto libre hasta el máximo (" .. #road .. ")")
	if os.getenv("SIM_ROADMAP") then for _, l in ipairs(Tal:RoadmapLines()) do io.stderr:write(l.text, "\n") end end
	local lines = Tal:RoadmapLines(5)
	check(#lines > 0 and lines[1].text:find(nt and nt.name or "?", 1, true) ~= nil, "talentos Forever: hoja de ruta en texto (" .. tostring(lines[1] and lines[1].text) .. ")")
	local bought, committed
	_G.C_Traits.PurchaseRank = function(cfg, node) bought = node return true end
	_G.C_ClassTalents.CommitConfig = function(cfg) committed = cfg return true end
	local TUI = GA.TalentsUI
	check(TUI.learnTarget ~= nil and GA.TalentsUI.content.nextCard.learn:IsShown(), "talentos Forever: botón Aprender con un punto libre")
	TUI:AskLearn()
	check(M.lastPopup and M.lastPopup.name == "ALLEGRO_GA_LEARN_TALENT" and M.lastPopup.data == TUI.learnTarget,
		"talentos Forever: Aprender pide confirmación")
	if M.lastPopup and M.lastPopup.data then StaticPopupDialogs.ALLEGRO_GA_LEARN_TALENT.OnAccept(nil, M.lastPopup.data) end
	check(nt ~= nil and bought == nt.nodeID and committed == 77, "talentos Forever: al confirmar aprende el talento recomendado")
	talHide()
	local n = #M.chat
	SlashCmdList["GEARADVISOR"]("talentos diag")
	check(table.concat(M.chat, "\n", n + 1):find("C_Traits", 1, true) ~= nil, "talentos Forever: /ga talentos diag dice qué lee")
	_G.C_Traits, _G.C_ClassTalents, _G.C_Spell, _G.C_TooltipInfo = old[1], old[2], old[3], old[4]
	Tal:ClearDescriptions()
	Tal.traitsCache = nil
	GA.DetectSpec, GA.PlayerLevel = realDetect, realLevel
	-- sin poder leer nada: no inventa puntos libres
	Tal.reader = function() return { spent = 0, [1] = { talents = {} }, [2] = { talents = {} }, [3] = { talents = {} } } end
	check(Tal:Unspent(Tal:Read()) == 0 or _G.UnitCharacterPoints ~= nil, "talentos: si no se lee el árbol no se inventan puntos libres")
	Tal.reader = nil
end

-- 3.20: rotación por especialización y macros hechas a partir de ella
if (TS.FLAVOR == "FOREVER" or TS.FLAVOR == "VANILLA") and TS:IsActive("GA") then
	local GA = TS.GA
	local G = GA.Guides
	local book = GA.ROTATIONS[TS.FLAVOR]
	local specs, badKey, tooLong, clash, missingSpec = 0, nil, nil, nil, nil
	for class, tabs in pairs(GA.CLASSIC_TAB_TO_SPEC) do
		if class ~= "DEATHKNIGHT" then
			local spells = GA.ROTATION_SPELLS[class]
			local util = {}
			for _, d in ipairs(GA.MACROS[class] or {}) do util[d[1]] = true end
			for _, spec in ipairs(tabs) do
				local rot = book[spec]
				if not rot then missingSpec = spec else
					specs = specs + 1
					for _, list in ipairs({ rot.single, rot.aoe }) do
						for _, st in ipairs(list or {}) do if not spells[st[1]] then badKey = spec .. ":" .. st[1] end end
					end
					for _, m in ipairs(rot.macros or {}) do
						if m[5] and not spells[m[5]] then badKey = spec .. ":" .. tostring(m[5]) end
						for k in m[4]:gmatch("{(%w+)}") do if not spells[k] then badKey = spec .. ":" .. k end end
						-- con los nombres en español (los más largos) tiene que caber en 255
						local es = m[4]:gsub("{(%w+)}", function(k) return spells[k] and spells[k].es or "" end)
						if #es > 255 then tooLong = spec .. ":" .. m[1] .. " (" .. #es .. ")" end
						if #m[1] > 13 then tooLong = "nombre largo " .. m[1] end
					end
				end
			end
			-- dos especializaciones pueden compartir macro, pero no con el mismo nombre y distinto cuerpo
			local seen = {}
			for _, spec in ipairs(tabs) do
				for _, m in ipairs(book[spec] and book[spec].macros or {}) do
					if seen[m[1]] and seen[m[1]] ~= m[4] then clash = class .. ":" .. m[1] end
					seen[m[1]] = m[4]
				end
			end
		end
	end
	check(specs == 27 and not missingSpec, "rotaciones: las 27 especializaciones de Forever (" .. specs .. ", falta " .. tostring(missingSpec) .. ")")
	check(not badKey, "rotaciones: todos los hechizos de las rotaciones y macros existen (" .. tostring(badKey) .. ")")
	check(not tooLong, "rotaciones: todas las macros caben en 255 letras en español (" .. tostring(tooLong) .. ")")
	check(not clash, "rotaciones: nombres de macro sin choques (" .. tostring(clash) .. ")")
	-- macros del paladín Reprensión del simulador: rotación primero, nombres del cliente
	local realDetect = GA.DetectSpec
	GA.DetectSpec = function() return "PALADIN_RETRIBUTION", "manual" end
	local list = G:GetMacros()
	check(list[1] and list[1].rotation and list[1].key == "ret", "rotaciones: las macros de tu rotación salen primero (" .. tostring(list[1] and list[1].key) .. ")")
	local js
	for _, m in ipairs(list) do if m.key == "judgeseal" then js = m end end
	check(js and not js.body:find("{", 1, true) and js.body:find("/cast ", 1, true), "rotaciones: la macro lleva los nombres de los hechizos")
	local steps = G:RotationSteps(G:GetRotation().single)
	check(#steps >= 4 and steps[1].name and steps[1].when, "rotaciones: pasos con nombre y cuándo")
	-- un hechizo de Forever sin ID usa su nombre en el idioma del cliente
	local hs = G.RotSpellName(GA.ROTATION_SPELLS.PALADIN.hstrike)
	check(hs == "Golpe sagrado" or hs == "Holy Strike", "rotaciones: hechizos nuevos de Forever por nombre (" .. tostring(hs) .. ")")
	-- pestaña de macros con el panel de rotación
	GA.UI:Toggle("MACROS")
	local page = GA.UI.pages.MACROS
	check(page and page.rot and page.rot.steps[1]:IsShown() and page.rot.steps[1].name:GetText() ~= "" and page.rot.head:GetText():find("Reprensi", 1, true),
		"rotaciones: la pestaña de macros enseña tu rotación")
	if _G.GearAdvisorFrame:IsShown() then GA.UI:Toggle("MACROS") end
	if TS.Shell and TS.Shell.frame then TS.Shell.frame:Hide() end
	-- 4.3: las macros solo llevan lo que ya sabes lanzar y se completan solas al aprender más
	local known = { defstance = true, taunt = true, bash = true }
	local body, missing, castable = G.AdaptMacro(
		"#showtooltip {taunt}\n/cast [mod:shift] {cshout}; [nostance:2] {defstance}; [@mouseover,harm,nodead][] {taunt}",
		function(k) return k, known[k] == true end)
	check(castable and not body:find("cshout", 1, true) and body:find("[nostance:2] {defstance}; [@mouseover,harm,nodead][] {taunt}", 1, true)
		and missing[1] == "cshout", "macros: se quitan las opciones con hechizos que aún no conoces")
	body = G.AdaptMacro("#showtooltip {sslam}\n/cast {br}\n/startattack\n/cast {sslam}", function(k) return k, k == "br" end)
	check(body == "#showtooltip {br}\n/cast {br}\n/startattack", "macros: el icono pasa al primer hechizo que conoces (" .. body:gsub("\n", " | ") .. ")")
	body = G.AdaptMacro("/castsequence reset=target {a}, {b}, {c}", function(k) return k, k ~= "b" end)
	check(body == "/castsequence reset=target {a}, {c}", "macros: secuencias sin los hechizos que faltan")
	if E.macros then
		-- Paladín del simulador: Sentencia y Sello de rectitud conocidos, Sello de orden aún no
		local P = GA.ROTATION_SPELLS.PALADIN
		E.knownSpells = { [P.judge.id] = true, [P.sor.id] = true }
		local m
		for _, x in ipairs(G:GetMacros()) do if x.key == "judgeseal" then m = x end end
		check(m ~= nil and m.known and m.later ~= nil and not m.body:find("Hechizo " .. P.soc.id, 1, true),
			"macros: solo lleva lo que ya sabes y avisa de lo que se añadirá")
		if m then
			local ok = G:CreateMacro(m)
			check(ok and E.macros[1] and E.macros[1].body == m.body and E.cursor == nil,
				"macros: crear la macro la guarda sin tocar el cursor")
			-- Aprendes un hechizo nuevo: la macro que no has tocado se pone al día sola
			E.knownSpells[P.soc.id] = true
			local n = G:SyncMacros()
			local now
			for _, x in ipairs(G:GetMacros()) do if x.key == "judgeseal" then now = x end end
			check(n >= 1 and now and E.macros[1].body == now.body and now.body ~= m.body, "macros: se completan solas al aprender hechizos nuevos")
			-- Si la has editado tú, no se toca
			E.macros[1].body = "/say mía"
			E.knownSpells[P.soc.id] = nil
			G:SyncMacros()
			check(E.macros[1].body == "/say mía", "macros: las que has cambiado a mano no se tocan")
		end
		E.knownSpells, E.cursor = nil, nil
		for i = #E.macros, 1, -1 do E.macros[i] = nil end
	end
	GA.DetectSpec = realDetect
end

-- 4.2: el tooltip enseña el valor del objeto para cada especialización de tu clase (una fila cada una)
if TS:IsActive("GA") then
	local GA = TS.GA
	local realDetect = GA.DetectSpec
	local specs = GA:GetClassSpecs()
	local mine = specs[#specs]
	GA.DetectSpec = function() return mine, "manual" end
	GA:InvalidateContext()
	if GA.CompareCacheWipe then GA.CompareCacheWipe() end
	-- tarjeta
	GameTooltip:Hide()
	GameTooltip:SetOwner(UIParent)
	GA:AddTooltipInfo(GameTooltip, E.link(2000))
	local lines = GA.TooltipCardText(GameTooltip) or {}
	local found, firstIdx = 0, nil
	for _, key in ipairs(specs) do
		local name = GA.SpecDisplayName(key)
		for i, l in ipairs(lines) do
			if l:find(name, 1, true) and (l:find("%", 1, true) or l:find(TS.GA.L.NEW, 1, true) or l:find(TS.GA.L.TT_SPEC_UNUSABLE, 1, true)
				or l:find(TS.GA.L.TT_SPEC_EQUIPPED, 1, true) or l:find(TS.GA.L.TT_SPEC_UP, 1, true)) then
				found = found + 1
				if key == mine then firstIdx = i end
				break
			end
		end
	end
	local specLines = {}
	for _, l in ipairs(lines) do
		for _, key in ipairs(specs) do if l:find(GA.SpecDisplayName(key), 1, true) and l:find("%", 1, true) then specLines[#specLines + 1] = l break end end
	end
	check(found == #specs, "tooltip: una fila por especialización (" .. found .. " de " .. #specs .. ")\n    " .. table.concat(lines, "\n    "))
	check(specLines[1] and specLines[1]:find(GA.SpecDisplayName(mine), 1, true), "tooltip: tu especialización, la primera")
	-- modo líneas
	local realCard = GA.db.tooltipCard
	GA.db.tooltipCard = false
	GameTooltip:Hide()
	GameTooltip:SetOwner(UIParent)
	GA:AddTooltipInfo(GameTooltip, E.link(2000))
	local n = 0
	for _, l in ipairs(GameTooltip.__lines or {}) do
		for _, key in ipairs(specs) do if l:find(GA.SpecDisplayName(key), 1, true) then n = n + 1 break end end
	end
	check(n >= #specs, "tooltip: también en modo líneas (" .. n .. ")")
	-- se puede apagar
	GA.db.tooltipCard = realCard
	GA.db.allSpecs = false
	GameTooltip:Hide()
	GameTooltip:SetOwner(UIParent)
	GA:AddTooltipInfo(GameTooltip, E.link(2000))
	local off = 0
	for _, l in ipairs(GA.TooltipCardText(GameTooltip) or {}) do
		for _, key in ipairs(specs) do if key ~= mine and l:find(GA.SpecDisplayName(key) .. "  ", 1, true) then off = off + 1 end end
	end
	check(off == 0, "tooltip: la opción lo apaga")
	GA.db.allSpecs = true
	GameTooltip:Hide()
	GA.DetectSpec = realDetect
	GA:InvalidateContext()
end

-- 4.1.2: nivel de objeto. Classic Era y Forever: el de la base de datos (Wowhead), aunque la API moderna
-- diga otro; la media es la de lo que llevas puesto (los huecos vacíos no la hunden)
if TS:IsActive("GA") and (TS.FLAVOR == "FOREVER" or TS.FLAVOR == "VANILLA") then
	local GA = TS.GA
	local real = GA.API.GetDetailedItemLevelInfo
	GA.API.GetDetailedItemLevelInfo = function() return 99 end
	GA:InvalidateEquipped()
	check(GA.API.GetItemLevel(E.link(2001)) == 10, "nivel de objeto: Forever/Classic usa el de la base de datos aunque la API moderna diga otro")
	local snap = GA:GetEquipmentSnapshot()
	local avg, empty = GA.AverageItemLevel(snap)
	local d1, d8 = snap.items[1], snap.items[8]
	local expect = ((d1 and d1.ilvl or 0) + (d8 and d8.ilvl or 0)) / 2
	check(math.abs(avg - expect) < 0.01 and empty and empty >= 10, "nivel de objeto: la media es la de lo que llevas puesto ("
		.. tostring(avg) .. " / " .. tostring(expect) .. ", vacíos " .. tostring(empty) .. ")")
	local _, til = GA.Score.Unit("player")
	check(math.abs(til - expect) < 0.01, "nivel de objeto: la misma media en el tooltip de puntuación (" .. tostring(til) .. ")")
	local n = #M.chat
	SlashCmdList["GEARADVISOR"]("ilvl")
	local said = table.concat(M.chat, "\n", n + 1)
	check(said:find("Yelmo viejo", 1, true) ~= nil and said:find("no coinciden", 1, true) ~= nil, "nivel de objeto: /ga ilvl enseña cada pieza y avisa si las fuentes no coinciden")
	GA.API.GetDetailedItemLevelInfo = real
	GA:InvalidateEquipped()
end

-- 4.1: el orden que ve el jugador coincide con las guías en los casos que estaban mal
if TS:IsActive("GA") then
	local GA = TS.GA
	local maxLevel = GA.API.GetMaxLevel()
	local function order(spec, n)
		local ctx = GA:GetContext(spec, maxLevel)
		local t = {}
		for _, e in ipairs(ctx and GA:GetStatPriority(ctx, n or 14, true) or {}) do t[#t + 1] = e.stat end
		return t
	end
	local function before(t, a, b)
		local ia, ib
		for i, s in ipairs(t) do if s == a then ia = i end if s == b then ib = i end end
		return ia and ib and ia < ib
	end
	if TS.FLAVOR == "FOREVER" or TS.FLAVOR == "VANILLA" then
		local pw = order("WARRIOR_PROTECTION")
		check(before(pw, "STA", "BLOCKPCT") and before(pw, "DEF", "BLOCKPCT"), "prioridad: el % de bloqueo ya no sale el primero en el guerrero tanque")
		local pp = order("PALADIN_PROTECTION")
		check(before(pp, "STA", "BLOCKPCT") and before(pp, "DEF", "BLOCKPCT"), "prioridad: ni en el paladín tanque")
	end
	if TS.FLAVOR == "FOREVER" then
		local W = GA.WEIGHTS.FOREVER
		check((W.DRUID_FERAL.DPS or 0) > 0, "prioridad: en Forever el DPS del arma cuenta para el druida feral")
		local slow = true
		-- 1.1.0: sin Escarcha, donde MythicSim mide la Celeridad por delante del Crítico
		for _, spec in ipairs({ "MAGE_ARCANE", "MAGE_FIRE", "WARLOCK_DEMONOLOGY", "HUNTER_BEASTMASTERY", "PALADIN_HOLY" }) do
			if (W[spec].HASTEPCT or 0) >= (W[spec].CRITPCT or 0) then slow = spec end
		end
		check(slow == true, "prioridad: en Forever la Celeridad va detrás del Crítico (" .. tostring(slow) .. ")")
		local fury = order("WARRIOR_FURY")
		-- 4.9.2: por 1 % la pericia vale lo que el golpe; por punto de objeto sale delante (1 % de pericia cuesta menos)
		check(before(fury, "EXPPCT", "HITPCT") and before(fury, "HITPCT", "CRITPCT"),
			"prioridad: Furia, Pericia > Golpe > Crítico (por punto de objeto)")
	end
	if TS.FLAVOR == "TBC" or TS.FLAVOR == "WRATH" then
		local r = order("ROGUE_COMBAT")
		check(r[1] == "HIT" and before(r, "AGI", "AP"), "prioridad: TBC/WotLK, golpe hasta el tope primero y la Agilidad delante del PA (" .. table.concat(r, " > ") .. ")")
	end
end

-- Auditoría: SIM_PRIO=archivo vuelca la prioridad que ve el jugador en cada especialización (nivel máximo)
if os.getenv("SIM_PRIO") and TS:IsActive("GA") then
	local GA = TS.GA
	local out = io.open(os.getenv("SIM_PRIO"), "a")
	local keys = {}
	for k in pairs(GA.WEIGHTS[TS.FLAVOR] or {}) do keys[#keys + 1] = k end
	table.sort(keys)
	-- SIM_PRIO_LEVEL=30: la prioridad de subida a ese nivel (por defecto, la del nivel máximo)
	local maxLevel = tonumber(os.getenv("SIM_PRIO_LEVEL") or "") or GA.API.GetMaxLevel()
	for _, spec in ipairs(keys) do
		local ctx = GA:GetContext(spec, maxLevel)
		if ctx then
			local parts = {}
			for _, e in ipairs(GA:GetStatPriority(ctx, 14, true)) do parts[#parts + 1] = e.stat .. "=" .. string.format("%.2f", e.w) end
			out:write(TS.FLAVOR, "\t", spec, "\t", table.concat(parts, " > "), "\n")
		end
	end
	out:close()
end

-- 3.17: talentos por filas de Mists
if TS.FLAVOR == "MISTS" and TS:IsActive("GA") then
	local GA = TS.GA
	local Tal = GA.Talents
	local plan = GA.TALENT_PLANS.MISTS.WARRIOR_FURY.plans.LEVELING
	local N = Tal.Norm
	local function row(a, b, c, sel)
		local r = {}
		for i, n in ipairs({ a, b, c }) do r[i] = { name = n, norm = N(n), selected = (sel == i) } end
		return r
	end
	local tiers = {
		row("Juggernaut", "Double Time", "Warbringer", 1),
		row("Enraged Regeneration", "Second Wind", "Impending Victory", 2),
		row("Staggering Shout", "Piercing Howl", "Disrupting Shout"),
		row("Bladestorm", "Shockwave", "Dragon Roar"), row("Mass Spell Reflection", "Safeguard", "Vigilance"),
		row("Avatar", "Bloodbath", "Storm Bolt"),
	}
	local ev = Tal:EvaluateTiers(plan, tiers, 90)
	check(ev.rows[1].state == "done" and ev.rows[2].state == "other" and ev.nextRow and ev.nextRow.tier == 2,
		"talentos (Mists): fila 1 bien, fila 2 con otro talento y es la siguiente a cambiar")
	local ev30 = Tal:EvaluateTiers(plan, tiers, 30)
	check(ev30.rows[3].state == "locked", "talentos (Mists): la fila 3 se abre al 45")
	Tal.tierReader = function() return tiers end
	local realDetect = GA.DetectSpec
	GA.DetectSpec = function() return "WARRIOR_FURY", "manual" end
	local realLevel = GA.PlayerLevel
	GA.PlayerLevel = function() return 90 end
	local n = #M.chat
	SlashCmdList["GEARADVISOR"]("talentos chat")
	check(table.concat(M.chat, "\n", n + 1):find("Enraged Regeneration", 1, true) ~= nil, "talentos (Mists): /ga talentos dice qué elegir")
	SlashCmdList["GEARADVISOR"]("talentos")
	check(talShown(), "talentos (Mists): la ventana muestra las filas")
	talHide()
	Tal.tierReader, GA.DetectSpec, GA.PlayerLevel = nil, realDetect, realLevel
	local count = 0
	for _ in pairs(GA.TALENT_PLANS.MISTS) do count = count + 1 end
	check(count >= 34, "talentos (Mists): planes para todas las especializaciones (" .. count .. ")")
end

-- 3.17: árbol de héroe en Retail
if TS.FLAVOR == "RETAIL" and TS:IsActive("GA") then
	local GA = TS.GA
	local Tal = GA.Talents
	local realDetect, realLevel = GA.DetectSpec, GA.PlayerLevel
	GA.DetectSpec = function() return "WARRIOR_FURY", "manual" end
	GA.PlayerLevel = function() return 90 end
	Tal.heroReader = function() return "Colossus" end
	local plan = GA.TALENT_PLANS.RETAIL.WARRIOR_FURY.plans.LEVELING
	local text, active, ok = Tal:HeroText(plan)
	check(not ok and active == "Colossus" and text:find("Asesino", 1, true), "héroe: Furia con Coloso no es lo recomendado (Asesino / Thane)")
	Tal.heroReader = function() return "Asesino" end
	check(select(3, Tal:HeroText(plan)), "héroe: el nombre en español también cuenta")
	local n = #M.chat
	SlashCmdList["GEARADVISOR"]("talentos chat")
	check(table.concat(M.chat, "\n", n + 1):find("Thane", 1, true) ~= nil, "héroe: /ga talentos dice el árbol de héroe")
	local none = GA.TALENT_PLANS.RETAIL.PRIEST_SHADOW.plans.LEVELING
	check(select(3, Tal:HeroText(none)), "héroe: sin consenso no se marca nada como malo")
	local count = 0
	for _ in pairs(GA.TALENT_PLANS.RETAIL) do count = count + 1 end
	check(count >= 40, "héroe: todas las especializaciones de Retail (" .. count .. ")")
	SlashCmdList["GEARADVISOR"]("talentos")
	check(talShown(), "héroe: la ventana se abre")
	talHide()
	GA.DetectSpec, GA.PlayerLevel, Tal.heroReader = realDetect, realLevel, nil
end

-- 3.18: ventana única (todas las ventanas dentro de una, con barra lateral)
if TS.Shell and TS.QR.UI then
	local S = TS.Shell
	local GA = TS.GA
	check(S:Enabled(), "ventana única: activada por defecto")
	S:Open("HOME")
	local shell = _G.AllegroShell
	check(shell and shell:IsShown() and S.current == "HOME" and S.native.HOME and S.native.HOME:IsShown(), "ventana única: abre en Inicio")
	local home = S.native.HOME
	check(home and home.hero and home.hero.name:GetText() ~= nil and home.tiles and home.tiles.bags.value:GetText() ~= nil and not home.lastError,
		"ventana única: la página de inicio rellena sus tarjetas (" .. tostring(home and home.lastError) .. ")")
	check(S.navByKey and S.navByKey.HOME and S.navByKey.OPTIONS, "ventana única: barra lateral con secciones")
	if TS:IsActive("GA") and home and home.hero and home.hero.specBtn then
		-- 1.0.1: en Inicio, «[Cambiar especialización]» lleva a Equipo con el menú abierto
		local sb = home.hero.specBtn
		check(sb:IsShown() and (sb.text:GetText() or ""):find(TS.L.GEAR_SPEC_CHANGE, 1, true),
			"inicio: enlace «Cambiar especialización» (" .. tostring(sb.text:GetText()) .. ")")
		sb:GetScript("OnClick")(sb)
		M.advance(0.1, 0.05)
		check(S.current == "GEAR", "inicio: el enlace abre Equipo, con los botones de especialización")
		S:Open("HOME")
	end
	if TS:IsActive("GA") then
		S:Close()
		SlashCmdList["GEARADVISOR"]("")
		local gaf = _G.GearAdvisorFrame
		check(shell:IsShown() and S.current == GA.UI.tab and (S:IsNative(S.current) or (gaf and gaf:GetParent() == S.view)),
			"ventana única: /ga se abre dentro, en la sección de su última pestaña (" .. tostring(S.current) .. ", " .. tostring(GA.UI.tab) .. ")")
		SlashCmdList["GEARADVISOR"]("equipo")
		check(S.current == "GEAR", "ventana única: /ga equipo va a Equipo")
		local hiddenClose = true
		for _, st in pairs(S.mounted) do if #st.hidden == 0 then hiddenClose = false end end
		check(hiddenClose, "ventana única: la ventana encajada pierde su botón de cerrar")
		S:Open("TALENTS")
		check(S.current == "TALENTS" and talShown() and GA.TalentsUI.content:GetParent() == S.native.TALENTS
			and not _G.AllegroTalents, "ventana única: Talentos es nativa (sin ventana encajada)")
		-- Opciones: una sola página con buscador; las claves de antes llevan a su sección
		local OP = TS.OptionsPage
		S:Open("TEMPO")
		check(S.current == "OPTIONS" and OP.section == "tempo" and OP.frame:IsVisible() and OP.frame.pages.tempo:IsShown()
			and not (_G.AllegroPanel and _G.AllegroPanel:IsShown()), "opciones: Tempo y HUD es una sección de la página Opciones")
		check(not S.navByKey.TEMPO and not S.navByKey.ROUTE and not S.navByKey.MODULES and S.navByKey.OPTIONS,
			"opciones: una sola entrada en la barra lateral")
		TS:OpenPanel("route")
		check(S.current == "OPTIONS" and OP.section == "route" and OP.frame.pages.route:IsShown() and not OP.frame.pages.tempo:IsShown(),
			"opciones: /allegro con sección va a esa sección")
		-- todas las secciones se construyen y tienen opciones
		local allOk, nSec = true, 0
		for _, sec in ipairs(OP.frame.sections) do
			OP.Select(sec.key)
			local pg = OP.frame.pages[sec.key]
			nSec = nSec + 1
			if not (pg and #pg.items > 0 and pg:IsShown()) then allOk = false print("  sección vacía: " .. sec.key) end
		end
		check(allOk and nSec >= (TS:IsActive("QR") and 12 or 4), "opciones: todas las secciones se construyen (" .. nSec .. ")")
		-- buscador
		local function search(t)
			OP.frame.search.edit:SetText(t)
			OP.frame.search.edit:GetScript("OnTextChanged")(OP.frame.search.edit, true)
		end
		search(TS.lang == "en" and "minimap" or "minimapa")
		local res = OP.frame.results.data or {}
		local secs = {}
		for _, e in ipairs(res) do secs[e.sec.key] = true end
		local nsecs = 0
		for _ in pairs(secs) do nsecs = nsecs + 1 end
		check(#res >= 2 and nsecs >= (TS:IsActive("QR") and 2 or 1) and OP.frame.results:IsShown(),
			"opciones: el buscador encuentra opciones de varias secciones (" .. #res .. " en " .. nsecs .. ")")
		local row1 = OP.frame.results.rows[1]
		local e1 = row1 and row1.entry or { sec = {}, widget = {} }
		if row1 then row1:GetScript("OnClick")(row1) end
		check(row1 and OP.section == e1.sec.key and OP.frame.search:GetText() == "" and e1.widget.flash and e1.widget.flash:IsShown()
			and OP.frame.pages[e1.sec.key]:IsShown() and not OP.frame.results:IsShown(), "opciones: clic en un resultado lleva a la opción")
		search("zzzzqq")
		check(OP.frame.noResults:IsShown() and #OP.frame.results.data == 0, "opciones: búsqueda sin resultados")
		search("")
		-- cambiar una opción desde la página
		if TS:IsActive("QR") then
			OP.Select("qr:minimap")
			local tog = OP.frame.pages["qr:minimap"].items[1]
			local before = TS.QR:Get("minimap.enabled")
			tog:GetScript("OnClick")(tog)
			check(TS.QR:Get("minimap.enabled") == not before, "opciones: un interruptor de Quest Radar cambia su opción")
			tog:GetScript("OnClick")(tog)
			check(TS.QR:Get("minimap.enabled") == before, "opciones: y vuelve a cambiarla")
			TS.QR:ToggleConfig("tracker")
			check(S.current == "OPTIONS" and OP.section == "qr:tracker", "opciones: /qr opciones de una sección")
		end
		-- modo sencillo/avanzado: rehace las secciones de la suite sin cerrar la página
		OP.Select("tempo")
		local oldPage = OP.frame.pages.tempo
		TS.Tempo.Options:Rebuild()
		check(OP.frame.pages.tempo ~= oldPage and OP.frame.pages.tempo:IsShown() and S.frame:IsShown(), "opciones: rehacer al cambiar de modo")
		-- GearAdvisor y Mazmorras desde la página
		if TS:IsActive("GA") then
			OP.Select("ga")
			local items = TS.GA.UI.OptionItems()
			local tog = OP.frame.pages.ga.items[1]
			local before = TS.GA.db[items[1][1]] and true or false
			tog:GetScript("OnClick")(tog)
			check((TS.GA.db[items[1][1]] and true or false) == not before, "opciones: un interruptor de GearAdvisor cambia su opción")
			tog:GetScript("OnClick")(tog)
			check((TS.GA.db[items[1][1]] and true or false) == before, "opciones: y vuelve")
		end
		if TS.DG and TS.DG.active then
			OP.Select("dg")
			local opt = TS.DG.UI.OPTIONS[1]
			local tog = OP.frame.pages.dg.items[1]
			local before = TS.DG.db.profile[opt[1]] and true or false
			tog:GetScript("OnClick")(tog)
			check((TS.DG.db.profile[opt[1]] and true or false) == not before, "opciones: un interruptor de Mazmorras cambia su opción")
			tog:GetScript("OnClick")(tog)
		end
		-- ventana suelta: la sección actual sale a su ventana de siempre
		OP.Select("route")
		S:PopOut()
		check(not S:Enabled() and _G.AllegroPanel and _G.AllegroPanel:IsShown() and not shell:IsShown(),
			"opciones: ventana suelta abre la ventana de Tempo")
		_G.AllegroPanel:Hide()
		if TS:IsActive("QR") then
			TS.QR:ToggleConfig("tracker")
			check(_G.QuestRadarConfig and _G.QuestRadarConfig:IsShown(), "opciones: sin ventana única, /qr opciones abre su ventana")
			_G.QuestRadarConfig:Hide()
		end
		S:SetEnabled(true)
		S:Open("TEMPO")
		S:Toggle("TEMPO")
		check(not shell:IsShown(), "opciones: el atajo otra vez cierra la ventana (como antes)")
		-- con la ventana única apagada, los talentos van a su ventana suelta (con el mismo contenido)
		S:SetEnabled(false)
		SlashCmdList["GEARADVISOR"]("talentos")
		local tw = _G.AllegroTalents
		check(tw and tw:IsShown() and GA.TalentsUI.content:GetParent() == tw and talShown(), "talentos: ventana suelta sin la ventana única")
		tw:Hide()
		S:SetEnabled(true)
		S:Open("TALENTS")
		check(GA.TalentsUI.content:GetParent() == S.native.TALENTS and talShown(), "talentos: vuelve a la página al abrir la ventana única")
		shell:Hide()
		SlashCmdList["GEARADVISOR"]("")
		check(shell:IsShown() and S.current == GA.UI.tab, "ventana única: /ga la vuelve a abrir")
		SlashCmdList["GEARADVISOR"]("")
		check(not shell:IsShown(), "ventana única: /ga otra vez la cierra (como antes)")
		-- comparar con candidatos uno al lado del otro
		GA.Candidates.list = {}
		GA.Upgrades:Open(E.link(2000))
		GA.Upgrades:Open(E.link(2006))
		local cand = TS.ComparePage.frame.cand
		local shownRows = 0
		for _, r in ipairs(cand.list.rows) do if r:IsShown() then shownRows = shownRows + 1 end end
		check(S.current == "COMPARE" and S:IsNative("COMPARE") and shownRows == 2
			and not (_G.AllegroCompare and _G.AllegroCompare:IsShown())
			and not (_G.AllegroCandidates and _G.AllegroCandidates:IsShown()),
			"ventana única: Comparar y Candidatos juntos en una página nativa")
		S:RefreshBadges()
		check(S.navByKey.COMPARE.badge:IsShown(), "ventana única: contador de candidatos en la barra lateral")
		shell:Hide()
		GA.Candidates.list = {}
	end
	if TS:IsActive("QR") then
		local JP = TS.JournalPages
		S:Open("HISTORY")
		check(S.current == "HISTORY" and S:IsNative("HISTORY") and JP.history:IsVisible()
			and not (_G.QuestRadarJourney and _G.QuestRadarJourney:IsShown()), "ventana única: Historial es una página nativa")
		local hrows = 0
		for _, r in ipairs(JP.history.list.rows) do if r:IsShown() then hrows = hrows + 1 end end
		check(hrows >= 2 and JP.history.list.rows[1].day:IsShown() and tonumber(JP.history.cards[1].num:GetText()) >= 1,
			"historial: totales, cabecera y misiones en la página (" .. hrows .. ")")
		JP.history.search.edit:SetText("zzzz")
		JP.history.search.edit:GetScript("OnTextChanged")(JP.history.search.edit, true)
		check(JP.history.empty:IsShown(), "historial: la búsqueda sin resultados lo explica")
		JP.history.search:SetText("")
		JP.history.search.edit:GetScript("OnTextChanged")(JP.history.search.edit, true)
		S:Open("JOURNAL")
		check(S.current == "JOURNAL" and JP.journal:IsVisible() and not JP.history:IsVisible(), "ventana única: Diario es una página nativa")
		TS.QR.Journey:Record("turnin", 990001, "Misión de prueba del diario", { x = 1200, m = 5000 })
		local first, second = JP.journal.list.rows[1], JP.journal.list.rows[2]
		check(first and first.day:IsShown() and second.item and second.item.q == 990001
			and second.text:GetText():find("Misión de prueba del diario", 1, true) and second.right:GetText():find("PX"),
			"diario: una entrada nueva sale arriba al momento, con experiencia y dinero")
		check(tonumber(JP.journal.cards[5].num:GetText()) >= 1 and JP.journal.cards[5].label:GetText():find("PX"), "diario: resumen de hoy")
		JP.journal.seg:Select("LEVELS", true)
		local onlyLevels = true
		for _, r in ipairs(JP.journal.list.rows) do if r:IsShown() and r.item and not r.item.day and r.item.e ~= "level" then onlyLevels = false end end
		check(onlyLevels, "diario: filtro de niveles")
		JP.journal.seg:Select("ALL", true)
		JP.journal.search.edit:SetText("de prueba del")
		JP.journal.search.edit:GetScript("OnTextChanged")(JP.journal.search.edit, true)
		local found = 0
		for _, r in ipairs(JP.journal.list.rows) do if r:IsShown() and r.item and r.item.q then found = found + 1 end end
		check(found == 1, "diario: buscar una misión (" .. found .. ")")
		JP.journal.search:SetText("")
		JP.journal.search.edit:GetScript("OnTextChanged")(JP.journal.search.edit, true)
		SlashCmdList["QUESTRADAR"]("historial")
		check(S.current == "HISTORY" and shell:IsShown(), "ventana única: /qr historial abre la página Historial")
		S:Open("QR_OPTIONS")
		check(S.current == "OPTIONS" and TS.OptionsPage.section == "qr:plates" and not (_G.QuestRadarConfig and _G.QuestRadarConfig:IsShown()),
			"ventana única: opciones de Quest Radar dentro")
	end
	TS:OpenPanel("modules")
	check(S.current == "OPTIONS" and TS.OptionsPage.section == "modules", "ventana única: /allegro > Módulos dentro")
	-- buscador de secciones
	S.filter = "talen"
	S:BuildNav()
	check(#S.navButtons == (TS:IsActive("GA") and 1 or 0), "ventana única: el buscador filtra la barra lateral (" .. #S.navButtons .. ")")
	S.filter = nil
	S:BuildNav()
	-- comandos y minimapa
	SlashCmdList["ALLEGRO"]("historial")
	check(not TS:IsActive("QR") or S.current == "HISTORY", "ventana única: /allegro historial")
	shell:Hide()
	TS:HubClick(nil, "LeftButton")
	check(shell:IsShown(), "ventana única: clic en el minimapa la abre")
	TS:HubClick(nil, "LeftButton")
	check(not shell:IsShown(), "ventana única: otro clic la cierra")
	S:ApplyScale(0.1)
	check(math.abs((S.Config().scale or 1) - 1.1) < 0.001, "ventana única: escala")
	S:ApplyScale(-0.1)
	-- desactivada: todo vuelve a ventanas sueltas
	S:SetEnabled(false)
	if TS:IsActive("GA") then
		SlashCmdList["GEARADVISOR"]("")
		check(not shell:IsShown() and _G.GearAdvisorFrame:IsShown() and _G.GearAdvisorFrame:GetParent() ~= S.view,
			"ventana única: apagada, GearAdvisor vuelve a su ventana")
		SlashCmdList["GEARADVISOR"]("")
	end
	S:SetEnabled(true)
	check(S:Enabled(), "ventana única: se puede volver a activar")
	-- 3.19: cada cosa en su sección
	if TS:IsActive("GA") then
		local ui = GA.UI
		S:Open("BOSSES")
		local gaf = _G.GearAdvisorFrame
		local bp = ui.pages.BOSSES
		check(S.current == "BOSSES" and ui.tab == "BOSSES" and not gaf:IsShown() and bp and bp:IsVisible()
			and bp:GetParent() == S.native.BOSSES, "secciones: Botín de jefes se dibuja dentro de su página (sin ventana)")
		check(S.navByKey.BOSSES and S.pages.BOSSES.group == "MAZMORRAS", "secciones: Botín de jefes aparece bajo MAZMORRAS")
		check(bp:GetWidth() == S.CONTENT_W and bp:GetHeight() == S.VIEW_H, "secciones: Botín de jefes ocupa la página entera")
		S:Open("GEAR")
		local _, _, _, _, y2 = gaf:GetPoint(1)
		local gp = TS.GearPage.frame
		check(S.current == "GEAR" and not gaf:IsShown() and gp and gp:IsVisible() and y2 ~= nil,
			"secciones: Equipo es una página nativa y la ventana de GearAdvisor se cierra")
		-- 5.0: los comandos y atajos de siempre van a la página nativa
		shell:Hide()
		SlashCmdList["GEARADVISOR"]("")
		check(shell:IsShown() and S.current == "GEAR" and not gaf:IsShown(), "equipo nativo: /ga abre la página Equipo")
		SlashCmdList["GEARADVISOR"]("")
		check(not shell:IsShown(), "equipo nativo: /ga otra vez la cierra")
		SlashCmdList["GEARADVISOR"]("equipo")
		check(shell:IsShown() and S.current == "GEAR", "equipo nativo: /ga equipo")
		gaf:Show()
		check(S.current == "GEAR" and not gaf:IsShown(), "equipo nativo: si la ventana antigua se abre por otro camino, se va a la página")
		local slots, named = 0, 0
		for _, r in ipairs(gp.slots) do
			slots = slots + 1
			if (r.name:GetText() or "") ~= "" and (r.sub:GetText() or "") ~= "" then named = named + 1 end
		end
		check(slots == 16 and named == 16, "equipo nativo: 16 ranuras con nombre y estado (" .. named .. ")")
		check(gp.prio[1].name:IsShown() and (gp.prio[1].name:GetText() or "") ~= "", "equipo nativo: prioridad de estadísticas")
		check(gp.hero.grade:IsShown() and (gp.hero.grade.nota:GetText() or ""):find("/10"), "equipo nativo: nota del equipo")
		local specs = GA:GetClassSpecs()
		-- 1.0.1: una fila de botones (sin menú desplegable): «Automática» y una por especialización
		local sbtn = gp.hero.specButtons
		check(#sbtn == #specs + 1 and sbtn[1]:IsVisible() and sbtn[1].kind == "primary"
			and (gp.hero.specLabel:GetText() or ""):find(TS.L.GEAR_SPEC_CHANGE, 1, true),
			"equipo nativo: botones de especialización a la vista (" .. #sbtn .. ")")
		sbtn[#specs + 1]:GetScript("OnClick")(sbtn[#specs + 1], "LeftButton")
		check(GA.charDB.specOverride == specs[#specs] and sbtn[#specs + 1].kind == "primary" and sbtn[1].kind == "secondary",
			"equipo nativo: pulsar un botón cambia la especialización y lo marca en dorado")
		TS.GearPage.SetSpec("AUTO")
		TS.GearPage.SetSpec(specs[#specs])
		check(GA.charDB.specOverride == specs[#specs] and gp.hero.spec:GetText() == GA.SpecDisplayName(specs[#specs]),
			"equipo nativo: elegir especialización")
		TS.GearPage.SetSpec("AUTO")
		check(GA.charDB.specOverride == "AUTO", "equipo nativo: especialización automática")
		local helm = gp.slots[1]
		helm:GetScript("OnEnter")(helm)
		check(_G.GameTooltip:IsShown(), "equipo nativo: tooltip de la ranura")
		_G.GameTooltip:Hide()
		gp.hero.grade:GetScript("OnEnter")(gp.hero.grade)
		check(_G.GameTooltip:IsShown(), "equipo nativo: tooltip de la nota con sus partes")
		_G.GameTooltip:Hide()
		SlashCmdList["GEARADVISOR"]("jefes")
		check(S.current == "BOSSES" and S.navByKey.BOSSES.sel:IsShown(), "secciones: /ga jefes con la ventana abierta mueve la barra lateral")
		S:Open("PROFS")
		check(ui.tab == "PROFS", "secciones: Profesiones en Personaje")
		S:Open("MACROS")
		check(ui.tab == "MACROS", "secciones: Macros en Personaje")
		S:Open("GA_OPTIONS")
		check(S.current == "OPTIONS" and TS.OptionsPage.section == "ga" and #TS.OptionsPage.frame.pages.ga.items >= 12,
			"secciones: opciones de GearAdvisor en Opciones")
		SlashCmdList["GEARADVISOR"]("opciones")
		check(not shell:IsShown() or TS.OptionsPage.section == "ga", "secciones: /ga opciones")
		S:Open("GEAR")
		check(not (ui.opts and ui.opts:IsShown()) and not gaf:IsShown(), "secciones: al volver a Equipo no hay ventanas de opciones")
		S:Open("TALENTS")
		check(not ui.embedded and ui.tabButtons.GEAR:IsShown(), "secciones: fuera de la ventana única, GearAdvisor recupera sus pestañas")
		local tal = GA.TalentsUI.content
		check(tal:GetWidth() == S.CONTENT_W and tal:GetHeight() == S.VIEW_H, "secciones: Talentos ocupa la página entera ("
			.. tostring(tal:GetWidth()) .. "x" .. tostring(tal:GetHeight()) .. ")")
		check(S.pageTitle:GetText() == TS.L.SH_TALENTS and S.pageDesc:GetText() == TS.L.SH_TALENTS_DESC, "secciones: cada página tiene título y descripción")
		shell:Hide()
		check(gaf:GetParent() ~= S.view and not ui.embedded, "secciones: al cerrar, GearAdvisor vuelve a ser ventana suelta")
	end
	TS:OpenPanel("route")
	check(S.current == "OPTIONS" and TS.OptionsPage.section == "route", "secciones: Ruta y bolsas es su sección de Opciones")
	TS:OpenPanel("synergy")
	check(S.current == "OPTIONS" and TS.OptionsPage.section == "synergy" and S.navByKey.OPTIONS.sel:IsShown(),
		"secciones: cambiar de sección de Opciones")
	shell:Hide()
	-- todas las páginas caben en el área de contenido
	local fits = true
	for key, page in pairs(S.pages) do
		if page.frames and (not page.available or page.available()) then
			S:Open(key)
			for _, name in ipairs(page.frames) do
				local f = _G[name]
				if f and S.mounted[f] then
					local sc = page.scale or 1
					local crop = (page.crop and page.crop[name]) or 0
					if (f:GetHeight() - crop) * sc > S.VIEW_H + 1 then fits = false print("  no cabe: " .. key .. " " .. name) end
				end
			end
		end
	end
	shell:Hide()
	check(fits, "secciones: todas las ventanas caben de alto en su página")
	-- la barra lateral cabe entera
	S:Open("HOME")
	local last = S.navButtons[#S.navButtons]
	local _, _, _, _, ly = last:GetPoint(1)
	check(ly and (-ly + 26) < (680 - 62 - 40), "secciones: la barra lateral cabe sin cortarse (" .. tostring(ly) .. ")")
	check(home.tiles.eff.tip ~= nil and home.tiles.bags.tip ~= nil, "inicio: cada ficha explica qué significa al pasar el ratón")
	check(#home.gear.slots >= 16 and home.gear.slots[1].tex:GetTexture() ~= nil, "inicio: tu equipo en iconos")
	check(home.talents.nextName:GetText() ~= nil and home.quests.foot:GetText() ~= nil, "inicio: talentos y misiones")
	-- 4.6: ficha de la mazmorra para tu nivel (donde está la guía de mazmorras)
	if TS.DG and TS.DG.active and TS.FLAVOR == "RETAIL" then
		check(home.tiles.dg.suggestion == nil and (home.tiles.dg.tip or ""):find("Retail", 1, true) ~= nil,
			"inicio: en Retail no se proponen mazmorras con niveles de Classic")
	elseif TS.DG and TS.DG.active then
		local dg = home.tiles.dg
		check(dg and dg.suggestion ~= nil and (dg.value:GetText() or "-") ~= "-" and dg.tip and dg.tip:find("1. ", 1, true),
			"inicio: mazmorra para tu nivel (" .. tostring(dg and dg.value:GetText()) .. ")")
		if dg and dg.suggestion then
			dg:GetScript("OnMouseUp")(dg)
			local DGP = TS.DungeonsPage
			check(TS.DG.state.dungeon == dg.suggestion and TS.DG.RouteMap:IsShown() and S.current == "DUNGEONS"
				and TS.DG.RouteMap.content:GetParent() == DGP.frame.map,
				"inicio: clic en la mazmorra la elige y abre su mapa (en la página Mazmorras)")
			check(not (_G.AllegroDGRouteMap and _G.AllegroDGRouteMap:IsShown())
				and not (_G.AllegroDGBrowser and _G.AllegroDGBrowser:IsShown()),
				"mazmorras: sin ventanas sueltas con la ventana única")
			check(TS.DG.RouteMap.content.box:GetWidth() > 450, "mazmorras: el mapa es más grande en la página")
			-- lista: la elegida marcada; clic en otra la elige
			local selRow, other
			for _, r in ipairs(DGP.frame.list.rows) do
				if r:IsShown() then
					if r.sel:IsShown() then selRow = r elseif not other then other = r end
				end
			end
			check(selRow and selRow.dungeon == dg.suggestion, "mazmorras: la lista marca el destino elegido")
			if other then
				other:GetScript("OnClick")(other)
				check(TS.DG.state.dungeon == other.dungeon and other.sel:IsShown(), "mazmorras: clic en la lista elige el destino")
				if _G.AllegroDGFrame then _G.AllegroDGFrame:Hide() end
			end
			local before = 0
			for _, r in ipairs(DGP.frame.list.rows) do if r:IsShown() then before = before + 1 end end
			DGP.frame.all:GetScript("OnClick")(DGP.frame.all)
			local after = 0
			for _, r in ipairs(DGP.frame.list.rows) do if r:IsShown() then after = after + 1 end end
			check(TS.DG.db.profile.showAll and DGP.frame.all.on and after >= before, "mazmorras: mostrar todas (" .. before .. " -> " .. after .. ")")
			DGP.frame.all:GetScript("OnClick")(DGP.frame.all)
			check(not TS.DG.db.profile.showAll, "mazmorras: quitar mostrar todas")
			DGP.frame.search.edit:SetText("zzzz")
			DGP.frame.search.edit:GetScript("OnTextChanged")(DGP.frame.search.edit, true)
			check(DGP.frame.empty:IsShown(), "mazmorras: búsqueda sin resultados")
			DGP.frame.search:SetText("")
			DGP.frame.search.edit:GetScript("OnTextChanged")(DGP.frame.search.edit, true)
			-- ventanas sueltas: el mismo mapa vuelve a su ventana (con su tamaño de siempre)
			S:PopOut()
			local rw = _G.AllegroDGRouteMap
			check(rw and rw:IsShown() and TS.DG.RouteMap.content:GetParent() == rw and TS.DG.RouteMap.content.box:GetWidth() < 400
				and _G.AllegroDGBrowser and _G.AllegroDGBrowser:IsShown()
				and _G.AllegroDGFrame and _G.AllegroDGFrame:IsShown(), "mazmorras: ventanas sueltas con la lista, la guía y el mapa")
			rw:Hide()
			_G.AllegroDGBrowser:Hide()
			_G.AllegroDGFrame:Hide()
			S:SetEnabled(true)
			S:Open("DUNGEONS")
			DGP.ShowTab("map")
			check(TS.DG.RouteMap.content:GetParent() == DGP.frame.map and TS.DG.RouteMap:IsShown(), "mazmorras: el mapa vuelve a la página")
			-- 5.1: guía completa en la página (pestañas Guía y Botín)
			local DGm = TS.DG
			local target = DGm:GetDungeonByMapID(3039) or DGm:GetCatalog()[1]
			DGm:SelectDungeon(target)
			DGP.ShowTab("guide")
			local fr = DGP.frame
			local r = DGm.state.route
			check(fr.guide:IsShown() and not fr.map:IsShown() and (fr.name:GetText() or "") == target.name
				and (fr.guide.title:GetText() or "") ~= "" and #fr.guide.list.data == #r.steps,
				"mazmorras: pestaña Guía con el paso actual y todos los pasos (" .. #r.steps .. ")")
			fr.guide.next:GetScript("OnClick")(fr.guide.next)
			check(r.current == 2 and (fr.guide.counter:GetText() or ""):find("2/", 1, true) ~= nil,
				"mazmorras: Siguiente avanza la guía (" .. tostring(fr.guide.counter:GetText()) .. ")")
			fr.guide.list.rows[1]:GetScript("OnClick")(fr.guide.list.rows[1])
			check(r.current == 1, "mazmorras: clic en un paso lo marca como actual")
			-- 5.2: zoom del mapa de ruta (rueda, botones, arrastrar, seguirme, clic derecho)
			do
				DGP.ShowTab("map")
				local RM = DGm.RouteMap
				local c, v = RM.content, RM:GetView()
				local bw = c.box:GetWidth()
				RM:SetZoom(1)
				c.zoomBar.zin:GetScript("OnClick")(c.zoomBar.zin)
				check(math.abs(v.zoom - 1.25) < 0.01 and math.abs(c.canvas:GetWidth() - bw * 1.25) < 1 and v.follow,
					"mapa de ruta: + acerca y el lienzo crece (x" .. tostring(v.zoom) .. ")")
				RM:SetZoom(3)
				local p1 = { c.canvas:GetPoint(1) }
				check(v.focus and p1[2] == c.viewport and p1[4] <= 0 and p1[5] >= 0 and -p1[4] <= c.canvas:GetWidth() - bw + 0.5,
					"mapa de ruta: con zoom se centra en lo que toca sin salirse del mapa")
				-- arrastrar mueve el mapa y deja de seguir
				local gcp = _G.GetCursorPosition
				local cx, cy = 300, 300
				_G.GetCursorPosition = function() return cx, cy end
				local pan0 = v.panX
				c.viewport:GetScript("OnMouseDown")(c.viewport, "LeftButton")
				cx = 260
				M.advance(0.1, 0.05)
				c.viewport:GetScript("OnMouseUp")(c.viewport, "LeftButton")
				check(not v.follow and math.abs(v.panX - math.max(0, math.min(pan0 + 40, c.canvas:GetWidth() - bw))) < 0.5,
					"mapa de ruta: arrastrar mueve el mapa y deja de seguir (" .. pan0 .. " -> " .. v.panX .. ")")
				_G.GetCursorPosition = gcp
				c.zoomBar.follow:GetScript("OnClick")(c.zoomBar.follow)
				check(v.follow, "mapa de ruta: Seguirme vuelve a centrar")
				c.viewport:GetScript("OnMouseWheel")(c.viewport, -1)
				check(math.abs(v.zoom - 3 / 1.25) < 0.01, "mapa de ruta: la rueda aleja (x" .. tostring(v.zoom) .. ")")
				c.viewport:GetScript("OnMouseUp")(c.viewport, "RightButton")
				check(v.zoom == 1 and v.panX == 0 and v.panY == 0 and not c.zoomBar.zout:IsEnabled(),
					"mapa de ruta: clic derecho vuelve al mapa entero")
				check(DGm.db.profile.routeZoom == 1, "mapa de ruta: el zoom se guarda")
				DGP.ShowTab("guide")
			end
			if TS.FLAVOR == "FOREVER" then
				local nar
				for _, st in ipairs(r.steps) do if st.bossName == "Nar'gurk" then nar = st end end
				local items = nar and DGm.Gear:BossLoot(r, nar) or {}
				local hasGA = TS:IsActive("GA")
				check(#items == 2 and (hasGA and items[1].id == 275006 and items[2].id == 275005
					or not hasGA and items[1].name == "Krol'dok Warplate Helmet" and not items[1].id),
					"mazmorras: botín de Nar'gurk con sus ID de objeto, o sus nombres sin GearAdvisor (" .. #items .. ")")
				DGP.ShowTab("loot")
				local nItems = 0
				for _, row in ipairs(fr.loot.list.data or {}) do if row.kind == "item" then nItems = nItems + 1 end end
				check(fr.loot:IsShown() and nItems >= 10 and (fr.loot.summary:GetText() or "") ~= "",
					"mazmorras: pestaña Botín con los objetos de cada jefe (" .. nItems .. ")")
				local ups = DGm.Gear:DungeonUpgrades(target)
				check(type(ups) == "number" or (ups == nil and not hasGA), "mazmorras: mejoras de equipo por mazmorra (" .. tostring(ups) .. ")")
				if hasGA then
					local sm = TS.GA.Plan:ItemSummary(E.link(2001))
					check(type(sm) == "table" and DGm.Gear.VerdictText({ ok = true, pct = 12.4 }):find("+12 %", 1, true)
						and DGm.Gear.VerdictText({ ok = true, zero = true }):find("hueco", 1, true) and DGm.Gear.VerdictText({ ok = false }) == "",
						"mazmorras: valoración de GearAdvisor para el botín")
				end
			end
			-- /dg con la ventana única: abre la pestaña Guía de la página
			DGP.ShowTab("map")
			S:Close()
			SlashCmdList.ALLEGRODG("")
			check(S.frame:IsShown() and S.current == "DUNGEONS" and fr.tab == "guide" and fr.guide:IsShown()
				and not (_G.AllegroDGFrame and _G.AllegroDGFrame:IsShown()),
				"mazmorras: /dg abre la pestaña Guía de la ventana única")
			TS.DG:ClearDungeon()
		end
	end
	shell:Hide()
end

-- 3.13: enlaces de Wowhead
do
	local WH = TS.Wowhead
	local branch = ({ RETAIL = "", FOREVER = "/forever", VANILLA = "/classic", TBC = "/tbc", WRATH = "/wotlk", CATA = "/cata", MISTS = "/mop-classic" })[TS.FLAVOR]
	check(WH.URL("quest", 4641) == "https://www.wowhead.com" .. branch .. "/es/quest=4641", "wowhead: dirección de misión en tu versión y en español (" .. tostring(WH.URL("quest", 4641)) .. ")")
	check(WH.URL("item", 6948, "FOREVER", "enUS") == "https://www.wowhead.com/forever/item=6948", "wowhead: Forever en inglés")
	check(WH.URL("item", 6948, "RETAIL", "deDE") == "https://www.wowhead.com/de/item=6948", "wowhead: Retail en alemán")
	check(WH.URL("item", "x") == nil and WH.URL("bogus", 1) == nil, "wowhead: tipos o números no válidos")
	local k, id, name = WH.FromLink("|cff1eff00|Hitem:2589::::::::10:::::|h[Lino]|h|r")
	check(k == "item" and id == 2589 and name == "Lino", "wowhead: lee enlaces de objeto")
	check(WH.FromLink("|cffffff00|Hquest:4641:1|h[Tu lugar]|h|r") == "quest", "wowhead: lee enlaces de misión")
	check(WH.FromGUID("Creature-0-1-2-3-3143-0000") == "npc" and select(2, WH.FromGUID("Creature-0-1-2-3-3143-0000")) == 3143, "wowhead: PNJ desde su GUID")
	check(WH.FromGUID("Player-1-00000001") == nil, "wowhead: un jugador no tiene página")
	check(WH.SearchURL("Espada de Ñu & Co") == "https://www.wowhead.com" .. branch .. "/es/search?q=Espada+de+%C3%91u+%26+Co", "wowhead: búsqueda codificada (" .. tostring(WH.SearchURL("Espada de Ñu & Co")) .. ")")
	-- lo que hay bajo el ratón: un objeto en el tooltip del juego
	M.popups = {}
	GameTooltip:SetOwner(UIParent)
	GameTooltip:SetHyperlink(E.link(2000))
	GameTooltip:Show()
	local hk, hid = WH:Hovered()
	check(hk == "item" and hid == 2000, "wowhead: detecta el objeto del tooltip (" .. tostring(hk) .. " " .. tostring(hid) .. ")")
	check(WH:OpenHovered() and M.popups[#M.popups] == "ALLEGRO_WOWHEAD" and WH.lastURL:find("item=2000", 1, true), "wowhead: el atajo abre la ventanita con la dirección")
	GameTooltip:Hide()
	-- una misión señalada en una ventana de la suite gana al tooltip
	WH:Hover("quest", 4641, "Tu lugar en el mundo")
	check(select(2, WH:Hovered()) == 4641, "wowhead: ventanas de la suite")
	WH:Hover(nil)
	check(WH:Hovered() == nil, "wowhead: nada bajo el ratón")
	local n = #M.chat
	check(WH:OpenHovered() == false and #M.chat > n, "wowhead: sin nada señalado explica qué hacer")
	-- comando con enlace (mayúsculas intactas), con tipo y número, y búsqueda
	SlashCmdList["ALLEGRO"]("wowhead |cffffff00|Hquest:4641:1|h[Tu lugar]|h|r")
	check(WH.lastURL and WH.lastURL:find("quest=4641", 1, true), "wowhead: /allegro wowhead <enlace>")
	SlashCmdList["ALLEGRO"]("wh npc 3143")
	check(WH.lastURL and WH.lastURL:find("npc=3143", 1, true), "wowhead: /allegro wh npc 3143")
	SlashCmdList["ALLEGRO"]("wowhead Gornek")
	check(WH.lastURL and WH.lastURL:find("search?q=Gornek", 1, true), "wowhead: /allegro wowhead <texto> busca")
	check(StaticPopupDialogs["ALLEGRO_WOWHEAD"] and BINDING_NAME_ALLEGRO_WOWHEAD, "wowhead: ventanita y atajo definidos")
	-- pista en el tooltip solo con el atajo asignado, una vez y apagable
	local function hintLines()
		local c = 0
		for _, l in ipairs(GameTooltip.__lines) do if l:find("Wowhead: CTRL%-W") then c = c + 1 end end
		return c
	end
	GameTooltip:SetOwner(UIParent)
	GameTooltip:SetHyperlink(E.link(2000))
	check(hintLines() == 0, "wowhead: sin atajo asignado no hay pista")
	E.bindings = { ALLEGRO_WOWHEAD = "CTRL-W" }
	GameTooltip:SetOwner(UIParent)
	GameTooltip:SetHyperlink(E.link(2000))
	check(hintLines() == 1, "wowhead: con el atajo asignado sale la pista una vez (" .. hintLines() .. ")")
	TS.db.suite.wowheadHint = false
	GameTooltip:SetOwner(UIParent)
	GameTooltip:SetHyperlink(E.link(2000))
	check(hintLines() == 0, "wowhead: la pista se puede apagar")
	TS.db.suite.wowheadHint = nil
	E.bindings = nil
	GameTooltip:Hide()
end

-- 3.11.4: objetos no utilizables: mejor o peor, y si es temporal, por aprender o para siempre
if scenario ~= "conflict" and TS:IsActive("GA") then
	local GA = TS.GA
	local ctxP = { classFile = "PALADIN" }
	local ctxM = { classFile = "MAGE" }
	if GA.FLAVOR ~= "RETAIL" then
		local k, lvl = GA.UnusableKind({ armorType = 4 }, ctxP)
		check(k == "LEVEL" and lvl == 40, "no usable: placas para un paladín de nivel 20 -> a nivel 40 (" .. tostring(k) .. ")")
	end
	check(GA.UnusableKind({ armorType = 4 }, ctxM) == "NEVER", "no usable: placas para un mago -> nunca")
	if not GA.AtLeast("CATA") then
		check(GA.UnusableKind({ isWeapon = true, subclassID = 1, unusableReason = "Hachas de dos manos" }, ctxP) == "LEARN",
			"no usable: hacha de dos manos para un paladín -> aprender en el maestro de armas")
	end
	check(GA.UnusableKind({ isWeapon = true, subclassID = 15 }, ctxP) == "NEVER", "no usable: daga para un paladín -> nunca")
	-- el yelmo de placas marcado en rojo sigue comparándose
	local data = GA:GetItemData(E.link(2000))
	data.unusable, data.unusableReason = true, "Placas"
	if GA.CompareCacheWipe then GA.CompareCacheWipe() end
	local res = GA:CompareItem(E.link(2000))
	check(res.unusable and res.pct ~= nil and res.unusableKind ~= nil,
		"no usable: sigue diciendo el % de mejora (" .. tostring(res.pct) .. ", " .. tostring(res.unusableKind) .. ")")
	if GA.FLAVOR ~= "RETAIL" then
		check(res.unusableLater and GA.Verdict(res) == "UP", "no usable: placas para más adelante, marcadas como mejora")
	end
	GameTooltip:SetOwner(UIParent, "ANCHOR_NONE")
	GameTooltip:SetHyperlink(E.link(2000))
	GameTooltip:Hide()
	data.unusable, data.unusableReason = false, nil
	if GA.CompareCacheWipe then GA.CompareCacheWipe() end
end

-- 3.11.2: vida oculta por el juego (valores secretos): otras fuentes, barras y diagnóstico
if scenario ~= "conflict" and TS:IsActive("TEMPO") then
	local A, p = TS.API, E.player
	local realH, realHP, realBar = _G.UnitHealth, _G.UnitHealthPercent, _G.PlayerFrameHealthBar
	p.hp = 600
	check(math.abs(A.HealthPct("player") - 60) < 0.01 and A.readSource.hp == "UnitHealth", "vida leída con UnitHealth")
	_G.UnitHealth = function() return { secret = true } end
	_G.UnitHealthPercent = function() return 0.6 end
	check(math.abs((A.HealthPct("player") or 0) - 60) < 0.01 and A.readSource.hp == "UnitHealthPercent(0-1)",
		"vida oculta: se lee con UnitHealthPercent")
	_G.UnitHealthPercent = nil
	_G.PlayerFrameHealthBar = { GetValue = function() return 300 end, GetMinMaxValues = function() return 0, 1000 end }
	check(math.abs((A.HealthPct("player") or 0) - 30) < 0.01 and A.readSource.hp == "barra del retrato",
		"vida oculta: se lee de la barra del retrato")
	_G.PlayerFrameHealthBar = nil
	check(A.HealthPct("player") == nil, "vida sin ninguna fuente: nil")
	M.advance(3)
	local hud = _G.AllegroHUD
	check(hud and hud:IsShown() and TS.Tempo.state.hp == nil, "panel visible con la vida oculta")
	SlashCmdList["ALLEGRO"]("diag")
	_G.UnitHealth, _G.UnitHealthPercent, _G.PlayerFrameHealthBar = realH, realHP, realBar
	p.hp = p.hpMax
	M.advance(2)
	check(TS.Tempo.state.hp ~= nil, "vida leída de nuevo")
	-- bolsas llenas: mensaje claro
	local B = TS.Tempo.Bags
	local f0, t0 = B.free, B.total
	B.free, B.total = 0, 20
	TS.Tempo.HUD:Update(TS.Tempo.state)
	B.free, B.total = f0, t0
end

-- 3.11.1: ventana de comparar en clientes sin las funciones antiguas de objetos, y arrastrar objetos
if scenario ~= "conflict" and TS:IsActive("GA") then
	if TS.API.FLAVOR == "RETAIL" or TS.API.FLAVOR == "FOREVER" then
		check(_G.GetItemInfo == nil and _G.C_Item and _G.C_Item.GetItemInfo, "simulador: sin GetItemInfo global en clientes modernos")
	end
	local U = TS.GA.Upgrades
	local shellWas = TS.Shell and TS.Shell:Enabled()
	if shellWas then TS.Shell:SetEnabled(false) end
	SlashCmdList["GEARADVISOR"]("comparar")
	local cw = _G.AllegroCompare
	U:SetItem("left", nil)
	U:SetItem("right", nil)
	check(cw and cw:IsShown() and cw.placeholder:IsShown(), "comparar vacío: explica qué hacer (no sale en blanco)")
	-- arrastrar un objeto desde las bolsas a la casilla derecha
	local cursor = E.link(2000)
	local oldCursor, oldClear = _G.GetCursorInfo, _G.ClearCursor
	_G.GetCursorInfo = function() if cursor then return "item", 2000, cursor end end
	local cleared = false
	_G.ClearCursor = function() cleared = true cursor = nil end
	cw.right:GetScript("OnReceiveDrag")(cw.right)
	check(cw.right.link == E.link(2000) and not cleared and not cw.placeholder:IsShown(),
		"comparar: arrastrar un objeto a la casilla (sin tocar el cursor)")
	-- coger otro y hacer clic en la casilla izquierda
	cursor = E.link(2001)
	cw.left:GetScript("OnClick")(cw.left, "LeftButton")
	check(cw.left.link == E.link(2001) and cw.total:GetText() and cw.total:GetText():find("Puntuación"),
		"comparar: clic con un objeto en el cursor y puntuación de los dos")
	cw.right:GetScript("OnClick")(cw.right, "RightButton")
	check(cw.right.link == nil, "comparar: clic derecho vacía la casilla")
	_G.GetCursorInfo, _G.ClearCursor = oldCursor, oldClear
	U:SetItem("left", nil)
	cw:Hide()
	if shellWas then TS.Shell:SetEnabled(true) end
end

-- 3.11: aprendizaje sin leer la vida en combate, modo sencillo/avanzado y diagnóstico
if scenario ~= "conflict" and TS:IsActive("TEMPO") then
	local T, p = TS.Tempo, E.player
	T.Pull:ResetModel()
	p.hp, p.mp = p.hpMax, p.mpMax
	M.advance(2)
	local realHealth = _G.UnitHealth
	for _ = 1, 3 do
		E.combat = true
		_G.UnitHealth = function() return nil end -- en combate el juego oculta la vida
		M.fire("PLAYER_REGEN_DISABLED")
		M.advance(6)
		p.hp, p.mp = 600, 500
		E.combat = false
		_G.UnitHealth = realHealth
		M.fire("PLAYER_REGEN_ENABLED")
		M.advance(1)
		p.hp, p.mp = p.hpMax, p.mpMax
		M.advance(2)
	end
	local m = T.char.model
	check(m.n == 3 and m.hp and m.hp.mean > 30 and m.mp and m.mp.mean > 25,
		"Tempo: aprende el coste del combate aunque la vida esté oculta en combate (" .. tostring(m.hp and m.hp.mean) .. ")")
	-- una parte del bucle que falla no para el resto
	local oldSpeed = _G.GetUnitSpeed
	local consuming = T.IsConsuming
	T.IsConsuming = function() error("fallo simulado") end
	M.advance(2)
	check(T.state.ready ~= nil and T.state.hp ~= nil, "Tempo: el bucle sigue aunque falle una lectura")
	T.IsConsuming = consuming
	_G.GetUnitSpeed = oldSpeed
	-- combates contados sin datos: se olvidan al cargar (aquí, la misma regla a mano)
	check(not TS.Advanced(), "modo sencillo por defecto")
	if T.HUD then
		T.HUD:ShowTooltip(UIParent)
		AllegroDB.suite.mode = "advanced"
		T.HUD:ShowTooltip(UIParent)
		check(TS.Advanced(), "modo avanzado")
		T.Options:Rebuild()
		M.advance(1)
		AllegroDB.suite.mode = "simple"
		T.Options:Rebuild()
		M.advance(1)
		if _G.AllegroPanel then _G.AllegroPanel:Hide() end
	end
	SlashCmdList["ALLEGRO"]("diag")
	check(TS.Money(12345) ~= "12345", "dinero legible (" .. TS.Money(12345) .. ")")
	check(T.Bags.TOOLS[2901] and T.Bags.TOOLS[5956], "herramientas de profesión fuera de 'para vender'")
end

-- 3.10: panel de la casa de subastas
if scenario ~= "conflict" and TS:IsActive("GA") then
	local A = TS.GA.Auction
	local ids = { 2001, 2000, 2003, 2004, 2000 }
	local prices = { 50, 900, 300, 5, 700 }
	local oldC = _G.C_AuctionHouse
	if TS.API.IsRetail() or TS.API.FLAVOR == "FOREVER" then
		local list = {}
		for i, id in ipairs(ids) do list[i] = { itemKey = { itemID = id }, minPrice = prices[i] } end
		_G.C_AuctionHouse = { GetBrowseResults = function() return list end }
	else
		_G.C_AuctionHouse = nil
		_G.GetNumAuctionItems = function() return #ids end
		_G.GetAuctionItemLink = function(_, i) return E.link(ids[i]) end
		_G.GetAuctionItemInfo = function(_, i) return "x", nil, 1, 1, true, 1, nil, 1, 1, prices[i] end
	end
	M.fire("AUCTION_HOUSE_SHOW")
	M.advance(1)
	local rows = A:Ranked()
	local okOrder, seen2000, sawOld = #rows >= 1, 0, false
	for i, r in ipairs(rows) do
		if r.isNew and sawOld then okOrder = false end -- los nuevos, siempre primero
		if not r.isNew then
			sawOld = true
			local prev = rows[i - 1]
			if prev and not prev.isNew and (prev.pct or -1e9) < (r.pct or -1e9) then okOrder = false end
		end
		if r.link:find("item:2000") then seen2000 = seen2000 + 1; if r.price ~= 700 then okOrder = false end end
		if r.link:find("item:2004") then okOrder = false end
	end
	check(okOrder and seen2000 == 1, "GearAdvisor: subasta con los nuevos primero, luego por %, sin repetir y al precio más bajo (" .. #rows .. ")")
	local anyNew, zero = false, false
	for _, r in ipairs(rows) do
		if r.isNew then anyNew = true end
		if (r.score or 0) <= 0 then zero = true end
	end
	check((not anyNew or rows[1].isNew) and not zero, "GearAdvisor: subasta sin objetos que no te aportan nada; nuevos arriba")
	-- muchos resultados: páginas
	local many, mprices = {}, {}
	for k = 1, 30 do
		local id = ({ 2000, 2003, 2007, 2002 })[k % 4 + 1]
		many[k] = { id = id, link = E.link(id):gsub("item:(%d+):", "item:%1:" .. k .. ":", 1) }
		mprices[k] = 100 + k
	end
	if _G.C_AuctionHouse then
		local list = {}
		for k, m in ipairs(many) do list[k] = { itemKey = { itemID = m.id }, minPrice = mprices[k] } end
		_G.C_AuctionHouse = {
			GetBrowseResults = function() return list end,
			GetNumItemSearchResults = function() return #many end,
			GetItemSearchResultInfo = function(_, k) return { itemLink = many[k].link, buyoutAmount = mprices[k] } end,
		}
		M.fire("ITEM_SEARCH_RESULTS_UPDATED", { itemID = 2000 })
	else
		_G.GetNumAuctionItems = function() return #many end
		_G.GetAuctionItemLink = function(_, k) return many[k].link end
		_G.GetAuctionItemInfo = function(_, k) return "x", nil, 1, 1, true, 1, nil, 1, 1, mprices[k] end
		M.fire("AUCTION_ITEM_LIST_UPDATE")
	end
	M.advance(1)
	local big = A:Ranked()
	check(#big > 12, "GearAdvisor: subasta con más de una página de resultados (" .. #big .. ")")
	A.page = 1
	A:Refresh()
	local af = _G.AllegroAuction
	check(af.pageText:IsShown() and af.pageText:GetText():find("1 de"), "GearAdvisor: subasta con páginas (" .. tostring(af.pageText:GetText()) .. ")")
	af.next:GetScript("OnClick")(af.next)
	check(A.page == 2 and af.rows[1].link == big[13].link, "GearAdvisor: página siguiente muestra el objeto 13")
	A.page = 99
	A:Refresh()
	check(A.page == math.ceil(#big / 12), "GearAdvisor: la página no se sale del final")
	if not _G.C_AuctionHouse or not _G.C_AuctionHouse.GetBrowseResults then
		A:NewSearch()
		check(A.page == 1, "GearAdvisor: búsqueda nueva vuelve a la página 1")
	end
	check(_G.AllegroAuction and _G.AllegroAuction:IsShown(), "GearAdvisor: panel en la casa de subastas")
	M.fire("AUCTION_HOUSE_CLOSED")
	check(not _G.AllegroAuction:IsShown(), "GearAdvisor: el panel se cierra con la subasta")
	_G.C_AuctionHouse = oldC
end

-- 3.9: candidatos (elegir entre varios objetos) y un solo botón en el minimapa
if scenario ~= "conflict" and TS:IsActive("GA") then
	local GA = TS.GA
	local Cd = GA.Candidates
	local shellWas = TS.Shell and TS.Shell:Enabled()
	if shellWas then TS.Shell:SetEnabled(false) end
	Cd:Clear()
	SlashCmdList["GEARADVISOR"]("comparar " .. E.link(2000))
	SlashCmdList["GEARADVISOR"]("candidato " .. E.link(2001))
	GA.Upgrades:Open(E.link(2003))
	local rk = Cd:Ranked()
	local ordered = #rk == 3
	for i = 2, #rk do
		local a, b = rk[i - 1], rk[i]
		if not a.unusable and not b.unusable and a.gain < b.gain then ordered = false end
		if a.unusable and not b.unusable then ordered = false end
	end
	check(ordered, "GearAdvisor: candidatos ordenados de mejor a peor (" .. #rk .. ")")
	check(rk[1].link == E.link(2000) and rk[1].score > 0, "GearAdvisor: el mejor candidato arriba, con su valor")
	check(_G.AllegroCandidates and _G.AllegroCandidates:IsShown(), "GearAdvisor: ventana de candidatos")
	GA.Upgrades:Open(E.link(2000))
	check(#Cd.list == 3, "GearAdvisor: un candidato repetido no se duplica")
	Cd:Clear()
	check(not _G.AllegroCandidates:IsShown(), "GearAdvisor: vaciar candidatos cierra la ventana")
	_G.AllegroCompare:Hide()
	if shellWas then TS.Shell:SetEnabled(true) end
end
if scenario ~= "conflict" then
	check(_G.AllegroMinimapButton and _G.AllegroMinimapButton:IsShown(), "un botón de Allegro en el minimapa")
	check(_G.GearAdvisorMinimapButton == nil and _G.QuestRadarMinimapButton == nil, "sin botones de minimapa de los módulos")
	AllegroDB.suite.minimap.hide = true
	TS:UpdateMinimapButton()
	check(not _G.AllegroMinimapButton:IsShown(), "el botón del minimapa se puede ocultar")
	AllegroDB.suite.minimap.hide = false
	TS:UpdateMinimapButton()
end

-- 3.8: historial retroactivo de misiones completadas
if scenario ~= "conflict" and TS:IsActive("QR") then
	local JR = TS.QR.Journey or TS.QR.modules and TS.QR.modules.Journey
	local rows, total, dated = JR:History()
	local hasOld = false
	for _, r in ipairs(rows) do if r.q == 50 and not r.t then hasOld = true end end
	check(hasOld and total >= 1 and total - dated >= 1, "Quest Radar: historial con misiones anteriores al addon (" .. total .. ")")
	AllegroDB.qr.questNames[50] = "La vieja mina"
	local found = JR:History("vieja")
	check(#found == 2 and found[2].q == 50, "Quest Radar: el historial se busca por nombre")
	check(#JR:History("zzzz") == 0, "Quest Radar: búsqueda sin resultados")
	noShell(function()
		SlashCmdList["QUESTRADAR"]("historial")
		check(_G.QuestRadarJourney and _G.QuestRadarJourney:IsShown(), "Quest Radar: /qr historial abre la ventana")
		M.fire("QUEST_DATA_LOAD_RESULT", 50, true)
		M.advance(1)
		SlashCmdList["QUESTRADAR"]("historial")
		check(not _G.QuestRadarJourney:IsShown(), "Quest Radar: /qr historial otra vez la cierra")
	end)
end

-- 3.7: módulo Dungeon Guide (solo en los TOC de Forever y Retail)
if TS.MODULES.DG then
	local DG = TS.DG
	local dgShell = TS.Shell and TS.Shell:Enabled()
	if dgShell then TS.Shell:SetEnabled(false) end
	check(DG.active and AllegroDB.dg and AllegroDB.dg.profile and SlashCmdList.ALLEGRODG ~= nil,
		"Dungeon Guide: activo, con sus datos en AllegroDB.dg y /dg")
	check(_G.DungeonGuide == nil and _G.DungeonGuideDB == nil, "Dungeon Guide: sin globales del addon suelto")
	SlashCmdList.ALLEGRODG("")
	check(_G.AllegroDGFrame and _G.AllegroDGFrame:IsShown(), "Dungeon Guide: /dg abre la guía")
	SlashCmdList.ALLEGRODG("lista")
	check(_G.AllegroDGBrowser and _G.AllegroDGBrowser:IsShown(), "Dungeon Guide: lista de mazmorras")
	local n = #DG:GetCatalog()
	local first = DG:GetCatalog()[1]
	if first then
		DG:SelectDungeon(first)
		check(DG.state.route and #DG.state.route.steps > 0, "Dungeon Guide: ruta de " .. tostring(first.name))
		DG.Route:Step(DG.state.route, 1)
		DG:ClearDungeon()
	end
	check(n > 0, "Dungeon Guide: datos de mazmorras cargados (" .. n .. ")")
	SlashCmdList.ALLEGRODG("botin")
	SlashCmdList.ALLEGRODG("lista")
	SlashCmdList.ALLEGRODG("")
	M.advance(2)
	if dgShell then TS.Shell:SetEnabled(true) end
else
	check(not TS.DG.active and SlashCmdList.ALLEGRODG == nil, "Dungeon Guide: no se carga en este cliente")
end

-- 4.3: entradas, rutas y jefes sin Diario de encuentros (Forever y Classic)
if TS.MODULES.DG and scenario ~= "conflict" then
	local DG = TS.DG
	-- 2.0.0: el localizador solo se carga en WoW Forever
	if DG.active and not DG.Locator then
		local before = #M.chat
		pcall(SlashCmdList.ALLEGRODG, "locator")
		local said = M.chat[#M.chat] or ""
		check(#M.chat > before and tostring(said):find("Forever", 1, true), "/dg locator: fuera de WoW Forever dice que no está")
	end
	-- módulo: con sus ventanas sueltas (la página se prueba con la ventana única)
	local dgShell = TS.Shell and TS.Shell:Enabled()
	if dgShell then TS.Shell:SetEnabled(false) end
	local Nav = DG.Nav
	local p = E.player
	local wc = DG:GetDungeonByMapID(43)
	check(wc ~= nil and DG.Geo and DG.Geo.wailing ~= nil, "Dungeon Guide: datos de entradas y rutas cargados (Geo)")
	DG.db.profile.autoMap = false -- (se prueba aparte, al final)
	local nGeo = 0
	for _ in pairs(DG.Geo or {}) do nGeo = nGeo + 1 end
	check(nGeo >= 25, "Dungeon Guide: entradas y rutas de mazmorras y bandas clásicas (" .. nGeo .. ")")
	-- 1.1.1: misiones de las mazmorras clásicas (Data/Quests.lua) y recorrido en las que no lo tenían
	do
		local withQuests, total = 0, 0
		for _, sd in ipairs(DG.StaticDungeons or {}) do
			if not sd.raid and not sd.only then
				total = total + 1
				if sd.quests and #sd.quests > 0 then withQuests = withQuests + 1 end
			end
		end
		local strat = DG.Maps and DG.Maps.dungeons["stratholme#2"]
		local mara = DG.Maps and DG.Maps.dungeons["maraudon"]
		if TS.FLAVOR ~= "RETAIL" then
			check(withQuests == total, "Dungeon Guide: las mazmorras clásicas traen misiones (" .. withQuests .. "/" .. total .. ")")
		end
		if DG.Maps then
			check(strat and #(strat.stops or {}) > 0 and mara and #(mara.paths or {}) > 0,
				"Dungeon Guide: Stratholme y Maraudon con recorrido y jefes en el mapa")
		end
	end
	if wc then
		-- Fuera: flecha a la entrada exacta, 300 m al norte
		p.world = { -1040.06, -2214.23, 90, 1 }
		p.facing = 0
		DG:SelectDungeon(wc)
		local route = DG.state.route
		check(route.geoWing ~= nil and route.npcSet ~= nil and route.npcSet[3671], "Dungeon Guide: la ruta de las Cuevas trae tramos e ID de jefes")
		local boss1 = route.steps[2]
		check(boss1.kind == "boss" and boss1.leg ~= nil and #boss1.leg >= 2 and boss1.legLen > 0, "Dungeon Guide: cada jefe tiene su tramo de camino")
		local dirs = Nav:Directions(boss1.leg or {})
		check(#dirs > 0 and dirs[1].text:find("hacia el", 1, true) ~= nil,
			"Dungeon Guide: indicaciones del tramo (" .. tostring(dirs[1] and dirs[1].text) .. ")")
		DG.db.profile.showArrow = true
		DG.Arrow:Refresh()
		local arrow = _G.AllegroDGArrowFrame
		-- 1.0.1: fuera de la mazmorra la flecha grande no sale (salvo con arrowOutside)
		check(DG.db.profile.arrowOutside == false and arrow ~= nil and not arrow:IsShown(),
			"Dungeon Guide: fuera de la mazmorra la flecha no sale")
		DG.db.profile.arrowOutside = true
		DG:Fire("SETTINGS_CHANGED", "arrowOutside")
		local sub = arrow and arrow.sub:GetText() or ""
		check(arrow ~= nil and arrow:IsShown() and sub:find("300 m", 1, true) ~= nil, "Dungeon Guide: flecha a la entrada con distancia (" .. sub .. ")")
		check((arrow.dist:GetText() or ""):find("300 m", 1, true) and (arrow.instr:GetText() or ""):find("entrada al", 1, true),
			"Dungeon Guide: panel de la flecha hacia la entrada (" .. tostring(arrow.dist:GetText()) .. " · " .. tostring(arrow.instr:GetText()) .. ")")
		check(math.abs((Nav:DistanceToEntrance(wc) or 0) - 300) < 1, "Dungeon Guide: distancia a la entrada en coordenadas del mundo")
		-- 5.2: camino en el minimapa (140 px, zoom 0: radio de 233 m -> 0,3 px por metro): la entrada a 300 m queda
		-- fuera, así que la línea llega al borde de arriba y la marca se queda en el borde
		do
			local MP = DG.MinimapPath
			MP:Refresh()
			local l
			for _, ch in ipairs(_G.AllegroDGMinimapPath and _G.AllegroDGMinimapPath.__children or {}) do
				if ch.__kind == "Line" and ch:IsShown() then l = ch end
			end
			local pin = MP:GetPin()
			local ep = l and l.__ep
			local pinPt = pin and pin.__points and pin.__points[1]
			check(MP:LineCount() == 1 and ep and math.abs(ep[3]) < 0.01 and math.abs(ep[4] - 68) < 0.01 and pin:IsShown()
				and pinPt and math.abs(pinPt[5] - 68) < 0.01,
				"minimapa: línea hasta la entrada, recortada al borde (" .. tostring(ep and ep[3]) .. ", " .. tostring(ep and ep[4]) .. ")")
			-- minimapa que gira: mirando al oeste, el norte queda a la derecha
			E.cvars.rotateMinimap = "1"
			p.facing = math.pi / 2
			MP:Draw()
			ep = l and l.__ep
			check(ep and math.abs(ep[3] - 68) < 0.01 and math.abs(ep[4]) < 0.01, "minimapa: gira con el minimapa (" .. tostring(ep and ep[3]) .. ", " .. tostring(ep and ep[4]) .. ")")
			E.cvars.rotateMinimap = "0"
			p.facing = 0
			DG.db.profile.minimapPath = false
			MP:Refresh()
			check(MP:LineCount() == 0 and not pin:IsShown(), "minimapa: se puede desactivar (/dg minimapa)")
			DG.db.profile.minimapPath = true
			MP:Refresh()
		end
		-- En otro continente
		p.world = { -8900, 500, 90, 0 }
		DG.Arrow:Update()
		sub = arrow.sub:GetText() or ""
		check(sub:find("Kalimdor", 1, true) ~= nil, "Dungeon Guide: aviso de entrada en otro continente (" .. sub .. ")")
		DG.db.profile.arrowOutside = false
		DG.Arrow:Refresh()
		check(not arrow:IsShown(), "Dungeon Guide: al quitar «también fuera», la flecha se va")
		-- Dentro: el juego oculta la posición -> brújula con rumbo y metros de camino
		p.world = nil
		E.instance = { "Cuevas de los Lamentos", "party", 1, "Normal", 5, 0, false, 43 }
		M.fire("PLAYER_ENTERING_WORLD")
		check(DG:IsInsideSelected(), "Dungeon Guide: detecta que estás dentro de la mazmorra elegida")
		route = DG.state.route
		DG.Arrow:Refresh()
		sub = arrow.sub:GetText() or ""
		check(arrow:IsShown(), "Dungeon Guide: dentro de la mazmorra la flecha sí sale")
		check(sub:find("Rumbo", 1, true) ~= nil and (sub:find(" m de camino", 1, true) or sub:find("por lo que andas", 1, true)) ~= nil,
			"Dungeon Guide: brújula dentro sin posición (" .. sub .. ")")
		check(not route.map or (arrow.instr:GetText() or ""):find("Ahora:", 1, true) and (arrow.dist:GetText() or "") ~= "",
			"Dungeon Guide: sin sala, indicaciones por el recorrido desde el último jefe (" .. tostring(arrow.dist:GetText()) .. " · "
			.. tostring(arrow.instr:GetText()) .. " · " .. tostring(arrow.nextInstr:GetText()) .. ")")
		-- Si el juego da la posición, la flecha sigue el camino
		local gw = route.geoWing
		p.world = { gw.start[1], gw.start[2], gw.start[3], 43 }
		DG.Arrow:Update()
		sub = arrow.sub:GetText() or ""
		check(sub:find("Faltan", 1, true) ~= nil, "Dungeon Guide: la flecha sigue el camino con posición (" .. sub .. ")")
		DG.MinimapPath:Draw()
		check(DG.MinimapPath:LineCount() >= 2, "minimapa: dentro, con posición, lo que queda del tramo con sus curvas (" .. DG.MinimapPath:LineCount() .. ")")
		check((arrow.instr:GetText() or ""):find("Ahora:", 1, true) and (arrow.instr:GetText() or ""):find("hacia el", 1, true),
			"Dungeon Guide: indicación a pie con posición (" .. tostring(arrow.instr:GetText()) .. " · " .. tostring(arrow.nextInstr:GetText()) .. ")")
		-- Jefe derrotado reconocido por su ID de PNJ (en cualquier idioma)
		local before = route.current
		E.cleu = { 0, "UNIT_DIED", false, "", "", 0, 0, "Creature-0-1-2-3-3671-00001", "Lady Anacondra" }
		M.fire("COMBAT_LOG_EVENT_UNFILTERED")
		route = DG.state.route
		local hit
		for _, st in ipairs(route.steps) do if st.npcs and st.npcs[1] == 3671 then hit = st end end
		check(hit ~= nil and hit.completed and route.current > before, "Dungeon Guide: jefe derrotado detectado por el registro de combate")
		check(DG.db.npcNames[3671] == "Lady Anacondra", "Dungeon Guide: aprende el nombre del jefe en tu idioma")
		-- Mapa de ruta
		SlashCmdList.ALLEGRODG("ruta")
		local rm = DG.RouteMap.content
		check(rm ~= nil and DG.RouteMap:IsShown() and _G.AllegroDGRouteMap:IsShown(), "Dungeon Guide: /dg ruta abre el mapa de ruta")
		check(rm ~= nil and (rm.directions:GetText() or "") ~= "", "Dungeon Guide: el mapa de ruta muestra las indicaciones del tramo")
		SlashCmdList.ALLEGRODG("ruta")
		p.world, E.instance, E.cleu = nil, nil, nil
		M.fire("PLAYER_ENTERING_WORLD")
	end
	-- Mazmorra nueva de Forever: entrada aproximada; al entrar se guardan su ID de instancia y la entrada exacta
	if TS.FLAVOR == "FOREVER" then
		local thanes = DG:GetDungeonByMapID(3065)
		check(thanes ~= nil, "Dungeon Guide: mazmorras nuevas de Forever en la lista")
		if thanes then
			local e = Nav:BestEntrance(thanes)
			check(e ~= nil and e.approx, "Dungeon Guide: entrada aproximada de una mazmorra nueva")
			if e then
				p.world = { e.x + 20, e.y, 0, e.c }
				p.speed = 7
				DG.TrackOutdoor()
				p.speed = 0
				E.instance = { "El Salón de los Feudales", "party", 1, "Normal", 5, 0, false, 3065 }
				M.fire("PLAYER_ENTERING_WORLD")
				check(DG.state.dungeon == thanes, "Dungeon Guide: reconoce la instancia nueva por su ID")
				local learned = DG.db.learned.hallofthanes
				check(learned ~= nil and math.abs(learned.x - (e.x + 20)) < 1, "Dungeon Guide: guarda la entrada exacta al cruzar la puerta")
				local r = DG.state.route
				check(r.steps[2].bossName == "Faldrim Anvilmar" and r.steps[3].bossName == "Infurnus" and r.steps[2].displayName == "Faldrim Yunquemar",
					"Dungeon Guide: jefes de la mazmorra nueva con su nombre del juego en español")
				-- un encuentro de otro jefe no marca el que toca: se reconoce por su ID
				DG.Route:SetStep(r, 2, true)
				M.fire("ENCOUNTER_END", 3494, "Saqueo", 1, 5, 1)
				check(not r.steps[2].completed and r.steps[4].completed, "Dungeon Guide: cada encuentro marca su jefe por ID")
				M.fire("ENCOUNTER_END", 3493, "Faldrim Yunquemar", 1, 5, 1)
				check(r.steps[2].completed == true, "Dungeon Guide: un encuentro terminado avanza la guía en mazmorras nuevas")
				p.world, E.instance = nil, nil
				M.fire("PLAYER_ENTERING_WORLD")
			end
		end
	end
	-- 5.1: datos ampliados de las mazmorras de Forever (táctica, botín, misiones) y su botín en GearAdvisor
	if TS.FLAVOR == "FOREVER" then
		local ids = { 3065, 2999, 2998, 2959, 2970, 3039, 2994, 2974, 3001 }
		local nTac, nLoot, nQuest, bad = 0, 0, 0, {}
		for _, id in ipairs(ids) do
			local d = DG:GetDungeonByMapID(id)
			local sd = d and d.static
			if not sd then bad[#bad + 1] = "falta " .. id else
				for _, b in ipairs(sd.bosses or {}) do
					if b.tactic then nTac = nTac + 1 end
					if b.loot then nLoot = nLoot + 1 end
					if not (b.rare or b.optional or b.tactic or b.loot) then bad[#bad + 1] = b.name end
				end
				nQuest = nQuest + #(sd.quests or {})
			end
		end
		check(#bad == 0 and nTac >= 30 and nLoot >= 50 and nQuest >= 45,
			("Dungeon Guide: Forever con tácticas (%d), botín (%d) y misiones (%d) %s"):format(nTac, nLoot, nQuest, table.concat(bad, ", ")))
		local krol = DG:GetDungeonByMapID(3039)
		if krol then
			DG:SelectDungeon(krol)
			local r = DG.state.route
			local nar
			for _, st in ipairs(r.steps) do if st.bossName == "Nar'gurk" then nar = st end end
			local txt = DG.Route.StepNote(nar)
			check(nar and nar.tactic and nar.staticLoot and #nar.staticLoot == 2 and txt:find("Tome of Twilight", 1, true) and txt:find("media salud", 1, true)
				and nar.dangers and #nar.dangers > 0,
				"Dungeon Guide: Nar'gurk con táctica, botín y peligro (" .. tostring(txt) .. ")")
			local st = r.steps[1].text or ""
			check(st:find("Misiones:", 1, true) and st:find("Demar Brant", 1, true) and not st:find("Krom'rosh", 1, true),
				"Dungeon Guide: misiones de la Alianza en la entrada, sin las de la Horda")
			local oldFaction = _G.UnitFactionGroup
			_G.UnitFactionGroup = function() return "Horde", "Horda" end
			local qs = DG.Route:QuestsFor(krol.static)
			local horde, ally = false, false
			for _, q in ipairs(qs) do
				if q.side == "H" then horde = true elseif q.side == "A" then ally = true end
			end
			check(horde and not ally, "Dungeon Guide: con la Horda solo salen sus misiones")
			_G.UnitFactionGroup = oldFaction
			DG.Route:AnnounceToParty(r)
		end
		if TS:IsActive("GA") then
			local GA = TS.GA
			local found, names = nil, {}
			for _, e in ipairs(GA.Loot:GetInstances() or {}) do
				if e.raw and e.raw[1] == "Krol'dok Stronghold" then found = e end
			end
			local okNames = found ~= nil
			if found and krol then
				local dg = {}
				for _, b in ipairs(krol.static.bosses) do dg[b.name] = true end
				for _, b in ipairs(GA.Loot:GetBosses(found) or {}) do
					names[#names + 1] = GA.Loot.BossName(b)
					if not dg[GA.Loot.BossName(b)] then okNames = false end
				end
			end
			local loot = found and GA.Loot:GetLoot(GA.Loot:GetBosses(found)[1]) or {}
			check(okNames and #names == 6 and #loot == 2 and loot[1].id == 274997 and loot[1].kind == "est",
				"GearAdvisor: botín de Krol'dok con los mismos jefes que la guía (" .. table.concat(names, ", ") .. ")")
			-- los nombres de jefe del botín de Forever coinciden con los de la guía en todas sus mazmorras
			local miss = {}
			for _, e in ipairs(GA.Loot:GetInstances() or {}) do
				if e.raw and e.raw[2] == 0 and e.raw[3] > 0 then
					local d = DG:GetDungeonByMapID(e.raw[3])
					local dg = {}
					for _, b in ipairs(d and d.static and d.static.bosses or {}) do dg[b.name] = true end
					for _, b in ipairs(GA.Loot:GetBosses(e) or {}) do
						if not dg[b.raw[1]] then miss[#miss + 1] = e.raw[1] .. ": " .. b.raw[1] end
					end
				end
			end
			check(#miss == 0, "GearAdvisor: jefes del botín de Forever presentes en la guía " .. table.concat(miss, "; "))
		end
	end
	-- 4.5: plantas reales, ruta dibujada, salas y alas (Data/Maps.lua)
	if DG.Maps then
		local nMaps = 0
		for _ in pairs(DG.Maps.dungeons) do nMaps = nMaps + 1 end
		check(nMaps >= 40, "Dungeon Guide: mapas de plantas de las mazmorras y bandas (" .. nMaps .. ")")
		local alcaz = DG:GetDungeonByMapID(2994)
		check(alcaz ~= nil, "Dungeon Guide: Prisión de Alcaz por su ID de instancia")
		if alcaz then
			DG:SelectDungeon(alcaz)
			local r = DG.state.route
			local names = {}
			for _, st in ipairs(r.steps) do if st.kind == "boss" then names[#names + 1] = st.bossName end end
			check(r.map ~= nil and names[1] == "Tidemistress Ca'zass" and names[#names] == "The Questioner" and r.hasEncounterIDs,
				"Dungeon Guide: orden de la ruta dibujada (" .. table.concat(names, ", ") .. ")")
			SlashCmdList.ALLEGRODG("ruta")
			local rm = DG.RouteMap.content
			check(rm and rm.floorMode and rm.floorBar:IsShown() and (rm.floorBar.label:GetText() or ""):find("Planta 1/2", 1, true),
				"Dungeon Guide: el mapa de ruta enseña la planta (" .. tostring(rm and rm.floorBar.label:GetText()) .. ")")
			rm.floorBar.next:Click()
			check((rm.floorBar.label:GetText() or ""):find("Planta 2/2", 1, true) ~= nil, "Dungeon Guide: cambiar de planta a mano")
			-- dentro: sala por el texto de la subzona y jefe por ID de encuentro
			local room = r.map.rooms and r.map.rooms[1]
			E.instance = { "Prisión de Alcaz", "party", 1, "Normal", 5, 0, false, 2994 }
			M.fire("PLAYER_ENTERING_WORLD")
			r = DG.state.route
			if room then
				local oldSub = _G.GetSubZoneText
				_G.GetSubZoneText = function() return room.es or room.n end
				M.fire("ZONE_CHANGED_INDOORS")
				check((rm.info:GetText() or ""):find("Estás en", 1, true) ~= nil, "Dungeon Guide: sala en la que estás (" .. tostring(rm.info:GetText()) .. ")")
				_G.GetSubZoneText = oldSub
			end
			M.fire("ENCOUNTER_END", 3410, "Maestra de las mareas Ca'zass", 1, 5, 1)
			check(r.steps[2].completed and DG.Route:GetCurrent(r).bossName == "Overseer Wrex", "Dungeon Guide: jefe por ID de encuentro y avance")
			SlashCmdList.ALLEGRODG("ruta")
			E.instance = nil
			M.fire("PLAYER_ENTERING_WORLD")
		end
		-- Todas las mazmorras con plantas: cada ala y cada planta se dibujan sin fallos
		local drawnFloors, extras, okAll = 0, 0, true
		SlashCmdList.ALLEGRODG("ruta")
		local rmf = DG.RouteMap.content
		for _, d in ipairs(DG:GetCatalog()) do
			if d.static then
				local nw = d.static.wings and #d.static.wings or 1
				for wi = 1, nw do
					local okSel, errSel = pcall(DG.SelectDungeon, DG, d, wi)
					local r = DG.state.route
					if not okSel then okAll = false M.report("mapa " .. d.static.id .. ": " .. tostring(errSel)) end
					if r and r.map then
						for _, st in ipairs(r.steps) do
							if st.fromMap then
								extras = extras + 1
								if os.getenv("SIM_MAPS") then io.stderr:write(d.static.id .. "#" .. wi .. ": + " .. st.bossName .. (st.rare and " (raro)" or st.optional and " (opcional)" or "") .. "\n") end
							end
						end
						for _ = 1, #(r.map.floors or {}) do
							drawnFloors = drawnFloors + 1
							if rmf.floorBar:IsShown() then rmf.floorBar.next:Click() end
						end
					end
				end
			end
		end
		SlashCmdList.ALLEGRODG("ruta")
		DG:ClearDungeon()
		check(okAll and drawnFloors >= 80, "Dungeon Guide: todas las plantas se dibujan (" .. drawnFloors .. " plantas; "
			.. extras .. " jefes añadidos desde los mapas)")
		-- 4.6: al entrar en una mazmorra con plantas se abre también el mapa de ruta
		do
			DG.db.profile.autoMap = true
			local rm0 = _G.AllegroDGRouteMap
			if rm0 and rm0:IsShown() then rm0:Hide() end
			E.instance = { "Sima Ígnea", "party", 1, "Normal", 5, 0, false, 389 }
			M.fire("PLAYER_ENTERING_WORLD")
			check(_G.AllegroDGRouteMap and _G.AllegroDGRouteMap:IsShown() and DG.RouteMap.content.floorMode,
				"Dungeon Guide: al entrar se abre el mapa de ruta con su planta")
			_G.AllegroDGRouteMap:Hide()
			E.instance = nil
			M.fire("PLAYER_ENTERING_WORLD")
		end
		-- 4.6: mazmorras para tu nivel
		do
			local list = DG:SuggestDungeons(40, 5)
			local names = {}
			for i, e in ipairs(list) do names[i] = e.dungeon.name .. " " .. e.dungeon.minLevel .. "-" .. e.dungeon.maxLevel end
			local ok = #list > 0
			for _, e in ipairs(list) do
				if e.dungeon.isRaid or 40 < e.dungeon.minLevel - 1 or 40 > e.dungeon.maxLevel + 1 then ok = false end
			end
			check(ok, "Dungeon Guide: mazmorras para el nivel 40 (" .. table.concat(names, ", ") .. ")")
			local lines0 = #M.chat
			SlashCmdList.ALLEGRODG("sugerir 40")
			check(table.concat(M.chat, "\n", lines0 + 1):find("Mazmorras para tu nivel", 1, true) ~= nil, "Dungeon Guide: /dg sugerir")
		end
		-- 4.7: flecha desde la sala en la que estás y mini guía
		do
			local Arrow, Nav = DG.Arrow, DG.Nav
			local alcaz = DG:GetDungeonByMapID(2994)
			DG.db.profile.autoMap, DG.db.profile.miniGuide = false, true
			DG:ClearDungeon()
			DG.db.progress[alcaz.key] = nil -- (la prueba de antes dejó a Ca'zass muerta)
			E.instance = { "Prisión de Alcaz", "party", 1, "Normal", 5, 0, false, 2994 }
			M.fire("PLAYER_ENTERING_WORLD")
			local r = DG.state.route
			local mini = DG.MiniGuide:GetFrame()
			check(DG.state.dungeon == alcaz and DG.MiniGuide:IsShown() and (mini.boss:GetText() or ""):find("Maestra de las mareas", 1, true)
				and (mini.progress:GetText() or ""):find("0/5", 1, true),
				"mini guía: se abre al entrar con el primer jefe y el progreso (" .. tostring(mini and mini.boss:GetText()) .. " · "
				.. tostring(mini and mini.progress:GetText()) .. ")")
			mini.next:Click()
			check(DG.Route:GetCurrent(r).kind == "boss" and mini.badge:GetText() == "1." and (mini.note:GetText() or "") ~= "",
				"mini guía: botón siguiente, número del jefe y consejo (" .. tostring(mini.note:GetText()) .. ")")
			M.advance(20, 5) -- (la misma muerte repetida en menos de 15 s se ignora: el juego avisa dos veces)
			M.fire("ENCOUNTER_END", 3410, "Maestra de las mareas Ca'zass", 1, 5, 1)
			check((mini.progress:GetText() or ""):find("1/5", 1, true) and (mini.boss:GetText() or ""):find("Wrex", 1, true),
				"mini guía: al matar el jefe pasa al siguiente (" .. tostring(mini.boss:GetText()) .. ")")
			check(Arrow:CurrentRoom() or (mini.extra:GetText() or ""):find("Desde el último jefe: ahora ", 1, true),
				"mini guía: sin sala, la indicación a pie desde el último jefe (" .. tostring(mini.extra:GetText()) .. ")")

			-- Geometría con una planta de prueba: 200 m de norte a sur y 300 m de este a oeste
			local F = DG.Maps.floors
			rawset(F, 999001, { n = "Test", w = { 0, 0, 200, 300 } })
			rawset(F, 999002, { n = "Test 2", w = { 0, 0, 200, 300 } })
			local room = { n = "Test Room", es = "Sala de prueba", b = { { 999001, 0.5, 0.5, 40, 40, 0 } } }
			local md = { floors = { 999001, 999002 }, rooms = { room }, links = {}, stops = {} }
			local function guide(sp, links)
				md.links = links or {}
				local fake = { map = md, current = 1, steps = { { kind = "boss", title = "Prueba", bossName = "Prueba", mapStop = sp } } }
				Arrow.UpdateRoom(fake)
				return Arrow:RoomGuidance(fake)
			end
			local oldSub = _G.GetSubZoneText
			_G.GetSubZoneText = function() return "Sala de prueba" end
			local gN = guide({ fl = 999001, x = 0.5, y = 0.2 })
			local gE = guide({ fl = 999001, x = 0.8, y = 0.5 })
			local gHere = guide({ fl = 999001, x = 0.52, y = 0.5 })
			local gUp = guide({ fl = 999002, x = 0.5, y = 0.5 }, { { fl = 999001, x = 0.5, y = 0.8, to = 999002, l = "v" } })
			local gNoLink = guide({ fl = 999002, x = 0.5, y = 0.5 })
			-- sala enorme (media planta) con el jefe lejos del centro: rumbo, no "está aquí"
			room.b[1] = { 999001, 0.5, 0.5, 900, 600, 0 }
			local gBig = guide({ fl = 999001, x = 0.5, y = 0.2 })
			room.b[1] = { 999001, 0.5, 0.5, 40, 40, 0 }
			check(gN and math.abs(gN.dist - 60) < 0.01 and Nav.DirName(gN.bearing) == "norte"
				and gE and math.abs(gE.dist - 90) < 0.01 and Nav.DirName(gE.bearing) == "este"
				and gHere and gHere.here and gUp and gUp.link and gUp.link.to == 999002 and Nav.DirName(gUp.bearing) == "sur"
				and math.abs(gUp.dist - 60) < 0.01 and gNoLink and gNoLink.otherFloor == 999002 and not gNoLink.bearing
				and gBig and gBig.inside and not gBig.here and math.abs(gBig.dist - 60) < 0.01,
				"flecha por salas: rumbo, distancia, jefe en la sala y escaleras a otra planta")
			-- En un pasillo sin nombre se sigue usando la última sala
			_G.GetSubZoneText = function() return "" end
			local gLast = guide({ fl = 999001, x = 0.5, y = 0.2 })
			check(gLast and not gLast.fresh and gLast.roomName == "Sala de prueba", "flecha por salas: entre salas usa la última")

			-- 5.2: con recorrido dibujado la flecha sigue el camino (en L: 60 m al norte y 90 m al este), no la recta
			_G.GetSubZoneText = function() return "Sala de prueba" end
			do
				local md2 = { floors = { 999001 }, rooms = { room }, links = {}, stops = {},
					paths = { { k = "main", fl = 999001, t0 = 0, t1 = 1, p = { 0.5, 0.8, 0.5, 0.2, 0.8, 0.2 } } } }
				local sp = { fl = 999001, x = 0.8, y = 0.2, t = 1 }
				local fake = { map = md2, current = 1, steps = { { kind = "boss", title = "Prueba", bossName = "Prueba", mapStop = sp } } }
				Arrow.UpdateRoom(fake)
				local g = Arrow:RoomGuidance(fake)
				check(g and g.walk and Nav.DirName(g.bearing) == "norte" and math.abs(g.dist - 150) < 1 and g.dirs and #g.dirs == 2
					and g.dirs[1].text:find("norte", 1, true) and g.dirs[2].text:find("este", 1, true)
					and g.progress and math.abs(g.progress - 200.4 / 701.4) < 0.01, -- (el avance va por píxeles del mapa)
					"flecha: sigue el recorrido dibujado desde tu sala (" .. tostring(g and g.dirs and g.dirs[1] and g.dirs[1].text) .. " · "
					.. tostring(g and math.floor(g.dist)) .. " m · " .. tostring(g and g.progress) .. ")")
				-- el camino cambia de planta antes del jefe: hasta la escalera
				rawset(F, 999002, { n = "Test 2", w = { 0, 0, 200, 300 } })
				local md3 = { paths = { { k = "main", fl = 999001, t0 = 0, t1 = 0.5, p = { 0.5, 0.8, 0.5, 0.2 } },
					{ k = "main", fl = 999002, t0 = 0.5, t1 = 1, p = { 0.5, 0.2, 0.8, 0.2 } } } }
				local wk = Nav:WalkFrom(md3, 999001, 0.5, 0.5, 0, 1)
				local wk2 = Nav:WalkFrom(md3, 999001, 0.5, 0.5, 0, 0.375) -- solo hasta los 3/4 del primer tramo
				check(wk and wk.nextFloor == 999002 and math.abs(wk.toStairs - 60) < 1 and math.abs(wk.dist - 150) < 1
					and wk2 and not wk2.nextFloor and math.abs(wk2.dist - 30) < 1,
					"flecha: camino con cambio de planta (escalera a " .. tostring(wk and wk.toStairs) .. " m) y hasta el jefe que toca")
				-- recorrido dibujado con muchos puntos en zigzag: indicaciones por rumbo neto, no una por trozo
				local zz = { { 0, 0, 0 } }
				for i = 1, 50 do zz[#zz + 1] = { i * 2, (i % 2 == 0) and 0 or 0.9, 0 } end
				zz[#zz + 1] = { 100, 60, 0 }
				local dz = Nav:Directions(zz, 15)
				check(#dz == 2 and dz[1].text:find("hacia el norte", 1, true) and dz[2].text:find("60 m hacia el oeste", 1, true),
					"flecha: indicaciones de un recorrido en zigzag (" .. tostring(dz[1] and dz[1].text) .. " · " .. tostring(dz[2] and dz[2].text) .. ")")
				-- el panel de la flecha: distancia, tiempo a pie e indicaciones
				local sel = DG.state.route
				DG.state.route = fake
				local oldInside = DG.IsInsideSelected
				DG.IsInsideSelected = function() return true end
				DG.db.profile.showArrow = true
				Arrow:Refresh()
				local af = _G.AllegroDGArrowFrame
				local instr, nxt = af and af.instr:GetText() or "", af and af.nextInstr:GetText() or ""
				check(af and af:IsShown() and (af.dist:GetText() or ""):find("150 m", 1, true) and (af.eta:GetText() or ""):find("s", 1, true)
					and instr:find("Ahora:", 1, true) and instr:find("norte", 1, true) and nxt:find("Luego:", 1, true) and nxt:find("este", 1, true)
					and af.bar and af.bar:IsShown(),
					"flecha: panel con distancia, tiempo e indicaciones (" .. tostring(af and af.dist:GetText()) .. " " .. tostring(af and af.eta:GetText())
					.. " · " .. instr .. " · " .. nxt .. ")")
				DG.IsInsideSelected = oldInside
				DG.state.route = sel
				Arrow:Refresh()
			end

			-- Con los datos de Alcaz: en Máxima seguridad (abajo) y Wrex arriba -> la escalera
			local maxsec
			for _, rm in ipairs(r.map.rooms or {}) do maxsec = maxsec or rm end
			_G.GetSubZoneText = function() return maxsec and (maxsec.es or maxsec.n) or "" end
			M.fire("ZONE_CHANGED_INDOORS")
			DG.db.profile.showArrow = true
			E.player.facing = nil
			Arrow:Refresh()
			local af = _G.AllegroDGArrowFrame
			local g = Arrow:RoomGuidance(r)
			local sub = af and af.sub:GetText() or ""
			check(g and g.link and g.link.to == 1029941 and g.bearing and sub:find("Escalera hacia", 1, true)
				and math.abs(af.arrow:GetRotation() - g.bearing) < 1e-6,
				"flecha por salas: en Alcaz te manda a la escalera de subida (" .. sub .. ")")
			E.player.facing = 1
			Arrow:Update()
			check(g and g.bearing and math.abs(af.arrow:GetRotation() - ((g.bearing - 1) % (2 * math.pi))) < 1e-6,
				"flecha por salas: gira con tu orientación si el juego la da")
			check((mini.extra:GetText() or ""):find("escalera a", 1, true) ~= nil,
				"mini guía: sala y escalera hacia el jefe (" .. tostring(mini.extra:GetText()) .. ")")
			E.player.facing = 0
			_G.GetSubZoneText = oldSub
			rawset(F, 999001, nil)
			rawset(F, 999002, nil)
			-- al salir se cierra (se abrió sola); /dg mini la abre a mano
			E.instance = nil
			M.fire("PLAYER_ENTERING_WORLD")
			check(not DG.MiniGuide:IsShown(), "mini guía: se cierra al salir de la mazmorra")
			SlashCmdList.ALLEGRODG("mini")
			check(DG.MiniGuide:IsShown(), "mini guía: /dg mini la abre")
			SlashCmdList.ALLEGRODG("mini")
			DG:ClearDungeon()
		end
		-- Monasterio Escarlata: el ala sale de la planta que da el juego
		local sm = DG:GetDungeonByMapID(189)
		if sm then
			local oldMap = E.player.mapID
			E.player.mapID = 303
			E.instance = { "Monasterio Escarlata", "party", 1, "Normal", 5, 0, false, 189 }
			M.fire("PLAYER_ENTERING_WORLD")
			check(DG.state.dungeon == sm and DG.state.route.wingIndex == 2, "Dungeon Guide: ala por la planta del juego (" .. tostring(DG.state.route and DG.state.route.wingIndex) .. ")")
			E.player.mapID = oldMap
			E.instance = nil
			M.fire("PLAYER_ENTERING_WORLD")
		end
		-- 1.1.1: dentro de una mazmorra nueva de Forever (sin tramos calculados ni posición), sin sala
		-- conocida: la flecha sale igual, por el recorrido dibujado desde la entrada y luego desde el último jefe
		local thanes = DG:GetDungeonByMapID(3065)
		if thanes then
			DG:ClearDungeon()
			DG.db.progress[thanes.key] = nil
			DG.db.profile.showArrow, DG.db.profile.autoMap = true, false
			local oldSub = _G.GetSubZoneText
			_G.GetSubZoneText = function() return "" end
			local oldWorld = E.player.world
			E.player.world = nil
			E.instance = { "Sala de los Thanes", "party", 1, "Normal", 5, 0, false, 3065 }
			M.fire("PLAYER_ENTERING_WORLD")
			local af = _G.AllegroDGArrowFrame
			local sub = af and af.sub:GetText() or ""
			check(af and af.beta and af.beta:IsShown(), "flecha: dentro lleva la marca BETA")
			check(DG:IsInsideSelected() and af and af:IsShown() and af.arrow:IsShown() and sub:find("Rumbo", 1, true)
				and sub:find("desde la entrada", 1, true) and (af.dist:GetText() or ""):find("m", 1, true),
				"flecha: en una mazmorra nueva de Forever sin sala apunta por el recorrido desde la entrada (" .. sub .. ")")
			local r = DG.state.route
			local first = DG.Arrow.NextMapBoss(r)
			M.advance(20, 5)
			if first and first.encounterIDs then M.fire("ENCOUNTER_END", first.encounterIDs[1], first.bossName, 1, 5, 1) end
			sub = af and af.sub:GetText() or ""
			check(first and first.completed and af.arrow:IsShown() and sub:find("desde el último jefe", 1, true),
				"flecha: tras matar al primer jefe sigue desde él (" .. sub .. ")")
			-- cuentapasos: al andar, bajan los metros que faltan y cambian las indicaciones
			local function yards() return tonumber(((af.dist:GetText() or ""):gsub("[^%d]", ""))) or 0 end
			local before, instr0 = yards(), af.instr:GetText()
			E.player.speed = 7
			for _ = 1, 40 do M.advance(0.25, 0.25) DG.Arrow:Update() end
			E.player.speed = 0
			local after = yards()
			check(before > 0 and after <= before - 50 and DG.Arrow:Walked() >= 60,
				"flecha: al andar avanza por el recorrido (" .. before .. " m -> " .. after .. " m, "
				.. math.floor(DG.Arrow:Walked()) .. " m andados · " .. tostring(instr0) .. " -> " .. tostring(af.instr:GetText()) .. ")")
			-- 1.1.1: la guía empieza de cero si la instancia es otra (otro número de copia en los GUID de los PNJ)
			local key = thanes.key
			M.fire("NAME_PLATE_UNIT_ADDED", "target")
			E.units = E.units or {}
			local oldTargetGUID = _G.UnitGUID
			local copy = 11111
			_G.UnitGUID = function(unit) if unit == "nameplate1" then return "Creature-0-1-3065-" .. copy .. "-999-0001" end return oldTargetGUID(unit) end
			M.fire("NAME_PLATE_UNIT_ADDED", "nameplate1")
			check(DG.db.progress[key] and DG.db.progress[key].zone == 11111 and first.completed,
				"reinicio: guarda la copia de la instancia sin tocar el progreso")
			copy = 22222
			M.fire("NAME_PLATE_UNIT_ADDED", "nameplate1")
			check(not first.completed and r.current == 1 and DG.db.progress[key].zone == 22222,
				"reinicio: otra copia de la instancia -> la guía empieza de cero")
			_G.UnitGUID = oldTargetGUID
			-- un jefe ya muerto que vuelve a empezar su combate
			M.advance(20, 5)
			M.fire("ENCOUNTER_END", first.encounterIDs[1], first.bossName, 1, 5, 1)
			check(first.completed, "reinicio: (jefe marcado otra vez)")
			M.fire("ENCOUNTER_START", first.encounterIDs[1], first.bossName, 1, 5)
			check(not first.completed, "reinicio: el jefe muerto vuelve a empezar -> la guía empieza de cero")
			-- el aviso del juego al reiniciar a mano
			M.advance(20, 5)
			M.fire("ENCOUNTER_END", first.encounterIDs[1], first.bossName, 1, 5, 1)
			M.fire("CHAT_MSG_SYSTEM", (_G.INSTANCE_RESET_SUCCESS or "%s has been reset."):format(thanes.name))
			check(not first.completed, "reinicio: el aviso de reinicio del juego deja la guía de cero")
			-- botón Reiniciar del mapa de ruta
			DG.RouteMap:OpenWindow()
			local rmc = DG.RouteMap.content
			M.advance(20, 5)
			M.fire("ENCOUNTER_END", first.encounterIDs[1], first.bossName, 1, 5, 1)
			check(rmc.reset and rmc.reset:IsShown(), "mapa de ruta: botón Reiniciar a la vista")
			if rmc.reset then rmc.reset:Click() end
			check(not first.completed and r.current == 1, "mapa de ruta: el botón Reiniciar deja la guía de cero")
			_G.AllegroDGRouteMap:Hide()
			-- salas con otro nombre en el juego: sin acentos ni artículos, o un nombre dentro del otro
			local md = { rooms = { { n = "The Grim Guzzler", es = "El Tragapenas" }, { n = "Hall of Crafters", es = "Sala de los Artesanos" } } }
			_G.GetSubZoneText = function() return "Grim Guzzler" end
			local a = DG.Nav:FindRoom(md)
			_G.GetSubZoneText = function() return "Salá de Artesanos" end
			local b = DG.Nav:FindRoom(md)
			check(a == md.rooms[1] and b == md.rooms[2], "flecha: reconoce la sala aunque el juego la nombre distinto")
			_G.GetSubZoneText = oldSub
			E.player.world = oldWorld
			E.instance = nil
			M.fire("PLAYER_ENTERING_WORLD")
			DG:ClearDungeon()
		end
		-- 1.1.2: donde el juego da tu posición dentro (Bastión Krol'dok, según TomTom y OpenMap),
		-- la flecha y el mapa de ruta la usan: la flecha sigue el recorrido desde donde estás
		local krol = DG:GetDungeonByMapID(3039)
		if krol and DG.Maps then
			DG:ClearDungeon()
			DG.db.progress[krol.key] = nil
			DG.db.profile.showArrow, DG.db.profile.autoMap = true, false
			local oldSub, oldWorld, oldFacing = _G.GetSubZoneText, E.player.world, E.player.facing
			_G.GetSubZoneText = function() return "" end
			local fl = 1030391
			local tf = DG.Maps.floors[fl].f
			local function At(u, v)
				local du, dv = u - tf[3], v - tf[6]
				local det = tf[1] * tf[5] - tf[2] * tf[4]
				return { (tf[5] * du - tf[2] * dv) / det, (tf[1] * dv - tf[4] * du) / det, 0, 3039 }
			end
			E.player.facing = nil
			E.player.world = At(0.2061, 0.7765)
			E.instance = { "Bastión Krol'dok", "party", 1, "Normal", 5, 0, false, 3039 }
			M.fire("PLAYER_ENTERING_WORLD")
			local af = _G.AllegroDGArrowFrame
			DG.Arrow:Refresh()
			local function yards() return tonumber(((af.dist:GetText() or ""):gsub("[^%d]", ""))) or 0 end
			local sub, d0 = af.sub:GetText() or "", yards()
			local me = DG.Nav:PlayerFloor(DG.state.route.map)
			check(me and me.fl == fl and math.abs(me.u - 0.2061) < 1e-3 and sub:find("tu posición del juego", 1, true) and d0 > 0,
				"flecha: con la posición del juego dentro sigue el recorrido desde donde estás (" .. sub .. ", " .. d0 .. " m)")
			-- andas por el recorrido: bajan los metros y la flecha gira hacia donde vas
			M.advance(1, 1)
			E.player.world = At(0.2092, 0.7377)
			M.advance(1, 1)
			DG.Arrow:Update()
			local d1 = yards()
			check(d1 < d0 and DG.Nav:MoveHeading() ~= nil, "flecha: al moverte con posición bajan los metros (" .. d0 .. " -> " .. d1 .. " m) y sabe hacia dónde vas")
			-- te sales del camino
			M.advance(1, 1)
			E.player.world = At(0.25, 0.90)
			M.advance(1, 1)
			DG.Arrow:Update()
			sub = af.sub:GetText() or ""
			check(sub:find("salido del camino", 1, true) ~= nil, "flecha: avisa si te sales del camino (" .. sub .. ")")
			-- el mapa de ruta te pinta en tu planta
			E.player.world = At(0.2092, 0.7377)
			M.advance(1, 1)
			DG.RouteMap:OpenWindow()
			M.advance(1, 1)
			local rmc = DG.RouteMap.content
			check(rmc.player and rmc.player:IsShown(), "mapa de ruta: con posición del juego te pinta en el plano de la mazmorra")
			_G.AllegroDGRouteMap:Hide()
			-- /dg pos dice qué da el juego
			local okPos, errPos = pcall(SlashCmdList.ALLEGRODG, "pos")
			check(okPos, "/dg pos: enseña qué posición da el juego (" .. tostring(errPos) .. ")")
			-- Krol'dok de verdad: UnitPosition no da nada y el juego te pone en el mapa de Riverglades
			-- (2548), en las coordenadas de los Reinos del Este (continente 0, no la instancia)
			local oldMap, oldX, oldY = E.player.mapID, E.player.x, E.player.y
			E.player.world = nil
			local pt = At(0.2092, 0.7377)
			E.player.mapID, E.player.x, E.player.y = 2548, pt[2] / -3000, pt[1] / -2000
			M.advance(1, 1)
			DG.Arrow:Update()
			sub = af.sub:GetText() or ""
			me = DG.Nav:PlayerFloor(DG.state.route.map)
			check(me and me.fl == fl and math.abs(me.u - 0.2092) < 1e-3 and sub:find("tu posición del juego", 1, true),
				"flecha: con la posición del mapa del juego (Riverglades, como en Krol'dok) te sigue (" .. sub .. ")")
			E.player.mapID, E.player.x, E.player.y = oldMap, oldX, oldY
			-- Krol'dok de verdad (/dg pos de Arturo): ninguna API da la posición y el mapa del juego es el
			-- continente (1415). El mapa de ruta pide al juego su propia marca (UnitPositionFrame) estirada
			-- para que el continente case con el plano: tu flecha cae donde estás.
			E.player.world = nil
			local oldW2M = _G.C_Map.GetWorldPosFromMapPos
			local oldPMP = _G.C_Map.GetPlayerMapPosition
			_G.C_Map.GetWorldPosFromMapPos = function(_, pos) return 0, _G.CreateVector2D(4000 - pos.y * 20000, 2000 - pos.x * 12000) end
			_G.C_Map.GetPlayerMapPosition = function() return nil end
			E.player.mapID = 1415
			DG.RouteMap:OpenWindow()
			M.advance(1, 1)
			local rmc2 = DG.RouteMap.content
			local ef = DG.RouteMap:EngineFrame()
			local okDot = DG.RouteMap:EngineDotShown() and not (rmc2.player and rmc2.player:IsShown())
				and ef.uiMapID == 1415 and ef.units[1] == "player"
			-- dónde dibujaría el juego tu flecha: tu sitio en el continente, dentro del marco
			local here = At(0.2092, 0.7377)
			local mx, my = (2000 - here[2]) / 12000, (4000 - here[1]) / 20000
			local _, _, _, ox, oy = ef:GetPoint(1)
			local cw, ch = DG.RouteMap:CanvasSize()
			local px, py = ox + mx * ef:GetWidth(), -oy + my * ef:GetHeight()
			local ex, ey = 0.2092 * cw, 0.7377 * ch
			local err = math.sqrt((px - ex) ^ 2 + (py - ey) ^ 2)
			check(okDot and err < 3, ("mapa de ruta: sin posición para el addon pide al juego que te pinte (UnitPositionFrame), en tu sitio (%.1f px de error)"):format(err))
			_G.AllegroDGRouteMap:Hide()
			-- el marcador del juego como sonda: el juego sabe dónde estás (truth) y deja leer la distancia
			-- a su marcador; la flecha la usa para saber por dónde vas y si te alejas
			local oldM2W = _G.C_Map.GetMapPosFromWorldPos
			_G.C_Map.GetMapPosFromWorldPos = function(_, pos, id) return id, _G.CreateVector2D((2000 - pos.y) / 12000, (4000 - pos.x) / 20000) end
			local wp, tracking = nil, false
			local mine = { uiMapID = 1415, position = _G.CreateVector2D(0.1, 0.1), mine = true }
			wp = mine
			local saved = { UiMapPoint = _G.UiMapPoint, Can = _G.C_Map.CanSetUserWaypointOnMap, Set = _G.C_Map.SetUserWaypoint,
				Get = _G.C_Map.GetUserWaypoint, Has = _G.C_Map.HasUserWaypoint, Clear = _G.C_Map.ClearUserWaypoint,
				ST = _G.C_SuperTrack, Nav = _G.C_Navigation }
			_G.UiMapPoint = { CreateFromCoordinates = function(id, x, y) return { uiMapID = id, position = _G.CreateVector2D(x, y) } end }
			_G.C_Map.CanSetUserWaypointOnMap = function(id) return id == 1415 end
			_G.C_Map.SetUserWaypoint = function(pt) wp = pt end
			_G.C_Map.GetUserWaypoint = function() return wp end
			_G.C_Map.HasUserWaypoint = function() return wp ~= nil end
			_G.C_Map.ClearUserWaypoint = function() wp = nil end
			_G.C_SuperTrack = setmetatable({ SetSuperTrackedUserWaypoint = function(v) tracking = v end,
				IsSuperTrackingUserWaypoint = function() return tracking end }, { __index = saved.ST })
			local truth
			_G.C_Navigation = { GetDistance = function()
				if not (wp and tracking and truth) then return 0 end
				local wn, ww = 4000 - wp.position.y * 20000, 2000 - wp.position.x * 12000
				return math.sqrt((wn - truth[1]) ^ 2 + (ww - truth[2]) ^ 2)
			end }
			DG.Route:ResetRun(DG.state.route, true)
			-- vas por el recorrido desde la entrada
			local walkPts = DG.state.route.map.paths[1].p
			local function Go(i) truth = At(walkPts[2 * i - 1], walkPts[2 * i]) M.advance(0.4, 0.4) DG.Arrow:Update() end
			for i = 1, 6 do Go(i) end
			local d1 = yards()
			for i = 7, 12 do Go(i) end
			local d2 = yards()
			sub = af.sub:GetText() or ""
			check(d2 < d1 and sub:find("marcador del juego", 1, true) and wp ~= mine and tracking,
				"flecha: con el marcador del juego sabe por dónde vas del camino (" .. d1 .. " -> " .. d2 .. " m · " .. sub .. ")")
			-- das la vuelta: la distancia crece y avisa
			for i = 11, 4, -1 do Go(i) end
			sub = af.sub:GetText() or ""
			check(sub:find("Te alejas", 1, true) ~= nil and yards() > d2, "flecha: si te alejas lo dice (" .. sub .. ", " .. yards() .. " m)")
			-- /dg pos dice si se puede usar
			local okProbe = pcall(SlashCmdList.ALLEGRODG, "pos")
			check(okProbe, "/dg pos: prueba el marcador del juego")
			-- al salir, tu marcador vuelve
			E.instance = nil
			M.fire("PLAYER_ENTERING_WORLD")
			check(wp == mine and tracking == false, "marcador del juego: al salir vuelve tu propio marcador")
			E.instance = { "Bastión Krol'dok", "party", 1, "Normal", 5, 0, false, 3039 }
			M.fire("PLAYER_ENTERING_WORLD")
			_G.UiMapPoint, _G.C_SuperTrack, _G.C_Navigation = saved.UiMapPoint, saved.ST, saved.Nav
			_G.C_Map.CanSetUserWaypointOnMap, _G.C_Map.SetUserWaypoint, _G.C_Map.GetUserWaypoint = saved.Can, saved.Set, saved.Get
			_G.C_Map.HasUserWaypoint, _G.C_Map.ClearUserWaypoint = saved.Has, saved.Clear
			_G.C_Map.GetMapPosFromWorldPos = oldM2W
			_G.C_Map.GetWorldPosFromMapPos, _G.C_Map.GetPlayerMapPosition = oldW2M, oldPMP
			E.player.mapID = oldMap
			-- sin posición vuelve el cuentapasos
			E.player.world = nil
			M.advance(1, 1)
			DG.Arrow:Update()
			sub = af.sub:GetText() or ""
			check(not sub:find("tu posición del juego", 1, true), "flecha: sin posición vuelve a ir por lo que andas (" .. sub .. ")")
			_G.GetSubZoneText = oldSub
			E.player.world, E.player.facing = oldWorld, oldFacing
			E.instance = nil
			M.fire("PLAYER_ENTERING_WORLD")
			DG:ClearDungeon()
		end
		-- 2.0.0: el localizador (técnica de Dungeon Maps Navigation). Dentro el juego no da tu posición, pero sí la
		-- distancia al punto que sigues: Allegro sigue maestros de vuelo uno tras otro y calcula dónde estás.
		local rfc = DG:GetDungeonByMapID(389)
		if rfc and DG.Locator and DG.TaxiNodes and DG.Maps then
			local L = DG.Locator
			L:Reset()
			DG:ClearDungeon()
			local saved = { ST = _G.C_SuperTrack, Nav = _G.C_Navigation, SF = _G.SuperTrackedFrame, Enum = _G.Enum,
				world = E.player.world, facing = E.player.facing, speed = E.player.speed, sub = _G.GetSubZoneText,
				inGroup = _G.IsInGroup, cvar = _G.GetCVar, arrow = DG.db.profile.showArrow, autoMap = DG.db.profile.autoMap,
				qlog = _G.C_QuestLog and _G.C_QuestLog.GetLogIndexForQuestID, pmp = _G.C_Map.GetPlayerMapPosition }
			_G.GetSubZoneText = function() return "" end
			_G.C_Map.GetPlayerMapPosition = function() return nil end -- dentro, el mapa del juego tampoco te sitúa
			local track = { kind = 0, quest = 4242 } -- lo tuyo: una misión
			local switches, truth = 0, nil
			local function Changed() M.fire("SUPER_TRACKING_CHANGED") end
			_G.C_SuperTrack = {
				SetSuperTrackedMapPin = function(t, id) track = { kind = 6, pinType = t, pinID = id } switches = switches + 1 Changed() end,
				GetSuperTrackedMapPin = function() if track.kind == 6 then return track.pinType, track.pinID end end,
				ClearSuperTrackedMapPin = function() if track.kind == 6 then track = {} Changed() end end,
				GetSuperTrackedQuestID = function() return track.kind == 0 and track.quest or 0 end,
				SetSuperTrackedQuestID = function(q) track = { kind = 0, quest = q } Changed() end,
				IsSuperTrackingUserWaypoint = function() return track.kind == 1 end,
				SetSuperTrackedUserWaypoint = function(v) if v then track = { kind = 1 } elseif track.kind == 1 then track = {} end Changed() end,
				GetHighestPrioritySuperTrackingType = function() return track.kind end,
			}
			-- el juego sabe dónde estás (truth) y da la distancia en línea recta al maestro que sigues
			local function Real(node) return math.sqrt((node[3] - truth[1]) ^ 2 + (node[4] - truth[2]) ^ 2 + (node[5] - truth[3]) ^ 2) end
			local alpha = {}
			_G.Enum = setmetatable({ NavigationState = { Invalid = 0, Occluded = 1, InRange = 2, Disabled = 3 } }, { __index = saved.Enum })
			_G.SuperTrackedFrame = { SetTargetAlphaForState = function(_, st, a) alpha[st] = a end }
			-- la cámara mira hacia yaw (90° de campo); el marcador (oculto) del maestro seguido, en la pantalla
			local yaw, SW, clamped = 0, 1024, false
			local navFrame = { GetEffectiveScale = function() return 1 end }
			function navFrame:GetCenter()
				local node = track.kind == 6 and DG.TaxiNodes[track.pinID]
				if not (node and truth) then return SW / 2, 384 end
				local b = math.atan2(node[4] - truth[2], node[3] - truth[1])
				local th = (yaw - b + math.pi) % (2 * math.pi) - math.pi -- a la derecha de donde miras
				clamped = math.abs(th) >= math.rad(45)
				if clamped then return th > 0 and SW or 0, 384 end
				return SW / 2 + math.tan(th) * SW / 2, 384
			end
			_G.C_Navigation = {
				GetDistance = function() if track.kind ~= 6 or not truth then return 0 end return Real(DG.TaxiNodes[track.pinID]) end,
				GetFrame = function() return navFrame end,
				WasClampedToScreen = function() navFrame:GetCenter() return clamped end,
			}
			_G.GetCVar = function(k) if k == "cameraFov" then return "90" end if saved.cvar then return saved.cvar(k) end end
			_G.WorldFrame:SetSize(1024, 768)
			if _G.C_QuestLog then _G.C_QuestLog.GetLogIndexForQuestID = function(q) if q == 4242 or q == 888 or q == 777 then return 1 end end end
			E.player.world, E.player.facing, E.player.speed = nil, nil, 0
			DG.db.profile.showArrow, DG.db.profile.autoMap = true, false
			E.instance = { "Sima Ígnea", "party", 1, "Normal", 5, 0, false, 389 }
			M.fire("PLAYER_ENTERING_WORLD")
			local md = DG.state.route and DG.state.route.map
			local fl = md and md.floors and md.floors[1]
			local function At(u, v, z) local n, w = DG.Nav.FloorToWorld(fl, u, v) return { n, w, z or -30 } end
			truth = At(0.45, 0.5)
			DG.RouteMap:OpenWindow()
			_G.GameTooltip:Hide() -- con una descripción a la vista no se cambia lo que sigues
			M.advance(1, 0.05)
			local n, w, _, inst, _, old = L:Get()
			local err = n and math.sqrt((n - truth[1]) ^ 2 + (w - truth[2]) ^ 2) or 999
			check(n and err < 0.5 and inst == 389 and not old,
				("localizador: dentro calcula tu sitio con las distancias a los maestros de vuelo (%.2f m de error)"):format(err))
			check(track.kind == 6 and DG.TaxiNodes[track.pinID] and alpha[1] == 0 and alpha[2] == 0,
				"localizador: mientras mide sigue maestros de vuelo y oculta el marcador del juego")
			local me = DG.Nav:PlayerFloor(md)
			check(me and me.fl == fl and math.abs(me.u - 0.45) < 0.01 and math.abs(me.v - 0.5) < 0.01 and me.src == "localizador",
				"localizador: te pone en tu planta del mapa de ruta")
			M.advance(0.5, 0.05)
			local rmc = DG.RouteMap.content
			check(rmc.player:IsShown() and rmc.status:IsShown() and (rmc.status:GetText() or ""):find("directo", 1, true),
				"mapa de ruta: tu flecha dentro de la mazmorra y la línea de estado («" .. tostring(rmc.status:GetText()) .. "»)")
			-- quieto no cambia de maestro (tras buscar uno que se vea en la pantalla; un vistazo cada 5 s)
			M.advance(1, 0.05)
			local s0 = switches
			M.advance(1.5, 0.05)
			check(switches == s0, "localizador: quieto no cambia de maestro (" .. (switches - s0) .. " cambios)")
			-- hacia dónde miras: por dónde cae en la pantalla el marcador del maestro seguido
			yaw = math.rad(100)
			M.advance(1.5, 0.05)
			local f = DG.Nav:Facing()
			local diff = f and math.deg(math.abs((f - yaw + math.pi) % (2 * math.pi) - math.pi)) or 999
			check(f and diff < 2, ("localizador: sabe hacia dónde miras aunque no te muevas (%.1f° de error)"):format(diff))
			-- «Encuéntrame»: aro alrededor de tu flecha
			DG.RouteMap:Follow()
			M.advance(0.3, 0.05)
			check(rmc.pulse:IsShown(), "mapa de ruta: «Encuéntrame» saca un aro de tu flecha")
			M.advance(1.5, 0.05)
			check(not rmc.pulse:IsShown(), "mapa de ruta: el aro se va solo")
			-- andando te sigue
			E.player.speed = 7
			local maxAge = 0
			for i = 1, 16 do
				truth = At(0.45 + i * 0.01, 0.5)
				M.advance(0.25, 0.05)
				local _, _, _, _, age = L:Get()
				maxAge = math.max(maxAge, age or 99)
			end
			check(maxAge <= 0.35 and DG.Nav:MoveHeading() ~= nil and not DG.Nav.Beacon.owned,
				("localizador: andando mide cada cuarto de segundo (sitio de hace %.2f s como mucho) sin poner el marcador de la flecha"):format(maxAge))
			E.player.speed = 0
			M.advance(0.7, 0.05)
			n, w = L:Get()
			err = n and math.sqrt((n - truth[1]) ^ 2 + (w - truth[2]) ^ 2) or 999
			check(err < 0.5, ("localizador: al pararte tu sitio es el de verdad (%.2f m)"):format(err))
			-- combate: vuelve lo tuyo y tu sitio se queda como el último
			E.combat = true
			M.fire("PLAYER_REGEN_DISABLED")
			local _, _, _, _, _, oldC = L:Get()
			check(track.kind == 0 and track.quest == 4242 and alpha[1] == 0.6 and alpha[2] == 1 and oldC,
				"localizador: en combate te devuelve lo que seguías y el marcador del juego; tu sitio queda como el último")
			M.advance(0.5, 0.05)
			check((rmc.player:GetAlpha() or 1) < 0.6, "mapa de ruta: en combate tu flecha queda tenue")
			E.combat = false
			M.fire("PLAYER_REGEN_ENABLED")
			M.advance(0.6, 0.05)
			_, _, _, _, _, oldC = L:Get()
			check(not oldC and track.kind == 6, "localizador: al acabar el combate vuelve a medir")
			-- eliges seguir otra cosa: se respeta hasta que lo dejes
			_G.C_SuperTrack.SetSuperTrackedQuestID(777)
			local s1 = switches
			M.advance(2, 0.05)
			check(track.kind == 0 and track.quest == 777 and switches == s1 and L:Paused() and alpha[2] == 1,
				"localizador: si eliges seguir otra cosa mientras mide, se respeta")
			check((L:StatusLine() or ""):find("pausa", 1, true), "mapa de ruta: la línea de estado dice que está en pausa")
			track = {}
			Changed()
			M.advance(0.6, 0.05)
			check(not L:Paused() and track.kind == 6, "localizador: cuando dejas de seguirlo vuelve a medir")
			-- lo que cambia el juego al avanzar tus misiones no lo para (y es lo que vuelve después)
			M.fire("QUEST_LOG_UPDATE")
			_G.C_SuperTrack.SetSuperTrackedQuestID(888)
			M.advance(0.6, 0.05)
			check(not L:Paused() and track.kind == 6, "localizador: lo que cambia el juego con tus misiones no lo para")
			-- con el mapa del mundo abierto no cambia nada
			_G.WorldMapFrame:Show()
			local s2 = switches
			E.player.speed = 7
			for i = 1, 4 do
				truth = At(0.6 - i * 0.01, 0.5)
				M.advance(0.25, 0.05)
			end
			check(switches == s2, "localizador: con el mapa del mundo abierto no cambia lo que sigues")
			_G.WorldMapFrame:Hide()
			E.player.speed = 0
			M.advance(0.7, 0.05)
			-- tu grupo con Allegro, en el mapa; y tu sitio para ellos
			M.fire("CHAT_MSG_ADDON", "AllegroPos", ("P:389:%.1f:%.1f"):format(truth[1] + 4, truth[2] + 4), "PARTY", "Luis-Reino")
			M.advance(0.3, 0.05)
			local mates = L:Party()
			check(#mates == 1 and mates[1].name == "Luis" and DG.RouteMap.UpdateMates(md) == 1,
				"mapa de ruta: tu grupo con Allegro sale en el mapa")
			_G.IsInGroup = function() return true end
			E.sent = {}
			E.player.speed = 7
			truth = At(0.5, 0.52)
			M.advance(1, 0.05)
			local sentPos = false
			for _, m in ipairs(E.sent or {}) do if m[1] == "AllegroPos" and tostring(m[2]):find("^P:389:") then sentPos = true end end
			check(sentPos, "localizador: manda tu sitio a tu grupo")
			_G.IsInGroup = saved.inGroup
			E.player.speed = 0
			M.advance(0.7, 0.05)
			-- sin nada que enseñe tu sitio, para y te devuelve lo tuyo
			_G.AllegroDGRouteMap:Hide()
			DG.db.profile.showArrow = false
			local mp = DG.db.profile.minimapPath
			DG.db.profile.minimapPath = false
			DG.Arrow:Refresh()
			M.advance(9, 0.1) -- el compañero ya no manda su sitio
			check(not L:Running() and track.kind == 0 and track.quest == 888,
				"localizador: sin nada que enseñe tu sitio para y te devuelve lo que seguías (" .. tostring(track.quest) .. ")")
			DG.db.profile.showArrow, DG.db.profile.minimapPath = true, mp
			DG.Arrow:Refresh()
			M.advance(0.6, 0.05)
			check(L:Running(), "localizador: con la flecha a la vista vuelve a medir")
			-- al salir, lo tuyo vuelve
			E.instance = nil
			M.fire("PLAYER_ENTERING_WORLD")
			check(track.kind == 0 and track.quest == 888 and L:Get() == nil and alpha[2] == 1,
				"localizador: al salir te devuelve lo que seguías y el marcador del juego")
			-- el juego contesta con retraso (la distancia del maestro nuevo llega al fotograma siguiente): uno a uno
			L:Reset()
			local shown
			local tick = M.ticker(0.05, function() shown = track.kind == 6 and track.pinID or nil end)
			_G.C_Navigation.GetDistance = function() if not (shown and truth) then return 0 end return Real(DG.TaxiNodes[shown]) end
			E.instance = { "Sima Ígnea", "party", 1, "Normal", 5, 0, false, 389 }
			M.fire("PLAYER_ENTERING_WORLD")
			truth = At(0.4, 0.45)
			M.advance(6, 0.05)
			n, w = L:Get()
			err = n and math.sqrt((n - truth[1]) ^ 2 + (w - truth[2]) ^ 2) or 999
			check(L:Mode() == "step" and err < 0.5, ("localizador: si el juego contesta con retraso mide uno a uno (%.2f m)"):format(err))
			tick:Cancel()
			-- distancias que no casan (otra forma de medir): ningún sitio falso, y se para en esa mazmorra
			L:Reset()
			_G.C_Navigation.GetDistance = function()
				if track.kind ~= 6 or not truth then return 0 end
				local node = DG.TaxiNodes[track.pinID]
				return 1.3 * math.sqrt((node[3] - truth[1]) ^ 2 + (node[4] - truth[2]) ^ 2) + 50
			end
			M.advance(10, 0.05)
			check(L:Get() == nil and (L:Describe() or ""):find("no casan", 1, true),
				"localizador: con distancias que no casan no enseña ningún sitio (" .. tostring(L:Describe()) .. ")")
			-- el juego no da distancias: se apaga solo y te devuelve lo tuyo
			L:Reset()
			track = { kind = 0, quest = 4242 }
			_G.C_Navigation.GetDistance = function() return 0 end
			M.advance(45, 0.1)
			check(L:Blocked() ~= nil and not L:Running() and track.kind == 0 and track.quest == 4242,
				"localizador: si el juego no da distancias se apaga solo y te devuelve lo que seguías")
			local okPos = pcall(SlashCmdList.ALLEGRODG, "pos")
			check(okPos, "/dg pos: enseña el estado del localizador")
			-- todo como estaba
			L:Reset()
			E.instance = nil
			M.fire("PLAYER_ENTERING_WORLD")
			_G.C_SuperTrack, _G.C_Navigation, _G.SuperTrackedFrame, _G.Enum = saved.ST, saved.Nav, saved.SF, saved.Enum
			_G.GetSubZoneText, _G.IsInGroup, _G.GetCVar = saved.sub, saved.inGroup, saved.cvar
			if _G.C_QuestLog then _G.C_QuestLog.GetLogIndexForQuestID = saved.qlog end
			_G.C_Map.GetPlayerMapPosition = saved.pmp
			E.player.world, E.player.facing, E.player.speed = saved.world, saved.facing, saved.speed
			DG.db.profile.showArrow, DG.db.profile.autoMap = saved.arrow, saved.autoMap
			if _G.AllegroDGRouteMap then _G.AllegroDGRouteMap:Hide() end
			DG:ClearDungeon()
		end
		-- 1.1.1: los desvíos a jefes fuera de la línea principal (Zul'Farrak) se pintan con el color de sus jefes
		local zf = DG:GetDungeonByMapID(209)
		if zf and DG.Maps then
			DG:ClearDungeon()
			DG:SelectDungeon(zf)
			local r = DG.state.route
			local SS = DG.RouteMap.SideState
			local before = SS(r, "Hydromancer Velratha, Gahz'rilla", nil)
			for _, st in ipairs(r.steps) do
				if st.bossName == "Hydromancer Velratha" or st.bossName == "Gahz'rilla" then st.completed = true end
			end
			local after = SS(r, "Hydromancer Velratha, Gahz'rilla", nil)
			local now = SS(r, "Hydromancer Velratha, Gahz'rilla", DG.Norm("Gahz'rilla"))
			check(before == "todo" and after == "done" and now == "now",
				"mapa de ruta: desvíos con el color de sus jefes (" .. tostring(before) .. "/" .. tostring(after) .. "/" .. tostring(now) .. ")")
			DG.Route:ResetRun(r, true)
			DG:ClearDungeon()
		end
		-- 1.1.1: el mapa de ruta se abre solo al entrar, en su ventana suelta, también con la ventana única
		-- y sin mini guía ni guía grande; al salir se cierra
		if dgShell then
			TS.Shell:SetEnabled(true)
			if TS.Shell.frame then TS.Shell.frame:Hide() end
			DG.db.profile.autoMap, DG.db.profile.miniGuide, DG.db.profile.autoOpen = true, false, false
			local rm0 = _G.AllegroDGRouteMap
			if rm0 and rm0:IsShown() then rm0:Hide() end
			E.instance = { "Prisión de Alcaz", "party", 1, "Normal", 5, 0, false, 2994 }
			M.fire("PLAYER_ENTERING_WORLD")
			local rm = _G.AllegroDGRouteMap
			check(rm and rm:IsShown() and DG.RouteMap.content:GetParent() == rm and not (TS.Shell.frame and TS.Shell.frame:IsShown()),
				"Dungeon Guide: con la ventana única, al entrar el mapa de ruta sale en su propia ventana")
			E.instance = nil
			M.fire("PLAYER_ENTERING_WORLD")
			check(rm and not rm:IsShown(), "Dungeon Guide: al salir se cierra el mapa de ruta que se abrió solo")
			DG.db.profile.miniGuide, DG.db.profile.autoOpen = true, true
			TS.Shell:SetEnabled(false)
		end
	end
	DG:ClearDungeon()
	if dgShell then TS.Shell:SetEnabled(true) end
end

-- 4.5: registro de errores de la suite (sin ventana de error del juego)
if TS.ReportError then
	local popups = 0
	local oldHandler = _G.geterrorhandler
	_G.geterrorhandler = function() return function() popups = popups + 1 end end
	TS.ClearErrors()
	TS.__simExpectErrors = true
	local lines0 = #(M.chat or {})
	TS.ReportError("QR", "Interface/AddOns/Allegro/QuestRadar/X.lua:10: fallo de prueba table: 0x1234", "PRUEBA")
	TS.ReportError("QR", "Interface/AddOns/Allegro/QuestRadar/X.lua:10: fallo de prueba table: 0x9999", "PRUEBA")
	local list = TS.GetErrors()
	check(#list == 1 and list[1].n == 2 and list[1].owner == "QR", "registro de errores: un apunte por error distinto, con las veces")
	-- un OnUpdate que falla siempre se detiene solo
	local calls = 0
	local guarded = TS.GuardScript("DG", "prueba", function() calls = calls + 1 error("siempre") end, 3)
	for _ = 1, 10 do guarded() end
	check(calls == 3, "registro de errores: un script que falla seguido se detiene (" .. calls .. ")")
	-- un fallo en un manejador de eventos de Quest Radar no abre la ventana del juego
	TS.Events:Register("ALLEGRO_SIM_EVENT", function() error("manejador roto") end, "QR")
	M.fire("ALLEGRO_SIM_EVENT")
	TS.__simExpectErrors = nil
	check(popups == 0 and #TS.GetErrors() >= 3, "registro de errores: sin ventana de error del juego (" .. popups .. ")")
	SlashCmdList.ALLEGRO("errores")
	local said = table.concat(M.chat or {}, "\n", lines0 + 1)
	check(said:find("errores distintos", 1, true) ~= nil and said:find("fallo de prueba", 1, true) ~= nil, "registro de errores: /allegro errores los enseña")
	SlashCmdList.ALLEGRO("errores borrar")
	check(#TS.GetErrors() == 0, "registro de errores: /allegro errores borrar los vacía")
	_G.geterrorhandler = oldHandler
end
-- 4.6: /allegro rendimiento mide lo que gasta cada módulo y da un informe
if TS.StartProfiling then
	local lines0 = #M.chat
	SlashCmdList.ALLEGRO("rendimiento 5")
	check(TS.profiling ~= nil, "rendimiento: empieza la medición")
	for _ = 1, 3 do M.fire("BAG_UPDATE_DELAYED") M.fire("PLAYER_TARGET_CHANGED") M.fire("UNIT_INVENTORY_CHANGED", "player") end
	M.advance(6, 0.25)
	local said = table.concat(M.chat, "\n", lines0 + 1)
	if os.getenv("SIM_PERF") then io.stderr:write(said, "\n") end
	check(TS.profiling == nil and said:find("rendimiento en", 1, true) ~= nil and said:find("lo que más gasta", 1, true) ~= nil
		and said:find("errores apuntados", 1, true) ~= nil, "rendimiento: informe por módulo al acabar")
	-- la medición no cambia lo que devuelven los manejadores
	TS.profiling = { owners = {}, items = {} }
	local ok, a, b = TS.ProfiledCall("CORE", "prueba", function(x) return x, x * 2 end, 21)
	local okE, errE = TS.ProfiledCall("CORE", "prueba", function() error("x") end)
	local nested
	TS.ProfiledCall("CORE", "fuera", function() nested = select(2, TS.ProfiledCall("GA", "dentro", function() return 7 end)) end)
	check(ok and a == 21 and b == 42 and not okE and tostring(errE):find("x") and nested == 7
		and TS.profiling.items["CORE · fuera"] and not TS.profiling.items["GA · dentro"],
		"rendimiento: la medición devuelve lo mismo que pcall y no cuenta dos veces lo anidado")
	TS.profiling = nil
end
if TS.QR and TS.QR.ResetSettings and TS:IsActive("QR") then
	local ok, err = pcall(TS.QR.ResetSettings, TS.QR)
	check(ok, "Quest Radar: restablecer ajustes no falla (" .. tostring(err) .. ")")
end

-- 3.6: experiencia por hora, durabilidad y vendedor automático
if scenario ~= "conflict" and TS:IsActive("TEMPO") and TS.Tempo.Progress then
	local P, cfg = TS.Tempo.Progress, TS.Tempo.db.vendor
	local curXP = 1000
	_G.UnitXP = function() return curXP end
	_G.UnitXPMax = function() return 5000 end
	P:ResetXP()
	curXP = 1600
	M.fire("PLAYER_XP_UPDATE", "player")
	M.advance(120)
	local x = P:XP()
	check(x and x.gained == 600 and x.toLevel == 3400 and x.perHour and x.perHour > 0 and x.seconds > 0,
		"Tempo: XP por hora y tiempo hasta el nivel (" .. tostring(x and x.perHour) .. ")")
	_G.UnitXPMax = function() return 6000 end
	curXP = 200
	M.fire("PLAYER_XP_UPDATE", "player")
	check(P:XP().gained == 600 + 3400 + 200, "Tempo: la XP cuenta bien al subir de nivel")
	-- durabilidad: 50/60 no avisa; 10/60 sí
	P:ScanDurability()
	check(P.durability and P.durability > 80 and P:DurabilityWarning() == nil, "Tempo: durabilidad alta sin aviso")
	_G.GetInventoryItemDurability = function() return 10, 60 end
	P:ScanDurability()
	check(P:DurabilityWarning() ~= nil, "Tempo: aviso de durabilidad baja")
	-- vendedor: vende solo lo gris y repara si hay oro
	local sold, repaired = {}, 0
	local use = function(bag, slot) sold[#sold + 1] = E.bags[bag].items[slot][1] E.bags[bag].items[slot] = nil end
	E.bags[0].items[9] = { 2004, 2 }
	_G.CanMerchantRepair = function() return true end
	_G.GetRepairAllCost = function() return 500, true end
	_G.RepairAllItems = function() repaired = repaired + 1 end
	cfg.sellJunk, cfg.repair = true, true
	TS.Tempo.Progress._use = use
	M.fire("MERCHANT_SHOW")
	M.advance(2)
	M.fire("MERCHANT_CLOSED")
	local onlyGray = #sold > 0
	for _, id in ipairs(sold) do if id ~= 2004 then onlyGray = false end end
	check(onlyGray, "Tempo: el vendedor vende solo la basura gris (" .. #sold .. ")")
	check(repaired == 1, "Tempo: repara en el vendedor")
	cfg.repair = false
	_G.GetInventoryItemDurability = function() return 50, 60 end
	P:ScanDurability()
end

-- 1.2.0: planificador de viaje, reabastecer y entrenar, botón de enemigo, raros y Polestar
if scenario ~= "conflict" and TS:IsActive("TEMPO") and TS.Tempo.Travel then
	local Tp = TS.Tempo
	local Tr, Su, Hu = Tp.Travel, Tp.Supplies, Tp.Hunt
	local saved = {}
	local function swap(k, v) saved[#saved + 1] = { k, rawget(_G, k), _G[k] } _G[k] = v end
	-- viaje: dos puntos de vuelo conocidos en el mismo continente
	Tp.char.flights = { ["Villa A"] = { c = 1, x = 0, y = 0 }, ["Ciudad B"] = { c = 1, x = 6000, y = 0 } }
	Tp.char.flightSpeed = nil
	local plan = Tr:Best({ c = 1, x = 100, y = 0 }, { c = 1, x = 6100, y = 0 }, 7, false)
	check(plan and plan.kind == "FLY" and plan.from == "Villa A" and plan.to == "Ciudad B" and plan.save > 60,
		"Viaje: propone volar cuando ahorra tiempo (" .. tostring(plan and plan.kind) .. ")")
	check(Tr:Best({ c = 1, x = 100, y = 0 }, { c = 1, x = 300, y = 0 }, 7, false) == nil, "Viaje: cerca no propone nada")
	Tp.char.hearth = { c = 1, x = 6050, y = 0 }
	swap("GetBindLocation", function() return nil end)
	local h = Tr:Best({ c = 1, x = -3000, y = 0 }, { c = 1, x = 6100, y = 0 }, 7, true)
	check(h and h.kind == "HEARTH", "Viaje: propone la piedra de hogar (" .. tostring(h and h.kind) .. ")")
	local other = Tr:Best({ c = 0, x = 0, y = 0 }, { c = 1, x = 6100, y = 0 }, 7, true)
	check(other and other.otherContinent and other.kind == "HEARTH", "Viaje: otro continente solo con la piedra")
	check(type(Tr.Text(plan)) == "string" and Tr.Text(plan):find("Ciudad B", 1, true), "Viaje: texto del consejo")
	-- reabastecer: lleva comida (id 2003, en la mochila) y el vendedor la vende; no compra el agua que no lleva
	local bought = {}
	swap("GetMerchantNumItems", function() return 2 end)
	swap("GetMerchantItemLink", function(i) return i == 1 and "|Hitem:2003::|h[Pan]|h" or "|Hitem:159::|h[Agua]|h" end)
	swap("GetMerchantItemInfo", function(i) return i == 1 and "Pan" or "Agua", nil, 25, 1, -1 end)
	swap("GetMerchantItemMaxStack", function() return 20 end)
	swap("GetItemCount", function(id) return id == 2003 and 5 or 0 end)
	swap("GetMoney", function() return 100000 end)
	local oldInstant = TS.API.GetItemInfoInstant
	TS.API.GetItemInfoInstant = function(id) if id == 2003 or id == 159 then return id, "Consumible", "Comida", "", 0, 0, 5 end return oldInstant(id) end
	Su._buy = function(i, q) bought[#bought + 1] = { i, q } end
	Tp.db.supplies.food = 20
	local units, cost = Su:Restock()
	check(units == 15 and cost == 15 * 25 and #bought == 1 and bought[1][1] == 1 and bought[1][2] == 15,
		"Reabastecer: compra solo la comida que llevas hasta 20 (" .. tostring(units) .. ")")
	TS.API.GetItemInfoInstant = oldInstant
	-- instructor: aprende los disponibles que puede pagar, de atrás hacia delante
	local learned = {}
	swap("IsTradeskillTrainer", function() return false end)
	swap("GetNumTrainerServices", function() return 3 end)
	swap("GetTrainerServiceInfo", function(i) return "Hechizo " .. i, "Rango 2", i == 2 and "unavailable" or "available" end)
	swap("GetTrainerServiceCost", function(i) return 1000 end)
	Su._train = function(i) learned[#learned + 1] = i end
	local n = Su:Train()
	M.advance(1, 0.25)
	check(n == 2 and learned[1] == 3 and learned[2] == 1, "Instructor: aprende los disponibles (" .. tostring(n) .. ")")
	_G.IsTradeskillTrainer = function() return true end
	check(Su:Train() == 0, "Instructor: no toca los de profesiones")
	-- raros: aviso una vez por nombre
	E.units.nameplate9 = { name = "Lobo Raro", guid = "Creature-0-1-2-3-9999-00001", level = 15, hostile = true }
	swap("UnitClassification", function(u) return u == "nameplate9" and "rare" or "normal" end)
	check(Hu:CheckRare("nameplate9") == true and Hu:CheckRare("nameplate9") == false, "Raros: avisa una vez")
	E.units.nameplate9 = nil
	-- botón de enemigo: con un enemigo de misión a mano se enseña con su nombre
	local oldRM = Tp.Interleave.RouteMobs
	Tp.Interleave.RouteMobs = function() return { name = "Jabalí", kind = "kill" } end
	Hu:Update()
	local b = _G.AllegroTargetButton
	check(b and b:IsShown() and b:GetAttribute("macrotext") == "/targetexact Jabalí", "Botón de enemigo: selecciona al enemigo de misión")
	Tp.Interleave.RouteMobs = function() return nil end
	Hu:Update()
	check(b and not b:IsShown(), "Botón de enemigo: se oculta sin enemigos")
	Tp.Interleave.RouteMobs = oldRM
	-- Polestar: su destino sirve sin flecha de Quest Radar
	rawset(_G, "Polestar", { Nav = { API = { Target = function() return { map = 1429, x = 0.4, y = 0.6, title = "Paso 3" } end } } })
	local pt = Tp.Bridge.PolestarTarget()
	check(pt and pt.uiMapID == 1429 and pt.title == "Paso 3" and pt.source == "polestar", "Polestar: lee su destino")
	Tp.db.polestar.use = false
	check(Tp.Bridge.PolestarTarget() == nil, "Polestar: se puede apagar")
	Tp.db.polestar.use = true
	rawset(_G, "Polestar", nil)
	for i = #saved, 1, -1 do _G[saved[i][1]] = saved[i][3] end
	Su._buy, Su._train = nil, nil
end

-- 1.3: subida (experiencia, historial, próximos pasos, grises), zonas y comodidades
if scenario ~= "conflict" and TS:IsActive("TEMPO") and TS.Tempo.Leveling then
	local Tp = TS.Tempo
	local Lv, Zn, Cf = Tp.Leveling, Tp.Zones, Tp.Comfort
	local saved = {}
	local function swap(k, v) saved[#saved + 1] = { k, rawget(_G, k), _G[k] } _G[k] = v end
	local function chatHas(s) for i = #M.chat, math.max(1, #M.chat - 30), -1 do if tostring(M.chat[i]):find(s, 1, true) then return true end end return false end
	-- fórmula clásica
	check(Lv.MobXP(20, 20) == 145 and Lv.MobXP(20, 10) == 0 and Lv.MobXP(20, 22) == 160 and Lv.MobXP(20, 20, true) == 290,
		"Subida: fórmula de experiencia por enemigo (" .. tostring(Lv.MobXP(20, 22)) .. ")")
	check(Lv.CountTo(1000, 100, 0) == 10 and Lv.CountTo(1000, 100, 500) == 5 and Lv.CountTo(0, 100) == 0, "Subida: cuántos faltan con descanso")
	-- experiencia aprendida del chat y de las misiones
	swap("COMBATLOG_XPGAIN_FIRSTPERSON", "%s dies, you gain %d experience.")
	Lv._XPPattern()
	local e = Lv:Entry()
	local k0, q0 = e.kills, e.quests
	M.fire("CHAT_MSG_COMBAT_XP_GAIN", "Lobo gris dies, you gain 150 experience. (+75 exp Rested bonus)")
	M.fire("QUEST_TURNED_IN", 101, 800, 0)
	check(e.kills == k0 + 1 and e.kxp >= 150 and e.quests == q0 + 1 and Tp.char.mobXP["Lobo gris"] and Tp.char.mobXP["Lobo gris"].xp == 150,
		"Subida: aprende la experiencia de enemigos y misiones")
	check(Lv.ParseKill("Algo raro") == nil, "Subida: ignora mensajes que no son de muerte")
	local r = Lv:Remaining()
	check(r and r.toLevel > 0 and (r.kills or not Lv.HasFormula()) and r.quests == math.ceil(r.toLevel / (e.qxp / e.quests)), "Subida: cuánto falta (" .. tostring(r and r.kills) .. ", " .. tostring(r and r.quests) .. ")")
	-- tooltip del enemigo
	E.units.target = { name = "Lobo gris", guid = "Creature-0-1-2-3-299-00001", level = 20, hostile = true }
	GameTooltip:SetOwner(UIParent)
	GameTooltip:SetUnit("target")
	local found = false
	for _, l in ipairs(GameTooltip.__lines) do if r and l:find("ff" .. math.ceil(r.toLevel / 150) .. "|r", 1, true) and (l:find("como este", 1, true) or l:find("like this", 1, true)) then found = true end end
	check(found, "Subida: experiencia y cuántos faltan en el tooltip del enemigo")
	E.units.target = { name = "Conejo", guid = "Creature-0-1-2-3-721-00001", level = 5, hostile = true }
	GameTooltip:SetOwner(UIParent)
	GameTooltip:SetUnit("target")
	local grey = false
	for _, l in ipairs(GameTooltip.__lines) do if l:find("gris", 1, true) or l:find("grey", 1, true) then grey = true end end
	check(grey == Lv.HasFormula(), "Subida: enemigo gris en el tooltip")
	E.units.target = nil
	-- misiones grises (nivel 21: las de nivel 10 y 12 ya son grises)
	local oldLevel = E.player.level
	E.player.level = 21
	check(#Lv:GreyQuests() == 2, "Grises: encuentra las misiones grises (" .. #Lv:GreyQuests() .. ")")
	check(Lv:AbandonGrey() == 2, "Grises: las abandona")
	-- 1.6: misiones listas para entregar
	do
		local wasQuests, wasXP, wasMax = E.quests, _G.UnitXP, _G.UnitXPMax
		E.player.level = 14
		E.quests = { { header = "Bosque de Elwynn" },
			{ id = 201, title = "Lista A", level = 12, xp = 900, objectives = { { text = "a: 1/1", type = "item", have = 1, need = 1 } } },
			{ id = 202, title = "A medias", level = 12, xp = 5000, objectives = { { text = "b: 0/1", type = "item", have = 0, need = 1 } } },
			{ id = 203, title = "Lista B", level = 12, xp = 700, objectives = { { text = "c: 1/1", type = "item", have = 1, need = 1 } } } }
		swap("UnitXP", function() return 1000 end)
		swap("UnitXPMax", function() return 3000 end)
		local combat = false
		swap("InCombatLockdown", function() return combat end)
		combat = true
		local t = Lv:TurnIns()
		check(t and t.count == 2 and t.known == 0, "Entregas: en combate no toca el diario")
		combat = false
		local C = _G.C_QuestLog
		local modern = C.GetInfo and C.SetSelectedQuest
		if modern then C.SetSelectedQuest(202) else _G.SelectQuestLogEntry(3) end
		t = Lv:TurnIns()
		check(t and t.count == 2 and t.known == 2 and t.xp == 1600 and not t.enough, "Entregas: suma solo las listas (" .. tostring(t and t.xp) .. ")")
		if modern then check(C.GetSelectedQuest() == 202, "Entregas: deja la selección del diario como estaba")
		else check(_G.GetQuestLogSelection() == 3, "Entregas: deja la selección del diario como estaba") end
		check(not Lv:CheckTurnIns(), "Entregas: no avisa si no llegan para subir")
		swap("UnitXP", function() return 1500 end)
		M.chat = {}
		check(Lv:CheckTurnIns() == true and chatHas("15") and not Lv:CheckTurnIns(), "Entregas: avisa una vez cuando llegan para subir")
		E.quests[2].xp = 0
		E.player.level = 13 -- otro nivel: se vuelve a leer
		t = Lv:TurnIns()
		check(t and t.count == 2 and t.known == 1 and t.xp == 700, "Entregas: cuenta las que el juego aún no dice")
		Tp.db.leveling.turnIn = false
		check(Lv:TurnIns() == nil, "Entregas: se puede apagar")
		Tp.db.leveling.turnIn = true
		E.quests, E.player.level = wasQuests, 21
		_G.UnitXP, _G.UnitXPMax = wasXP, wasMax
	end
	-- 1.7: rangos viejos en las barras, con el libro de hechizos moderno y con el clásico
	do
		local Rk, FL = Tp.Ranks, TS.API.FLAVOR
		local ranked = FL == "VANILLA" or FL == "TBC" or FL == "WRATH" or FL == "FOREVER"
		local SP = { [11] = { "Bola", "Rango 1" }, [12] = { "Bola", "Rango 2" }, [13] = { "Bola", "Rango 3" },
			[21] = { "Cura", "Rango 1" }, [22] = { "Cura", "Rango 4" }, [31] = { "Correr", "" }, [41] = { "Lanza", "Rango 1" }, [42] = { "Lanza", "Rango 2" } }
		local book = { 11, 12, 21, 22, 31, 41 } -- 42: aún sin aprender
		local bars = { [1] = { "spell", 11 }, [2] = { "spell", 21 }, [3] = { "spell", 22 }, [4] = { "spell", 31 },
			[5] = { "macro", 11 }, [6] = { "item", 2003 }, [70] = { "spell", 41 } }
		swap("GetActionInfo", function(s) if bars[s] then return bars[s][1], bars[s][2] end end)
		local subtext = function(id) return SP[id] and SP[id][2] end
		local CS = { GetSpellName = function(id) return SP[id] and SP[id][1] end, GetSpellSubtext = subtext }
		swap("C_Spell", setmetatable(CS, { __index = _G.C_Spell }))
		local n = #book + 1
		for _, modern in ipairs({ true, false }) do
			if modern then
				swap("C_SpellBook", { GetNumSpellBookSkillLines = function() return 1 end,
					GetSpellBookSkillLineInfo = function() return { itemIndexOffset = 0, numSpellBookItems = n } end,
					GetSpellBookItemInfo = function(i) return { itemType = book[i] and 1 or 2, spellID = book[i] or 42 } end })
			else
				swap("C_SpellBook", nil)
				swap("GetNumSpellTabs", function() return 1 end)
				swap("GetSpellTabInfo", function() return "Fuego", 1, 0, n end)
				swap("GetSpellBookItemInfo", function(i) return book[i] and "SPELL" or "FUTURESPELL", book[i] or 42 end)
			end
			local old = Rk:Old()
			if ranked then
				check(#old == 1 and old[1].name == "Bola" and old[1].rank == 1 and old[1].best == 2,
					"Rangos: solo el hechizo con un rango viejo (" .. #old .. (modern and ", libro moderno)" or ", libro clásico)"))
			else
				check(#old == 0 and not Rk.Available(), "Rangos: nada en las versiones sin rangos")
			end
		end
		if ranked then
			Rk:OnLogin()
			M.advance(1, 0.5)
			M.chat = {}
			book[#book + 1] = 13
			n = n + 1
			M.fire("LEARNED_SPELL_IN_TAB", 13)
			M.advance(9, 0.5)
			check(chatHas("Bola") and not chatHas("Cura"), "Rangos: avisa al aprender un rango nuevo")
			M.chat = {}
			M.fire("LEARNED_SPELL_IN_TAB", 13)
			M.advance(9, 0.5)
			check(not chatHas("Bola"), "Rangos: avisa una sola vez por rango")
			Tp.char.ranks = nil
			Tp.db.leveling.ranks = false
			check(not Rk:Check(), "Rangos: se puede apagar")
			Tp.db.leveling.ranks = true
			bars[1][2] = 13
			check(#Rk:Old() == 0, "Rangos: nada que decir con el rango más alto puesto")
		end
	end
	-- 1.8: reutilizaciones largas de profesión, con la API moderna y con la clásica
	do
		local Cr, FL = Tp.Crafts, TS.API.FLAVOR
		if FL == "VANILLA" or FL == "TBC" or FL == "WRATH" or FL == "FOREVER" then
			local NAMES = { [901] = "Transmutar arcanita", [902] = "Transmutar agua", [903] = "Tela lunar", [904] = "Hogar" }
			local cd, clock, me = {}, 1800000000, "Player-1-A"
			swap("GetServerTime", function() return clock end)
			swap("UnitGUID", function(u) if u == "player" then return me end end)
			local saveDB = Tp.db.crafts
			for _, modern in ipairs({ true, false }) do
				local tag = modern and " (API moderna)" or " (API clásica)"
				Tp.db.crafts, cd, me = {}, {}, "Player-1-A"
				local read = function(id) local c = cd[id] if c then return c[1], c[2], 1 end return 0, 0, 1 end
				swap("C_Spell", setmetatable({ GetSpellName = function(id) return NAMES[id] end,
					GetSpellCooldown = modern and function(id) local s, d = read(id) return { startTime = s, duration = d, isEnabled = true } end or false },
					{ __index = _G.C_Spell }))
				swap("GetSpellCooldown", read)
				local function use(id, dur, shared)
					for _, x in ipairs(shared or { id }) do cd[x] = { TS.API.Now(), dur } end
					return Cr:Save(id)
				end
				check(not use(904, 3600) and #Cr:List() == 0, "Profesiones: las cortas no cuentan" .. tag)
				use(901, 72000, { 901, 902 })
				M.advance(5, 1)
				use(903, 256000)
				check(#Cr:List() == 2 and Cr:List()[1].name == NAMES[901] and not Cr:Check(), "Profesiones: apunta las largas" .. tag)
				clock = clock + 72100
				M.chat = {}
				check(Cr:Check() and chatHas(NAMES[901]) and not chatHas(NAMES[903]) and not Cr:Check(), "Profesiones: avisa una vez" .. tag)
				use(902, 72000, { 901, 902 })
				check(#Cr:List() == 2 and Cr:List()[1].name == NAMES[902], "Profesiones: las compartidas salen una sola vez" .. tag)
				clock, me = clock + 72100, "Player-1-B"
				M.chat = {}
				check(Cr:Check() and chatHas(NAMES[902] .. "|r (") and not Cr:Check(), "Profesiones: avisa de otro personaje" .. tag)
				me = "Player-1-A"
				check(Cr:Check() and not Cr:Check(), "Profesiones: y otra vez al entrar con él" .. tag)
				local line, ready = Cr:Line()
				check(ready and line:find(NAMES[902], 1, true), "Profesiones: línea en la página Subida" .. tag)
				Tp.db.leveling.crafts = false
				check(not Cr:Line() and not Cr:Check(), "Profesiones: se puede apagar" .. tag)
				Tp.db.leveling.crafts = true
				clock = clock + 30 * 86400
				check(#Cr:List() == 0 and next(Tp.db.crafts) == nil, "Profesiones: olvida las abandonadas" .. tag)
			end
			-- por el evento del juego, sin llamar a nada a mano
			cd[903] = { TS.API.Now(), 90000 }
			Cr:OnLogin()
			M.fire("UNIT_SPELLCAST_SUCCEEDED", "party1", "x", 903)
			M.advance(2, 0.5)
			check(#Cr:List() == 0, "Profesiones: lo que fabrican otros no cuenta")
			M.fire("UNIT_SPELLCAST_SUCCEEDED", "player", "x", 903)
			M.advance(2, 0.5)
			check(#Cr:List() == 1, "Profesiones: se apunta sola al fabricar")
			M.chat = {}
			Cr:Print()
			check(chatHas(NAMES[903]), "Profesiones: orden de chat")
			Tp.db.crafts = saveDB
		else
			check(not Cr.Available() and not Cr:Line(), "Profesiones: nada en las versiones sin reutilizaciones largas")
		end
	end
	-- subida de nivel: resumen, historial y próximos pasos
	M.chat = {}
	M.fire("PLAYER_LEVEL_UP", 21)
	M.advance(2, 0.5)
	check(Tp.char.levels[20] and Tp.char.levels[20].done and Tp.char.levels[21], "Subida: historial al subir de nivel")
	check(chatHas("21"), "Subida: resumen al subir de nivel")
	local hist = Lv:History()
	check(#hist >= 2 and hist[1].level == 21 and hist[1].current, "Subida: historial ordenado")
	local mounts = Lv.MOUNTS[TS.API.FLAVOR]
	if mounts then
		for lvl in pairs(mounts) do
			local steps = Lv:NextSteps(lvl)
			check(#steps >= 1, "Subida: próximo paso de montura al nivel " .. lvl)
			break
		end
	end
	-- zonas
	local zs = Zn:Suggest(15, 5)
	if Zn.Available() then
		check(#zs > 0 and zs[1].min <= 15 and zs[1].max > 15, "Zonas: sugiere zonas para el nivel 15")
		local ally = true
		for _, z in ipairs(Zn:Suggest(5, 10)) do if z.faction == "H" then ally = false end end
		check(ally, "Zonas: no sugiere zonas de inicio de la otra facción")
		local cur = Zn:Current()
		check(cur and (cur.en == "Elwynn Forest") and Zn:CurrentTooLow(21) and not Zn:CurrentTooLow(8), "Zonas: la zona actual se te queda pequeña")
	else
		check(#zs == 0, "Zonas: nada en versiones con zonas que se ajustan")
	end
	E.player.level = oldLevel
	-- comodidades: charla con una sola opción de vendedor
	local picked
	local G0 = _G.C_GossipInfo
	local opts = { { gossipOptionID = 77, icon = 132060, name = "Quiero comprar algo" } }
	local avail = {}
	swap("C_GossipInfo", { GetOptions = function() return opts end, GetActiveQuests = function() return {} end,
		GetAvailableQuests = function() return avail end, SelectOption = function(id) picked = id end,
		SelectActiveQuest = G0.SelectActiveQuest, SelectAvailableQuest = G0.SelectAvailableQuest })
	check(Cf:OnGossip() == true and picked == 77, "Comodidad: salta la charla del vendedor")
	picked = nil
	avail = { { questID = 5 } }
	check(Cf:OnGossip() == nil and picked == nil, "Comodidad: no salta si hay misiones")
	avail = {}
	opts = { { gossipOptionID = 1, icon = 132060 }, { gossipOptionID = 2, icon = 132053 } }
	check(Cf:OnGossip() == nil, "Comodidad: no salta con varias opciones")
	-- botín rápido
	local looted = {}
	E.cvars.autoLootDefault = "1"
	swap("GetNumLootItems", function() return 3 end)
	Cf._loot = function(i) looted[#looted + 1] = i end
	M.advance(1)
	check(Cf:FastLoot() == 3 and looted[1] == 3 and looted[3] == 1, "Comodidad: botín rápido con el despojo automático")
	E.cvars.autoLootDefault = "0"
	M.advance(1)
	check(Cf:FastLoot() == 0, "Comodidad: sin despojo automático no recoge")
	Cf._loot = nil
	-- desmontar al abrir el mapa de vuelos
	local dismounted = 0
	swap("IsMounted", function() return true end)
	swap("Dismount", function() dismounted = dismounted + 1 end)
	M.fire("TAXIMAP_OPENED")
	check(dismounted == 1, "Comodidad: desmonta en el maestro de vuelo")
	-- invitaciones (apagado por defecto) de un amigo
	local accepted = 0
	swap("AcceptGroup", function() accepted = accepted + 1 end)
	swap("C_FriendList", { GetNumFriends = function() return 1 end, GetFriendInfoByIndex = function() return { name = "Luis" } end })
	M.fire("PARTY_INVITE_REQUEST", "Luis")
	check(accepted == 0, "Comodidad: invitaciones apagadas por defecto")
	Tp.db.comfort.acceptInvites = true
	M.fire("PARTY_INVITE_REQUEST", "Luis-Reino")
	M.fire("PARTY_INVITE_REQUEST", "Desconocido")
	check(accepted == 1, "Comodidad: acepta invitaciones de amigos")
	Tp.db.comfort.acceptInvites = false
	-- página Subida
	if TS.Shell and TS.Shell:Enabled() then
		TS.Shell:Open("LEVELING")
		M.advance(0.5, 0.25)
		check(TS.LevelingPage.frame ~= nil and TS.Shell.current == "LEVELING", "Página Subida: se abre")
		TS.Shell:Open("COMFORT")
		M.advance(0.5, 0.25)
		check(TS.Shell.current == "OPTIONS", "Opciones: sección Subida y comodidad")
	end
	for i = #saved, 1, -1 do _G[saved[i][1]] = saved[i][3] end
end

-- 1.4.1: cambiador de capas (Tempo/Layers.lua); 1.4.2: el recorrido por invitación de grupo completo
if scenario ~= "conflict" and TS:IsActive("TEMPO") then
	local Tp = TS.Tempo
	local LY = Tp.Layers
	local saved = {}
	local function swap(k, v) saved[#saved + 1] = { k, rawget(_G, k), _G[k] } _G[k] = v end
	local function chatHas(s) for i = #M.chat, math.max(1, #M.chat - 30), -1 do if tostring(M.chat[i]):find(s, 1, true) then return true end end return false end
	local function sentLike(pat, chan)
		for i = #(E.sent or {}), 1, -1 do
			local m = E.sent[i]
			if m[1] == LY.PREFIX and tostring(m[2]):find(pat) and (not chan or m[3] == chan) then return m[2] end
		end
	end
	-- número de la búsqueda de la última pregunta (Q:1:<zona>:<capa>:<búsqueda>[:...])
	local function askNonce() return tostring((sentLike("^Q:1:") or ""):match("^Q:1:%d+:%w+:(%d+)")) end
	local function logHas(s) for _, e in ipairs(LY.log or {}) do if e.text:find(s, 1, true) then return true end end return false end
	check(LY ~= nil, "Capas: módulo cargado")
	-- 2.0.0: solo por invitación: fuera el modo del canal público «layer»
	check(LY and LY.IsPublicAsk == nil and LY.PrefillPublic == nil and LY.PUBLIC == nil, "Capas: sin modo del canal layer (solo invitación)")
	if LY and LY.Supported() then
		local FOREVER = TS.API.FLAVOR == "FOREVER"
		-- mundo simulado: canales, grupo y capa del líder
		local channels, nextId = {}, 5
		local st = { group = false, phase = 0, accepted = 0, invited = {}, left = 0, kicked = 0, loot = nil, opened = nil, party = {},
			taxi = false, guild = false }
		swap("GetChannelName", function(name) return channels[name] or 0 end)
		swap("JoinTemporaryChannel", function(name) channels[name] = nextId nextId = nextId + 1 end)
		swap("IsInGroup", function() return st.group end)
		swap("IsInGuild", function() return st.guild end)
		swap("UnitOnTaxi", function() return st.taxi end)
		swap("UnitIsGroupLeader", function(u) return (u == "party1" and st.leaderIsOther) or (u == "player" and not st.leaderIsOther) end)
		swap("UnitExists", function(u) return (u == "party1" and st.group) or (u == "target" and E.units.target ~= nil) end)
		swap("UnitIsPlayer", function(u) return u == "player" or (E.units[u] ~= nil and E.units[u].player == true) end)
		swap("UnitPhaseReason", function(u) if u == "party1" and st.phase ~= 0 then return st.phase end return nil end)
		swap("AcceptGroup", function() st.accepted = st.accepted + 1 end)
		swap("C_PartyInfo", { InviteUnit = function(n) st.invited[#st.invited + 1] = n end, LeaveParty = function() st.left = st.left + 1 st.group = false end,
			UninviteUnit = function() st.kicked = st.kicked + 1 end })
		swap("UnitInParty", function(n) return st.party[n] == true end)
		swap("SetLootMethod", function(m) st.loot = m end)
		swap("GetLootMethod", function() return st.loot or "group" end)
		swap("ChatFrame_OpenChat", function(text) st.opened = text end)
		swap("GetEvictionTimeRemaining", function() return 90 end)
		Tp.char.layerMoves, Tp.char.layerRefused = {}, {}
		LY.lastCombat, LY.conflict, LY.ask, LY.guest, LY.hostTimes = -100, nil, nil, nil, {}
		local zone = LY.Zone()
		check(zone ~= nil and LY.Bar() ~= nil, "Capas: zona y barra")
		-- canal oculto de Allegro
		LY.JoinOwn()
		M.advance(7, 1)
		check(LY.channel == "AllegroCapas" and LY.hidden.allegrocapas, "Capas: entra en su canal oculto")
		-- pedir: un anfitrión de Allegro se ofrece, invita, el juego mueve y se sale del grupo
		E.sent = {}
		check(LY.Ask() == true, "Capas: empieza a buscar")
		local q = sentLike("^Q:1:" .. zone .. ":", "CHANNEL")
		local nonce = askNonce()
		check(q ~= nil and nonce ~= "nil", "Capas: pregunta en el canal oculto (" .. tostring(q) .. ")")
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "O:" .. nonce .. ":" .. zone, "WHISPER", "Bram-Reino")
		check(logHas("Bram"), "Capas: el panel dice quién te ha oído")
		M.advance(1.3, 0.25)
		check(LY.ask and LY.ask.phase == "waiting" and sentLike("^Y:" .. nonce .. "$", "WHISPER"), "Capas: elige al que se ofrece")
		M.fire("PARTY_INVITE_REQUEST", "Desconocido")
		check(st.accepted == 0, "Capas: no acepta invitaciones de desconocidos")
		M.fire("PARTY_INVITE_REQUEST", "Bram-Reino")
		check(st.accepted == 1 and LY.ask.phase == "joining", "Capas: acepta la invitación del anfitrión")
		st.group, st.leaderIsOther, st.phase = true, true, 1
		M.advance(2, 0.25)
		check(LY.ask and LY.ask.phase == "joined" and LY.ask.apartSeen, "Capas: en el grupo, el anfitrión está en otra capa")
		if FOREVER then M.fire("SHARD_TRANSFER") else st.phase = 0 end
		M.advance(0.6, 0.25)
		check(LY.ask and LY.ask.phase == "moved" and chatHas("Bram"), "Capas: avisa del cambio")
		check(LY.ZoneMoves(zone) == 1, "Capas: cuenta el cambio en la zona")
		check(LY.favorUntil == nil, "Capas: con anfitrión encendido no hace falta devolver el favor")
		M.advance(3.5, 0.25)
		check(st.left == 1 and LY.ask == nil and LY.watch ~= nil, "Capas: sale del grupo después de cambiar")
		check(logHas(TS.L.LY_LOG_LEFT), "Capas: el panel cuenta toda la búsqueda")
		if FOREVER then
			-- cruzar a otra zona justo después no es una vuelta a tu capa
			M.fire("SHARD_TRANSFER")
			M.fire("ZONE_CHANGED_NEW_AREA")
			M.advance(3.5, 0.5)
			check(LY.back == nil and LY.watch ~= nil, "Capas: cruzar de zona no cuenta como vuelta")
			-- el juego te devuelve a tu capa: lo explica y ofrece quedarte en el grupo
			M.advance(10, 1)
			M.fire("SHARD_TRANSFER")
			M.advance(3.5, 0.5)
			check(LY.back ~= nil and LY.skip.bram and chatHas(TS.L.LY_ST_BACK_CHAT:sub(1, 30)), "Capas: avisa si el juego te devuelve a tu capa")
			LY.TogglePanel(true)
			check(LY.Panel():IsShown() and LY.Panel().stay:IsShown(), "Capas: el panel ofrece quedarte en el grupo")
			LY.Panel().stay:Click()
			check(Tp.db.layers.autoLeave == false and LY.back == nil, "Capas: «Quedarme en el grupo» deja de salir")
			Tp.db.layers.autoLeave = true
			LY.TogglePanel(false)
			LY.skip = {}
		end
		M.advance(LY.BACK_WINDOW + 1, 5)
		check(LY.watch == nil, "Capas: deja de vigilar al minuto")
		-- el anfitrión estaba en tu capa: se sale y busca otro
		st.group, st.phase, E.sent = false, 0, {}
		LY.lastCombat = -100
		check(LY.Ask() == true, "Capas: segunda búsqueda")
		nonce = askNonce()
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "O:" .. nonce .. ":" .. zone, "WHISPER", "Cora")
		M.advance(1.3, 0.25)
		M.fire("PARTY_INVITE_REQUEST", "Cora")
		st.group = true
		M.advance(4, 0.25)
		check(st.left == 2 and LY.skip.cora and LY.ask and LY.ask.phase == "asking", "Capas: anfitrión en tu capa, busca otro")
		-- 2.0.0: nadie de Allegro responde: no prepara nada para el canal layer ni acepta a desconocidos
		M.advance(9, 0.5)
		check(st.opened == nil and channels.layer == nil and not LY.hidden.layer, "Capas: no toca el canal layer (solo invitación)")
		M.fire("PARTY_INVITE_REQUEST", "Eli")
		check(st.accepted == 2, "Capas: sigue sin aceptar invitaciones de desconocidos")
		LY.Stop()
		st.group = false
		-- preferencias de idioma y región: se prefiere al anfitrión que las tiene iguales
		swap("C_AccountServices", { GetPreferredPlaySettings = function() return true, 3, 1 end })
		LY.lastCombat, E.sent, st.opened = -100, {}, nil
		check(LY.Ask() == true and LY.ask.pref == "3.1" and (sentLike("^Q:1:") or ""):find(":3%.1$"), "Capas: la búsqueda lleva tus preferencias")
		nonce = askNonce()
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "O:" .. nonce .. ":" .. zone, "WHISPER", "Olga")
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "O:" .. nonce .. ":" .. zone .. ":3.1", "WHISPER", "Bea")
		M.advance(0.6, 0.25)
		check(LY.ask and LY.ask.phase == "waiting" and LY.ask.hostKey == "bea", "Capas: prefiere al anfitrión con tus preferencias")
		check(logHas("Olga, Bea"), "Capas: lista a todos los que te han oído (" .. (function() local t = {} for _, e in ipairs(LY.log) do t[#t + 1] = e.text end return table.concat(t, " | ") end)() .. ")")
		LY.Stop()
		-- hermandad: al final, o sola con /capa hermandad
		st.guild, E.sent = true, {}
		LY.lastCombat = -100
		LY.Ask()
		check(sentLike("^Q:1:", "CHANNEL") and not sentLike("^Q:1:", "GUILD"), "Capas: primero pregunta a los de tu zona")
		M.advance(LY.GUILD_AFTER + 0.5, 0.25)
		check(sentLike("^Q:1:", "GUILD") and logHas(TS.L.LY_LOG_GUILD), "Capas: la hermandad, al final")
		LY.Stop()
		E.sent = {}
		SlashCmdList.ALLEGROCAPA("hermandad")
		check(LY.ask and LY.ask.mode == "guild" and sentLike("^Q:1:", "GUILD") and not sentLike("^Q:1:", "CHANNEL"), "Capas: /capa hermandad pregunta solo a tu hermandad")
		LY.Stop()
		st.guild = false
		SlashCmdList.ALLEGROCAPA("hermandad")
		check(LY.ask == nil and chatHas(TS.L.LY_NO_GUILD), "Capas: sin hermandad no pregunta")
		-- en vuelo: espera a aterrizar y entonces pide
		st.taxi, E.sent = true, {}
		check(LY.Ask() == true and LY.ask.phase == "flight" and not sentLike("^Q:1:"), "Capas: en vuelo espera a aterrizar")
		M.advance(5, 0.5)
		check(LY.ask and LY.ask.phase == "flight", "Capas: sigue esperando mientras vuela")
		st.taxi = false
		M.advance(2.6, 0.25)
		check(LY.ask and LY.ask.phase == "asking" and sentLike("^Q:1:"), "Capas: al aterrizar pide la invitación")
		LY.Stop()
		-- combate en el grupo del anfitrión: espera sin darlo por perdido; anfitrión apagado: lo eres 4 min
		Tp.db.layers.host = false
		LY.lastCombat, E.sent = -100, {}
		LY.Ask()
		nonce = askNonce()
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "O:" .. nonce .. ":" .. zone, "WHISPER", "Iria")
		M.advance(1.3, 0.25)
		M.fire("PARTY_INVITE_REQUEST", "Iria")
		st.group, st.leaderIsOther, st.phase = true, true, 1
		M.advance(1, 0.25)
		E.combat = true
		M.advance(LY.GIVE_UP + 3, 0.5)
		check(LY.ask and LY.ask.phase == "joined" and logHas(TS.L.LY_LOG_COMBAT), "Capas: en combate espera a que el juego te mueva")
		E.combat = false
		M.fire("PLAYER_REGEN_ENABLED")
		if FOREVER then M.fire("SHARD_TRANSFER") else st.phase = 0 end
		M.advance(0.6, 0.25)
		check(LY.ask and LY.ask.phase == "moved", "Capas: al terminar el combate llega el cambio")
		check(LY.favorUntil ~= nil and LY.Hosting() and chatHas(TS.L.LY_FAVOR), "Capas: tras tu cambio eres anfitrión 4 min")
		M.advance(3.5, 0.5)
		st.group, st.phase, st.leaderIsOther = false, 0, false
		M.advance(LY.FAVOR_FOR + 1, 5)
		check(LY.favorUntil == nil and not LY.Hosting(), "Capas: a los 4 min deja de ser anfitrión")
		Tp.db.layers.host = true
		Tp.char.layerMoves, Tp.char.layerRefused = {}, {}
		-- límite de la zona (solo Forever)
		if FOREVER then
			-- el juego no mueve (zona llena): a los 15 s sale del grupo y da la zona por llena un rato
			LY.lastCombat, E.sent = -100, {}
			check(LY.Ask() == true, "Capas: búsqueda con la zona llena")
			nonce = askNonce()
			M.fire("CHAT_MSG_ADDON", LY.PREFIX, "O:" .. nonce .. ":" .. zone, "WHISPER", "Iker")
			M.advance(1.3, 0.25)
			M.fire("PARTY_INVITE_REQUEST", "Iker")
			st.group, st.leaderIsOther, st.phase = true, true, 1
			local leftBefore = st.left
			M.advance(LY.GIVE_UP + 2, 0.5)
			check(st.left == leftBefore + 1 and LY.ask == nil and LY.Capped(zone) ~= nil and logHas(TS.L.LY_LOG_REFUSED), "Capas: el juego no mueve, sale y espera")
			st.group, st.phase = false, 0
			Tp.char.layerRefused = {}
			local now = time()
			for i = 1, LY.ZONE_CAP do Tp.char.layerMoves[i] = { z = zone, t = now - i * 60 } end
			LY.lastCombat = -100
			check(LY.Ask() == false and chatHas("~"), "Capas: zona llena, no pide (protege al anfitrión)")
			Tp.char.layerMoves = {}
			-- reinicio del mundo: cuenta atrás y no cuenta como cambio
			LY.status = nil
			M.fire("SHARD_TRANSFER_IMMINENT")
			check(LY.refreshAt and LY.BarText():find("1:", 1, true), "Capas: cuenta atrás del reinicio del mundo (" .. LY.BarText() .. ")")
			M.fire("SHARD_TRANSFER")
			check(LY.refreshAt == nil and LY.ZoneMoves(zone) == 0, "Capas: el reinicio no cuenta para el límite")
		end
		-- en grupo o en combate no se pide
		st.group = true
		check(select(1, LY.CanAsk()) == false, "Capas: no pide en grupo")
		st.group = false
		-- anfitrión: se ofrece, invita, pone botín libre y despide al que se queda
		st.leaderIsOther, E.sent = false, {}
		LY.ask, LY.guest, LY.hostTimes, LY.offersMade, LY.lastCombat = nil, nil, {}, {}, -100
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "Q:1:" .. (zone + 1) .. ":0:111111", "CHANNEL", "Dani-Reino")
		check(sentLike("^O:111111") == nil, "Capas: no se ofrece a otra zona")
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "Q:1:" .. zone .. ":0:222222", "CHANNEL", "Dani-Reino")
		check(sentLike("^O:222222:" .. zone .. ":3%.1$", "WHISPER"), "Capas: se ofrece como anfitrión con sus preferencias (también a la 1.4.1)")
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "Y:222222", "WHISPER", "Dani-Reino")
		check(st.invited[#st.invited] == "Dani-Reino" and LY.guest, "Capas: invita al que le elige")
		st.group, st.party.Dani = true, true
		M.advance(1, 0.5)
		check(st.loot == "freeforall", "Capas: botín libre mientras dura la visita")
		M.advance(LY.GUEST_STAY + 1, 1)
		check(st.kicked == 1 and LY.guest == nil, "Capas: despide al invitado que no se va")
		st.group, st.party.Dani = false, nil
		-- /capa despedir y el invitado muerto
		check(LY.Kick() == false and chatHas(TS.L.LY_NO_GUEST), "Capas: /capa despedir sin invitado")
		LY.hostTimes = {}
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "Q:1:" .. zone .. ":0:212121:0", "CHANNEL", "Lia")
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "Y:212121", "WHISPER", "Lia")
		st.group, st.party.Lia = true, true
		M.advance(1, 0.5)
		SlashCmdList.ALLEGROCAPA("despedir")
		check(st.kicked == 2 and LY.guest == nil, "Capas: /capa despedir echa a tu invitado")
		st.group, st.party.Lia = false, nil
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "Q:1:" .. zone .. ":0:232323:0", "CHANNEL", "Max")
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "Y:232323", "WHISPER", "Max")
		st.group, st.party.Max, E.units.party1 = true, true, { name = "Max", dead = true }
		M.advance(1.5, 0.5)
		check(st.kicked == 3 and LY.guest == nil, "Capas: despide al invitado muerto")
		st.group, st.party.Max, E.units.party1 = false, nil, nil
		LY.hostTimes = {}
		-- anfitrión en pausa (hasta cerrar sesión) y apagado
		SlashCmdList.ALLEGROCAPA("anfitrion")
		check(LY.hostPaused and not LY.Hosting() and Tp.db.layers.host == true, "Capas: /capa anfitrion pausa hasta cerrar sesión")
		E.sent = {}
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "Q:1:" .. zone .. ":0:242424:0", "CHANNEL", "Jon")
		check(sentLike("^O:242424") == nil, "Capas: en pausa no se ofrece")
		SlashCmdList.ALLEGROCAPA("anfitrion")
		check(LY.hostPaused == nil and LY.Hosting(), "Capas: /capa anfitrion lo reanuda")
		Tp.db.layers.host = false
		E.sent = {}
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "Q:1:" .. zone .. ":0:333333", "CHANNEL", "Fede")
		check(sentLike("^O:333333") == nil, "Capas: con anfitrión apagado no se ofrece")
		Tp.db.layers.host = true
		-- quien está a la vista ya está en tu capa; con un élite en el objetivo, el anfitrión espera
		E.units.target = { name = "Kai", player = true }
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "Q:1:" .. zone .. ":0:252525:0", "CHANNEL", "Kai-Reino")
		check(sentLike("^O:252525") == nil, "Capas: no invita a quien tienes al lado")
		E.units.target = { name = "Jefazo", classification = "elite" }
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "Q:1:" .. zone .. ":0:262626:0", "CHANNEL", "Leo")
		check(sentLike("^O:262626") == nil, "Capas: pausa el anfitrión con un élite en el objetivo")
		Tp.db.layers.pauseElite = false
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "Q:1:" .. zone .. ":0:272727:0", "CHANNEL", "Leo")
		check(sentLike("^O:272727") ~= nil, "Capas: sin esa opción, sigue ofreciéndose")
		Tp.db.layers.pauseElite, E.units.target, LY.offersMade = true, nil, {}
		LY.hostTimes = {}
		for i = 1, LY.HOST_MAX do LY.hostTimes[i] = M.clock end
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "Q:1:" .. zone .. ":0:444444", "CHANNEL", "Gus")
		check(sentLike("^O:444444") == nil, "Capas: como mucho 5 invitaciones cada 10 minutos")
		LY.hostTimes = {}
		-- otro addon de capas cargado: Allegro no hace nada
		LY.conflict = "LayerSwap"
		check(select(1, LY.CanAsk()) == false and LY.BarText():find("LayerSwap", 1, true), "Capas: se aparta si hay otro addon de capas")
		M.fire("CHAT_MSG_ADDON", LY.PREFIX, "Q:1:" .. zone .. ":0:555555", "CHANNEL", "Hugo")
		check(sentLike("^O:555555") == nil, "Capas: con otro addon de capas no es anfitrión")
		LY.conflict = nil
		-- capa visible en Classic Era y TBC; oculta en Forever
		LY.layer, LY.letters = nil, {}
		LY.ReadGUID("Creature-0-5250-0-11-299-0000AAAA01")
		LY.ReadGUID("Creature-0-5250-0-11-38-0000AAAA02")
		if LY.CanSeeLayers() then
			check(LY.layer and LY.layer.letter == "A" and LY.LayerLabel():find("A", 1, true), "Capas: lee la capa de los enemigos")
			LY.ReadGUID("Creature-0-5250-0-22-299-0000BBBB01")
			check(LY.layer.letter == "A", "Capas: una lectura suelta no cambia la capa")
			LY.ReadGUID("Creature-0-5250-0-22-38-0000BBBB02")
			check(LY.layer.letter == "B", "Capas: dos lecturas iguales sí")
			-- pedir una capa concreta (/capa A) y anfitrión solo si está en la que piden
			E.sent, LY.lastCombat = {}, -100
			SlashCmdList.ALLEGROCAPA("a")
			check(LY.ask and LY.ask.want and LY.ask.want.id == "11" and (sentLike("^Q:1:") or ""):find(":22:%d+:11:"), "Capas: /capa A pide esa capa (" .. tostring(sentLike("^Q:1:")) .. ")")
			LY.Stop()
			SlashCmdList.ALLEGROCAPA("Z")
			check(LY.ask == nil and chatHas(TS.L.LY_NO_WANT:format("Z")), "Capas: capa desconocida")
			LY.TogglePanel(true)
			check(LY.Panel().layerBtns[2]:IsShown() and LY.Panel().layerBtns[2].letter == "B", "Capas: el panel deja pedir cada capa vista")
			LY.Panel().layerBtns[1]:Click()
			check(LY.ask and LY.ask.want and LY.ask.want.letter == "A", "Capas: clic en una capa del panel la pide")
			LY.Stop()
			LY.TogglePanel(false)
			E.sent = {}
			M.fire("CHAT_MSG_ADDON", LY.PREFIX, "Q:1:" .. zone .. ":11:282828:11", "CHANNEL", "Noa")
			check(sentLike("^O:282828") == nil, "Capas: no se ofrece si piden otra capa")
			M.fire("CHAT_MSG_ADDON", LY.PREFIX, "Q:1:" .. zone .. ":11:292929:22", "CHANNEL", "Noa")
			check(sentLike("^O:292929") ~= nil, "Capas: se ofrece si piden la suya")
			LY.offersMade = {}
		else
			check(LY.layer == nil and LY.LayerLabel() == TS.L.LY_HIDDEN, "Capas: en Forever la capa está oculta")
			SlashCmdList.ALLEGROCAPA("b")
			check(LY.ask == nil and chatHas(TS.L.LY_NO_WANT_HIDDEN), "Capas: en Forever no se pide una capa concreta")
		end
		SlashCmdList.ALLEGROCAPA("estado")
		check(chatHas(TS.L.SH_LAYERS), "Capas: /capa estado")
		if TS.Shell and TS.Shell:Enabled() then
			TS.Shell:Open("LAYERS")
			M.advance(0.5, 0.25)
			check(TS.Shell.current == "OPTIONS", "Capas: sección de opciones")
		end
		-- panel: clic derecho en la barra, /capa panel y botones
		LY.status = nil
		LY.Bar():Click("RightButton")
		local P = LY.Panel()
		check(P and P:IsShown() and P.swap.label:GetText() == TS.L.LY_P_SWAP and P:GetHeight() > 100, "Capas: clic derecho abre el panel")
		P.swap:Click()
		check(LY.ask ~= nil and P.swap.label:GetText() == TS.L.LY_P_STOP, "Capas: el botón del panel busca y para")
		P.swap:Click()
		check(LY.ask == nil, "Capas: el botón del panel para la búsqueda")
		P.host:Click()
		check(LY.hostPaused and P.host.label:GetText() == TS.L.LY_P_HOST_PAUSE, "Capas: el botón de anfitrión lo pausa")
		P.host:Click()
		SlashCmdList.ALLEGROCAPA("panel")
		check(not P:IsShown(), "Capas: /capa panel lo cierra")
		-- restablecer las opciones
		Tp.db.layers.guildLast, Tp.db.layers.skipNear = false, false
		LY.ResetOptions()
		check(Tp.db.layers.guildLast == true and Tp.db.layers.skipNear == true and Tp.db.layers.point ~= nil, "Capas: restablecer las opciones")
		LY.Refresh()
		check(LY.Bar():IsShown() and LY.BarText() ~= "", "Capas: la barra enseña la capa")
		Tp.db.layers.bar = false
		LY.Refresh()
		check(not LY.Bar():IsShown(), "Capas: la barra se puede ocultar")
		Tp.db.layers.bar = true
		LY.Refresh()
		LY.ask, LY.guest, LY.status, LY.watch, LY.back, LY.favorUntil, LY.hostPaused = nil, nil, nil, nil, nil, nil, nil
		LY.log, LY.lastEnd, LY.skip = {}, nil, {}
		Tp.char.layerMoves, Tp.char.layerRefused = {}, {}
	elseif LY then
		check(LY.Bar() == nil and select(1, LY.CanAsk()) == false, "Capas: nada en versiones sin capas")
	end
	for i = #saved, 1, -1 do _G[saved[i][1]] = saved[i][3] end
end

-- 3.5: sin módulo de guías; sus datos guardados se borran
check(TS.MODULES.GUIDE == nil and TS.Guide == nil, "sin módulo de guías")
check(AllegroDB.guide == nil and AllegroCharDB.guide == nil and AllegroDB.suite.modules.GUIDE == nil,
	"datos guardados de las guías borrados")

-- Volcado de los pesos efectivos por especialización y nivel (SIM_DUMPW=ruta, SIM_DUMPLV=40,60), sin raciales
if os.getenv("SIM_DUMPW") and TS:IsActive("GA") then
	local GA = TS.GA
	local oldClass, oldRacial = GA.PlayerClass, GA.GetRacial
	local fh = assert(io.open(os.getenv("SIM_DUMPW"), "w"))
	fh:write("return {\n")
	for lv in (os.getenv("SIM_DUMPLV") or "60"):gmatch("%d+") do
		for spec, def in pairs(GA.SPECS) do
			if def.class and GA.WEIGHTS[GA.FLAVOR] and GA.WEIGHTS[GA.FLAVOR][spec] then
				GA.PlayerClass = function() return def.class end
				GA.GetRacial = function() return nil end
				GA:InvalidateContext()
				local ctx = GA:GetContext(spec, tonumber(lv))
				local parts = {}
				for k, v in pairs(ctx and ctx.weights or {}) do parts[#parts + 1] = ("%s=%.4f"):format(k, v) end
				table.sort(parts)
				fh:write(("[%q] = { %s },\n"):format(spec .. "@" .. lv, table.concat(parts, ", ")))
			end
		end
	end
	fh:write("}\n")
	fh:close()
	GA.PlayerClass, GA.GetRacial = oldClass, oldRacial
	GA:InvalidateContext()
end

-- 5.0: render de la interfaz (SIM_RENDER=<carpeta>): cada página de la ventana única y las piezas sueltas
if os.getenv("SIM_RENDER") and scenario == "full" then
	local ok, err = pcall(function()
		local Rd = require("render")
		local dir = os.getenv("SIM_RENDER")
		os.execute("mkdir -p " .. dir)
		local only = os.getenv("SIM_RENDER_ONLY")
		if only == "" then only = nil end -- render.sh sin páginas: todas
		if TS.Shell and TS.Shell.Enabled and TS.Shell:Enabled() then
			local keys = {}
			for k, def in pairs(TS.Shell.pages) do
				if not def.alias then keys[#keys + 1] = k end -- los alias son la misma página
			end
			table.sort(keys)
			for _, k in ipairs(keys) do
				if not only or only:find(k, 1, true) then
					if k == "DUNGEONS" and TS.DG and TS.DG.active then
						-- una mazmorra con plantas elegida
						local kd = TS.DG:GetDungeonByMapID(tonumber(os.getenv("SIM_DG_MAP") or "") or 3039)
						if kd then TS.DG:SelectDungeon(kd) else
							for _, d in ipairs(TS.DG:GetCatalog()) do
								if d.static and (d.name or ""):find("Sima", 1, true) then TS.DG:SelectDungeon(d) break end
							end
						end
						if _G.AllegroDGFrame then _G.AllegroDGFrame:Hide() end
					end
					if k == "COMPARE" and TS:IsActive("GA") then
						-- algo que comparar y unos candidatos
						for _, id in ipairs({ 2001, 2006, 2000 }) do TS.GA.Upgrades:Open(E.link(id)) end
					end
					TS.Shell:Open(k)
					M.advance(1, 0.2)
					if TS.Shell.frame and TS.Shell.frame:IsShown() then
						Rd.Html(TS.Shell.frame, dir .. "/shell_" .. k .. ".html", { title = k })
					end
					if k == "DUNGEONS" and TS.DungeonsPage and TS.DungeonsPage.frame and TS.Shell.frame:IsShown() then
						for _, tab in ipairs({ "map", "loot" }) do
							TS.DungeonsPage.ShowTab(tab)
							M.advance(1, 0.2)
							Rd.Html(TS.Shell.frame, dir .. "/shell_DUNGEONS_" .. tab .. ".html", { title = k .. " " .. tab })
							if tab == "map" and TS.DG.RouteMap.SetZoom then
								TS.DG.RouteMap:SetZoom(2.5)
								M.advance(0.5, 0.2)
								Rd.Html(TS.Shell.frame, dir .. "/shell_DUNGEONS_map_zoom.html", { title = k .. " map zoom" })
								TS.DG.RouteMap:SetZoom(1)
							end
						end
						TS.DungeonsPage.ShowTab("guide")
					end
					-- 5.2: la flecha grande y la mini guía dentro de las Cuevas (sin posición ni sala: desde el último jefe)
					if k == "DUNGEONS" and TS.DG and TS.DG.active and TS.DG:GetDungeonByMapID(43) then
						local DG = TS.DG
						local w0, inst0, show0 = E.player.world, E.instance, DG.db.profile.showArrow
						DG:SelectDungeon(DG:GetDungeonByMapID(43))
						E.player.world = nil
						E.instance = { "Cuevas de los Lamentos", "party", 1, "Normal", 5, 0, false, 43 }
						M.fire("PLAYER_ENTERING_WORLD")
						DG.db.profile.showArrow = true
						DG.Arrow:Refresh()
						DG.MiniGuide:Show(false)
						M.advance(0.5, 0.1)
						if _G.AllegroDGArrowFrame and _G.AllegroDGArrowFrame:IsShown() then
							Rd.Html(_G.AllegroDGArrowFrame, dir .. "/dg_arrow.html", { title = "arrow" })
						end
						if DG.MiniGuide:GetFrame() then Rd.Html(DG.MiniGuide:GetFrame(), dir .. "/dg_mini.html", { title = "mini" }) end
						DG.MiniGuide:Hide()
						E.player.world, E.instance, DG.db.profile.showArrow = w0, inst0, show0
						M.fire("PLAYER_ENTERING_WORLD")
					end
				end
			end
			-- 1.4.1: sección Capas de las opciones
			local LYr = TS.Tempo.Layers
			if LYr and LYr.Supported() and (not only or only:find("LAYERS", 1, true)) then
				TS.Shell:Open("LAYERS")
				M.advance(1, 0.2)
				if TS.Shell.frame and TS.Shell.frame:IsShown() then
					Rd.Html(TS.Shell.frame, dir .. "/shell_OPTIONS_layers.html", { title = "LAYERS" })
				end
			end
			TS.Shell:Close()
		end
		-- 1.4.1: la barra de capas con cada uno de sus textos (nombre de 12 letras, el más largo del juego)
		local LYb = TS.Tempo.Layers
		if LYb and LYb.Bar() and (not only or only:find("layerbar", 1, true)) then
			local T = TS.L
			local who = "Bramstokerio"
			local texts = { LYb.BarText(), T.LY_ST_ASKING, T.LY_ST_WAIT:format(who), T.LY_ST_JOINED:format(who), T.LY_ST_MOVED,
				T.LY_ST_SAME:format(who), T.LY_ST_OTHERZONE:format(who), T.LY_ST_REFUSED, T.LY_ST_NOBODY, T.LY_ST_PUBLIC,
				T.LY_ST_BUSYCHAT, T.LY_ST_STOPPED, T.LY_ST_HOSTING:format(who), T.LY_ST_HELPED:format(who),
				T.LY_NO_GROUP_S, T.LY_NO_INSTANCE_S, T.LY_NO_COMBAT_S, T.LY_NO_DEAD_S, T.LY_NO_TAXI_S, T.LY_NO_ZONE_S,
				T.LY_CAPPED_S:format(59), T.LY_OFF_S, T.LY_REFRESH:format("14:59"), T.SH_LAYERS .. ": LayerHopForAutoLayer",
				T.LY_HIDDEN .. " · " .. T.LY_ZONE_COUNT:format(10, 10), T.LY_LAYER:format("Z") .. " · " .. T.LY_ZONE_COUNT:format(10, 10),
				-- 1.4.2
				T.LY_ST_FLIGHT, T.LY_ST_GUILD, T.LY_ST_WANT:format("Z"), T.LY_ST_BACK, T.LY_ST_KICKED:format(who),
				T.LY_NO_WANT_S:format("Z"), T.LY_NO_GUILD_S }
			for i, text in ipairs(texts) do
				LYb.Bar().text:SetText(text)
				Rd.Html(LYb.Bar(), dir .. ("/layerbar_%02d.html"):format(i), { title = "layerbar " .. i })
			end
			LYb.Refresh()
		end
		-- 1.4.2: el panel de capas en cada estado (nombres de 12 letras, el más largo del juego)
		if LYb and LYb.Supported() and (not only or only:find("layerpanel", 1, true)) then
			local T, Tp = TS.L, TS.Tempo
			local who = "Bramstokerio"
			local now = TS.API.Now()
			local function shot(name)
				LYb.TogglePanel(true)
				LYb.RefreshPanel()
				Rd.Html(LYb.Panel(), dir .. "/layerpanel_" .. name .. ".html", { title = "layerpanel " .. name })
			end
			local function state(st, logs, ask)
				LYb.ask, LYb.log, LYb.back, LYb.lastEnd = ask, {}, nil, nil
				LYb.status = st and { text = st, untilAt = now + 1e6 } or nil
				for _, l in ipairs(logs or {}) do LYb.Log(l) end
			end
			local asking = { phase = "asking", offers = {}, offered = {}, heard = {}, started = now }
			state(nil)
			shot("idle")
			local five = table.concat({ who, who, who, who, who }, ", ") .. " +3"
			state(T.LY_ST_WAIT:format(who), { T.LY_LOG_ASKED, T.LY_LOG_GUILD, T.LY_LOG_HEARD:format(five), T.LY_LOG_CHOSE:format(who),
				T.LY_LOG_LATE:format(who), T.LY_LOG_PUBLIC }, asking)
			shot("asking")
			state(T.LY_ST_JOINED:format(who), { T.LY_LOG_WANT:format("Z"), T.LY_LOG_INVITE:format(who), T.LY_LOG_JOINED:format(who),
				T.LY_LOG_COMBAT, T.LY_LOG_SAME:format(who), T.LY_LOG_OTHERZONE:format(who) },
				{ phase = "joined", offers = {}, offered = {}, heard = {}, started = now, want = { id = "1", letter = "Z" } })
			shot("joined")
			state(T.LY_ST_BACK, { T.LY_LOG_FLIGHT, T.LY_LOG_MOVED:format(who), T.LY_LOG_LEFT, T.LY_LOG_BACK })
			LYb.back, LYb.lastEnd = { host = who }, "back"
			shot("back")
			state(T.LY_ST_NOBODY, { T.LY_LOG_REFUSED, T.LY_LOG_NOBODY, T.LY_LOG_STOPPED })
			LYb.lastEnd = "nobody"
			shot("nobody")
			state(T.LY_ST_REFUSED, { T.LY_LOG_REFUSED })
			LYb.lastEnd = "refused"
			shot("refused")
			state(T.LY_ST_FLIGHT, { T.LY_LOG_FLIGHT }, { phase = "flight", offers = {}, offered = {}, heard = {}, started = now })
			shot("flight")
			-- anfitrión devolviendo el favor, invitado y capas vistas (Classic Era y TBC)
			local host0, letters0, layer0 = Tp.db.layers.host, LYb.letters, LYb.layer
			Tp.db.layers.host, LYb.favorUntil = false, now + 239
			LYb.guest = { name = who, key = who:lower(), invitedAt = now }
			local zone = LYb.Zone()
			if zone then
				LYb.letters = { [zone] = { n = 8, ["1"] = "A", ["2"] = "B", ["3"] = "C", ["4"] = "D", ["5"] = "E", ["6"] = "F", ["7"] = "G", ["8"] = "H" } }
				LYb.layer = { zone = zone, id = "2", letter = "B" }
			end
			state(nil)
			shot("host")
			Tp.db.layers.host, LYb.favorUntil, LYb.guest, LYb.letters, LYb.layer = host0, nil, nil, letters0, layer0
			LYb.hostPaused = true
			state(nil)
			shot("paused")
			LYb.hostPaused = nil
			state(nil)
			LYb.status = nil
			LYb.TogglePanel(false)
		end
		for name, label in pairs({ AllegroHUD = "hud", QuestRadarTracker = "tracker" }) do
			local f = _G[name]
			if f and (not only or only:find(label, 1, true)) then Rd.Html(f, dir .. "/" .. label .. ".html", { title = label }) end
		end
	end)
	if not ok then M.report("RENDER: " .. tostring(err)) end
end

-- 5.0: recogida de datos para mejorar la suite (Core/Data.lua) y su página
if scenario == "full" then
	local D = TS.Data
	check(D and D:Enabled(), "datos: activados por defecto")
	D:Clear()
	-- nota con contexto
	check(D:Note("la flecha apunta mal aquí") == true, "datos: /allegro nota guarda la nota")
	-- equipo: ponerse algo peor que lo puesto se marca como desacuerdo
	local oldHelm = E.equipped[1]
	E.equipped[1] = 2000
	M.fire("PLAYER_EQUIPMENT_CHANGED", 1, false)
	E.equipped[1] = 2001
	M.fire("PLAYER_EQUIPMENT_CHANGED", 1, false)
	E.equipped[1] = oldHelm
	local d = D:DB()
	local eq, warn = 0, 0
	for _, e in ipairs(d.events) do
		if e.c == "equipo" then eq = eq + 1 if e.aviso == "DESACUERDO" then warn = warn + 1 end end
	end
	check(eq == 2 and warn == 1, "datos: cambios de equipo y desacuerdo al ponerse algo peor (" .. eq .. "/" .. warn .. ")")
	-- botín: el gris no se apunta; lo demás sí
	_G.LOOT_ITEM_SELF = "Recibes botín: %s."
	M.fire("CHAT_MSG_LOOT", "Recibes botín: " .. E.link(2004) .. ".")
	M.fire("CHAT_MSG_LOOT", "Recibes botín: " .. E.link(2000) .. ".")
	local loot = D:Counts(false).botin or 0
	check(loot == 1, "datos: botín apuntado sin la basura gris (" .. loot .. ")")
	-- líneas de objetos sin entender: sí "+5 a algo raro", no la durabilidad
	TS.GA.NoteUnparsed("verde", "+5 a algo nuevo", E.link(2000))
	TS.GA.NoteUnparsed("blanca", "Durabilidad 30 / 30", E.link(2000))
	TS.GA.NoteUnparsed("verde", "+5 a algo nuevo", E.link(2000))
	local lines = 0
	for _, e in pairs(d.lines) do lines = lines + 1 check(e.n == 2, "datos: línea repetida contada una vez") end
	check(lines == 1, "datos: líneas sin entender sin las que no son estadísticas (" .. lines .. ")")
	-- mazmorra: salir a reparar y volver es la misma visita; entrar y salir enseguida no cuenta
	E.instance = { "Minas de la Muerte", "party", 1, "Normal", 5, 0, false, 36 }
	M.fire("PLAYER_ENTERING_WORLD", false, false)
	M.advance(600, 30)
	E.instance = nil
	M.fire("PLAYER_ENTERING_WORLD", false, false)
	M.advance(300, 30)
	E.instance = { "Minas de la Muerte", "party", 1, "Normal", 5, 0, false, 36 }
	M.fire("PLAYER_ENTERING_WORLD", false, false)
	M.advance(600, 30)
	E.instance = nil
	M.fire("PLAYER_ENTERING_WORLD", false, false)
	E.instance = { "Cavernas de Brazanegra", "party", 1, "Normal", 5, 0, false, 48 }
	M.fire("PLAYER_ENTERING_WORLD", false, false)
	E.instance = nil
	M.fire("PLAYER_ENTERING_WORLD", false, false)
	M.advance(960, 60)
	M.fire("ZONE_CHANGED_NEW_AREA")
	local runs = {}
	for _, e in ipairs(d.events) do if e.c == "mazmorra" then runs[#runs + 1] = e end end
	check(#runs == 1 and runs[1].minutos == 25 and runs[1].salidas == 2,
		"datos: una visita de 25 min con la salida a reparar (" .. #runs .. " " .. tostring(runs[1] and runs[1].minutos) .. ")")
	-- exportación: cabecera, secciones, fin; marcar como enviado deja lo nuevo a cero
	local text = D:Export({ onlyNew = true })
	if os.getenv("SIM_DUMPDATA") then
		local fh = io.open(os.getenv("SIM_DUMPDATA"), "w")
		fh:write(D:Export({ onlyNew = false }))
		fh:close()
	end
	check(text:find("^##ALLEGRO%-DATOS v1 |") and text:find("\n##FIN") and text:find("la flecha apunta mal aquí", 1, true)
		and text:find("aviso=DESACUERDO", 1, true) and text:find("+5 a algo nuevo", 1, true), "datos: el bloque para copiar trae todo")
	check(not text:find("|c", 1, true) and not text:find("|H", 1, true), "datos: el bloque no lleva códigos de color ni enlaces")
	D:Export({ onlyNew = true, mark = true })
	D:Note("justo después de marcar, en el mismo segundo")
	check((D:Counts(true).nota or 0) == 1, "datos: lo apuntado en el mismo segundo que la exportación sigue siendo nuevo")
	D:Export({ onlyNew = true, mark = true })
	local n = 0
	for k, v in pairs(D:Counts(true)) do if k ~= "rendimiento" then n = n + v end end
	check(n == 0, "datos: tras marcar como enviado no queda nada nuevo (" .. n .. ")")
	-- la página y la ventana de copiar
	TS.Shell:Open("DATA")
	check(TS.DataPage.frame and TS.DataPage.frame:IsVisible(), "datos: la página se abre en la ventana única")
	TS.DataPage.ShowExport(false)
	local box = _G.AllegroDataExportText
	check(box and (box:GetText() or ""):find("##ALLEGRO%-DATOS"), "datos: la ventana de copiar trae el bloque")
	_G.AllegroDataExport:Hide()
	TS.Shell:Close()
	-- apagado: no se apunta nada
	D:SetOn(false)
	E.equipped[1] = 2000
	M.fire("PLAYER_EQUIPMENT_CHANGED", 1, false)
	E.equipped[1] = oldHelm
	M.fire("PLAYER_EQUIPMENT_CHANGED", 1, false)
	check((D:Counts(true).equipo or 0) == 0, "datos: apagado no apunta cambios de equipo")
	check(D:Note("x") == true and (D:Counts(true).nota or 0) == 1, "datos: una nota escrita a mano se guarda aunque esté apagado")
	D:SetOn(true)
	D:Clear()
end

-- 5.0: paridad (comandos, atajos, páginas y opciones que había antes de reconstruir)
if scenario == "full" then
	local ok, err = pcall(Parity.Run, { TS = TS, M = M, check = check, flavor = flavor })
	if not ok then M.report("PARIDAD: " .. tostring(err)) end
end

-- 4.6: prueba de fuerza bruta (SIM_FUZZ=1, o siempre en "full"): todos los eventos registrados con
-- argumentos vacíos o raros, y después con las funciones de datos del juego devolviendo nada (como los
-- valores secretos, una pantalla de carga o datos que aún no han llegado). Ningún manejador debe fallar.
if scenario == "full" or os.getenv("SIM_FUZZ") then
	local events = M.registeredEvents()
	local argSets = { {}, { "player" }, { "target" }, { "party1" }, { "nameplate1" }, { 0 }, { -1, "", false },
		{ "player", 0, 0 }, { 99999999, "x", true, 1, 1 } }
	local skip = { PLAYER_LOGOUT = true, PLAYER_LEAVING_WORLD = true, ADDON_LOADED = true, VARIABLES_LOADED = true,
		ALLEGRO_SIM_EVENT = true }
	local function fuzzEvents(label)
		local before = #M.errors
		for _, ev in ipairs(events) do
			if not skip[ev] then
				for _, args in ipairs(argSets) do M.fire(ev, unpack(args)) end
			end
		end
		M.advance(3, 0.5)
		return #M.errors - before
	end
	local e1 = fuzzEvents("eventos")
	-- funciones de datos que devuelven nada
	local NIL_APIS = { "UnitHealth", "UnitHealthMax", "UnitPower", "UnitPowerMax", "UnitLevel", "UnitClass", "UnitRace",
		"UnitName", "UnitGUID", "UnitPosition", "UnitExists", "GetItemInfo", "GetInventoryItemLink", "GetInventoryItemID",
		"GetContainerItemInfo", "GetContainerItemLink", "GetSubZoneText", "GetRealZoneText", "GetZoneText", "GetMoney",
		"GetInstanceInfo", "GetPlayerFacing", "GetNumQuestLogEntries", "GetQuestLogTitle", "GetSpellInfo", "UnitXP", "UnitXPMax",
		"GetTalentInfo", "GetNumTalents", "GetSpecialization", "GetLocale", "GetUnitSpeed", "UnitIsDeadOrGhost", "UnitAffectingCombat" }
	local NIL_NS = { C_Map = { "GetBestMapForUnit", "GetPlayerMapPosition", "GetMapInfo", "GetWorldPosFromMapPos" },
		C_Container = { "GetContainerItemInfo", "GetContainerItemLink", "GetContainerNumSlots", "GetContainerItemID" },
		C_Item = { "GetItemInfo", "GetItemInfoInstant", "GetItemQualityByID" }, C_QuestLog = { "GetInfo", "GetNumQuestLogEntries", "GetQuestObjectives" },
		C_Spell = { "GetSpellInfo" }, C_TooltipInfo = { "GetUnit", "GetHyperlink", "GetBagItem" }, C_SuperTrack = { "GetSuperTrackedQuestID" } }
	local saved = {}
	local function nilfn() return nil end
	for _, name in ipairs(NIL_APIS) do
		if type(_G[name]) == "function" then saved[#saved + 1] = { _G, name, _G[name] } _G[name] = nilfn end
	end
	for ns, list in pairs(NIL_NS) do
		local t = _G[ns]
		if type(t) == "table" then
			for _, name in ipairs(list) do
				if type(t[name]) == "function" then saved[#saved + 1] = { t, name, t[name] } t[name] = nilfn end
			end
		end
	end
	local e2 = fuzzEvents("sin datos")
	-- ventanas abiertas sin datos
	pcall(SlashCmdList.ALLEGRO, "")
	M.advance(3, 0.5)
	pcall(SlashCmdList.ALLEGRO, "")
	for i = #saved, 1, -1 do saved[i][1][saved[i][2]] = saved[i][3] end
	M.advance(2, 0.5)
	-- 5.1.2: valores secretos de verdad (Forever y Midnight en combate e instancias). Fallan al compararlos,
	-- operarlos o pasarlos a texto, igual que en el juego. Las funciones de unidades, el registro de combate
	-- y los eventos de chat y de encuentros los devuelven; el addon debe seguir sin un solo fallo.
	local e3 = 0
	if _G.issecretvalue then
		local S = E.secret
		local DGs = TS.DG
		if DGs and DGs.active and DGs.GetDungeonByMapID then
			local wc = DGs:GetDungeonByMapID(43) or (DGs.GetCatalog and DGs:GetCatalog()[1])
			if wc then DGs:SelectDungeon(wc) end
		end
		E.units.target = { name = "Objetivo", guid = "Creature-0-1-2-3-3653-00001", level = 20, hostile = true }
		local saved3 = {}
		local function swap(t, name, fn)
			if type(t[name]) == "function" then saved3[#saved3 + 1] = { t, name, t[name] } t[name] = fn end
		end
		local orig = {}
		for _, n in ipairs({ "UnitName", "UnitGUID", "UnitLevel", "UnitHealth", "UnitHealthMax", "UnitPower",
			"UnitPowerMax" }) do orig[n] = _G[n] end
		local function notPlayer(fnName, kind)
			return function(unit, ...)
				if unit == "player" and orig[fnName] then return orig[fnName](unit, ...) end
				return S(kind)
			end
		end
		swap(_G, "UnitName", notPlayer("UnitName", "string"))
		swap(_G, "UnitGUID", notPlayer("UnitGUID", "string"))
		swap(_G, "UnitLevel", notPlayer("UnitLevel", "number"))
		swap(_G, "UnitClassification", function() return S("string") end)
		swap(_G, "UnitCreatureType", function() return S("string") end)
		swap(_G, "UnitHealth", function() return S("number") end)
		swap(_G, "UnitHealthMax", function() return S("number") end)
		swap(_G, "UnitPower", function() return S("number") end)
		swap(_G, "UnitPowerMax", function() return S("number") end)
		swap(_G, "GetUnitSpeed", function() return S("number"), S("number"), S("number"), S("number") end)
		swap(_G, "GetPlayerFacing", function() return S("number") end)
		swap(_G, "UnitPosition", function() return S("number"), S("number"), S("number"), S("number") end)
		swap(_G, "CombatLogGetCurrentEventInfo", function()
			return S("number"), "UNIT_DIED", false, S("string"), S("string"), 0, 0, S("string"), S("string"), 0, 0
		end)
		local sArgs = {
			CHAT = function() return S("string"), S("string"), "", "", S("string"), "", 0, 0, "", 0, 0, S("string") end,
			ENC = function() return S("number"), S("string"), S("number"), S("number"), S("number") end,
		}
		-- como en el juego: type() de un valor secreto dice su tipo de verdad ("number", "string")
		local rawtype = type
		_G.type = function(v) return E.secrets[v] or rawtype(v) end
		local before = #M.errors
		E.combat = true
		M.fire("PLAYER_REGEN_DISABLED")
		for _, ev in ipairs(events) do
			if not skip[ev] then
				if ev:match("^CHAT_MSG_") then
					M.fire(ev, sArgs.CHAT())
				elseif ev == "ENCOUNTER_START" or ev == "ENCOUNTER_END" or ev == "BOSS_KILL" then
					M.fire(ev, sArgs.ENC())
				else
					for _, args in ipairs(argSets) do M.fire(ev, unpack(args)) end
				end
			end
		end
		-- el registro de combate solo se escucha dentro de la mazmorra: se le pasa directamente
		local dgf = DGs and DGs.eventFrame
		local onev = dgf and dgf:GetScript("OnEvent")
		if onev then
			local ok, err = pcall(onev, dgf, "COMBAT_LOG_EVENT_UNFILTERED")
			if not ok then M.report("COMBAT_LOG_EVENT_UNFILTERED: " .. tostring(err)) end
		end
		M.fire("PLAYER_TARGET_CHANGED")
		-- placas, ratón encima y tooltip de unidad con nombre y GUID secretos
		E.addPlate("nameplate7", { name = "Enemigo", guid = "Creature-0-1-2-3-3654-00002", level = 20, hostile = true })
		E.units.mouseover = { name = "Enemigo", guid = "Creature-0-1-2-3-3654-00002", level = 20, hostile = true }
		M.fire("UPDATE_MOUSEOVER_UNIT")
		if GameTooltip and GameTooltip.SetUnit then
			local ok, err = pcall(GameTooltip.SetUnit, GameTooltip, "mouseover")
			if not ok then M.report("tooltip de unidad: " .. tostring(err)) end
			ok, err = pcall(GameTooltip.SetUnit, GameTooltip, "target")
			if not ok then M.report("tooltip de unidad: " .. tostring(err)) end
			GameTooltip:Hide()
		end
		M.advance(5, 0.25)
		M.fire("NAME_PLATE_UNIT_REMOVED", "nameplate7")
		E.plates.nameplate7, E.units.nameplate7, E.units.mouseover = nil, nil, nil
		E.combat = false
		M.fire("PLAYER_REGEN_ENABLED")
		M.advance(2, 0.5)
		e3 = #M.errors - before
		_G.type = rawtype
		for i = #saved3, 1, -1 do saved3[i][1][saved3[i][2]] = saved3[i][3] end
		E.units.target = nil
		M.advance(1, 0.5)
	end
	check(e1 == 0 and e2 == 0 and e3 == 0, ("fuerza bruta: %d eventos con argumentos raros, sin datos del juego y con valores secretos (fallos %d + %d + %d)"):format(#events, e1, e2, e3))
end

check(#blizzWrites == 0, "ninguna global del juego reasignada durante la partida (" .. table.concat(blizzWrites, ", ") .. ")")
out(string.format("  carga: código %.0f ms · memoria tras cargar %.0f KB", perf.code * 1000, perf.mem))

-- 2.0.0: SIM_LANG=en juega la misma partida con el cliente en inglés. Las comprobaciones que miran textos en español
-- no cuentan ahí; cuentan los errores y los textos que se pidieron en inglés sin traducción (TS.missingEN).
-- SIM_I18N=1 lista además los textos enseñados que parecen español (para revisarlos a mano).
if os.getenv("SIM_LANG") == "en" then
	local miss = {}
	for k in pairs(TS.missingEN) do miss[#miss + 1] = k end
	-- claves de las tablas de textos que solo están en español (en inglés saldrían en español)
	local function noEN(es, en, label)
		for k, v in pairs(es or {}) do
			if type(v) == "string" and rawget(en or {}, k) == nil then miss[#miss + 1] = label .. "." .. tostring(k) .. " = " .. v end
		end
	end
	noEN(TS.LOCALES.es, TS.LOCALES.en, "TS.LOCALES")
	if TS.GA and TS.GA.LOCALES then noEN(TS.GA.LOCALES.es, TS.GA.LOCALES.en, "GA.LOCALES") end
	table.sort(miss)
	out(string.format("  inglés: %d comprobaciones de texto en español no cuentan; %d textos sin traducir", #failures, #miss))
	for i = 1, math.min(#miss, 400) do out("  SIN TRADUCIR " .. miss[i]) end
	if os.getenv("SIM_I18N") then
		local seen, shown = {}, 0
		local words = { "de", "la", "el", "los", "las", "del", "con", "para", "que", "una", "por", "sin", "tu", "en", "y", "al", "es", "se" }
		local all = {}
		for _, t in ipairs(M.chat) do all[#all + 1] = t end
		for _, t in ipairs(M.textLog or {}) do all[#all + 1] = t end
		for _, t in ipairs(all) do
			local plain = tostring(t):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T.-|t", ""):gsub("|H.-|h", ""):gsub("|h", "")
			local spanish = plain:find("[\195][\161\169\173\179\186\177\129\137\141\147\154\145]") or plain:find("\194[\191\161]")
			if not spanish then
				local low = " " .. plain:lower():gsub("[%p]", " ") .. " "
				for _, w in ipairs(words) do if low:find(" " .. w .. " ", 1, true) then spanish = true break end end
			end
			if spanish and not seen[plain] and shown < 600 then seen[plain] = true shown = shown + 1 out("  ¿ESPAÑOL? " .. plain) end
		end
	end
	failures = {}
	if #miss > 0 then failures[1] = #miss .. " textos sin traducir" end
end
out(string.format("== %s · %s · %s: %d archivos, %d errores, %d comprobaciones fallidas", flavor, scenario, tocName,
	#files, #M.errors, #failures))
local seenErr, shownErr = {}, 0
for _, e in ipairs(M.errors) do
	local key = e:gsub("table: 0x%x+", "")
	if not seenErr[key] and shownErr < (os.getenv("SIM_ALLERR") and 400 or 25) then
		seenErr[key] = true
		shownErr = shownErr + 1
		out("  ERROR " .. e)
	end
end
for _, f in ipairs(failures) do out("  FALLA " .. f) end
if os.getenv("SIM_VERBOSE") then
	out("  métodos simulados desconocidos: " .. table.concat(unknown, ", "))
	for i = math.max(1, #M.chat - 30), #M.chat do out("  chat: " .. tostring(M.chat[i])) end
end
os.exit((#M.errors == 0 and #failures == 0) and 0 or 1)
