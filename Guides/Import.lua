-- Tempo Suite - Guides/Import.lua
-- Importar guías pegando su texto (formato de guías por pasos: "#name", "step", ".goto", ".accept"...).
-- Vale el texto suelto o el archivo .lua entero de una guía: se toma lo que va entre [[ ]].
-- Las guías importadas se guardan en la cuenta y se cargan en cada personaje al que le sirvan.
local _, TS = ...
local G = TS.Guide

local I = {}
G.Import = I

local GROUP = "Guías importadas"
local win

-- Colores con nombre del formato original -> códigos cortos de la suite
local COLORS = { FRIENDLY = "f", ENEMY = "e", LOOT = "l", PICK = "p", WARN = "w", BUY = "b" }

local function Normalize(text)
	text = text:gsub("\r\n?", "\n")
	text = text:gsub("|c%a+_(%u+)_", function(kind) return COLORS[kind] and ("|c#" .. COLORS[kind]) end)
	return text
end

-- Bloques de guía del texto pegado: { { text = "...", group = "..." }, ... }
local function Blocks(raw)
	local out = {}
	-- en un cuadro de texto del juego, "|" se guarda como "||"
	raw = raw:gsub("||", "|")
	local pos = 1
	while true do
		local s, e, eq = raw:find("%[(=*)%[", pos)
		if not s then break end
		local close = "]" .. eq .. "]"
		local cs, ce = raw:find(close, e + 1, true)
		if not cs then break end
		local body = raw:sub(e + 1, cs - 1)
		-- grupo como primer argumento: RegisterGuide("Grupo", [[ ... ]])
		local before = raw:sub(math.max(1, s - 200), s - 1)
		local group = before:match('%(%s*"([^"]+)"%s*,%s*$')
		if body:find("#name") and body:find("step") then out[#out + 1] = { text = body, group = group } end
		pos = ce + 1
	end
	if #out == 0 and raw:find("#name") and raw:find("step") then out[1] = { text = raw } end
	return out
end

-- Quita las marcas de otros programas del nombre del grupo
local function CleanGroup(g)
	g = G.Trim((g or ""):gsub("^%u%a*XP%s+", ""))
	return g ~= "" and g or nil
end

-- Prepara el texto: con grupo propio si no lo trae
local function Prepare(b)
	local text = Normalize(b.text)
	local h = G.ParseHeader(text)
	if not h.name then return nil end
	local group = CleanGroup(h.group) or CleanGroup(b.group) or GROUP
	if h.group then
		text = ("\n" .. text):gsub("\n%s*#group[^\n]*", "\n#group " .. group, 1):sub(2)
	else
		text = "#group " .. group .. "\n" .. text
	end
	return text, group .. "\\" .. h.name
end

local function Saved()
	G.db.imported = G.db.imported or {}
	return G.db.imported
end

-- Importa el texto pegado. Devuelve: importadas, para este personaje, clave de la primera
function I:Import(raw)
	if type(raw) ~= "string" or raw == "" then return 0, 0 end
	local n, mine, first = 0, 0, nil
	for _, b in ipairs(Blocks(raw)) do
		local text, key = Prepare(b)
		if text then
			Saved()[key] = text
			n = n + 1
			local h = G:Register(text)
			if h then
				h.imported = true
				mine = mine + 1
				first = first or h.key
			end
		end
	end
	return n, mine, first
end

function I:Count()
	local c = 0
	for _ in pairs(G.db and G.db.imported or {}) do c = c + 1 end
	return c
end

-- Borra todas las importadas (se dejan de ver al volver a cargar la interfaz)
function I:Clear()
	local active = G.active
	for key in pairs(Saved()) do
		local h = G.guides[key]
		if h then
			G.guides[key] = nil
			for i, g in ipairs(G.list) do if g == h then table.remove(G.list, i) break end end
			G.count = G.count - 1
			if active == h then G:Unload() end
		end
	end
	wipe(Saved())
end

---------------------------------------------------------------------------
-- Ventana
---------------------------------------------------------------------------
local function Build()
	local UI = TS.QR.UI
	local C = UI.C
	win = UI.Window("TempoSuiteGuideImport", "Importar guía", 520, 440)
	win:SetFrameStrata("DIALOG")
	local note = UI.Font(win, 11, C.muted)
	note:SetPoint("TOPLEFT", 16, win.top - 10)
	note:SetPoint("TOPRIGHT", -16, win.top - 10)
	note:SetJustifyH("LEFT")
	note:SetText("Pega el texto de una guía por pasos (con #name y step) o el archivo .lua entero de la guía. "
		.. "Se guarda para todos tus personajes y sale en Elegir guía.")

	local box = CreateFrame("Frame", nil, win, "BackdropTemplate")
	UI.Backdrop(box, { 0, 0, 0, 0.35 }, C.border)
	box:SetPoint("TOPLEFT", 14, win.top - 46)
	box:SetPoint("BOTTOMRIGHT", -14, 54)
	local scroll = CreateFrame("ScrollFrame", "TempoSuiteGuideImportScroll", box, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", 6, -6)
	scroll:SetPoint("BOTTOMRIGHT", -26, 6)
	local edit = CreateFrame("EditBox", nil, scroll)
	edit:SetMultiLine(true)
	edit:SetMaxLetters(0)
	edit:SetAutoFocus(false)
	edit:SetFontObject(ChatFontNormal)
	edit:SetWidth(440)
	edit:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
	scroll:SetScrollChild(edit)
	box:EnableMouse(true)
	box:SetScript("OnMouseDown", function() edit:SetFocus() end)
	win.edit = edit

	local status = UI.Font(win, 11, C.text)
	status:SetPoint("BOTTOMLEFT", 16, 20)
	status:SetPoint("RIGHT", win, "RIGHT", -270, 0)
	status:SetJustifyH("LEFT")
	win.status = status

	local ok = UI.Button(win, "Importar", 110, function()
		local n, mine, first = I:Import(edit:GetText() or "")
		if n == 0 then
			status:SetText("|cffff7a45No hay ninguna guía en el texto.|r")
			return
		end
		edit:SetText("")
		TS:Send("GUIDE_CHANGED", G.active)
		local msg = string.format("Importadas: %d (%d para este personaje).", n, mine)
		status:SetText(msg)
		TS.Print(msg)
		if first then
			G.db.enabled = true
			G:Load(first)
			win:Hide()
		end
	end, true)
	ok:SetPoint("BOTTOMRIGHT", -14, 14)
	local clear = UI.Button(win, "Borrar importadas", 140, function()
		local c = I:Count()
		I:Clear()
		status:SetText(string.format("Borradas: %d.", c))
		if G.Window then G.Window:Refresh() end
	end)
	clear:SetPoint("RIGHT", ok, "LEFT", -8, 0)
	win.clear = clear
	win:SetScript("OnShow", function()
		status:SetText(string.format("Guías importadas: %d.", I:Count()))
	end)
	win:Hide()
end

function I:Open()
	if not win then Build() end
	win:Show()
	win.edit:SetFocus()
end

-- Al entrar: se registran las guías importadas (antes de que la guía en curso se cargue)
TS:Listen("SUITE_LOADED", function()
	if not G.db then return end
	for _, text in pairs(G.db.imported or {}) do
		local h = type(text) == "string" and G:Register(text)
		if h then h.imported = true end
	end
end, "GUIDE")
