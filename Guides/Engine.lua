-- Tempo Suite - Guides/Engine.lua
-- Motor de las guías: qué pasos se ven, cuándo se completa cada uno, la flecha hacia el
-- siguiente punto y la ayuda con las misiones (aceptar/entregar las de la guía).
--
-- Cada paso tiene elementos. Algunos se completan solos al pasar algo en el juego
-- (.accept, .turnin, .complete, .collect, .xp, .train, .zone...), otros son condiciones que
-- deciden si el paso te toca (.isOnQuest, .zoneskip, .money, .maxlevel...) y otros solo
-- informan (.mob, .target, .use...). Un paso sin nada automático se marca con un clic.
local _, TS = ...
local API = TS.API
local G = TS.Guide
local P = G.Parser
local Call = API.Call

G.DEFAULTS = {
	enabled = true,          -- mostrar la ventana de guía
	arrow = true,            -- flecha hacia el siguiente punto
	autoQuests = true,       -- aceptar y entregar las misiones de la guía (Mayús lo evita)
	autoSkip = true,         -- saltar solos los pasos que ya tenías hechos (misiones entregadas...)
	pins = true,             -- número de los próximos pasos en el mapa y el minimapa
	pinCount = 8,
	names = {},              -- nombres de PNJ en tu idioma aprendidos en el juego (por idioma)
	autoNext = true,         -- al acabar una guía, cargar la siguiente
	xprate = 1,              -- ritmo de experiencia del reino
	dungeons = {},           -- mazmorras que quieres hacer (pasos .dungeon)
	ssf = false,             -- sin casa de subastas ni comercio
	window = { point = { "TOPRIGHT", "TOPRIGHT", -345, -250 }, scale = 1, alpha = 1, locked = false, width = 290, collapsed = false, list = true, listRows = 8 },
}
G.CHAR_DEFAULTS = { current = nil, progress = {} }

local QUEST_CMDS = { accept = true, turnin = true, complete = true, acceptmultiple = true }

---------------------------------------------------------------------------
-- Estado del jugador en el juego (misiones, objetos, hechizos...)
---------------------------------------------------------------------------
local Q = {}
G.Quest = Q

function Q.TurnedIn(id) return API.IsQuestCompleted(id) end

function Q.OnQuest(id)
	local QL = C_QuestLog
	if QL and QL.IsOnQuest then
		local v = Call(QL.IsOnQuest, id)
		if v ~= nil then return v and true or false end
	end
	if QL and QL.GetLogIndexForQuestID then
		local i = Call(QL.GetLogIndexForQuestID, id)
		return (i or 0) > 0
	end
	if GetQuestLogIndexByID then return (Call(GetQuestLogIndexByID, id) or 0) > 0 end
	local QD = TS.QR.QuestData
	return QD and QD.quests and QD.quests[id] ~= nil or false
end

function Q.IsComplete(id)
	local QD = TS.QR.QuestData
	local q = QD and QD.quests and QD.quests[id]
	if q then return q.complete and true or false end
	local QL = C_QuestLog
	if QL and QL.IsComplete then return Call(QL.IsComplete, id) and true or false end
	return false
end

function Q.Objectives(id)
	local QL = C_QuestLog
	if QL and QL.GetQuestObjectives then
		local t = Call(QL.GetQuestObjectives, id)
		if type(t) == "table" and #t > 0 then return t end
	end
	local QD = TS.QR.QuestData
	local q = QD and QD.quests and QD.quests[id]
	if q then
		local out = {}
		for i, o in ipairs(q.objectives) do
			out[i] = { text = o.text, finished = o.finished, numFulfilled = o.have, numRequired = o.need }
		end
		return out
	end
	return {}
end

function Q.Name(id)
	local QD = TS.QR.QuestData
	local q = QD and QD.quests and QD.quests[id]
	if q and q.title then return q.title end
	if C_QuestLog then
		-- Retail: GetTitleForQuestID · Classic: GetQuestInfo (devuelve el título)
		local fn = C_QuestLog.GetTitleForQuestID or C_QuestLog.GetQuestInfo
		local n = fn and Call(fn, id)
		if type(n) == "string" and n ~= "" then return n end
	end
	-- registro de misiones clásico
	if GetQuestLogTitle and GetNumQuestLogEntries then
		for i = 1, (Call(GetNumQuestLogEntries) or 0) + 40 do
			local title, _, _, isHeader, _, _, _, qid = Call(GetQuestLogTitle, i)
			if not title then break end
			if not isHeader and qid == id then return title end
		end
	end
	-- el nombre que da la propia guía (".accept 123 >>Acepta la misión X")
	local h = G.active
	if not h then return "Misión " .. tostring(id) end
	if Q.namesOf ~= h then Q.namesOf, Q.names = h, {} end
	local cached = Q.names[id]
	if cached ~= nil then return cached or ("Misión " .. tostring(id)) end
	local sid = tostring(id)
	for _, s in ipairs(h and h.steps or {}) do
		for _, el in ipairs(s.elements) do
			if QUEST_CMDS[el.cmd] and el.args[1] == sid and el.text then
				local n = el.text:match("[Mm]isi[oó]n%s+(.+)$") or el.text:match("[Qq]uest%s+(.+)$")
				if n and n ~= "" then
					n = n:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|c#%a", ""):gsub("|r", "")
					Q.names[id] = n
					return n
				end
			end
		end
	end
	Q.names[id] = false
	return "Misión " .. tostring(id)
