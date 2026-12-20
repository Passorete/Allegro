-- Allegro · enlaces a Wowhead
-- Los addons no pueden conectarse a internet: se arma la dirección de Wowhead de lo que señalas
-- (objeto, misión, PNJ, hechizo, logro u objeto del mundo) en la sección de tu versión del juego
-- y en tu idioma, y se muestra en una ventanita para copiarla con Ctrl+C.
local _, TS = ...
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local API = TS.API
local IsSecret = API.IsSecret

local WH = {}
TS.Wowhead = WH

-- Sección de Wowhead para cada versión del juego
WH.BRANCH = {
	RETAIL = "", FOREVER = "forever", VANILLA = "classic", TBC = "tbc",
	WRATH = "wotlk", CATA = "cata", MISTS = "mop-classic",
}
-- Idioma del cliente -> idioma de Wowhead (inglés va sin prefijo)
WH.LANG = {
	esES = "es", esMX = "es", deDE = "de", frFR = "fr", itIT = "it",
	ptBR = "pt", ptPT = "pt", ruRU = "ru", koKR = "ko", zhCN = "cn", zhTW = "tw",
}
WH.KINDS = { item = true, quest = true, npc = true, spell = true, achievement = true, object = true }

local function T() return TS.L end

local function Str(v)
	if v == nil or IsSecret(v) then return nil end
	return type(v) == "string" and v or nil
end

function WH.Base(flavor, locale)
	local url = "https://www.wowhead.com"
	local branch = WH.BRANCH[flavor or TS.FLAVOR]
	if branch and branch ~= "" then url = url .. "/" .. branch end
	local lang = WH.LANG[locale or API.Call(GetLocale) or "enUS"]
	if lang then url = url .. "/" .. lang end
	return url
end

function WH.URL(kind, id, flavor, locale)
	id = tonumber(id)
	if not (kind and WH.KINDS[kind] and id and id > 0 and id == math.floor(id)) then return nil end
	return WH.Base(flavor, locale) .. "/" .. kind .. "=" .. id
end

local function Encode(text)
	return (tostring(text):gsub("[^%w%-_%.~ ]", function(c) return string.format("%%%02X", c:byte()) end):gsub(" ", "+"))
end

function WH.SearchURL(text, flavor, locale)
	text = Str(text)
	if not text then return nil end
	text = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("^%s+", ""):gsub("%s+$", "")
	if text == "" then return nil end
	return WH.Base(flavor, locale) .. "/search?q=" .. Encode(text)
end

-- |Hitem:123:...|h, |Hquest:123|h, |Hspell:123|h, |Hachievement:123|h, |Henchant:123|h
function WH.FromLink(link)
	link = Str(link)
	if not link then return nil end
	local kind, id = link:match("|H(%a+):(%d+)")
	if not kind then kind, id = link:match("^(%a+):(%d+)") end
	if kind == "enchant" or kind == "talent" then kind = "spell" end
	if kind and WH.KINDS[kind] then
		local name = link:match("|h%[(.-)%]|h")
		return kind, tonumber(id), name
	end
	return nil
end

-- Creature-0-1-2-3-<id>-<spawn>; GameObject-...-<id>-...
function WH.FromGUID(guid)
	guid = Str(guid)
	if not guid then return nil end
	local t, _, _, _, _, id = strsplit("-", guid)
	id = tonumber(id)
	if not id then return nil end
	if t == "Creature" or t == "Vehicle" then return "npc", id end
	if t == "GameObject" then return "object", id end
	return nil
end

---------------------------------------------------------------------------
-- Lo que señalas: ventanas de la suite, tooltips del juego y enlaces del chat
---------------------------------------------------------------------------
local hover          -- { kind, id, name } que ponen las ventanas de la suite al pasar el ratón
local lastTip        -- { tooltip, kind, id, name } del último tooltip del juego

-- Las ventanas de la suite lo llaman en OnEnter (y con nil en OnLeave).
function WH:Hover(kind, id, name)
	if kind and id then hover = { kind = kind, id = tonumber(id), name = name } else hover = nil end
end

local hinted = setmetatable({}, { __mode = "k" }) -- tooltip -> ya lleva la pista

-- Recuerda qué tecla pulsar (solo si has asignado el atajo)
local function Hint(tooltip, show)
	if not (tooltip and tooltip == _G.GameTooltip) or hinted[tooltip] then return end
	local suite = TS.db and TS.db.suite
	if suite and suite.wowheadHint == false then return end
	local key = API.Call(GetBindingKey, "ALLEGRO_WOWHEAD")
	if not Str(key) then return end
	hinted[tooltip] = true
	local text = string.format(T().WH_KEY, (API.Call(GetBindingText, key) or key))
	API.Call(tooltip.AddLine, tooltip, text, 0.45, 0.8, 1)
	if show then API.Call(tooltip.Show, tooltip) end
