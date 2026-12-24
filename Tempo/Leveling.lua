-- Allegro - Tempo/Leveling.lua
-- Subida de nivel (1.3):
--  * Experiencia por enemigo: la que da cada uno (aprendida del chat del juego o calculada con la fórmula
--    clásica), en su tooltip, con cuántos como él te faltan para subir.
--  * Cuánto falta: experiencia, muertes y misiones (medias de tu nivel actual) y tiempo a tu ritmo.
--  * Historial de niveles: tiempo jugado, muertes, misiones y experiencia de cada nivel.
--  * Al subir: resumen y próximos pasos (talentos, montura, mazmorra y zona para tu nivel), captura de
--    pantalla y anuncio al grupo opcionales.
--  * Misiones grises en el diario (dan muy poca experiencia): aviso y abandono con confirmación.
--  * Misiones listas para entregar (1.6): cuánta experiencia suman y si llegan para subir de nivel.
--  * Habilidad con el arma baja (clientes clásicos) y mascota de cazador descontenta.
local _, TS = ...; local ns = TS.Tempo
local API = TS.API

local Lv = {}
ns.Leveling = Lv

local function num(v) return tonumber(API.Clean(v)) end
local function Cfg() return ns.db.leveling end
local function Char()
	local c = ns.char
	c.levels = c.levels or {}
	c.mobXP = c.mobXP or {}
	return c
end

---------------------------------------------------------------------------
-- Textos
---------------------------------------------------------------------------
local es, en = TS.LOCALES.es, TS.LOCALES.en
for k, v in pairs({
	LV_TT_XP = "|cffE9B520Allegro|r ~%s PX · |cffffffff%d|r como este para subir",
	LV_TT_XP_GREY = "|cffE9B520Allegro|r no da experiencia (gris para ti)",
	LV_DING = "|cffffd100¡Nivel %d!|r El nivel %d te ha llevado %s: %d enemigos, %d misiones%s.",
	LV_DING_DEATHS = ", %d muertes",
	LV_DING_TOAST = "¡Nivel %d!", LV_DING_TOAST_SUB = "Nivel %d en %s",
	LV_NEXT_TALENT = "Tienes %d punto(s) de talento sin gastar: |cffE9B520/ga talentos|r te dice dónde.",
	LV_NEXT_RIDING = "Nivel %d: ya puedes aprender a montar en el instructor de equitación de tu raza.",
	LV_NEXT_EPIC = "Nivel %d: ya puedes aprender la montura rápida (equitación experta).",
	LV_NEXT_FLY = "Nivel %d: ya puedes aprender a volar.",
	LV_NEXT_COLD = "Nivel %d: ya puedes aprender Vuelo en clima frío.",
	LV_NEXT_DUNGEON = "Mazmorra para tu nivel: |cffffffff%s|r (|cffE9B520/dg ir|r te lleva).",
	LV_NEXT_ZONE = "Esta zona ya da poca experiencia. Para tu nivel: %s (|cffE9B520/allegro subida|r).",
	LV_ANNOUNCE = "¡Nivel %d! (Allegro)",
	LV_GREY_WARN = "Tienes %d misiones grises en el diario (casi no dan experiencia) y el diario va lleno: |cffE9B520/allegro grises|r las lista.",
	LV_GREY_LIST = "Misiones grises (%d): %s",
	LV_GREY_NONE = "No tienes misiones grises en el diario.",
	LV_GREY_CONFIRM = "¿Abandonar %d misiones grises del diario?\n\n%s",
	LV_GREY_DONE = "Abandonadas %d misiones grises.",
	LV_WEAPON = "Tu habilidad con %s va baja (%d de %d): fallas más golpes. Súbela matando enemigos de tu nivel con esa arma.",
	LV_PET = "Tu mascota está descontenta: dale de comer (Alimentar mascota) o hará menos daño y puede abandonarte.",
	LV_LEFT = "Te faltan %s PX para el nivel %d: ~%s enemigos o ~%s misiones%s.",
	LV_LEFT_ETA = " · ~%s a tu ritmo",
	LV_TURNIN = "%d misiones listas para entregar: %s PX.",
	LV_TURNIN_PART = "%d misiones listas para entregar: al menos %s PX.",
	LV_TURNIN_NOXP = "%d misiones listas para entregar.",
	LV_TURNIN_DING = "|cffffd100Entrega tus misiones listas (%d) y subes al nivel %d:|r dan %s PX y te faltan %s.",
	LV_MAX = "Estás al nivel máximo.",
	LV_SCREENSHOT = "Captura del nivel %d guardada.",
	S_TT_XP_EQUIV = "Eso son ~%s enemigos o ~%s misiones (página Subida: /allegro subida).",
}) do es[k] = v end
for k, v in pairs({
	LV_TT_XP = "|cffE9B520Allegro|r ~%s XP · |cffffffff%d|r like this to level",
	LV_TT_XP_GREY = "|cffE9B520Allegro|r gives no experience (grey to you)",
	LV_DING = "|cffffd100Level %d!|r Level %d took you %s: %d kills, %d quests%s.",
	LV_DING_DEATHS = ", %d deaths",
	LV_DING_TOAST = "Level %d!", LV_DING_TOAST_SUB = "Level %d in %s",
	LV_NEXT_TALENT = "You have %d unspent talent point(s): |cffE9B520/ga talentos|r tells you where.",
	LV_NEXT_RIDING = "Level %d: you can now learn riding at your race's riding trainer.",
	LV_NEXT_EPIC = "Level %d: you can now learn the fast mount (expert riding).",
	LV_NEXT_FLY = "Level %d: you can now learn to fly.",
	LV_NEXT_COLD = "Level %d: you can now learn Cold Weather Flying.",
	LV_NEXT_DUNGEON = "Dungeon for your level: |cffffffff%s|r (|cffE9B520/dg ir|r takes you there).",
	LV_NEXT_ZONE = "This zone gives little experience now. For your level: %s (|cffE9B520/allegro subida|r).",
	LV_ANNOUNCE = "Level %d! (Allegro)",
	LV_GREY_WARN = "You have %d grey quests in your log (almost no experience) and the log is nearly full: |cffE9B520/allegro grises|r lists them.",
	LV_GREY_LIST = "Grey quests (%d): %s",
	LV_GREY_NONE = "No grey quests in your log.",
	LV_GREY_CONFIRM = "Abandon %d grey quests from your log?\n\n%s",
	LV_GREY_DONE = "Abandoned %d grey quests.",
	LV_WEAPON = "Your %s skill is low (%d of %d): you miss more. Raise it by killing enemies of your level with that weapon.",
	LV_PET = "Your pet is unhappy: feed it (Feed Pet) or it deals less damage and may leave you.",
	LV_LEFT = "%s XP to level %d: ~%s kills or ~%s quests%s.",
	LV_LEFT_ETA = " · ~%s at your pace",
	LV_TURNIN = "%d quests ready to turn in: %s XP.",
	LV_TURNIN_PART = "%d quests ready to turn in: at least %s XP.",
	LV_TURNIN_NOXP = "%d quests ready to turn in.",
	LV_TURNIN_DING = "|cffffd100Turn in your finished quests (%d) and you reach level %d:|r they give %s XP and you need %s.",
	LV_MAX = "You are at the maximum level.",
	LV_SCREENSHOT = "Level %d screenshot saved.",
	S_TT_XP_EQUIV = "That is ~%s kills or ~%s quests (Leveling page: /allegro leveling).",
}) do en[k] = v end

