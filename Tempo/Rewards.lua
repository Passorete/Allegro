-- Tempo Suite - Tempo/Rewards.lua
-- Sinergia GearAdvisor + Quest Radar: GearAdvisor evalúa las recompensas de cada misión y Quest
-- Radar resalta las que te dan equipo que te mejora (y te sube la puntuación de equipo):
--  * Rastreador: fondo verde y "+6%" en la misión.
--  * Tooltips del rastreador y de quien da la misión: qué recompensa te mejora y cuánto.
--  * Al entregar: la marca "Más valiosa" pasa a "Mejora +6%" sobre la recompensa que te mejora.
--  * Al aceptar una misión con mejora, un aviso en pantalla.
-- Las recompensas se leen del registro de misiones y de la ventana de misión, y se recuerdan.
local _, TS = ...; local ns = TS.Tempo
local API = TS.API

local Rewards = {}
ns.Rewards = Rewards

local COLOR_UP = { 0.30, 0.90, 0.40 }
local COLOR_OFF = { 0.30, 0.68, 1.00 }
local COLOR_WISH = { 1.00, 0.82, 0.20 }
local MAX_ENTRIES = 1500

local function Cfg() return ns.db.rewards end
local function Hex(c) return string.format("ff%02x%02x%02x", c[1] * 255, c[2] * 255, c[3] * 255) end

---------------------------------------------------------------------------
-- Recompensas conocidas: { [questID] = { links = { enlace, ... }, choice = { true/false, ... }, t } }
-- En Classic son fijas (se comparten entre personajes); en Retail varían por clase y nivel.
---------------------------------------------------------------------------
local function Store()
	if API.IsRetail() then
		ns.char.rewards = ns.char.rewards or {}
		return ns.char.rewards
	end
	ns.db.rewardCache = ns.db.rewardCache or {}
	local f = ns.db.rewardCache[API.FLAVOR]
	if not f then
		f = {}
		ns.db.rewardCache[API.FLAVOR] = f
	end
	return f
end

local function Prune(store)
	local n, oldest, oldestID = 0, nil, nil
	for id, e in pairs(store) do
		n = n + 1
		if not oldest or (e.t or 0) < oldest then oldest, oldestID = e.t or 0, id end
	end
	if n > MAX_ENTRIES and oldestID then store[oldestID] = nil end
end