end
WH.Hint = Hint

local function Remember(tooltip, kind, id, name, show)
	if not (kind and id) then return end
	lastTip = { tooltip = tooltip, kind = kind, id = tonumber(id), name = name }
	Hint(tooltip, show)
end

local function Shown(tt)
	return tt and tt.IsShown and API.Call(tt.IsShown, tt)
end

local function FromTooltip(tt)
	if not Shown(tt) then return nil end
	if lastTip and lastTip.tooltip == tt then return lastTip.kind, lastTip.id, lastTip.name end
	if tt.GetItem then
		local name, link = API.Call(tt.GetItem, tt)
		local kind, id = WH.FromLink(link)
		if kind then return kind, id, Str(name) end
	end
	if tt.GetSpell then
		local name, a, b = API.Call(tt.GetSpell, tt)
		local id = tonumber(b) or tonumber(a)
		if id then return "spell", id, Str(name) end
	end
	if tt.GetUnit then
		local name, unit = API.Call(tt.GetUnit, tt)
		if Str(unit) then
			local kind, id = WH.FromGUID(API.Call(UnitGUID, unit))
			if kind then return kind, id, Str(name) end
		end
	end
	return nil
end

-- Devuelve kind, id, name de lo que tienes bajo el ratón (o nil).
function WH:Hovered()
	if hover then return hover.kind, hover.id, hover.name end
	local kind, id, name = FromTooltip(_G.GameTooltip)
	if kind then return kind, id, name end
	return FromTooltip(_G.ItemRefTooltip)
end

local TYPE_KIND = { Item = "item", Toy = "item", Spell = "spell", UnitAura = "spell", Achievement = "achievement", Quest = "quest" }

local function Hook()
	local TDP, TDT = _G.TooltipDataProcessor, _G.Enum and _G.Enum.TooltipDataType
	if TDP and TDP.AddTooltipPostCall and TDT then
		for name, kind in pairs(TYPE_KIND) do
			if TDT[name] then
				TDP.AddTooltipPostCall(TDT[name], function(tt, data)
					local id = data and not IsSecret(data.id) and tonumber(data.id)
					if kind == "item" and tt and tt.GetItem then
						local _, link = API.Call(tt.GetItem, tt)
						local k, i = WH.FromLink(link)
						if k then id = i end
					end
					if id then Remember(tt, kind, id) end
				end)
			end
		end
		if TDT.Unit then
			TDP.AddTooltipPostCall(TDT.Unit, function(tt, data)
				local guid = data and data.guid
				if not Str(guid) and tt and tt.GetUnit then
					local _, unit = API.Call(tt.GetUnit, tt)
					if Str(unit) then guid = API.Call(UnitGUID, unit) end
				end
				local kind, id = WH.FromGUID(guid)
				if kind then Remember(tt, kind, id) end
			end)
		end
	end
	-- Enlaces de misión y logro (sobre todo en las versiones clásicas, sin TooltipDataProcessor)
	for _, tt in ipairs({ _G.GameTooltip, _G.ItemRefTooltip }) do
		if tt and type(tt.SetHyperlink) == "function" then
			hooksecurefunc(tt, "SetHyperlink", function(self, link)
				local kind, id, name = WH.FromLink(link)
				if kind then Remember(self, kind, id, name, true) end
			end)
		end
		if tt and tt.HookScript then
			-- al cambiar de contenido, el recuerdo deja de valer
			local function Forget(self)
				hinted[self] = nil
				if lastTip and lastTip.tooltip == self then lastTip = nil end
			end
			pcall(tt.HookScript, tt, "OnHide", Forget)
			pcall(tt.HookScript, tt, "OnTooltipCleared", Forget)
			if tt.SetOwner then hooksecurefunc(tt, "SetOwner", Forget) end
			-- versiones sin TooltipDataProcessor: la pista va con los scripts de siempre
			if not (TDP and TDP.AddTooltipPostCall) then
				for _, script in ipairs({ "OnTooltipSetItem", "OnTooltipSetUnit", "OnTooltipSetSpell" }) do
					if not tt.HasScript or tt:HasScript(script) then
						pcall(tt.HookScript, tt, script, function(self) Hint(self) end)
					end
				end
			end
		end
	end
end

---------------------------------------------------------------------------
-- Ventanita para copiar
---------------------------------------------------------------------------
local function Box(dialog)
	return (dialog.GetEditBox and dialog:GetEditBox()) or dialog.editBox or dialog.EditBox
