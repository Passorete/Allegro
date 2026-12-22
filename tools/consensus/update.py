#!/usr/bin/env python3
"""Consenso de fuentes para WoW Forever: pesos de estadisticas, builds de talentos y puntos de legado.

Lee lo que publica cada fuente y guarda solo HECHOS (orden de estadisticas, talentos y rangos de cada build,
ventajas de legado de cada build) con su enlace y fecha. Nunca copia texto de las guias.

Fuentes que se pueden leer desde la nube (diciembre de 2026):
  - Method (www.method.gg): orden de estadisticas con empates (=), builds de talentos de 27 especializaciones
    (cadena de exportacion + orden de subida) y builds de legado por objetivo.
  - ForeverDB (foreverdb.net): orden de estadisticas y builds recomendadas por nivel. Sus datos exigen un enlace
    visible a ForeverDB alli donde se muestran (el addon lo ensena en la fuente).
  - MythicSim: sus pesos numericos los guarda tools/mythicsim/update.py (GearAdvisor/Data/SimWeights.lua); aqui
    solo se toma el reparto de su build de referencia (p. ej. 17/31/3) como opinion de talentos.
  - Wowhead (www.wowhead.com) es la fuente PRINCIPAL (1.5.2): cuenta doble frente a cada una de las demas. Bloquea a
    los programas (403) y su robots.txt no admite a los de IA, asi que este script NO la descarga: sus datos se
    apuntan a mano, desde lo que Arturo pase, en tools/consensus/wowhead.json. Sin ese archivo no cuenta. Formato
    (cada parte es opcional; order usa > y = como la guia):
      {"MAGE_FROST": {"stats": {"order": "Spell Hit (17%) > Spell Power > Crit = Haste", "url": "...", "date": "AAAA-MM-DD"},
                      "talents": {"url": "...", "date": "...", "builds": [{"name": "Raid", "ranks": {"Frostbite": 3}}]}}}
Los arboles de talentos (nombre, rango maximo, fila) salen de ForeverDB, que los saca del cliente y va al dia, y el
nodo del cliente y la columna, de los datos de la calculadora de Method (puede ir algun parche por detras).

El consenso de PESOS lo calcula el addon al cargar (GearAdvisor/Data/Weights.lua) con los ordenes que se guardan
aqui; el de TALENTOS y el de LEGADO se calculan aqui y se guardan hechos.

Uso: python3 tools/consensus/update.py [--repo .] [--report /tmp/consenso.md] [--cache /tmp/consenso-cache]
     python3 tools/consensus/update.py --check-network   (solo comprueba que se leen las fuentes; 3 = alguna no)
Salida: 0 = ok, 2 = alguna fuente fallo (se conserva su dato anterior).
Escribe GearAdvisor/Data/Consensus.lua y tools/consensus/snapshot.json.
"""
import argparse, datetime, html, json, os, re, statistics, sys, time, urllib.request

UA = ("Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
      "(KHTML, like Gecko) Chrome/131.0 Safari/537.36")
METHOD = "https://www.method.gg"
FDB = "https://foreverdb.net"
WOWHEAD_FILE = "tools/consensus/wowhead.json"
WEIGHT = {"wowhead": 2}  # la fuente principal cuenta doble (igual en GearAdvisor/Data/Weights.lua)
OUT_LUA = "GearAdvisor/Data/Consensus.lua"
SNAPSHOT = "tools/consensus/snapshot.json"
B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
DELAY = 0.8
CACHE = None

# Especializacion de Allegro -> (clase, guia de Method, pagina de ForeverDB, arbol de ForeverDB, filtro)
# El filtro separa las builds del arbol Feral de ForeverDB en felino (dano) y oso (tanque).
SPECS = {
    "WARRIOR_ARMS": ("warrior", "arms-warrior", "Warrior/arms", "Arms", None),
    "WARRIOR_FURY": ("warrior", "fury-warrior", "Warrior/fury", "Fury", None),
    "WARRIOR_PROTECTION": ("warrior", "protection-warrior", "Warrior/protection", "Protection", None),
    "PALADIN_HOLY": ("paladin", "holy-paladin", "Paladin/holy", "Holy", None),
    "PALADIN_PROTECTION": ("paladin", "protection-paladin", "Paladin/protection", "Protection", None),
    "PALADIN_RETRIBUTION": ("paladin", "retribution-paladin", "Paladin/retribution", "Retribution", None),
    "HUNTER_BEASTMASTERY": ("hunter", "beast-mastery-hunter", "Hunter/beast-mastery", "Beast Mastery", None),
    "HUNTER_MARKSMANSHIP": ("hunter", "marksmanship-hunter", "Hunter/marksmanship", "Marksmanship", None),
    "HUNTER_SURVIVAL": ("hunter", "survival-hunter", "Hunter/survival", "Survival", None),
    "ROGUE_ASSASSINATION": ("rogue", "assassination-rogue", "Rogue/assassination", "Assassination", None),
    "ROGUE_COMBAT": ("rogue", "combat-rogue", "Rogue/combat", "Combat", None),
    "ROGUE_SUBTLETY": ("rogue", "subtlety-rogue", "Rogue/subtlety", "Subtlety", None),
    "PRIEST_DISCIPLINE": ("priest", None, "Priest/discipline", "Discipline", None),
    "PRIEST_HOLY": ("priest", "holy-priest", "Priest/holy", "Holy", None),
    "PRIEST_SHADOW": ("priest", "shadow-priest", "Priest/shadow", "Shadow", None),
    "SHAMAN_ELEMENTAL": ("shaman", "elemental-shaman", "Shaman/elemental", "Elemental", None),
    "SHAMAN_ENHANCEMENT": ("shaman", "enhancement-shaman", "Shaman/enhancement", "Enhancement", None),
    "SHAMAN_RESTORATION": ("shaman", "restoration-shaman", "Shaman/restoration", "Restoration", None),
    "MAGE_ARCANE": ("mage", "arcane-mage", "Mage/arcane", "Arcane", None),
    "MAGE_FIRE": ("mage", "fire-mage", "Mage/fire", "Fire", None),
    "MAGE_FROST": ("mage", "frost-mage", "Mage/frost", "Frost", None),
    "WARLOCK_AFFLICTION": ("warlock", "affliction-warlock", "Warlock/affliction", "Affliction", None),
    "WARLOCK_DEMONOLOGY": ("warlock", "demonology-warlock", "Warlock/demonology", "Demonology", None),
    "WARLOCK_DESTRUCTION": ("warlock", "destruction-warlock", "Warlock/destruction", "Destruction", None),
    "DRUID_BALANCE": ("druid", "balance-druid", "Druid/balance", "Balance", None),
    "DRUID_FERAL": ("druid", "feral-dps-druid", None, "Feral Combat", "cat"),
    "DRUID_GUARDIAN": ("druid", "feral-tank-druid", "Druid/feral", "Feral Combat", "bear"),
    "DRUID_RESTORATION": ("druid", "restoration-druid", "Druid/restoration", "Restoration", None),
}
# Pagina de estadisticas de MythicSim de cada especializacion de dano (para enlazarla)
MYTHICSIM = "https://mythicsim.com/wow-forever/stat-priority/"

