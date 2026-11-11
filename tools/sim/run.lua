-- Ejecuta Tempo Suite en el simulador.
--   lua5.1 tools/sim/run.lua <PERFIL> [escenario] [toc]
-- PERFIL: RETAIL | MISTS | WRATH | TBC | VANILLA | FOREVER | LEGACY
-- escenario: full (por defecto) | conflict | migrate
package.path = "tools/sim/?.lua;" .. package.path
local out = print -- el entorno simulado sustituye print (va al chat)
local flavor = arg[1] or "RETAIL"
local scenario = arg[2] or "full"
local M = require("wowmock")
local E = require("env")

local TOCS = { RETAIL = "TempoSuite_Mainline.toc", MISTS = "TempoSuite_Mists.toc", WRATH = "TempoSuite_Wrath.toc",
	TBC = "TempoSuite_TBC.toc", VANILLA = "TempoSuite_Vanilla.toc", FOREVER = "TempoSuite_Forever.toc", LEGACY = "TempoSuite.toc" }
local tocName = arg[3] or TOCS[flavor]

local standalone = (scenario == "conflict") and { "GearAdvisor", "QuestRadar" } or nil
E.setup(flavor, { standalone = standalone })

local failures = {}
local function check(cond, what)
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
if scenario == "conflict" then
	SlashCmdList.GEARADVISOR = function(msg) E.standaloneGA = (E.standaloneGA or 0) + 1 end
	SlashCmdList.QUESTRADAR = function(msg) E.standaloneQR = (E.standaloneQR or 0) + 1 end
	_G.GearAdvisor = { standalone = true }
	_G.QuestRadar = { standalone = true, ToggleConfig = function() end }
end

---------------------------------------------------------------------------
-- Carga del TOC
---------------------------------------------------------------------------
local files = {}
-- un .xml del TOC (listas de guías): se cargan sus <Script file="..."/> con ruta relativa al XML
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
-- tiempo de carga (código y guías por separado) y memoria que queda después
local perf = { code = 0, guides = 0, guideBytes = 0 }
for _, f in ipairs(files) do
	local t0 = os.clock()
	local chunk, err = loadfile(f)
	if not chunk then
		M.report("SINTAXIS " .. f .. ": " .. tostring(err))
	else
		local ok, e = pcall(chunk, "TempoSuite", ns)
		if not ok then M.report("CARGA " .. f .. ": " .. tostring(e)) end
	end
	local dt = os.clock() - t0
	if f:find("Guides/Content/", 1, true) then
		perf.guides = perf.guides + dt
		local h = io.open(f, "rb")
		if h then perf.guideBytes = perf.guideBytes + h:seek("end"); h:close() end
	else
		perf.code = perf.code + dt
	end
end
collectgarbage("collect")
perf.mem = collectgarbage("count")
local TS = ns
check(TS.API and TS.API.FLAVOR, "TempoAPI cargado")
check(_G.TempoAPI == TS.API, "TempoAPI global")

---------------------------------------------------------------------------
-- Arranque
---------------------------------------------------------------------------
M.fire("ADDON_LOADED", "TempoSuite")
E.loggedIn = true
M.fire("PLAYER_LOGIN")
M.fire("PLAYER_ENTERING_WORLD", true, false)
M.fire("SPELLS_CHANGED")
M.advance(12)
check(TS.svReady and TempoSuiteDB and TempoSuiteCharDB, "variables guardadas creadas")
check(TS.GA.db ~= nil or scenario == "conflict", "GearAdvisor inicializado")

