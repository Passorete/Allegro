-- DungeonGuide - Ventana de botín y lista de deseos
--
-- Lista todo lo que suelta cada jefe del ala actual (datos del Diario).
--   Clic en un objeto        -> lo añade/quita de tu lista de deseos (★)
--   Mayús+clic en un objeto  -> lo enlaza en el chat
--   Clic en un jefe          -> lo marca como paso actual
-- Los jefes con objetos de tu lista se marcan con ★ en la guía y se avisa
-- por chat cuando son el siguiente paso.

local _, TS = ...; local ns = TS.DG
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local K = ns.UIKit

local Loot = {}
ns.Loot = Loot

local frame
local STAR = "|cffffd100★|r "

local function InsertLink(link)
	if not link then return end
	if ChatFrameUtil and ChatFrameUtil.InsertLink then
		ChatFrameUtil.InsertLink(link)
	elseif ChatEdit_InsertLink then
		ChatEdit_InsertLink(link)
	end
end

function Loot:ToggleWish(item, step)
	if not item or not item.itemID then return end
	local wl = ns.db.wishlist
	if wl[item.itemID] then
		wl[item.itemID] = nil
	else
		local route = ns.state.route
		wl[item.itemID] = {
			name = item.name, link = item.link, icon = item.icon,
			eid = step and step.journalEncounterID, boss = step and step.bossName,
			dungeon = route and route.dungeon.name, dkey = route and route.dungeon.key,
		}
	end
	local route = ns.state.route
	if route then
		ns.Route:RefreshWishes(route)
		ns:Fire("STEP_CHANGED", route, ns.Route:GetCurrent(route))
	end
	self:Refresh()
end

function Loot:PrintWishlist()
	local n = 0
	for _, w in pairs(ns.db.wishlist) do
		n = n + 1
		ns:Print("%s%s |cff999999- %s (%s)|r", STAR, w.link or w.name or "?", w.boss or "?", w.dungeon or "?")
	end
	if n == 0 then ns:Print(Tr("Tu lista de deseos está vacía. Abre /dg loot y haz clic en los objetos que quieras.")) end
end

local function SetupRow(row)
	row.icon = row:CreateTexture(nil, "ARTWORK")
	row.icon:SetSize(16, 16)
	row.icon:SetPoint("LEFT", 14, 0)
	row.slot = row:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	TS.Theme.Fit(row.slot) -- que quepa (Core/Theme.lua)
	row.slot:SetPoint("RIGHT", -4, 0)
	row.slot:SetJustifyH("RIGHT")
	row.text:ClearAllPoints()
	row.text:SetPoint("LEFT", 4, 0)
	row.text:SetPoint("RIGHT", row.slot, "LEFT", -4, 0)

	row:SetScript("OnEnter", function(self)
		if self.item then
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			local ok = self.item.link and pcall(GameTooltip.SetHyperlink, GameTooltip, self.item.link)
			if not ok then GameTooltip:AddLine(self.item.name or "?") end
			GameTooltip:AddLine(" ")
			GameTooltip:AddLine(Tr("Clic: lista de deseos · Mayús+clic: enlazar en el chat"), 0.4, 0.8, 1, true)
			GameTooltip:Show()
		elseif self.step then
			ns.UI:ShowStepTooltip(self, self.step)
		end
	end)
	row:SetScript("OnLeave", function() GameTooltip:Hide() end)
	row:SetScript("OnClick", function(self)
		if self.item then
			if IsShiftKeyDown() then
				InsertLink(self.item.link)
			else
				Loot:ToggleWish(self.item, self.step)
			end
		elseif self.step and self.index and ns.state.route then
			ns.Route:SetStep(ns.state.route, self.index)
		end
	end)
end

