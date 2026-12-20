-- Allegro - Core/UI/DataPage.lua
-- Página "Datos para mejorar" de la ventana única y ventana para copiar el bloque de datos.
local _, TS = ...
local Tr = TS.T -- 2.0.0: textos en inglés (Locales/)
local K = TS.Kit
local C = K.C
local D = TS.Data

local es, en = TS.LOCALES.es, TS.LOCALES.en
for k, v in pairs({
	SH_DATA = "Datos para mejorar", SH_DATA_TIP = "Lo que apunta la suite para afinarla con tus partidas.",
	SH_DATA_DESC = "Se queda en tu ordenador. Cuando quieras, cópialo y pégamelo: con eso ajusto pesos, rutas y textos.",
	DATA_ON = "Apuntar datos mientras juegas",
	DATA_ON_D = "Equipo, botín, misiones, mazmorras, niveles, combates y errores. Muy ligero.",
	DATA_WHAT = "Qué se apunta", DATA_WHAT_SUB = "Nuevos desde la última vez que copiaste · total",
	DATA_SEND = "Mandármelo", DATA_SEND_SUB = "Tres pasos, sin instalar nada",
	DATA_STEPS = "1. Juega normal: una sesión, una mazmorra o unos niveles.\n2. Pulsa |cffE9B520Copiar lo nuevo|r y después Ctrl+C.\n3. Pégalo en el chat conmigo y pulsa |cffE9B520Marcar como enviado|r.",
	DATA_COPY_NEW = "Copiar lo nuevo", DATA_COPY_ALL = "Copiar todo", DATA_MARK = "Marcar como enviado",
	DATA_CLEAR = "Borrar todo", DATA_CLEAR_CONFIRM = "¿Borrar todos los datos apuntados? No se puede deshacer.",
	DATA_CLEAR_SURE = "¿Seguro? Pulsa otra vez",
	DATA_NOTE = "Nota rápida", DATA_NOTE_PH = "Qué está mal o qué quieres (se guarda con tu posición)",
	DATA_NOTE_ADD = "Añadir nota", DATA_NOTE_DONE = "Nota guardada con tu posición. Gracias.",
	DATA_RECENT = "Últimos apuntes", DATA_EMPTY = "Aún no hay nada apuntado. Juega un rato y vuelve.",
	DATA_EXPORT_TITLE = "Datos de Allegro",
	DATA_EXPORT_HELP = "Ya está seleccionado: Ctrl+C para copiarlo y pégalo en el chat. Esc para cerrar.",
	DATA_EXPORT_SIZE = "%d líneas · %.1f KB", DATA_MARKED = "Marcado como enviado: la próxima vez solo se copia lo nuevo.",
	DATA_CLEARED = "Datos borrados.", DATA_OFF = "Recogida de datos desactivada.", DATA_ONMSG = "Recogida de datos activada.",
	DATA_NOTE_USAGE = "Uso: /allegro nota <texto> (se guarda con tu zona, posición, objetivo y paso de la mazmorra)",
}) do es[k] = v end
for k, v in pairs({
	SH_DATA = "Data to improve", SH_DATA_TIP = "What the suite records to tune it with your games.",
	SH_DATA_DESC = "It stays on your computer. Whenever you want, copy it and paste it to me: I use it to tune weights, routes and texts.",
	DATA_ON = "Record data while playing", DATA_WHAT = "What is recorded", DATA_SEND = "Send it to me",
	DATA_COPY_NEW = "Copy new data", DATA_COPY_ALL = "Copy everything", DATA_MARK = "Mark as sent", DATA_CLEAR = "Clear all",
	DATA_NOTE = "Quick note", DATA_NOTE_ADD = "Add note", DATA_RECENT = "Latest records", DATA_EXPORT_TITLE = "Allegro data",
	DATA_EXPORT_HELP = "Already selected: Ctrl+C to copy it, then paste it in the chat. Esc to close.",
	DATA_ON_D = "Gear, loot, quests, dungeons, levels, fights and errors. Very light.",
	DATA_WHAT_SUB = "New since you last copied · total", DATA_SEND_SUB = "Three steps, nothing to install",
	DATA_STEPS = "1. Play as usual: a session, a dungeon or a few levels.\n2. Press |cffE9B520Copy new data|r, then Ctrl+C.\n3. Paste it in the chat with me and press |cffE9B520Mark as sent|r.",
	DATA_CLEAR_CONFIRM = "Delete all recorded data? This cannot be undone.", DATA_CLEAR_SURE = "Sure? Press again",
	DATA_NOTE_PH = "What is wrong or what you want (saved with your position)",
	DATA_NOTE_DONE = "Note saved with your position. Thanks.", DATA_EMPTY = "Nothing recorded yet. Play a while and come back.",
	DATA_EXPORT_SIZE = "%d lines · %.1f KB", DATA_MARKED = "Marked as sent: next time only new data is copied.",
	DATA_CLEARED = "Data deleted.", DATA_OFF = "Data recording off.", DATA_ONMSG = "Data recording on.",
	DATA_CAT_pj = "Character", DATA_CAT_equipo = "Gear changes", DATA_CAT_botin = "Loot", DATA_CAT_mision = "Quests",
	DATA_CAT_mazmorra = "Dungeons", DATA_CAT_nivel = "Level ups", DATA_CAT_combate = "Fights per level",
	DATA_CAT_linea = "Item lines not understood", DATA_CAT_falta = "Missing data", DATA_CAT_nota = "Your notes",
	DATA_CAT_error = "Errors", DATA_CAT_rendimiento = "Performance",
	DATA_NOTE_USAGE = "Usage: /allegro nota <text> (saved with your zone, position, target and dungeon step)",
}) do en[k] = v end