# Nombre de la estadistica en las guias -> clave de Allegro. None = no entra en el consenso de pesos:
# golpe, pericia y Defensa tienen tope (Allegro los trata aparte), y el DPS del arma, la armadura, la penetracion
# de hechizos, la esquiva, la parada y el bloqueo no tienen una conversion a puntos segura.
STAT_NAMES = [
    (r"^(spell )?hit", None), (r"^expertise", None), (r"^defen[cs]e", None), (r"weapon (dps|damage)", None),
    (r"^armor$", None), (r"spell (piercing|penetration)", None), (r"^dodge", None), (r"^parry", None),
    (r"shield block|^block chance|^block$", None),
    (r"^block value", "BLOCKVALUE"),
    (r"^healing( power)?$", "HEAL"),
    (r"^(spell (power|damage))$", "SP"),
    (r"^arcane( spell)? damage", "ARCANE"), (r"^fire( spell)? damage", "FIRE"), (r"^frost( spell)? damage", "FROST"),
    (r"^shadow( spell)? damage", "SHADOW"), (r"^nature( spell)? damage", "NATURE"), (r"^holy( spell)? damage", "HOLY"),
    # (1.4.5) Method pone a veces «Spell Critical Strike» o «Spell Haste»: en Forever el indice es el mismo
    (r"^(spell )?crit", "CRITPCT"), (r"^(spell )?haste", "HASTEPCT"),
    (r"^intellect", "INT"), (r"^spirit", "SPI"), (r"^stamina", "STA"), (r"^strength", "STR"), (r"^agility", "AGI"),
    (r"^mana per 5|^mp5", "MP5"), (r"^ranged attack power", "RAP"), (r"^attack power", "AP"),
]


# ---------------------------------------------------------------- red
def fetch(url, tries=3):
    if CACHE:
        path = os.path.join(CACHE, re.sub(r"[^A-Za-z0-9._-]+", "_", url)[-180:])
        if os.path.exists(path):
            return open(path, encoding="utf-8").read()
    last = None
    for i in range(tries):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": UA, "Accept-Language": "en-US,en;q=0.9"})
            with urllib.request.urlopen(req, timeout=30) as r:
                data = r.read().decode("utf-8", "replace")
            time.sleep(DELAY)
            if CACHE:
                os.makedirs(CACHE, exist_ok=True)
                open(path, "w", encoding="utf-8").write(data)
            return data
        except Exception as e:  # noqa
            last = e
            time.sleep(DELAY * (i + 2))
    raise RuntimeError(f"{url}: {last}")


def text(s):
    return re.sub(r"\s+", " ", html.unescape(re.sub(r"<[^>]+>", " ", s or ""))).strip()


# ---------------------------------------------------------------- comprobar la red
PROBES = [("ForeverDB", FDB + "/"), ("Method", METHOD + "/wow-forever"),
          ("MythicSim", "https://mythicsim.com/wow-forever/stat-priority"),
          ("Blizzard", "https://us.version.battle.net/v2/products/wowf/versions")]


def check_network():
    bad = 0
    for name, url in PROBES:
        try:
            fetch(url, tries=1)
            print(f"- {name}: OK")
        except Exception as e:  # noqa
            bad += 1
            print(f"- {name}: BLOQUEADO o caido ({e})")
    print(f"- Wowhead: no se descarga (bloquea a los programas); se lee {WOWHEAD_FILE} si existe")
    return 3 if bad else 0


# ---------------------------------------------------------------- arboles de talentos (ForeverDB + Method)
_trees = {}


def class_page(cls):
    path = next(p for c, _, p, _, _ in SPECS.values() if c == cls and p)
    return f"{FDB}/class/{path}?ht=talents"


def talent_tree(cls):
    """Los tres arboles de la clase: [{name, talents: [{name, nodeId, max, row, col, req, spell}]}] (orden de la rejilla,
    que es tambien el de los codigos de build de ForeverDB)."""
    if cls not in _trees:
        page = fetch(class_page(cls))
        nodes = {n["spell"]: n for n in method_talent_data()[cls] if n["spell"]}
        trees = []
        for name, body in re.findall(r"<h2>([^<]+) talents</h2>\s*<ul[^>]*>(.*?)</ul>", page, flags=re.S):
            ts = []
            for item in re.findall(r"<li>(Tier \d+:.*?)</li>", body, flags=re.S):
                m = re.match(r'Tier (\d+): <a href="/spell/(\d+)">(.*?)</a>.*?\((\d+) ranks?, level (\d+)\+\)', item, flags=re.S)
                if not m:
                    raise RuntimeError(f"ForeverDB {cls}: talento que no se entiende: {text(item)[:80]}")
                row, spell, node = int(m.group(1)) - 1, int(m.group(2)), nodes.get(int(m.group(2)))
                col = node["col"] if node else sum(1 for t in ts if t["row"] == row)
                ts.append({"name": text(m.group(3)), "nodeId": node["id"] if node else None, "max": int(m.group(4)),
                           "row": row, "col": col, "req": int(m.group(5)) - 10, "spell": spell})
            trees.append({"name": text(name), "talents": ts})
        if len(trees) != 3 or any(len(t["talents"]) < 10 for t in trees):
            raise RuntimeError(f"ForeverDB {cls}: arboles incompletos {[(t['name'], len(t['talents'])) for t in trees]}")
        _trees[cls] = trees
    return _trees[cls]


def check_build(cls, ranks):
    """Comprueba una build (nombre -> rango) contra el arbol: rango maximo y puntos por fila. Devuelve (puntos, fallos)."""
    trees, errs, points = talent_tree(cls), [], []
    for tree in trees:
        total = 0
        for t in tree["talents"]:
            r = ranks.get(t["name"], 0)
            if r > t["max"]:
                errs.append(f"{t['name']} {r}/{t['max']}")
            total += r
        # Forever usa el sistema de rasgos del cliente: un talento pide N puntos gastados en su arbol (no solo en las
        # filas de arriba), como comprueba la calculadora de Method
        for t in tree["talents"]:
            r = ranks.get(t["name"], 0)
            if r > 0 and total - r < t["req"]:
                errs.append(f"{t['name']} sin los {t['req']} puntos del arbol")
        points.append(total)
    if sum(points) > 51:
        errs.append(f"{sum(points)} puntos")
    return points, errs


