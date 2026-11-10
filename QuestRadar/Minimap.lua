-- Quest Radar · zonas de misión e iconos de objetivos en el minimapa
local _, TS = ...; local ns = TS.QR
local MM = ns:NewModule("MinimapPins")
local QD

local Minimap = _G.Minimap
local pois = {}         -- puntos actuales { questID, x, y, kind, isWorld }
local areaPool, iconPool, linePool, fillPool = {}, {}, {}, {}
local layer, lineLayer, iconLayer, mask
local mapID, mapW, mapH
local zoneNotified = {}
local lastSig, dirty = nil, true
local sizeCache = {}

local function Cfg() return ns.db.minimap end

---------------------------------------------------------------------------
-- Geometría
---------------------------------------------------------------------------
local function MapSize(id)
    local c = sizeCache[id]
    if c then return c[1], c[2] end
    local w, h
    if C_Map.GetMapWorldSize then
        local ok, a, b = pcall(C_Map.GetMapWorldSize, id)
        if ok and a and a > 0 then w, h = a, b end
    end
    if not w and C_Map.GetWorldPosFromMapPos and CreateVector2D then
        local ok1, _, tl = pcall(C_Map.GetWorldPosFromMapPos, id, CreateVector2D(0, 0))
        local ok2, _, br = pcall(C_Map.GetWorldPosFromMapPos, id, CreateVector2D(1, 1))
        if ok1 and ok2 and tl and br then
            w, h = math.abs(tl.y - br.y), math.abs(tl.x - br.x)
        end
    end
    if w and w > 0 and h and h > 0 then
        sizeCache[id] = { w, h }
        return w, h
    end
end

local function ViewRadius()
    if C_Minimap and C_Minimap.GetViewRadius then
        local ok, r = pcall(C_Minimap.GetViewRadius)
        if ok and r and r > 0 then return r end
    end
    -- tabla de respaldo (exteriores)
    local sizes = { [0] = 466 + 2 / 3, 400, 333 + 1 / 3, 266 + 2 / 3, 200, 133 + 1 / 3 }
    return (sizes[Minimap:GetZoom()] or 400) / 2
end

local function IsRound()
    local shape = GetMinimapShape and GetMinimapShape() or "ROUND"
    return shape == "ROUND"
end

---------------------------------------------------------------------------
-- Capas y piezas
---------------------------------------------------------------------------
local function Setup()
    if layer then return end
    layer = CreateFrame("Frame", "QuestRadarMinimapAreas", Minimap)
    layer:SetAllPoints(Minimap)
    layer:SetFrameLevel(Minimap:GetFrameLevel() + 2)

    mask = layer:CreateMaskTexture()
    mask:SetAllPoints(Minimap)

    lineLayer = CreateFrame("Frame", nil, Minimap)
    lineLayer:SetAllPoints(Minimap)
    lineLayer:SetFrameLevel(Minimap:GetFrameLevel() + 3)

    iconLayer = CreateFrame("Frame", "QuestRadarMinimapIcons", Minimap)
    iconLayer:SetAllPoints(Minimap)
    iconLayer:SetFrameLevel(Minimap:GetFrameLevel() + 6)
end

