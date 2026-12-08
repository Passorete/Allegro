-- Allegro - Tempo/HUD.lua
-- Panel compacto de Tempo: estado del pull (MVP), barras con el umbral, consejo de ruta (CTI),
-- enemigos en ruta, bolsas, grupo y eficiencia de la sesión. Mismo estilo visual que Quest Radar.
local _, TS = ...; local ns = TS.Tempo
local API = TS.API

local HUD = {}
ns.HUD = HUD

local UI, C
local frame
local WIDTH = 236

local function Cfg() return ns.db.hud end
local function L() return TS.L end

local COL = {
	ready = { 0.30, 0.90, 0.40 }, regen = { 1.00, 0.78, 0.25 }, combat = { 1.00, 0.38, 0.35 },
	hp = { 0.25, 0.80, 0.35 }, hpLow = { 0.90, 0.30, 0.28 }, mp = { 0.28, 0.55, 1.00 },
	muted = { 0.58, 0.60, 0.67 }, text = { 0.95, 0.95, 0.97 }, warn = { 1.00, 0.55, 0.25 },
	blue = { 0.45, 0.70, 1.00 },
}

---------------------------------------------------------------------------
-- Construcción
---------------------------------------------------------------------------
local function Bar(parent, color)
	local b = CreateFrame("Frame", nil, parent)
	b:SetHeight(12)
	b.bg = UI.Solid(b, "BACKGROUND", { 1, 1, 1, 0.08 })
	b.bg:SetAllPoints()
	b.fill = UI.Solid(b, "ARTWORK", color)
	b.fill:SetPoint("TOPLEFT")
	b.fill:SetPoint("BOTTOMLEFT")
	-- barra del juego para cuando la vida o el maná llegan como valores secretos
	b.secret = CreateFrame("StatusBar", nil, b)
	b.secret:SetAllPoints()
	b.secret:SetStatusBarTexture("Interface\\Buttons\\WHITE8X8")
	b.secret:SetStatusBarColor(color[1], color[2], color[3], 0.6)
	b.secret:Hide()
	b.mark = UI.Solid(b, "OVERLAY", { 1, 1, 1, 0.95 })
	b.mark:SetWidth(2)
	b.mark:SetPoint("TOP", b, "TOPLEFT", 0, 2)
	b.mark:SetPoint("BOTTOM", b, "BOTTOMLEFT", 0, -2)
	b.text = UI.Font(b, 10, COL.text, "OUTLINE")
	b.text:SetPoint("LEFT", 4, 0)
	b.right = UI.Font(b, 10, COL.text, "OUTLINE")
	b.right:SetPoint("RIGHT", -4, 0)
	b.right:SetJustifyH("RIGHT")
	function b:SetSecret(kind, label)
		self.fill:Hide()
		self.mark:Hide()
		self.right:SetText("")
		self.text:SetText(label or "")
		self.secret:SetShown(API.FillSecretBar(self.secret, kind))
	end
	function b:Set(pct, req, label, good, colorOverride)
		self.secret:Hide()
		self.fill:Show()
		local w = math.max(1, (self:GetWidth() or 200))
		pct = TS.Clamp(pct or 0, 0, 100)
		self.fill:SetWidth(math.max(1, w * pct / 100))
		local c = colorOverride or color
		self.fill:SetVertexColor(c[1], c[2], c[3], good and 0.95 or 0.6)
		if req then
			self.mark:ClearAllPoints()
			self.mark:SetPoint("TOP", self, "TOPLEFT", w * TS.Clamp(req, 0, 100) / 100, 2)
			self.mark:SetPoint("BOTTOM", self, "BOTTOMLEFT", w * TS.Clamp(req, 0, 100) / 100, -2)
			self.mark:Show()
		else
			self.mark:Hide()
		end
		self.text:SetText(label or "")
		self.right:SetText(req and (string.format("%d%%", math.floor(req + 0.5))) or "")
	end
	return b
end