# ---------------------------------------------------------------- Method
_method_data = {}


def method_talent_data():
    """Nodos de talentos de Method (los del cliente), por clase: lista ordenada por id como la usa su calculadora."""
    if not _method_data:
        page = fetch(f"{METHOD}/wow-forever/talent-calculator")
        m = re.search(r'ForeverTalents\.min\.js\?version=([^"&]+)', page)
        if not m:
            raise RuntimeError("Method: no se encuentra la version de la calculadora de talentos")
        d = json.loads(fetch(f"{METHOD}/dfc/ForeverTalentsData-{m.group(1)}.json"))
        for cls, info in d["classes"].items():
            nodes = []
            for tab in info["tabs"]:
                tree = d.get(str(tab["treeID"])) or {}
                mine = [(int(nid), n) for nid, n in tree.items()
                        if str(n.get("curFlag")) == str(tab["curFlag"]) and (n.get("spells") or n.get("rankDetails"))]
                x0 = min([n.get("x") or 0 for _, n in mine] or [0])
                for nid, n in mine:  # la rejilla del cliente va de 600 en 600
                    nodes.append({"id": nid, "max": n.get("maxRank") or 1, "type": n.get("type"),
                                  "col": round(((n.get("x") or 0) - x0) / 600),
                                  "spell": (n.get("spells") or [{}])[0].get("spellID")})
            nodes.sort(key=lambda n: n["id"])
            _method_data[cls.lower()] = nodes
        _method_data["_version"] = m.group(1)
    return _method_data


class Bits:
    def __init__(self, s):
        self.v = [B64.index(c) for c in s]
        self.i = 0  # bit

    def take(self, n):
        out = 0
        for k in range(n):
            ch, b = divmod(self.i, 6)
            if ch >= len(self.v):
                raise ValueError("cadena corta")
            out |= ((self.v[ch] >> b) & 1) << k
            self.i += 1
        return out


def decode_method_export(s, nodes):
    """Cadena de exportacion de Method (formato del cliente): nodo -> rango."""
    b = Bits(s)
    b.take(8); b.take(16)
    for _ in range(16):
        b.take(8)
    ranks = {}
    for n in nodes:
        if b.take(1):
            b.take(1)  # comprado
            rank = b.take(6) if b.take(1) else n["max"]
            if b.take(1):
                b.take(2)
            ranks[n["id"]] = rank
    return ranks


def method_stats(slug):
    page = fetch(f"{METHOD}/wow-forever/class-guides/{slug}")
    i = page.find('class="stat-priority-text"')
    if i < 0:
        return None
    seg = page[i:page.find("</div>", i)]
    tiers, raw, joiner = [], [], ">"
    for kind, body in re.findall(r'<span class="stat-priority-(entry|operator)">(.*?)(?=<span class="stat-priority-(?:entry|operator)">|$)', seg, flags=re.S):
        if kind == "operator":
            joiner = text(body) or ">"
            raw.append(joiner)
            continue
        name = text(re.sub(r'<span class="stat-priority-subtext">.*?</span>', "", body, flags=re.S))
        sub = re.search(r'<span class="stat-priority-subtext">(.*?)</span>', body, flags=re.S)
        raw.append(name + (f" ({text(sub.group(1))})" if sub else ""))
        if tiers and joiner == "=":
            tiers[-1].append(name)
        else:
            tiers.append([name])
        joiner = ">"
    upd = re.search(r'guide-update-date">\s*<strong>[^<]*</strong>\s*([^<]+)<', page)
    return {"tiers": tiers, "raw": " ".join(raw), "date": parse_date(upd.group(1)) if upd else None,
            "url": f"{METHOD}/wow-forever/class-guides/{slug}"}


def method_builds(cls, slug):
    page = fetch(f"{METHOD}/wow-forever/class-guides/{slug}/talents")
    nodes = method_talent_data()[cls]
    by_node = {t["nodeId"]: (ti, t) for ti, tree in enumerate(talent_tree(cls)) for t in tree["talents"]}
    builds, seen, errs, nts = [], set(), [], []
    for m in re.finditer(r'<div\s+class="([^"]*)"\s+data-talent="([^"]*)"', page):
        if "legacy" in m.group(1):
            continue
        code = m.group(2)
        exp, _, order = code.partition(";")
        if exp in seen:
            continue
        seen.add(exp)
        heads = re.findall(r"<h[2-5][^>]*>(.*?)</h[2-5]>", page[max(0, m.start() - 4000):m.start()], flags=re.S)
        name = text(heads[-1]) if heads else "Build"
        try:
            raw = decode_method_export(exp, nodes)
        except Exception as e:  # noqa
            errs.append(f"{slug}: {e}")
            continue
        ranks, unknown = {}, []
        for nid, r in raw.items():
            if nid in by_node:
                ranks[by_node[nid][1]["name"]] = r
            else:
                unknown.append(nid)
        points, bad = check_build(cls, ranks)
        if unknown:
            bad.append(f"nodos desconocidos {unknown}")
        if bad or sum(points) > 51:
            errs.append(f"{slug} «{name}»: {sum(points)} puntos {bad}")
            continue
        if sum(points) < 51:  # build a medias (de subir de nivel): no cuenta para el consenso del 60
            nts.append(f"method {slug} «{name}»: {sum(points)} puntos, no es de nivel 60 (no cuenta)")
            continue
        builds.append({"name": re.sub(r"\s*Talent Build$", "", name), "points": points, "ranks": ranks})
    return {"url": f"{METHOD}/wow-forever/class-guides/{slug}/talents", "builds": builds,
            "date": (method_stats(slug) or {}).get("date")}, errs, nts


# ---------------------------------------------------------------- ForeverDB
def fdb_stats(path):
    page = fetch(f"{FDB}/class/{path}")
    # Desde el 16 dic 2026 los sanadores traen un <p> con el modelo antes de la lista y cada punto es
    # "<b>Nombre</b>: explicacion": solo se guarda el nombre (hechos, no su texto)
    m = re.search(r"<h2>Stat priority</h2>\s*(?:<p>(?:(?!<h2).)*?</p>\s*)*<ol>(.*?)</ol>", page, flags=re.S)
    if not m:
        return None
    items = []
    for x in re.findall(r"<li>(.*?)</li>", m.group(1), flags=re.S):
        b = re.match(r"\s*<b>(.*?)</b>", x, flags=re.S)
        items.append(text(b.group(1)) if b else re.split(r"\s*:\s", text(x), maxsplit=1)[0].strip())
    return {"tiers": [[x] for x in items], "raw": " > ".join(items), "url": f"{FDB}/class/{path}"}