---------------------------------------------------------------------------
-- Experiencia por enemigo (fórmula clásica)
---------------------------------------------------------------------------
-- Diferencia de nivel a la que un enemigo inferior deja de dar experiencia ("zero difference")
function Lv.ZeroDiff(pl)
	if pl <= 7 then return 5 elseif pl <= 9 then return 6 elseif pl <= 11 then return 7
	elseif pl <= 15 then return 8 elseif pl <= 19 then return 9 elseif pl <= 29 then return 11
	elseif pl <= 39 then return 12 elseif pl <= 44 then return 13 elseif pl <= 49 then return 14
	elseif pl <= 54 then return 15 elseif pl <= 59 then return 16 end
	return 17
end

-- Nivel por debajo del cual un enemigo es gris (no da experiencia)
function Lv.GreyLevel(pl)
	if pl <= 5 then return 0 end
	if pl <= 49 then return pl - math.floor(pl / 10) - 5 end
	if pl <= 59 then return pl - math.floor(pl / 5) - 1 end
	return pl - 9
end

-- La fórmula sirve en los mundos clásicos (Classic Era, Forever, TBC y WotLK)
local FORMULA = { VANILLA = true, FOREVER = true, TBC = true, WRATH = true }
function Lv.HasFormula() return FORMULA[API.FLAVOR] == true end

-- Experiencia base de matar a un enemigo de nivel ml siendo de nivel pl (sin descanso). elite: x2.
function Lv.MobXP(pl, ml, elite)
	pl, ml = tonumber(pl), tonumber(ml)
	if not pl or not ml or ml <= 0 then return nil end
	if ml <= Lv.GreyLevel(pl) then return 0 end
	-- Azeroth: nivel*5+45; Terrallende y Rasganorte dan bastante más (aproximado por tu nivel)
	local add = 45
	if API.FLAVOR == "WRATH" and pl >= 69 then add = 580 elseif (API.FLAVOR == "TBC" or API.FLAVOR == "WRATH") and pl >= 59 then add = 235 end
	local base = pl * 5 + add
	local xp
	if ml >= pl then
		xp = base * (1 + 0.05 * math.min(ml - pl, 4))
	else
		xp = base * (1 - (pl - ml) / Lv.ZeroDiff(pl))
	end
	xp = math.max(0, math.floor(xp + 0.5))
	if elite then xp = xp * 2 end
	return xp