local function Line(parent, icon)
	local l = CreateFrame("Frame", nil, parent)
	l:SetHeight(16)
	l.icon = l:CreateTexture(nil, "ARTWORK")
	l.icon:SetSize(13, 13)
	l.icon:SetPoint("LEFT", 0, 0)
	if icon then l.icon:SetTexture(icon) end
	l.text = UI.Font(l, 11, COL.text)
	l.text:SetPoint("LEFT", l.icon, "RIGHT", 6, 0)
	l.text:SetPoint("RIGHT", 0, 0)
	l.text:SetWordWrap(false)
	function l:Set(text, color, tex)
		if tex then self.icon:SetTexture(tex) end
		self.text:SetText(text or "")
		local c = color or COL.text
		self.text:SetTextColor(c[1], c[2], c[3])
	end
	return l
end

local function Build()
	frame = CreateFrame("Button", "AllegroHUD", UIParent, "BackdropTemplate")
	frame:SetSize(WIDTH, 120)
	frame:SetFrameStrata("MEDIUM")
	frame:SetClampedToScreen(true)
	frame:SetMovable(true)
	frame:EnableMouse(true)
	frame:RegisterForDrag("LeftButton")
	frame:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	UI.Backdrop(frame, { 0.067, 0.071, 0.090, 0.80 }, { 0.19, 0.2, 0.245, 0.7 })

	frame.logo = frame:CreateTexture(nil, "ARTWORK")
	frame.logo:SetTexture(TS.MEDIA .. "logo")
	frame.logo:SetSize(16, 16)
	frame.logo:SetPoint("TOPLEFT", 8, -7)
	frame.title = UI.Font(frame, 11, C.accent, "OUTLINE")
	frame.title:SetPoint("LEFT", frame.logo, "RIGHT", 5, 0)
	frame.title:SetText("TEMPO")
	frame.corner = UI.Font(frame, 10, COL.muted)
	frame.corner:SetPoint("TOPRIGHT", -8, -9)
	frame.corner:SetJustifyH("RIGHT")

	frame.status = UI.Font(frame, 13, COL.text, "OUTLINE")
	frame.status:SetPoint("TOPLEFT", 10, -28)
	frame.status:SetPoint("RIGHT", -10, 0)
	frame.status:SetWordWrap(false)

	frame.hp = Bar(frame, COL.hp)
	frame.mp = Bar(frame, COL.mp)
	frame.route = Line(frame, TS.MEDIA .. "arrow")
	frame.mob = Line(frame, TS.MEDIA .. "kill")
	frame.travel = Line(frame, "Interface\\Icons\\Ability_Mount_Gryphon_01")
	frame.bags = Line(frame, "Interface\\Icons\\INV_Misc_Bag_08")
	frame.party = Line(frame, TS.MEDIA .. "party")
	frame.xp = Line(frame, TS.MEDIA .. "levelup")
	frame.dur = Line(frame, "Interface\\Icons\\Trade_BlackSmithing")
	frame.stats = UI.Font(frame, 10, COL.muted)
	frame.stats:SetWordWrap(false)

	frame:SetScript("OnDragStart", function(self) if not Cfg().locked then self:StartMoving() end end)
	frame:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		local a, _, b, x, y = self:GetPoint()
		Cfg().point = { a, b, x, y }
	end)
	frame:SetScript("OnClick", function(self, button)
		if button == "RightButton" then HUD:ShowMenu(self) else TS:OpenPanel("tempo") end
	end)
	frame:SetScript("OnEnter", function(self) HUD:ShowTooltip(self) end)
	frame:SetScript("OnLeave", function() GameTooltip:Hide() end)
	HUD:ApplyPosition()
end

function HUD:ApplyPosition()
	if not frame then return end
	local cfg = Cfg()
	local p = cfg.point
	frame:ClearAllPoints()
	frame:SetPoint(p[1], UIParent, p[2], p[3], p[4])
	frame:SetScale(cfg.scale or 1)
	frame:SetAlpha(cfg.alpha or 1)
end

---------------------------------------------------------------------------
-- Textos
---------------------------------------------------------------------------
local function Secs(s)
	if not s then return "?" end
	if s >= 60 then return TS.FormatTime(s) end
	return string.format("%d s", math.max(1, math.floor(s + 0.5)))
end