_fdb_class_pages = {}


def fdb_builds(cls, tree_name, flt):
    """Builds de nivel 60 de ForeverDB para un arbol (las recomendadas de la pagina de talentos de la clase)."""
    if cls not in _fdb_class_pages:
        path = next(p for c, _, p, _, _ in SPECS.values() if c == cls and p)
        _fdb_class_pages[cls] = fetch(f"{FDB}/class/{path}?ht=talents")
    page = _fdb_class_pages[cls]
    trees = talent_tree(cls)
    out, errs = [], []
    for href, name, lvl in re.findall(r'<li><a href="([^"]+)">([^<]+)</a>\s*\(level (\d+)\)</li>', page):
        name, href = html.unescape(name), html.unescape(href)
        if int(lvl) != 60 or not name.startswith(tree_name + ":"):
            continue
        low = name.lower()
        if flt == "cat" and ("bear" in low or "tank" in low) and "cat" not in low:
            continue
        if flt == "bear" and not ("bear" in low or "tank" in low):
            continue
        if "pvp" in low:  # JcJ nunca entra en el consenso (endgame_builds): no se valida ni da fallos
            continue
        code = re.search(r"[?&]t=[^.&]*\.([0-9-]+)", href)
        if not code:
            continue
        ranks = {}
        for ti, part in enumerate(code.group(1).split("-")[:3]):
            for j, ch in enumerate(part):
                if ch != "0" and j < len(trees[ti]["talents"]):
                    ranks[trees[ti]["talents"][j]["name"]] = int(ch)
        points, bad = check_build(cls, ranks)
        if sum(points) != 51 or bad:
            errs.append(f"ForeverDB {cls} «{name}»: {sum(points)} puntos {bad}")
            continue
        out.append({"name": name.split(":", 1)[1].strip(), "points": points, "ranks": ranks})
    url = f"{FDB}/class/{next(p for c, _, p, _, _ in SPECS.values() if c == cls and p)}?ht=talents"
    return {"url": url, "builds": out}, errs


_fdb_es = {}


def fdb_spanish(cls):
    """Nombres de los talentos en el cliente en espanol (ForeverDB), por hechizo del rango 1."""
    if cls not in _fdb_es:
        path = next(p for c, _, p, _, _ in SPECS.values() if c == cls and p)
        page = fetch(f"{FDB}/es/class/{path}?ht=talents")
        _fdb_es[cls] = {int(i): text(n) for i, n in re.findall(r'<a href="/es/spell/(\d+)"><b>(.*?)</b></a>', page)}
    return _fdb_es[cls]


# ---------------------------------------------------------------- MythicSim (reparto de su build de referencia)
def mythicsim_splits(repo):
    path = os.path.join(repo, "GearAdvisor/Data/SimWeights.lua")
    out = {}
    if not os.path.exists(path):
        return out, None
    src = open(path, encoding="utf-8").read()
    date = re.search(r'date = "([0-9-]+)"', src)
    for spec, build in re.findall(r'^\s*([A-Z_]+) = \{ ref = "[A-Z]+", build = "([^"]+)"', src, flags=re.M):
        m = re.search(r"(\d+)/(\d+)/(\d+)", build)
        if m:
            out[spec] = {"points": [int(m.group(i)) for i in (1, 2, 3)], "name": build}
    return out, date.group(1) if date else None


# ---------------------------------------------------------------- Wowhead (fuente principal, apuntada a mano)
def wowhead_data(repo):
    path = os.path.join(repo, WOWHEAD_FILE)
    if not os.path.exists(path):
        return {}
    data = json.load(open(path, encoding="utf-8"))
    bad = [k for k in data if k not in SPECS]
    if bad:
        raise ValueError(f"{WOWHEAD_FILE}: especializaciones desconocidas {bad}")
    return data


def wowhead_stats(wh, spec):
    """Orden de estadisticas de Wowhead en gradas, como method_stats."""
    e = (wh.get(spec) or {}).get("stats")
    if not e:
        return None
    tiers = [[x.strip() for x in tier.split("=") if x.strip()] for tier in re.split(r">+", e["order"])]
    return {"tiers": [t for t in tiers if t], "raw": e["order"], "date": e["date"], "url": e["url"]}


def wowhead_builds(wh, spec):
    """Builds de nivel 60 de Wowhead, comprobadas contra el arbol, como method_builds."""
    e = (wh.get(spec) or {}).get("talents") or {}
    names = {t["name"] for tree in talent_tree(SPECS[spec][0]) for t in tree["talents"]}
    out, errs = [], []
    for b in e.get("builds") or []:
        points, bad = check_build(SPECS[spec][0], b["ranks"])
        bad += [f"talento desconocido {n}" for n in b["ranks"] if n not in names]
        if bad or sum(points) != 51:
            errs.append(f"wowhead {spec} «{b['name']}»: {sum(points)} puntos {bad}")
            continue
        out.append({"name": b["name"], "points": points, "ranks": b["ranks"]})
    return {"url": e.get("url"), "date": e.get("date"), "builds": out}, errs


# ---------------------------------------------------------------- legado
LEGACY_GOALS = {  # objetivo de Allegro -> (palabras del titulo de la build, palabras que la descartan)
    "LEVELING": (["leveling"], ["profession", "reputation", "pvp", "gather"]),  # solo subir
    "ENDGAME": (["dungeon", "raid"], ["pvp"]),  # mazmorras y banda al 60
    "PROFESSIONS": (["profession", "gathering"], ["leveling"]),  # profesiones y recoleccion al 60
    "PVP": (["battleground", "pvp"], ["open world"]),  # campos de batalla
}