end

-- Cuántas veces hay que ganar "each" para juntar "need", con el descanso doblando lo que cubra
function Lv.CountTo(need, each, rested)
	need, each = tonumber(need) or 0, tonumber(each) or 0
	if need <= 0 then return 0 end
	if each <= 0 then return nil end
	rested = math.max(0, tonumber(rested) or 0)
	local n = 0
	while need > 0 and n < 100000 do
		local bonus = math.min(each, rested)
		rested = rested - bonus
		need = need - each - bonus
		n = n + 1
		if rested <= 0 then
			if need > 0 then n = n + math.ceil(need / each) end
			break
		end
	end
	return n
end

---------------------------------------------------------------------------
-- Lo aprendido: experiencia real de cada enemigo y medias de cada nivel
---------------------------------------------------------------------------
local function PlayerLevel() return num(API.Call(_G.UnitLevel, "player")) or 1 end
local function MaxLevel()
	local fn = _G.GetMaxLevelForPlayerExpansion or _G.GetMaxPlayerLevel
	return fn and num(API.Call(fn)) or 60
end
Lv.PlayerLevel, Lv.MaxLevel = PlayerLevel, MaxLevel

-- Registro del nivel actual (se crea al entrar)
function Lv:Entry(level)
	level = level or PlayerLevel()
	local levels = Char().levels
	local e = levels[level]
	if not e then
		e = { secs = 0, kills = 0, kxp = 0, quests = 0, qxp = 0, deaths = 0, started = _G.time and _G.time() or 0 }
		levels[level] = e
	end
	return e
end

-- Patrón del mensaje "X muere, ganas N puntos de experiencia." en el idioma del cliente
local xpPattern
local function XPPattern()
	if xpPattern ~= nil then return xpPattern end
	local fmt = _G.COMBATLOG_XPGAIN_FIRSTPERSON
	if type(fmt) ~= "string" or fmt == "" then xpPattern = false return false end
	local p = fmt:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1")
	p = p:gsub("%%%%%d?%$?s", "(.+)"):gsub("%%%%%d?%$?d", "(%%d+)")
	xpPattern = "^" .. p
	return xpPattern
end
Lv._XPPattern = function() xpPattern = nil return XPPattern() end

-- Nombre y experiencia de un mensaje de muerte (nil si no es de muerte)
function Lv.ParseKill(msg)
	local p = XPPattern()
	if not p or type(msg) ~= "string" then return nil end
	local name, xp = msg:match(p)
	xp = tonumber(xp)
	if not name or not xp then return nil end
	return name, xp
end

-- Último enemigo visto por nombre: nivel y élite (para guardar lo aprendido con su nivel)
local seen = {}
local function Remember(unit)
	if not _G.UnitExists or not API.Clean(API.Call(_G.UnitExists, unit)) then return end
	if API.Clean(API.Call(_G.UnitIsPlayer, unit)) then return end
	local name = API.Clean(API.Call(_G.UnitName, unit))
	local level = num(API.Call(_G.UnitLevel, unit))
	if type(name) ~= "string" or not level then return end
	local cls = API.Clean(API.Call(_G.UnitClassification, unit))
	seen[name] = { level = level, elite = (cls == "elite" or cls == "rareelite" or cls == "worldboss") }
end

function Lv:OnKillXP(msg)
	local name, xp = Lv.ParseKill(msg)
	if not name then return end
	local e = self:Entry()
	e.kills, e.kxp = e.kills + 1, e.kxp + xp
	local s = seen[name]
	local mobs = Char().mobXP
	-- solo una entrada por nombre: la última (nivel del jugador y del enemigo con los que se aprendió)
	mobs[name] = { xp = xp, pl = PlayerLevel(), ml = s and s.level or nil }
	TS:Send("LEVELING_CHANGED")
end

function Lv:OnQuestXP(xp)
	xp = num(xp)
	local e = self:Entry()
	e.quests = e.quests + 1
	if xp and xp > 0 then e.qxp = e.qxp + xp end
	TS:Send("LEVELING_CHANGED")
end