local function StatusText(state)
	local T = L()
	if state.inCombat then
		local start = TS.State.combatStart
		return T.HUD_COMBAT .. (start and ("  " .. TS.FormatTime(API.Now() - start)) or ""), COL.combat
	end
	if state.hp == nil and (ns.diag and ns.diag.ticks or 0) > 4 then return T.HUD_NO_READ, COL.muted end
	if state.ready == nil then return T.HUD_IDLE, COL.muted end
	local simple = not TS.Advanced()
	if state.ready then return simple and T.S_READY or T.HUD_READY, COL.ready end
	if simple then
		local what = (state.limiting == "mp") and T.S_WAIT_MP or T.S_WAIT_HP
		if state.eta then return string.format(T.S_WAIT_ETA, what, Secs(state.eta)), COL.regen end
		return what, COL.regen
	end
	local what = (state.limiting == "mp") and T.MANA or T.HEALTH
	if state.eta then
		return string.format(T.HUD_REGEN_ETA, what, Secs(state.eta)), COL.regen
	end
	return string.format(T.HUD_REGEN, what), COL.regen
end

HUD.StatusText = StatusText -- la página de inicio de la ventana única lo reutiliza

local function RouteText(route)
	local T = L()
	if not route then return nil end
	if route.kind == "OTHER_ZONE" then return string.format(T.ROUTE_OTHER_ZONE, route.title or "?"), COL.muted end
	if route.kind == "READY" or route.kind == "TRAVEL" then
		return string.format(T.ROUTE_TRAVEL, Secs(route.travel), route.title or "?"), COL.text
	end
	if route.kind == "LEAVE_NOW" then
		return string.format(T.ROUTE_LEAVE_NOW, Secs(route.travel), math.floor(route.arrive or 0),
			route.arriveRes == "mp" and T.MANA or T.HEALTH), COL.ready
	end
	if route.kind == "WAIT" then
		return string.format(T.ROUTE_WAIT, Secs(route.wait), Secs(route.travel)), COL.regen
	end
	return nil
end

local ICON_FLY, ICON_HEARTH = "Interface\\Icons\\Ability_Mount_Gryphon_01", "Interface\\Icons\\INV_Misc_Rune_01"
local function TravelText(plan)
	if not plan or not ns.Travel then return nil end
	return ns.Travel.Short(plan), COL.ready, plan.kind == "FLY" and ICON_FLY or ICON_HEARTH
end

local function MobText(mob, state)
	local T = L()
	if not mob then return nil end
	local count = (mob.count and mob.count > 0) and string.format(T.MOB_LEFT, mob.count) or ""
	if mob.danger then return string.format(T.MOB_DANGER, mob.name), COL.combat end
	if not mob.ahead then return string.format(T.MOB_NEAR, mob.name, count), COL.muted end
	if state.ready == false then return string.format(T.MOB_WAIT, mob.name, count), COL.regen end
	return string.format(T.MOB_GO, mob.name, count), COL.ready
end

local function BagsText()
	local T = L()
	local B = ns.Bags
	if not B or (B.total or 0) == 0 then return nil end
	local p = B:Prediction()
	local cfg = ns.db.bags
	local critical = B.free <= cfg.warnSlots or (p.minutes and p.minutes <= cfg.warnMinutes)
	if B.free == 0 then return T.BAGS_FULL_NOW, COL.combat end
	local text = string.format(T.BAGS_FREE_SHORT or T.BAGS_FREE, B.free)
	if p.minutes then
		text = text .. "  ·  " .. string.format(T.BAGS_FULL_MIN, math.max(1, math.floor(p.minutes + 0.5)))
	elseif p.fights then
		text = text .. "  ·  " .. string.format(T.BAGS_FULL_FIGHTS, math.max(1, math.floor(p.fights + 0.5)))
	end
	return text, critical and COL.warn or COL.text
end

local function PartyText()
	local T = L()
	local s = ns.Party and ns.Party:Summary()
	if not s then return nil end
	local text = string.format(T.PARTY_READY, s.ready, s.total)
	if s.slowest then
		text = text .. "  ·  " .. s.slowest.name .. (s.slowest.eta and (" " .. Secs(s.slowest.eta)) or "")
	end
	return text, (s.ready == s.total) and COL.ready or COL.blue
end

local function XPText()
	local P = ns.Progress
	local x = P and P:XP()
	if not x then return nil end
	if not x.perHour then return string.format(L().XP_LINE_WAIT, P.Short(x.toLevel), x.level + 1), COL.muted end
	return string.format(L().XP_LINE, P.Short(x.perHour), x.level + 1, TS.FormatTime(x.seconds)), COL.text
end

