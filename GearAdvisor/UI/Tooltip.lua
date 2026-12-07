-- GearAdvisor - UI/Tooltip.lua
-- Al pasar el ratón por un objeto aparece una tarjeta visual pegada al tooltip:
--   veredicto grande con icono y color, barra de mejora, lo que suma (+) y lo que resta (-)
--   en dos columnas, el objeto con el que se compara, de qué jefe cae y el aviso más importante.
-- En opciones se puede cambiar a "líneas" dentro del propio tooltip.
local _, TS = ...; local ns = TS.GA
local C = ns.C

local EXCLUDED = { GearAdvisorScanTooltip = true, ShoppingTooltip1 = true, ShoppingTooltip2 = true, ShoppingTooltip3 = true,
	ItemRefShoppingTooltip1 = true, ItemRefShoppingTooltip2 = true, ItemRefShoppingTooltip3 = true }
-- Solo los tooltips de primer nivel llevan tarjeta; los incrustados (recompensas, etc.) usan líneas
local CARD_TOOLTIPS = { GameTooltip = true, ItemRefTooltip = true }

-- Texturas presentes en el código de la interfaz de todas las versiones
local TEX_OK = "Interface\\RaidFrame\\ReadyCheck-Ready"
local TEX_NO = "Interface\\RaidFrame\\ReadyCheck-NotReady"
local TEX_ALERT = "Interface\\DialogFrame\\UI-Dialog-Icon-AlertNew"
local TEX_SKULL = "Interface\\TargetingFrame\\UI-TargetingFrame-Skull"
local TEX_STAR = "Interface\\TargetingFrame\\UI-RaidTargetingIcon_1"

local ICON_UP = "|T" .. TEX_OK .. ":14:14|t"
local ICON_DOWN = "|T" .. TEX_NO .. ":14:14|t"
local ICON_MAYBE = "|T" .. TEX_ALERT .. ":14:14|t"
local ICON_BOSS = "|T" .. TEX_SKULL .. ":14:14|t"
local ICON_STAR = "|T" .. TEX_STAR .. ":14:14|t"

local COLORS = {
	UP = { 0.3, 1, 0.4 }, EMPTY = { 0.3, 1, 0.4 }, DOWN = { 1, 0.32, 0.32 }, SIDE = { 1, 0.82, 0.2 },
	UNCERTAIN = { 1, 0.62, 0.15 }, EQUIPPED = { 0.55, 0.75, 1 }, UNUSABLE = { 0.9, 0.25, 0.25 }, INFO = { 0.6, 0.6, 0.66 },
}
local GREY = { 0.55, 0.55, 0.6 }
local GOOD = COLORS.UP
local BAD = COLORS.DOWN

local function getLinkFromTooltip(tooltip, data)
	if data and type(data.hyperlink) == "string" then return data.hyperlink end
	if TooltipUtil and TooltipUtil.GetDisplayedItem then
		local _, link = ns.Safe(TooltipUtil.GetDisplayedItem, tooltip)
		if link then return link end
	end
	if tooltip.GetItem then
		local _, link = ns.Safe(tooltip.GetItem, tooltip)
		return link
	end
	return nil
end

local function signed(x, d)
	return (x > 0 and "+" or "") .. ns.Fmt(x, d or 1)
end

local function round(x)
	if x >= 0 then return math.floor(x + 0.5) end
	return -math.floor(-x + 0.5)
end

---------------------------------------------------------------------------
-- Caché de comparaciones (el tooltip se redibuja muchas veces mientras el ratón está encima)
---------------------------------------------------------------------------
-- Dos generaciones: al llenarse no se pierde todo (los objetos que miras a menudo siguen ahí)
local compareCache, oldCompare, cacheSize = {}, {}, 0
local function wipeCache() ns.Wipe(compareCache); ns.Wipe(oldCompare); cacheSize = 0 end
ns:On("CONTEXT_CHANGED", wipeCache)
ns.CompareCacheWipe = wipeCache

function ns.CompareCached(link, ctx)
	local key = link .. "|" .. ctx.specKey .. "|" .. ctx.level
	local res = compareCache[key] or oldCompare[key]
	if res then
		compareCache[key] = res
		return res
	end
	res = ns:CompareItem(link, ctx)
	if res and res.status == "ok" then
		cacheSize = cacheSize + 1
		if cacheSize > 600 then
			oldCompare, compareCache = compareCache, oldCompare
			ns.Wipe(compareCache)
			cacheSize = 0
		end
		compareCache[key] = res
	end
	return res
end
local compareCached = ns.CompareCached

---------------------------------------------------------------------------
-- Diferencia de estadísticas con lo que se reemplaza
---------------------------------------------------------------------------
-- Estadísticas que no se muestran si no valen nada para tu especialización
local NOISE = { ARMOR = true, BONUSARMOR = true, DPS = true, RDPS = true, WEAPONSKILL = true, MOVESPEED = true,
	INDESTRUCTIBLE = true, AVOID = true, LEECH = true, FIRE = true, FROST = true, SHADOW = true, ARCANE = true,
	NATURE = true, HOLY = true, BLOCKVALUE = true, SPELLPEN = true, RES = true, PVPPOWER = true }
local PCT_STAT = { HITPCT = true, CRITPCT = true, SPELLHITPCT = true, SPELLCRITPCT = true, EXPPCT = true,
	HASTEPCT = true, DODGEPCT = true, PARRYPCT = true, BLOCKPCT = true }

