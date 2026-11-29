#!/usr/bin/env python3
"""Genera DungeonGuide/Data/Geo.lua: entradas, rutas e ID de jefes de las mazmorras y bandas clásicas.

Sin Diario de encuentros (Classic Era y Forever) la guía no sabe dónde está la entrada ni dónde está
cada jefe. Este script lo calcula a partir de datos del mundo del juego:

  * Entrada: los disparadores de SALIDA de cada mazmorra dejan al jugador justo delante de la entrada.
    Su destino (mapa 0 = Reinos del Este, 1 = Kalimdor; x hacia el norte, y hacia el oeste) es la
    posición exacta de la entrada en coordenadas del mundo, las mismas que da UnitPosition().
  * Ruta: con las posiciones de aparición de todos los PNJ de la mazmorra y los recorridos de sus
    patrullas y escoltas se monta un grafo "caminable": los grupos de enemigos marcan los pasillos
    (solo se unen puntos cercanos y con poca pendiente) y cada tramo de patrulla es un camino real
    (incluidas rampas y escaleras entre plantas). Sobre él se calcula el camino más corto.
  * Orden: el de la guía (Data/Dungeons.lua), que respeta puertas, eventos y saltos de un solo
    sentido que el grafo no ve. Los jefes raros u opcionales se colocan donde menos alargan el camino.
    Si el grafo encuentra un orden claramente más corto, solo se informa para revisarlo a mano.
  * Jefes: ID de PNJ de cada jefe, para reconocer su muerte en cualquier idioma del cliente.

Datos: base de datos del mundo de AzerothCore (data/sql/base/db_world: creature, creature_template,
creature_template_movement, creature_addon, waypoint_data, script_waypoint, waypoints,
areatrigger_teleport). Algunas posiciones de jefes que solo aparecen por evento salen de sus scripts.

Uso: build_dungeon_geo.py <carpeta con los .sql> <DungeonGuide/Data/Dungeons.lua> <salida Geo.lua> [carpeta de imágenes]
"""
import os
import subprocess
import heapq
import math
import re
import sys
from collections import defaultdict

DATA, DUNGEONS_LUA, OUT = sys.argv[1], sys.argv[2], sys.argv[3]
HERE = os.path.dirname(os.path.abspath(__file__))

# ---------------------------------------------------------------------------
# Entradas: disparador de salida (destino en el continente) por mazmorra y ala
#   dungeon id -> [(trigger id, ala (None = todas), etiqueta)]
# ---------------------------------------------------------------------------
EXITS = {
    "ragefire": [(2226, None, "Hendidura de las Sombras")],
    "wailing": [(226, None, "Boca de la cueva")],
    "deadmines": [(119, None, "Túnel de la mina")],
    "shadowfang": [(194, None, "Puerta del castillo")],
    "blackfathom": [(259, None, "Templo hundido")],
    "stockade": [(503, None, "Puerta de las Mazmorras")],
    "gnomeregan": [(322, None, "Entrada principal"), (525, None, "Depósito de trenes")],
    "razorfenkraul": [(242, None, "Entrada")],
    "scarlet": [(602, 1, "Cementerio"), (608, 2, "Biblioteca"), (606, 3, "Armería"), (604, 4, "Catedral")],
    "razorfendowns": [(444, None, "Entrada")],
    "uldaman": [(288, None, "Entrada principal"), (882, None, "Entrada trasera")],
    "zulfarrak": [(922, None, "Puerta de la ciudad")],
    "maraudon": [(3131, None, "Portal naranja"), (3126, None, "Portal morado")],
    "sunkentemple": [(448, None, "Portal en el fondo del templo")],
    "brd": [(1472, None, "Montaña Roca Negra (abajo)")],
    "brs": [(1470, None, "Montaña Roca Negra (arriba)")],
    "diremaul": [(3194, 1, "Este (oeste)"), (3195, 1, "Este (sur)"), (3190, 2, "Oeste (sur)"),
                 (3191, 2, "Oeste (norte)"), (3193, 3, "Norte"), (3196, 1, "Este (Pabellón de Lariss)")],
    "scholomance": [(2568, None, "Caer Darrow")],
    "stratholme": [(2221, None, "Puerta principal")],
    "moltencore": [(2890, None, "Profundidades de Roca Negra")],
    "onyxia": [(1064, None, "Guarida de Onyxia")],
    "zulgurub": [(3930, None, "Zul'Gurub")],
    "aq20": [(4006, None, "Ruinas de Ahn'Qiraj")],
    "aq40": [(4012, None, "Templo de Ahn'Qiraj")],
    "blackwinglair": [(1470, None, "Por la Cumbre de Roca Negra")],
}

