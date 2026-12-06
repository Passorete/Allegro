-- Tempo Suite - Core/Data.lua
-- Recogida de datos para mejorar la suite. Apunta, solo en tu ordenador (TempoSuiteDB.datos), lo que
-- sirve para afinar el addon: qué equipo te pones frente a lo que te recomendamos, el botín, las
-- misiones y la recompensa que eliges, mazmorras, subidas de nivel, combates por nivel, líneas de
-- objetos que no entendemos, datos que nos faltan, errores y rendimiento, y tus notas.
-- Nada sale del juego solo: la página "Datos" (o /tempo datos) te da un bloque de texto para copiar y
-- pegar a mano. tools/ingest.py lo lee.
local _, TS = ...
local API = TS.API

local D = { VERSION = 1 }
TS.Data = D

local MAX_EVENTS = 1200   -- apuntes en la lista (los más viejos se van)
local MAX_LINES = 300     -- líneas de objetos distintas
local MAX_MISSES = 300    -- datos que faltan distintos
D.MAX_EVENTS = MAX_EVENTS

-- Categorías: clave -> título (en el orden en que se exportan)
D.CATS = {
	{ "pj", "Personaje" }, { "equipo", "Cambios de equipo" }, { "botin", "Botín" }, { "mision", "Misiones" },
	{ "mazmorra", "Mazmorras" }, { "nivel", "Subidas de nivel" }, { "combate", "Combates por nivel" },
	{ "linea", "Líneas de objetos sin entender" }, { "falta", "Datos que faltan" }, { "nota", "Tus notas" },
	{ "error", "Errores" }, { "rendimiento", "Rendimiento" },
}
D.CAT_TITLE = {}
for _, c in ipairs(D.CATS) do D.CAT_TITLE[c[1]] = c[2] end

local function now() return (time and time()) or 0 end

function D:DB()
	local db = TS.db
	if not db then return nil end
	if type(db.datos) ~= "table" then db.datos = {} end
	local d = db.datos
	if d.on == nil then d.on = true end
	if type(d.cats) ~= "table" then d.cats = {} end
	if type(d.events) ~= "table" then d.events = {} end
	if type(d.lines) ~= "table" then d.lines = {} end
	if type(d.misses) ~= "table" then d.misses = {} end
	if type(d.combat) ~= "table" then d.combat = {} end
	d.v = D.VERSION
	return d
end

function D:Enabled(cat)
	local d = self:DB()
	if not (d and d.on) then return false end
	return not cat or d.cats[cat] ~= false
end

local function charKey()
	local name = API.Clean(API.Call(_G.UnitName, "player")) or "?"
	local realm = _G.GetRealmName and API.Clean(API.Call(_G.GetRealmName)) or ""
	return realm ~= "" and (name .. "-" .. realm) or name
end
D.CharKey = charKey

-- Apunta un suceso: cat = categoría, f = tabla de campos (texto o número)
-- número de orden: "lo nuevo" se decide por él, no por la hora (dos apuntes en el mismo segundo que
-- la exportación no se pierden ni se repiten)
local function nextSeq(d)
	d.seq = (tonumber(d.seq) or 0) + 1
	return d.seq
end