function ns.StatDiff(res, ctx)
	local d = {}
	for s, v in pairs((ns.EffectiveStats(res.data, ctx))) do d[s] = v end
	local sockets = res.data.sockets or 0
	-- Arma de una mano contra tu arma de dos manos: se compara con la mitad (como la puntuación)
	local f = res.halfOld and 0.5 or 1
	for _, old in ipairs(res.replaced or {}) do
		if old then
			for s, v in pairs((ns.EffectiveStats(old, ctx))) do d[s] = (d[s] or 0) - v * f end
			sockets = sockets - (old.sockets or 0) * f
		end
	end
	if math.abs(sockets) >= 1 and not ns.IsVanillaLike() then d.SOCKET = round(sockets) end
	local w = ctx.weights
	local gains, losses = {}, {}
	for s, v in pairs(d) do
		if math.abs(v) > 0.001 then
			local wt = (s == "SOCKET") and 1 or (w[s] or 0)
			if s == "DPS" and res.data.isRangedWeapon then wt = w.RDPS or 0 end
			local useful = wt > 0
			if useful or not NOISE[s] then
				local cap = ctx.capByStat[s]
				local over = useful and cap and v > 0 and (cap.have or 0) >= (cap.cap or math.huge)
				local e = { stat = s, v = v, useful = useful and not over, over = over, imp = math.abs(v) * math.max(wt, 0) }
				if v > 0 then gains[#gains + 1] = e elseif useful then losses[#losses + 1] = e end
			end
		end
	end
	local function order(a, b)
		if a.useful ~= b.useful then return a.useful end
		if a.imp ~= b.imp then return a.imp > b.imp end
		return a.stat < b.stat
	end
	table.sort(gains, order)
	table.sort(losses, order)
	return gains, losses
end

local function entryText(e)
	local name = ns.StatShort(e.stat)
	local amount
	if PCT_STAT[e.stat] then
		amount = signed(e.v, 1) .. "%"
	elseif e.stat == "DPS" or e.stat == "RDPS" then
		amount = signed(e.v, 1)
	else
		amount = signed(round(e.v), 0)
	end
	local t = amount .. " " .. name
	if e.over then t = t .. " (" .. ns.L.TT_CAPPED .. ")" end
	return t
end

---------------------------------------------------------------------------
-- Contenido común (tarjeta y líneas)
---------------------------------------------------------------------------
local WARN_ORDER = { "WRONG_PRIMARY", "ARMOR_LOW", "SET_BREAK", "STYLE_NEEDS_SHIELD", "STYLE_2H", "STYLE_DW" }
local WARN_TEXT = {
	WRONG_PRIMARY = "TT_WRONG_PRIMARY", ARMOR_LOW = "TT_WRONG_ARMOR", STYLE_2H = "TT_STYLE_2H",
	STYLE_NEEDS_SHIELD = "TT_STYLE_SHIELD", STYLE_DW = "TT_STYLE_DW",
}

local function setName(id)
	if C_Item and C_Item.GetItemSetInfo then
		local n = ns.Safe(C_Item.GetItemSetInfo, id)
		if type(n) == "string" then return n end
	end
	return ns.L.SET
end

-- Aviso más importante (texto, es bueno)
local function warningOf(res, verdict)
	local L = ns.L
	if res.unusable then return nil end
	local has = {}
	for _, k in ipairs(res.warnings or {}) do has[k] = true end
	for _, k in ipairs(WARN_ORDER) do
		if has[k] then
			if k == "SET_BREAK" and res.setBreak then
				return string.format(L.TT_SET_BREAK, setName(res.setBreak.id), res.setBreak.from, res.setBreak.to), false
			end
			return L[WARN_TEXT[k]], false
		end
	end
	if res.setGain and verdict ~= "EQUIPPED" then
		return string.format(L.TT_SET_GAIN, setName(res.setGain.id), res.setGain.to), true
	end
	return nil
end

local function otherSpecsText(link, currentKey)
	local parts = {}
	for _, key in ipairs(ns:GetClassSpecs()) do
		if key ~= currentKey then
			local ctx = ns:GetContext(key)
			local res = ctx and compareCached(link, ctx)
			local v = ns.Verdict(res)
			if v == "UP" or v == "DOWN" or v == "SIDE" then
				local p = res.pct or 0
				parts[#parts + 1] = ns.SpecDisplayName(key) .. " " .. C(p > 0 and "good" or (p < 0 and "bad" or "neutral"), signed(p, 1) .. "%")
			elseif v == "EMPTY" then
				parts[#parts + 1] = ns.SpecDisplayName(key) .. " " .. C("good", ns.L.NEW)
			end
		end
	end
	if #parts == 0 then return nil end
	return C("grey", ns.L.TT_OTHER_SPECS .. " ") .. table.concat(parts, C("grey", " · "))
end

-- Valor del objeto para cada especialización de tu clase: una fila por especialización con su
-- veredicto (la tuya, la primera y en dorado). { { name, text, color, mine } }
local function specRow(res, key, mine)
	local L = ns.L
	local v = ns.Verdict(res)
	local row = { name = ns.SpecDisplayName(key), mine = mine }
	if v == "UP" then
		row.text = res.zeroOld and L.TT_SPEC_UP or (signed(res.pct or 0, 1) .. "%")
		row.color, row.icon = "good", ICON_UP
	elseif v == "EMPTY" then
		row.text, row.color, row.icon = L.NEW, "good", ICON_UP
	elseif v == "DOWN" then
		row.text, row.color, row.icon = signed(res.pct or 0, 1) .. "%", "bad", ICON_DOWN
	elseif v == "SIDE" then
		row.text, row.color, row.icon = "= " .. signed(res.pct or 0, 1) .. "%", "warn", nil
	elseif v == "EQUIPPED" then
		row.text, row.color = L.TT_SPEC_EQUIPPED, "neutral"
	elseif v == "UNCERTAIN" then
		row.text, row.color, row.icon = "~" .. signed(res.pct or 0, 1) .. "%", "warn", ICON_MAYBE
	elseif v == "UNUSABLE" or (res and res.unusable) then
		row.text, row.color = L.TT_SPEC_UNUSABLE, "grey"
	else
		return nil
	end
	return row
end

local function specRows(link, res, ctx)
	local specs = ns:GetClassSpecs()
	if #specs < 2 then return nil end
	local rows = {}
	local mineRow = specRow(res, ctx.specKey, true)
	if mineRow then rows[1] = mineRow end
	for _, key in ipairs(specs) do
		if key ~= ctx.specKey then
			local octx = ns:GetContext(key)
			local ores = octx and compareCached(link, octx)
			local r = ores and ores.status ~= "loading" and specRow(ores, key, false)
			if r then rows[#rows + 1] = r end
		end
	end
	return #rows > 1 and rows or nil
end

local function sourceOf(itemID)
	if not (ns.Loot and itemID) or (ns.db and ns.db.tooltipSource == false) then return nil end
	local src = ns.Loot:Sources(itemID)
	local s = src and src[1]
	if not s then return nil end
	return {
		where = C("gold", s.boss or "?") .. C("grey", " · " .. (s.inst or "") .. (s.heroic and (" (" .. ns.L.HEROIC .. ")") or ""))
			.. ((#src > 1) and C("grey", "  (+" .. (#src - 1) .. ")") or ""),
		chance = s.text,
	}
end

-- Todo lo que se va a mostrar, preparado una vez
local function buildView(res, ctx, link, itemID)
	local L = ns.L
	local v = { src = sourceOf(itemID), wished = ns.Plan and ns.Plan:IsWished(itemID) }
	if res.status == "notequip" then
		v.kind, v.sourceOnly = "INFO", true
		return v
	end
	if res.status == "loading" then
		v.kind, v.title, v.sub = "INFO", "GearAdvisor", L.TT_LOADING
		return v
	end
	local verdict = ns.Verdict(res)
	local blockedText
	if res.unusable and verdict ~= "EQUIPPED" then
		-- Aunque no se pueda usar todavía (o nunca), se dice si es mejor o peor y por qué
		local kind, extra = res.unusableKind, res.unusableExtra
		if kind == "LEVEL" then
			blockedText = string.format(L.UNUSABLE_LEVEL, extra or 40)
		elseif kind == "LEARN" then
			blockedText = string.format(L.UNUSABLE_LEARN, extra or L.UNUSABLE_WEAPON)
		elseif kind == "NEVER" then
			blockedText = L.UNUSABLE_NEVER
		else
			blockedText = string.format(L.UNUSABLE_OTHER, extra or L.CARD_UNUSABLE_SUB)
		end
		if kind == "NEVER" or verdict == "UNCERTAIN" then verdict = "UNUSABLE" end
	end
	v.kind = verdict
	v.title = L["CARD_" .. verdict]
	v.spec = ns.SpecDisplayName(ctx.specKey)
	if ns.db.itemScore ~= false and ns.Score and TS.Advanced() then
		local score, _, _, quality = ns.Score.Item(link)
		if score and score > 0 then v.spec = v.spec .. "  " .. ns.Score.Text(L.SCORE_SHORT .. " " .. score, quality) end
	end
	v.approx = (res.confidence == "LOW")
	if (verdict == "UP" and not res.zeroOld) or verdict == "DOWN" or verdict == "SIDE" then v.pct = res.pct or 0 end
	if verdict == "UP" or verdict == "DOWN" or verdict == "SIDE" or verdict == "EMPTY" then
		v.meter = (verdict == "EMPTY" or res.zeroOld) and 1 or math.max(0.04, math.min(math.abs(res.pct or 0), 25) / 25)
	end
	if verdict == "UP" and res.zeroOld then
		v.sub = L.TT_ZERO_OLD
	elseif verdict == "EMPTY" then
		-- sin nada con qué comparar: el valor del objeto para tu especialización sirve para elegir
		local val = res.newScore or 0
		v.sub = string.format(L.CARD_EMPTY_VALUE, val >= 100 and string.format("%d", val + 0.5) or string.format("%.1f", val))
	elseif verdict == "UNCERTAIN" then
		v.sub = L.CARD_UNCERTAIN_SUB .. (res.pct and (" · " .. L.CARD_STATS_ONLY .. " " .. signed(res.pct, 1) .. "%") or "")
	elseif verdict == "UNUSABLE" then
		v.sub = L.CARD_UNUSABLE_SUB
		if res.pct then v.sub = v.sub .. " · " .. string.format(L.UNUSABLE_WOULD_BE, signed(res.pct, 1) .. "%") end
	end
	if verdict ~= "EQUIPPED" and verdict ~= "EMPTY" then
		v.vs = {}
		for _, old in ipairs(res.replaced or {}) do
			if old and old.icon then v.vs[#v.vs + 1] = old.icon end
		end
		if res.ilvlDiff and res.ilvlDiff ~= 0 then v.ilvl = res.ilvlDiff end
	end
	if res.reqLevel then v.req = string.format(L.TT_REQ_LEVEL_SHORT, res.reqLevel) end
	if verdict ~= "EQUIPPED" then
		v.gains, v.losses = ns.StatDiff(res, ctx)
		-- Por qué: la estadística que más mueve la comparación (y si se usan los pesos de subida)
		if not v.sub and (verdict == "UP" or verdict == "DOWN" or verdict == "SIDE") then
			local top
			for _, e in ipairs(v.gains) do if e.useful and (not top or e.imp > top.imp) then top = e end end
			for _, e in ipairs(v.losses) do if e.useful and (not top or e.imp > top.imp) then top = e end end
			if top and top.imp > 0 then
				v.sub = string.format(L.CARD_DRIVER, entryText(top)) .. (ctx.levelingWeights and L.CARD_DRIVER_LEVELING or "")
			end
			-- Lo que llevas está encantado: el encantamiento se queda en tu objeto (la comparación lo cuenta)
			for _, old in ipairs(res.replaced or {}) do
				if old and (tonumber(old.enchant) or 0) ~= 0 then
					v.sub = (v.sub and (v.sub .. "\n") or "") .. L.CARD_ENCHANTED
					break
				end
			end
		end
	end
	v.warn, v.warnGood = warningOf(res, verdict)
	if blockedText then v.warn, v.warnGood = blockedText, false end
	-- Valor para cada especialización (salvo que tu clase no pueda usarlo nunca)
	if ns.db.allSpecs ~= false and res.unusableKind ~= "NEVER" then
		v.specs = specRows(link, res, ctx)
	end
	if not v.specs and ns.db.otherSpecs and (TS.Advanced() or IsShiftKeyDown()) and (not ns.db.otherSpecsShift or IsShiftKeyDown()) then
		v.other = otherSpecsText(link, ctx.specKey)
	end
	-- Allegro: qué gemas poner (y si compensa el bono de huecos)
	if ns.db.gemAdvice ~= false and ns.Gems and res.data and (res.data.sockets or 0) > 0 then
		local gems = ns.Gems:Advice(res.data, ctx)
		if gems then v.other = v.other and (v.other .. "\n" .. gems) or gems end
	end
	return v
end

---------------------------------------------------------------------------
-- Modo líneas (dentro del tooltip)
---------------------------------------------------------------------------
local LINE_ICON = { UP = ICON_UP, EMPTY = ICON_UP, EQUIPPED = ICON_UP, DOWN = ICON_DOWN, UNUSABLE = ICON_DOWN, UNCERTAIN = ICON_MAYBE }
local LINE_COLOR = { UP = "good", EMPTY = "good", DOWN = "bad", UNUSABLE = "bad", SIDE = "warn", UNCERTAIN = "warn", EQUIPPED = "neutral", INFO = "grey" }

local function joinEntries(list, color, maxN)
	local parts = {}
	for i, e in ipairs(list) do
		if i > maxN then break end
		parts[#parts + 1] = C(e.useful and color or "grey", entryText(e))
	end
	return table.concat(parts, "  ")
end

local function renderLines(tooltip, v)
	if not v.sourceOnly then
		local col = LINE_COLOR[v.kind] or "grey"
		local main = (LINE_ICON[v.kind] or C("warn", "=")) .. " " .. C(col, v.title or "")
		if v.pct then main = main .. " " .. C(col, (v.approx and "~" or "") .. signed(v.pct, 1) .. "%") end
		if v.sub then main = main .. C("grey", "  " .. v.sub) end
		for _, icon in ipairs(v.vs or {}) do main = main .. "  |T" .. icon .. ":14:14|t" end
		if v.req then main = main .. C("warn", "  " .. v.req) end
		tooltip:AddLine(main .. C("grey", "  " .. (v.spec or "")))
		if v.gains and #v.gains > 0 then tooltip:AddLine("   " .. joinEntries(v.gains, "good", 5)) end
		if v.losses and #v.losses > 0 then tooltip:AddLine("   " .. joinEntries(v.losses, "bad", 4)) end
		if v.warn then tooltip:AddLine("   " .. C(v.warnGood and "good" or "bad", v.warn)) end
	end
	if v.src then tooltip:AddLine(ICON_BOSS .. " " .. v.src.where .. (v.src.chance and C("white", "  " .. v.src.chance) or "")) end
	if v.wished then tooltip:AddLine(ICON_STAR .. " " .. C("gold", ns.L.IN_WISHLIST)) end
	if v.specs then
		for _, r in ipairs(v.specs) do
			local left = "   " .. (r.mine and C("gold", r.name) or C("white", r.name))
			local right = (r.icon and (r.icon .. " ") or "") .. C(r.color, r.text)
			if tooltip.AddDoubleLine then tooltip:AddDoubleLine(left, right) else tooltip:AddLine(left .. "  " .. right) end
		end
	end
	if v.other then tooltip:AddLine("   " .. v.other, 1, 1, 1, true) end
	tooltip:Show()
end

---------------------------------------------------------------------------
-- Modo tarjeta
---------------------------------------------------------------------------
local PAD = 8
local ROW = 16
local MAX_CELLS = 10

local function font() return STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF" end

local function newText(parent, size, flags, justify)
	local fs = parent:CreateFontString(nil, "OVERLAY")
	TS.Theme.Fit(fs) -- que quepa (Core/Theme.lua)
	fs:SetFont(font(), size, flags or "")
	fs:SetJustifyH(justify or "LEFT")
	if fs.SetWordWrap then fs:SetWordWrap(false) end
	if fs.SetShadowOffset then fs:SetShadowOffset(1, -1) end
	return fs
end

local function solid(parent, layer, sub)
	local t = parent:CreateTexture(nil, layer or "ARTWORK", nil, sub)
	t:SetColorTexture(1, 1, 1, 1)
	return t
end

local function at(obj, card, x, y)
	obj:ClearAllPoints()
	obj:SetPoint("TOPLEFT", card, "TOPLEFT", x, -y)
end

local function createCard(tooltip)
	local c = CreateFrame("Frame", nil, tooltip)
	c:Hide()
	c.bg = solid(c, "BACKGROUND")
	c.bg:SetAllPoints()
	c.bg:SetColorTexture(0.03, 0.03, 0.05, 0.94)
	c.edges = {}
	local spec = { { "TOPLEFT", "TOPRIGHT", false }, { "BOTTOMLEFT", "BOTTOMRIGHT", false }, { "TOPLEFT", "BOTTOMLEFT", true }, { "TOPRIGHT", "BOTTOMRIGHT", true } }
	for i, s in ipairs(spec) do
		local e = solid(c, "BORDER")
		e:SetPoint(s[1])
		e:SetPoint(s[2])
		if s[3] then e:SetWidth(1) else e:SetHeight(1) end
		c.edges[i] = e
	end
	c.stripe = solid(c, "ARTWORK")
	c.stripe:SetPoint("TOPLEFT", 1, -1)
	c.stripe:SetPoint("BOTTOMLEFT", 1, 1)
	c.stripe:SetWidth(3)
	-- Fila 1: icono, veredicto, porcentaje, especialización (y nivel requerido)
	c.icon = c:CreateTexture(nil, "ARTWORK")
	c.icon:SetSize(20, 20)
	c.eq1, c.eq2 = solid(c, "ARTWORK"), solid(c, "ARTWORK")
	c.eq1:SetSize(13, 3)
	c.eq2:SetSize(13, 3)
	c.title = newText(c, 15, "OUTLINE")
	c.pct = newText(c, 15, "OUTLINE")
	c.spec = newText(c, 10, nil, "RIGHT")
	c.req = newText(c, 10, nil, "RIGHT")
	-- Fila 2: barra de mejora (o subtítulo) y objeto con el que se compara
	c.track = solid(c, "ARTWORK", 0)
	c.track:SetHeight(7)
	c.fill = solid(c, "ARTWORK", 1)
	c.fill:SetHeight(7)
	c.ticks = {}
	for i = 1, 3 do
		c.ticks[i] = solid(c, "OVERLAY")
		c.ticks[i]:SetSize(1, 7)
		c.ticks[i]:SetColorTexture(0, 0, 0, 0.45)
	end
	c.sub = newText(c, 11)
	c.vsText = newText(c, 10)
	c.vsIcons = {}
	for i = 1, 2 do
		local t = c:CreateTexture(nil, "ARTWORK")
		t:SetSize(16, 16)
		t:SetTexCoord(0.08, 0.92, 0.08, 0.92)
		c.vsIcons[i] = t
	end
	c.ilvl = newText(c, 10)
	-- Celdas de estadísticas (signo dibujado + texto)
	c.cells = {}
	for i = 1, MAX_CELLS do
		local cell = { h = solid(c, "ARTWORK"), v = solid(c, "ARTWORK"), text = newText(c, 12) }
		cell.h:SetSize(8, 2)
		cell.v:SetSize(2, 8)
		c.cells[i] = cell
	end
	c.sep = solid(c, "ARTWORK")
	c.sep:SetHeight(1)
	c.sep:SetColorTexture(1, 1, 1, 0.1)
	-- Procedencia, aviso y otras especializaciones
	c.skull = c:CreateTexture(nil, "ARTWORK")
	c.skull:SetSize(14, 14)
	c.skull:SetTexture(TEX_SKULL)
	c.srcText = newText(c, 11)
	c.chance = newText(c, 12, "OUTLINE", "RIGHT")
	c.alert = c:CreateTexture(nil, "ARTWORK")
	c.alert:SetSize(14, 14)
	c.warnText = newText(c, 11)
	c.star = c:CreateTexture(nil, "ARTWORK")
	c.star:SetSize(14, 14)
	c.star:SetTexture(TEX_STAR)
	c.wishText = newText(c, 11)
	c.other = newText(c, 10)
	-- Una fila por especialización: nombre a la izquierda, veredicto a la derecha
	c.specL, c.specR = {}, {}
	for i = 1, 5 do
		c.specL[i] = newText(c, 11)
		c.specR[i] = newText(c, 11, nil, "RIGHT")
	end
	tooltip.__gaCard = c
	return c
end

local function hideAll(c)
	for _, k in ipairs({ "icon", "eq1", "eq2", "title", "pct", "spec", "req", "track", "fill", "sub", "vsText", "ilvl",
		"sep", "skull", "srcText", "chance", "alert", "warnText", "star", "wishText", "other" }) do
		c[k]:Hide()
	end
	for _, t in ipairs(c.ticks) do t:Hide() end
	for _, t in ipairs(c.vsIcons) do t:Hide() end
	for i = 1, #(c.specL or {}) do c.specL[i]:Hide(); c.specR[i]:Hide() end
	for _, cell in ipairs(c.cells) do cell.h:Hide(); cell.v:Hide(); cell.text:Hide() end
end

local function width(fs) return fs:GetStringWidth() or 0 end

-- Coloca la tarjeta: debajo del tooltip o encima si no cabe.
-- Ancho = el del tooltip; las filas "duras" (veredicto, estadísticas) pueden ensancharla y las
-- "blandas" (jefe, avisos, otras especializaciones) no: si no caben se recortan con "...".
local SOFT_MAX = 300
local function place(c, tooltip)
	if not c:IsShown() then return end
	local tw = tooltip:GetWidth() or 0
	local hard, soft = c.hardW or 0, c.softW or 0
	-- Con un tooltip normal (>= 240 px) la tarjeta mide lo mismo que él; si es estrecho, hasta 300 px
	local softCap = (tw >= 240) and tw or SOFT_MAX
	local w = math.max(tw, hard, math.min(soft, math.max(hard, softCap)))
	c:SetWidth(w)
	c:ClearAllPoints()
	local bottom = tooltip:GetBottom()
	if bottom and bottom - (c.needH or 0) < 4 then
		c:SetPoint("BOTTOMLEFT", tooltip, "TOPLEFT", 0, -1)
	else
		c:SetPoint("TOPLEFT", tooltip, "BOTTOMLEFT", 0, 1)
	end
	local inner = w - (PAD + 4) - PAD
	c.srcText:SetWidth(math.max(40, inner - 17 - (c.chanceW or 0)))
	c.warnText:SetWidth(math.max(40, inner - 17))
	c.other:SetWidth(math.max(40, inner))
	c.sub:SetWidth(math.max(40, inner - (c.subInset or 0)))
	if c.meterFrac then
		local trackW = w - c.trackInset
		c.fill:SetWidth(math.max(1, trackW * c.meterFrac))
		for i, t in ipairs(c.ticks) do
			t:ClearAllPoints()
			t:SetPoint("TOPLEFT", c.track, "TOPLEFT", math.floor(trackW * i / 4), 0)
		end
	end
end

-- Celdas de estadísticas en dos columnas; devuelve filas usadas y ancho
local function layoutStats(c, v, y, x0)
	local gains, losses = v.gains or {}, v.losses or {}
	if #gains == 0 and #losses == 0 then return 0, 0 end
	local colL, colR = {}, {}
	if #gains > 0 and #losses > 0 then
		for i = 1, math.min(#gains, 4) do colL[#colL + 1] = { e = gains[i], plus = true } end
		for i = 1, math.min(#losses, 4) do colR[#colR + 1] = { e = losses[i], plus = false } end
	else
		local list, plus = (#gains > 0) and gains or losses, #gains > 0
		local n = math.min(#list, 6)
		local rows = math.ceil(n / 2)
		for i = 1, n do
			local target = (i <= rows) and colL or colR
			target[#target + 1] = { e = list[i], plus = plus }
		end
	end
	local idx = 0
	local function fill(col)
		local maxW = 0
		for _, it in ipairs(col) do
			idx = idx + 1
			local cell = c.cells[idx]
			it.cell = cell
			cell.text:SetText(entryText(it.e))
			local col3 = (not it.e.useful) and GREY or (it.plus and GOOD or BAD)
			it.color = col3
			cell.text:SetTextColor(col3[1], col3[2], col3[3])
			maxW = math.max(maxW, width(cell.text))
		end
		return maxW
	end
	local wL = fill(colL) + 14
	local wR = (#colR > 0) and (fill(colR) + 14) or 0
	local function put(col, x)
		for r, it in ipairs(col) do
			local cy = y + (r - 1) * ROW
			local cell, k = it.cell, it.color
			cell.h:SetColorTexture(k[1], k[2], k[3], 1)
			cell.v:SetColorTexture(k[1], k[2], k[3], 1)
			at(cell.h, c, x + 1, cy + 6)
			at(cell.v, c, x + 4, cy + 3)
			cell.h:Show()
			if it.plus then cell.v:Show() else cell.v:Hide() end
			at(cell.text, c, x + 14, cy + 1)
			cell.text:Show()
		end
	end
	put(colL, x0)
	if #colR > 0 then put(colR, x0 + wL + 16) end
	return math.max(#colL, #colR), wL + ((wR > 0) and (16 + wR) or 0)
end

local function renderCard(tooltip, v)
	local c = tooltip.__gaCard or createCard(tooltip)
	hideAll(c)
	local col = COLORS[v.kind] or COLORS.INFO
	local r, g, b = col[1], col[2], col[3]
	for _, e in ipairs(c.edges) do e:SetColorTexture(r, g, b, 0.6) end
	c.stripe:SetColorTexture(r, g, b, 0.95)
	local x0 = PAD + 4
	local y = PAD - 1
	local needW, softW = 0, 0
	c.meterFrac, c.chanceW, c.subInset = nil, 0, 0
	-- Medir los textos recortables con su ancho natural
	for _, fs in ipairs({ c.sub, c.srcText, c.warnText, c.other }) do fs:SetWidth(0) end

	if not v.sourceOnly then
		-- Fila 1
		if v.kind == "SIDE" then
			at(c.eq1, c, x0 + 3, y + 6)
			at(c.eq2, c, x0 + 3, y + 12)
			c.eq1:SetColorTexture(r, g, b, 1)
			c.eq2:SetColorTexture(r, g, b, 1)
			c.eq1:Show(); c.eq2:Show()
		elseif v.kind ~= "INFO" then
			local tex = (v.kind == "DOWN" or v.kind == "UNUSABLE") and TEX_NO or (v.kind == "UNCERTAIN" and TEX_ALERT) or TEX_OK
			c.icon:SetTexture(tex)
			c.icon:SetDesaturated(v.kind == "EQUIPPED")
			at(c.icon, c, x0, y)
			c.icon:Show()
		end
		local tx = (v.kind == "INFO") and x0 or (x0 + 26)
		c.title:SetText(v.title or "")
		c.title:SetTextColor(r, g, b)
		at(c.title, c, tx, y + 3)
		c.title:Show()
		local rowW = tx - x0 + width(c.title)
		if v.pct then
			c.pct:SetText((v.approx and "~" or "") .. signed(v.pct, 1) .. "%")
			c.pct:SetTextColor(r, g, b)
			c.pct:ClearAllPoints()
			c.pct:SetPoint("LEFT", c.title, "RIGHT", 8, 0)
			c.pct:Show()
			rowW = rowW + 8 + width(c.pct)
		end
		local rightW = 0
		if v.spec then
			c.spec:SetText(v.spec)
			c.spec:SetTextColor(GREY[1], GREY[2], GREY[3])
			c.spec:ClearAllPoints()
			c.spec:SetPoint("TOPRIGHT", c, "TOPRIGHT", -PAD, -(y + 1))
			c.spec:Show()
			rightW = width(c.spec)
		end
		if v.req then
			c.req:SetText(v.req)
			c.req:SetTextColor(1, 0.62, 0.15)
			c.req:ClearAllPoints()
			c.req:SetPoint("TOPRIGHT", c, "TOPRIGHT", -PAD, -(y + 12))
			c.req:Show()
			rightW = math.max(rightW, width(c.req))
		end
		needW = math.max(needW, rowW + (rightW > 0 and (20 + rightW) or 0))
		y = y + 25

		-- Fila 2: barra o subtítulo, y "vs" con el icono de lo que llevas
		local vsW = 0
		local nIcons = v.vs and math.min(#v.vs, 2) or 0
		if nIcons > 0 then
			local xr = PAD
			if v.ilvl then
				c.ilvl:SetText("ilvl " .. signed(v.ilvl, 0))
				local k = (v.ilvl > 0) and GOOD or BAD
				c.ilvl:SetTextColor(k[1], k[2], k[3])
				c.ilvl:ClearAllPoints()
				c.ilvl:SetPoint("TOPRIGHT", c, "TOPRIGHT", -xr, -(y - 1))
				c.ilvl:Show()
				xr = xr + width(c.ilvl) + 6
			end
			for i = nIcons, 1, -1 do
				local t = c.vsIcons[i]
				t:SetTexture(v.vs[i])
				t:ClearAllPoints()
				t:SetPoint("TOPRIGHT", c, "TOPRIGHT", -xr, -(y - 5))
				t:Show()
				xr = xr + 18
			end
			c.vsText:SetText(ns.L.CARD_VS)
			c.vsText:SetTextColor(GREY[1], GREY[2], GREY[3])
			c.vsText:ClearAllPoints()
			c.vsText:SetPoint("TOPRIGHT", c, "TOPRIGHT", -(xr + 2), -(y - 1))
			c.vsText:Show()
			vsW = xr + width(c.vsText) + 10 - PAD
		end
		if v.meter then
			c.track:ClearAllPoints()
			c.track:SetPoint("TOPLEFT", c, "TOPLEFT", x0, -(y + 1))
			c.track:SetPoint("TOPRIGHT", c, "TOPRIGHT", -(PAD + vsW), -(y + 1))
			c.track:SetColorTexture(1, 1, 1, 0.09)
			c.fill:ClearAllPoints()
			c.fill:SetPoint("TOPLEFT", c.track, "TOPLEFT", 0, 0)
			c.fill:SetColorTexture(r, g, b, 0.95)
			c.track:Show(); c.fill:Show()
			for _, t in ipairs(c.ticks) do t:Show() end
			c.meterFrac, c.trackInset = v.meter, x0 + PAD + vsW
			needW = math.max(needW, 110 + vsW)
			y = y + 14
			if v.sub then
				c.sub:SetText(v.sub)
				c.sub:SetTextColor(GREY[1], GREY[2], GREY[3])
				at(c.sub, c, x0, y)
				c.sub:Show()
				softW = math.max(softW, width(c.sub))
				local _, breaks = v.sub:gsub("\n", "")
				y = y + 15 * (1 + breaks)
			end
		elseif v.sub or vsW > 0 then
			if v.sub then
				c.sub:SetText(v.sub)
				c.sub:SetTextColor(GREY[1], GREY[2], GREY[3])
				at(c.sub, c, x0, y - 1)
				c.sub:Show()
				c.subInset = (vsW > 0) and (vsW + 10) or 0
				softW = math.max(softW, width(c.sub) + c.subInset)
			end
			needW = math.max(needW, vsW + 50)
			local _, breaks = (v.sub or ""):gsub("\n", "")
			y = y + 16 + 14 * breaks
		end

		-- Lo que suma y lo que resta
		local rows, statsW = layoutStats(c, v, y + 2, x0)
		if rows > 0 then
			y = y + 2 + rows * ROW
			needW = math.max(needW, statsW)
		end
	end

	-- Separador y filas inferiores
	local hasBottom = v.src or v.warn or v.other or v.wished or v.specs
	if hasBottom and not v.sourceOnly then
		y = y + 4
		c.sep:ClearAllPoints()
		c.sep:SetPoint("TOPLEFT", c, "TOPLEFT", x0, -y)
		c.sep:SetPoint("TOPRIGHT", c, "TOPRIGHT", -PAD, -y)
		c.sep:Show()
		y = y + 5
	end
	if v.src then
		at(c.skull, c, x0 - 1, y)
		c.skull:Show()
		c.srcText:SetText(v.src.where)
		at(c.srcText, c, x0 + 17, y + 1)
		c.srcText:Show()
		local cw = 0
		if v.src.chance then
			c.chance:SetText(v.src.chance)
			c.chance:SetTextColor(1, 1, 1)
			c.chance:ClearAllPoints()
			c.chance:SetPoint("TOPRIGHT", c, "TOPRIGHT", -PAD, -(y + 1))
			c.chance:Show()
			cw = width(c.chance) + 12
		end
		c.chanceW = cw
		needW = math.max(needW, 17 + 60 + cw)
		softW = math.max(softW, 17 + width(c.srcText) + cw)
		y = y + ROW + 1
	end
	if v.warn then
		c.alert:SetTexture(v.warnGood and TEX_OK or TEX_ALERT)
		at(c.alert, c, x0 - 1, y)
		c.alert:Show()
		c.warnText:SetText(v.warn)
		local k = v.warnGood and GOOD or { 1, 0.45, 0.35 }
		c.warnText:SetTextColor(k[1], k[2], k[3])
		at(c.warnText, c, x0 + 17, y + 1)
		c.warnText:Show()
		softW = math.max(softW, 17 + width(c.warnText))
		y = y + ROW + 1
	end
	if v.wished then
		at(c.star, c, x0 - 1, y)
		c.star:Show()
		c.wishText:SetText(ns.L.IN_WISHLIST)
		c.wishText:SetTextColor(1, 0.82, 0)
		at(c.wishText, c, x0 + 17, y + 1)
		c.wishText:Show()
		softW = math.max(softW, 17 + width(c.wishText))
		y = y + ROW + 1
	end
	if v.specs then
		for i, row in ipairs(v.specs) do
			local L, R = c.specL[i], c.specR[i]
			if not L then break end
			L:SetText(row.mine and C("gold", row.name) or row.name)
			L:SetTextColor(1, 1, 1)
			at(L, c, x0, y + 1)
			L:Show()
			R:SetText((row.icon and (row.icon .. " ") or "") .. C(row.color, row.text))
			R:ClearAllPoints()
			R:SetPoint("TOPRIGHT", c, "TOPRIGHT", -PAD, -(y + 1))
			R:Show()
			needW = math.max(needW, width(L) + 16 + width(R))
			y = y + ROW - 1
		end
		y = y + 2
	end
	if v.other then
		c.other:SetText(v.other)
		at(c.other, c, x0, y + 1)
		c.other:Show()
		softW = math.max(softW, width(c.other))
		y = y + ROW - 2
	end

	c.hardW = math.ceil(needW + x0 + PAD)
	c.softW = math.ceil(softW + x0 + PAD)
	c.needH = math.ceil(y + PAD - 2)
	c:SetHeight(c.needH)
	c:Show()
	place(c, tooltip)

	-- Ganchos una sola vez: ocultar con el tooltip y recolocar si cambia de tamaño
	if not tooltip.__gaCardHooked and tooltip.HookScript then
		tooltip.__gaCardHooked = true
		pcall(tooltip.HookScript, tooltip, "OnHide", function(self) if self.__gaCard then self.__gaCard:Hide() end end)
		pcall(tooltip.HookScript, tooltip, "OnSizeChanged", function(self) if self.__gaCard then place(self.__gaCard, self) end end)
		pcall(tooltip.HookScript, tooltip, "OnShow", function(self) if self.__gaCard then place(self.__gaCard, self) end end)
	end
end

-- Texto de la tarjeta (para pruebas y depuración)
function ns.TooltipCardText(tooltip)
	local c = tooltip and tooltip.__gaCard
	if not c or not c:IsShown() then return nil end
	local out = {}
	local function add(...)
		local parts = {}
		for i = 1, select("#", ...) do
			local fs = select(i, ...)
			if fs and fs:IsShown() and fs:GetText() and fs:GetText() ~= "" then parts[#parts + 1] = fs:GetText() end
		end
		if #parts > 0 then out[#out + 1] = table.concat(parts, "  ") end
	end
	add(c.title, c.pct, c.spec, c.req)
	add(c.sub, c.vsText, c.ilvl)
	local cells = {}
	for _, cell in ipairs(c.cells) do
		if cell.text:IsShown() then cells[#cells + 1] = (cell.v:IsShown() and "[+]" or "[-]") .. " " .. cell.text:GetText() end
	end
	if #cells > 0 then out[#out + 1] = table.concat(cells, " | ") end
	add(c.srcText, c.chance)
	add(c.warnText)
	add(c.wishText)
	for i = 1, #(c.specL or {}) do add(c.specL[i], c.specR[i]) end
	add(c.other)
	return out, c.meterFrac
end

---------------------------------------------------------------------------
-- Entrada
---------------------------------------------------------------------------
function ns:AddTooltipInfo(tooltip, link)
	if not ns.db or not ns.db.tooltip or not link or ns.IsSecret(link) then return end
	local ctx = ns:GetContext()
	if not ctx then return end
	local res = compareCached(link, ctx)
	if not res or res.status == "nocontext" then return end
	local itemID = tonumber(string.match(link, "item:(%d+)"))
	local v = buildView(res, ctx, link, itemID)
	if v.sourceOnly and not v.src and not v.wished then return end
	local useCard = ns.db.tooltipCard ~= false and CARD_TOOLTIPS[tooltip:GetName() or ""]
	if useCard then
		renderCard(tooltip, v)
	else
		renderLines(tooltip, v)
	end
end

---------------------------------------------------------------------------
-- Ganchos
---------------------------------------------------------------------------
local function clearFlag(tooltip)
	tooltip.__gaDone = nil
	if tooltip.__gaCard then tooltip.__gaCard:Hide() end
end

local function handle(tooltip, data)
	if not tooltip or EXCLUDED[tooltip:GetName() or ""] then return end
	if tooltip.IsForbidden and tooltip:IsForbidden() then return end
	if not tooltip.__gaHooked then
		tooltip.__gaHooked = true
		if tooltip.HookScript then pcall(tooltip.HookScript, tooltip, "OnTooltipCleared", clearFlag) end
	end
	if tooltip.__gaDone then return end
	local link = getLinkFromTooltip(tooltip, data)
	if not link then return end
	tooltip.__gaDone = true
	local ok, err = pcall(ns.AddTooltipInfo, ns, tooltip, link)
	if not ok and ns.debug then ns.Print("tooltip:", err) end
end

function ns:SetupTooltips()
	if ns.tooltipsHooked then return end
	ns.tooltipsHooked = true
	local tooltips = { GameTooltip, ItemRefTooltip }
	for _, tt in ipairs(tooltips) do
		if tt and tt.HookScript and not tt.__gaHooked then
			tt.__gaHooked = true
			pcall(tt.HookScript, tt, "OnTooltipCleared", clearFlag)
		end
	end
	if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType and Enum.TooltipDataType.Item then
		TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tooltip, data)
			handle(tooltip, data)
		end)
	else
		for _, tt in ipairs(tooltips) do
			if tt and tt.HookScript then
				pcall(tt.HookScript, tt, "OnTooltipSetItem", function(self) handle(self) end)
			end
		end
	end
end
