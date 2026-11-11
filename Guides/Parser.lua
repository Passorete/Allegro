-- Tempo Suite - Guides/Parser.lua
-- Convierte el texto de una guía en pasos y elementos:
--   step << Warrior                      -> paso (con filtro de clase/raza/facción)
--       #completewith next               -> etiqueta del paso
--       .goto Durotar,42.06,68.32        -> elemento (orden, argumentos)
--       .accept 788 >>Acepta Dientes     -> elemento con texto
--       +Texto con casilla               -> elemento de texto que se marca a mano
--       >>Texto del paso                 -> nota del paso
-- Cada línea puede acabar en "<< filtro" (solo cuenta si el filtro se cumple).
local _, TS = ...
local G = TS.Guide
local Trim, StripComment, SplitFilter = G.Trim, G.StripComment, G.SplitFilter

local P = {}
G.Parser = P

local function SplitArgs(s)
	local out = {}
	if not s or s == "" then return out end
	for part in (s .. ","):gmatch("(.-),") do out[#out + 1] = Trim(part) end
	return out
end
P.SplitArgs = SplitArgs

-- ".orden args >>texto << filtro" -> { cmd, args, raw, text, filter }
local function ParseCommand(line)
	local body, filter = SplitFilter(line)
	local head, text = body:match("^(.-)%s*>>%s*(.*)$")
	if not head then head = body end
	local cmd, rest = head:match("^%.(%S+)%s*(.*)$")
	if not cmd then return nil end
	cmd = cmd:lower()
	return { cmd = cmd, raw = Trim(rest or ""), args = SplitArgs(rest), text = text, filter = filter }
end
P.ParseCommand = ParseCommand

-- Etiqueta de un paso: "#completewith next" -> ("completewith", "next")
local function ParseTag(line)
	local body, filter = SplitFilter(line)
	local key, value = body:match("^#(%S+)%s*(.-)%s*$")
	if not key then return nil end
	return key:lower(), (value ~= "" and value or true), filter
end

-- Analiza la guía completa (se hace una vez, al elegirla)
function P.Parse(h)
	if h.steps then return h end
	local steps = {}
	local step
	local inHeader = true
	for raw in G.Text(h):gmatch("[^\r\n]+") do
		local line = Trim(StripComment(raw))
		if line ~= "" then
			local stepFilter = line:match("^step%s*<<%s*(.-)%s*$")
			if line == "step" or stepFilter then
				inHeader = false
				step = { index = #steps + 1, filter = stepFilter, tags = {}, elements = {}, notes = {} }
				steps[#steps + 1] = step
			elseif not inHeader and step then
				local c = line:sub(1, 1)
				if c == "#" then
					local key, value, filter = ParseTag(line)
					if key and G.Applies(filter) then step.tags[key] = value end
				elseif c == "." then
					local el = ParseCommand(line)
					if el then
						el.step = step
						step.elements[#step.elements + 1] = el
					end
				elseif c == "+" then
					local text, filter = SplitFilter(line:sub(2))
					step.elements[#step.elements + 1] = { cmd = "text", text = Trim(text), filter = filter, args = {}, step = step }
				elseif line:sub(1, 2) == ">>" then
					local text, filter = SplitFilter(line:sub(3))
					step.notes[#step.notes + 1] = { text = Trim(text), filter = filter }
				elseif line:sub(1, 2) == "<<" then
					-- filtro suelto: se aplica al paso entero
					local f = Trim(line:sub(3))
					step.filter = step.filter and (step.filter .. " " .. f) or f
				else
					step.notes[#step.notes + 1] = { text = line }
				end
			end
		end
	end
	-- etiquetas -> índice de paso
	local labels = {}
	for i, s in ipairs(steps) do
		if type(s.tags.label) == "string" then labels[s.tags.label] = labels[s.tags.label] or i end
	end
	h.steps, h.labels = steps, labels
	return h
end

-- Libera los pasos de una guía que ya no se usa
function P.Release(h)
	if h then h.steps, h.labels, h.list, h.listOrd = nil, nil, nil, nil end
end
