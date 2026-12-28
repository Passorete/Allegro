-- Allegro - Core/UI/Pages/Leveling.lua
-- Página "Subida" de la ventana única (1.3): todo lo de subir de nivel en un vistazo.
--   Para subir: barra de experiencia, descanso, cuánto falta (enemigos, misiones y tiempo).
--   Dónde subir: zonas para tu nivel (y la que pisas) y mazmorras para tu nivel.
--   Avisos: misiones grises (con botón para abandonarlas), habilidad con el arma.
--   Historial de niveles: tiempo, enemigos, misiones y muertes de cada nivel.
--   Legado (1.4.0, solo WoW Forever): dónde gastar los 16 puntos de legado según lo que vas a hacer, con la build
--   de consenso de las guías (GearAdvisor/Data/Consensus.lua) en el orden de compra. Sin probar aún en el juego.
local _, TS = ...
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local K = TS.Kit
local C = K.C

local P = {}
TS.LevelingPage = P

local function LV() return TS.Tempo and TS.Tempo.Leveling end
local function ZN() return TS.Tempo and TS.Tempo.Zones end

local es, en = TS.LOCALES.es, TS.LOCALES.en
for k, v in pairs({
	SH_LEVELING = "Subida", SH_LEVELING_TIP = "Cuánto te falta, dónde subir, historial de niveles, avisos y legado.",
	SH_LEVELING_DESC = "Lo que necesitas para subir de nivel: experiencia que falta, zonas y mazmorras para tu nivel, tu historial y tus puntos de legado.",
	LP_NEED = "Para subir", LP_WHERE = "Dónde subir", LP_WHERE_SUB = "Zonas para tu nivel (y mazmorras)",
	LP_ALERTS = "Avisos", LP_HISTORY = "Historial de niveles", LP_HISTORY_SUB = "Tiempo jugado en cada nivel",
	LP_XP = "Nivel %d · %.0f%%", LP_RESTED = "Descansado: %s PX extra",
	LP_LEFT = "Faltan %s PX", LP_KILLS = "~%s enemigos", LP_QUESTS = "~%s misiones", LP_ETA = "~%s a tu ritmo",
	LP_KILL_AVG = "%s PX por enemigo · %s por misión",
	LP_MAX = "Nivel máximo: ¡enhorabuena!",
	LP_GREY = "Misiones grises en el diario: %d", LP_GREY_NONE = "Sin misiones grises en el diario",
	LP_GREY_BTN = "Abandonar grises",
	LP_TURNIN_DING = "Entrega %d misiones (%s PX) y subes al %d",
	LP_WEAPON = "%s: %d de %d", LP_WEAPON_OK = "Habilidad con el arma al día",
	LP_DUNGEON = "Mazmorra: %s",
	LP_HERE = "Estás en %s (%d-%d)",
	LP_ROW = "%s · %d enemigos · %d misiones%s",
	LP_ROW_DEATHS = " · %d muertes",
	LP_TOTAL = "Total registrado %s · media %s por nivel",
	LP_HISTORY_EMPTY = "Aún no hay niveles apuntados: se apuntan a partir de ahora.",
	LP_NOW = "ahora",
	LP_LG = "Legado · %d puntos", LP_LG_SUB = "Build de consenso de las guías, en el orden de compra",
	LP_LG_LEVELING = "Para subir", LP_LG_ENDGAME = "Mazmorras y banda", LP_LG_PROFESSIONS = "Profesiones", LP_LG_PVP = "JcJ",
	LP_LG_POINTS = "puntos %s", LP_LG_AND = ", ",
	LP_LG_SRC = "Fuente: %s · árbol comprobado con ForeverDB.net · %s",
	LP_LG_NONE = "Ninguna guía trae una build de legado para esto.",
	LP_LG_TREE = "Árbol: %s", LP_LG_GATE = "Pide %d puntos gastados en ese árbol", LP_LG_PRE = "Pide %s al máximo",
	LP_LG_STEP = "En esta build: %d de %d (%s)",
	LP_LG_TREE1 = "Profesiones", LP_LG_TREE2 = "Aventura", LP_LG_TREE3 = "Ingenio",
}) do es[k] = v end
for k, v in pairs({
	SH_LEVELING = "Leveling", SH_LEVELING_TIP = "What you still need, where to level, level history, warnings and Legacy.",
	SH_LEVELING_DESC = "What you need to level up: experience left, zones and dungeons for your level, your history and your Legacy points.",
	LP_NEED = "To level up", LP_WHERE = "Where to level", LP_WHERE_SUB = "Zones for your level (and dungeons)",
	LP_ALERTS = "Warnings", LP_HISTORY = "Level history", LP_HISTORY_SUB = "Time played at each level",
	LP_XP = "Level %d · %.0f%%", LP_RESTED = "Rested: %s bonus XP",
	LP_LEFT = "%s XP left", LP_KILLS = "~%s kills", LP_QUESTS = "~%s quests", LP_ETA = "~%s at your pace",
	LP_KILL_AVG = "%s XP per kill · %s per quest",
	LP_MAX = "Maximum level: congratulations!",
	LP_GREY = "Grey quests in your log: %d", LP_GREY_NONE = "No grey quests in your log",
	LP_GREY_BTN = "Abandon grey",
	LP_TURNIN_DING = "Turn in %d quests (%s XP) to reach level %d",
	LP_WEAPON = "%s: %d of %d", LP_WEAPON_OK = "Weapon skill up to date",
	LP_DUNGEON = "Dungeon: %s",
	LP_HERE = "You are in %s (%d-%d)",
	LP_ROW = "%s · %d kills · %d quests%s",
	LP_ROW_DEATHS = " · %d deaths",
	LP_TOTAL = "Recorded %s · average %s per level",
	LP_HISTORY_EMPTY = "No levels recorded yet: they are recorded from now on.",
	LP_NOW = "now",
	LP_LG = "Legacy · %d points", LP_LG_SUB = "Consensus build from the guides, in buying order",
	LP_LG_LEVELING = "Leveling", LP_LG_ENDGAME = "Dungeons & raids", LP_LG_PROFESSIONS = "Professions", LP_LG_PVP = "PvP",
	LP_LG_POINTS = "points %s", LP_LG_AND = ", ",
	LP_LG_SRC = "Source: %s · tree checked with ForeverDB.net · %s",
	LP_LG_NONE = "No guide has a Legacy build for this.",
	LP_LG_TREE = "Tree: %s", LP_LG_GATE = "Needs %d points spent in that tree", LP_LG_PRE = "Needs %s at max rank",
	LP_LG_STEP = "In this build: %d of %d (%s)",
	LP_LG_TREE1 = "Professions", LP_LG_TREE2 = "Adventure", LP_LG_TREE3 = "Resourcefulness",
}) do en[k] = v end