local function DurText()
	local d = ns.Progress and ns.Progress:DurabilityWarning()
	if not d then return nil end
	return string.format(L().DUR_LINE, math.floor(d + 0.5)), d <= 10 and COL.combat or COL.warn
end

local function StatsText()
	local eff, total = ns.Efficiency()
	if not eff then return nil end
	local s = ns.session
	return string.format(L().STATS_LINE, math.floor(eff + 0.5), TS.FormatTime(s.regen), TS.FormatTime(s.idle), TS.FormatTime(total))
end

---------------------------------------------------------------------------
-- Dibujo
---------------------------------------------------------------------------
-- Colocar una fila del HUD solo si cambia de sitio (se actualiza cada medio segundo)
local layoutY = 0
local function Place(widget, height, show)
	if not show then
		if widget:IsShown() then widget:Hide() end
		return
	end
	if widget.layoutY ~= layoutY then
		widget:ClearAllPoints()
		widget:SetPoint("TOPLEFT", 10, layoutY)
		widget:SetPoint("TOPRIGHT", -10, layoutY)
		widget.layoutY = layoutY
	end
	if not widget:IsShown() then widget:Show() end
	layoutY = layoutY - height
end

function HUD:Update(state)
	if not frame then return end
	local cfg = Cfg()
	local hide = not cfg.enabled or (cfg.hideInCombat and state and state.inCombat)
	if hide then frame:Hide() return end
	state = state or ns.state
	layoutY = -46
	local text, color = StatusText(state)
	frame.status:SetText(text)
	frame.status:SetTextColor(color[1], color[2], color[3])

	local eff = ns.Efficiency()
	frame.corner:SetText(eff and string.format(L().EFF_SHORT, math.floor(eff + 0.5)) or "")

	local req = state.req
	local hidden = state.hp == nil and cfg.bars and not state.inCombat
	if hidden then
		-- el juego oculta la vida: se pinta igual con sus barras, pero sin umbral ni cálculos
		Place(frame.hp, 15, true)
		frame.hp:SetSecret("hp", L().HEALTH)
		local mana = API.UsesMana("player")
		Place(frame.mp, 15, mana)
		if mana then frame.mp:SetSecret("mp", L().MANA) end
		layoutY = layoutY - 2
	end
	local showBars = cfg.bars and state.hp ~= nil
	if not hidden then Place(frame.hp, 15, showBars) end
	if showBars then
		local good = not req or state.hp >= req.hp
		frame.hp:Set(state.hp, req and req.hp, string.format(L().HP_PCT, math.floor(state.hp + 0.5)), good,
			good and COL.hp or COL.hpLow)
	end
	local showMp = showBars and state.mp ~= nil
	if not hidden then Place(frame.mp, 15, showMp) end
	if showMp then
		local good = not req or state.mp >= req.mp
		frame.mp:Set(state.mp, req and req.mp, string.format(L().MP_PCT, math.floor(state.mp + 0.5)), good)
	end
	if showBars then layoutY = layoutY - 2 end

	local rt, rc = nil, nil
	if cfg.route and not state.inCombat then rt, rc = RouteText(state.route) end
	Place(frame.route, 17, rt ~= nil)
	if rt then frame.route:Set(rt, rc) end

	local tt, tc, ti = nil, nil, nil
	if cfg.route and not state.inCombat then tt, tc, ti = TravelText(state.travel) end
	Place(frame.travel, 17, tt ~= nil)
	if tt then frame.travel:Set(tt, tc, ti) end

	local mt, mc = nil, nil
	if cfg.route and not state.inCombat then mt, mc = MobText(state.mob, state) end
	Place(frame.mob, 17, mt ~= nil)
	if mt then frame.mob:Set(mt, mc) end

	local bt, bc = nil, nil
	if cfg.bags and ns.db.bags.enabled then bt, bc = BagsText() end
	Place(frame.bags, 17, bt ~= nil)
	if bt then frame.bags:Set(bt, bc) end

	local pt, pc = nil, nil
	if cfg.party then pt, pc = PartyText() end
	Place(frame.party, 17, pt ~= nil)
	if pt then frame.party:Set(pt, pc) end

	local xt, xc = nil, nil
	if cfg.xp then xt, xc = XPText() end
	Place(frame.xp, 17, xt ~= nil)
	if xt then frame.xp:Set(xt, xc) end

	local dt, dc = DurText()
	Place(frame.dur, 17, dt ~= nil)
	if dt then frame.dur:Set(dt, dc) end

	local st = cfg.stats and TS.Advanced() and StatsText() or nil
	if st then
		local sy = layoutY - 2
		if frame.stats.layoutY ~= sy then
			frame.stats:ClearAllPoints()
			frame.stats:SetPoint("TOPLEFT", 10, sy)
			frame.stats:SetPoint("RIGHT", -10, 0)
			frame.stats.layoutY = sy
		end
		frame.stats:SetText(st)
		frame.stats:Show()
		layoutY = layoutY - 16
	else
		frame.stats:Hide()
	end
	local height = -layoutY + 8
	if frame.layoutHeight ~= height then
		frame:SetHeight(height)
		frame.layoutHeight = height
	end
	frame:Show()