def legacy():
    page = fetch(f"{METHOD}/wow-forever/the-best-way-to-spend-your-legacy-points-in-wow-forever-best-legacy-talent-builds")
    m = re.search(r'ForeverLegacy\.min\.js\?version=([^"&]+)', page)
    data = json.loads(fetch(f"{METHOD}/dfc/ForeverLegacyData-{m.group(1) if m else '1.60.1'}.json"))
    lines = {int(k): [int(x) for x in v] for k, v in (data.get("lines") or {}).items()}
    pre = {}
    for a, outs in lines.items():
        for b in outs:
            pre[b] = a
    nodes, trees = [], []
    for ti, tid in enumerate(sorted(k for k in data if k.isdigit())):
        tree = data[tid]
        trees.append(tree.get("name"))
        for nid, n in tree["nodes"].items():
            if not n.get("spells"):
                continue
            req = max([c.get("required", 0) for c in n.get("conditions") or [] if c.get("condType") == 0] or [0])
            nodes.append({"id": int(nid), "tree": ti + 1, "max": n.get("maxRank") or 1, "gate": req,
                          "spell": n["spells"][0]["spellID"], "y": n.get("y"), "x": n.get("x")})
    nodes.sort(key=lambda n: n["id"])
    # nombres: enlaces de Wowhead de la guia de Method y, si falta alguno, la pagina del hechizo en ForeverDB
    names = {int(i): s.replace("-", " ") for i, s in re.findall(r"wowhead\.com/forever/spell=(\d+)/([a-z0-9-]+)", page)}
    for n in nodes:
        if n["spell"] not in names:
            try:
                t = fetch(f"{FDB}/spell/{n['spell']}")
                h = re.search(r"<h1[^>]*>(.*?)</h1>", t, flags=re.S)
                names[n["spell"]] = text(h.group(1)) if h else str(n["spell"])
            except Exception:  # noqa
                names[n["spell"]] = str(n["spell"])
    fdb = fetch(f"{FDB}/legacy")
    fdb_names = [(html.unescape(a).strip(), r) for a, r in re.findall(r"<li>\s*<b>([^<]+)</b>\s*\((\d+) ranks?", fdb)]
    canon = {re.sub(r"[^a-z]", "", a.lower()): a for a, _ in fdb_names}
    for n in nodes:
        raw = names.get(n["spell"], str(n["spell"]))
        n["name"] = canon.get(re.sub(r"[^a-z]", "", raw.lower()), raw.title())
        n["pre"] = None
    by_id = {n["id"]: n for n in nodes}
    for b, a in pre.items():
        if b in by_id and a in by_id:
            by_id[b]["pre"] = by_id[a]["name"]
    builds = []
    for mm in re.finditer(r'class="forever-legacy"\s+data-talent="([^"]*)"', page):
        exp, _, order = mm.group(1).partition(";")
        heads = re.findall(r"<h[2-4][^>]*>(.*?)</h[2-4]>", page[max(0, mm.start() - 6000):mm.start()], flags=re.S)
        name = text(heads[-1]) if heads else "Build"
        ranks, seq = {}, []
        for ch in order:
            k = B64.index(ch)
            if k < len(nodes):
                nm = nodes[k]["name"]
                ranks[nm] = ranks.get(nm, 0) + 1
                seq.append(nm)
        builds.append({"name": name, "ranks": ranks, "order": seq, "source": "method"})
    # el arbol de Method trae nodos sin nombre (sin hechizo real en el juego): solo valen las ventajas que lista
    # ForeverDB (sale del cliente); si no se pudo leer, las que tienen nombre
    known = set(canon.values())
    real = [n for n in nodes if n["name"] in known] if known else []
    if not real:
        real = [n for n in nodes if not n["name"].isdigit() and n["name"] != "Unknown"]
    names_ok = {n["name"] for n in real}
    for b in builds:
        bad = [k for k in b["ranks"] if k not in names_ok]
        if bad:
            raise ValueError(f"build de legado «{b['name']}» con ventajas desconocidas {bad}")
    perks = [{k: n[k] for k in ("name", "tree", "max", "gate", "pre", "spell")} for n in sorted(real, key=lambda n: (n["tree"], n["y"], n["x"]))]
    for p in perks:
        if p["pre"] and p["pre"] not in names_ok:
            p["pre"] = None
    return {"trees": trees, "perks": perks, "builds": builds,
            "url": f"{METHOD}/wow-forever/the-best-way-to-spend-your-legacy-points-in-wow-forever-best-legacy-talent-builds"}


def legacy_valid(perks, ranks, cap=16):
    total = sum(ranks.values())
    if total > cap:
        return False
    per_tree = {}
    for p in perks:
        per_tree[p["tree"]] = per_tree.get(p["tree"], 0) + ranks.get(p["name"], 0)
    by = {p["name"]: p for p in perks}
    for name, r in ranks.items():
        p = by.get(name)
        if not p or r > p["max"]:
            return False
        if r and (per_tree[p["tree"]] - r) < p["gate"]:
            return False
        if r and p["pre"] and ranks.get(p["pre"], 0) < by[p["pre"]]["max"]:
            return False
    return True


def legacy_consensus(lg, cap=16):
    """Por objetivo: una build por fuente, apoyo de cada ventaja = rango medio entre fuentes, y se reparten los 16
    puntos de uno en uno (lo que mas apoyo tiene primero) sin saltarse los requisitos del arbol."""
    out = {}
    for goal, (words, skip) in LEGACY_GOALS.items():
        hits = [b for b in lg["builds"] if any(w in b["name"].lower() for w in words)]
        bs = [b for b in hits if not any(w in b["name"].lower() for w in skip)] or hits
        # una build por fuente (la primera de su guia para ese objetivo): mezclar dos builds distintas de la misma
        # guia no da una build de consenso, da una mezcla que no es de nadie
        one = {}
        for b in bs:
            one.setdefault(b["source"], b)
        bs = list(one.values())
        if not bs:
            continue
        srcs = sorted(one)
        support = {}
        for p in lg["perks"]:
            per_src = [one[s]["ranks"].get(p["name"], 0) for s in srcs]
            support[p["name"]] = sum(per_src) / len(per_src)  # rango medio entre fuentes
        ranks = {}
        # se reparten los puntos de uno en uno: primero lo que mas builds llevan, respetando requisitos
        for _ in range(cap):
            best = None
            for p in lg["perks"]:
                r = ranks.get(p["name"], 0)
                if r >= p["max"] or support[p["name"]] <= r:
                    continue
                trial = dict(ranks, **{p["name"]: r + 1})
                if not legacy_valid(lg["perks"], trial, cap) and not legacy_needs(lg["perks"], trial, p):
                    continue
                score = support[p["name"]] - r
                if best is None or score > best[0]:
                    best = (score, p["name"])
            if not best:
                break
            ranks[best[1]] = ranks.get(best[1], 0) + 1
        if not legacy_valid(lg["perks"], ranks, cap):
            ranks = max(bs, key=lambda b: sum(b["ranks"].values()))["ranks"]
        # orden de gasto: el de las guias (posicion media del punto n de cada ventaja en su orden de compra)
        def when(name, n, srcs=srcs, one=one):
            pos = []
            for s in srcs:
                seq = one[s].get("order") or []
                hits = [i for i, x in enumerate(seq) if x == name]
                pos.append(hits[n - 1] / max(1, len(seq)) if len(hits) >= n else 1.0)
            return sum(pos) / len(pos)
        order = legacy_order(lg["perks"], ranks, support, when)
        if not order:
            raise ValueError(f"legado {goal}: no hay orden valido para {ranks}")
        out[goal] = {"ranks": ranks, "order": order, "builds": [b["name"] for b in bs], "sources": srcs,
                     "support": {k: round(v, 2) for k, v in support.items() if v > 0}}
    return out


