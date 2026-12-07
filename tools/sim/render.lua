-- Render de la interfaz del simulador: resuelve los anclajes del árbol de marcos y lo dibuja en HTML.
-- No es el motor del juego (sin fuentes reales ni texturas del juego): sirve para ver la composición,
-- los colores, los textos y si algo se sale, se solapa o queda vacío.
--   local R = require("render"); R.Html(frame, "out.html", { title = "..." })
-- Después: node tools/sim/shot.js out.html out.png
local R = {}

local SCREEN_W, SCREEN_H = 1600, 900
R.SCREEN_W, R.SCREEN_H = SCREEN_W, SCREEN_H

local function raw(o, k) return rawget(o, k) end

local LAYERS = { BACKGROUND = 1, BORDER = 2, ARTWORK = 3, OVERLAY = 4, HIGHLIGHT = 5 }
local STRATA = { BACKGROUND = 1, LOW = 2, MEDIUM = 3, HIGH = 4, DIALOG = 5, FULLSCREEN = 6, FULLSCREEN_DIALOG = 7, TOOLTIP = 8 }

---------------------------------------------------------------------------
-- Geometría (coordenadas de pantalla con y hacia abajo)
---------------------------------------------------------------------------
local cache, busy
local autoW = setmetatable({}, { __mode = "k" }) -- textos sin ancho: en el juego no se parten en líneas
local autoH = setmetatable({}, { __mode = "k" }) -- textos sin alto: en el juego crecen con las líneas

local function isRegion(o) return type(o) == "table" and raw(o, "__kind") ~= nil end

local function textWidth(o)
	local t = tostring(raw(o, "__text") or "")
	t = t:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T.-|t", "  "):gsub("|n", "\n")
	local f = raw(o, "__font")
	local size = f and f[2] or 12
	local longest = 0
	for line in (t .. "\n"):gmatch("(.-)\n") do
		local n = #line:gsub("[\128-\191]", "")
		if n > longest then longest = n end
	end
	return longest * size * 0.52, size
end

local function anchorXY(pt, l, t, r, b)
	pt = pt or "CENTER"
	local x = (pt:find("LEFT") and l) or (pt:find("RIGHT") and r) or (l + r) / 2
	local y = (pt:find("TOP") and t) or (pt:find("BOTTOM") and b) or (t + b) / 2
	return x, y
end

local rect

local function relRect(o, rel)
	if rel == nil then rel = raw(o, "__parent") end
	if type(rel) == "string" then rel = _G[rel] end
	if rel == nil or rel == _G.UIParent or rel == _G.WorldFrame then return 0, 0, SCREEN_W, SCREEN_H end
	if not isRegion(rel) then return 0, 0, SCREEN_W, SCREEN_H end
	local l, t, r, b = rect(rel)
	if not l then return nil end
	return l, t, r, b
end