end

---------------------------------------------------------------------------
-- Tooltip y menú
---------------------------------------------------------------------------
function HUD:ShowTooltip(owner)
	local T = L()
	local tt = GameTooltip
	tt:SetOwner(owner, "ANCHOR_LEFT")
	tt:SetText(TS.TITLE .. " · Metronome", 0.91, 0.71, 0.13)
	local state = ns.state
	local req = state.req
	local model = ns.char.model
	if state.travel and ns.Travel then tt:AddLine(ns.Travel.Text(state.travel), 0.3, 0.9, 0.4, true) end
	if not TS.Advanced() then
		self:SimpleTooltip(tt, T, state, req)
		return
	end
	if req then
		local riskLabel = T[ns.Pull.RISK[req.risk].label] or req.risk
		tt:AddLine(string.format(T.TT_MVP, math.floor(req.hp + 0.5), math.floor(req.mp + 0.5), riskLabel), 1, 1, 1)
		if req.learning then
			tt:AddLine(string.format(T.TT_LEARNING, model.n or 0), 0.6, 0.62, 0.68)
		else
			local hp, mp = model.hp, model.mp
			tt:AddLine(string.format(T.TT_COST, model.n or 0,
				hp and hp.mean or 0, ns.SD(hp), mp and mp.mean or 0, ns.SD(mp)), 0.6, 0.62, 0.68)
		end
	end
	local rHp, rMp = ns.RegenRate("hp", "idle"), ns.RegenRate("mp", "idle")
	local rEat = ns.RegenRate("mp", "eat") or ns.RegenRate("hp", "eat")
	tt:AddLine(string.format(T.TT_REGEN, rHp or 0, rMp or 0, rEat or 0), 0.6, 0.62, 0.68)
	local x = ns.Progress and ns.Progress:XP()
	if x then
		tt:AddLine(" ")
		tt:AddLine(string.format(T.TT_XP, ns.Progress.Short(x.gained), x.pct, ns.Progress.Short(x.toLevel)), 1, 1, 1)
		if x.rested and x.rested > 0 then
			tt:AddLine(string.format(T.TT_RESTED, ns.Progress.Short(x.rested)), 0.45, 0.7, 1)
		end
	end
	if ns.Progress and ns.Progress.durability then
		tt:AddLine(string.format(T.TT_DUR, ns.Progress.durability), 0.6, 0.62, 0.68)
	end
	-- bolsas: qué vender o tirar
	if ns.Bags and ns.db.bags.enabled then
		local list = ns.Bags:Candidates(5)
		local value, n = ns.Bags:JunkValue()
		if n > 0 then
			tt:AddLine(" ")
			tt:AddLine(string.format(T.TT_JUNK, n, TS.Money(value)), 1, 0.82, 0)
			for _, c in ipairs(list) do
				tt:AddLine("   " .. c.link .. (c.count > 1 and (" x" .. c.count) or "") ..
					"  |cff999999" .. (c.reason == "GEAR" and T.JUNK_GEAR or T.JUNK_GRAY) .. "|r", 1, 1, 1)
			end
		end
	end
	-- grupo
	if ns.Party then
		local any = false
		for name, m in pairs(ns.Party.members) do
			if not any then tt:AddLine(" ") tt:AddLine(T.TT_PARTY, 0.45, 0.7, 1) any = true end
			local parts = { m.ready and ("|cff4ce65c" .. T.READY_WORD .. "|r") or ("|cffffc040" .. Secs(m.eta) .. "|r") }
			parts[#parts + 1] = string.format(T.HP_PCT, m.hp or 0)
			if m.mp then parts[#parts + 1] = string.format(T.MP_PCT, m.mp) end
			tt:AddLine("   " .. name .. ": " .. table.concat(parts, "  ·  "), 0.85, 0.85, 0.85)
		end
	end
	tt:AddLine(" ")
	tt:AddLine(T.TT_HINT, 0.45, 0.8, 1)
	tt:Show()
end

-- Modo sencillo: qué hacer ahora, en lenguaje llano y sin números de más
function HUD:SimpleTooltip(tt, T, state, req)
	local model = ns.char.model
	if state.hp == nil then
		tt:AddLine(T.S_TT_NO_READ, 1, 1, 1, true)
	elseif req then
		if req.learning then
			tt:AddLine(string.format(T.S_TT_LEARNING, math.max(0, 3 - (model.n or 0))), 1, 1, 1, true)
		elseif state.mp then
			tt:AddLine(string.format(T.S_TT_NEED, math.floor(req.hp + 0.5), math.floor(req.mp + 0.5)), 1, 1, 1, true)
		else
			tt:AddLine(string.format(T.S_TT_NEED_HP, math.floor(req.hp + 0.5)), 1, 1, 1, true)
		end
	end
	local x = ns.Progress and ns.Progress:XP()
	if x then
		tt:AddLine(" ")
		if x.perHour then
			tt:AddLine(string.format(T.S_TT_XP, x.level + 1, TS.FormatTime(x.seconds)), 1, 1, 1, true)
		else
			tt:AddLine(string.format(T.S_TT_XP_LEFT, ns.Progress.Short(x.toLevel), x.level + 1), 1, 1, 1, true)
		end
		if x.rested and x.rested > 0 then tt:AddLine(T.S_TT_RESTED, 0.45, 0.7, 1, true) end
		-- 2.0: equivalencia en enemigos y misiones
		local r = ns.Leveling and ns.db.leveling.enabled and ns.Leveling:Remaining()
		if r and (r.kills or r.quests) then
			tt:AddLine(string.format(T.S_TT_XP_EQUIV, r.kills and tostring(r.kills) or "?", r.quests and tostring(r.quests) or "?"), 0.85, 0.85, 0.85, true)
		end
	end
	local d = ns.Progress and ns.Progress:DurabilityWarning()
	if d then tt:AddLine(string.format(T.DUR_LINE, math.floor(d + 0.5)), 1, 0.55, 0.25, true) end
	if ns.Bags and ns.db.bags.enabled then
		local value, n = ns.Bags:JunkValue()
		if n > 0 then
			tt:AddLine(" ")
			tt:AddLine(string.format(T.S_TT_JUNK, n, TS.Money(value)), 1, 0.82, 0, true)
		end
	end
	tt:AddLine(" ")
	tt:AddLine(T.S_TT_HINT, 0.45, 0.8, 1, true)
	tt:Show()
end

function HUD:ShowMenu(owner)
	local T = L()
	local cfg = Cfg()
	UI.ShowMenu(owner, {
		{ text = "Metronome", isTitle = true },
		{ text = T.MENU_OPTIONS, icon = TS.MEDIA .. "logo", func = function() TS:OpenPanel("tempo") end },
		{ text = cfg.locked and T.MENU_UNLOCK or T.MENU_LOCK, func = function() cfg.locked = not cfg.locked end },
		{ text = T.MENU_RESET_SESSION, func = function() ns:ResetSession() end },
		{ text = T.MENU_RESET_MODEL, func = function() ns.Pull:ResetModel() TS.Print(T.MODEL_RESET_DONE) end },
		{ text = T.MENU_HIDE, color = { 1, 0.5, 0.45 }, func = function() cfg.enabled = false HUD:Update(ns.state) end },
	}, "cursor")
end

function HUD:Toggle(on)
	local cfg = Cfg()
	if on == nil then on = not cfg.enabled end
	cfg.enabled = on and true or false
	if frame then self:Update(ns.state) end
end

function HUD:OnLogin()
	UI = TS.QR.UI
	C = UI.C
	Build()
	TS:Listen("TEMPO_UPDATE", function(state) HUD:Update(state) end, "TEMPO")
	TS:Listen("TEMPO_CONFIG", function() HUD:ApplyPosition() HUD:Update(ns.state) end, "TEMPO")
end
