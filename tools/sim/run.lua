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
E.setup(flavor, { questie = (flavor ~= "RETAIL"), standalone = standalone })

local failures = {}
local function check(cond, what)
	if not cond then failures[#failures + 1] = what end
end

---------------------------------------------------------------------------
-- Addons sueltos simulados (escenario conflicto / migración)
---------------------------------------------------------------------------
if scenario == "conflict" or scenario == "migrate" then
	GearAdvisorDB = { lang = "es", minimap = false, customWeights = {}, wish = { [2000] = true } }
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
for _, f in ipairs(files) do
	local chunk, err = loadfile(f)
	if not chunk then
		M.report("SINTAXIS " .. f .. ": " .. tostring(err))
	else
		local ok, e = pcall(chunk, "TempoSuite", ns)
		if not ok then M.report("CARGA " .. f .. ": " .. tostring(e)) end
	end
end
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
	-- Enemigo de misión en una placa de nombre (tooltip moderno o QuestieDB en Classic)
	-----------------------------------------------------------------------
	E.addPlate("nameplate1", { name = "Lobo joven", guid = "Creature-0-1-2-3-299-00001", level = 10, hostile = true,
		tooltip = { { type = 17, leftText = "Los lobos cruzan la frontera", id = 101 }, { type = 8, leftText = "Carne de lobo dura: 3/8" } } })
	M.advance(2)
	local res = TS.QR.Plates and TS.QR.Plates.results.nameplate1
	check(res and res[1] and res[1].kind == "loot" and res[1].count == 5, "icono de botín sobre el lobo (" .. tostring(res and res[1] and res[1].kind) .. " " .. tostring(res and res[1] and res[1].count) .. ")")
	TS.QR.Arrow:SetTarget(1429, 0.41, 0.51, "Alguacil Dughan", 101)
	M.advance(2)
	check(st.mob and st.mob.name == "Lobo joven", "Tempo ve el lobo en la ruta")
	M.fire("NAME_PLATE_UNIT_REMOVED", "nameplate1")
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
	-- Ventana de enemigos de la zona: todos los de tus misiones, élites/raros/únicos primero
	if not TS.QR.Database.ready then
		TS.QR.Hunt:Update()
		check(not _G.QuestRadarHunt:IsShown(), "enemigos: sin QuestieDB la ventana no sale vacía")
	else
		local HU = TS.QR.Hunt
		HU:Update()
		local names = {}
		for i, e in ipairs(HU.list) do names[i] = e.name end
		check(#HU.list >= 2 and HU.list[1].name == "Garra Gris" and HU.list[1].special,
			"enemigos: lista con el raro primero (" .. table.concat(names, ", ") .. ")")
		local b1, b2 = _G.QuestRadarHuntButton1, _G.QuestRadarHuntButton2
		check(_G.QuestRadarHunt:IsShown() and b1:IsShown() and b2:IsShown(), "enemigos: ventana visible con una fila por enemigo")
		check(b2:GetAttribute("macrotext") == "/targetexact Lobo joven", "enemigos: botón con macro de buscar (" .. tostring(b2:GetAttribute("macrotext")) .. ")")
		-- no está cerca
		b2:GetScript("PostClick")(b2, "LeftButton")
		check(b2.status:GetText() == "No está cerca", "enemigos: avisa si no está cerca")
		-- encontrado: solo se selecciona (sin calavera ni icono grande por defecto)
		E.units.target = E.units.nameplate1
		M.advance(1)
		b2.lastPost = nil
		b2:GetScript("PostClick")(b2, "LeftButton")
		check(b2.status:GetText() == "Seleccionado" and E.raidMarks.target == nil, "enemigos: solo lo selecciona, sin calavera")
		local pl = E.plates.nameplate1
		check(not (pl and pl.QuestRadarHuntMark), "enemigos: sin icono llamativo encima")
		-- calavera si se activa en las opciones
		TS.QR.db.hunt.mark = true
		b2.lastPost = nil
		b2:GetScript("PostClick")(b2, "LeftButton")
		b2.lastPost = nil
		b2:GetScript("PostClick")(b2, "LeftButton")
		check(E.raidMarks.target == 8, "enemigos: con la opción, calavera (y no se quita al repetir)")
		TS.QR.db.hunt.mark = false
		E.units.target = nil
		-- solo misiones de esta zona: una misión de otra zona no sale
		local DBm = TS.QR.Database
		local origQuest = DBm.Quest
		local origA2U = DBm.AreaToUi
		DBm.Quest = function(self, id, field) if field == "zoneOrSort" then return 14 end return origQuest(self, id, field) end
		DBm.AreaToUi = function(self, area) if area == 14 then return 1411 end return origA2U(self, area) end
		HU:Update()
		check(#HU.list == 0 and not _G.QuestRadarHunt:IsShown(), "enemigos: solo las misiones de la zona en la que estás")
		DBm.Quest, DBm.AreaToUi = origQuest, origA2U
		HU:Update()
		check(#HU.list > 0, "enemigos: las misiones de esta zona sí salen")
		-- en combate: ni moverla ni mostrar/ocultar (el juego lo bloquearía)
		E.combat = true
		local moved = false
		local origStart = _G.QuestRadarHunt.StartMoving
		_G.QuestRadarHunt.StartMoving = function() moved = true end
		_G.QuestRadarHunt:GetScript("OnDragStart")(_G.QuestRadarHunt)
		check(not moved, "enemigos: no se mueve en combate")
		_G.QuestRadarHunt.StartMoving = origStart
		local shown = _G.QuestRadarHunt:IsShown()
		HU:Toggle()
		M.advance(1)
		check(_G.QuestRadarHunt:IsShown() == shown, "enemigos: en combate no se oculta (se hace al salir)")
		E.combat = false
		M.fire("PLAYER_REGEN_ENABLED")
		check(not _G.QuestRadarHunt:IsShown(), "enemigos: al salir de combate se aplica")
		HU:Toggle()
		M.advance(1)
		E.combat = true
		HU:Update()
		check(HU.list[1] ~= nil, "enemigos: en combate se mantiene la lista")
		E.combat = false
		M.fire("PLAYER_REGEN_ENABLED")
	end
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
	-- Mapa del mundo (M) con QuestieDB: notas y zonas de los objetivos al abrirlo
	if TS.QR.Database.ready then
		E.brokenPins = (flavor == "LEGACY") -- plan B: chinchetas propias si el mapa no acepta las nuestras
		WorldMapFrame:Hide()
		WorldMapFrame:Show()
		M.advance(1)
		local pins = 0
		for _, p in ipairs(WorldMapFrame.pins) do if p:IsShown() and p.note then pins = pins + 1 end end
		local overlay = 0
		local areas = 0
		for _, c in ipairs(WorldMapFrame.canvas.__children) do
			for _, t in ipairs(c.__children) do
				if t.note and t:IsShown() then overlay = overlay + 1 end
				if t.__tex and (t.__tex:find("areafill") or t.__tex:find("ring")) and t:IsShown() then areas = areas + 1 end
			end
		end
		check(pins + overlay > 0, "mapa del mundo: notas visibles al abrirlo (" .. pins .. " chinchetas, " .. overlay .. " propias)")
		if flavor == "LEGACY" then check(overlay > 0, "mapa del mundo: plan B con chinchetas propias") end
		check(areas == 0, "mapa del mundo: por defecto solo iconos, sin zonas (" .. areas .. ")")
		out("  mapa: " .. pins .. " chinchetas, " .. overlay .. " propias, " .. areas .. " capas de zona")
		-- con la opción "Todas" vuelven las zonas propias (Classic, sin zonas del juego)
		TS.QR.db.minimap.worldMapMode = "ALL"
		WorldMapFrame:Hide()
		WorldMapFrame:Show()
		M.advance(1)
		areas = 0
		for _, c in ipairs(WorldMapFrame.canvas.__children) do
			for _, t in ipairs(c.__children) do
				if t.__tex and (t.__tex:find("areafill") or t.__tex:find("ring")) and t:IsShown() then areas = areas + 1 end
			end
		end
		if not E.P.modernLog then check(areas > 0, "mapa del mundo: zonas con la opción Todas (" .. areas .. ")") end
		TS.QR.db.minimap.worldMapMode = "NONE"
		-- iconos por encima de las zonas de misión del juego (si no, se ven borrosos)
		local low = 0
		for _, p in ipairs(WorldMapFrame.pins) do
			if p:IsShown() and p.note and p:GetFrameLevel() <= E.pinLevels.PIN_FRAME_LEVEL_QUEST_BLOB then low = low + 1 end
		end
		if pins > 0 then check(low == 0, "mapa del mundo: iconos por encima de las zonas del juego (" .. low .. " debajo)") end
		-- al enfocar una misión, en el mapa del mundo nada se transparenta
		TS.QR.focusQuest = 101
		WorldMapFrame:Hide()
		WorldMapFrame:Show()
		M.advance(1)
		local faded = 0
		for _, p in ipairs(WorldMapFrame.pins) do if p:IsShown() and p.note and (p:GetAlpha() or 1) < 1 then faded = faded + 1 end end
		for _, c in ipairs(WorldMapFrame.canvas.__children) do
			for _, t in ipairs(c.__children) do if t.note and t:IsShown() and (t:GetAlpha() or 1) < 1 then faded = faded + 1 end end
		end
		check(faded == 0, "mapa del mundo: sin iconos transparentes al enfocar (" .. faded .. ")")
		TS.QR.focusQuest = nil
		-- objetivo con un nombre distinto en el registro (traducción): sigue saliendo en el mapa
		local MN, q = TS.QR.MapNotes, TS.QR.QuestData.quests[101]
		if q and q.objectives[1] then
			local old = q.objectives[1].label
			q.objectives[1].label = "Zzzq nombre distinto"
			q.objectives[2] = { label = "Otra cosa", text = "Otra cosa: 0/1", finished = false }
			MN:Invalidate()
			local d, n = MN:Build(WorldMapFrame:GetMapID()), 0
			for _, note in ipairs(d and d.notes or {}) do if note.questSet[101] then n = n + 1 end end
			check(n > 0, "mapa del mundo: objetivos aunque el nombre no coincida (" .. n .. ")")
			q.objectives[1].label, q.objectives[2] = old, nil
			MN:Invalidate()
		end
		WorldMapFrame:Hide()
		-- minimapa: no más del máximo y sin iconos encima unos de otros
		local shown = {}
		for _, c in ipairs(_G.QuestRadarMinimapIcons and _G.QuestRadarMinimapIcons.__children or {}) do
			if c:IsShown() and c.__points[1] then shown[#shown + 1] = c.__points[#c.__points] end
		end
		local overlap = false
		for i = 1, #shown do for j = i + 1, #shown do
			local a, b = shown[i], shown[j]
			if a[4] and b[4] and (a[4] - b[4]) ^ 2 + (a[5] - b[5]) ^ 2 < 4 then overlap = true end
		end end
		check(#shown <= TS.QR.db.mapNotes.maxMinimap + 5 and not overlap, "minimapa: iconos sin amontonar (" .. #shown .. ")")
		-- zonas del minimapa con QuestieDB donde el juego no da zona (Classic)
		local zones = 0
		for _, t in ipairs(_G.QuestRadarMinimapAreas and _G.QuestRadarMinimapAreas.__children or {}) do
			if t.__tex and t.__tex:find("areafill") and t:IsShown() then zones = zones + 1 end
		end
		if not E.P.modernLog then check(zones > 0, "minimapa: zonas de los objetivos en Classic (" .. zones .. ")") end
		out("  minimapa: " .. zones .. " zonas")
		out("  minimapa: " .. #shown .. " iconos")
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
	for _, page in ipairs({ "plates", "objects", "minimap", "mapnotes", "tracker", "toasts", "party", "auto", "version" }) do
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
	-- escala visible de Pawn (si está instalado)
	_G.PawnIsInitialized = true
	_G.PawnGetAllScalesEx = function() return { { Name = "Oculta", IsVisible = false }, { Name = "X", LocalizedName = "Mi escala", IsVisible = true } } end
	_G.PawnGetScaleTag = function(n) return '( Pawn: v1: "' .. n .. '": Class=Paladin, Strength=2.5, Stamina=1 )' end
	local spec = GA:DetectSpec()
	GA.db.pawnSynced = nil
	if GA.db.customWeights[GA.FLAVOR] then GA.db.customWeights[GA.FLAVOR][spec] = nil end
	GA.PawnLink:Sync(false)
	local cw = GA.db.customWeights[GA.FLAVOR] and GA.db.customWeights[GA.FLAVOR][spec]
	check(cw and cw.STR == 2.5 and cw.STA == 1, "GearAdvisor: usa la escala visible de Pawn")
	GA.PawnLink:Clear()
	GA:ImportWeights("Strength=9", spec)
	check(GA.PawnLink:Sync(false) == false and GA.db.customWeights[GA.FLAVOR][spec].STR == 9, "GearAdvisor: no pisa tus pesos a mano")
	GA:ClearCustomWeights(spec)
	_G.PawnIsInitialized, _G.PawnGetAllScalesEx, _G.PawnGetScaleTag = nil, nil, nil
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
    .turnin 102 >>Entrega |cRXP_FRIENDLY_el mensaje|r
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
	check(tb and tb:IsShown() and tb:GetAttribute("macrotext") == "/targetexact Lobo joven", "guías: botón de seleccionar al enemigo del paso")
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
	-- textos con colores de la guía
	local ttext = G.Window.ElementText(G.active.steps[9].elements[2])
	check(ttext and ttext:find("|cffffd75e") and not ttext:find("RXP"), "guías: colores del texto con la paleta de la suite")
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
out(string.format("== %s · %s · %s: %d archivos, %d errores, %d comprobaciones fallidas", flavor, scenario, tocName,
	#files, #M.errors, #failures))
for i, e in ipairs(M.errors) do if i <= 25 then out("  ERROR " .. e) end end
for _, f in ipairs(failures) do out("  FALLA " .. f) end
if os.getenv("SIM_VERBOSE") then
	out("  métodos simulados desconocidos: " .. table.concat(unknown, ", "))
	for i = math.max(1, #M.chat - 30), #M.chat do out("  chat: " .. tostring(M.chat[i])) end
end
os.exit((#M.errors == 0 and #failures == 0) and 0 or 1)
