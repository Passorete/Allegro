-- GearAdvisor - UI/Minimap.lua
-- Botón del minimapa, compartimento de addons (Retail) y panel en Opciones > AddOns.
local _, TS = ...; local ns = TS.GA

local ICON = "Interface\\Icons\\INV_Misc_Book_09"

local function updatePosition(btn)
	local angle = math.rad((ns.db and ns.db.minimapAngle) or 220)
	local radius = 80
	btn:ClearAllPoints()
	btn:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * radius, math.sin(angle) * radius)
end

function ns:CreateMinimapButton()
	if ns.minimapButton or not Minimap then return end
	local L = ns.L
	local btn = CreateFrame("Button", "GearAdvisorMinimapButton", Minimap)
	btn:SetSize(31, 31)
	btn:SetFrameStrata("MEDIUM")
	btn:SetFrameLevel(8)
	btn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	btn:RegisterForDrag("LeftButton")
	btn:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
	local overlay = btn:CreateTexture(nil, "OVERLAY")
	overlay:SetSize(53, 53)
	overlay:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
	overlay:SetPoint("TOPLEFT")
	local bg = btn:CreateTexture(nil, "BACKGROUND")
	bg:SetSize(20, 20)
	bg:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
	bg:SetPoint("TOPLEFT", 7, -5)
	local icon = btn:CreateTexture(nil, "ARTWORK")
	icon:SetSize(20, 20)
	icon:SetTexture(ICON)
	icon:SetPoint("TOPLEFT", 7, -5)
	btn:SetScript("OnClick", function(_, button)
		if button == "RightButton" then ns.UI:Toggle("OPTIONS") else ns.UI:Toggle() end
	end)
	btn:SetScript("OnDragStart", function(self)
		self:SetScript("OnUpdate", function(s)
			local mx, my = Minimap:GetCenter()
			local cx, cy = GetCursorPosition()
			local scale = Minimap:GetEffectiveScale()
			cx, cy = cx / scale, cy / scale
			ns.db.minimapAngle = math.deg(math.atan2(cy - my, cx - mx))
			updatePosition(s)
		end)
	end)
	btn:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
	btn:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_LEFT")
		GameTooltip:AddLine("GearAdvisor")
		GameTooltip:AddLine(L.MINIMAP_LEFT, 1, 1, 1)
		GameTooltip:AddLine(L.MINIMAP_RIGHT, 1, 1, 1)
		local ok, grade = pcall(ns.ComputeGrade, ns)
		if ok and grade then
			GameTooltip:AddLine(" ")
			GameTooltip:AddDoubleLine(L.GRADE, "|c" .. grade.letterColor .. grade.letter .. "|r  " .. string.gsub(ns.Fmt(grade.nota, 1), "%.", ",") .. "/10")
		end
		GameTooltip:Show()
	end)
	btn:SetScript("OnLeave", function() GameTooltip:Hide() end)
	ns.minimapButton = btn
	updatePosition(btn)
	ns:UpdateMinimapButton()
end

function ns:UpdateMinimapButton()
	if not ns.minimapButton then return end
	if ns.db.minimap then ns.minimapButton:Show() else ns.minimapButton:Hide() end
end

-- Compartimento de addons de Retail (## AddonCompartmentFunc en el TOC)
function ns.OnAddonCompartmentClick(_, button)
	if button == "RightButton" then ns.UI:Toggle("OPTIONS") else ns.UI:Toggle() end
end
TS.DefineGlobal("GearAdvisor_OnAddonCompartmentClick", ns.OnAddonCompartmentClick)

-- Panel en Opciones > AddOns (nuevo sistema Settings o InterfaceOptions clásico)
function ns:RegisterOptionsPanel()
	if ns.optionsPanelRegistered then return end
	local L = ns.L
	local panel = CreateFrame("Frame")
	panel.name = "GearAdvisor"
	local title = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
	TS.Theme.Fit(title) -- que quepa (Core/Theme.lua)
	title:SetPoint("TOPLEFT", 16, -16)
	title:SetText("GearAdvisor " .. ns.VERSION)
	local desc = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
	TS.Theme.Fit(desc) -- que quepa (Core/Theme.lua)
	desc:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -10)
	desc:SetWidth(560)
	desc:SetJustifyH("LEFT")
	desc:SetText(L.PANEL_DESC)
	local open = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
	open:SetSize(220, 26)
	open:SetPoint("TOPLEFT", desc, "BOTTOMLEFT", 0, -16)
	open:SetText(L.PANEL_OPEN)
	open:SetScript("OnClick", function()
		if SettingsPanel and SettingsPanel.IsShown and SettingsPanel:IsShown() and HideUIPanel then HideUIPanel(SettingsPanel) end
		if InterfaceOptionsFrame and InterfaceOptionsFrame.IsShown and InterfaceOptionsFrame:IsShown() and HideUIPanel then HideUIPanel(InterfaceOptionsFrame) end
		ns.UI:Toggle("SUMMARY")
	end)
	if Settings and Settings.RegisterCanvasLayoutCategory and Settings.RegisterAddOnCategory then
		local ok = pcall(function()
			local category = Settings.RegisterCanvasLayoutCategory(panel, "GearAdvisor")
			Settings.RegisterAddOnCategory(category)
		end)
		ns.optionsPanelRegistered = ok
	end
	if not ns.optionsPanelRegistered and InterfaceOptions_AddCategory then
		pcall(InterfaceOptions_AddCategory, panel)
		ns.optionsPanelRegistered = true
	end
end
