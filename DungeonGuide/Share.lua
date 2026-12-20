-- DungeonGuide - Compartir marcas del mapa
--
-- Exporta a un texto las marcas personalizadas de la mazmorra seleccionada
-- (zonas de peligro, puntos de ruta, posiciones de jefes y avisos de subzona)
-- para pasárselas a otro jugador, que las importa con /dg importar.
--
-- Formato: DG1;<clave>;<registro>;<registro>...   (campos separados por comas)
--   D,uiMap,x,y,ala,antesDe,texto    zona de peligro
--   W,uiMap,x,y,ala,antesDe,texto    punto de ruta
--   B,jefe,uiMap,x,y                 posición de un jefe
--   Z,subzona,texto                  aviso de subzona

local _, TS = ...; local ns = TS.DG
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local K = ns.UIKit

local Share = {}
ns.Share = Share

local MAGIC = "DG1"

local function Esc(s)
	return (tostring(s or ""):gsub("[%%;,\r\n]", function(c) return ("%%%02X"):format(c:byte()) end))
end

local function Unesc(s)
	return (s:gsub("%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end))
end

local function Split(s, sep)
	local out = {}
	for part in (s .. sep):gmatch("(.-)" .. sep) do table.insert(out, part) end
	return out
end

function Share:Export(dungeon)
	local c = ns:GetCustom(dungeon)
	local parts = { MAGIC, Esc(dungeon.key) }
	local function point(tag, list)
		for _, m in ipairs(list) do
			table.insert(parts, table.concat({ tag, m.uiMapID or 0, ("%.4f"):format(m.x), ("%.4f"):format(m.y), m.wing or 1, Esc(m.before), Esc(m.text) }, ","))
		end
	end
	point("D", c.dangers)
	point("W", c.waypoints)
	for name, p in pairs(c.bossPos) do
		table.insert(parts, table.concat({ "B", Esc(name), p.uiMapID or 0, ("%.4f"):format(p.x), ("%.4f"):format(p.y) }, ","))
	end
	for sub, text in pairs(c.zoneDangers) do
		table.insert(parts, table.concat({ "Z", Esc(sub), Esc(text) }, ","))
	end
	return table.concat(parts, ";"), #parts - 2
end

-- Devuelve nº de marcas añadidas, o nil + mensaje de error.
function Share:Import(text)
	text = (text or ""):gsub("%s+", "")
	local parts = Split(text, ";")
	if parts[1] ~= MAGIC or not parts[2] or parts[2] == "" then
		return nil, Tr("El texto no es una exportación válida de Dungeon Guide.")
	end
	local key = Unesc(parts[2])
	local dungeon = ns:GetDungeonByKey(key)
	local c = ns:GetCustom(dungeon or { key = key })
	local added = 0

	local function exists(list, uiMapID, x, y)
		for _, m in ipairs(list) do
			if m.uiMapID == uiMapID and math.abs(m.x - x) < 0.002 and math.abs(m.y - y) < 0.002 then return true end
		end
	end

	for i = 3, #parts do
		local f = Split(parts[i], ",")
		local tag = f[1]
		if tag == "D" or tag == "W" then
			local uiMapID, x, y, wing = tonumber(f[2]), tonumber(f[3]), tonumber(f[4]), tonumber(f[5])
			if uiMapID and x and y and x >= 0 and x <= 1 and y >= 0 and y <= 1 then
				local list = tag == "D" and c.dangers or c.waypoints
				if not exists(list, uiMapID, x, y) then
					local before = Unesc(f[6] or "")
					table.insert(list, { uiMapID = uiMapID, x = x, y = y, wing = wing or 1, before = before ~= "" and before or nil, text = Unesc(f[7] or "") })
					added = added + 1
				end
			end
		elseif tag == "B" then
			local name, uiMapID, x, y = Unesc(f[2] or ""), tonumber(f[3]), tonumber(f[4]), tonumber(f[5])
			if name ~= "" and uiMapID and x and y then
				c.bossPos[name] = { uiMapID = uiMapID, x = x, y = y }
				added = added + 1
			end
		elseif tag == "Z" then
			local sub, txt = Unesc(f[2] or ""), Unesc(f[3] or "")
			if sub ~= "" and txt ~= "" then
				c.zoneDangers[sub] = txt
				added = added + 1
			end
		end
	end

	local route = ns.state.route
	if route and route.dungeon.key == key then ns.Route:Rebuild(route) end
	return added, dungeon and dungeon.name or key
end

---------------------------------------------------------------------------
-- Ventana
---------------------------------------------------------------------------
local frame

local function Create()
	local f = K.CreatePanel("AllegroDGShareFrame", "share", 460, 240, Tr("COMPARTIR MARCAS"), { "CENTER", UIParent, "CENTER", 0, 80 })
	f:SetFrameStrata("DIALOG")

	f.help = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	TS.Theme.Fit(f.help) -- que quepa (Core/Theme.lua)
	f.help:SetPoint("TOPLEFT", 10, -26)
	f.help:SetPoint("RIGHT", -10, 0)
	f.help:SetJustifyH("LEFT")

	local bg = CreateFrame("Frame", nil, f, "BackdropTemplate")
	bg:SetBackdrop(K.BACKDROP)
	bg:SetBackdropColor(0, 0, 0, 0.6)
	bg:SetPoint("TOPLEFT", 10, -58)
	bg:SetPoint("BOTTOMRIGHT", -10, 40)

	local sf = CreateFrame("ScrollFrame", nil, bg, "UIPanelScrollFrameTemplate")
	sf:SetPoint("TOPLEFT", 6, -6)
	sf:SetPoint("BOTTOMRIGHT", -28, 6)
	local eb = CreateFrame("EditBox", nil, sf)
	eb:SetMultiLine(true)
	eb:SetAutoFocus(false)
	eb:SetFontObject("ChatFontNormal")
	eb:SetWidth(400)
	eb:SetMaxLetters(0)
	eb:SetScript("OnEscapePressed", function() f:Hide() end)
	sf:SetScrollChild(eb)
	f.edit = eb

	f.action = K.Button(f, Tr("Importar"), 120, function()
		local n, info = Share:Import(f.edit:GetText())
		if n then
			ns:Print(Tr("Importadas %d marcas para |cffffd100%s|r."), n, info)
			f:Hide()
		else
			ns:Print("|cffff5050%s|r", info)
		end
	end)
	f.action:SetPoint("BOTTOMRIGHT", -10, 10)
	return f
end

function Share:ShowExport()
	local d = ns.state.dungeon
	if not d then ns:Print(Tr("Selecciona antes una mazmorra.")) return end
	local text, n = self:Export(d)
	if n == 0 then ns:Print(Tr("No tienes marcas personalizadas en %s."), d.name) return end
	frame = frame or Create()
	frame.help:SetText((Tr("%d marcas de %s. Pulsa Ctrl+C para copiar y envíaselo a quien quieras.")):format(n, d.name))
	frame.action:Hide()
	frame.edit:SetText(text)
	frame:Show()
	frame.edit:SetFocus()
	frame.edit:HighlightText()
end

function Share:ShowImport()
	frame = frame or Create()
	frame.help:SetText(Tr("Pega aquí (Ctrl+V) el texto que te han pasado y pulsa Importar. Las marcas se añaden a las tuyas."))
	frame.action:Show()
	frame.edit:SetText("")
	frame:Show()
	frame.edit:SetFocus()
end