end

local function ItemCount(id)
	local f = (C_Item and C_Item.GetItemCount) or GetItemCount
	return tonumber(Call(f, id)) or 0
end

local function KnowsSpell(id)
	if IsPlayerSpell and Call(IsPlayerSpell, id) then return true end
	if IsSpellKnown and Call(IsSpellKnown, id) then return true end
	return false
end

local function ItemName(id)
	local f = (C_Item and C_Item.GetItemInfo) or GetItemInfo
	return (Call(f, id)) or ("#" .. tostring(id))
end

local function SpellName(id)
	if C_Spell and C_Spell.GetSpellName then return Call(C_Spell.GetSpellName, id) end
	return (Call(GetSpellInfo, id))
end

local function CurrentMap()
	return C_Map and C_Map.GetBestMapForUnit and Call(C_Map.GetBestMapForUnit, "player")
end

-- ¿Estás en esa zona (o dentro de ella)?
local function InZone(mapID)
	local m = CurrentMap()
	local guard = 0
	while m and guard < 6 do
		if m == mapID then return true end
		local info = C_Map.GetMapInfo and C_Map.GetMapInfo(m)
		m = info and info.parentMapID
		if m == 0 then m = nil end
		guard = guard + 1
	end
	return false
end

local function InSubzone(areaID)
	local name = C_Map and C_Map.GetAreaInfo and Call(C_Map.GetAreaInfo, tonumber(areaID))
	if not name then return false end
	return (GetSubZoneText and GetSubZoneText() == name) or (GetMinimapZoneText and GetMinimapZoneText() == name)
end

-- Profesiones: nombre de la guía -> hechizo de la profesión (su nombre está en el idioma del juego)
local SKILL_SPELL = {
	cooking = 2550, firstaid = 3273, fishing = 7620, mining = 2575, herbalism = 2366, skinning = 8613,
	alchemy = 2259, blacksmithing = 2018, enchanting = 7411, engineering = 4036, leatherworking = 2108,
	tailoring = 3908, jewelcrafting = 25229, lockpicking = 1809,
}
local function SkillLevel(key)
	local spell = SKILL_SPELL[(key or ""):lower():gsub("[%s_]", "")]
	local name = spell and SpellName(spell)
	if not name or not GetNumSkillLines then return 0 end
	for i = 1, (Call(GetNumSkillLines) or 0) do
		local skillName, _, _, rank = Call(GetSkillLineInfo, i)
		if skillName == name then return tonumber(rank) or 0 end
	end
	return 0
end

local STANDING = { hated = 1, hostile = 2, unfriendly = 3, neutral = 4, friendly = 5, honored = 6, revered = 7, exalted = 8 }

local function HasAura(spellID)
	local found = false
	API.ForEachPlayerBuff(function(_, id) if id == spellID then found = true end end)
	return found
end

-- "<0.25" / ">0.01" -> operador, número
local function OpNum(s)
	if not s then return nil end
	local op, n = tostring(s):match("^%s*([<>]?)%s*(-?[%d%.]+)")
	return op, tonumber(n)
end
local function Compare(value, op, n)
	if op == "<" then return value < n end
	if op == ">" then return value > n end
	return value >= n
end

-- ".xp 11+6375" / ".xp 20-3900" / ".xp 7.5" / ".xp <10" -> ¿has llegado?
local function XPReached(spec)
	local op, rest = tostring(spec or ""):match("^%s*([<>]?)%s*(.-)%s*$")
	local level, sign, num = rest:match("^(%d+)%s*([%+%-%.]?)%s*(%d*)")
	level = tonumber(level)
	if not level then return false, op end
	local myLevel = UnitLevel("player") or 1
	local reached
	if myLevel > level then reached = true
	elseif myLevel < level then reached = false
	else
		local xp, maxXp = UnitXP("player") or 0, UnitXPMax("player") or 1
		num = tonumber(num)
		if sign == "+" and num then reached = xp >= num
		elseif sign == "-" and num then reached = (maxXp - xp) <= num
		elseif sign == "." and num then reached = xp / maxXp >= tonumber("0." .. num)
		else reached = true end
	end
	return reached, op
end
G.XPReached = XPReached

---------------------------------------------------------------------------
-- Estado de la guía activa
---------------------------------------------------------------------------
G.active = nil      -- guía (con pasos)
G.state = nil       -- progreso del personaje en esa guía
G.view = {}         -- pasos que se ven ahora { paso, ... }
local events = {}   -- cosas que han pasado mientras el paso estaba a la vista ("i:j" -> true)

local function ElKey(el)
	local k = el.key
	if not k then
		k = el.step.index .. ":" .. el.index
		el.key = k
	end
	return k
end

local function ElApplies(el)
	return G.Applies(el.filter)
end