# Llegada al entrar: la entrada principal (sin esto se elegiría la más cercana a los jefes del ala, que
# en algunas es una entrada trasera o la salida de una banda)
START_TRIGGER = {
    "gnomeregan": 324,   # entrada principal, no el Depósito de trenes
    "uldaman": 286,      # entrada principal, no la puerta trasera
    "brs": 1468,         # entrada de la Cumbre, no la salida de Guarida Alanegra
    "brd": 1466,
}

# Mazmorras con puertas, eventos o llaves que obligan a seguir el orden de la guía
FIXED_ORDER = {"deadmines", "shadowfang", "brd", "brs", "diremaul", "scholomance", "stratholme",
               "gnomeregan", "uldaman", "sunkentemple", "moltencore", "blackwinglair", "aq40", "naxxramas",
               "onyxia", "zulgurub", "aq20"}

# Jefes que no aparecen solos (eventos, invocaciones): se colocan donde está quien los trae
ALIASES = {
    "Sneed": "Sneed's Shredder",
    "Mutanus the Devourer": "Naralex",              # aparece junto a Naralex al final de la escolta
    "Kirtonos the Herald": "Blood Steward of Kirtonos",  # se invoca en el balcón del brasero
    "Balnazzar": "Grand Crusader Dathrohan",        # Dathrohan se transforma en Balnazzar
    "Gahz'rilla": "Hydromancer Velratha",            # se invoca en su estanque
    "Nekrum Gutchewer": "Sergeant Bly",              # evento de la pirámide
    "The Lost Dwarves": "Baelog",
    "Ring of Law": "Theldren Trigger",               # centro del Anillo de la Ley
    "The Seven": "Doom'rel",
    "Gizrul the Slavener": "Halycon",                # aparece tras matar a Halycon
    "Grubbis": "Blastmaster Emi Shortfuse",          # llega durante el evento de Emi
    "Ramstein the Gorger": "Baron Rivendare",        # en el patio del matadero, antes del Barón
    "Nefarian": "Lord Victor Nefarius",              # baja a su sala al acabar el evento
    "Twin Emperors": "Emperor Vek'lor",
    "Silithid Royalty": "Vem",
    "C'Thun": "Eye of C'Thun",
    "Ouro": "Ouro Spawner",
    "The Four Horsemen": "Thane Korth'azz",
}

# Jefes que solo aparecen por evento y no tienen aparición fija: posición del script que los invoca
MANUAL_POS = {
    ("moltencore", "Majordomo Executus"): (759.5, -1173.4, -119.0),
    ("moltencore", "Ragnaros"): (838.3, -831.5, -232.2),
    ("zulgurub", "High Priestess Arlokk"): (-11507.2, -1628.1, 41.4),
    ("razorfendowns", "Tuten'kash"): (2582.8, 954.4, 52.5),
    ("sunkentemple", "Avatar of Hakkar"): (-466.8, 272.9, -90.4),
    ("brs", "Solakar Flamewreath"): (80.0, -280.0, 93.0),
}

# Muerte que cuenta como jefe derrotado (si no, la del PNJ con el mismo nombre)
KILL_NPCS = {
    "The Lost Dwarves": ["Baelog", "Olaf", 'Eric "The Swift"'],
    "The Seven": ["Doom'rel"],
    "Ring of Law": ["Anub'shiah", "Eviscerator", "Gorosh the Dervish", "Grizzle", "Hedrum the Creeper", "Ok'thor the Breaker"],
    "Sneed's Shredder": ["Sneed's Shredder", "Sneed"],
    "Twin Emperors": ["Emperor Vek'lor", "Emperor Vek'nilash"],
    "Silithid Royalty": ["Lord Kri", "Princess Yauj", "Vem"],
    "The Four Horsemen": ["Thane Korth'azz", "Lady Blaumeux", "Sir Zeliek", "Highlord Mograine", "Baron Rivendare"],
    "Edge of Madness": ["Gri'lek", "Hazza'rah", "Renataki", "Wushoolay"],
}