def legacy_order(perks, ranks, support, when=None):
    """Orden para gastar los puntos uno a uno: siempre un punto que el juego deja comprar ya (puntos en el arbol sin
    contar los de esa ventaja >= requisito, y la ventaja previa al maximo); entre esos, el que las guias compran
    antes y, si empatan, el que mas apoyo tiene."""
    by = {p["name"]: p for p in perks}
    have, order = {}, []
    left = dict(ranks)
    while sum(left.values()) > 0:
        tree_pts = {}
        for k, r in have.items():
            tree_pts[by[k]["tree"]] = tree_pts.get(by[k]["tree"], 0) + r
        best = None
        for p in perks:
            k = p["name"]
            if left.get(k, 0) <= 0:
                continue
            if tree_pts.get(p["tree"], 0) - have.get(k, 0) < p["gate"]:
                continue
            if p["pre"] and have.get(p["pre"], 0) < by[p["pre"]]["max"]:
                continue
            score = (-(when(k, have.get(k, 0) + 1) if when else 1.0), support.get(k, 0), -perks.index(p))
            if best is None or score > best[0]:
                best = (score, k)
        if not best:
            return None
        k = best[1]
        have[k] = have.get(k, 0) + 1
        left[k] -= 1
        order.append(k)
    return order


def legacy_needs(perks, trial, p):
    """Mientras se reparte, una ventaja puede ir antes que los puntos que la abren: vale si lo demas cuadra."""
    by = {q["name"]: q for q in perks}
    pre = by[p["name"]]["pre"]
    if pre and trial.get(pre, 0) < by[pre]["max"]:
        return False
    return sum(trial.values()) <= 16


# ---------------------------------------------------------------- consenso de talentos
def endgame_builds(builds):
    """Solo las builds para mazmorras y banda al 60: fuera las de JcJ y, si quedan otras, las de subir de nivel."""
    out = [b for b in builds if "pvp" not in b["name"].lower()]
    lv = [b for b in out if re.search(r"level|leveling|last levels", b["name"].lower())]
    return [b for b in out if b not in lv] or out


def talent_consensus(cls, opinions, splits):
    """opinions: {fuente: [builds]}; splits: {fuente: [a, b, c]} (solo reparto). Devuelve el consenso."""
    trees = talent_tree(cls)
    opinions = {s: endgame_builds(bs) for s, bs in opinions.items()}
    srcs = [s for s in opinions if opinions[s]]
    if not srcs:
        return None
    # reparto: mediana por arbol de lo que da cada fuente (media de sus builds)
    per_src = {s: [statistics.mean(b["points"][i] for b in opinions[s]) for i in range(3)] for s in srcs}
    per_src.update({s: p for s, p in splits.items() if p})
    raw = [statistics.median(per_src[s][i] for s in per_src for _ in range(WEIGHT.get(s, 1))) for i in range(3)]
    raw = [x * 51 / (sum(raw) or 1) for x in raw]  # las medianas de cada arbol no siempre suman 51
    split = [int(x) for x in raw]
    for i in sorted(range(3), key=lambda i: raw[i] - int(raw[i]), reverse=True)[:51 - sum(split)]:
        split[i] += 1
    # apoyo de cada talento: fraccion del rango maximo, media de las builds de cada fuente y media entre fuentes
    talents = []
    for ti, tree in enumerate(trees):
        for t in tree["talents"]:
            fr = [statistics.mean(b["ranks"].get(t["name"], 0) / t["max"] for b in opinions[s])
                  for s in srcs for _ in range(WEIGHT.get(s, 1))]
            votes = sum(1 for s in srcs if any(b["ranks"].get(t["name"], 0) for b in opinions[s]))
            sup = statistics.mean(fr)
            if sup <= 0:
                continue
            taking = [statistics.mean(b["ranks"].get(t["name"], 0) for b in opinions[s] if b["ranks"].get(t["name"], 0))
                      for s in srcs if any(b["ranks"].get(t["name"], 0) for b in opinions[s])
                      for _ in range(WEIGHT.get(s, 1))]
            rank = max(1, min(t["max"], int(statistics.median(taking) + 0.5)))
            talents.append({"tree": ti + 1, "name": t["name"], "row": t["row"], "col": t["col"], "max": t["max"], "req": t["req"],
                            "spell": t.get("spell"),
                            "rank": rank, "support": round(sup, 2), "votes": votes})
    # cada arbol, a su cifra, punto a punto y siempre con puntos que el juego deja poner (los puntos ya puestos en el
    # arbol, sin contar los del propio talento, >= lo que pide): primero los talentos que llevan al menos la mitad de
    # las fuentes (hasta su rango), el que mas apoyo tiene antes; si faltan puntos, lo que mas apoyo tiene del resto
    sup = {t["name"]: t for t in talents}
    chosen = {}
    for ti in range(3):
        tree_t = trees[ti]["talents"]
        have = {}

        def can(t, have=have):
            r = have.get(t["name"], 0)
            return r < t["max"] and sum(have.values()) - r >= t["req"]

        def best(cands, have=have):
            ok = [t for t in cands if can(t)]
            if not ok:
                return None
            return max(ok, key=lambda t: ((sup.get(t["name"]) or {}).get("support", 0), -t["row"], -t["col"]))

        while sum(have.values()) < split[ti]:
            core = [t for t in tree_t if (sup.get(t["name"]) or {}).get("support", 0) >= 0.5
                    and have.get(t["name"], 0) < sup[t["name"]]["rank"]]
            t = best(core) or best(tree_t)
            if t is None:
                break
            have[t["name"]] = have.get(t["name"], 0) + 1
        for t in tree_t:
            if have.get(t["name"]):
                base = sup.get(t["name"]) or {"tree": ti + 1, "name": t["name"], "row": t["row"], "col": t["col"],
                                              "max": t["max"], "req": t["req"], "spell": t.get("spell"),
                                              "support": 0, "votes": 0}
                chosen[t["name"]] = dict(base, rank=have[t["name"]])
    order = sorted(range(3), key=lambda i: -split[i])
    lst = sorted(chosen.values(), key=lambda t: (order.index(t["tree"] - 1), t["row"], t["col"]))
    try:
        es = fdb_spanish(cls)
    except Exception:  # noqa
        es = {}
    return {"split": split, "order": [i + 1 for i in order if split[i] > 0],
            "talents": [[t["tree"], t["rank"], t["name"], t["votes"]] + ([[es[t["spell"]]]] if es.get(t["spell"]) else [])
                        for t in lst],
            "sources": {s: len(opinions[s]) for s in srcs}, "splits": {s: per_src[s] for s in per_src}}