if scenario == "conflict" then
	check(not TS:IsActive("GA") and not TS:IsActive("QR"), "GA y QR desactivados por conflicto")
	check(TS:IsActive("TEMPO"), "Tempo activo con addons sueltos")
	SlashCmdList.GEARADVISOR("")
	SlashCmdList.QUESTRADAR("")
	check(E.standaloneGA == 1 and E.standaloneQR == 1, "/ga y /qr van al addon suelto")
	check(M.popups and M.popups[1] == "TEMPOSUITE_CONFLICT", "aviso de conflicto mostrado")
	check(TempoSuiteDB.ga and TempoSuiteDB.ga.lang == "es", "migración de GearAdvisorDB")
	check(TempoSuiteCharDB.qr and TempoSuiteCharDB.qr.journey and #TempoSuiteCharDB.qr.journey == 1, "migración del diario de Quest Radar")
	StaticPopupDialogs.TEMPOSUITE_CONFLICT.OnAccept()
	check(M.reloaded, "recarga tras desactivar el addon suelto")
	check(_G.GearAdvisor.standalone and _G.QuestRadar.standalone, "globales del addon suelto respetadas")
	SlashCmdList.TEMPOSUITE("")
	SlashCmdList.TEMPOSUITE("modulos")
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
		SlashCmdList.TEMPOSUITE(cmd)
	end
	for _, tab in ipairs({ "tempo", "route", "synergy", "modules" }) do TS:OpenPanel(tab) end
	_G.TempoSuitePanel:Hide()
	for _, cmd in ipairs({ "", "equipo", "jefes", "macros", "profesiones", "plan", "gs", "nota", "deseo", "opciones", "debug", "debug" }) do
		SlashCmdList.GEARADVISOR(cmd)
	end
	for _, cmd in ipairs({ "", "diario", "zona", "buscar lobo", "version", "test", "rastreador", "rastreador", "objetos todos", "objetos misiones" }) do
		SlashCmdList.QUESTRADAR(cmd)
	end
	M.advance(3)
	TempoSuite_OnAddonCompartmentClick(nil, "LeftButton")
	TempoSuite_OnAddonCompartmentEnter(nil, UIParent)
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
	local store = TS.API.IsRetail() and TS.Tempo.char.rewards or TempoSuiteDB.tempo.rewardCache[TS.API.FLAVOR]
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
	-- Tempo Suite es independiente: solo datos del juego y propios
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
	_G.TempoSuiteHUD:__fire("OnEnter")
	_G.TempoSuiteHUD:Click("RightButton")
	TS.Tempo.HUD:Update(TS.Tempo.state)
	out("  HUD: " .. tostring(_G.TempoSuiteHUD.status.__text))

	-----------------------------------------------------------------------
	-- Grupo: mensaje de otro jugador con Tempo Suite
	-----------------------------------------------------------------------
	UnitInParty = function(n) return n == "Luis" end
	M.fire("CHAT_MSG_ADDON", "TempoSuite1", "R|0|60|35|12", "PARTY", "Luis-Reino")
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
	check(GA:ExportWeights(spec):find("^%( TempoSuite: v1:"), "GearAdvisor: exporta sus pesos")
	-- puntuación de equipo propia (valor y color de la calidad)
	local v, il, _, ql = GA.Score.Item(E.link(2000))
	local tv, til, ready, tq = GA.Score.Unit("player")
	check(v > 0 and il > 0 and ql and tv > 0 and til > 0 and ready and tq >= 0, "GearAdvisor: puntuación del objeto y del equipo (" .. v .. ", " .. tv .. ")")
	check(GA.Score.Text(tv, tq):find("^|cff%x%x%x%x%x%x"), "GearAdvisor: puntuación con el color de la calidad")
	-- comparar
	SlashCmdList["GEARADVISOR"]("comparar " .. E.link(2000))
	local cw = _G.TempoSuiteCompare
	check(cw and cw:IsShown(), "GearAdvisor: ventana de comparar")
	local rows = 0
	for _, r in ipairs(cw and cw.rows or {}) do if r[1]:IsShown() then rows = rows + 1 end end
	check(rows >= 2 and cw.right.link ~= nil, "GearAdvisor: comparar muestra estadística por estadística (" .. rows .. ")")
	check(cw.total:GetText() and cw.total:GetText():find("Puntuación"), "GearAdvisor: comparar muestra la puntuación")
	cw:Hide()
	E.bags[0].items[5], E.bags[0].items[6], E.bags[0].items[7] = nil, nil, nil
end

---------------------------------------------------------------------------
-- Guías: filtros, todas las guías incluidas y el recorrido de una guía de prueba
---------------------------------------------------------------------------
if TS.Guide and TS.Guide.Register and TS:IsActive("GUIDE") then
	local G = TS.Guide
	-- filtros (personaje del simulador: humana paladín de la Alianza, nivel 20)
	check(G.Applies("Human Paladin") and G.Applies("Orc/Human") and not G.Applies("!Human")
		and G.Applies("!Orc !Troll") and not G.Applies("Orc Warrior/Troll Warrior")
		and G.Applies("(Orc/Human) !Warrior") and not G.Applies("!(Human/Orc)") and G.Applies("Alliance 20")
		and not G.Applies("Horde") and G.Applies(nil), "guías: filtros de clase/raza/facción/nivel")
	-- todas las guías incluidas se leen y se evalúan sin errores
	local nGuides, nSteps, bad = 0, 0, nil
	for _, h in ipairs(G.list) do
		local ok, err = pcall(G.Parser.Parse, h)
		if not ok then bad = bad or (h.key .. ": " .. tostring(err)) else
			nGuides = nGuides + 1
			nSteps = nSteps + #h.steps
			if #h.steps == 0 then bad = bad or (h.key .. ": sin pasos") end
			local saveA, saveS = G.active, G.state
			G.active, G.state = h, { pos = 1, done = {}, skip = {}, sticky = {} }
			for _, st in ipairs(h.steps) do
				for j, el in ipairs(st.elements) do el.index = j end
				local ok2, e2 = pcall(G.StepApplies, G, st)
				if not ok2 then bad = bad or (h.key .. " paso " .. st.index .. ": " .. tostring(e2)) end
				for _, el in ipairs(st.elements) do
					local ok3, e3 = pcall(G.ElDone, el)
					if ok3 and G.Window then ok3, e3 = pcall(G.Window.ElementText, el) end
					if not ok3 then bad = bad or (h.key .. " ." .. el.cmd .. ": " .. tostring(e3)) end
				end
				for _, el in ipairs(st.elements) do
					if el.cmd == "goto" and not G.ResolvePoint(el.args[1], el.args[2], el.args[3]) and not el.args[1]:find("/") then
						bad = bad or (h.key .. ": zona desconocida " .. tostring(el.args[1]))
					end
				end
			end
			G.active, G.state = saveA, saveS
			if h ~= G.active then G.Parser.Release(h) end
		end
	end
	if #G.list > 0 then
		check(bad == nil, "guías: todas se leen sin errores (" .. tostring(bad) .. ")")
		out(string.format("  guías: %d guías, %d pasos", nGuides, nSteps))
	end
	if flavor == "VANILLA" or flavor == "TBC" or flavor == "FOREVER" or flavor == "LEGACY" then
		check(G.count > 0, "guías: incluidas para esta versión (" .. G.count .. ")")
		-- solo se guardan las de tu facción, raza y clase
		local other = 0
		for _, h in ipairs(G.list) do
			for _, f in ipairs(h.filters) do if not f:find("%d") and not G.Applies(f) then other = other + 1 end end
		end
		check(other == 0, "guías: solo se guardan las de tu personaje (" .. other .. " de más)")
		-- todas las guías (también las de otras clases) se descomprimen y se leen igual que antes
		local seen, steps, bad2 = 0, 0, nil
		local realAdd = G.Add
		G.Add = function(_, header, packed)
			seen = seen + 1
			local h = G.ParseHeader(header)
			h.packed = packed
			local ok, err = pcall(G.Parser.Parse, h)
			if ok then steps = steps + #h.steps else bad2 = bad2 or tostring(err) end
		end
		for _, f in ipairs(files) do
			if f:find("Guides/Content/", 1, true) then
				local chunk = loadfile(f)
				if chunk then pcall(chunk, "TempoSuite", TS) end
			end
		end
		G.Add = realAdd
		local EXPECT = { VANILLA = { 50, 6756 }, LEGACY = { 50, 6756 }, TBC = { 132, 20455 }, FOREVER = { 34, 4902 } }
		local ex = EXPECT[flavor]
		check(bad2 == nil and seen == ex[1] and steps == ex[2], string.format("guías: todas se descomprimen (%d guías, %d pasos; %s)", seen, steps, tostring(bad2)))
		-- progreso guardado con una clave antigua (otro nombre de grupo): se encuentra la guía
		local h1 = G.list[1]
		check(h1 and G:ResolveKey("Antiguo " .. h1.key) == h1.key and G:ResolveKey(h1.key) == h1.key, "guías: claves antiguas del progreso")
	end

	-- guía de prueba
	G:Register([[
<< Alliance
#name 1-5 Prueba
#group Pruebas Tempo
#next 5-6 Prueba
step
    .goto Elwynn Forest,40.00,50.00
    .accept 101 >>Acepta los lobos
step << Orc
    .accept 555 >>Solo para orcos
step
    #optional
    .turnin 777 >>Opcional: misión que no tienes
step
    #completewith next
    +Mata lobos por el camino
step
    .goto Elwynn Forest,41.00,51.00,10
    >>Ve al claro
step
    .accept 103 >>Acepta los suministros
step
    .complete 101,1
    .mob Lobo joven
    .use 6948
step
    .money >1
    +Este paso no toca: tienes más de 1 de oro
step
    .isOnQuest 102
    .turnin 102 >>Entrega |c#fel mensaje|r
step
    +Paso que se marca a mano
step
    .xp 25 >>Sube a 25
]])
	G:Register([[
<< Alliance
#name 5-6 Prueba
#group Pruebas Tempo
step
    +Segunda guía
]])
	E.player.x, E.player.y = 0.30, 0.30
	G.db.enabled, G.db.arrow, G.db.autoQuests = true, true, true
	check(G:Load("Pruebas Tempo\\1-5 Prueba", true), "guías: cargar una guía")
	local function idx() local v = G.view return v[#v] and v[#v].index end
	local function first() return G.view[1] and G.view[1].index end
	check(idx() == 5 and first() == 4, "guías: pasos hechos/ajenos/opcionales saltados y 'mientras tanto' visible ("
		.. tostring(first()) .. "," .. tostring(idx()) .. ")")
	local t = TS.QR.Arrow:GetTarget()
	if TS:IsActive("QR") then
		check(t and t.uiMapID == 1429 and math.abs(t.x - 0.41) < 1e-6 and t.source == "guide", "guías: flecha al siguiente punto")
	end
	-- llegar al punto
	E.player.x, E.player.y = 0.41, 0.51
	M.advance(1)
	check(idx() == 6 and first() == 6, "guías: al llegar al punto avanza y se cierra el 'mientras tanto' (" .. tostring(idx()) .. ")")
	-- aceptar la misión de la guía al abrir su ventana
	E.questFrame.id = 103
	E.calls.accept = 0
	M.fire("QUEST_DETAIL")
	check(E.calls.accept == 1, "guías: acepta la misión del paso")
	E.questFrame.id = 101
	M.fire("QUEST_DETAIL")
	check(E.calls.accept == 1, "guías: no acepta misiones que no son del paso")
	table.insert(E.quests, { id = 103, title = "Suministros para la abadía", level = 8, objectives = {} })
	M.fire("QUEST_ACCEPTED", 103)
	M.fire("QUEST_LOG_UPDATE")
	M.advance(1)
	check(idx() == 7, "guías: misión aceptada -> siguiente paso (" .. tostring(idx()) .. ")")
	-- botones de seleccionar y usar
	E.itemCounts[6948] = 1
	G.Window:Refresh()
	local tb, ib = _G.TempoSuiteGuideTarget, _G.TempoSuiteGuideItem
	local mt = tb and tb:GetAttribute("macrotext") or ""
	check(tb and tb:IsShown() and mt:sub(-#"/targetexact Lobo joven") == "/targetexact Lobo joven", "guías: botón de seleccionar al enemigo del paso (" .. mt:gsub("\n", " | ") .. ")")
	-- nombres en inglés en la guía y en tu idioma en el juego: pistas del texto y nombres aprendidos
	do
		local W = G.Window
		local m1 = W.TargetMacro({ { en = "Deathguard Dillinger", hints = { "Dillinger" } } })
		check(m1:find("^/target Dillinger\n") and m1:find("\n/targetexact Deathguard Dillinger$"), "guías: macro con el nombre propio y el de la guía (" .. m1:gsub("\n", " | ") .. ")")
		local oldView = G.view
		G.view = { { index = 999, tags = {}, notes = { { text = "Habla con |c#fDillinger|r" } },
			elements = { { cmd = "target", raw = "+Deathguard Dillinger", args = {} } } } }
		E.units.mouseover = { name = "Guardia de la Muerte Dillinger", guid = "Creature-0-1-2-3-4-5", level = 30 }
		W.LearnFromUnit("mouseover")
		E.units.mouseover = nil
		local loc = GetLocale()
		check(G.db.names[loc] and G.db.names[loc]["Deathguard Dillinger"] == "Guardia de la Muerte Dillinger", "guías: aprende el nombre en tu idioma")
		local names = W.StepTargets()
		local m2 = W.TargetMacro(names)
		check(names[1].en == "Deathguard Dillinger" and m2:find("\n/targetexact Guardia de la Muerte Dillinger$"), "guías: quita el + y usa el nombre aprendido (" .. m2:gsub("\n", " | ") .. ")")
		G.view = oldView
		G.db.names[loc] = nil
		W:UpdateSecure()
	end
	check(ib and ib:IsShown() and ib:GetAttribute("item") == "item:6948", "guías: botón para usar el objeto del paso")
	check(_G.TempoSuiteGuide and _G.TempoSuiteGuide:IsShown(), "guías: ventana visible")
	-- en combate no se tocan los botones protegidos
	E.combat = true
	E.itemCounts[6948] = 0
	G.Window:Refresh()
	check(ib:IsShown(), "guías: en combate los botones no cambian")
	E.combat = false
	M.fire("PLAYER_REGEN_ENABLED")
	check(not ib:IsShown(), "guías: al salir de combate se actualizan")
	-- completar el objetivo
	E.completeQuest(101)
	M.fire("QUEST_LOG_UPDATE")
	M.advance(1)
	check(idx() == 9, "guías: objetivo hecho -> salta el paso que no toca (dinero) -> entrega (" .. tostring(idx()) .. ")")
	-- entregar la misión de la guía
	E.questFrame.id, E.questFrame.choices = 102, {}
	E.calls.complete, E.pickedReward = 0, nil
	M.fire("QUEST_PROGRESS")
	M.fire("QUEST_COMPLETE")
	check(E.calls.complete == 1 and E.pickedReward == 0, "guías: entrega la misión del paso")
	E.turnedIn[102] = true
	for i, q in ipairs(E.quests) do if q.id == 102 then table.remove(E.quests, i) break end end
	M.fire("QUEST_TURNED_IN", 102, 100, 0)
	M.fire("QUEST_LOG_UPDATE")
	M.advance(1)
	check(idx() == 10 and G:StepManual(G.view[#G.view]), "guías: paso manual (" .. tostring(idx()) .. ")")
	-- coordenadas del mundo de las guías: primero Y (este-oeste) y luego X (norte-sur).
	-- Mapa de prueba 9999: arriba X=2200, abajo X=1400, izquierda Y=-3900, derecha Y=-4700
	do
		local CM = _G.C_Map
		local oldF = CM.GetWorldPosFromMapPos
		CM.GetWorldPosFromMapPos = function(id, v)
			if id == 9999 then return 1, _G.CreateVector2D(2200 - 800 * v.y, -3900 - 800 * v.x) end
			return oldF(id, v)
		end
		local m, x, y = G.ResolvePoint("9999/1", "-4125.79", "1920.10")
		check(m == 9999 and math.abs(x - 0.2822) < 0.001 and math.abs(y - 0.3499) < 0.001,
			"guías: coordenadas del mundo -> mapa (" .. tostring(x) .. ", " .. tostring(y) .. ")")
		local wx, wy = G.MapToWorld(9999, x, y)
		check(math.abs(wx - 1920.10) < 0.01 and math.abs(wy + 4125.79) < 0.01, "guías: mapa -> mundo")
		CM.GetWorldPosFromMapPos = oldF
	end
	-- volver a un paso ya hecho: se queda a la vista hasta marcarlo o saltarlo
	do
		local before = idx()
		local list = G:StepList()
		G:GoTo(list[1].index)
		check(idx() == list[1].index, "guías: ir a un paso ya hecho no salta solo (" .. tostring(idx()) .. ")")
		G:Skip()
		check(idx() == before, "guías: al saltarlo vuelve a donde ibas (" .. tostring(idx()) .. " / " .. before .. ")")
		G:Reset()
		check(idx() == list[1].index, "guías: reiniciar empieza en el primer paso (" .. tostring(idx()) .. ")")
		G:Skip()
		check(idx() and idx() > list[1].index, "guías: tras reiniciar, > avanza (" .. tostring(idx()) .. ")")
		G:GoTo(before)
		-- sin saltar pasos ya hechos: > va al siguiente aunque esté hecho
		G.db.autoSkip = false
		G:Reset()
		G:Skip()
		check(idx() and idx() > list[1].index and idx() < before, "guías: sin saltar los ya hechos, > va paso a paso (" .. tostring(idx()) .. ")")
		G.db.autoSkip = true
		G:GoTo(before)
	end
	-- números de paso en el minimapa (desde un paso con punto)
	do
		local before, gi = idx(), nil
		for i, s in ipairs(G.active.steps) do
			for _, el in ipairs(s.elements) do if el.cmd == "goto" and G:StaticApplies(s) then gi = gi or i end end
		end
		G:GoTo(gi)
		G.Pins:Refresh()
		local layer = _G.TempoSuiteGuideMinimapPins
		local shown, label = 0, nil
		if layer then
			for _, c in ipairs({ layer:GetChildren() }) do
				if c:IsShown() then shown = shown + 1 label = label or (c.pin and c.pin.label) end
			end
		end
		check(layer and shown > 0 and label, "guías: números de paso en el minimapa (" .. shown .. ", " .. tostring(label) .. ")")
		G:GoTo(before)
	end
	-- importar una guía pegada (archivo .lua entero, con "||" del cuadro de texto y colores con nombre)
	do
		local before = G.active.key
		local raw = 'local _, addon = ...\nSomeAddon.RegisterGuide("Marca Pruebas 1-5", [[\n#name 1-2 Importada\n#group MarcaXP Pruebas\n<< Alliance\nstep\n    .goto Elwynn Forest,40.00,50.00\n    >>Habla con ||cRXP_FRIENDLY_Marshal||r\n    .accept 101\n]])\n'
		local n, mine, first = G.Import:Import(raw)
		local h = first and G.guides[first]
		check(n == 1 and mine == 1 and h and h.group == "Pruebas", "guías: importar una guía pegada (" .. tostring(first) .. ")")
		check(G.db.imported[first] and G.db.imported[first]:find("|c#fMarshal|r", 1, true), "guías: importada guardada y con los colores de la suite")
		G.Import:Open()
		check(_G.TempoSuiteGuideImport and _G.TempoSuiteGuideImport:IsShown(), "guías: ventana de importar")
		_G.TempoSuiteGuideImport:Hide()
		G.Import:Clear()
		check(not G.guides[first] and G.Import:Count() == 0, "guías: borrar las importadas")
		check(G.active and G.active.key == before, "guías: importar no cambia la guía en curso")
	end
	-- lista de pasos debajo de la ventana
	do
		local L = _G.TempoSuiteGuideList
		local list, ord = G:StepList()
		local pos = G:ProgressInfo()
		check(L and L:IsShown() and #list > 0 and #list <= #G.active.steps, "guías: lista de pasos visible (" .. #list .. " pasos)")
		check(ord[G.view[#G.view].index] == pos, "guías: el número del paso coincide con la lista (" .. tostring(pos) .. ")")
	end
	-- textos con colores de la guía
	local ttext = G.Window.ElementText(G.active.steps[9].elements[2])
	check(ttext and ttext:find("|cffffd75e") and not ttext:find("|c#", 1, true), "guías: colores del texto con la paleta de la suite")
	-- marcar a mano, atrás y saltar
	G:Complete(G.view[#G.view])
	check(idx() == 11, "guías: marcar a mano")
	G:Back()
	check(idx() == 10, "guías: paso anterior (" .. tostring(idx()) .. ")")
	G:Skip()
	check(idx() == 11, "guías: saltar paso")
	-- terminar y pasar a la siguiente guía
	G:Skip()
	M.advance(2)
	check(G.active and G.active.name == "5-6 Prueba", "guías: al acabar carga la siguiente (" .. tostring(G.active and G.active.name) .. ")")
	-- el progreso se guarda por personaje
	check(G.char.progress["Pruebas Tempo\\1-5 Prueba"] and G.char.progress["Pruebas Tempo\\1-5 Prueba"].done[5], "guías: progreso guardado")
	G:Unload()
	if TS:IsActive("QR") then check(not TS.QR.Arrow:GetTarget(), "guías: al quitar la guía se quita su flecha") end
end

if os.getenv("GUIDEDBG") then
	local G = TS.Guide
	out("guías registradas: " .. G.count .. " · activa: " .. tostring(G.active and G.active.key))
	for _, s in ipairs(G.view) do
		out(" paso " .. s.index .. (s.tags.completewith and " (mientras)" or ""))
		for _, el in ipairs(s.elements) do out("   ." .. el.cmd .. " " .. el.raw .. " -> " .. tostring(G.ElDone(el)) .. " | " .. tostring(G.Window and G.Window.ElementText(el))) end
	end
end
out(string.format("  carga: código %.0f ms · guías %.0f ms (%.1f MB) · memoria tras cargar %.0f KB",
	perf.code * 1000, perf.guides * 1000, perf.guideBytes / 1048576, perf.mem))
out(string.format("== %s · %s · %s: %d archivos, %d errores, %d comprobaciones fallidas", flavor, scenario, tocName,
	#files, #M.errors, #failures))
for i, e in ipairs(M.errors) do if i <= 25 then out("  ERROR " .. e) end end
for _, f in ipairs(failures) do out("  FALLA " .. f) end
if os.getenv("SIM_VERBOSE") then
	out("  métodos simulados desconocidos: " .. table.concat(unknown, ", "))
	for i = math.max(1, #M.chat - 30), #M.chat do out("  chat: " .. tostring(M.chat[i])) end
end
os.exit((#M.errors == 0 and #failures == 0) and 0 or 1)