local P = {}
TS.DataPage = P

---------------------------------------------------------------------------
-- Ventana para copiar
---------------------------------------------------------------------------
local win
local function Window()
	if win then return win end
	local L = TS.L
	win = K.Window({ name = "AllegroDataExport", title = L.DATA_EXPORT_TITLE, icon = TS.MEDIA .. "logo", width = 720, height = 480 })
	win.help = K.Text(win.body, { color = C.muted, text = L.DATA_EXPORT_HELP })
	win.help:SetPoint("TOPLEFT", 0, 0)
	win.size = K.Text(win.body, { color = C.dim, justify = "RIGHT" })
	win.size:SetPoint("TOPRIGHT", 0, 0)
	local box = K.Box(win.body, { bg = C.bg2 })
	box:SetPoint("TOPLEFT", 0, -22)
	box:SetPoint("BOTTOMRIGHT", 0, 36)
	local sf = K.Scroll(box, { gutter = 14 })
	sf:SetPoint("TOPLEFT", 6, -6)
	sf:SetPoint("BOTTOMRIGHT", -6, 6)
	local e = CreateFrame("EditBox", "AllegroDataExportText", sf.content)
	e:SetMultiLine(true)
	e:SetAutoFocus(false)
	e:SetFont(K.FONT, 11, "")
	e:SetTextColor(K.unpack(C.text))
	e:SetPoint("TOPLEFT")
	e:SetPoint("RIGHT")
	e:SetScript("OnEscapePressed", function() win:Hide() end)
	e:SetScript("OnTextChanged", function(self, user)
		if user and win.text then self:SetText(win.text) self:HighlightText() end -- solo lectura
	end)
	win.edit, win.scroll = e, sf
	win.mark = K.Button(win.body, { text = L.DATA_MARK, kind = "primary", width = 190, onClick = function()
		D:Export({ mark = true, onlyNew = true })
		TS.Print(TS.L.DATA_MARKED)
		win:Hide()
		if P.frame and P.frame:IsShown() then P.Refresh(P.frame) end
	end })
	win.mark:SetPoint("BOTTOMRIGHT", 0, 0)
	win.select = K.Button(win.body, { text = Tr("Seleccionar todo"), width = 150, onClick = function()
		win.edit:SetFocus()
		win.edit:HighlightText()
	end })
	win.select:SetPoint("RIGHT", win.mark, "LEFT", -8, 0)
	return win