# ---------------------------------------------------------------- estadisticas
def stat_key(name):
    low = name.lower().strip()
    for pat, key in STAT_NAMES:
        if re.search(pat, low):
            return key, True
    return None, False


def normalize_order(src):
    """Gradas de nombres -> gradas de claves de Allegro (sin las que no entran en el consenso)."""
    tiers, unknown = [], []
    for tier in src["tiers"]:
        keys = []
        for name in tier:
            k, known = stat_key(re.sub(r"\s*\(.*?\)\s*", "", name))
            if not known:
                unknown.append(name)
            elif k and k not in keys and not any(k in t for t in tiers):
                keys.append(k)
        if keys:
            tiers.append(keys)
    return tiers, unknown


# ---------------------------------------------------------------- utilidades
MONTHS = {m: i + 1 for i, m in enumerate(["jan", "feb", "mar", "apr", "may", "jun", "jul", "aug", "sep", "oct", "nov", "dec"])}


def parse_date(s):
    m = re.search(r"(\d{1,2})(?:st|nd|rd|th)?\s+([A-Za-z]{3})[a-z]*,?\s+(\d{4})", s or "")
    if not m:
        return None
    return f"{int(m.group(3)):04d}-{MONTHS[m.group(2).lower()]:02d}-{int(m.group(1)):02d}"


def runs(seq):
    """["A", "A", "B", "A"] -> [["A", 2], ["B", 1], ["A", 1]]: el orden de gasto en tramos."""
    out = []
    for x in seq:
        if out and out[-1][0] == x:
            out[-1][1] += 1
        else:
            out.append([x, 1])
    return out


def lua(v, ind=0):
    p = "\t" * ind
    if v is None:
        return "nil"
    if isinstance(v, bool):
        return "true" if v else "false"
    if isinstance(v, (int, float)):
        return repr(round(v, 3)) if isinstance(v, float) else repr(v)
    if isinstance(v, str):
        return json.dumps(v, ensure_ascii=False)
    if isinstance(v, list):
        if not v:
            return "{}"
        def flat(x):
            return not isinstance(x, (dict, list)) or (isinstance(x, list) and all(not isinstance(y, (dict, list)) for y in x))
        if all(flat(x) for x in v):
            inner = ", ".join(lua(x) for x in v)
            if len(inner) < 110:
                return "{ " + inner + " }"
        return "{\n" + "".join(f"{p}\t{lua(x, ind + 1)},\n" for x in v) + p + "}"
    if isinstance(v, dict):
        if not v:
            return "{}"
        out = "{\n"
        for k in sorted(v, key=str):
            key = k if re.match(r"^[A-Za-z_][A-Za-z0-9_]*$", str(k)) else f"[{json.dumps(str(k))}]"
            out += f"{p}\t{key} = {lua(v[k], ind + 1)},\n"
        return out + p + "}"
    raise TypeError(type(v))


