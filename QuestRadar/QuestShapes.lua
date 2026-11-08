-- Quest Radar · forma real de las zonas de misión
--
-- El juego dibuja las zonas de misión con un marco especial (QuestPOIFrame).
-- Lo usamos de dos formas:
--   1) En el mapa del mundo: dibujamos las zonas de tus misiones con el estilo del juego.
--   2) Para el minimapa: preguntamos a ese marco qué puntos quedan dentro de la zona
--      y sacamos de ahí un contorno suave y un relleno, que se pintan en el minimapa.
local _, TS = ...; local ns = TS.QR
local SH = ns:NewModule("QuestShapes")
local QD

local STEP = 6          -- yardas entre muestras
local RADIUS = 340      -- yardas alrededor del punto de la misión
local ROWS_PER_TICK = 8

-- questID -> { key, mapID, rows = {{yTop, yBot, {x1, x2, ...}}}, loops = {{x,y,x,y...}}, reach } | false
SH.shapes = {}
local queue, job = {}, nil
local sampler, supported

local function Cfg() return ns.db.minimap end

local function NewPOIFrame(parent)
    local ok, f = pcall(CreateFrame, "QuestPOIFrame", nil, parent)
    if ok and f and f.DrawBlob then return f end
end

---------------------------------------------------------------------------
-- Muestreo de una zona en una rejilla
---------------------------------------------------------------------------
local function ShapeKey(q)
    local done = 0
    for _, o in ipairs(q.objectives) do if o.finished then done = done + 1 end end
    return (q.kind or "") .. ":" .. done
end

function SH:Request(questID, mapID, cx, cy, mapW, mapH)
    if supported == false then return end
    local q = QD:GetQuest(questID)
    if not q then return end
    local key = ShapeKey(q) .. ":" .. mapID
    local s = self.shapes[questID]
    if s and s.key == key then return end
    if s == false and self.failKey and self.failKey[questID] == key then return end
    if queue[questID] or (job and job.questID == questID) then return end
    queue[questID] = { questID = questID, mapID = mapID, cx = cx, cy = cy, mapW = mapW, mapH = mapH, key = key }
    self:Wake()
end

local function StartJob()
    local id, j = next(queue)
    if not id then return end
    queue[id] = nil
    j.sx, j.sy = STEP / j.mapW, STEP / j.mapH
    local rx, ry = RADIUS / j.mapW, RADIUS / j.mapH
    j.x0 = math.max(0, j.cx - rx)
    j.y0 = math.max(0, j.cy - ry)
    j.nc = math.floor((math.min(1, j.cx + rx) - j.x0) / j.sx) + 1
    j.nr = math.floor((math.min(1, j.cy + ry) - j.y0) / j.sy) + 1
    j.grid = {}
    j.row = 1
    j.count = 0
    j.drawn = false
    job = j
end

local function Inside(x, y, questID)
    local ok, id = pcall(sampler.UpdateMouseOverTooltip, sampler, x, y)
    return ok and id == questID
end

-- coordenadas normalizadas de un punto de la rejilla (puede ser fraccionario)
local function GX(j, gx) return j.x0 + (gx - 1) * j.sx end
local function GY(j, gy) return j.y0 + (gy - 1) * j.sy end

-- Contorno con "marching squares" y unión de segmentos en bucles cerrados
local CASES = {
    [1] = { { "L", "B" } }, [2] = { { "B", "R" } }, [3] = { { "L", "R" } }, [4] = { { "T", "R" } },
    [5] = { { "L", "T" }, { "B", "R" } }, [6] = { { "T", "B" } }, [7] = { { "L", "T" } },
    [8] = { { "L", "T" } }, [9] = { { "T", "B" } }, [10] = { { "T", "R" }, { "L", "B" } },
    [11] = { { "T", "R" } }, [12] = { { "L", "R" } }, [13] = { { "B", "R" } }, [14] = { { "L", "B" } },
}