end

function P.ShowExport(onlyNew, cats)
	local w = Window()
	local text = D:Export({ onlyNew = onlyNew, cats = cats })
	local lines = 1
	for _ in text:gmatch("\n") do lines = lines + 1 end
	w.text = text
	w.size:SetText(TS.L.DATA_EXPORT_SIZE:format(lines, #text / 1024))
	w.edit:SetWidth(math.max(100, (w.scroll:GetWidth() or 660) - 16))
	w.edit:SetText(text)
	w.edit:SetHeight(math.max(60, lines * 13 + 10))
	w.scroll:SetContentHeight(lines * 13 + 20)
	w.scroll:ScrollToTop()
	w:Show()
	w.edit:SetFocus()
	w.edit:HighlightText()
	return text
end

---------------------------------------------------------------------------
-- Página
---------------------------------------------------------------------------
local function summary(e)
	local c = e.c
	if c == "equipo" then return (Tr("ranura %s: %s > %s %s")):format(tostring(e.ranura), tostring(e.antes), tostring(e.ahora), e.cambio or "")
	elseif c == "botin" then return ("%s %s"):format(tostring(e.objeto), e.cambio or "")
	elseif c == "mision" then return ("%s · %s XP%s"):format(tostring(e.titulo or e.id), tostring(e.xp or 0), e.minutos and (" · " .. e.minutos .. " min") or "")
	elseif c == "mazmorra" then
		local bosses = e.jefes and select(2, tostring(e.jefes):gsub(" ; ", "")) + 1 or 0
		return (Tr("%s · %s min · %d jefes · %s muertes")):format(tostring(e.nombre), tostring(e.minutos or "?"), bosses, tostring(e.muertes or 0))
	elseif c == "nivel" then return (Tr("nivel %s%s")):format(tostring(e.nivel), e.xph and (" · " .. e.xph .. " XP/h") or "")
	elseif c == "nota" then return tostring(e.texto)
	elseif c == "pj" then return (Tr("%s · nivel %s · nota %s")):format(tostring(e.spec or e.clase), tostring(e.nivel), tostring(e.nota or "-"))
	end
	return c
end

function P.Build(parent)
	local L = TS.L
	local f = CreateFrame("Frame", nil, parent)
	P.frame = f
	-- Columna izquierda: qué se apunta
	local left = K.Card(f, { title = L.DATA_WHAT, sub = L.DATA_WHAT_SUB, icon = TS.MEDIA .. "i_check" })
	left:SetPoint("TOPLEFT", 0, 0)
	left:SetPoint("BOTTOMLEFT", 0, 0)
	left:SetWidth(430)
	local master = K.Toggle(left.body, { label = L.DATA_ON, desc = L.DATA_ON_D,
		get = function() return D:Enabled() end,
		set = function(v) D:SetOn(v) P.Refresh(f) end })
	master:SetPoint("TOPLEFT", 0, 0)
	master:SetPoint("RIGHT", 0, 0)
	f.master = master
	f.cats = {}
	local y = -52
	for _, cat in ipairs(D.CATS) do
		local key = cat[1]
		local row = K.Toggle(left.body, { label = L["DATA_CAT_" .. key] or cat[2],
			get = function() local d = D:DB() return d and d.cats[key] ~= false end,
			set = function(v) local d = D:DB() if d then d.cats[key] = v and true or false end end })
		row:SetPoint("TOPLEFT", 0, y)
		row:SetPoint("RIGHT", -70, 0)
		row.count = K.Text(left.body, { color = C.muted, justify = "RIGHT" })
		row.count:SetPoint("RIGHT", left.body, "RIGHT", 0, 0)
		row.count:SetPoint("TOP", row, "TOP", 0, -4)
		row.count:SetWidth(70)
		f.cats[key] = row
		y = y - 27
	end
	-- Columna derecha: mandar, notas y últimos apuntes
	local send = K.Card(f, { title = L.DATA_SEND, sub = L.DATA_SEND_SUB, icon = TS.MEDIA .. "i_journey" })
	send:SetPoint("TOPLEFT", left, "TOPRIGHT", 12, 0)
	send:SetPoint("TOPRIGHT", 0, 0)
	send:SetHeight(246)
	local steps = K.Text(send.body, { color = C.text, wrap = true, valign = "TOP", text = L.DATA_STEPS })
	steps:SetPoint("TOPLEFT", 0, 0)
	steps:SetPoint("RIGHT", 0, 0)
	steps:SetHeight(50)
	local copyNew = K.Button(send.body, { text = L.DATA_COPY_NEW, kind = "primary", width = 150, onClick = function() P.ShowExport(true) end })
	copyNew:SetPoint("TOPLEFT", 0, -58)
	local copyAll = K.Button(send.body, { text = L.DATA_COPY_ALL, width = 130, onClick = function() P.ShowExport(false) end })
	copyAll:SetPoint("LEFT", copyNew, "RIGHT", 8, 0)
	local mark = K.Button(send.body, { text = L.DATA_MARK, width = 150, onClick = function()
		D:Export({ mark = true, onlyNew = true })
		TS.Print(TS.L.DATA_MARKED)
		P.Refresh(f)
	end })
	mark:SetPoint("TOPLEFT", copyNew, "BOTTOMLEFT", 0, -8)
	local clear = K.Button(send.body, { text = L.DATA_CLEAR, kind = "danger", width = 130, onClick = function(self)
		if self.armed then
			self.armed = nil
			self:SetLabel(TS.L.DATA_CLEAR)
			D:Clear()
			TS.Print(TS.L.DATA_CLEARED)
			P.Refresh(f)
		else
			self.armed = true
			self:SetLabel(TS.L.DATA_CLEAR_SURE)
			K.Tip(self, TS.L.DATA_CLEAR, TS.L.DATA_CLEAR_CONFIRM)
		end
	end })
	clear:SetPoint("LEFT", mark, "RIGHT", 8, 0)
	f.clear = clear
	local noteT = K.Text(send.body, { color = C.accent2, text = L.DATA_NOTE })
	noteT:SetPoint("TOPLEFT", mark, "BOTTOMLEFT", 0, -14)
	local note = K.Input(send.body, { placeholder = L.DATA_NOTE_PH, width = 300, onEnter = function(t)
		if D:Note(t) then TS.Print(TS.L.DATA_NOTE_DONE) f.note:SetText("") P.Refresh(f) end
	end })
	note:SetPoint("TOPLEFT", noteT, "BOTTOMLEFT", 0, -4)
	note:SetPoint("RIGHT", send.body, "RIGHT", -110, 0)
	f.note = note
	local add = K.Button(send.body, { text = L.DATA_NOTE_ADD, width = 100, onClick = function()
		if D:Note(f.note:GetText()) then TS.Print(TS.L.DATA_NOTE_DONE) f.note:SetText("") P.Refresh(f) end
	end })
	add:SetPoint("LEFT", note, "RIGHT", 8, 0)

	local recent = K.Card(f, { title = L.DATA_RECENT, icon = TS.MEDIA .. "i_search" })
	recent:SetPoint("TOPLEFT", send, "BOTTOMLEFT", 0, -12)
	recent:SetPoint("BOTTOMRIGHT", 0, 0)
	f.list = K.List(recent.body, { rowHeight = 22,
		build = function(row)
			row.tag = K.Pill(row, "", C.accent)
			row.tag:SetPoint("LEFT", 0, 0)
			row.text = K.Text(row, { size = "sm" })
			row.text:SetPoint("LEFT", 92, 0)
			row.text:SetPoint("RIGHT", -74, 0)
			row.when = K.Text(row, { size = "xs", color = C.dim, justify = "RIGHT" })
			row.when:SetPoint("RIGHT", -4, 0)
		end,
		update = function(row, e)
			local warn = e.aviso ~= nil
			row.tag:Set(D.CAT_TITLE[e.c] and e.c or "?", warn and C.warn or C.info)
			row.text:SetText((warn and ("|cffffc040" .. e.aviso .. "|r ") or "") .. summary(e))
			row.when:SetText(date and e.t and date(Tr("%d/%m %H:%M"), e.t) or "")
		end })
	f.list:SetAllPoints(recent.body)
	f.empty = K.Empty(recent.body, L.DATA_EMPTY)
	f.empty:SetPoint("CENTER")
	return f
end

function P.Refresh(f)
	f = f or P.frame
	if not f then return end
	f.master:Refresh()
	local new, all = D:Counts(true), D:Counts(false)
	for key, row in pairs(f.cats) do
		row:Refresh()
		row:SetDisabled(not D:Enabled())
		row.count:SetText(("%d · %d"):format(new[key] or 0, all[key] or 0))
	end
	local d = D:DB()
	local list = {}
	if d then
		for i = #d.events, math.max(1, #d.events - 40), -1 do list[#list + 1] = d.events[i] end
	end
	f.list:SetData(list)
	f.empty:SetShown(#list == 0)
end

if TS.Shell then
	TS.Shell:Register({ key = "DATA", group = "AJUSTES", order = 70, icon = TS.MEDIA .. "i_journey",
		label = es.SH_DATA, tip = es.SH_DATA_TIP, desc = es.SH_DATA_DESC, keywords = "datos exportar copiar notas mejorar enviar data export copy notes improve send",
		build = P.Build, refresh = P.Refresh,
		badge = function()
			local c = D:Counts(true)
			local n = 0
			for k, v in pairs(c) do if k ~= "rendimiento" and k ~= "combate" then n = n + v end end
			return n > 0 and tostring(n) or nil
		end })
end

-- Abrir la página (o la ventana de copiar si la ventana única está apagada)
function P.Open()
	if TS.Shell and TS.Shell:Enabled() then return TS.Shell:Open("DATA") end
	P.ShowExport(true)
end

-- Ventana para escribir una nota (atajo de teclado). Nunca se reasigna la tabla global de diálogos
-- de Blizzard: reescribirla la contamina y el juego bloquea sus diálogos protegidos (borrar un objeto,
-- aceptar una invitación...) culpando a la suite. Solo se añade una entrada propia.
local dialogs = _G.StaticPopupDialogs
if dialogs then dialogs.ALLEGRO_NOTE = {
	text = "Nota para Allegro (se guarda con tu zona, posición, objetivo y paso):",
	button1 = _G.ACCEPT or "Aceptar", button2 = _G.CANCEL or "Cancelar",
	hasEditBox = true, maxLetters = 400, timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3,
	OnAccept = function(self)
		local eb = self.editBox or self.EditBox
		local t = eb and eb:GetText()
		if D:Note(t) then TS.Print(TS.L.DATA_NOTE_DONE) end
	end,
	EnterClicksFirstButton = true,
} end
function P.AskNote()
	local d = dialogs and dialogs.ALLEGRO_NOTE -- 2.0.0: en el idioma de Allegro
	if d then d.text, d.button1, d.button2 = Tr("Nota para Allegro (se guarda con tu zona, posición, objetivo y paso):"), Tr("Aceptar"), Tr("Cancelar") end
	if _G.StaticPopup_Show then _G.StaticPopup_Show("ALLEGRO_NOTE") end
end
local function Bindings()
	_G.BINDING_NAME_ALLEGRO_NOTE = Tr("Añadir una nota para mejorar la suite")
	_G.BINDING_NAME_ALLEGRO_DATA = Tr("Abrir los datos para mejorar")
end
Bindings()
TS:Listen("SUITE_LOADED", Bindings, "CORE")