end

StaticPopupDialogs["ALLEGRO_WOWHEAD"] = {
	text = "%s",
	button1 = CLOSE or OKAY or "Cerrar",
	hasEditBox = true,
	editBoxWidth = 360,
	maxLetters = 0,
	timeout = 0,
	whileDead = true,
	hideOnEscape = true,
	preferredIndex = 3,
	OnShow = function(self, data)
		local eb = Box(self)
		if eb and data and data.url then
			eb:SetText(data.url)
			eb:SetFocus()
			eb:HighlightText()
		end
	end,
	EditBoxOnTextChanged = function(self, data)
		-- no se puede editar: siempre vuelve a la dirección
		if data and data.url and self:GetText() ~= data.url then
			self:SetText(data.url)
			self:HighlightText()
		end
	end,
	EditBoxOnEnterPressed = function(self) self:GetParent():Hide() end,
	EditBoxOnEscapePressed = function(self) self:GetParent():Hide() end,
}

WH.KIND_NAME = { item = "WH_ITEM", quest = "WH_QUEST", npc = "WH_NPC", spell = "WH_SPELL", achievement = "WH_ACHIEVEMENT", object = "WH_OBJECT" }

function WH:ShowURL(url, label)
	if not url then return false end
	self.lastURL = url
	local L = T()
	local title = (label and label ~= "") and (L.WH_TITLE .. "\n|cffffd200" .. label .. "|r") or L.WH_TITLE
	local dialog = StaticPopup_Show("ALLEGRO_WOWHEAD", title .. "\n|cff8899aa" .. L.WH_COPY .. "|r", nil, { url = url })
	if dialog then
		dialog.data = dialog.data or { url = url }
		local eb = Box(dialog)
		if eb and eb.SetText then eb:SetText(url) if eb.HighlightText then eb:HighlightText() end end
	else
		TS.Print(L.WH_TITLE .. ": " .. url)
	end
	return true
end

-- Abre la ventanita para kind/id; devuelve false si no hay nada que enlazar.
function WH:Open(kind, id, name)
	local url = WH.URL(kind, id)
	if not url then return false end
	local L = T()
	local what = L[WH.KIND_NAME[kind]] or kind
	local label = name and (what .. ": " .. name) or (what .. Tr(" n.º ") .. id)
	return self:ShowURL(url, label)
end

function WH:OpenLink(link)
	local kind, id, name = WH.FromLink(link)
	if kind then return self:Open(kind, id, name) end
	return false
end

-- Atajo de teclado: lo que hay bajo el ratón
function WH:OpenHovered()
	local kind, id, name = self:Hovered()
	if kind and self:Open(kind, id, name) then return true end
	TS.Print(T().WH_NOTHING)
	return false
end

-- /allegro wowhead [enlace | item 123 | misión 123 | npc 123 | texto]
local ALIAS = {
	item = "item", objeto = "item", i = "item",
	quest = "quest", mision = "quest", ["misión"] = "quest", q = "quest",
	npc = "npc", pnj = "npc", criatura = "npc",
	spell = "spell", hechizo = "spell",
	achievement = "achievement", logro = "achievement",
	object = "object", objetomundo = "object",
}

function WH:Slash(rest)
	rest = (rest or ""):gsub("^%s+", ""):gsub("%s+$", "")
	if rest == "" then return self:OpenHovered() end
	if self:OpenLink(rest) then return true end
	local word, num = rest:match("^(%S+)%s+(%d+)$")
	local kind = word and ALIAS[word:lower()]
	if kind then return self:Open(kind, num) end
	if rest:match("^%d+$") then return self:Open("item", rest) end
	return self:ShowURL(WH.SearchURL(rest), rest)
end

-- Clic con Ctrl en las ventanas de la suite
function WH:CtrlClick(kind, id, name)
	if IsControlKeyDown and IsControlKeyDown() then
		return self:Open(kind, id, name)
	end
	return false
end

function WH:CtrlClickLink(link)
	if IsControlKeyDown and IsControlKeyDown() then return self:OpenLink(link) end
	return false
end

local function Bindings() _G.BINDING_NAME_ALLEGRO_WOWHEAD = TS.T("Wowhead: enlace de lo que tienes bajo el ratón") end
Bindings()
TS:Listen("SUITE_LOADED", Bindings, "CORE")

local hooked
TS:Listen("SUITE_LOGIN", function()
	if hooked then return end
	hooked = true
	local ok, err = pcall(Hook)
	if not ok then TS.Print("Wowhead: " .. tostring(err)) end
end)