def unescape(s):
    return s.replace("\\'", "'").replace('\\"', '"').replace("\\\\", "\\")


def read(name):
    with open(f"{DATA}/{name}", encoding="utf-8", errors="replace") as f:
        return f.read()


# ---------------------------------------------------------------------------
# Lectura
# ---------------------------------------------------------------------------
print("leyendo nombres...", file=sys.stderr)
NAMES = {}
for m in re.finditer(r"^\((\d+),\d+,\d+,\d+,\d+,\d+,'((?:[^'\\]|\\.)*)'", read("creature_template.sql"), re.M):
    NAMES[int(m.group(1))] = unescape(m.group(2))
BY_NAME = defaultdict(list)
for e, n in NAMES.items():
    BY_NAME[n.lower()].append(e)

dump = subprocess.run(["lua5.1", os.path.join(HERE, "dump_static_bosses.lua"), DUNGEONS_LUA],
                      check=True, capture_output=True, text=True).stdout
boss_rows = [l.split("\t") for l in dump.splitlines() if l.strip()]
MAPS = {int(r[5]) for r in boss_rows if r[5] != "0"}

print("leyendo apariciones...", file=sys.stderr)
# Criaturas voladoras: ni sus apariciones ni sus recorridos marcan suelo pisable
FLYERS = {int(m.group(1)) for m in re.finditer(r"^\((\d+),\d+,\d+,([1-9])", read("creature_template_movement.sql"), re.M)}

SPAWNS = defaultdict(list)  # map -> [(entry, x, y, z)]
GUID_MAP = {}               # guid -> mapa
GUID_ENTRY = {}             # guid -> criatura
ENTRY_MAPS = defaultdict(set)
rx = re.compile(r"^\((\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(\d+),(-?\d+),(-?[\d.e+-]+),(-?[\d.e+-]+),(-?[\d.e+-]+),")
for line in read("creature.sql").splitlines():
    m = rx.match(line)
    if not m:
        continue
    mp = int(m.group(5))
    if mp in MAPS:
        entry = int(m.group(2))
        SPAWNS[mp].append((entry, float(m.group(11)), float(m.group(12)), float(m.group(13))))
        GUID_MAP[int(m.group(1))] = mp
        GUID_ENTRY[int(m.group(1))] = entry
        ENTRY_MAPS[entry].add(mp)


def ground_spawns(mp):
    return [s[1:] for s in SPAWNS[mp] if s[0] not in FLYERS]