local function UpdateMask()
    if IsRound() then
        mask:SetTexture(ns.MEDIA .. "mask", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    else
        mask:SetTexture(ns.WHITE, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    end
end

local function GetArea(i)
    local t = areaPool[i]
    if not t then
        t = layer:CreateTexture(nil, "ARTWORK")
        t:SetTexture(ns.MEDIA .. "areafill")
        t:AddMaskTexture(mask)
        areaPool[i] = t
    end
    return t
end

local function GetLine(i)
    local l = linePool[i]
    if not l then
        l = lineLayer:CreateLine(nil, "ARTWORK")
        l:SetTexture(ns.WHITE)
        linePool[i] = l
    end
    return l
end

local function GetFill(i)
    local t = fillPool[i]
    if not t then
        t = layer:CreateTexture(nil, "BORDER")
        t:SetTexture(ns.WHITE)
        t:AddMaskTexture(mask)
        fillPool[i] = t
    end
    return t
end

-- Recorta el segmento A-B al círculo de radio R (o al cuadrado si el minimapa es cuadrado)
local function Clip(ax, ay, bx, by, R, round)
    local dx, dy = bx - ax, by - ay
    local t0, t1 = 0, 1
    if round then
        local A = dx * dx + dy * dy
        if A < 1e-6 then return nil end
        local B = 2 * (ax * dx + ay * dy)
        local C = ax * ax + ay * ay - R * R
        local disc = B * B - 4 * A * C
        if disc <= 0 then return nil end
        local sq = math.sqrt(disc)
        t0 = math.max(0, (-B - sq) / (2 * A))
        t1 = math.min(1, (-B + sq) / (2 * A))
    else
        local p = { -dx, dx, -dy, dy }
        local q = { ax + R, R - ax, ay + R, R - ay }
        for i = 1, 4 do
            if p[i] == 0 then
                if q[i] < 0 then return nil end
            else
                local t = q[i] / p[i]
                if p[i] < 0 then t0 = math.max(t0, t) else t1 = math.min(t1, t) end
            end
        end
    end
    if t0 >= t1 then return nil end
    return ax + dx * t0, ay + dy * t0, ax + dx * t1, ay + dy * t1
end

-- coordenadas del mapa -> píxeles respecto al centro del minimapa
local T = {}
local function Tr(x, y)
    local ux, uy = (x - T.px) * T.sx, -(y - T.py) * T.sy
    if T.rotate then return ux * T.cos + uy * T.sin, -ux * T.sin + uy * T.cos end
    return ux, uy
end

-- cambiar la textura solo si es otra (evita trabajo en cada fotograma)
local function SetIconTexture(btn, tex)
    if btn.tex ~= tex then
        btn.tex = tex
        btn.icon:SetTexture(tex)
    end
end

local function IconOnEnter(self)
    local poi = self.poi
    if not poi then return end
    if poi.note then
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        ns.MapNotes:FillTooltip(GameTooltip, poi.note)
        GameTooltip:Show()
        return
    end
    if poi.object then
        local e = poi.object
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:SetText(e.name or "Objeto", 1, 0.82, 0)
        local q = e.questID and QD.quests[e.questID]
        if q then GameTooltip:AddLine(q.title, 0.92, 0.92, 0.92) end
        GameTooltip:AddLine(string.format("Visto hace %d s (posición aproximada)", GetTime() - e.time), 0.6, 0.62, 0.68)
        GameTooltip:Show()
        return
    end
    local q = QD:GetQuest(poi.questID)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:SetText(q and q.title or "Misión", 1, 0.82, 0)
    local k = ns.KINDS[poi.kind]
    if k then
        local tag = k.label
        if poi.kind == "turnin" then tag = "Lista para entregar" end
        if poi.isWorld then tag = tag .. "  ·  Misión de mundo" end
        GameTooltip:AddLine(tag, k.color[1], k.color[2], k.color[3])
    end
    if q and poi.kind ~= "turnin" then
        for _, o in ipairs(q.objectives) do
            if o.text ~= "" then
                if o.finished then
                    GameTooltip:AddLine("   " .. o.text, 0.5, 0.5, 0.5)
                else
                    GameTooltip:AddLine(" - " .. o.text, 0.92, 0.92, 0.92)
                end
            end
        end
    end
    if poi.dist then
        GameTooltip:AddLine(string.format("A %d m", poi.dist), 0.6, 0.62, 0.68)
    end
    GameTooltip:AddLine("Clic: seguir esta misión", 0.45, 0.8, 1)
    GameTooltip:Show()
end

local function IconOnClick(self)
    local poi = self.poi
    if poi and poi.note then ns.MapNotes:OnNoteClick(poi.note) return end
    if not poi or poi.object then return end
    if C_SuperTrack and C_SuperTrack.SetSuperTrackedQuestID then
        pcall(C_SuperTrack.SetSuperTrackedQuestID, poi.questID)
        ns.PlaySound(ns.SOUNDS.zone)
    end
end

local function GetIcon(i)
    local b = iconPool[i]
    if not b then
        b = CreateFrame("Button", nil, iconLayer)
        b:SetSize(18, 18)
        b.icon = b:CreateTexture(nil, "ARTWORK")
        b.icon:SetAllPoints()
        b.arrow = b:CreateTexture(nil, "OVERLAY")
        b.arrow:SetTexture(ns.MEDIA .. "arrow")
        b.arrow:SetSize(10, 10)
        b.super = b:CreateTexture(nil, "BACKGROUND")
        b.super:SetTexture(ns.MEDIA .. "glow")
        b.super:SetBlendMode("ADD")
        b.super:SetPoint("CENTER")
        b:SetScript("OnEnter", IconOnEnter)
        b:SetScript("OnLeave", function() GameTooltip:Hide() end)
        b:SetScript("OnClick", IconOnClick)
        b:RegisterForClicks("LeftButtonUp")
        iconPool[i] = b
    end
    return b
end

local function HideAll()
    dirty = true
    for _, t in ipairs(areaPool) do t:Hide() end
    for _, l in ipairs(linePool) do l:Hide() end
    for _, t in ipairs(fillPool) do t:Hide() end
    for _, b in ipairs(iconPool) do b:Hide() end
end

---------------------------------------------------------------------------
-- Recoger puntos de misión del mapa actual
---------------------------------------------------------------------------
local AREA_KINDS = { kill = true, loot = true, interact = true, area = true }

local function AddPoi(seen, info, isTask)
    local qid = info.questID or info.questId
    if not qid or seen[qid] or not info.x or not info.y then return end
    local isWorld = C_QuestLog.IsWorldQuest and C_QuestLog.IsWorldQuest(qid) or false
    if isTask then
        if isWorld and not Cfg().worldQuests then return end
        if not isWorld and not info.inProgress then return end
    end
    local q = QD:GetQuest(qid)
    if not q then return end
    seen[qid] = true
    pois[#pois + 1] = {
        questID = qid, x = info.x, y = info.y, kind = q.kind, isWorld = isWorld, title = q.title,
        hasArea = AREA_KINDS[q.kind] and (not isWorld or info.inProgress or q.isTask) or false,
    }
end

local lastCollectSig
function MM:Collect()
    wipe(pois)
    mapID = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
    mapW, mapH = nil, nil
    if mapID then mapW, mapH = MapSize(mapID) end
    if not mapW then
        dirty = true
        return
    end
    local seen = {}
    local ok, list = pcall(C_QuestLog.GetQuestsOnMap, mapID)
    if ok and type(list) == "table" then
        for _, info in ipairs(list) do AddPoi(seen, info, false) end
    end
    if C_TaskQuest and C_TaskQuest.GetQuestsOnMap then
        local ok2, tasks = pcall(C_TaskQuest.GetQuestsOnMap, mapID)
        if ok2 and type(tasks) == "table" then
            for _, info in ipairs(tasks) do AddPoi(seen, info, true) end
        end
    end
    if Cfg().realShapes and ns.QuestShapes then
        for _, poi in ipairs(pois) do
            if poi.hasArea then ns.QuestShapes:Request(poi.questID, mapID, poi.x, poi.y, mapW, mapH) end
        end
    end
    -- redibujar solo si algo cambió
    local parts = { mapID }
    for _, poi in ipairs(pois) do
        parts[#parts + 1] = poi.questID .. poi.kind .. string.format("%.4f%.4f", poi.x, poi.y)
    end
    local sig = table.concat(parts, "|")
    if sig ~= lastCollectSig then
        lastCollectSig = sig
        dirty = true
    end
end

---------------------------------------------------------------------------
-- Dibujo (cada fotograma, con límite de frecuencia)
---------------------------------------------------------------------------

function MM:Draw()
    local cfg = Cfg()
    if not cfg.enabled or not mapID or not Minimap:IsVisible() then
        HideAll()
        return
    end
    if not mapW then HideAll() return end
    local pos = C_Map.GetPlayerMapPosition(mapID, "player")
    if not pos then HideAll() return end
    local px, py = pos:GetXY()
    if not px or (px == 0 and py == 0) then HideAll() return end

    local half = Minimap:GetWidth() / 2
    local scale = half / ViewRadius()
    local round = IsRound()
    local rotate = GetCVar("rotateMinimap") == "1"
    local facing = rotate and (GetPlayerFacing() or 0) or 0
    local cosF, sinF = math.cos(facing), math.sin(facing)
    local superID = C_SuperTrack and C_SuperTrack.GetSuperTrackedQuestID and C_SuperTrack.GetSuperTrackedQuestID()
    local sig = string.format("%.5f:%.5f:%.3f:%.4f:%.1f:%s:%s", px, py, facing, scale, half, tostring(superID), tostring(round))
    if sig == lastSig and not dirty then return end
    lastSig, dirty = sig, false
    local iconSize = cfg.iconSize
    local areaR = cfg.areaSize * scale
    local nA, nI, nL, nF = 0, 0, 0, 0
    local taken = {}  -- Tempo Suite: posiciones ya ocupadas por un icono (para no amontonar)
    T.px, T.py, T.sx, T.sy, T.rotate, T.cos, T.sin = px, py, mapW * scale, mapH * scale, rotate, cosF, sinF

    for _, poi in ipairs(pois) do
        local dx = (poi.x - px) * mapW      -- yardas hacia el este
        local dy = (poi.y - py) * mapH      -- yardas hacia el sur
        local yards = math.sqrt(dx * dx + dy * dy)
        poi.dist = ns.Round(yards)
        local ux, uy = dx * scale, -dy * scale
        if rotate then
            ux, uy = ux * cosF + uy * sinF, -ux * sinF + uy * cosF
        end
        local d = math.sqrt(ux * ux + uy * uy)
        local r, g, b = ns.KindColor(poi.kind)

        -- zona: forma real del juego si la tenemos, si no un círculo
        local shape = cfg.realShapes and ns.QuestShapes and ns.QuestShapes:Get(poi.questID, mapID)
        poi.shape = shape and true or false
        if cfg.areas and poi.hasArea and shape then
            if d - shape.reach * scale < half * 1.2 then
                local isSuper = poi.questID == superID
                -- relleno suave (solo con el minimapa fijo: con giro se queda solo el contorno)
                if not rotate then
                    local fa = cfg.areaAlpha * 0.30 * (isSuper and 1.35 or 1)
                    local lim = half + 2
                    for _, row in ipairs(shape.rows) do
                        local yT = -(row[1] - py) * mapH * scale
                        local yB = -(row[2] - py) * mapH * scale
                        if yT > -lim and yB < lim then
                            yT, yB = math.min(yT, lim), math.max(yB, -lim)
                            local sp = row[3]
                            for k = 1, #sp, 2 do
                                local xL = (sp[k] - px) * mapW * scale
                                local xR = (sp[k + 1] - px) * mapW * scale
                                if xR > -lim and xL < lim then
                                    xL, xR = math.max(xL, -lim), math.min(xR, lim)
                                    nF = nF + 1
                                    local t = GetFill(nF)
                                    t:ClearAllPoints()
                                    t:SetPoint("TOPLEFT", Minimap, "CENTER", xL, yT)
                                    t:SetPoint("BOTTOMRIGHT", Minimap, "CENTER", xR, yB)
                                    t:SetVertexColor(r, g, b, fa)
                                    t:Show()
                                end
                            end
                        end
                    end
                end
                -- contorno: sombra oscura + línea de color, recortado al borde del minimapa
                local R = half - 2
                for _, flat in ipairs(shape.loops) do
                    local n = #flat
                    local ax, ay = Tr(flat[n - 1], flat[n])
                    for k = 1, n, 2 do
                        local bx, by = Tr(flat[k], flat[k + 1])
                        local x1, y1, x2, y2 = Clip(ax, ay, bx, by, R, round)
                        if x1 then
                            nL = nL + 1
                            local sh = GetLine(nL)
                            sh:SetStartPoint("CENTER", Minimap, x1, y1)
                            sh:SetEndPoint("CENTER", Minimap, x2, y2)
                            sh:SetThickness(4)
                            sh:SetVertexColor(0, 0, 0, 0.35)
                            sh:Show()
                            nL = nL + 1
                            local l = GetLine(nL)
                            l:SetStartPoint("CENTER", Minimap, x1, y1)
                            l:SetEndPoint("CENTER", Minimap, x2, y2)
                            l:SetThickness(isSuper and 2.4 or 1.8)
                            l:SetVertexColor(r, g, b, 0.95)
                            l:Show()
                        end
                        ax, ay = bx, by
                    end
                end
            end
        elseif cfg.areas and poi.hasArea and d - areaR < half * 1.45 then
            nA = nA + 1
            local t = GetArea(nA)
            t:ClearAllPoints()
            t:SetPoint("CENTER", Minimap, "CENTER", ux, uy)
            t:SetSize(areaR * 2, areaR * 2)
            t:SetVertexColor(r, g, b, cfg.areaAlpha * (poi.questID == superID and 1.25 or 1))
            t:Show()
        end

        -- icono
        if cfg.icons then
            local limit = half - iconSize * 0.45
            local inside
            if round then inside = d <= limit else inside = math.max(math.abs(ux), math.abs(uy)) <= limit end
            if inside or cfg.edge then
                nI = nI + 1
                local btn = GetIcon(nI)
                btn.poi = poi
                SetIconTexture(btn, ns.KindIcon(poi.kind))
                local ix, iy, s = ux, uy, iconSize
                if inside then
                    btn.arrow:Hide()
                    btn:SetAlpha(1)
                else
                    if round then
                        ix, iy = ux / d * limit, uy / d * limit
                    else
                        local m = math.max(math.abs(ux), math.abs(uy))
                        ix, iy = ux / m * limit, uy / m * limit
                    end
                    s = iconSize * 0.8
                    btn:SetAlpha(0.85)
                    local ang = math.atan2(uy, ux)
                    btn.arrow:ClearAllPoints()
                    btn.arrow:SetPoint("CENTER", btn, "CENTER", math.cos(ang) * s * 0.72, math.sin(ang) * s * 0.72)
                    btn.arrow:SetRotation(ang - math.pi / 2)
                    btn.arrow:SetVertexColor(r, g, b)
                    btn.arrow:Show()
                end
                btn:SetSize(s, s)
                btn:ClearAllPoints()
                btn:SetPoint("CENTER", Minimap, "CENTER", ix, iy)
                taken[#taken + 1] = { ix, iy }
                if poi.questID == superID then
                    btn.super:SetSize(s * 2.1, s * 2.1)
                    btn.super:SetVertexColor(r, g, b, 0.9)
                    btn.super:Show()
                else
                    btn.super:Hide()
                end
                btn:Show()
            end
        end

        -- aviso al entrar en la zona
        if poi.hasArea and not poi.shape and yards <= cfg.areaSize then
            local now = GetTime()
            if not zoneNotified[poi.questID] or now - zoneNotified[poi.questID] > 300 then
                zoneNotified[poi.questID] = now
                ns:Fire("ENTERED_QUEST_AREA", poi)
            end
        end
    end

    -- Tempo Suite: zonas de los objetivos con la base de datos para las misiones a las que el juego no
    -- da zona (en Classic el juego no las tiene): un círculo suave en cada grupo de enemigos u objetos
    if cfg.areas and ns.MapNotes then
        local withArea = {}
        for _, poi in ipairs(pois) do if poi.hasArea then withArea[poi.questID] = true end end
        local ncfg = ns.db.mapNotes
        local data
        if ncfg.enabled then data = ns.MapNotes:Build(mapID) else data = ns.MapNotes:BuildObjectivesOnly(mapID) end
        if data then
            local r = cfg.areaSize * 0.9 * scale
            local cand = {}
            for _, n in ipairs(data.notes) do
                if AREA_KINDS[n.kind] then
                    local mine = false
                    for _, e in ipairs(n.entries) do
                        if e.role == "objective" and not withArea[e.questID] then mine = true break end
                    end
                    if mine then
                        local ox, oy = Tr(n.x, n.y)
                        local d = math.sqrt(ox * ox + oy * oy)
                        if d - r < half * 1.45 then cand[#cand + 1] = { n = n, ox = ox, oy = oy, d = d } end
                    end
                end
            end
            table.sort(cand, function(a, b) return a.d < b.d end)
            for i = 1, math.min(#cand, 30) do
                local c = cand[i]
                local cr, cg, cb = ns.KindColor(c.n.kind)
                nA = nA + 1
                local t = GetArea(nA)
                t:ClearAllPoints()
                t:SetPoint("CENTER", Minimap, "CENTER", c.ox, c.oy)
                t:SetSize(r * 2, r * 2)
                t:SetVertexColor(cr, cg, cb, cfg.areaAlpha * 0.8)
                t:Show()
            end
        end
    end

    -- objetos recordados (cofres, cactus, cajas...)
    -- Tempo Suite: antes que las notas, que dejan su sitio libre (un objeto visto es más fiable)
    if cfg.icons and ns.Objects then
        local limit = half - iconSize * 0.4
        for _, e in ipairs(ns.Objects:GetRemembered(mapID)) do
            local ox, oy = Tr(e.x, e.y)
            local inside
            if round then inside = math.sqrt(ox * ox + oy * oy) <= limit
            else inside = math.max(math.abs(ox), math.abs(oy)) <= limit end
            if inside then
                nI = nI + 1
                local btn = GetIcon(nI)
                e.ref = e.ref or { object = e }
                btn.poi = e.ref
                SetIconTexture(btn, ns.KindIcon(e.kind))
                local s2 = iconSize * 0.75
                btn:SetSize(s2, s2)
                btn:SetAlpha(0.95)
                btn.arrow:Hide()
                btn.super:Hide()
                btn:ClearAllPoints()
                btn:SetPoint("CENTER", Minimap, "CENTER", ox, oy)
                btn:Show()
                taken[#taken + 1] = { ox, oy }
            end
        end
    end

    -- notas de la base de datos: quién da misiones, entregas y dónde están tus objetivos
    local ncfg = ns.db.mapNotes
    if cfg.icons and ns.MapNotes and ncfg.enabled and ncfg.minimap then
        local data = ns.MapNotes:Build(mapID)
        if data then
            local limit = half - iconSize * 0.4
            local s3 = iconSize * 0.85
            local drawn = 0
            -- Tempo Suite: primero las más cercanas, y una nota que caería encima de otro icono
            -- no se dibuja (antes salían todas amontonadas, en el orden de la base de datos)
            local cand = {}
            for _, n in ipairs(data.notes) do
                local ox, oy = Tr(n.x, n.y)
                local inside
                if round then inside = ox * ox + oy * oy <= limit * limit
                else inside = math.max(math.abs(ox), math.abs(oy)) <= limit end
                if inside then cand[#cand + 1] = { n = n, ox = ox, oy = oy, d = ox * ox + oy * oy } end
            end
            table.sort(cand, function(a, b) return a.d < b.d end)
            local gap2 = (s3 * 0.9) ^ 2
            for _, c in ipairs(cand) do
                if drawn >= ncfg.maxMinimap then break end
                local n, ox, oy = c.n, c.ox, c.oy
                local free = true
                for _, t in ipairs(taken) do
                    if (t[1] - ox) ^ 2 + (t[2] - oy) ^ 2 < gap2 then free = false break end
                end
                if free then
                    taken[#taken + 1] = { ox, oy }
                    drawn = drawn + 1
                    nI = nI + 1
                    local btn = GetIcon(nI)
                    n.ref = n.ref or { note = n }
                    btn.poi = n.ref
                    SetIconTexture(btn, n.icon)
                    btn:SetSize(s3, s3)
                    btn:SetAlpha(ns.MapNotes:NoteAlpha(n))
                    btn.arrow:Hide()
                    btn.super:Hide()
                    btn:ClearAllPoints()
                    btn:SetPoint("CENTER", Minimap, "CENTER", ox, oy)
                    btn:Show()
                end
            end
        end
    end

    for i = nA + 1, #areaPool do areaPool[i]:Hide() end
    for i = nL + 1, #linePool do linePool[i]:Hide() end
    for i = nF + 1, #fillPool do fillPool[i]:Hide() end
    for i = nI + 1, #iconPool do iconPool[i]:Hide() end
end

---------------------------------------------------------------------------
function MM:Refresh()
    if not layer then return end
    UpdateMask()
    self:Collect()
    self:Draw()
end

function MM:OnLogin()
    QD = ns.QuestData
    Setup()
    UpdateMask()

    local elapsed, collectTimer = 0, 0
    layer:SetScript("OnUpdate", function(_, dt)
        elapsed = elapsed + dt
        collectTimer = collectTimer + dt
        if collectTimer > 3 then
            collectTimer = 0
            MM:Collect()
        end
        if elapsed > 0.04 then
            elapsed = 0
            MM:Draw()
        end
    end)

    local function refresh() ns:Debounce("minimap", 0.3, function() dirty = true; MM:Refresh() end) end
    ns:Listen("QUESTS_UPDATED", refresh)
    ns:Listen("CONFIG_MINIMAP", refresh)
    ns:On("ZONE_CHANGED", refresh)
    ns:On("ZONE_CHANGED_INDOORS", refresh)
    ns:On("ZONE_CHANGED_NEW_AREA", refresh)
    ns:On("PLAYER_ENTERING_WORLD", refresh)
    ns:On("SUPER_TRACKING_CHANGED", refresh)
    ns:Listen("SHAPES_UPDATED", function() dirty = true; MM:Draw() end)
    ns:Listen("OBJECTS_REMEMBERED", function() dirty = true end)
    ns:Listen("MAPNOTES_CHANGED", function() dirty = true end)
    C_Timer.After(2, refresh)
end