-- links: { { link =, kind = "choice"|"reward" }, ... }
function Rewards:Save(questID, links)
	if not questID or questID <= 0 or type(links) ~= "table" then return end
	local entry = { links = {}, choice = {}, t = time and time() or 0 }
	for _, r in ipairs(links) do
		if type(r.link) == "string" and not API.IsSecret(r.link) and string.find(r.link, "item:", 1, true) then
			entry.links[#entry.links + 1] = r.link
			entry.choice[#entry.choice + 1] = (r.kind == "choice")
		end
	end
	local store = Store()
	store[questID] = entry
	Prune(store)
	self:Forget(questID)
end

function Rewards:Known(questID)
	return questID and Store()[questID] or nil
end

---------------------------------------------------------------------------
-- Evaluación con GearAdvisor
---------------------------------------------------------------------------
local evalCache = {}   -- questID -> resultado (o false = nada que mejore)
local pending = false  -- algún objeto aún sin datos (GET_ITEM_INFO_RECEIVED volverá a evaluar)

function Rewards:Forget(questID)
	if questID then evalCache[questID] = nil else wipe(evalCache) end
end

local function Blocked(res)
	if res.unusable then return true end
	for _, w in ipairs(res.warnings or {}) do
		if w == "WRONG_PRIMARY" or w == "ARMOR_LOW" then return true end
	end
	return false
end

local function ScoreDelta(GA, res, link)
	local Score = GA.Score
	if not (Score and Score.Item) then return nil end
	local new = Score.Item(link) or 0
	local old = 0
	for _, d in ipairs(res.replaced or {}) do
		if d and d.link then old = old + (Score.Item(d.link) or 0) end
	end
	return new - old
end

--[[ Evalúa un enlace. Devuelve una tabla { kind = "UP"|"OFF"|"WISH", pct, empty, gs, spec, link }
  o nil; el segundo valor indica que faltan datos del objeto. ]]
function Rewards:EvaluateLink(link, GA, ctx)
	GA = GA or ns.Bridge.GA()
	ctx = ctx or ns.Bridge.Context(GA)
	if not (GA and ctx and type(link) == "string") then return nil end
	local itemID = tonumber(string.match(link, "item:(%d+)"))
	local ok, res = pcall(GA.CompareCached or GA.CompareItem, link, ctx)
	if not ok or not res then return nil end
	if res.status == "loading" then return nil, true end
	local wished = GA.Plan and GA.Plan.IsWished and GA.Plan:IsWished(itemID)
	if res.status ~= "ok" then
		if wished then return { kind = "WISH", link = link } end
		return nil
	end
	local v = GA.Verdict(res)
	if (v == "UP" or v == "EMPTY") and not Blocked(res) and not res.uncertain then
		local empty = (v == "EMPTY") or res.zeroOld
		return { kind = wished and "WISH" or "UP", pct = (not empty) and res.pct or nil, empty = empty and true or false,
			gs = ScoreDelta(GA, res, link), link = link, slot = res.slot }
	end
	if wished then return { kind = "WISH", link = link } end
	if res.unusable then return nil end
	-- ¿Mejora para otra de tus especializaciones?
	for _, key in ipairs(GA.GetClassSpecs and GA:GetClassSpecs() or {}) do
		if key ~= ctx.specKey then
			local c2 = GA:GetContext(key)
			local ok2, r2 = pcall(GA.CompareCached or GA.CompareItem, link, c2)
			if ok2 and r2 and r2.status == "ok" then
				local v2 = GA.Verdict(r2)
				if (v2 == "UP" or v2 == "EMPTY") and not Blocked(r2) and not r2.uncertain then
					return { kind = "OFF", pct = (v2 == "UP" and not r2.zeroOld) and r2.pct or nil, spec = key, link = link }
				end
			end
		end
	end
	return nil
end

-- Mejor resultado de una lista de enlaces (deseo > mejora mayor > otra especialización)
local RANK = { WISH = 3, UP = 2, OFF = 1 }
local function Better(a, b)
	if not b then return true end
	if RANK[a.kind] ~= RANK[b.kind] then return RANK[a.kind] > RANK[b.kind] end
	local pa = a.empty and 1000 or (a.pct or 0)
	local pb = b.empty and 1000 or (b.pct or 0)
	return pa > pb
end

function Rewards:EvaluateQuest(questID)
	local cached = evalCache[questID]
	if cached ~= nil then return cached or nil end
	local entry = self:Known(questID)
	if not entry then return nil end
	local GA = ns.Bridge.GA()
	local ctx = ns.Bridge.Context(GA)
	if not ctx then return nil end
	local best, missing = nil, false
	for i, link in ipairs(entry.links) do
		local r, wait = self:EvaluateLink(link, GA, ctx)
		if wait then missing = true end
		if r then
			r.choice = entry.choice[i]
			if Better(r, best) then best = r end
		end
	end
	if missing then
		pending = true
		return best -- se vuelve a evaluar cuando lleguen los datos
	end
	evalCache[questID] = best or false
	return best
end

---------------------------------------------------------------------------
-- Textos (insignia corta del rastreador y texto largo de los tooltips)
---------------------------------------------------------------------------
local ICON = "|T" .. TS.MEDIA .. "levelup:12:12|t"

local MAX_PCT = 999 -- con objetos de nivel muy bajo el % se dispara: se muestra como "+999%"
local function PctText(r)
	local GA = ns.Bridge.GA()
	if r.empty then return TS.L.NEW_SLOT end
	if not r.pct then return "" end
	local pct = math.min(r.pct, MAX_PCT)
	local s = (GA and GA.Fmt) and GA.Fmt(pct, 1) or string.format("%.1f", pct)
	return "+" .. s .. "%"
end
local function ShortPct(pct)
	return string.format("%+.0f%%", math.min(pct or 0, MAX_PCT))
end

function Rewards:Badge(questID)
	local cfg = Cfg()
	if not cfg.enabled then return nil end
	local r = self:EvaluateQuest(questID)
	if not r then return nil end
	local L = TS.L
	local color = (r.kind == "WISH" and COLOR_WISH) or (r.kind == "OFF" and COLOR_OFF) or COLOR_UP
	local hex = Hex(color)
	local short, text
	if r.kind == "WISH" then
		short = "|c" .. hex .. L.WISH_SHORT .. "|r"
		text = "|c" .. hex .. "(" .. L.REWARD_WISH .. ")|r"
	elseif r.kind == "OFF" then
		local GA = ns.Bridge.GA()
		local spec = GA and GA.SpecDisplayName and GA.SpecDisplayName(r.spec) or "?"
		short = ICON .. "|c" .. hex .. (r.pct and ShortPct(r.pct) or "+") .. "|r"
		text = "|c" .. hex .. "(" .. string.format(L.REWARD_OFFSPEC, spec) .. ")|r"
	else
		short = ICON .. "|c" .. hex .. (r.empty and L.NEW_SHORT or ShortPct(r.pct)) .. "|r"
		text = "|c" .. hex .. "(" .. L.REWARD_UPGRADE .. " " .. PctText(r) .. ")|r"
	end
	return { short = short, text = text, color = color, result = r }
end

function Rewards:AddTooltipLines(tt, questID)
	if not Cfg().enabled or not Cfg().tooltips then return end
	local entry = self:Known(questID)
	if not entry then return end
	local GA = ns.Bridge.GA()
	local ctx = ns.Bridge.Context(GA)
	if not ctx then return end
	local L = TS.L
	local header = false
	for _, link in ipairs(entry.links) do
		local r = self:EvaluateLink(link, GA, ctx)
		if r then
			if not header then
				tt:AddLine(" ")
				tt:AddLine(L.REWARDS_HEADER, 1, 0.82, 0)
				header = true
			end
			local c = (r.kind == "WISH" and COLOR_WISH) or (r.kind == "OFF" and COLOR_OFF) or COLOR_UP
			local what
			if r.kind == "WISH" then what = L.REWARD_WISH
			elseif r.kind == "OFF" then
				what = string.format(L.REWARD_OFFSPEC, GA.SpecDisplayName and GA.SpecDisplayName(r.spec) or "?")
			else
				what = L.REWARD_UPGRADE .. " " .. PctText(r)
				if r.gs and r.gs > 0 then what = what .. "  ·  " .. ((GA.L and GA.L.SCORE_SHORT) or "Pt.") .. " +" .. r.gs end
			end
			tt:AddLine("   " .. link .. "  " .. what, c[1], c[2], c[3])
		end
	end
end

---------------------------------------------------------------------------
-- Ventana de entrega: ¿qué recompensa elegir? (para la marca de Quest Radar)
---------------------------------------------------------------------------
function Rewards:Advise(nChoices)
	local cfg = Cfg()
	if not (cfg.enabled and cfg.pickUpgrade) then return nil end
	local GA = ns.Bridge.GA()
	local ctx = ns.Bridge.Context(GA)
	if not ctx then return nil end
	local best, bestIndex, missing = nil, nil, false
	for i = 1, nChoices do
		local link = API.Call(_G.GetQuestItemLink, "choice", i)
		if not link then
			missing = true
		else
			local r, wait = self:EvaluateLink(link, GA, ctx)
			if wait then missing = true end
			-- solo mejoras para tu especialización actual (o tu lista de deseos)
			if r and r.kind ~= "OFF" and Better(r, best) then best, bestIndex = r, i end
		end
	end
	if not best then return nil, missing end
	local L = TS.L
	local color = best.kind == "WISH" and COLOR_WISH or COLOR_UP
	local label = best.kind == "WISH" and L.REWARD_WISH or (L.REWARD_UPGRADE .. " " .. PctText(best))
	return { index = bestIndex, label = label, color = color }, missing
end

---------------------------------------------------------------------------
-- Lectura de recompensas del registro de misiones (poco a poco, fuera de combate)
---------------------------------------------------------------------------
local queue, running = {}, false

function Rewards:QueueLog()
	local QR = ns.Bridge.QR()
	if not (QR and QR.QuestData and QR.QuestData.list) then return end
	local store = Store()
	local queued = {}
	for _, item in ipairs(queue) do queued[item.id] = true end
	for _, q in ipairs(QR.QuestData.list) do
		if q.id and not store[q.id] and not q.isWorld and not queued[q.id] then
			queue[#queue + 1] = { id = q.id, logIndex = q.logIndex, tries = 0 }
		end
	end
	self:RunQueue()
end

function Rewards:RunQueue()
	if running or #queue == 0 then return end
	running = true
	local changed = false
	local function step()
		if API.InCombat() or API.QuestLogBusy() then
			API.After(3, step)
			return
		end
		local item = table.remove(queue, 1)
		if not item then
			running = false
			if changed then Rewards:Changed() end
			return
		end
		if not Store()[item.id] then
			local links = API.GetQuestLogRewardLinks(item.id, item.logIndex)
			if links then
				Rewards:Save(item.id, links)
				changed = true
			elseif item.tries < 3 then
				item.tries = item.tries + 1
				queue[#queue + 1] = item
			end
		end
		API.After(0.25, step)
	end
	API.After(1, step)
end

function Rewards:Changed()
	local QR = TS.QR
	if ns.Bridge.QRHooks() and QR.Fire then QR:Fire("REWARDS_UPDATED") end
	TS:Send("TEMPO_REWARDS")
end

---------------------------------------------------------------------------
-- Eventos
---------------------------------------------------------------------------
local function OnQuestFrame()
	local questID = API.GetQuestFrameID()
	if not questID or questID <= 0 then return end
	local links = API.GetQuestFrameRewardLinks()
	for _, r in ipairs(links) do
		if not r.link then
			-- datos del objeto aún no cargados: se reintenta enseguida
			API.After(0.4, function()
				if API.GetQuestFrameID() == questID then
					local again = API.GetQuestFrameRewardLinks()
					Rewards:Save(questID, again)
					Rewards:Changed()
				end
			end)
			return
		end
	end
	Rewards:Save(questID, links)
	Rewards:Changed()
end

local function OnAccepted(questID)
	if not questID then return end
	local cfg = Cfg()
	API.After(1, function()
		if not Rewards:Known(questID) then Rewards:QueueLog() return end
		local b = cfg.enabled and cfg.toast and Rewards:Badge(questID)
		local QR = TS.QR
		if b and b.result.kind ~= "OFF" and ns.Bridge.QRHooks() and QR.Toasts and QR.Toasts.Show then
			local r = b.result
			local _, _, _, _, _, _, _, _, _, icon = API.Call(API.GetItemInfo, r.link)
			QR.Toasts:Show({ key = questID .. ":reward", kind = "upgrade",
				title = r.kind == "WISH" and TS.L.REWARD_WISH or (TS.L.REWARD_UPGRADE .. " " .. PctText(r)),
				sub = (API.GetQuestTitle(questID) or "") .. "  " .. (icon and ("|T" .. icon .. ":14|t ") or "") .. r.link,
				duration = 5, sound = QR.SOUNDS and QR.SOUNDS.objective })
		end
	end)
end

function Rewards:OnLogin()
	-- ganchos que usa el Quest Radar de la suite (rastreador, tooltips y marca de recompensa)
	if ns.Bridge.QRHooks() then
		local QR = TS.QR
		QR.RewardBadge = function(questID)
			if not Cfg().tracker then return nil end
			return Rewards:Badge(questID)
		end
		QR.RewardTooltip = function(tt, questID) Rewards:AddTooltipLines(tt, questID) end
		QR.RewardAdvisor = function(n) return Rewards:Advise(n) end
	end
	TS.Events:Register("QUEST_DETAIL", OnQuestFrame, "TEMPO")
	TS.Events:Register("QUEST_COMPLETE", OnQuestFrame, "TEMPO")
	TS:Listen("QUEST_ACCEPTED", OnAccepted, "TEMPO")
	TS:Listen("QR_QUESTS_UPDATED", function() Rewards:QueueLog() end, "TEMPO")
	-- cambia tu equipo, nivel o especialización: hay que volver a evaluar
	local function reevaluate()
		Rewards:Forget()
		Rewards:Changed()
	end
	TS:Listen("INVENTORY_CHANGED", function()
		if not Rewards.reevalPending then
			Rewards.reevalPending = true
			API.After(1, function() Rewards.reevalPending = nil reevaluate() end)
		end
	end, "TEMPO")
	TS:Listen("GA_WISHLIST_CHANGED", reevaluate, "TEMPO")
	for _, ev in ipairs({ "PLAYER_LEVEL_UP", "PLAYER_SPECIALIZATION_CHANGED", "ACTIVE_TALENT_GROUP_CHANGED" }) do
		TS.Events:Register(ev, function() API.After(1, reevaluate) end, "TEMPO")
	end
	TS.Events:Register("GET_ITEM_INFO_RECEIVED", function()
		if not pending then return end
		pending = false
		if not Rewards.itemPending then
			Rewards.itemPending = true
			API.After(0.8, function()
				Rewards.itemPending = nil
				Rewards:Forget()
				Rewards:Changed()
			end)
		end
	end, "TEMPO")
	API.After(6, function() Rewards:QueueLog() end)
end