-- Legado de Forever: build de consenso por objetivo (tools/consensus/update.py)
local LG_GOALS = { "LEVELING", "ENDGAME", "PROFESSIONS", "PVP" }
local LG_TAB_W = { LEVELING = 104, ENDGAME = 156, PROFESSIONS = 112, PVP = 76 }
local LG_H = 242 -- alto de la tarjeta de legado (6 ventajas a la vista)

local function Legacy()
	if TS.FLAVOR ~= "FOREVER" then return nil end
	local c = TS.GA and TS.GA.CONSENSUS
	local lg = c and c.legacy
	if type(lg) ~= "table" or type(lg.perks) ~= "table" or type(lg.builds) ~= "table" then return nil end
	return lg, c
end
P.Legacy = Legacy

-- Una fila por ventaja, en el orden en que se compra su primer punto, con los puntos que le tocan ("4-5, 11-13")
function P.LegacyRows(goal)
	local lg = Legacy()
	local b = lg and lg.builds[goal]
	if not b then return {}, 0 end
	local perks = {}
	for _, p in ipairs(lg.perks) do perks[p[3]] = p end
	local rows, by, n = {}, {}, 0
	for _, step in ipairs(b.order or {}) do
		local name, k = step[1], tonumber(step[2]) or 1
		local row = by[name]
		if not row then
			local p = perks[name] or {}
			row = { name = name, tree = p[1], max = p[2] or k, gate = p[4] or 0, pre = p[5] or nil, spell = p[6], ranks = 0, spans = {} }
			by[name] = row
			rows[#rows + 1] = row
		end
		row.ranks = row.ranks + k
		row.spans[#row.spans + 1] = k > 1 and ((n + 1) .. "-" .. (n + k)) or tostring(n + 1)
		n = n + k
	end
	return rows, n
end

-- Nombre e icono del cliente (traducidos); si el juego no los da, el nombre en inglés de la guía
local function PerkName(row)
	local API = TS.GA and TS.GA.API
	local n = API and API.GetSpellName and row.spell and row.spell > 0 and API.GetSpellName(row.spell)
	return (type(n) == "string" and n ~= "") and n or row.name
end
local function PerkIcon(row)
	local API = TS.GA and TS.GA.API
	return API and API.GetSpellTexture and row.spell and row.spell > 0 and API.GetSpellTexture(row.spell)
		or "Interface\\Icons\\INV_Misc_QuestionMark"
end

local function PerkTip(row)
	local it = row.item
	local tt = _G.GameTooltip
	if not (it and tt) then return end
	local L = TS.L
	tt:SetOwner(row, "ANCHOR_RIGHT")
	local API = TS.GA and TS.GA.API
	local has = it.spell and it.spell > 0 and API and API.GetSpellName and API.GetSpellName(it.spell)
	local ok = has and tt.SetSpellByID and pcall(tt.SetSpellByID, tt, it.spell)
	if not ok then tt:SetText(PerkName(it), 1, 0.86, 0.42) end
	tt:AddLine(" ")
	tt:AddLine(string.format(L.LP_LG_STEP, it.ranks, it.max, string.format(L.LP_LG_POINTS, table.concat(it.spans, L.LP_LG_AND))), 1, 0.82, 0.35, true)
	if it.tree then tt:AddLine(string.format(L.LP_LG_TREE, L["LP_LG_TREE" .. it.tree] or tostring(it.tree)), 0.85, 0.86, 0.9, true) end
	if (it.gate or 0) > 0 then tt:AddLine(string.format(L.LP_LG_GATE, it.gate), 0.7, 0.72, 0.78, true) end
	if it.pre then
		local lg = Legacy()
		local spell
		for _, p in ipairs(lg and lg.perks or {}) do if p[3] == it.pre then spell = p[6] end end
		tt:AddLine(string.format(L.LP_LG_PRE, PerkName({ name = it.pre, spell = spell })), 0.7, 0.72, 0.78, true)
	end
	tt:Show()
end

local function Short(n)
	local Pr = TS.Tempo and TS.Tempo.Progress
	return Pr and Pr.Short and Pr.Short(n) or tostring(math.floor(n or 0))
end

function P.Build(parent)
	local L = TS.L
	local f = CreateFrame("Frame", nil, parent)
	P.frame = f
	-- Izquierda arriba: para subir
	local need = K.Card(f, { title = L.LP_NEED, icon = TS.MEDIA .. "levelup" })
	need:SetPoint("TOPLEFT", 0, 0)
	need:SetSize(420, 188)
	f.lvl = K.Text(need.body, { size = "lg", color = C.text })
	f.lvl:SetPoint("TOPLEFT", 0, 0)
	f.bar = K.Bar(need.body, { height = 10, color = C.accent })
	f.bar:SetPoint("TOPLEFT", 0, -22)
	f.bar:SetPoint("RIGHT", 0, 0)
	f.rested = K.Text(need.body, { size = "sm", color = C.rested })
	f.rested:SetPoint("TOPLEFT", 0, -38)
	f.left = K.Text(need.body, { color = C.accent2 })
	f.left:SetPoint("TOPLEFT", 0, -58)
	f.counts = K.Text(need.body, { color = C.text })
	f.counts:SetPoint("TOPLEFT", 0, -78)
	f.counts:SetPoint("RIGHT", 0, 0)
	f.avg = K.Text(need.body, { size = "sm", color = C.muted })
	f.avg:SetPoint("TOPLEFT", 0, -98)
	f.avg:SetPoint("RIGHT", 0, 0)

	f.turnIn = K.Text(need.body, { color = C.text })
	f.turnIn:SetPoint("TOPLEFT", 0, -118)
	f.turnIn:SetPoint("RIGHT", 0, 0)

	-- Izquierda abajo: avisos
	local alerts = K.Card(f, { title = L.LP_ALERTS, icon = TS.MEDIA .. "i_check" })
	alerts:SetPoint("TOPLEFT", need, "BOTTOMLEFT", 0, -12)
	alerts:SetSize(420, 136)
	f.grey = K.Text(alerts.body, { color = C.text })
	f.grey:SetPoint("TOPLEFT", 0, -4)
	f.greyBtn = K.Button(alerts.body, { text = L.LP_GREY_BTN, width = 140, kind = "danger", onClick = function()
		local lv = LV()
		if lv then lv:AskAbandonGrey() end
	end })
	f.greyBtn:SetPoint("TOPRIGHT", 0, 0)
	f.weapon = K.Text(alerts.body, { color = C.text })
	f.weapon:SetPoint("TOPLEFT", 0, -36)
	f.weapon:SetPoint("RIGHT", 0, 0)
	f.ranks = K.Text(alerts.body, { color = C.text })
	f.ranks:SetPoint("TOPLEFT", 0, -56)
	f.ranks:SetPoint("RIGHT", 0, 0)
	f.crafts = K.Text(alerts.body, { color = C.text })
	f.crafts:SetPoint("TOPLEFT", 0, -76)
	f.crafts:SetPoint("RIGHT", 0, 0)

	-- Izquierda: historial
	local hist = K.Card(f, { title = L.LP_HISTORY, sub = L.LP_HISTORY_SUB, icon = TS.MEDIA .. "i_journey" })
	hist:SetPoint("TOPLEFT", alerts, "BOTTOMLEFT", 0, -12)
	hist:SetPoint("BOTTOMLEFT", 0, 0)
	hist:SetWidth(420)
	f.total = K.Text(hist.body, { size = "sm", color = C.muted })
	f.total:SetPoint("TOPLEFT", 0, 0)
	local box = CreateFrame("Frame", nil, hist.body)
	box:SetPoint("TOPLEFT", 0, -18)
	box:SetPoint("BOTTOMRIGHT", 0, 0)
	f.hist = K.List(box, { rowHeight = 22,
		build = function(row)
			row.tag = K.Pill(row, "", C.accent)
			row.tag:SetPoint("LEFT", 0, 0)
			row.text = K.Text(row, { size = "sm" })
			row.text:SetPoint("LEFT", 44, 0)
			row.text:SetPoint("RIGHT", -4, 0)
		end,
		update = function(row, h)
			row.tag:Set(tostring(h.level), h.current and C.good or C.accent)
			row.text:SetText(string.format(TS.L.LP_ROW, h.current and (TS.FormatTime(h.secs) .. " (" .. TS.L.LP_NOW .. ")")
				or TS.FormatTime(h.secs), h.kills, h.quests, h.deaths > 0 and string.format(TS.L.LP_ROW_DEATHS, h.deaths) or ""))
		end })
	f.hist:SetAllPoints(box)
	f.histEmpty = K.Empty(box, L.LP_HISTORY_EMPTY)
	f.histEmpty:SetPoint("CENTER")

	-- Derecha: dónde subir (y, en Forever, el legado debajo)
	local lg = Legacy()
	local where = K.Card(f, { title = L.LP_WHERE, sub = L.LP_WHERE_SUB, icon = "Interface\\Icons\\INV_Misc_Map_01" })
	where:SetPoint("TOPLEFT", need, "TOPRIGHT", 12, 0)
	where:SetPoint("BOTTOMRIGHT", 0, lg and (LG_H + 12) or 0)
	f.here = K.Text(where.body, { color = C.accent2 })
	f.here:SetPoint("TOPLEFT", 0, 0)
	f.here:SetPoint("RIGHT", 0, 0)
	local zbox = CreateFrame("Frame", nil, where.body)
	zbox:SetPoint("TOPLEFT", 0, -20)
	zbox:SetPoint("BOTTOMRIGHT", 0, 0)
	f.zones = K.List(zbox, { rowHeight = 24,
		build = function(row)
			row.range = K.Pill(row, "", C.info)
			row.range:SetPoint("LEFT", 0, 0)
			row.text = K.Text(row, { color = C.text })
			row.text:SetPoint("LEFT", 62, 0)
			row.text:SetPoint("RIGHT", -70, 0)
			row.fac = K.Text(row, { size = "xs", color = C.muted, justify = "RIGHT" })
			row.fac:SetPoint("RIGHT", -4, 0)
		end,
		update = function(row, z)
			if z.dungeon then
				row.range:Set(z.range, C.warn)
				row.text:SetText(string.format(TS.L.LP_DUNGEON, z.name))
				row.fac:SetText(Tr("/dg go"))
			else
				row.range:Set(z.min .. "-" .. z.max, C.info)
				row.text:SetText(z.name)
				row.fac:SetText(TS.L["ZN_FACTION_" .. z.faction] or "")
			end
		end })
	f.zones:SetAllPoints(zbox)
	f.zonesEmpty = K.Empty(zbox, TS.L.ZN_NONE)
	f.zonesEmpty:SetPoint("CENTER")

	-- Derecha abajo: legado (solo Forever)
	if lg then
		local card = K.Card(f, { title = string.format(L.LP_LG, lg.cap or 16), sub = L.LP_LG_SUB, icon = "Interface\\Icons\\INV_Misc_Book_09" })
		card:SetPoint("TOPLEFT", where, "BOTTOMLEFT", 0, -12)
		card:SetPoint("BOTTOMRIGHT", 0, 0)
		f.lgCard = card
		local items = {}
		for _, g in ipairs(LG_GOALS) do
			if lg.builds[g] then items[#items + 1] = { key = g, text = L["LP_LG_" .. g], width = LG_TAB_W[g] } end
		end
		f.lgTabs = K.Segmented(card.body, { items = items, height = 24, onSelect = function(key)
			P.lgGoal = key
			P.RefreshLegacy(f)
		end })
		f.lgTabs:SetPoint("TOPLEFT", 0, 0)
		f.lgSrc = K.Text(card.body, { size = "xs", color = C.muted })
		f.lgSrc:SetPoint("BOTTOMLEFT", 0, 0)
		f.lgSrc:SetPoint("RIGHT", 0, 0)
		local lbox = CreateFrame("Frame", nil, card.body)
		lbox:SetPoint("TOPLEFT", 0, -30)
		lbox:SetPoint("BOTTOMRIGHT", 0, 16)
		f.lgList = K.List(lbox, { rowHeight = 22,
			build = function(row)
				row.icon = row:CreateTexture(nil, "ARTWORK")
				row.icon:SetSize(18, 18)
				row.icon:SetPoint("LEFT", 2, 0)
				row.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
				row.text = K.Text(row, { color = C.text })
				row.text:SetPoint("LEFT", 26, 0)
				row.text:SetPoint("RIGHT", -150, 0)
				row.pts = K.Text(row, { size = "xs", color = C.muted, justify = "RIGHT" })
				row.pts:SetPoint("RIGHT", -48, 0)
				row.pts:SetWidth(100)
				row.rank = K.Pill(row, "", C.accent)
				row.rank:SetPoint("RIGHT", -4, 0)
				row:SetScript("OnEnter", PerkTip)
				row:SetScript("OnLeave", K.HideTip)
			end,
			update = function(row, it)
				row.item = it
				row.icon:SetTexture(PerkIcon(it))
				row.text:SetText(PerkName(it))
				row.pts:SetText(string.format(TS.L.LP_LG_POINTS, table.concat(it.spans, TS.L.LP_LG_AND)))
				row.rank:Set(it.ranks .. "/" .. it.max, it.ranks >= it.max and C.good or C.accent)
			end })
		f.lgList:SetAllPoints(lbox)
		f.lgEmpty = K.Empty(lbox, L.LP_LG_NONE)
		f.lgEmpty:SetPoint("CENTER")
	end
	return f
end

-- Legado: la build del objetivo elegido (por defecto, para subir hasta el nivel máximo y luego mazmorras y banda)
function P.RefreshLegacy(f)
	f = f or P.frame
	local lg, c = Legacy()
	if not (f and f.lgList and lg) then return end
	local L = TS.L
	local goal = P.lgGoal
	if not (goal and lg.builds[goal]) then
		local lv = LV()
		local atMax = lv and lv.PlayerLevel and lv.MaxLevel and lv.PlayerLevel() >= lv.MaxLevel()
		goal = (atMax and lg.builds.ENDGAME) and "ENDGAME" or (lg.builds.LEVELING and "LEVELING") or next(lg.builds)
	end
	f.lgTabs:Select(goal)
	local rows = P.LegacyRows(goal)
	f.lgList:SetData(rows)
	f.lgEmpty:SetShown(#rows == 0)
	local names = {}
	for _, s in ipairs(lg.builds[goal] and lg.builds[goal].sources or {}) do
		names[#names + 1] = c.sources and c.sources[s] and c.sources[s].name or s
	end
	local Tal = TS.GA and TS.GA.Talents
	local date = Tal and Tal.FormatDate and Tal.FormatDate(c.date) or c.date or ""
	f.lgSrc:SetText(#names > 0 and string.format(L.LP_LG_SRC, table.concat(names, ", "), date) or "")
end

function P.Refresh(f)
	f = f or P.frame
	local lv = LV()
	if not f or not lv then return end
	local L = TS.L
	local level = lv.PlayerLevel()
	local r = lv:Remaining()
	if r then
		f.lvl:SetText(string.format(L.LP_XP, r.level, r.pct))
		f.bar:SetValue(r.pct / 100, C.accent)
		f.rested:SetText(r.rested and r.rested > 0 and string.format(L.LP_RESTED, Short(r.rested)) or "")
		f.left:SetText(string.format(L.LP_LEFT, Short(r.toLevel)))
		local parts = {}
		if r.kills then parts[#parts + 1] = string.format(L.LP_KILLS, r.kills) end
		if r.quests then parts[#parts + 1] = string.format(L.LP_QUESTS, r.quests) end
		if r.seconds then parts[#parts + 1] = string.format(L.LP_ETA, TS.FormatTime(r.seconds)) end
		f.counts:SetText(table.concat(parts, " · "))
		f.avg:SetText((r.killXP or r.questXP) and string.format(L.LP_KILL_AVG, r.killXP and Short(r.killXP) or "?",
			r.questXP and Short(r.questXP) or "?") or "")
	else
		f.lvl:SetText(L.LP_MAX)
		f.bar:SetValue(1, C.good)
		f.rested:SetText("")
		f.left:SetText("")
		f.counts:SetText("")
		f.avg:SetText("")
	end
	-- misiones listas para entregar (1.6)
	local ti = lv:TurnIns()
	if not ti then
		f.turnIn:SetText("")
	elseif ti.enough then
		f.turnIn:SetText("|cffffd100" .. string.format(L.LP_TURNIN_DING, ti.count, Short(ti.xp), ti.level + 1) .. "|r")
	else
		f.turnIn:SetText(lv:TurnInText(ti))
	end
	-- avisos
	local grey = lv:GreyQuests()
	f.grey:SetText(#grey > 0 and ("|cffffc040" .. string.format(L.LP_GREY, #grey) .. "|r") or L.LP_GREY_NONE)
	f.greyBtn:SetShown(#grey > 0)
	local w = lv:WeaponSkill()
	if w and w.low then
		f.weapon:SetText("|cffffc040" .. string.format(L.LP_WEAPON, w.name, w.cur, w.max) .. "|r")
	elseif w then
		f.weapon:SetText(L.LP_WEAPON_OK)
	else
		f.weapon:SetText("")
	end
	-- rangos viejos en las barras (1.7)
	local rk = TS.Tempo.Ranks
	local old = rk and TS.Tempo.db.leveling.ranks and rk:Old() or {}
	f.ranks:SetText(#old > 0 and ("|cffffc040" .. string.format(L.LP_RANKS, rk:Text(old, 2, L.LP_RANKS_ITEM)) .. "|r") or "")
	-- reutilizaciones de profesión (1.8)
	local cr = TS.Tempo.Crafts
	local line, ready = nil, nil
	if cr then line, ready = cr:Line() end
	f.crafts:SetText(line and (ready and ("|cff40ff40" .. line .. "|r") or line) or "")
	-- historial
	local list = lv:History()
	f.hist:SetData(list)
	f.histEmpty:SetShown(#list == 0)
	local total, avg = lv:Totals()
	f.total:SetText(#list > 0 and string.format(L.LP_TOTAL, TS.FormatTime(total), avg and TS.FormatTime(avg) or "-") or "")
	-- zonas y mazmorras
	local zn = ZN()
	local rows = {}
	local c = zn and zn:Current()
	f.here:SetText(c and string.format(L.LP_HERE, c.name, c.min, c.max) or "")
	if zn then for _, z in ipairs(zn:Suggest(level, 8)) do rows[#rows + 1] = z end end
	local DG = TS.DG
	if DG and DG.active and DG.SuggestDungeons then
		local ok, list2 = pcall(DG.SuggestDungeons, DG, level, 3)
		for _, s in ipairs(ok and list2 or {}) do
			local d = s.dungeon
			if d and d.name then
				rows[#rows + 1] = { dungeon = true, name = d.name, range = (d.minLevel or "?") .. "-" .. (d.maxLevel or d.minLevel or "?") }
			end
		end
	end
	f.zones:SetData(rows)
	f.zonesEmpty:SetShown(#rows == 0)
	P.RefreshLegacy(f)
end

if TS.Shell then
	local L = TS.L
	TS.Shell:Register({ key = "LEVELING", group = "", order = 2, icon = TS.MEDIA .. "levelup",
		label = L.SH_LEVELING, tip = L.SH_LEVELING_TIP, desc = L.SH_LEVELING_DESC,
		keywords = "subida nivel experiencia zonas historial grises arma rangos profesiones transmutar legado leveling xp legacy zones grey weapon ranks crafts cooldown",
		available = function() return LV() ~= nil and TS:IsActive("TEMPO") end,
		build = P.Build, refresh = P.Refresh,
		badge = function()
			local lv = LV()
			if not lv then return nil end
			local ok, g = pcall(lv.GreyQuests, lv)
			return ok and #g > 0 and tostring(#g) or nil
		end })
	TS:Listen("LEVELING_CHANGED", function()
		if P.frame and P.frame:IsVisible() then P.Refresh(P.frame) end
	end, "CORE")
end