rect = function(o)
	local c = cache[o]
	if c then return c[1], c[2], c[3], c[4] end
	if busy[o] then return nil end
	busy[o] = true
	local pts = raw(o, "__points") or {}
	local L, Rr, CX, T, B, CY
	for _, p in ipairs(pts) do
		local a, rel, rp, x, y = p[1], p[2], p[3], p[4], p[5]
		if type(rel) == "number" then x, y, rel, rp = rel, rp, nil, a
		elseif type(rp) == "number" then x, y, rp = rp, x, a end
		rp = rp or a
		local l, t, r, b = relRect(o, rel)
		if l then
			local px, py = anchorXY(rp, l, t, r, b)
			px, py = px + (x or 0), py - (y or 0)
			if a:find("LEFT") then L = px elseif a:find("RIGHT") then Rr = px else CX = px end
			if a:find("TOP") then T = py elseif a:find("BOTTOM") then B = py else CY = py end
		end
	end
	local w, h = raw(o, "__w") or 0, raw(o, "__h") or 0
	if raw(o, "__kind") == "FontString" then
		local tw, size = textWidth(o)
		autoW[o], autoH[o] = nil, nil
		if not (L and Rr) and not raw(o, "__wset") then w = tw autoW[o] = true end
		if not (T and B) and not raw(o, "__hset") then
			-- sin alto: en el juego crece con las líneas (y lo que cuelga debajo baja con él)
			h = size + 2
			autoH[o] = true
		end
	end
	local l, r, t, b
	if L and Rr then l, r = L, Rr elseif L then l, r = L, L + w elseif Rr then l, r = Rr - w, Rr
	elseif CX then l, r = CX - w / 2, CX + w / 2 end
	if autoH[o] and l and raw(o, "__wrap") ~= false and not autoW[o] and r - l > 1 then
		-- sin alto y con ajuste de línea: en el juego crece con las líneas
		local txt = tostring(raw(o, "__text") or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T.-|t", "  "):gsub("|n", "\n")
		local f = raw(o, "__font")
		local size = f and f[2] or 12
		local lines = 0
		for line in (txt .. "\n"):gmatch("(.-)\n") do
			lines = lines + math.max(1, math.ceil(#line:gsub("[\128-\191]", "") * size * 0.58 / (r - l)))
		end
		h = math.max(h, lines * (size + 2))
	end
	if T and B then t, b = T, B elseif T then t, b = T, T + h elseif B then t, b = B - h, B
	elseif CY then t, b = CY - h / 2, CY + h / 2 end
	busy[o] = nil
	if not (l and t) then
		-- sin anclajes: el hijo de un marco de desplazamiento va arriba a la izquierda; el resto no se dibuja
		local par = raw(o, "__parent")
		if par and raw(par, "__scrollChild") == o then
			local pl, pt = rect(par)
			if pl then l, t, r, b = pl, pt - (raw(par, "__vscroll") or 0), pl + w, pt - (raw(par, "__vscroll") or 0) + h end
		end
		if not l then return nil end
	end
	cache[o] = { l, t, r, b }
	return l, t, r, b
end
R.Rect = function(o) cache, busy = cache or {}, busy or {} return rect(o) end
-- rectángulo calculado en el momento (sin la caché del render): para GetWidth/GetHeight del simulador
R.Fresh = function(o)
	local c0, b0 = cache, busy
	cache, busy = {}, {}
	local l, t, r, b = rect(o)
	cache, busy = c0, b0
	return l, t, r, b
end

---------------------------------------------------------------------------
-- HTML
---------------------------------------------------------------------------
local function esc(s) return (tostring(s):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")) end
local function css(c, mul)
	if not c then return nil end
	local r, g, b, a = c[1] or 1, c[2] or 1, c[3] or 1, c[4] or 1
	if mul then r, g, b, a = r * (mul[1] or 1), g * (mul[2] or 1), b * (mul[3] or 1), a * (mul[4] or 1) end
	return ("rgba(%d,%d,%d,%.3f)"):format(r * 255, g * 255, b * 255, a)
end

-- |cAARRGGBB ... |r, |n y |T...|t a HTML
local function richText(t, color)
	t = tostring(t or "")
	local out, stack = {}, 0
	local i = 1
	while i <= #t do
		local c = t:sub(i, i)
		if c == "|" then
			local n = t:sub(i + 1, i + 1)
			if n == "c" and t:sub(i + 2, i + 9):match("^%x%x%x%x%x%x%x%x$") then
				out[#out + 1] = ('<span style="color:#%s">'):format(t:sub(i + 4, i + 9))
				stack = stack + 1
				i = i + 10
			elseif n == "r" then
				if stack > 0 then out[#out + 1] = "</span>" stack = stack - 1 end
				i = i + 2
			elseif n == "n" then
				out[#out + 1] = "<br>"
				i = i + 2
			elseif n == "T" or n == "A" then
				local j = t:find("|t", i + 2, true) or t:find("|a", i + 2, true) or #t
				out[#out + 1] = '<span class="ic"></span>'
				i = j + 2
			elseif n == "H" then
				local j = t:find("|h", i + 2, true) or #t
				i = j + 2
			elseif n == "h" then i = i + 2
			else out[#out + 1] = "|" i = i + 1 end
		elseif c == "\n" then out[#out + 1] = "<br>" i = i + 1
		else
			local j = t:find("[|\n]", i) or (#t + 1)
			out[#out + 1] = esc(t:sub(i, j - 1))
			i = j
		end
	end
	for _ = 1, stack do out[#out + 1] = "</span>" end
	return table.concat(out)
end

local media = {}
local function texSrc(path)
	path = tostring(path)
	local file = path:match("[Aa]dd[Oo]ns\\[^\\]+\\Media\\(.+)$")
	if file then
		file = file:gsub("%.%a+$", "")
		media[file] = true
		return "media/" .. file .. ".png"
	end
	return nil
end

local function isShown(o) return raw(o, "__shown") ~= false and not raw(o, "__hidden") end

local function effLevel(o, parentLevel)
	local lv = raw(o, "__levelSet") and raw(o, "__level") or (parentLevel + 1)
	return lv
end

local items
local function add(z, html) items[#items + 1] = { z = z, html = html, n = #items } end

-- Recorte de los ScrollFrame y de los marcos con SetClipsChildren (como en el juego): nil = sin recorte; si no, { l, t, r, b } en pantalla
local curClip
-- Devuelve false si la pieza queda fuera del recorte; si no, el trozo de estilo que la recorta
local function clipStyle(l, t, r, b)
	if not curClip then return "" end
	local cl, ct, cr, cb = curClip[1], curClip[2], curClip[3], curClip[4]
	if r <= cl or l >= cr or b <= ct or t >= cb then return false end
	-- inset negativo = el recorte va más allá de la caja (el texto que se sale también se recorta)
	return ("clip-path:inset(%.1fpx %.1fpx %.1fpx %.1fpx);"):format(ct - t, r - cr, b - cb, cl - l)
end

-- 5.2: línea (Line): extremos relativos a su marco, recortada al área visible (Liang-Barsky)
local function drawLine(o, zbase, ox, oy, alpha)
	local sp, ep = raw(o, "__sp"), raw(o, "__ep")
	if not (sp and ep) then return end
	local function pt(p)
		local l, t, r, b = relRect(o, p[2])
		if not l then return nil end
		local x, y = anchorXY(p[1], l, t, r, b)
		return x + p[3], y - p[4]
	end
	local x1, y1 = pt(sp)
	local x2, y2 = pt(ep)
	if not (x1 and x2) then return end
	if curClip then
		local dx, dy, t0, t1 = x2 - x1, y2 - y1, 0, 1
		for _, e in ipairs({ { -dx, x1 - curClip[1] }, { dx, curClip[3] - x1 }, { -dy, y1 - curClip[2] }, { dy, curClip[4] - y1 } }) do
			local p, q = e[1], e[2]
			if p == 0 then
				if q < 0 then return end
			else
				local r = q / p
				if p < 0 then if r > t1 then return elseif r > t0 then t0 = r end
				else if r < t0 then return elseif r < t1 then t1 = r end end
			end
		end
		x1, y1, x2, y2 = x1 + t0 * dx, y1 + t0 * dy, x1 + t1 * dx, y1 + t1 * dy
	end
	local len = math.sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2)
	if len < 0.5 then return end
	local layer = LAYERS[raw(o, "__layer") or "ARTWORK"] or 3
	local z = zbase + layer * 10 + (tonumber(raw(o, "__sub")) or 0) + 8
	local th = raw(o, "__thick") or 1
	local col = raw(o, "__color") or raw(o, "__vc") or { 1, 1, 1, 1 }
	local a = alpha * (raw(o, "__alpha") or 1)
	add(z, ('<div class="r" style="left:%.1fpx;top:%.1fpx;width:%.1fpx;height:%.1fpx;opacity:%.3f;background:%s;transform-origin:0 50%%;transform:translateY(-50%%) rotate(%.2fdeg)"></div>')
		:format(x1 - ox, y1 - oy, len, th, a, css(col, raw(o, "__color") and raw(o, "__vc") or nil), math.deg(math.atan2(y2 - y1, x2 - x1))))
end

local function drawTexture(o, zbase, ox, oy, alpha)
	local l, t, r, b = rect(o)
	if not l or r - l < 0.5 or b - t < 0.5 then return end
	local layer = LAYERS[raw(o, "__layer") or "ARTWORK"] or 3
	if layer == 5 then return end -- resaltado: solo al pasar el ratón
	local z = zbase + layer * 10 + (tonumber(raw(o, "__sub")) or 0) + 8
	local vc = raw(o, "__vc")
	local a = alpha * (raw(o, "__alpha") or 1)
	local cs = clipStyle(l, t, r, b)
	if cs == false then return end
	local style = ("left:%.1fpx;top:%.1fpx;width:%.1fpx;height:%.1fpx;opacity:%.3f;"):format(l - ox, t - oy, r - l, b - t, a) .. cs
	if raw(o, "__blend") == "ADD" then style = style .. "mix-blend-mode:screen;" end
	local grad, color, tex = raw(o, "__grad"), raw(o, "__color"), raw(o, "__tex")
	if grad then
		local dir = grad[1] == "HORIZONTAL" and "to right" or "to top"
		add(z, ('<div class="r" style="%sbackground:linear-gradient(%s,%s,%s)"></div>'):format(style, dir, css(grad[2], vc), css(grad[3], vc)))
	elseif color then
		add(z, ('<div class="r" style="%sbackground:%s"></div>'):format(style, css(color, vc)))
	elseif tex then
		local s = tostring(tex)
		if s:find("WHITE8X8") or s:find("White8x8") then
			add(z, ('<div class="r" style="%sbackground:%s"></div>'):format(style, css(vc or { 1, 1, 1, 1 })))
		else
			local src = texSrc(s)
			if src then
				if vc and not (vc[1] == 1 and vc[2] == 1 and vc[3] == 1) then
					add(z, ('<div class="r" style="%sbackground:%s;-webkit-mask:url(%s) center/100%% 100%% no-repeat"></div>'):format(style, css(vc), src))
				else
					add(z, ('<img class="r" style="%s" src="%s">'):format(style, src))
				end
			else
				local name = s:match("([^\\]+)$") or s
				add(z, ('<div class="r gi" style="%s" title="%s"></div>'):format(style, esc(name)))
			end
		end
	elseif raw(o, "__atlas") then
		add(z, ('<div class="r gi" style="%s" title="%s"></div>'):format(style, esc(raw(o, "__atlas"))))
	end
end

local function drawText(o, zbase, ox, oy, alpha, owner)
	local text = raw(o, "__text")
	if text == nil or text == "" then return end
	local l, t, r, b = rect(o)
	if not l then return end
	local layer = LAYERS[raw(o, "__layer") or "OVERLAY"] or 4
	if layer == 5 then return end
	local cs = clipStyle(l, t, r, b)
	if cs == false then return end
	local f = raw(o, "__font")
	local size = f and f[2] or 12
	local c = raw(o, "__tc") or (owner and { 1, 0.82, 0 }) or { 1, 1, 1, 1 }
	local jh = raw(o, "__jh") or "CENTER"
	local align = jh == "LEFT" and "left" or jh == "RIGHT" and "right" or "center"
	local jv = raw(o, "__jv") or "MIDDLE"
	local valign = jv == "TOP" and "flex-start" or jv == "BOTTOM" and "flex-end" or "center"
	local wrap = raw(o, "__wrap") ~= false and not autoW[o]
	local style = ("left:%.1fpx;top:%.1fpx;width:%.1fpx;height:%.1fpx;font-size:%dpx;color:%s;opacity:%.3f;justify-content:%s;align-items:%s;text-align:%s;%s"):format(
		l - ox, t - oy, r - l, b - t, size, css(c), alpha * (raw(o, "__alpha") or 1),
		align == "left" and "flex-start" or align == "right" and "flex-end" or "center", valign, align,
		(wrap and "" or "white-space:nowrap;") .. cs)
	-- data-*: para tools/sim/textcheck.js (textos que se cortan o se pisan)
	local fit = raw(o, "__fit")
	local meta = ('data-fw="%d" data-fh="%d" data-wrap="%d" data-fit="%s"'):format(autoW[o] and 0 or 1, autoH[o] and 0 or 1, wrap and 1 or 0,
		fit and fit.cur ~= fit.base and (fit.base .. ">" .. fit.cur .. (fit.wrapped and " 2l" or "")) or "")
	add(zbase + layer * 10 + 9, ('<div class="t" %s style="%s"><span>%s</span></div>'):format(meta, style, richText(text)))
end

local function drawFrame(o, zbase, parentLevel, ox, oy, alpha, clip)
	if not isShown(o) then return end
	local strata = STRATA[raw(o, "__strata") or ""]
	local level = effLevel(o, parentLevel)
	local z = (strata or 3) * 100000 + level * 100
	if not strata then z = zbase - (zbase % 100) + 100 + (level - parentLevel - 1) * 100 end
	alpha = alpha * (raw(o, "__alpha") or 1)
	local kind = raw(o, "__kind")
	local l, t, r, b = rect(o)
	-- regiones propias
	for _, c in ipairs(raw(o, "__children") or {}) do
		local k = raw(c, "__kind")
		if k == "Line" and isShown(c) and raw(c, "__parent") == o then drawLine(c, z, ox, oy, alpha)
		elseif k == "Texture" and isShown(c) and raw(c, "__parent") == o then drawTexture(c, z, ox, oy, alpha)
		elseif k == "FontString" and isShown(c) and raw(c, "__parent") == o then drawText(c, z, ox, oy, alpha) end
	end
	if raw(o, "__normal") and isShown(raw(o, "__normal")) and raw(raw(o, "__normal"), "__parent") ~= o then drawTexture(raw(o, "__normal"), z, ox, oy, alpha) end
	-- texto del botón sin cadena propia
	if (kind == "Button" or kind == "CheckButton") and raw(o, "__text") and l then
		add(z + 49, ('<div class="t" style="left:%.1fpx;top:%.1fpx;width:%.1fpx;height:%.1fpx;font-size:12px;color:#ffd100;justify-content:center;align-items:center"><span>%s</span></div>'):format(
			l - ox, t - oy, r - l, b - t, richText(raw(o, "__text"))))
	end
	if kind == "EditBox" and l then
		add(z + 49, ('<div class="t" style="left:%.1fpx;top:%.1fpx;width:%.1fpx;height:%.1fpx;font-size:12px;color:#fff;justify-content:flex-start;align-items:center;outline:1px dashed rgba(255,255,255,.15)"><span>%s</span></div>'):format(
			l - ox, t - oy, r - l, b - t, richText(raw(o, "__text") or "")))
	end
	if kind == "StatusBar" and l then
		local mn, mx, v = raw(o, "__min") or 0, raw(o, "__max") or 1, raw(o, "__value") or 0
		local p = mx > mn and math.max(0, math.min(1, (v - mn) / (mx - mn))) or 0
		add(z + 25, ('<div class="r" style="left:%.1fpx;top:%.1fpx;width:%.1fpx;height:%.1fpx;background:%s"></div>'):format(
			l - ox, t - oy, (r - l) * p, b - t, css(raw(o, "__sbc") or { 0.2, 0.8, 0.2, 1 })))
	end
	if kind == "CheckButton" and raw(o, "__checked") and l then
		add(z + 48, ('<div class="t" style="left:%.1fpx;top:%.1fpx;width:%.1fpx;height:%.1fpx;font-size:%dpx;color:#ffd100;justify-content:center;align-items:center">✓</div>'):format(
			l - ox, t - oy, r - l, b - t, math.floor((b - t) * 0.8)))
	end
	local saved = curClip
	if (kind == "ScrollFrame" or raw(o, "__clips")) and l then
		local nl, nt, nr, nb = l, t, r, b
		if saved then nl, nt, nr, nb = math.max(l, saved[1]), math.max(t, saved[2]), math.min(r, saved[3]), math.min(b, saved[4]) end
		curClip = { nl, nt, nr, nb }
	end
	for _, c in ipairs(raw(o, "__children") or {}) do
		local k = raw(c, "__kind")
		if k ~= "Texture" and k ~= "FontString" and k ~= "Line" and k ~= "MaskTexture" and k ~= "AnimationGroup"
			and k ~= "Animation" and raw(c, "__parent") == o then
			drawFrame(c, z, level, ox, oy, alpha, clip)
		end
	end
	curClip = saved
end

-- Dibuja `root` (y lo que cuelga de él) recortado a su rectángulo
function R.Html(root, path, opts)
	opts = opts or {}
	cache, busy, items, media = {}, {}, {}, {}
	local l, t, r, b = rect(root)
	if not l then
		root.__points = { { "TOPLEFT", nil, "TOPLEFT", 0, 0 } }
		cache = {}
		l, t, r, b = rect(root)
	end
	local pad = opts.pad or 12
	local ox, oy = l - pad, t - pad
	local saved = raw(root, "__shown")
	root.__shown = true
	drawFrame(root, 0, 0, ox, oy, 1)
	root.__shown = saved
	table.sort(items, function(a, b2) if a.z ~= b2.z then return a.z < b2.z end return a.n < b2.n end)
	local body = {}
	for _, it in ipairs(items) do body[#body + 1] = it.html:gsub('style="', ('style="z-index:%d;'):format(it.z), 1) end
	local W, H = math.ceil(r - l + pad * 2), math.ceil(b - t + pad * 2)
	local html = ([[<!doctype html><html><head><meta charset="utf-8"><title>%s</title><style>
body{margin:0;background:#1b1d22;font-family:"Friz Quadrata TT","Trebuchet MS",Arial,sans-serif}
#s{position:relative;width:%dpx;height:%dpx;overflow:hidden;background:repeating-conic-gradient(#202228 0 25%%,#24262c 0 50%%) 0 0/24px 24px}
.r{position:absolute;box-sizing:border-box}
.gi{background:linear-gradient(135deg,#5a4b2a,#2c3440);outline:1px solid rgba(255,255,255,.25)}
.t{position:absolute;display:flex;overflow:visible;line-height:1.18;text-shadow:1px 1px 0 #000}
.t>span{display:block}
.ic{display:inline-block;width:.9em;height:.9em;background:#8a7a4a;vertical-align:-1px;border-radius:2px}
</style></head><body><div id="s">%s</div></body></html>]]):format(esc(opts.title or "Allegro"), W, H, table.concat(body, "\n"))
	local f = assert(io.open(path, "w"))
	f:write(html)
	f:close()
	local list = {}
	for k in pairs(media) do list[#list + 1] = k end
	return { w = W, h = H, media = list, items = #items }
end

return R