local function BuildLoops(j)
    local g = j.grid
    local function at(i, k) local r = g[k]; return r and r[i] or false end
    local adj, pos = {}, {}
    local function edge(side, i, k)
        local id, x, y
        if side == "T" then id, x, y = "h" .. i .. ":" .. k, i + 0.5, k
        elseif side == "B" then id, x, y = "h" .. i .. ":" .. (k + 1), i + 0.5, k + 1
        elseif side == "L" then id, x, y = "v" .. i .. ":" .. k, i, k + 0.5
        else id, x, y = "v" .. (i + 1) .. ":" .. k, i + 1, k + 0.5 end
        pos[id] = pos[id] or { GX(j, x), GY(j, y) }
        return id
    end
    for k = 0, j.nr do
        for i = 0, j.nc do
            local c = (at(i, k) and 8 or 0) + (at(i + 1, k) and 4 or 0) + (at(i + 1, k + 1) and 2 or 0) + (at(i, k + 1) and 1 or 0)
            local segs = CASES[c]
            if segs then
                for _, sg in ipairs(segs) do
                    local a, b = edge(sg[1], i, k), edge(sg[2], i, k)
                    adj[a] = adj[a] or {}
                    adj[b] = adj[b] or {}
                    table.insert(adj[a], b)
                    table.insert(adj[b], a)
                end
            end
        end
    end
    local loops, used = {}, {}
    for startId in pairs(adj) do
        if not used[startId] then
            local pts, prev, cur = {}, nil, startId
            while cur and not used[cur] do
                used[cur] = true
                pts[#pts + 1] = pos[cur]
                local nb = adj[cur]
                local nxt = (nb[1] ~= prev and not used[nb[1]]) and nb[1] or ((nb[2] and nb[2] ~= prev and not used[nb[2]]) and nb[2] or nil)
                prev, cur = cur, nxt
            end
            if #pts >= 4 then loops[#loops + 1] = pts end
        end
    end
    -- suavizado (Chaikin, 2 pasadas) y simplificación
    local tol2 = (5 / j.mapW) ^ 2
    for li, pts in ipairs(loops) do
        -- quitar los escalones de la rejilla: media con los vecinos, varias pasadas
        for _ = 1, 6 do
            local out, n = {}, #pts
            for i = 1, n do
                local a, b, c = pts[(i - 2) % n + 1], pts[i], pts[i % n + 1]
                out[i] = { (a[1] + 2 * b[1] + c[1]) / 4, (a[2] + 2 * b[2] + c[2]) / 4 }
            end
            pts = out
        end
        for _ = 1, 2 do
            local out, n = {}, #pts
            for i = 1, n do
                local a, b = pts[i], pts[i % n + 1]
                out[#out + 1] = { a[1] * 0.75 + b[1] * 0.25, a[2] * 0.75 + b[2] * 0.25 }
                out[#out + 1] = { a[1] * 0.25 + b[1] * 0.75, a[2] * 0.25 + b[2] * 0.75 }
            end
            pts = out
        end
        local flat, last = {}, nil
        for _, p in ipairs(pts) do
            if not last or ((p[1] - last[1]) ^ 2 + (p[2] - last[2]) ^ 2) > tol2 then
                flat[#flat + 1] = p[1]
                flat[#flat + 1] = p[2]
                last = p
            end
        end
        loops[li] = flat
    end
    return loops
end

local function Finish(j)
    job = nil
    sampler:DrawNone()
    if j.count == 0 then
        SH.shapes[j.questID] = false
        SH.failKey = SH.failKey or {}
        SH.failKey[j.questID] = j.key
        ns:Fire("SHAPES_UPDATED")
        return
    end
    -- franjas horizontales para el relleno (bordes compartidos: sin rayas)
    local rows = {}
    for k = 1, j.nr do
        local r = j.grid[k]
        if r then
            local spans, startI = {}, nil
            for i = 1, j.nc + 1 do
                local inside = r[i]
                if inside and not startI then startI = i
                elseif not inside and startI then
                    spans[#spans + 1] = GX(j, startI - 0.5)
                    spans[#spans + 1] = GX(j, i - 0.5)
                    startI = nil
                end
            end
            if #spans > 0 then rows[#rows + 1] = { GY(j, k - 0.5), GY(j, k + 0.5), spans } end
        end
    end
    local loops = BuildLoops(j)
    local reach = 0
    for _, flat in ipairs(loops) do
        for i = 1, #flat, 2 do
            local dx, dy = (flat[i] - j.cx) * j.mapW, (flat[i + 1] - j.cy) * j.mapH
            reach = math.max(reach, math.sqrt(dx * dx + dy * dy))
        end
    end
    SH.shapes[j.questID] = { key = j.key, mapID = j.mapID, rows = rows, loops = loops, reach = reach }
    ns:Fire("SHAPES_UPDATED")
end

local function Step()
    if not job then StartJob() end
    if not job then return end
    local j = job
    if not j.drawn then
        -- dibujar la zona en el muestreador y esperar al siguiente fotograma
        sampler:SetMapID(j.mapID)
        sampler:DrawNone()
        sampler:DrawBlob(j.questID, true)
        j.drawn = true
        return
    end
    for _ = 1, ROWS_PER_TICK do
        if j.row > j.nr then break end
        local y = GY(j, j.row)
        local r
        for i = 1, j.nc do
            if Inside(GX(j, i), y, j.questID) then
                r = r or {}
                r[i] = true
                j.count = j.count + 1
            end
        end
        j.grid[j.row] = r
        j.row = j.row + 1
    end
    if j.row > j.nr then Finish(j) end
end

function SH:Get(questID, mapID)
    local s = self.shapes[questID]
    if s and s.mapID == mapID then return s end
end

-- el muestreador solo trabaja mientras hay zonas pendientes
local function OnUpdate()
    if job or next(queue) then
        Step()
    else
        sampler:SetScript("OnUpdate", nil)
    end
end
function SH:Wake()
    if sampler and not sampler:GetScript("OnUpdate") then sampler:SetScript("OnUpdate", OnUpdate) end
end

---------------------------------------------------------------------------
-- Mapa del mundo: zonas reales de todas las misiones, por colores
---------------------------------------------------------------------------
-- Usamos las mismas texturas que el mapa de Blizzard: se ven igual que las del juego
-- y las zonas que se pisan se funden en una sola.
local wm                -- QuestPOIFrame sobre el mapa del mundo

local function WorldMapReady()
    return WorldMapFrame and WorldMapFrame.GetCanvas and WorldMapFrame.GetMapID
end

local function SetupWorldMap()
    if wm or not WorldMapReady() or supported == false then return end
    local canvas = WorldMapFrame:GetCanvas()
    if not canvas then return end
    local f = NewPOIFrame(canvas)
    if not f then return end
    f:SetAllPoints(canvas)
    f:SetFrameLevel(canvas:GetFrameLevel() + 2)
    f:EnableMouse(false)
    f:SetFillTexture("Interface\\WorldMap\\UI-QuestBlob-Inside")
    f:SetBorderTexture("Interface\\WorldMap\\UI-QuestBlob-Outside")
    f:SetBorderScalar(1.0)
    if f.EnableMerging then pcall(f.EnableMerging, f, true) end
    if f.EnableSmoothing then pcall(f.EnableSmoothing, f, true) end
    if f.SetNumSplinePoints then pcall(f.SetNumSplinePoints, f, 30) end
    wm = f
    if hooksecurefunc then
        pcall(hooksecurefunc, WorldMapFrame, "OnMapChanged", function() SH:UpdateWorldMap() end)
    end
    WorldMapFrame:HookScript("OnShow", function() SH:UpdateWorldMap() end)
end

local function IsTracked(questID, logIndex)
    if C_QuestLog.GetQuestWatchType then
        local ok, w = pcall(C_QuestLog.GetQuestWatchType, questID)
        if ok then return w ~= nil end
    end
    if IsQuestWatched and logIndex then
        local ok, w = pcall(IsQuestWatched, logIndex)
        if ok then return w and true or false end
    end
    return true
end

-- Tempo Suite: las zonas solo tienen sentido en el mapa de una zona (no en el continente ni
-- en el mundo, donde el juego no las dibuja y salían manchas fuera de sitio)
local ZONE_TYPE = (Enum and Enum.UIMapType and Enum.UIMapType.Zone) or 3
local function IsZoneMap(mapID)
    local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(mapID)
    return not (info and info.mapType and info.mapType < ZONE_TYPE)
end

function SH:UpdateWorldMap()
    SetupWorldMap()
    if not wm then return end
    local cfg = Cfg()
    local mode = cfg.worldMapMode or "ALL"
    local mapID = WorldMapFrame:GetMapID()
    wm:DrawNone()
    local show = mode ~= "NONE" and mapID ~= nil and WorldMapFrame:IsShown() and IsZoneMap(mapID)
    wm:SetShown(show)
    if not show then return end
    -- siempre encima del mapa y por debajo de los iconos (el lienzo cambia de nivel al reabrirlo)
    local canvas = WorldMapFrame:GetCanvas()
    if canvas then
        wm:ClearAllPoints()
        wm:SetAllPoints(canvas)
        wm:SetFrameLevel(canvas:GetFrameLevel() + 2)
    end
    pcall(wm.SetMapID, wm, mapID)
    wm:SetFillAlpha(math.floor(70 + 110 * math.min(1, cfg.areaAlpha)))
    wm:SetBorderAlpha(200)
    local ok, list = pcall(C_QuestLog.GetQuestsOnMap, mapID)
    if not ok or type(list) ~= "table" then return end
    local seen = {}
    for _, info in ipairs(list) do
        local id = info.questID
        local q = id and not seen[id] and QD.quests[id]
        if q then seen[id] = true end
        -- solo misiones de tu registro y sin terminar
        if q and not q.complete and q.kind ~= "turnin"
            and (mode == "ALL" or IsTracked(q.id, q.logIndex)) then
            pcall(wm.DrawBlob, wm, id, true)
        end
    end
end

-- Tempo Suite: ¿el juego dibuja la zona de esta misión en este mapa? (en Classic y Forever
-- no hay zonas del juego: entonces Quest Radar dibuja las suyas con QuestieDB)
function SH:HasGameArea(questID, mapID)
    if not supported then return false end
    if self.shapes[questID] == false then return false end
    local ok, list = pcall(C_QuestLog.GetQuestsOnMap, mapID)
    if not ok or type(list) ~= "table" then return false end
    for _, info in ipairs(list) do
        if info.questID == questID then return true end
    end
    return false
end
SH.IsTracked = IsTracked

---------------------------------------------------------------------------
function SH:OnLogin()
    QD = ns.QuestData
    sampler = NewPOIFrame(UIParent)
    supported = sampler ~= nil
    if sampler then
        sampler:SetSize(512, 512)
        sampler:SetPoint("CENTER")
        sampler:SetAlpha(0)
        sampler:EnableMouse(false)
        sampler:SetFrameStrata("BACKGROUND")
        sampler:SetFillTexture(ns.WHITE)
        sampler:SetBorderTexture(ns.WHITE)
    end

    local function refreshMap()
        ns:Debounce("worldmapblobs", 0.2, function()
            if WorldMapFrame and WorldMapFrame:IsShown() then SH:UpdateWorldMap() end
        end)
    end
    ns:Listen("QUESTS_UPDATED", refreshMap)
    ns:Listen("CONFIG_MINIMAP", function() SH:UpdateWorldMap() end)
    ns:On("ADDON_LOADED", function(_, addon)
        if addon == "Blizzard_WorldMap" then SetupWorldMap() end
    end)
    SetupWorldMap()

    -- aviso exacto al entrar en la zona de una misión
    ns:On("PLAYER_INSIDE_QUEST_BLOB_STATE_CHANGED", function(_, questID, isInside)
        if not isInside or not questID then return end
        local q = QD:GetQuest(questID)
        if q and q.kind ~= "turnin" then
            ns:Fire("ENTERED_QUEST_AREA", { questID = questID, title = q.title, kind = q.kind }, true)
        end
    end)
end