-- Elementos que deciden si el paso te toca: devuelve false si hay que saltarlo
local function ConditionOk(el)
	local c, a = el.cmd, el.args
	if c == "isonquest" then
		for _, v in ipairs(a) do if Q.OnQuest(tonumber(v)) then return true end end
		return false
	elseif c == "isnotonquest" then
		for _, v in ipairs(a) do if Q.OnQuest(tonumber(v)) then return false end end
		return true
	elseif c == "isquestcomplete" then
		for _, v in ipairs(a) do
			local id = tonumber(v)
			if Q.OnQuest(id) and Q.IsComplete(id) then return true end
		end
		return false
	elseif c == "isquestturnedin" then
		for _, v in ipairs(a) do if Q.TurnedIn(tonumber(v)) then return true end end
		return false
	elseif c == "isquestavailable" then
		for _, v in ipairs(a) do
			local id = tonumber(v)
			if id and not Q.TurnedIn(id) and not Q.OnQuest(id) then return true end
		end
		return false
	elseif c == "zoneskip" then
		local inside = InZone(G.MapID(a[1]))
		if a[2] == "1" then return inside end
		return not inside
	elseif c == "subzoneskip" then
		local inside = InSubzone(a[1])
		if a[2] == "1" then return inside end
		return not inside
	elseif c == "maxlevel" then
		local n = tonumber(a[1])
		return not n or (UnitLevel("player") or 1) <= n
	elseif c == "money" then
		local op, n = OpNum(a[1])
		if not n then return true end
		local gold = (GetMoney and GetMoney() or 0) / 10000
		local cond = (op == "<") and gold < n or gold > n
		return not cond
	elseif c == "itemcount" then
		local spec = a[#a]
		local last = a[#a]
		if last == "1" and #a >= 3 then spec = a[#a - 1] end
		local op, n = OpNum(spec)
		if not n then return true end
		local total = 0
		for id in tostring(a[1]):gmatch("%d+") do total = total + ItemCount(tonumber(id)) end
		return Compare(total, op, n)
	elseif c == "itemstat" then
		local slot, stat = tonumber(a[1]), a[2]
		local op, n = OpNum(a[3])
		if not (slot and stat and n) then return true end
		local link = GetInventoryItemLink and GetInventoryItemLink("player", slot)
		local v = 0
		if link then
			local stats = Call((C_Item and C_Item.GetItemStats) or GetItemStats, link)
			v = stats and tonumber(stats[stat]) or 0
		end
		return Compare(v, op, n)
	elseif c == "dungeon" then
		local want = G.db and G.db.dungeons or {}
		for _, d in ipairs(a) do
			local neg = d:sub(1, 1) == "!"
			local key = (neg and d:sub(2) or d):upper()
			local on = want[key] == true
			if neg == on then return false end
		end
		return true
	elseif c == "xp" and a[2] == "1" then
		local reached, op = XPReached(a[1])
		if op == "<" then return reached end
		return not reached
	elseif c == "skill" and a[3] == "1" then
		local op, n = OpNum(a[2])
		if not n then return true end
		local cond = Compare(SkillLevel(a[1]), op, n)
		return not cond
	elseif c == "reputation" and a[#a] == "1" then
		local target = STANDING[(a[2] or ""):lower()]
		if not (target and GetFactionInfoByID) then return true end
		local standing = select(3, Call(GetFactionInfoByID, tonumber(a[1]))) or 0
		return standing < target
	end
	return true
end

-- ¿Este elemento se completa solo? Devuelve true/false, o nil si solo informa
local function ElDone(el)
	local c, a = el.cmd, el.args
	local id = tonumber(a[1])
	if c == "accept" or c == "acceptmultiple" then
		local all = true
		for _, v in ipairs(a) do
			local qid = tonumber(v)
			if qid and not (Q.OnQuest(qid) or Q.TurnedIn(qid)) then all = false end
		end
		return all
	elseif c == "turnin" then
		return id and Q.TurnedIn(id) or false
	elseif c == "complete" then
		if not id then return nil end
		if Q.TurnedIn(id) then return true end
		if not Q.OnQuest(id) then return false end
		if Q.IsComplete(id) then return true end
		local n = tonumber(a[2])
		local objs = Q.Objectives(id)
		local o = n and objs[n]
		return o and o.finished and true or false
	elseif c == "collect" then
		local need = tonumber(a[2]) or 1
		local qid, obj = tonumber(a[3]), tonumber(a[4])
		if qid then
			if Q.TurnedIn(qid) then return true end
			if obj and Q.OnQuest(qid) then
				local o = Q.Objectives(qid)[obj]
				if o and o.finished then return true end
			end
		end
		return id and ItemCount(id) >= need or false
	elseif c == "xp" then
		if a[2] == "1" then return nil end
		return (XPReached(a[1]))
	elseif c == "train" then
		return id and KnowsSpell(id) or false
	elseif c == "zone" then
		local m = G.MapID(a[1])
		return m and InZone(m) or false
	elseif c == "subzone" then
		return InSubzone(a[1])
	elseif c == "goto" then
		-- con radio y sin el ",0" final: el paso se completa al llegar
		if a[4] and a[5] ~= "0" and tonumber(a[4]) and tonumber(a[4]) > 0 then
			return events[ElKey(el)] == true
		end
		return nil
	elseif c == "equip" then
		local item = tonumber(a[2])
		if not (id and item) then return nil end
		return (GetInventoryItemID and GetInventoryItemID("player", id)) == item
	elseif c == "abandon" then
		return id and not Q.OnQuest(id) or false
	elseif c == "destroy" then
		return id and ItemCount(id) == 0 or false
	elseif c == "aura" then
		if not id then return nil end
		if id < 0 then return not HasAura(-id) end
		return HasAura(id)
	elseif c == "skill" then
		if a[3] == "1" then return nil end
		local op, n = OpNum(a[2])
		if not n then return nil end
		return Compare(SkillLevel(a[1]), op, n)
	elseif c == "reputation" then
		if a[#a] == "1" then return nil end
		local target = STANDING[(a[2] or ""):lower()]
		if not (target and GetFactionInfoByID) then return nil end
		local standing = select(3, Call(GetFactionInfoByID, id)) or 0
		return standing >= target
	elseif c == "fp" or c == "fly" or c == "home" or c == "hs" or c == "vendor" or c == "trainer"
		or c == "cast" or c == "usespell" or c == "deathskip" then
		return events[ElKey(el)] == true
	end
	return nil
end
G.ElDone = ElDone

-- ¿Se puede hacer algo con este elemento? (para los pasos "#optional")
local function Actionable(el)
	local c, id = el.cmd, tonumber(el.args[1])
	if c == "accept" then return id and not Q.TurnedIn(id) and not Q.OnQuest(id) end
	if c == "turnin" or c == "complete" then return id and Q.OnQuest(id) end
	if c == "collect" then
		local qid = tonumber(el.args[3])
		if qid then return Q.OnQuest(qid) end
		return true
	end
	return true
end

local function GameTagsOk(tags)
	local any = false
	for tag in pairs(tags) do
		local game = G.GAME_TAGS[tag]
		if game then
			any = true
			if game == G.GAME then return true end
		end
	end
	return not any
end

-- ¿Te toca por personaje y reino? (sin mirar el estado de las misiones: es lo que numera la lista)
function G:StaticApplies(s)
	if s.applies == false or not G.Applies(s.filter) then return false end
	local t = s.tags
	if not GameTagsOk(t) or t.som then return false end
	if t.season and tonumber(t.season) ~= (G.player.season == 2 and 2 or 0) then return false end
	if t.hardcore and not G.player.hardcore then return false end
	if t.softcore and G.player.hardcore then return false end
	if t.ssf and not (G.db and G.db.ssf) then return false end
	if t.ah and G.db and G.db.ssf then return false end
	if t.xprate and not G.XPRateOk(t.xprate) then return false end
	return true
end

-- Lista numerada de los pasos de la guía activa que te tocan (se rehace al cambiar de guía u opciones)
function G:StepList()
	local h = self.active
	if not h then return {}, {} end
	local key = tostring(self.db and self.db.ssf) .. tostring(self.db and self.db.xprate)
	if h.list and h.listKey == key then return h.list, h.listOrd end
	local list, ord = {}, {}
	for i, s in ipairs(h.steps) do
		if self:StaticApplies(s) then
			list[#list + 1] = s
			ord[i] = #list
		end
	end
	h.list, h.listOrd, h.listKey = list, ord, key
	return list, ord
end

-- ¿Este paso te toca?
function G:StepApplies(s)
	if s.applies == false then return false end
	if not G.Applies(s.filter) then return false end
	local t = s.tags
	if not GameTagsOk(t) then return false end
	if t.som then return false end
	if t.season and tonumber(t.season) ~= (G.player.season == 2 and 2 or 0) then return false end
	if t.hardcore and not G.player.hardcore then return false end
	if t.softcore and G.player.hardcore then return false end
	if t.ssf and not (G.db and G.db.ssf) then return false end
	if t.ah and G.db and G.db.ssf then return false end
	if t.xprate and not G.XPRateOk(t.xprate) then return false end
	if type(t.requires) == "string" then
		local idx = self.active.labels[t.requires]
		if idx and not (self.state.done[idx] and not self.state.skip[idx]) then return false end
	end
	local hasQuest, actionable = false, false
	for _, el in ipairs(s.elements) do
		if ElApplies(el) then
			if not ConditionOk(el) then return false end
			if QUEST_CMDS[el.cmd] or (el.cmd == "collect" and el.args[3]) then
				hasQuest = true
				if Actionable(el) then actionable = true end
			end
		end
	end
	if t.optional and hasQuest and not actionable then return false end
	return true
end

-- Índice del paso al que apunta "#completewith"
local function TargetIndex(s)
	local target = s.tags.completewith
	if target == "next" or target == true then
		for i = s.index + 1, #G.active.steps do
			local n = G.active.steps[i]
			if not n.tags.completewith and G:StepApplies(n) then return i end
		end
		return #G.active.steps + 1
	end
	return G.active.labels[target] or (#G.active.steps + 1)
end

-- ¿Está hecho el paso? (manual, o todos sus elementos automáticos hechos)
function G:StepDone(s)
	local st = self.state
	if st.done[s.index] then return true end
	if s.tags.completewith then
		local ti = TargetIndex(s)
		if st.done[ti] or (st.pos or 1) > ti then return true end
	end
	local any, all = false, true
	for _, el in ipairs(s.elements) do
		if ElApplies(el) then
			local d = ElDone(el)
			if d ~= nil then
				any = true
				if not d then all = false end
			end
		end
	end
	return any and all
end

-- ¿Necesita que lo marques a mano? (no tiene nada que se complete solo)
function G:StepManual(s)
	if s.tags.completewith then return false end
	for _, el in ipairs(s.elements) do
		if ElApplies(el) and ElDone(el) ~= nil then return false end
	end
	return true
end

---------------------------------------------------------------------------
-- Elegir y avanzar
---------------------------------------------------------------------------
local function Progress(key)
	local char = G.char
	char.progress[key] = char.progress[key] or { pos = 1, done = {}, skip = {}, sticky = {} }
	local p = char.progress[key]
	p.done, p.skip, p.sticky = p.done or {}, p.skip or {}, p.sticky or {}
	return p
end

function G:Load(key, silent)
	local h = self.guides[key]
	if not h then return false end
	if self.active and self.active ~= h then P.Release(self.active) end
	P.Parse(h)
	for i, s in ipairs(h.steps) do
		for j, el in ipairs(s.elements) do el.index = j end
		s.index = i
	end
	self.active = h
	self.char.current = key
	self.state = Progress(key)
	wipe(events)
	self.lastArrow = nil
	if not silent then TS.Print(string.format("Guía: |cffffd200%s|r (%s)", self:DisplayName(h), h.group)) end
	self:Evaluate(true)
	TS:Send("GUIDE_CHANGED", h)
	return true
end

function G:Unload()
	if self.active then P.Release(self.active) end
	self.active, self.state = nil, nil
	self.char.current = nil
	wipe(self.view)
	self:ClearArrow()
	TS:Send("GUIDE_CHANGED", nil)
end

-- Recalcula qué pasos se ven y avanza lo que ya está hecho
function G:Evaluate()
	local h, st = self.active, self.state
	if not (h and st) then return end
	G.viewVersion = G.viewVersion + 1
	local steps = h.steps
	-- pasos fijos (#sticky) que ya quedaron atrás pero aún no están hechos
	local sticky = {}
	for idx in pairs(st.sticky) do
		local s = steps[idx]
		if s and idx < (st.pos or 1) and not st.skip[idx] and self:StepApplies(s) and not self:StepDone(s) then
			sticky[#sticky + 1] = s
		elseif idx < (st.pos or 1) then
			st.sticky[idx] = nil
		end
	end
	table.sort(sticky, function(x, y) return x.index < y.index end)
	-- pasos desde la posición actual hasta el primero "normal" sin hacer. Si alguno se acaba de
	-- dar por hecho se repite (eso puede cerrar un "mientras tanto" que estaba delante).
	-- Pasos que no se saltan aunque ya estén hechos: el que elegiste a mano (lista, "<", reiniciar)
	-- y, con "saltar pasos ya hechos" desactivado, cualquiera que ya estaba hecho al llegar a él.
	-- Se quedan a la vista hasta que los marcas o los saltas; si se completan mientras los ves, avanza.
	st.entry = st.entry or {}
	local keepAll = self.db and self.db.autoSkip == false
	local function Kept(i, s, done)
		if s.tags.completewith or st.done[i] then return false end
		if not (keepAll or st.hold == i) then return false end
		if st.entry[i] == nil then st.entry[i] = done and "done" or "open" end
		return st.entry[i] == "done" and done
	end
	local view, first
	for _ = 1, 4 do
		local changed = false
		view, first = {}, nil
		local i = st.pos or 1
		while i <= #steps do
			local s = steps[i]
			local applies = not st.skip[i] and (self:StepApplies(s) or (st.hold == i and self:StaticApplies(s)))
			local done = applies and self:StepDone(s)
			if applies and (not done or Kept(i, s, done)) then
				first = first or i
				view[#view + 1] = s
				if s.tags.sticky then st.sticky[i] = true end
				if (not s.tags.completewith and not s.tags.sticky) or #view >= 6 then break end
			elseif applies and not st.done[i] and not s.tags.completewith then
				-- hecho: se guarda para no volver a comprobarlo (aunque luego gastes el objeto, etc.)
				st.done[i] = true
				changed = true
			end
			i = i + 1
		end
		if not changed then break end
	end
	for k = #sticky, 1, -1 do table.insert(view, 1, sticky[k]) end
	st.pos = first or (#steps + 1)
	self.view = view
	-- las auras cambian sin parar en combate: solo se escuchan si algún paso a la vista las mira
	local aura = false
	for _, s in ipairs(view) do
		for _, el in ipairs(s.elements) do
			if el.cmd == "aura" then aura = true break end
		end
		if aura then break end
	end
	self.needsAura = aura
	-- guía terminada
	if not first then
		self:Finished()
	end
	self:UpdateArrow()
	TS:Send("GUIDE_UPDATED")
end

function G:Finished()
	local h = self.active
	if not h or self.finishedKey == h.key then return end
	self.finishedKey = h.key
	local nextGuide = self:FindNext(h)
	if nextGuide and self.db.autoNext then
		TS.Print(string.format("Guía terminada. Siguiente: |cffffd200%s|r", self:DisplayName(nextGuide)))
		API.After(0.5, function()
			self.finishedKey = nil
			self:Load(nextGuide.key, true)
		end)
	elseif self:NextName(h) then
		TS.Print(string.format("Guía terminada. La siguiente (%s) no está incluida: elige otra con /tempo guia.", self:NextName(h)))
	else
		TS.Print("Guía terminada.")
	end
end

-- Marca a mano (clic en la casilla) / salta / vuelve atrás
function G:Complete(s)
	if not (s and self.state) then return end
	if self.state.hold == s.index then self.state.hold = nil end
	self.state.done[s.index] = true
	self.state.sticky[s.index] = nil
	self:Evaluate()
end

function G:Skip()
	local s = self.view[#self.view]
	if not s then return end
	self.state.hold = nil
	for _, v in ipairs(self.view) do
		if not v.tags.sticky then
			self.state.skip[v.index] = true
			self.state.done[v.index] = true
		end
	end
	self:Evaluate()
end

function G:Back()
	local st = self.state
	if not st then return end
	local i = (st.pos or 1) - 1
	while i >= 1 do
		local s = self.active.steps[i]
		if self:StaticApplies(s) and not s.tags.completewith then
			st.done[i], st.skip[i] = nil, nil
			st.pos = i
			self:Hold(i)
			break
		end
		st.done[i], st.skip[i] = nil, nil
		i = i - 1
	end
	wipe(events)
	self:Evaluate()
end

function G:GoTo(index)
	local st = self.state
	if not st then return end
	-- los pasos de después que ya habías hecho siguen hechos: al acabar este vuelves a donde ibas
	st.done[index], st.skip[index] = nil, nil
	for i = 1, index - 1 do
		if not st.done[i] then st.done[i], st.skip[i] = true, true end
	end
	st.pos = index
	self:Hold(index)
	wipe(events)
	self:Evaluate()
end

-- El paso elegido a mano se queda a la vista aunque ya esté hecho (hasta que lo marques o lo saltes)
function G:Hold(index)
	local st = self.state
	st.hold = index
	st.entry = {}
end

function G:Reset()
	if not self.active then return end
	self.char.progress[self.active.key] = nil
	self.state = Progress(self.active.key)
	wipe(events)
	-- empieza en el primer paso que te toca, aunque ya lo tengas hecho
	local list = self:StepList()
	if list[1] then self:Hold(list[1].index) end
	self:Evaluate()
end

-- Progreso: número del paso actual en la lista de pasos que te tocan / total
function G:ProgressInfo()
	local h, st = self.active, self.state
	if not (h and st) then return 0, 0 end
	local list, ord = self:StepList()
	local pos = st.pos or 1
	if pos > #h.steps then return #list + 1, #list end
	for i = pos, #h.steps do
		if ord[i] then return ord[i], #list end
	end
	return #list + 1, #list
end

---------------------------------------------------------------------------
-- Puntos del mapa y flecha
---------------------------------------------------------------------------
-- Puntos de un paso; se guardan en el propio paso hasta que cambian los filtros o la vista
local NONE = {}
local function GotoPoints(s)
	if s.pointsVersion == G.viewVersion then return s.points end
	local pts = {}
	local els = s.elements
	for i, el in ipairs(els) do
		if (el.cmd == "goto" or el.cmd == "waypoint") and ElApplies(el) then
			local mapID, x, y = G.ResolvePoint(el.args[1], el.args[2], el.args[3])
			if mapID then
				-- lo que se hace en ese sitio: el primer elemento que se completa solo tras el punto
				local after
				for k = i + 1, #els do
					local e = els[k]
					if e.cmd == "goto" or e.cmd == "waypoint" then break end
					if QUEST_CMDS[e.cmd] or e.cmd == "collect" or e.cmd == "fp" or e.cmd == "home"
						or e.cmd == "trainer" or e.cmd == "vendor" or e.cmd == "train" then
						after = e
						break
					end
				end
				pts[#pts + 1] = {
					el = el, mapID = mapID, x = x, y = y, radius = tonumber(el.args[4]),
					waypoint = el.args[5] == "0" or el.cmd == "waypoint", after = after,
				}
			end
		end
	end
	if #pts == 0 then pts = NONE end
	s.points, s.pointsVersion = pts, G.viewVersion
	return pts
end
G.GotoPoints = GotoPoints

-- Punto al que apuntar en un paso: el primer punto de paso no visitado o el destino final
local function StepTarget(s)
	local pts = GotoPoints(s)
	if #pts == 0 then return nil end
	for _, p in ipairs(pts) do
		-- se salta el punto al que ya has llegado y el de algo que ya está hecho
		if not events[ElKey(p.el)] and not (p.after and ElApplies(p.after) and ElDone(p.after) == true) then return p end
	end
	-- todos visitados: en los pasos con "#loop" se vuelve a empezar
	if s.tags["loop"] then
		for _, p in ipairs(pts) do events[ElKey(p.el)] = nil end
		return pts[1]
	end
	return pts[#pts]
end

function G:CurrentTarget()
	-- el paso principal manda; si no tiene puntos, el de un paso de fondo
	for k = #self.view, 1, -1 do
		local p = StepTarget(self.view[k])
		if p then return p, self.view[k] end
	end
end

function G:StepTitle(s)
	for _, el in ipairs(s.elements) do
		if ElApplies(el) and (el.cmd == "target" or el.cmd == "mob") and el.args[1] then return el.args[1] end
	end
	for _, el in ipairs(s.elements) do
		if ElApplies(el) and (el.cmd == "accept" or el.cmd == "turnin" or el.cmd == "complete") then
			return Q.Name(tonumber(el.args[1]))
		end
	end
	return self.active and self:DisplayName(self.active) or "Guía"
end

function G:ClearArrow()
	local AR = TS.QR and TS.QR.Arrow
	if AR and self.arrowOwned and AR.Clear then
		-- solo si la flecha sigue siendo la de la guía (no la que pusiste tú en el mapa)
		local t = AR.GetTarget and AR:GetTarget()
		if not t or t.source == "guide" then AR:Clear() end
	end
	self.arrowOwned, self.lastArrow = nil, nil
end

function G:UpdateArrow()
	if not (self.db and self.db.enabled and self.db.arrow) then
		self:ClearArrow()
		return
	end
	local AR = TS.QR and TS.QR.Arrow
	if not (AR and AR.SetTarget and TS:IsActive("QR")) then return end
	local p, s = self:CurrentTarget()
	if not p then
		if self.arrowOwned then self:ClearArrow() end
		return
	end
	local title = self:StepTitle(s)
	local last = self.lastArrow
	if last and last[1] == p.mapID and last[2] == p.x and last[3] == p.y and last[4] == title then return end
	self.lastArrow = { p.mapID, p.x, p.y, title }
	self.arrowOwned = true
	AR:SetTarget(p.mapID, p.x, p.y, title, nil, { silent = true, keep = true, source = "guide" })
end

-- Llegar a los puntos (cada medio segundo)
local function Tick()
	if not (G.active and G.state and G.db and G.db.enabled) then return end
	local AR = TS.QR and TS.QR.Arrow
	if not (AR and AR.Vector) then return end
	local changed = false
	for _, s in ipairs(G.view) do
		for _, p in ipairs(GotoPoints(s)) do
			local key = ElKey(p.el)
			if not events[key] then
				local d = AR:Vector(p.mapID, p.x, p.y)
				local r = p.radius and p.radius > 0 and p.radius or 0
				if d and r > 0 and d <= r then
					events[key] = true
					changed = true
				end
			end
		end
	end
	if changed then G:Evaluate() else G:UpdateArrow() end
end

---------------------------------------------------------------------------
-- Cosas que pasan en el juego mientras un paso está a la vista
---------------------------------------------------------------------------
local function MarkEvent(cmds, match)
	local hit = false
	for _, s in ipairs(G.view) do
		for _, el in ipairs(s.elements) do
			if cmds[el.cmd] and ElApplies(el) and (not match or match(el)) then
				events[ElKey(el)] = true
				hit = true
			end
		end
	end
	if hit then G:Evaluate() end
end
G.MarkEvent = MarkEvent

local function Request()
	if not G.active then return end
	if G.timer then return end
	G.timer = true
	API.After(0.2, function()
		G.timer = nil
		G:Evaluate()
	end)
end
G.Request = Request

---------------------------------------------------------------------------
-- Ayuda con las misiones de la guía (aceptar / entregar). Mayús pulsada: no hace nada.
---------------------------------------------------------------------------
local function GuideQuests(cmd)
	local set = {}
	for _, s in ipairs(G.view) do
		for _, el in ipairs(s.elements) do
			if (el.cmd == cmd or (cmd == "accept" and el.cmd == "acceptmultiple")) and ElApplies(el) then
				for _, v in ipairs(el.args) do
					local id = tonumber(v)
					if id then set[id] = true end
				end
			end
		end
	end
	return set
end
G.GuideQuests = GuideQuests

local function AutoOk(kind)
	if not (G.active and G.db and G.db.enabled and G.db.autoQuests) then return false end
	if IsShiftKeyDown and IsShiftKeyDown() then return false end
	-- si Quest Radar ya acepta/entrega solo, que lo haga él
	local qr = TS.QR.db and TS.QR.db.auto
	if qr and TS:IsActive("QR") and ((kind == "accept" and qr.accept) or (kind == "turnin" and qr.turnIn)) then
		return false
	end
	return true
end

local function QuestFrameID()
	return GetQuestID and Call(GetQuestID) or nil
end

local function OnQuestDetail()
	if not AutoOk("accept") then return end
	local id = QuestFrameID()
	if id and GuideQuests("accept")[id] and AcceptQuest then AcceptQuest() end
end

local function OnQuestProgress()
	if not AutoOk("turnin") then return end
	local id = QuestFrameID()
	if id and GuideQuests("turnin")[id] and IsQuestCompletable and IsQuestCompletable() and CompleteQuest then
		CompleteQuest()
	end
end

local function OnQuestComplete()
	if not AutoOk("turnin") then return end
	local id = QuestFrameID()
	if not (id and GuideQuests("turnin")[id]) then return end
	local n = GetNumQuestChoices and GetNumQuestChoices() or 0
	-- con varias recompensas a elegir, eliges tú (Tempo te marca la mejor)
	if n <= 1 and GetQuestReward then GetQuestReward(n) end
end

local function OnGossip()
	local GI = C_GossipInfo
	if not GI then return end
	if AutoOk("turnin") and GI.GetActiveQuests and GI.SelectActiveQuest then
		local turn = GuideQuests("turnin")
		for _, q in ipairs(Call(GI.GetActiveQuests) or {}) do
			if q.questID and turn[q.questID] and q.isComplete then
				GI.SelectActiveQuest(q.questID)
				return
			end
		end
	end
	if AutoOk("accept") and GI.GetAvailableQuests and GI.SelectAvailableQuest then
		local acc = GuideQuests("accept")
		for _, q in ipairs(Call(GI.GetAvailableQuests) or {}) do
			if q.questID and acc[q.questID] then
				GI.SelectAvailableQuest(q.questID)
				return
			end
		end
	end
end

-- Ventana de misiones sin diálogo (varias misiones en un PNJ)
local function OnGreeting()
	if AutoOk("turnin") and GetNumActiveQuests and GetActiveQuestID and SelectActiveQuest then
		local turn = GuideQuests("turnin")
		for i = 1, GetNumActiveQuests() do
			local id = Call(GetActiveQuestID, i)
			if id and turn[id] then SelectActiveQuest(i) return end
		end
	end
	if AutoOk("accept") and GetNumAvailableQuests and SelectAvailableQuest then
		local acc = GuideQuests("accept")
		for i = 1, GetNumAvailableQuests() do
			local id = GetAvailableQuestInfo and select(5, Call(GetAvailableQuestInfo, i))
			if id and acc[id] then SelectAvailableQuest(i) return end
		end
	end
end

---------------------------------------------------------------------------
-- Arranque
---------------------------------------------------------------------------
local function On(event, fn) TS.Events:Register(event, fn, "GUIDE") end

TS:Listen("SUITE_LOADED", function()
	local acct, char = TS:ModuleDB("guide")
	TS.ApplyDefaults(acct, G.DEFAULTS)
	TS.ApplyDefaults(char, G.CHAR_DEFAULTS)
	G.db, G.char = acct, char
end, "CORE")

TS:Listen("SUITE_READY", function()
	if not TS:IsActive("GUIDE") then return end
	G:RefreshPlayer()
	G:ResetFilterCache()
	-- progreso guardado con claves antiguas (la guía cambió de grupo)
	local progress, moved = G.char.progress, {}
	for old in pairs(progress) do
		local new = not G.guides[old] and G:ResolveKey(old)
		if new then moved[old] = new end
	end
	for old, new in pairs(moved) do
		if not progress[new] then progress[new] = progress[old] end
		progress[old] = nil
	end
	G.char.current = G:ResolveKey(G.char.current) or G.char.current
	local key = G.char.current
	if key and G.guides[key] then
		G:Load(key, true)
	elseif G.count > 0 and G.char.current == nil and not G.char.asked then
		G.char.asked = true
		local h = G:Suggest()
		if h then G:Load(h.key) end
	end
	if API.NewTicker then API.NewTicker(0.5, Tick) elseif C_Timer and C_Timer.NewTicker then C_Timer.NewTicker(0.5, Tick) end
end, "GUIDE")

TS:Listen("QUESTLOG_CHANGED", Request, "GUIDE")
TS:Listen("QUEST_ACCEPTED", Request, "GUIDE")
TS:Listen("QUEST_TURNED_IN", Request, "GUIDE")
TS:Listen("BAGS_CHANGED", Request, "GUIDE")
for _, e in ipairs({ "PLAYER_XP_UPDATE", "PLAYER_MONEY", "ZONE_CHANGED", "ZONE_CHANGED_INDOORS",
	"ZONE_CHANGED_NEW_AREA", "LEARNED_SPELL_IN_TAB", "SPELLS_CHANGED", "PLAYER_EQUIPMENT_CHANGED",
	"SKILL_LINES_CHANGED", "UPDATE_FACTION" }) do
	On(e, Request)
end
On("PLAYER_LEVEL_UP", function(_, level)
	G.player.level = tonumber(level) or UnitLevel("player")
	G:ResetFilterCache()
	Request()
end)
On("UNIT_AURA", function(_, unit) if G.needsAura and unit == "player" then Request() end end)
On("TAXIMAP_OPENED", function() MarkEvent({ fp = true }) end)
On("PLAYER_CONTROL_LOST", function()
	API.After(1, function()
		if UnitOnTaxi and UnitOnTaxi("player") then MarkEvent({ fly = true }) end
	end)
end)
On("HEARTHSTONE_BOUND", function() MarkEvent({ home = true }) end)
On("MERCHANT_SHOW", function() MarkEvent({ vendor = true }) end)
On("TRAINER_SHOW", function() MarkEvent({ trainer = true }) end)
On("PLAYER_DEAD", function() MarkEvent({ deathskip = true }) end)
On("UNIT_SPELLCAST_SUCCEEDED", function(_, unit, _, spellID)
	if unit ~= "player" or API.IsSecret(spellID) then return end
	if spellID == 8690 then MarkEvent({ hs = true }) end
	MarkEvent({ cast = true, usespell = true }, function(el) return tonumber(el.args[1]) == spellID end)
end)
On("QUEST_DETAIL", OnQuestDetail)
On("QUEST_PROGRESS", OnQuestProgress)
On("QUEST_COMPLETE", OnQuestComplete)
On("GOSSIP_SHOW", OnGossip)
On("QUEST_GREETING", OnGreeting)

-- Nombres para los textos que la guía no trae
G.ItemName, G.SpellName, G.ItemCount = ItemName, SpellName, ItemCount
