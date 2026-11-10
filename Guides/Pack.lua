-- Tempo Suite - Guides/Pack.lua
-- Descompresor de las guías (formato "TSZ1", ver tools/guidepack.py).
-- Las guías se guardan comprimidas para que el juego lea ~3 veces menos al entrar y para que
-- en memoria solo quede el texto comprimido. Se descomprime una guía al elegirla.
--   texto normal          -> tal cual
--   "^" L B1 B2           -> copia L+5 bytes (5..91) desde B bytes antes del final de la ventana
--   "$" L1 L2 B1 B2       -> igual, con longitud de dos cifras
-- Las cifras van en base 87 con los caracteres imprimibles menos "^", "$", "]" y las letras r/x.
local _, TS = ...
local G = TS.Guide

local byte, sub, find, concat = string.byte, string.sub, string.find, table.concat

local ALPHA = {}
do
	local n = 0
	for c = 33, 126 do
		if c ~= 94 and c ~= 36 and c ~= 93 and c ~= 114 and c ~= 82 and c ~= 120 and c ~= 88 then
			ALPHA[c] = n
			n = n + 1
		end
	end
end
local BASE, MIN, WINDOW, BLOCK = 87, 5, 87 * 87, 512

function G.Unpack(s)
	if type(s) ~= "string" then return "" end
	local out, n = {}, 0          -- todas las piezas (se juntan al final)
	local blk, bn, blen = {}, 0, 0 -- piezas del bloque abierto
	local win = ""                -- últimos 7569 bytes de los bloques cerrados
	local pos, len = 1, #s
	local A = ALPHA
	while pos <= len do
		local e = find(s, "[%^%$]", pos)
		local stop = (e or len + 1) - 1
		if stop >= pos then
			local piece = sub(s, pos, stop)
			n = n + 1; out[n] = piece
			bn = bn + 1; blk[bn] = piece
			blen = blen + (stop - pos + 1)
			if blen >= BLOCK then
				win = win .. concat(blk, "", 1, bn)
				if #win > WINDOW then win = sub(win, -WINDOW) end
				bn, blen = 0, 0
			end
		end
		if not e then break end
		local l, b1, b2
		if byte(s, e) == 94 then
			local c1
			c1, b1, b2 = byte(s, e + 1, e + 3)
			l = A[c1] + MIN
			pos = e + 4
		else
			local c1, c2
			c1, c2, b1, b2 = byte(s, e + 1, e + 4)
			l = A[c1] * BASE + A[c2] + MIN
			pos = e + 5
		end
		local first = #win - (A[b1] * BASE + A[b2])
		local piece = sub(win, first, first + l - 1)
		n = n + 1; out[n] = piece
		bn = bn + 1; blk[bn] = piece
		blen = blen + l
		if blen >= BLOCK then
			win = win .. concat(blk, "", 1, bn)
			if #win > WINDOW then win = sub(win, -WINDOW) end
			bn, blen = 0, 0
		end
	end
	return concat(out, "", 1, n)
end