class Near:
    """¿Está un punto cerca del suelo conocido (apariciones de criaturas que andan)?"""
    def __init__(self, pts, cell=40.0):
        self.cell, self.grid = cell, defaultdict(list)
        for p in pts:
            self.grid[(int(p[0] // cell), int(p[1] // cell))].append(p)

    def ok(self, p, dxy=40.0, dz=20.0):
        cx, cy = int(p[0] // self.cell), int(p[1] // self.cell)
        for i in (-1, 0, 1):
            for j in (-1, 0, 1):
                for q in self.grid.get((cx + i, cy + j), ()):
                    if abs(q[2] - p[2]) <= dz and math.hypot(q[0] - p[0], q[1] - p[1]) <= dxy:
                        return True
        return False

# Patrullas y escoltas: recorridos reales de los PNJ (pasillos, rampas y escaleras)
print("leyendo patrullas...", file=sys.stderr)
CHAINS = defaultdict(list)  # mapa -> [[(x, y, z), ...]]
path_map = {}
for m in re.finditer(r"^\((\d+),(\d+),", read("creature_addon.sql"), re.M):
    guid, path = int(m.group(1)), int(m.group(2))
    if path and guid in GUID_MAP:
        path_map[path] = guid
pts_by_path = defaultdict(list)
for m in re.finditer(r"^\((\d+),(\d+),(-?[\d.e+-]+),(-?[\d.e+-]+),(-?[\d.e+-]+),", read("waypoint_data.sql"), re.M):
    pts_by_path[int(m.group(1))].append((int(m.group(2)), float(m.group(3)), float(m.group(4)), float(m.group(5))))
for path, pts in pts_by_path.items():
    guid = path_map.get(path) or (path // 10 if path // 10 in GUID_MAP else None)
    if guid is not None and GUID_ENTRY[guid] not in FLYERS:
        CHAINS[GUID_MAP[guid]].append([p[1:] for p in sorted(pts)])
for fname in ("script_waypoint.sql", "waypoints.sql"):
    by_entry = defaultdict(list)
    for m in re.finditer(r"^\((\d+),(\d+),(-?[\d.e+-]+),(-?[\d.e+-]+),(-?[\d.e+-]+),", read(fname), re.M):
        by_entry[int(m.group(1))].append((int(m.group(2)), float(m.group(3)), float(m.group(4)), float(m.group(5))))
    for entry, pts in by_entry.items():
        if entry in FLYERS:
            continue
        for mp in ENTRY_MAPS.get(entry, ()):
            CHAINS[mp].append([p[1:] for p in sorted(pts)])

# Solo los tramos que pasan junto al suelo conocido de cada mapa (fuera: recorridos de otro mapa o en el aire)
for mp in list(CHAINS):
    near = Near(ground_spawns(mp))
    kept = []
    for chain in CHAINS[mp]:
        cur = []
        for p in chain:
            if near.ok(p):
                cur.append(p)
            else:
                if len(cur) > 1:
                    kept.append(cur)
                cur = []
        if len(cur) > 1:
            kept.append(cur)
    CHAINS[mp] = kept

TELE = {}
for m in re.finditer(r"\((\d+),'((?:[^'\\]|\\.)*)',(-?\d+),(-?[\d.e+-]+),(-?[\d.e+-]+),(-?[\d.e+-]+),(-?[\d.e+-]+)\)", read("areatrigger_teleport.sql")):
    TELE[int(m.group(1))] = (unescape(m.group(2)), int(m.group(3)), float(m.group(4)), float(m.group(5)), float(m.group(6)))
STARTS = defaultdict(list)  # mapa de instancia -> puntos de llegada al entrar
for tid, (name, mp, x, y, z) in TELE.items():
    STARTS[mp].append((x, y, z, name))


# ---------------------------------------------------------------------------
# Grafo caminable
# ---------------------------------------------------------------------------
def dist3(a, b):
    return math.sqrt((a[0] - b[0]) ** 2 + (a[1] - b[1]) ** 2 + (a[2] - b[2]) ** 2)


LINK = 30.0  # distancia máxima entre dos puntos que se unen sin más (yardas)


def walkable(a, b):
    """¿Se puede ir andando de a a b en línea recta? Poca pendiente (las rampas y escaleras de verdad
    las aportan las patrullas)."""
    dxy = math.hypot(a[0] - b[0], a[1] - b[1])
    dz = abs(a[2] - b[2])
    return dz <= 3.0 + 0.4 * dxy


class Graph:
    def __init__(self, points, chains=()):
        # quitar duplicados (grupos de enemigos casi en el mismo sitio)
        grid, pts = {}, []

        def add(p):
            key = (round(p[0] / 3), round(p[1] / 3), round(p[2] / 4))
            if key not in grid:
                grid[key] = len(pts)
                pts.append(p)
            return grid[key]

        for p in points:
            add(p)
        forced = []
        for chain in chains:
            ids = [add(p) for p in chain]
            for a, b in zip(ids, ids[1:]):
                if a != b and dist3(pts[a], pts[b]) <= 80:
                    forced.append((a, b))
        self.pts = pts
        self.adj = [[] for _ in pts]
        for a, b in forced:  # tramos que un PNJ recorre de verdad
            d = dist3(pts[a], pts[b])
            self.adj[a].append((b, d))
            self.adj[b].append((a, d))
        cell = LINK
        buckets = defaultdict(list)
        for i, p in enumerate(pts):
            buckets[(int(p[0] // cell), int(p[1] // cell))].append(i)
        for i, p in enumerate(pts):
            cx, cy = int(p[0] // cell), int(p[1] // cell)
            near = []
            for dx in (-1, 0, 1):
                for dy in (-1, 0, 1):
                    for j in buckets.get((cx + dx, cy + dy), ()):
                        if j != i:
                            d = dist3(p, pts[j])
                            if d <= LINK and walkable(p, pts[j]):
                                near.append((d, j))
            near.sort()
            for d, j in near[:10]:
                self.adj[i].append((j, d))
                self.adj[j].append((i, d))
        self._connect_components()

    def _components(self):
        comp = [-1] * len(self.pts)
        n = 0
        for s in range(len(self.pts)):
            if comp[s] >= 0:
                continue
            stack = [s]
            comp[s] = n
            while stack:
                u = stack.pop()
                for v, _ in self.adj[u]:
                    if comp[v] < 0:
                        comp[v] = n
                        stack.append(v)
            n += 1
        return comp, n

    def _connect_components(self):
        # zonas sin enemigos (pasillos vacíos): se unen las islas por su par de puntos más cercano,
        # con penalización para que solo se usen si no hay otra forma
        while True:
            comp, n = self._components()
            if n <= 1:
                return
            sizes = defaultdict(int)
            for c in comp:
                sizes[c] += 1
            main = max(sizes, key=lambda c: sizes[c])
            best = None
            for i, p in enumerate(self.pts):
                if comp[i] == main:
                    continue
                for j, q in enumerate(self.pts):
                    if comp[j] != main:
                        continue
                    d = dist3(p, q) + 2.5 * abs(p[2] - q[2])
                    if best is None or d < best[0]:
                        best = (d, i, j)
            _, i, j = best
            d = dist3(self.pts[i], self.pts[j]) * 1.6
            self.adj[i].append((j, d))
            self.adj[j].append((i, d))

    def add_point(self, p):
        """Punto clave (entrada o jefe) enganchado a sus vecinos más cercanos."""
        idx = len(self.pts)
        self.pts.append(p)
        self.adj.append([])
        cand = sorted((dist3(p, q), j) for j, q in enumerate(self.pts[:-1]))
        linked = 0
        for d, j in cand[:12]:
            if walkable(p, self.pts[j]) or linked == 0:
                self.adj[idx].append((j, d))
                self.adj[j].append((idx, d))
                linked += 1
                if linked >= 4:
                    break
        return idx

    def dijkstra(self, src):
        dist = [math.inf] * len(self.pts)
        prev = [-1] * len(self.pts)
        dist[src] = 0
        pq = [(0, src)]
        while pq:
            d, u = heapq.heappop(pq)
            if d > dist[u]:
                continue
            for v, w in self.adj[u]:
                nd = d + w
                if nd < dist[v]:
                    dist[v] = nd
                    prev[v] = u
                    heapq.heappush(pq, (nd, v))
        return dist, prev


def path_to(prev, dst):
    out = []
    while dst >= 0:
        out.append(dst)
        dst = prev[dst]
    return out[::-1]


def simplify(points, tol=4.0):
    """Douglas-Peucker en 3D: deja solo los giros."""
    if len(points) <= 2:
        return points

    def seg_dist(p, a, b):
        ab = [b[i] - a[i] for i in range(3)]
        ap = [p[i] - a[i] for i in range(3)]
        L = sum(c * c for c in ab)
        t = 0 if L == 0 else max(0, min(1, sum(ap[i] * ab[i] for i in range(3)) / L))
        proj = [a[i] + t * ab[i] for i in range(3)]
        return dist3(p, proj)

    imax, dmax = 0, 0
    for i in range(1, len(points) - 1):
        d = seg_dist(points[i], points[0], points[-1])
        if d > dmax:
            imax, dmax = i, d
    if dmax > tol:
        left = simplify(points[: imax + 1], tol)
        right = simplify(points[imax:], tol)
        return left[:-1] + right
    return [points[0], points[-1]]


# ---------------------------------------------------------------------------
# Rutas
# ---------------------------------------------------------------------------
def boss_position(name, mp, did=None):
    if (did, name) in MANUAL_POS:
        return MANUAL_POS[(did, name)]
    target = ALIASES.get(name, name)
    for nm in (target, name):
        for entry in BY_NAME.get(nm.lower(), []):
            sp = [s for s in SPAWNS[mp] if s[0] == entry]
            if sp:
                return sp[0][1:]
    return None


def boss_npcs(name, mp):
    """ID de PNJ cuya muerte cuenta como el jefe derrotado."""
    out = []
    for nm in KILL_NPCS.get(name, [name]):
        entries = BY_NAME.get(nm.lower(), [])
        here = [e for e in entries if any(sp[0] == e for sp in SPAWNS[mp])]
        for e in (here or entries):
            if e not in out:
                out.append(e)
    return sorted(out)


def best_order(keys, dmat, fixed_last):
    """Orden de visita más corto desde la entrada (0) con el último fijo. keys: índices 1..n."""
    rest = [k for k in keys if k != fixed_last]
    n = len(rest)
    if n == 0:
        return [fixed_last] if fixed_last else []
    if n > 12:  # demasiados: vecino más cercano
        order, cur, left = [], 0, set(rest)
        while left:
            nxt = min(left, key=lambda k: dmat[cur][k])
            order.append(nxt)
            left.remove(nxt)
            cur = nxt
        return order + ([fixed_last] if fixed_last else [])
    INF = math.inf
    dp = [[INF] * n for _ in range(1 << n)]
    par = [[-1] * n for _ in range(1 << n)]
    for i in range(n):
        dp[1 << i][i] = dmat[0][rest[i]]
    for mask in range(1 << n):
        for i in range(n):
            if not (mask >> i) & 1 or dp[mask][i] == INF:
                continue
            for j in range(n):
                if (mask >> j) & 1:
                    continue
                nm = mask | (1 << j)
                v = dp[mask][i] + dmat[rest[i]][rest[j]]
                if v < dp[nm][j]:
                    dp[nm][j] = v
                    par[nm][j] = i
    full = (1 << n) - 1
    best, bi = INF, 0
    for i in range(n):
        v = dp[full][i] + (dmat[rest[i]][fixed_last] if fixed_last else 0)
        if v < best:
            best, bi = v, i
    order, mask, i = [], full, bi
    while i >= 0:
        order.append(rest[i])
        pi = par[mask][i]
        mask ^= 1 << i
        i = pi
    order.reverse()
    return order + ([fixed_last] if fixed_last else [])


DEBUG = {}


def build_wing(did, mp, bosses):
    """bosses: [(nombre, raro)] en el orden de la guía. Devuelve start, order, legs, missing."""
    g = Graph(ground_spawns(mp), CHAINS.get(mp, ()))
    pos = {}
    missing = []
    for name, rare in bosses:
        p = boss_position(name, mp, did)
        if p:
            pos[name] = g.add_point(p)
        else:
            missing.append(name)
    if not pos:
        return None
    # punto de entrada: el fijado o la llegada al entrar más cercana (por el grafo) a los jefes del ala
    best = None
    cands = STARTS.get(mp, [])
    if did in START_TRIGGER and START_TRIGGER[did] in TELE:
        t = TELE[START_TRIGGER[did]]
        cands = [(t[2], t[3], t[4], t[0])]
    for x, y, z, tname in cands:
        si = g.add_point((x, y, z))
        dist, _ = g.dijkstra(si)
        d = min(dist[i] for i in pos.values())
        if best is None or d < best[0]:
            best = (d, si, (x, y, z), tname)
    if best is None:
        return None
    start_idx = best[1]
    keys = [start_idx] + [pos[n] for n, _ in bosses if n in pos]
    names_by_key = {pos[n]: n for n in pos}
    dists, prevs = {}, {}
    for k in keys:
        dists[k], prevs[k] = g.dijkstra(k)
    # matriz de distancias entre puntos clave (0 = entrada)
    idx = {k: i for i, k in enumerate(keys)}
    dmat = [[dists[a][b] for b in keys] for a in keys]
    main = [n for n, rare in bosses if not rare and n in pos]
    rares = [n for n, rare in bosses if rare and n in pos]
    order = main[:]
    suggestion = None
    if len(main) > 2 and did not in FIXED_ORDER:
        o = best_order([idx[pos[n]] for n in main], dmat, idx[pos[main[-1]]])
        alt = [names_by_key[keys[i]] for i in o]

        def cost(seq):
            ks = [0] + [idx[pos[n]] for n in seq]
            return sum(dmat[a][b] for a, b in zip(ks, ks[1:]))
        if alt != main and cost(alt) < cost(main) * 0.9:
            suggestion = (alt, cost(main), cost(alt))
    # raros: donde menos alargan el camino (nunca después del jefe final)
    for r in rares:
        rk = idx[pos[r]]
        bestc = None
        for i in range(len(order)):
            a = 0 if i == 0 else idx[pos[order[i - 1]]]
            b = idx[pos[order[i]]]
            c = dmat[a][rk] + dmat[rk][b] - dmat[a][b]
            if bestc is None or c < bestc[0]:
                bestc = (c, i)
        order.insert(bestc[1] if bestc else len(order), r)
    legs = {}
    prev_key = start_idx
    total = 0
    for n in order:
        k = pos[n]
        node_path = path_to(prevs[prev_key], k)
        pts = simplify([g.pts[i] for i in node_path])
        length = sum(dist3(pts[i], pts[i + 1]) for i in range(len(pts) - 1))
        total += length
        legs[n] = (pts, length)
        prev_key = k
    DEBUG[(did, mp, tuple(n for n, _ in bosses))] = (g.pts[:], {n: g.pts[pos[n]] for n in pos})
    return {"start": best[2], "startName": best[3], "order": order, "legs": legs, "missing": missing, "total": total,
            "curated": [n for n, _ in bosses], "suggestion": suggestion}


def fmt(v):
    return str(int(round(v)))


def lua_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


# ---------------------------------------------------------------------------
# Generación
# ---------------------------------------------------------------------------
by_dungeon = defaultdict(lambda: defaultdict(list))
maps = {}
for did, wing, _, name, rare, mp, _ in boss_rows:
    by_dungeon[did][int(wing)].append((name, rare == "1"))  # los opcionales ("2") siguen en su sitio
    maps[did] = int(mp)

out = []
out.append("-- DungeonGuide - Data/Geo.lua (generado por tools/build_dungeon_geo.py; no editar a mano)")
out.append("-- Entradas y rutas de las mazmorras para clientes sin Diario de encuentros (Classic Era y Forever).")
out.append("-- Coordenadas del mundo como las de UnitPosition(): x hacia el norte, y hacia el oeste, en yardas.")
out.append("--   entrances = { { c = continente (0 Reinos del Este, 1 Kalimdor), x, y, wing (nil = todas), label } }")
out.append("--   wings[n] = { start = { x, y, z }, order = { jefes por orden }, legs = { [jefe] = \"len x1 y1 z1 x2 ...\" } }")
out.append("--   (los tramos van como texto para ocupar menos memoria; Nav.LegPoints los lee)")
out.append("local _, TS = ...; local ns = TS.DG")
out.append("ns.Geo = {")
report = []
for did in by_dungeon:
    mp = maps[did]
    if mp <= 0:
        continue  # mazmorras nuevas de Forever: sin datos del mundo
    ent = []
    for tid, wing, label in EXITS.get(did, []):
        t = TELE.get(tid)
        if t and t[1] in (0, 1):
            ent.append((t[1], t[2], t[3], wing, label))
    wings_out = {}
    for wing, bosses in sorted(by_dungeon[did].items()):
        if mp <= 0 or not SPAWNS.get(mp):
            continue
        res = build_wing(did, mp, bosses)
        if res:
            wings_out[wing] = res
            report.append((did, wing, res))
    out.append(f"\t{did} = {{ map = {mp},")
    npcs = []
    for wing, bosses in sorted(by_dungeon[did].items()):
        for name, _ in bosses:
            ids = boss_npcs(name, mp) if mp > 0 else []
            if ids and name not in [n for n, _ in npcs]:
                npcs.append((name, ids))
    if npcs:
        out.append("\t\tnpcs = {")
        for name, ids in npcs:
            out.append(f"\t\t\t[{lua_str(name)}] = {{ {', '.join(str(i) for i in ids)} }},")
        out.append("\t\t},")
    if ent:
        out.append("\t\tentrances = {")
        for c, x, y, wing, label in ent:
            w = f", wing = {wing}" if wing else ""
            out.append(f"\t\t\t{{ c = {c}, x = {x:.1f}, y = {y:.1f}{w}, label = {lua_str(label)} }},")
        out.append("\t\t},")
    if wings_out:
        out.append("\t\twings = {")
        for wing, res in sorted(wings_out.items()):
            sx, sy, sz = res["start"]
            out.append(f"\t\t\t[{wing}] = {{ start = {{ {fmt(sx)}, {fmt(sy)}, {fmt(sz)} }}, total = {fmt(res['total'])},")
            out.append("\t\t\t\torder = { " + ", ".join(lua_str(n) for n in res["order"]) + " },")
            out.append("\t\t\t\tlegs = {")
            for n in res["order"]:
                pts, length = res["legs"][n]
                flat = " ".join(f"{fmt(p[0])} {fmt(p[1])} {fmt(p[2])}" for p in pts)
                out.append(f"\t\t\t\t\t[{lua_str(n)}] = \"{fmt(length)} {flat}\",")
            out.append("\t\t\t\t},")
            out.append("\t\t\t},")
        out.append("\t\t},")
    out.append("\t},")
out.append("}")
with open(OUT, "w", encoding="utf-8") as f:
    f.write("\n".join(out) + "\n")

if len(sys.argv) > 4:  # dibujar para revisar: <carpeta de imágenes>
    from PIL import Image, ImageDraw
    import os
    os.makedirs(sys.argv[4], exist_ok=True)
    for (did, mp, key), (pts, bpos) in DEBUG.items():
        res = next(r for d, w, r in report if d == did and tuple(r["curated"]) == key)
        xs = [p[0] for p in pts]; ys = [p[1] for p in pts]
        minx, maxx, miny, maxy = min(xs), max(xs), min(ys), max(ys)
        W = 900
        sc = (W - 40) / max(maxx - minx, maxy - miny, 1)
        H = int((maxx - minx) * sc) + 40
        Wd = int((maxy - miny) * sc) + 40
        im = Image.new("RGB", (Wd, H), (16, 18, 24))
        d = ImageDraw.Draw(im)
        def P(p): return (20 + (maxy - p[1]) * sc, 20 + (maxx - p[0]) * sc)
        for p in pts:
            c = int(max(60, min(200, 130 + p[2] - (sum(z[2] for z in pts) / len(pts)))))
            x, y = P(p); d.ellipse([x - 1.5, y - 1.5, x + 1.5, y + 1.5], fill=(c, c, c))
        cols = [(232, 181, 33), (90, 200, 255), (120, 230, 120), (255, 120, 120), (200, 140, 255), (255, 200, 120)]
        prev = None
        for i, n in enumerate(res["order"]):
            leg = res["legs"][n][0]
            col = cols[i % len(cols)]
            for a, b in zip(leg, leg[1:]):
                d.line([P(a), P(b)], fill=col, width=3)
            x, y = P(bpos[n]); d.ellipse([x - 6, y - 6, x + 6, y + 6], outline=col, width=2)
            d.text((x + 8, y - 6), f"{i + 1} {n}", fill=(255, 255, 255))
        sx, sy = P(res["start"]); d.rectangle([sx - 6, sy - 6, sx + 6, sy + 6], outline=(255, 255, 255), width=2)
        d.text((sx + 8, sy - 6), "ENTRADA", fill=(255, 255, 255))
        im.save(os.path.join(sys.argv[4], f"{did}_{key[0][:8].replace(' ', '_')}.png"))

for did, wing, res in report:
    changed = [n for n in res["order"]] != [n for n in res["curated"] if n in res["order"]]
    print(f"{did}[{wing}] total={res['total']:.0f}y start='{res['startName']}' {'ORDEN NUEVO' if changed else ''}", file=sys.stderr)
    print("   " + " > ".join(res["order"]), file=sys.stderr)
    if res["missing"]:
        print("   sin posición: " + ", ".join(res["missing"]), file=sys.stderr)
    if res["suggestion"]:
        alt, c0, c1 = res["suggestion"]
        print(f"   (el grafo sugiere {c1:.0f}y en vez de {c0:.0f}y: " + " > ".join(alt) + ")", file=sys.stderr)