-- Experiencia que da un enemigo: { xp, grey, learned }
function Lv:UnitXP(unit)
	if not _G.UnitExists or not API.Clean(API.Call(_G.UnitExists, unit)) then return nil end
	if API.Clean(API.Call(_G.UnitIsPlayer, unit)) then return nil end
	if _G.UnitCanAttack and not API.Clean(API.Call(_G.UnitCanAttack, "player", unit)) then return nil end
	if _G.UnitIsDead and API.Clean(API.Call(_G.UnitIsDead, unit)) then return nil end
	local ml = num(API.Call(_G.UnitLevel, unit))
	if not ml or ml <= 0 then return nil end
	local pl = PlayerLevel()
	local name = API.Clean(API.Call(_G.UnitName, unit))
	local learned = type(name) == "string" and Char().mobXP[name]
	if learned and learned.pl == pl and (not learned.ml or learned.ml == ml) then
		return { xp = learned.xp, learned = true, level = ml }
	end
	if not Lv.HasFormula() then return nil end
	local cls = API.Clean(API.Call(_G.UnitClassification, unit))
	local xp = Lv.MobXP(pl, ml, cls == "elite" or cls == "rareelite" or cls == "worldboss")
	if not xp then return nil end
	if xp == 0 then return { xp = 0, grey = true, level = ml } end
	-- el descanso dobla lo que da (mientras dure)
	local rested = num(API.Call(_G.GetXPExhaustion)) or 0
	if rested > 0 then xp = xp + math.min(xp, rested) end
	return { xp = xp, level = ml }
end

-- Lo que falta para subir: { toLevel, level, kills, quests, killXP, questXP, seconds, rested }
function Lv:Remaining()
	local pl = PlayerLevel()
	if pl >= MaxLevel() then return nil end
	local cur, max = num(API.Call(_G.UnitXP, "player")), num(API.Call(_G.UnitXPMax, "player"))
	if not cur or not max or max <= 0 then return nil end
	local r = { toLevel = max - cur, level = pl, pct = cur / max * 100 }
	r.rested = num(API.Call(_G.GetXPExhaustion)) or 0
	-- media de este nivel; si aún no hay, la del anterior; si no, la fórmula con un enemigo de tu nivel
	local levels = Char().levels
	local function avg(field, count)
		for l = pl, math.max(1, pl - 2), -1 do
			local e = levels[l]
			if e and (e[count] or 0) >= (count == "kills" and 3 or 1) then
				local v = e[field] / e[count]
				if l ~= pl and pl > 0 and l > 0 then v = v * (pl * 5 + 45) / (l * 5 + 45) end
				return v
			end
		end
	end
	r.killXP = avg("kxp", "kills")
	if not r.killXP and Lv.HasFormula() then r.killXP = Lv.MobXP(pl, pl) end
	r.questXP = avg("qxp", "quests")
	if r.killXP and r.killXP > 0 then r.kills = Lv.CountTo(r.toLevel, r.killXP, r.rested) end
	if r.questXP and r.questXP > 0 then r.quests = math.ceil(r.toLevel / r.questXP) end
	local x = ns.Progress and ns.Progress.XP and ns.Progress:XP()
	r.seconds = x and x.seconds or nil
	return r
end

function Lv:RemainingText()
	local r = self:Remaining()
	local T = TS.L
	if not r then return T.LV_MAX end
	local short = ns.Progress and ns.Progress.Short or tostring
	return string.format(T.LV_LEFT, short(r.toLevel), r.level + 1, r.kills and tostring(r.kills) or "?",
		r.quests and tostring(r.quests) or "?", r.seconds and string.format(T.LV_LEFT_ETA, TS.FormatTime(r.seconds)) or "")
end

---------------------------------------------------------------------------
-- Tiempo en cada nivel (solo mientras juegas)
---------------------------------------------------------------------------
local lastTick
local function Account()
	local now = API.Now()
	if lastTick then
		local d = now - lastTick
		if d > 0 and d < 30 then
			local e = Lv:Entry()
			e.secs = e.secs + d
		end
	end
	lastTick = now
end
Lv._Account = Account

---------------------------------------------------------------------------
-- Al subir de nivel
---------------------------------------------------------------------------
-- Niveles de montura de cada versión (los del juego; Forever como Classic Era)
local MOUNTS = {
	VANILLA = { [40] = "LV_NEXT_RIDING", [60] = "LV_NEXT_EPIC" },
	FOREVER = { [40] = "LV_NEXT_RIDING", [60] = "LV_NEXT_EPIC" },
	TBC = { [30] = "LV_NEXT_RIDING", [60] = "LV_NEXT_EPIC", [70] = "LV_NEXT_FLY" },
	WRATH = { [20] = "LV_NEXT_RIDING", [40] = "LV_NEXT_EPIC", [60] = "LV_NEXT_FLY", [77] = "LV_NEXT_COLD" },
	CATA = { [20] = "LV_NEXT_RIDING", [40] = "LV_NEXT_EPIC", [60] = "LV_NEXT_FLY" },
	MISTS = { [20] = "LV_NEXT_RIDING", [40] = "LV_NEXT_EPIC", [60] = "LV_NEXT_FLY" },
	RETAIL = { [10] = "LV_NEXT_RIDING" },
}
Lv.MOUNTS = MOUNTS