def main():
    global CACHE
    ap = argparse.ArgumentParser()
    ap.add_argument("--repo", default=".")
    ap.add_argument("--report", default=None)
    ap.add_argument("--cache", default=None, help="carpeta para no volver a descargar (pruebas)")
    ap.add_argument("--check-network", action="store_true", help="solo comprobar la red y salir")
    a = ap.parse_args()
    CACHE = a.cache
    if a.check_network:
        return check_network()
    repo = a.repo
    today = datetime.date.today().isoformat()
    snap_path = os.path.join(repo, SNAPSHOT)
    old = json.load(open(snap_path, encoding="utf-8")) if os.path.exists(snap_path) else {}
    errors, notes = [], []

    # --- estadisticas
    wh = wowhead_data(repo)
    stats = {}
    for spec, (cls, mslug, fpath, _, _) in SPECS.items():
        entry = {}
        for src, fn, arg in (("method", method_stats, mslug), ("foreverdb", fdb_stats, fpath),
                             ("wowhead", lambda sp: wowhead_stats(wh, sp), spec if spec in wh else None)):
            if not arg:
                continue
            try:
                got = fn(arg)
            except Exception as e:  # noqa
                errors.append(f"{src} {spec}: {e}")
                got = None
            if got is None:
                prev = (old.get("stats", {}).get(spec) or {}).get(src) if src != "wowhead" else None
                if prev:
                    entry[src] = prev
                    notes.append(f"{src} {spec}: sin datos hoy, se conserva el de {prev.get('date') or prev.get('seen')}")
                continue
            tiers, unknown = normalize_order(got)
            if unknown:
                notes.append(f"{src} {spec}: estadisticas sin traducir {unknown}")
            # ForeverDB no da fecha de actualizacion: se guarda el dia en que se vio ese orden por primera vez
            # (si el orden no cambia se conserva la fecha anterior y el archivo no cambia solo por la fecha).
            prev = (old.get("stats", {}).get(spec) or {}).get(src) or {}
            seen = prev.get("date") if prev.get("raw") == got["raw"] and prev.get("date") else today
            entry[src] = {"order": tiers, "raw": got["raw"], "url": got["url"],
                          "date": (got.get("date") or today) if src != "foreverdb" else seen}
        stats[spec] = entry

    # --- talentos
    ms_splits, ms_date = mythicsim_splits(repo)
    talents = {}
    for spec, (cls, mslug, fpath, tree, flt) in SPECS.items():
        ops, raw = {}, {}
        if mslug:
            try:
                got, errs, nts = method_builds(cls, mslug)
                errors += errs
                notes += nts
                ops["method"] = got["builds"]
                raw["method"] = got
            except Exception as e:  # noqa
                errors.append(f"method talentos {spec}: {e}")
        try:
            got, errs = fdb_builds(cls, tree, flt)
            errors += errs
            ops["foreverdb"] = got["builds"]
            raw["foreverdb"] = got
        except Exception as e:  # noqa
            errors.append(f"foreverdb talentos {spec}: {e}")
        if spec in wh:
            try:
                got, errs = wowhead_builds(wh, spec)
                errors += errs
                if got["builds"]:
                    ops["wowhead"] = got["builds"]
                    raw["wowhead"] = got
            except Exception as e:  # noqa
                errors.append(f"wowhead talentos {spec}: {e}")
        for s in ("method", "foreverdb"):
            if not ops.get(s):
                prev = ((old.get("talents", {}).get(spec) or {}).get("raw") or {}).get(s)
                if prev and prev.get("builds"):
                    ops[s], raw[s] = prev["builds"], prev
                    notes.append(f"{s} {spec}: sin builds hoy, se conservan las anteriores")
        splits = {"mythicsim": ms_splits[spec]["points"]} if spec in ms_splits else {}
        cons = talent_consensus(cls, ops, splits)
        if cons:
            pts, bad = check_build(cls, {e[2]: e[1] for e in cons["talents"]})
            if bad or pts != cons["split"]:
                errors.append(f"talentos {spec}: el consenso no cuadra ({pts} frente a {cons['split']}; {bad})")
            cons["raw"] = raw
            if spec in ms_splits:
                cons["mythicsim"] = ms_splits[spec]["name"]
            talents[spec] = cons
        else:
            errors.append(f"talentos {spec}: ninguna fuente")

    # --- legado
    try:
        lg = legacy()
        lg["consensus"] = legacy_consensus(lg)
    except Exception as e:  # noqa
        errors.append(f"legado: {e}")
        lg = old.get("legacy")
        if lg and not all(v.get("order") for v in (lg.get("consensus") or {}).values()):
            lg = None  # copia vieja sin orden de gasto: mejor sin legado que con uno a medias

    snap = {"date": today, "stats": stats, "talents": talents, "legacy": lg,
            "sources": {"method": METHOD, "foreverdb": FDB, "mythicsim": ms_date,
                        "wowhead": f"{len(wh)} especializaciones" if wh else "sin datos",
                        "methodTalentData": method_talent_data().get("_version")}}
    # Si nada cambio salvo las fechas, se conserva la fecha anterior (es la que ensena la ventana de talentos).
    if old.get("date") and {k: v for k, v in snap.items() if k != "date"} == {k: v for k, v in old.items() if k != "date"}:
        snap["date"] = old["date"]

    # --- Lua para el addon (solo hechos)
    L = {"date": snap["date"], "sources": {
        "method": {"name": "Method", "url": METHOD + "/wow-forever/class-guides"},
        "foreverdb": {"name": "ForeverDB", "url": FDB},
        "mythicsim": {"name": "MythicSim", "url": MYTHICSIM},
        "wowhead": {"name": "Wowhead", "url": "https://www.wowhead.com/forever/guides/classes"}},
        "stats": {}, "talents": {}, "legacy": None}
    for spec, e in stats.items():
        L["stats"][spec] = {s: {"date": v.get("date"), "order": v["order"]} for s, v in e.items() if v.get("order")}
    for spec, c in talents.items():
        L["talents"][spec] = {"split": c["split"], "order": c["order"], "list": c["talents"],
                              "sources": c["sources"], "mythicsim": c.get("mythicsim")}
    if lg:
        L["legacy"] = {"trees": lg["trees"], "url": lg.get("url"),
                       "perks": [[p["tree"], p["max"], p["name"], p["gate"], p["pre"] or False, p.get("spell") or 0] for p in lg["perks"]],
                       "builds": {g: {"order": runs(v.get("order") or []), "sources": v["sources"]}
                                  for g, v in (lg.get("consensus") or {}).items()},
                       "cap": 16}
    head = ("-- GearAdvisor - Data/Consensus.lua (generado por tools/consensus/update.py; no editar a mano)\n"
            "-- Hechos de varias fuentes de WoW Forever para el consenso: orden de estadísticas de cada guía (Weights.lua\n"
            "-- calcula el peso único), builds de talentos por consenso y builds de legado. Fuentes: Method\n"
            "-- (method.gg), ForeverDB (foreverdb.net, datos con enlace visible), MythicSim (reparto de su build de\n"
            "-- referencia) y Wowhead, la principal, con lo que haya en tools/consensus/wowhead.json.\n"
            "local _, TS = ...; local ns = TS.GA\n\n")
    with open(os.path.join(repo, OUT_LUA), "w", encoding="utf-8", newline="\n") as f:
        f.write(head + "ns.CONSENSUS = " + lua(L) + "\n")
    os.makedirs(os.path.dirname(snap_path), exist_ok=True)
    with open(snap_path, "w", encoding="utf-8", newline="\n") as f:
        json.dump(snap, f, ensure_ascii=False, indent=1, sort_keys=True)
        f.write("\n")

    # --- informe
    rep = [f"# Consenso de fuentes ({today})", ""]
    rep.append("## Estadisticas (orden de cada guia)")
    for spec, e in stats.items():
        for s, v in e.items():
            was = ((old.get("stats", {}).get(spec) or {}).get(s) or {}).get("order")
            mark = "" if was is None or was == v["order"] else " **(cambio)**"
            rep.append(f"- {spec} · {s} ({v.get('date')}): {v['raw']}{mark}")
    rep += ["", "## Talentos (consenso)"]
    for spec, c in talents.items():
        was = (old.get("talents", {}).get(spec) or {})
        mark = ""
        if was and (was.get("split") != c["split"] or was.get("talents") != c["talents"]):
            mark = f" **(cambio: antes {was.get('split')})**"
        srcs = ", ".join(f"{s} {n}" for s, n in c["sources"].items())
        rep.append(f"- {spec}: {'/'.join(map(str, c['split']))} [{srcs}; MythicSim {c.get('mythicsim') or '-'}]{mark}")
    rep += ["", "## Legado (consenso por objetivo)"]
    for g, v in ((lg or {}).get("consensus") or {}).items():
        rep.append(f"- {g}: " + ", ".join(f"{k} {r}" for k, r in v["ranks"].items()) + f" ({len(v['builds'])} builds de {', '.join(v['sources'])})")
    if notes:
        rep += ["", "## Notas"] + [f"- {n}" for n in notes]
    if errors:
        rep += ["", "## Fallos"] + [f"- {e}" for e in errors]
    out = "\n".join(rep) + "\n"
    if a.report:
        open(a.report, "w", encoding="utf-8").write(out)
    print(out)
    return 2 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