-- force: lo pide el jugador a mano (una nota), se guarda aunque la recogida esté apagada
function D:Add(cat, f, force)
	local d = self:DB()
	if not d or (not force and not self:Enabled(cat)) then return end
	f = f or {}
	f.c, f.t, f.pj, f.s = cat, now(), f.pj or charKey(), nextSeq(d)
	local list = d.events
	list[#list + 1] = f
	local extra = #list - MAX_EVENTS
	if extra > 0 then
		for _ = 1, extra do table.remove(list, 1) end
	end
	return f
end

-- Una cosa que falta (sin repetir: cuenta las veces)
function D:Miss(kind, key, detail)
	if not self:Enabled("falta") then return end
	local d = self:DB()
	local k = tostring(kind) .. ":" .. tostring(key)
	local e = d.misses[k]
	if e then
		e.n = e.n + 1
		e.last, e.s = now(), nextSeq(d)
		return
	end
	local count = 0
	for _ in pairs(d.misses) do count = count + 1 end
	if count >= MAX_MISSES then return end
	d.misses[k] = { kind = tostring(kind), key = tostring(key), detail = detail and tostring(detail):sub(1, 200) or nil,
		n = 1, first = now(), last = now(), zone = D.ZoneText(), version = TS.VERSION, s = nextSeq(d) }
end

-- Línea del texto de un objeto que no sabemos leer
function D:Line(kind, text, itemID)
	if not self:Enabled("linea") then return end
	local d = self:DB()
	text = tostring(text or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
	if text == "" then return end
	local e = d.lines[text]
	if e then
		e.n = e.n + 1
		return
	end
	local count = 0
	for _ in pairs(d.lines) do count = count + 1 end
	if count >= MAX_LINES then return end
	d.lines[text] = { kind = kind, id = itemID, n = 1, first = now(), s = nextSeq(d) }
end

-- Líneas con números que no son estadísticas (durabilidad, daño, velocidad, nivel...): no se apuntan
local NOT_STAT
local function notStat(text)
	if not NOT_STAT then
		NOT_STAT = {}
		for _, g in ipairs({ "DURABILITY_TEMPLATE", "ITEM_LEVEL", "ITEM_MIN_LEVEL", "DAMAGE_TEMPLATE", "SINGLE_DAMAGE_TEMPLATE",
			"DAMAGE_TEMPLATE_WITH_SCHOOL", "PLUS_DAMAGE_TEMPLATE", "WEAPON_SPEED", "ITEM_UNIQUE_MULTIPLE", "ITEM_SET_NAME",
			"ITEM_SPELL_CHARGES", "ITEM_COOLDOWN_TIME", "ITEM_REQ_SKILL", "ITEM_REQ_REPUTATION", "ITEM_DURATION_DAYS",
			"ITEM_DURATION_HOURS", "ITEM_DURATION_MIN", "ITEM_DURATION_SEC", "ITEM_CREATED_BY", "ITEM_WRAPPED_BY",
			"ITEM_SOCKETABLE", "ITEM_UPGRADE_TOOLTIP_FORMAT", "ITEM_CONTAINER_TEXT_SLOTS", "CONTAINER_SLOTS" }) do
			local f = _G[g]
			if type(f) == "string" and f ~= "" then
				local pat = f:gsub("([%(%)%.%+%-%*%?%[%]%^%$])", "%%%1"):gsub("%%%d?%%?%$?[sd]", ".-"):gsub("%%%%%.%d?f", ".-")
				NOT_STAT[#NOT_STAT + 1] = "^" .. pat .. "$"
			end
		end
		for _, p in ipairs({ "^%d+ %- %d+", "^%(", "^\"", "[Vv]elocidad %d", "[Ss]peed %d", "[Dd]urabilid", "[Dd]urability",
			"^[Nn]ivel", "^[Rr]equiere", "^[Rr]equires", "^[Ii]tem [Ll]evel", "^%d+ [Rr]anuras?", "^%d+ [Ss]lot" }) do
			NOT_STAT[#NOT_STAT + 1] = p
		end
	end
	for _, p in ipairs(NOT_STAT) do
		if text:find(p) then return true end
	end
	return false
end

-- GearAdvisor avisa aquí de cada línea con números que no ha sabido leer
local function noteUnparsed(kind, text, link)
	if not D:Enabled("linea") or type(text) ~= "string" or API.IsSecret(text) then return end
	if kind ~= "equipar" and notStat(text) then return end
	D:Line(kind, text, type(link) == "string" and tonumber(link:match("item:(%d+)")) or nil)
end
if TS.GA then TS.GA.NoteUnparsed = function(...) pcall(noteUnparsed, ...) end end

---------------------------------------------------------------------------
-- Contexto: dónde estás y qué haces
---------------------------------------------------------------------------
function D.ZoneText()
	local z = API.Clean(API.Call(_G.GetRealZoneText)) or ""
	local s = API.Clean(API.Call(_G.GetSubZoneText)) or ""
	if s ~= "" and s ~= z then return z .. " / " .. s end
	return z
end

function D.Position()
	local map, x, y = API.PlayerMapPosition()
	if x and y then return ("%.1f %.1f"):format(x * 100, y * 100), map end
	return nil, map
end

local function itemText(link)
	if type(link) ~= "string" then return nil end
	local id = tonumber(link:match("item:(%d+)"))
	local name = link:match("%[(.-)%]")
	local gapi = TS.GA and TS.GA.API
	local ilvl = gapi and gapi.GetItemLevel and API.Call(gapi.GetItemLevel, link)
	return ("%s(%s%s)"):format(name or "?", id or "?", ilvl and ilvl > 0 and (" il" .. ilvl) or "")
end
D.ItemText = itemText

local function GA() return TS:IsActive("GA") and TS.GA or nil end

local function context()
	local ga = GA()
	if not (ga and ga.GetContext) then return nil, nil end
	local ok, ctx = pcall(ga.GetContext, ga)
	if ok then return ctx, ga end
	return nil, ga
end

local function scoreOf(link, slot)
	local ctx, ga = context()
	if not (ctx and link) then return nil end
	local data = ga:GetItemData(link)
	if not data then return nil end
	local ok, s = pcall(ga.ScoreItem, ga, data, ctx, { slot = slot })
	return ok and s or nil
end

local function pctText(a, b)
	if not (a and b) or b <= 0 then return nil end
	return ("%+.1f%%"):format((a - b) / b * 100)
end

---------------------------------------------------------------------------
-- Instantánea del personaje
---------------------------------------------------------------------------
local SLOTS = { 1, 2, 3, 15, 5, 9, 10, 6, 7, 8, 11, 12, 13, 14, 16, 17, 18 }

function D:Snapshot(reason)
	if not self:Enabled("pj") then return end
	local f = { motivo = reason }
	f.nivel = API.UnitLevel("player")
	local _, class = API.Call(_G.UnitClass, "player")
	local _, race = API.Call(_G.UnitRace, "player")
	f.clase, f.raza = class, race
	local ctx, ga = context()
	if ctx then
		f.spec = ctx.specKey
		if ga.ComputeGrade then
			local ok, g = pcall(ga.ComputeGrade, ga, ctx)
			if ok and g then
				f.nota = g.nota and ("%.1f"):format(g.nota)
				f.ilvl = g.avgIlvl and ("%.1f"):format(g.avgIlvl)
			end
		end
		local top = {}
		for k, v in pairs(ctx.weights or {}) do top[#top + 1] = { k, v } end
		table.sort(top, function(a, b) return a[2] > b[2] end)
		local parts = {}
		for i = 1, math.min(8, #top) do parts[i] = ("%s=%.3g"):format(top[i][1], top[i][2]) end
		f.pesos = table.concat(parts, " ")
	end
	local items = {}
	for _, slot in ipairs(SLOTS) do
		local link = API.Call(_G.GetInventoryItemLink, "player", slot)
		if link then items[#items + 1] = slot .. ":" .. (itemText(link) or "?") end
	end
	f.equipo = table.concat(items, " ; ")
	f.zona = D.ZoneText()
	local P = TS.Tempo and TS.Tempo.Progress
	local x = P and P.XP and select(2, pcall(P.XP, P))
	if type(x) == "table" and x.perHour then f.xph = math.floor(x.perHour) end
	self:Add("pj", f)
end

---------------------------------------------------------------------------
-- Equipo: lo que te pones frente a lo que te recomendamos
---------------------------------------------------------------------------
local equipped = {}
local function readEquipped()
	for _, slot in ipairs(SLOTS) do equipped[slot] = API.Call(_G.GetInventoryItemLink, "player", slot) end
end

local function onEquipChanged(_, slot)
	slot = tonumber(slot)
	if not slot then return end
	local old = equipped[slot]
	local new = API.Call(_G.GetInventoryItemLink, "player", slot)
	equipped[slot] = new
	if old == new or not D:Enabled("equipo") or API.InCombat() then return end
	local so, sn = scoreOf(old, slot), scoreOf(new, slot)
	local f = { ranura = slot, antes = itemText(old) or "vacío", ahora = itemText(new) or "vacío",
		p_antes = so and ("%.1f"):format(so), p_ahora = sn and ("%.1f"):format(sn), cambio = pctText(sn, so) }
	-- te pones algo que puntuamos peor (más de un 1 %): eso nos interesa mucho
	if so and sn and new and old and sn < so * 0.99 then f.aviso = "DESACUERDO" end
	local ctx = context()
	f.spec = ctx and ctx.specKey
	D:Add("equipo", f)
end

---------------------------------------------------------------------------
-- Botín
---------------------------------------------------------------------------
local LOOT_PATTERNS
local function lootPatterns()
	if LOOT_PATTERNS and #LOOT_PATTERNS > 0 then return LOOT_PATTERNS end
	LOOT_PATTERNS = {}
	for _, g in ipairs({ "LOOT_ITEM_SELF", "LOOT_ITEM_SELF_MULTIPLE", "LOOT_ITEM_PUSHED_SELF", "LOOT_ITEM_PUSHED_SELF_MULTIPLE" }) do
		local s = _G[g]
		if type(s) == "string" then
			s = s:gsub("([%(%)%.%+%-%*%?%[%]%^%$])", "%%%1"):gsub("%%%d?%$?s", "(.+)"):gsub("%%%d?%$?d", "%%d+")
			LOOT_PATTERNS[#LOOT_PATTERNS + 1] = "^" .. s
		end
	end
	return LOOT_PATTERNS
end

local function onLoot(_, msg)
	if not D:Enabled("botin") or type(msg) ~= "string" or API.IsSecret(msg) then return end
	local link
	for _, p in ipairs(lootPatterns()) do
		link = msg:match(p)
		if link then break end
	end
	if not link or not link:find("|Hitem:") then return end
	if link:match("|c%x%x(%x%x%x%x%x%x)") == "9d9d9d" then return end -- basura gris: no hace falta
	local f = { objeto = itemText(link), zona = D.ZoneText() }
	local ga = GA()
	if ga and ga.CompareItem then
		local ok, res = pcall(ga.CompareItem, ga, link)
		if ok and res and res.status == "ok" then
			local v = ga.Verdict and ga.Verdict(res)
			f.veredicto = v
			f.cambio = res.pct and ("%+.1f%%"):format(res.pct) or nil
		end
	end
	D:Add("botin", f)
end

---------------------------------------------------------------------------
-- Misiones: cuánto cuestan, qué dan y qué recompensa eliges
---------------------------------------------------------------------------
local accepted = {} -- questID -> { t, title, zone, level }
local pendingChoice

local function onAccepted(questID)
	questID = tonumber(questID)
	if not questID then return end
	local cdb = TS.charDB
	if cdb then
		cdb.datosQuests = cdb.datosQuests or {}
		accepted = cdb.datosQuests
	end
	accepted[questID] = { t = now(), title = API.GetQuestTitle and API.Call(API.GetQuestTitle, questID), zone = D.ZoneText(),
		level = API.UnitLevel("player") }
end

local function onChoice(choice)
	choice = tonumber(choice)
	local n = API.Call(_G.GetNumQuestChoices) or 0
	if n < 2 then pendingChoice = nil return end
	local opts, advised = {}, nil
	local R = TS.Tempo and TS.Tempo.Rewards
	if R and R.Advise then
		local ok, a = pcall(R.Advise, R, n)
		if ok and type(a) == "table" then advised = a.index end
	end
	for i = 1, n do
		local link = API.Call(_G.GetQuestItemLink, "choice", i)
		local txt = itemText(link) or "?"
		local ga = GA()
		if ga and link then
			local ok, res = pcall(ga.CompareItem, ga, link)
			if ok and res and res.status == "ok" and res.pct then txt = txt .. (" %+.1f%%"):format(res.pct) end
		end
		opts[i] = i .. "=" .. txt
	end
	pendingChoice = { elegida = choice, recomendada = advised, opciones = table.concat(opts, " ; "),
		id = API.GetQuestFrameID and API.Call(API.GetQuestFrameID) }
end

local function onTurnedIn(questID, xp, money)
	if not D:Enabled("mision") then return end
	questID = tonumber(questID)
	local a = questID and accepted[questID]
	local f = { id = questID, titulo = a and a.title or (API.GetQuestTitle and API.Call(API.GetQuestTitle, questID)),
		xp = tonumber(xp), dinero = tonumber(money), nivel = API.UnitLevel("player"), zona = D.ZoneText() }
	if a then
		f.minutos = math.floor((now() - (a.t or now())) / 60 + 0.5)
		f.nivel_al_aceptar = a.level
		accepted[questID] = nil
	end
	if pendingChoice and (pendingChoice.id == nil or pendingChoice.id == questID) then
		f.elegida, f.recomendada, f.opciones = pendingChoice.elegida, pendingChoice.recomendada, pendingChoice.opciones
		if f.recomendada and f.elegida and f.recomendada ~= f.elegida then f.aviso = "OTRA_RECOMPENSA" end
	end
	pendingChoice = nil
	D:Add("mision", f)
end

---------------------------------------------------------------------------
-- Mazmorras
---------------------------------------------------------------------------
local run -- mazmorra en curso

local function instanceInfo()
	if not _G.GetInstanceInfo then return nil end
	local name, kind, diff, diffName, _, _, _, id = API.Call(_G.GetInstanceInfo)
	if kind ~= "party" and kind ~= "raid" then return nil end
	return { nombre = API.Clean(name), tipo = kind, dificultad = API.Clean(diffName) or diff, id = id }
end

local REENTRY = 900 -- salir a reparar o vender y volver en menos de 15 min sigue siendo la misma visita
local left, leftAt -- visita interrumpida a la espera de volver
-- (se cierra al pasar el margen, al entrar en otra o al exportar)

local function closeRun(why, at)
	if not run then return end
	local f = run
	run = nil
	f.minutos = math.floor(((at or now()) - f.t0) / 60 + 0.5)
	f.t0 = nil
	f.fin = why
	local empty = #f.bosses == 0 and f.muertes == 0 and f.minutos < 2
	f.jefes = #f.bosses > 0 and table.concat(f.bosses, " ; ") or nil
	f.bosses = nil
	if empty then return end -- entrar y salir en un momento no es una visita
	local DG = TS.DG
	if DG and DG.state and DG.state.route and DG.state.route.step then f.paso = DG.state.route.step end
	D:Add("mazmorra", f)
end

-- cierra la visita interrumpida si ya pasó el margen (o si se pide a la fuerza)
local function settleLeft(force)
	if not left or (not force and now() - leftAt < REENTRY) then return end
	local cur = run
	run, left = left, nil
	closeRun("salida", leftAt)
	run = cur
end

-- al recargar o desconectar dentro, la visita se guarda en el personaje y sigue al volver
local function restoreSaved()
	local c = TS.charDB
	local saved = c and c.datosVisita
	if not saved then return end
	c.datosVisita = nil
	if type(saved) == "table" and type(saved.run) == "table" and saved.at then
		left, leftAt = saved.run, saved.at
		left.bosses = type(left.bosses) == "table" and left.bosses or {}
		left.muertes, left.salidas = left.muertes or 0, left.salidas or 0
	end
end

local restored
local function onWorld()
	readEquipped()
	if not restored then restored = true restoreSaved() end
	local info = instanceInfo()
	if run and (not info or info.id ~= run.id) then
		left, leftAt, run = run, now(), nil
		left.salidas = (left.salidas or 0) + 1
	end
	if info and not run then
		if left and left.id == info.id and now() - leftAt < REENTRY then
			run, left = left, nil -- vuelve a la misma mazmorra: sigue la visita
		elseif D:Enabled("mazmorra") then
			settleLeft(true)
			run = info
			run.t0, run.nivel, run.muertes, run.bosses, run.salidas = now(), API.UnitLevel("player"), 0, {}, 0
			run.grupo = (API.Call(_G.GetNumGroupMembers) or 0)
		end
	end
	settleLeft(false)
end

local function onLogout()
	settleLeft(false)
	local keep = run or left
	if keep and TS.charDB then
		TS.charDB.datosVisita = { run = keep, at = run and now() or leftAt }
		run, left = nil, nil
	end
end

local function onEncounterEnd(_, id, name, _, _, success)
	if run and tonumber(success) == 1 then run.bosses[#run.bosses + 1] = API.Clean(name) or tostring(id) end
end

---------------------------------------------------------------------------
-- Niveles y combates
---------------------------------------------------------------------------
local function levelStore()
	local c = TS.charDB
	if not c then return {} end
	c.datosNivel = type(c.datosNivel) == "table" and c.datosNivel or {}
	return c.datosNivel
end

local deaths = 0
local function onDead()
	deaths = deaths + 1
	if run then run.muertes = run.muertes + 1 end
	local s = levelStore()
	s.muertes = (s.muertes or 0) + 1
end

local function onLevelUp(_, level)
	local s = levelStore()
	local f = { nivel = tonumber(level), zona = D.ZoneText() }
	if s.since then f.minutos_jugados = math.floor((s.played or 0) / 60 + 0.5) end
	f.muertes = s.muertes or 0
	local P = TS.Tempo and TS.Tempo.Progress
	local ok, x = false, nil
	if P and P.XP then ok, x = pcall(P.XP, P) end
	if ok and type(x) == "table" and x.perHour then f.xph = math.floor(x.perHour) end
	D:Add("nivel", f)
	s.since, s.played, s.muertes = now(), 0, 0
	API.After(3, function() D:Snapshot("nivel") end)
end

-- minutos jugados en este nivel (solo mientras el juego está abierto)
local tickFrame
local function startClock()
	if tickFrame or not _G.C_Timer or not _G.C_Timer.NewTicker then return end
	tickFrame = _G.C_Timer.NewTicker(60, TS.GuardScript("CORE", "datos", function()
		local s = levelStore()
		s.since = s.since or now()
		s.played = (s.played or 0) + 60
	end))
end

local function onCombatEnd(duration, startSnap, endSnap)
	if not D:Enabled("combate") then return end
	local d = D:DB()
	local lv = API.UnitLevel("player") or 0
	local key = tostring(lv)
	local e = d.combat[key] or { n = 0, dur = 0, hp = 0, mp = 0, nmp = 0 }
	e.n = e.n + 1
	e.dur = e.dur + (tonumber(duration) or 0)
	if startSnap and endSnap and startSnap.hp and endSnap.hp then e.hp = e.hp + math.max(0, startSnap.hp - endSnap.hp) end
	if startSnap and endSnap and startSnap.mp and endSnap.mp then
		e.mp = e.mp + math.max(0, startSnap.mp - endSnap.mp)
		e.nmp = e.nmp + 1
	end
	e.pj = charKey()
	d.combat[key] = e
end

---------------------------------------------------------------------------
-- Notas tuyas: /tempo nota <texto>
---------------------------------------------------------------------------
function D:Note(text)
	text = tostring(text or ""):gsub("^%s+", ""):gsub("%s+$", "")
	if text == "" then return false end
	local pos, map = D.Position()
	local f = { texto = text:sub(1, 400), zona = D.ZoneText(), pos = pos, mapa = map, nivel = API.UnitLevel("player") }
	local target = API.Clean(API.Call(_G.UnitName, "target"))
	if target then f.objetivo = target .. " (" .. tostring(API.UnitLevel("target") or "?") .. ")" end
	local inst = instanceInfo()
	if inst then f.mazmorra = inst.nombre end
	local DG = TS.DG
	if DG and DG.state and DG.state.dungeon then
		f.guia = DG.state.dungeon.name
		if DG.state.route and DG.state.route.step then f.paso = DG.state.route.step end
	end
	local ctx = context()
	f.spec = ctx and ctx.specKey
	return self:Add("nota", f, true) ~= nil
end

---------------------------------------------------------------------------
-- Exportación: un bloque de texto que se copia y se pega
---------------------------------------------------------------------------
local ORDER = { "id", "titulo", "nombre", "texto", "motivo", "spec", "clase", "raza", "nivel", "nota", "ilvl", "ranura",
	"antes", "ahora", "p_antes", "p_ahora", "cambio", "objeto", "veredicto", "elegida", "recomendada", "opciones",
	"xp", "dinero", "minutos", "nivel_al_aceptar", "tipo", "dificultad", "grupo", "muertes", "jefes", "paso", "fin",
	"minutos_jugados", "xph", "objetivo", "mazmorra", "guia", "zona", "pos", "mapa", "equipo", "pesos", "aviso" }
local SKIPF = { c = true, t = true, pj = true, s = true }

-- ¿apunte posterior a la última exportación marcada?
local function isNew(e, d, onlyNew)
	if not onlyNew then return true end
	if e.s and d.exportedSeq then return e.s > d.exportedSeq end
	return (e.t or e.last or e.first or 0) > (d.exported or 0)
end

local function clean(v)
	return (tostring(v):gsub("[\r\n]+", " "):gsub("|", "/"))
end

local function fieldsOf(e)
	local parts, used = {}, {}
	for _, k in ipairs(ORDER) do
		if e[k] ~= nil and e[k] ~= "" then parts[#parts + 1] = k .. "=" .. clean(e[k]) used[k] = true end
	end
	local rest = {}
	for k, v in pairs(e) do
		if not used[k] and not SKIPF[k] and type(v) ~= "table" then rest[#rest + 1] = k .. "=" .. clean(v) end
	end
	table.sort(rest)
	for _, r in ipairs(rest) do parts[#parts + 1] = r end
	return table.concat(parts, " | ")
end

local function stamp(t)
	if not (t and date) then return "?" end
	return date("%Y-%m-%d %H:%M", t)
end

-- Cuántos apuntes hay de cada categoría (desde la última exportación si onlyNew)
function D:Counts(onlyNew)
	local d = self:DB()
	local out = {}
	if not d then return out end
	for _, e in ipairs(d.events) do
		if isNew(e, d, onlyNew) then out[e.c] = (out[e.c] or 0) + 1 end
	end
	local n = 0
	for _, e in pairs(d.lines) do if isNew(e, d, onlyNew) then n = n + 1 end end
	out.linea = n
	n = 0
	for _, e in pairs(d.misses) do if isNew(e, d, onlyNew) then n = n + 1 end end
	out.falta = n
	n = 0
	for _ in pairs(d.combat) do n = n + 1 end
	out.combate = n
	out.error = #TS.GetErrors()
	out.rendimiento = 1
	return out
end

function D:Export(opts)
	opts = opts or {}
	local d = self:DB()
	if not d then return "" end
	settleLeft(false)
	local since = opts.onlyNew and d.exported or 0
	local want = opts.cats -- nil = todas
	local function wanted(c) return not want or want[c] end
	local out = {}
	local _, build = API.Call(_G.GetBuildInfo)
	out[#out + 1] = ("##TEMPO-DATOS v%d | suite=%s | version=%s | build=%s | idioma=%s | fecha=%s%s"):format(D.VERSION,
		tostring(TS.VERSION), tostring(API.FLAVOR), tostring(build), tostring(API.Call(_G.GetLocale)), stamp(now()),
		since > 0 and (" | desde=" .. stamp(since)) or "")
	for _, cat in ipairs(D.CATS) do
		local c = cat[1]
		if wanted(c) then
			local rows = {}
			if c == "linea" then
				for text, e in pairs(d.lines) do
					if isNew(e, d, opts.onlyNew) then rows[#rows + 1] = ("linea x%d | id=%s | tipo=%s | %s"):format(e.n, tostring(e.id), tostring(e.kind), clean(text)) end
				end
				table.sort(rows)
			elseif c == "falta" then
				for _, e in pairs(d.misses) do
					if isNew(e, d, opts.onlyNew) then
						rows[#rows + 1] = ("falta x%d | %s | %s%s | zona=%s"):format(e.n, e.kind, clean(e.key),
							e.detail and (" | " .. clean(e.detail)) or "", clean(e.zone or ""))
					end
				end
				table.sort(rows)
			elseif c == "combate" then
				local keys = {}
				for k in pairs(d.combat) do keys[#keys + 1] = k end
				table.sort(keys, function(a, b) return (tonumber(a) or 0) < (tonumber(b) or 0) end)
				for _, k in ipairs(keys) do
					local e = d.combat[k]
					rows[#rows + 1] = ("combate nivel=%s | n=%d | duracion_media=%.1f | vida_media=%.1f | mana_media=%s | pj=%s"):format(k, e.n,
						e.dur / math.max(1, e.n), e.hp / math.max(1, e.n), e.nmp > 0 and ("%.1f"):format(e.mp / e.nmp) or "-", tostring(e.pj))
				end
			elseif c == "error" then
				for _, e in ipairs(TS.GetErrors()) do
					if (e.last or 0) > since then
						rows[#rows + 1] = ("error x%d | %s | %s | donde=%s | v%s | %s"):format(e.n or 1, tostring(e.owner), stamp(e.last),
							clean(e.where or "-"), tostring(e.version), clean(e.msg or ""):sub(1, 300))
					end
				end
			elseif c == "rendimiento" then
				local kb
				if _G.UpdateAddOnMemoryUsage and _G.GetAddOnMemoryUsage then
					pcall(_G.UpdateAddOnMemoryUsage)
					local ok, v = pcall(_G.GetAddOnMemoryUsage, TS.NAME)
					if ok then kb = v end
				end
				local p = TS.lastProfile
				rows[#rows + 1] = ("rendimiento | memoria_kb=%s%s"):format(kb and ("%.0f"):format(kb) or "?",
					p and (" | cpu_ms_por_s=%.2f | medido=%s"):format(p.perSec or 0, stamp(p.when)) or "")
			else
				for _, e in ipairs(d.events) do
					if e.c == c and isNew(e, d, opts.onlyNew) then
						rows[#rows + 1] = ("%s %s | pj=%s | %s"):format(c, stamp(e.t), clean(e.pj or "?"), fieldsOf(e))
					end
				end
			end
			if #rows > 0 then
				out[#out + 1] = "#" .. cat[2]
				for _, r in ipairs(rows) do out[#out + 1] = r end
			end
		end
	end
	out[#out + 1] = "##FIN"
	if opts.mark then d.exported, d.exportedSeq = now(), tonumber(d.seq) or 0 end
	return table.concat(out, "\n")
end

function D:Clear()
	local d = self:DB()
	if not d then return end
	d.events, d.lines, d.misses, d.combat, d.exported, d.exportedSeq = {}, {}, {}, {}, nil, nil
end

function D:SetOn(on)
	local d = self:DB()
	if d then d.on = on and true or false end
end

---------------------------------------------------------------------------
-- Arranque
---------------------------------------------------------------------------
local E = TS.Events
E:Register("PLAYER_EQUIPMENT_CHANGED", function(...) TS.SafeCall("CORE", "datos equipo", onEquipChanged, ...) end, "CORE")
E:Register("CHAT_MSG_LOOT", function(...) TS.SafeCall("CORE", "datos botín", onLoot, ...) end, "CORE")
E:Register("PLAYER_ENTERING_WORLD", function() TS.SafeCall("CORE", "datos mundo", onWorld) end, "CORE")
E:Register("ZONE_CHANGED_NEW_AREA", function() TS.SafeCall("CORE", "datos zona", onWorld) end, "CORE")
E:Register("ENCOUNTER_END", function(...) TS.SafeCall("CORE", "datos jefe", onEncounterEnd, ...) end, "CORE")
E:Register("PLAYER_DEAD", function() TS.SafeCall("CORE", "datos muerte", onDead) end, "CORE")
E:Register("PLAYER_LEVEL_UP", function(...) TS.SafeCall("CORE", "datos nivel", onLevelUp, ...) end, "CORE")
E:Register("PLAYER_LOGOUT", function() TS.SafeCall("CORE", "datos salida", onLogout) end, "CORE")
TS:Listen("QUEST_ACCEPTED", function(id) TS.SafeCall("CORE", "datos misión", onAccepted, id) end, "CORE")
TS:Listen("QUEST_TURNED_IN", function(...) TS.SafeCall("CORE", "datos misión", onTurnedIn, ...) end, "CORE")
TS:Listen("COMBAT_END", function(...) TS.SafeCall("CORE", "datos combate", onCombatEnd, ...) end, "CORE")
TS:Listen("SUITE_READY", function()
	D:DB()
	if TS.charDB and type(TS.charDB.datosQuests) == "table" then accepted = TS.charDB.datosQuests end
	readEquipped()
	startClock()
	if _G.hooksecurefunc and _G.GetQuestReward then
		_G.hooksecurefunc("GetQuestReward", function(choice) TS.SafeCall("CORE", "datos recompensa", onChoice, choice) end)
	end
	API.After(8, function() D:Snapshot("entrada") end)
end, "CORE")