local function Create()
	local f = K.CreatePanel("AllegroDGLootFrame", "loot", 380, 480, Tr("BOTÍN"), { "CENTER", UIParent, "CENTER", 220, 40 })

	f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	TS.Theme.Fit(f.title) -- que quepa (Core/Theme.lua)
	f.title:SetPoint("TOPLEFT", 10, -24)
	f.title:SetPoint("RIGHT", -30, 0)
	f.title:SetJustifyH("LEFT")
	f.title:SetWordWrap(false)

	local mine = K.Check(f, Tr("Solo objetos para mi clase"), "lootMine")
	mine:SetPoint("TOPLEFT", 8, -44)
	mine:HookScript("OnClick", function() Loot:Refresh() end)

	local journal = K.Button(f, Tr("Diario"), 70, function()
		local route = ns.state.route
		local step = route and ns.Route:GetCurrent(route)
		local jid = (step and step.journalID) or (route and route.wing and route.wing.journalID)
		if jid then ns.Journal:OpenJournal(jid, step and step.journalEncounterID) end
	end)
	journal:SetPoint("TOPRIGHT", -12, -44)

	f.list = K.CreateScrollList(f, 340, 390, 20, SetupRow)
	f.list:SetPoint("TOPLEFT", 10, -72)

	f.status = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	TS.Theme.Fit(f.status) -- que quepa (Core/Theme.lua)
	f.status:SetPoint("BOTTOMLEFT", 10, 8)

	-- Los datos de objetos llegan de forma asíncrona: refrescar con retardo.
	f:SetScript("OnUpdate", TS.GuardScript("DG", "botín", function(self, dt)
		if not self.dirty then return end
		self.dirty = self.dirty - dt
		if self.dirty <= 0 then
			self.dirty = nil
			Loot:Refresh()
		end
	end))
	f:SetScript("OnShow", function() Loot:Refresh() end)
	return f
end

function Loot:Refresh()
	local f = frame
	if not f or not f:IsShown() then return end
	local route = ns.state.route
	if not route then
		f.title:SetText(Tr("Ninguna mazmorra seleccionada"))
		f.list:SetCount(0)
		f.status:SetText("")
		return
	end
	local name = route.dungeon.name
	if #route.wings > 1 and route.wing.name then name = route.wing.name end
	f.title:SetText(name)

	local mine = ns.db.profile.lootMine
	local n, anyPending, total = 0, false, 0
	for i, step in ipairs(route.steps) do
		if step.kind == "boss" then
			n = n + 1
			local row = f.list:GetRow(n)
			row.item, row.step, row.index = nil, step, i
			row.icon:Hide()
			row.slot:SetText("")
			row.sel:SetShown(i == route.current)
			row.text:SetText(("|cffffd100%d. %s|r%s"):format(step.bossIndex, step.title, step.completed and Tr(" |cff40ff40(derrotado)|r") or ""))
			row:Show()

			local items, pending
			if step.journalID and step.journalEncounterID then
				items, pending = ns.Journal:GetLoot(step.journalID, step.journalEncounterID, mine)
			end
			anyPending = anyPending or pending
			if items and #items > 0 then
				for _, it in ipairs(items) do
					n = n + 1
					total = total + 1
					local r = f.list:GetRow(n)
					r.item, r.step, r.index = it, step, nil
					r.icon:SetTexture(it.icon or 134400)
					r.icon:Show()
					r.sel:Hide()
					local wished = it.itemID and ns.db.wishlist[it.itemID]
					r.text:SetText("        " .. (wished and STAR or "") .. (it.link or it.name or "?"))
					r.slot:SetText(it.slot or "")
					r:Show()
				end
			elseif not pending and step.staticLoot then
				for _, itemName in ipairs(step.staticLoot) do
					n = n + 1
					local r = f.list:GetRow(n)
					r.item, r.step, r.index = nil, nil, nil
					r.icon:Hide()
					r.sel:Hide()
					r.text:SetText("        |cff4d99ff" .. itemName .. "|r")
					r.slot:SetText(Tr("|cff777777referencia|r"))
					r:Show()
				end
			end
		end
	end
	f.list:SetCount(n)
	if anyPending then
		f.status:SetText(Tr("Cargando datos de objetos…"))
		f.retries = (f.retries or 0) + 1
		if f.retries <= 5 then f.dirty = 1 end
	else
		f.retries = nil
		f.status:SetText(total > 0 and (total .. Tr(" objetos · clic para añadir a tu lista de deseos")) or "")
	end
end

function Loot:Toggle()
	-- con la ventana única encendida: la pestaña Botín de la página Mazmorras
	local page = TS.DungeonsPage
	if page and TS.Shell and TS.Shell:Enabled() and TS.Shell:IsNative("DUNGEONS") and ns.state.route then
		page.ShowTab("loot")
		if TS.Shell:Route("DUNGEONS") then return end
	end
	frame = frame or Create()
	frame.retries = nil
	frame:SetShown(not frame:IsShown())
end

ns:On("LOOT_UPDATED", function()
	if frame and frame:IsShown() then frame.dirty = 0.3 end
	local page = TS.DungeonsPage
	if page and page.RefreshLoot then page.RefreshLoot() end
end)
for _, msg in ipairs({ "ROUTE_CHANGED", "STEP_CHANGED" }) do
	ns:On(msg, function() if frame and frame:IsShown() then frame.retries = nil; Loot:Refresh() end end)
end
