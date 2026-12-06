-- Tempo Suite - Core/UI/Pages/Dungeons.lua
-- Página "Guía de mazmorras" de la ventana única: la lista de mazmorras (buscar, mostrar todas, nivel,
-- distancia a la entrada) a la izquierda y el mapa de ruta a la derecha, más grande que en su ventana.
-- El mapa es el mismo contenido que el de la ventana suelta (DungeonGuide/RouteMap.lua): se pone
-- aquí o allí según esté encendida la ventana única.
local _, TS = ...
local K = TS.Kit
local C = K.C

local P = {}
TS.DungeonsPage = P

local LIST_W = 300

local function DG() return TS.DG and TS.DG.active and TS.DG or nil end

local es, en = TS.LOCALES.es, TS.LOCALES.en
for k, v in pairs({
	DGP_SEARCH = "Buscar mazmorra o zona", DGP_ALL = "Mostrar todas",
	DGP_ALL_TIP = "También las que no son de tu nivel y las que no tienen entrada conocida.",
	DGP_EMPTY = "Ninguna mazmorra coincide.", DGP_HINT = "Clic: elegir destino (flecha hasta la entrada y guía)",
}) do es[k] = v end
for k, v in pairs({
	DGP_SEARCH = "Search dungeon or zone", DGP_ALL = "Show all",
	DGP_ALL_TIP = "Also those outside your level and those without a known entrance.",
	DGP_EMPTY = "No dungeon matches.", DGP_HINT = "Click: set destination (arrow to the entrance and guide)",
}) do en[k] = v end

local function row(r)
	r.sel = r:CreateTexture(nil, "BACKGROUND", nil, 1)
	r.sel:SetAllPoints()
	r.sel:SetColorTexture(C.accent[1], C.accent[2], C.accent[3], 0.14)
	r.mark = r:CreateTexture(nil, "ARTWORK")
	r.mark:SetPoint("TOPLEFT")
	r.mark:SetPoint("BOTTOMLEFT")
	r.mark:SetWidth(2)
	r.mark:SetColorTexture(K.unpack(C.accent))
	r.text = K.Text(r, { size = "md" })
	r.text:SetPoint("TOPLEFT", 8, -4)
	r.text:SetPoint("RIGHT", -6, 0)
	r.sub = K.Text(r, { size = "sm", color = C.muted })
	r.sub:SetPoint("TOPLEFT", r.text, "BOTTOMLEFT", 0, -2)
	r.sub:SetPoint("RIGHT", -6, 0)
	r:SetScript("OnClick", function(self)
		local dg = DG()
		if dg and self.dungeon then dg.UI:PickDungeon(self.dungeon) end
	end)
end

local function update(r, it)
	r.dungeon = it.dungeon
	r.text:SetText(it.text)
	r.sub:SetText(it.sub)
	r.sel:SetShown(it.selected)
	r.mark:SetShown(it.selected)
end

function P.Build(parent)
	local L = TS.L
	local f = CreateFrame("Frame", nil, parent)
	P.frame = f
	f.search = K.Input(f, { width = LIST_W, placeholder = L.DGP_SEARCH, onChange = function() P.RefreshList(true) end })
	f.search:SetPoint("TOPLEFT", 0, 0)
	f.all = K.Toggle(f, { label = L.DGP_ALL,
		get = function() local dg = DG() return dg and dg.db.profile.showAll end,
		set = function(v)
			local dg = DG()
			if not dg then return end
			dg.db.profile.showAll = v and true or false
			dg:Fire("SETTINGS_CHANGED", "showAll")
			P.RefreshList(true)
		end })
	f.all:SetScript("OnEnter", function(self) K.Tip(self, L.DGP_ALL, L.DGP_ALL_TIP) end)
	f.all:SetScript("OnLeave", K.HideTip)
	f.all:SetPoint("TOPLEFT", 0, -34)
	f.all:SetWidth(LIST_W)
	f.box = K.Box(f, { bg = C.bg2 })
	f.box:SetPoint("TOPLEFT", 0, -64)
	f.box:SetPoint("BOTTOMLEFT", 0, 22)
	f.box:SetWidth(LIST_W)
	f.list = K.List(f.box, { rowHeight = 36, build = row, update = update })
	f.list:SetPoint("TOPLEFT", 4, -4)
	f.list:SetPoint("BOTTOMRIGHT", -4, 4)
	f.empty = K.Empty(f.box, L.DGP_EMPTY)
	f.empty:SetPoint("TOP", 0, -30)
	f.empty:SetWidth(LIST_W - 40)
	f.hint = K.Text(f, { size = "sm", color = C.muted, text = L.DGP_HINT })
	f.hint:SetPoint("BOTTOMLEFT", 0, 4)
	f.hint:SetWidth(LIST_W)
	f.map = CreateFrame("Frame", nil, f)
	f.map:SetPoint("TOPLEFT", LIST_W + 10, 0)
	f.map:SetPoint("BOTTOMRIGHT", 0, 0)
	return f
end

function P.RefreshList(top)
	local f = P.frame
	local dg = DG()
	if not (f and dg) then return end
	local items = dg.UI:BrowserItems(f.search:GetText())
	f.list:SetData(items)
	if top then f.list:ScrollToTop() end
	f.empty:SetShown(#items == 0)
	f.all:Refresh()
end

function P.Refresh(f)
	f = f or P.frame
	local dg = DG()
	if not (f and dg) then return end
	P.RefreshList()
	if dg.RouteMap.content and dg.RouteMap.content:GetParent() == f.map then
		dg.RouteMap:Refresh()
	else
		dg.RouteMap:Attach(f.map, "page")
	end
end

-- La lista de la Guía de mazmorras la llama al cambiar el destino
function P.RefreshIfShown()
	if P.frame and P.frame:IsVisible() then P.RefreshList() end
end

if TS.Shell then
	local L = TS.L
	TS.Shell:Register({ key = "DUNGEONS", group = "MAZMORRAS", order = 10, icon = "Interface\\Icons\\INV_Misc_Map_01",
		label = L.SH_DUNGEONS, tip = L.SH_DUNGEONS_TIP, desc = L.SH_DUNGEONS_DESC, keywords = "mazmorras dungeon guia ruta entrada",
		available = function() return DG() ~= nil end, build = P.Build, refresh = P.Refresh,
		redirect = { "TempoSuiteDGBrowser", "TempoSuiteDGRouteMap" },
		popout = function()
			local dg = DG()
			dg.UI:ToggleBrowserWindow(true)
			dg.RouteMap:OpenWindow()
		end })
end