local function Unspent()
	local v = _G.UnitCharacterPoints and num(API.Call(_G.UnitCharacterPoints, "player"))
	if v then return v end
	if _G.GetUnspentTalentPoints then return num(API.Call(_G.GetUnspentTalentPoints, false, false)) end
	return nil
end

-- Próximos pasos al llegar a un nivel (lista de textos)
function Lv:NextSteps(level)
	local T, out = TS.L, {}
	local key = (MOUNTS[API.FLAVOR] or {})[level]
	if key then out[#out + 1] = string.format(T[key], level) end
	local pts = Unspent()
	if pts and pts > 0 then out[#out + 1] = string.format(T.LV_NEXT_TALENT, pts) end
	local DG = TS.DG
	if DG and DG.active and DG.SuggestDungeons then
		local ok, now = pcall(DG.SuggestDungeons, DG, level, 1)
		local ok2, before = pcall(DG.SuggestDungeons, DG, level - 1, 1)
		local a = ok and now and now[1] and now[1].dungeon
		local b = ok2 and before and before[1] and before[1].dungeon
		if a and a.name and (not b or b.name ~= a.name) then out[#out + 1] = string.format(T.LV_NEXT_DUNGEON, a.name) end
	end
	local Z = ns.Zones
	if Z and Z.CurrentTooLow and Z:CurrentTooLow(level) then
		local names = {}
		for i, z in ipairs(Z:Suggest(level, 3)) do names[i] = z.name end
		if #names > 0 then out[#out + 1] = string.format(T.LV_NEXT_ZONE, table.concat(names, ", ")) end
	end
	return out
end

function Lv:OnLevelUp(level)
	level = num(level)
	if not level then return end
	Account()
	local cfg, T = Cfg(), TS.L
	local prev = Char().levels[level - 1]
	if prev then prev.done = _G.time and _G.time() or 0 end
	self:Entry(level)
	-- lo aprendido de los enemigos solo sirve a tu nivel: se olvida lo de hace dos niveles
	local mobs = Char().mobXP
	for name, v in pairs(mobs) do if type(v) ~= "table" or (v.pl or 0) < level - 1 then mobs[name] = nil end end
	if not cfg.enabled then return end
	if cfg.ding and prev then
		TS.Print(string.format(T.LV_DING, level, level - 1, TS.FormatTime(prev.secs or 0), prev.kills or 0, prev.quests or 0,
			(prev.deaths or 0) > 0 and string.format(T.LV_DING_DEATHS, prev.deaths) or ""))
		local QR = TS.QR
		if QR and QR.Toasts and QR.Toasts.Show and ns.Bridge and ns.Bridge.QRHooks and ns.Bridge.QRHooks() then
			pcall(QR.Toasts.Show, QR.Toasts, { key = "ding" .. level, kind = "turnin", title = string.format(T.LV_DING_TOAST, level),
				sub = string.format(T.LV_DING_TOAST_SUB, level - 1, TS.FormatTime(prev.secs or 0)), done = true, duration = 5 })
		end
	end
	if cfg.milestones then
		-- los puntos de talento y la mazmorra llegan un poco después del evento
		API.After(1.5, function()
			for _, line in ipairs(Lv:NextSteps(level)) do TS.Print(line) end
		end)
	end
	if cfg.screenshot and _G.Screenshot then
		API.After(1, function()
			API.Call(_G.Screenshot)
			TS.Print(string.format(T.LV_SCREENSHOT, level))
		end)
	end
	if cfg.announce and _G.SendChatMessage then
		local chan = (_G.IsInRaid and API.Clean(API.Call(_G.IsInRaid)) and "RAID")
			or (_G.IsInGroup and API.Clean(API.Call(_G.IsInGroup)) and "PARTY") or nil
		if chan then API.Call(_G.SendChatMessage, string.format(T.LV_ANNOUNCE, level), chan) end
	end
	TS:Send("LEVELING_CHANGED")
end

-- Historial: { { level, secs, kills, quests, deaths, kxp, qxp, current } } del más nuevo al más viejo
function Lv:History()
	local list = {}
	local pl = PlayerLevel()
	for level, e in pairs(Char().levels) do
		if type(level) == "number" and level <= pl then
			list[#list + 1] = { level = level, secs = e.secs or 0, kills = e.kills or 0, quests = e.quests or 0,
				deaths = e.deaths or 0, kxp = e.kxp or 0, qxp = e.qxp or 0, current = level == pl }
		end
	end
	table.sort(list, function(a, b) return a.level > b.level end)
	return list
end

-- Tiempo total registrado y media por nivel terminado
function Lv:Totals()
	local total, done, n = 0, 0, 0
	for _, h in ipairs(self:History()) do
		total = total + h.secs
		if not h.current then done, n = done + h.secs, n + 1 end
	end
	return total, n > 0 and done / n or nil
end

---------------------------------------------------------------------------
-- Misiones grises
---------------------------------------------------------------------------
local function GreenRange()
	return num(API.Call(_G.GetQuestGreenRange)) or 8
end

-- Misiones del diario: { { index, questID, title, level, complete } } (sin cabeceras)
function Lv.LogQuests()
	local out = {}
	local CQ = _G.C_QuestLog
	if CQ and CQ.GetInfo and CQ.GetNumQuestLogEntries then
		local n = num(API.Call(CQ.GetNumQuestLogEntries)) or 0
		for i = 1, n do
			local info = API.Call(CQ.GetInfo, i)
			if type(info) == "table" and not info.isHeader and not info.isHidden and info.questID then
				out[#out + 1] = { index = i, questID = info.questID, title = info.title, level = num(info.level),
					complete = info.isComplete == true }
			end
		end
	elseif _G.GetNumQuestLogEntries and _G.GetQuestLogTitle then
		local n = num(API.Call(_G.GetNumQuestLogEntries)) or 0
		for i = 1, n do
			local title, level, _, isHeader, _, complete, _, questID = API.Call(_G.GetQuestLogTitle, i)
			if title and not isHeader then
				out[#out + 1] = { index = i, questID = num(questID), title = title, level = num(level),
					complete = complete == true or num(complete) == 1 }
			end
		end
	end
	return out
end

function Lv:GreyQuests()
	local pl = PlayerLevel()
	local limit = pl - GreenRange()
	local out = {}
	for _, q in ipairs(Lv.LogQuests()) do
		if q.level and q.level > 0 and q.level < limit then out[#out + 1] = q end
	end
	return out
end

---------------------------------------------------------------------------
-- Misiones listas para entregar (1.6)
---------------------------------------------------------------------------
local rewardXP = {} -- [questID] = { level, xp, tries, t }: lo que da depende de tu nivel

local function ReadyToTurnIn(q)
	if q.complete then return true end
	local CQ = _G.C_QuestLog
	if not CQ or not q.questID then return false end
	return (CQ.ReadyForTurnIn and API.Clean(API.Call(CQ.ReadyForTurnIn, q.questID)) == true)
		or (CQ.IsComplete and API.Clean(API.Call(CQ.IsComplete, q.questID)) == true) or false
end

-- Lee la experiencia de una misión una vez por nivel; si el juego aún no la dice, lo reintenta sin insistir.
-- No toca la selección del diario en combate ni con el diario o el mapa abiertos.
local function RewardXP(q)
	local pl, c = PlayerLevel(), rewardXP[q.questID]
	if not c or c.level ~= pl then
		c = { level = pl, tries = 0 }
		rewardXP[q.questID] = c
	end
	if c.xp or c.tries >= 5 or (c.t and API.Now() - c.t < 5) or API.InCombat() or API.QuestLogBusy() then return c.xp end
	c.t, c.tries = API.Now(), c.tries + 1
	c.xp = API.GetQuestLogXP(q.questID, q.index)
	return c.xp
end

-- { count, xp, known, toLevel, level, enough }; nil sin misiones listas, al nivel máximo o apagado.
-- known: de cuántas se sabe la experiencia
function Lv:TurnIns()
	local cfg = Cfg()
	if not (cfg.enabled and cfg.turnIn) then return nil end
	local pl = PlayerLevel()
	if pl >= MaxLevel() then return nil end
	local r = { count = 0, xp = 0, known = 0, level = pl }
	for _, q in ipairs(Lv.LogQuests()) do
		if q.questID and ReadyToTurnIn(q) then
			r.count = r.count + 1
			local xp = RewardXP(q)
			if xp then r.xp, r.known = r.xp + xp, r.known + 1 end
		end
	end
	if r.count == 0 then return nil end
	local cur, max = num(API.Call(_G.UnitXP, "player")), num(API.Call(_G.UnitXPMax, "player"))
	if cur and max and max > 0 then
		r.toLevel = max - cur
		r.enough = r.xp >= r.toLevel
	end
	return r
end

function Lv:TurnInText(r)
	r = r or self:TurnIns()
	if not r then return nil end
	local T, short = TS.L, ns.Progress and ns.Progress.Short or tostring
	if r.enough then return string.format(T.LV_TURNIN_DING, r.count, r.level + 1, short(r.xp), short(r.toLevel)) end
	if r.known == 0 then return string.format(T.LV_TURNIN_NOXP, r.count) end
	return string.format(r.known < r.count and T.LV_TURNIN_PART or T.LV_TURNIN, r.count, short(r.xp))
end

-- Aviso (una vez por nivel) cuando entregar lo que llevas ya te sube
local turnInWarned
function Lv:CheckTurnIns()
	local pl = PlayerLevel()
	if turnInWarned == pl then return end
	local r = self:TurnIns()
	if r and r.enough then
		turnInWarned = pl
		TS.Print(self:TurnInText(r))
		return true
	end
end

local function MaxQuests()
	local CQ = _G.C_QuestLog
	local m = CQ and CQ.GetMaxNumQuestsCanAccept and num(API.Call(CQ.GetMaxNumQuestsCanAccept))
	return m or num(_G.MAX_QUESTLOG_QUESTS) or (API.IsRetail() and 35 or 20)
end

-- Abandona las misiones grises (de abajo arriba: los índices no se mueven). Devuelve cuántas.
function Lv:AbandonGrey()
	local list = self:GreyQuests()
	local CQ = _G.C_QuestLog
	local n = 0
	for i = #list, 1, -1 do
		local q = list[i]
		if CQ and CQ.SetAbandonQuest and CQ.AbandonQuest and CQ.SetSelectedQuest and q.questID then
			API.Call(CQ.SetSelectedQuest, q.questID)
			API.Call(CQ.SetAbandonQuest)
			API.Call(CQ.AbandonQuest)
			n = n + 1
		elseif _G.SelectQuestLogEntry and _G.SetAbandonQuest and _G.AbandonQuest then
			API.Call(_G.SelectQuestLogEntry, q.index)
			API.Call(_G.SetAbandonQuest)
			API.Call(_G.AbandonQuest)
			n = n + 1
		end
	end
	return n
end

local greyWarned = false
function Lv:CheckGrey()
	local cfg = Cfg()
	if not (cfg.enabled and cfg.greyWarn) or greyWarned then return end
	local all = #Lv.LogQuests()
	if all < MaxQuests() - 2 then return end
	local grey = #self:GreyQuests()
	if grey > 0 then
		greyWarned = true
		TS.Print(string.format(TS.L.LV_GREY_WARN, grey))
	end
end

local dialogs = _G.StaticPopupDialogs
if dialogs then dialogs.ALLEGRO_ABANDON_GREY = {
	text = "%s", button1 = _G.ACCEPT or "Aceptar", button2 = _G.CANCEL or "Cancelar",
	timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3,
	OnAccept = function()
		local n = Lv:AbandonGrey()
		TS.Print(string.format(TS.L.LV_GREY_DONE, n))
		TS:Send("LEVELING_CHANGED")
	end,
} end

function Lv:AskAbandonGrey()
	local list = self:GreyQuests()
	if #list == 0 then TS.Print(TS.L.LV_GREY_NONE) return false end
	local names = {}
	for i, q in ipairs(list) do if i <= 12 then names[#names + 1] = string.format("[%d] %s", q.level or 0, tostring(q.title)) end end
	local d = dialogs and dialogs.ALLEGRO_ABANDON_GREY -- 2.0.0: botones en el idioma de Allegro
	if d then d.button1, d.button2 = TS.T("Aceptar"), TS.T("Cancelar") end
	if _G.StaticPopup_Show then
		_G.StaticPopup_Show("ALLEGRO_ABANDON_GREY", string.format(TS.L.LV_GREY_CONFIRM, #list, table.concat(names, "\n")))
	end
	return true
end

function Lv:PrintGrey()
	local list = self:GreyQuests()
	if #list == 0 then TS.Print(TS.L.LV_GREY_NONE) return end
	local names = {}
	for i, q in ipairs(list) do names[i] = string.format("[%d] %s", q.level or 0, tostring(q.title)) end
	TS.Print(string.format(TS.L.LV_GREY_LIST, #list, table.concat(names, ", ")))
end

---------------------------------------------------------------------------
-- Habilidad con el arma (clientes con habilidades de arma) y mascota de cazador
---------------------------------------------------------------------------
local WEAPON_FLAVORS = { VANILLA = true, FOREVER = true, TBC = true, WRATH = true }

-- { name, cur, max } del arma de la mano derecha si va baja; nil si no
function Lv:WeaponSkill()
	if not WEAPON_FLAVORS[API.FLAVOR] then return nil end
	local ga = TS.GA
	local get = ga and ga.API and ga.API.GetWeaponSkill
	if not get then return nil end
	local ok, cur = pcall(get, 16)
	cur = ok and tonumber(cur) or nil
	if not cur then return nil end
	local max = PlayerLevel() * 5
	local link = _G.GetInventoryItemLink and API.Clean(API.Call(_G.GetInventoryItemLink, "player", 16))
	local sub = link and select(7, API.Call(API.GetItemInfo, link))
	return { name = type(sub) == "string" and sub or "?", cur = cur, max = max, low = cur < max - 25 }
end

local weaponWarned = {}
function Lv:CheckWeapon()
	local cfg = Cfg()
	if not (cfg.enabled and cfg.weaponWarn) then return end
	local w = self:WeaponSkill()
	if w and w.low and not weaponWarned[w.name .. w.max] then
		weaponWarned[w.name .. w.max] = true
		TS.Print(string.format(TS.L.LV_WEAPON, w.name, w.cur, w.max))
	end
end

local petWarnedAt = -1000
function Lv:CheckPet()
	local cfg = Cfg()
	if not (cfg.enabled and cfg.petWarn) or not _G.GetPetHappiness then return end
	local h = num(API.Call(_G.GetPetHappiness))
	if h == 1 and API.Now() - petWarnedAt > 120 then
		petWarnedAt = API.Now()
		TS.Print(TS.L.LV_PET)
		return true
	end
end

---------------------------------------------------------------------------
-- Tooltip de los enemigos
---------------------------------------------------------------------------
function Lv:AddTooltip(tt)
	if not (ns.db and Cfg().enabled and Cfg().tooltip) or not tt or tt ~= _G.GameTooltip then return end
	if tt.IsForbidden and tt:IsForbidden() then return end
	local _, unit = tt:GetUnit()
	unit = API.Clean(unit)
	if type(unit) ~= "string" then return end
	if PlayerLevel() >= MaxLevel() then return end
	local info = self:UnitXP(unit)
	if not info then return end
	if info.grey then
		tt:AddLine(TS.L.LV_TT_XP_GREY, 0.6, 0.6, 0.6)
	else
		local r = self:Remaining()
		local n = r and Lv.CountTo(r.toLevel, info.xp, 0)
		if not n then return end
		tt:AddLine(string.format(TS.L.LV_TT_XP, ns.Progress and ns.Progress.Short(info.xp) or tostring(info.xp), n), 0.85, 0.85, 0.85)
	end
	tt:Show()
end

local hooked = false
local function HookTooltip()
	if hooked then return end
	hooked = true
	local function handle(tt) pcall(Lv.AddTooltip, Lv, tt) end
	local TDP, TDT = _G.TooltipDataProcessor, _G.Enum and _G.Enum.TooltipDataType
	if TDP and TDP.AddTooltipPostCall and TDT and TDT.Unit then
		TDP.AddTooltipPostCall(TDT.Unit, handle)
	elseif _G.GameTooltip and _G.GameTooltip.HookScript then
		pcall(_G.GameTooltip.HookScript, _G.GameTooltip, "OnTooltipSetUnit", handle)
	end
end

---------------------------------------------------------------------------
-- Eventos
---------------------------------------------------------------------------
function Lv:OnLogin()
	Char()
	self:Entry()
	lastTick = API.Now()
	HookTooltip()
	local E = TS.Events
	E:Register("CHAT_MSG_COMBAT_XP_GAIN", function(_, msg) Lv:OnKillXP(API.Clean(msg)) end, "TEMPO")
	E:Register("QUEST_TURNED_IN", function(_, _, xp) Lv:OnQuestXP(xp) end, "TEMPO")
	E:Register("PLAYER_LEVEL_UP", function(_, level) Lv:OnLevelUp(level) end, "TEMPO")
	E:Register("PLAYER_DEAD", function() local e = Lv:Entry() e.deaths = e.deaths + 1 end, "TEMPO")
	E:Register("PLAYER_TARGET_CHANGED", function() Remember("target") end, "TEMPO")
	E:Register("UPDATE_MOUSEOVER_UNIT", function() Remember("mouseover") end, "TEMPO")
	E:Register("NAME_PLATE_UNIT_ADDED", function(_, unit) Remember(unit) end, "TEMPO")
	E:Register("QUEST_ACCEPTED", function() API.After(0.5, function() Lv:CheckGrey() end) end, "TEMPO")
	E:Register("PLAYER_EQUIPMENT_CHANGED", function(_, slot) if num(slot) == 16 then API.After(1, function() Lv:CheckWeapon() end) end end, "TEMPO")
	E:Register("PLAYER_LOGOUT", Account, "TEMPO")
	if _G.GetPetHappiness then
		E:Register("UNIT_HAPPINESS", function(_, unit) if unit == "pet" then Lv:CheckPet() end end, "TEMPO")
		E:Register("PET_UI_UPDATE", function() Lv:CheckPet() end, "TEMPO")
	end
	TS:Listen("TEMPO_UPDATE", Account, "TEMPO")
	local queued = false
	local function turnIns()
		if queued then return end
		queued = true
		API.After(1, function()
			queued = false
			Lv:CheckTurnIns()
			TS:Send("LEVELING_CHANGED")
		end)
	end
	TS:Listen("QUESTLOG_CHANGED", turnIns, "TEMPO")
	TS:Listen("COMBAT_END", turnIns, "TEMPO")
	API.After(8, function() Lv:CheckWeapon() Lv:CheckPet() end)
end
