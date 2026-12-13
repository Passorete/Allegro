#!/usr/bin/env python3
"""Actualiza los datos de Icy Veins (WoW Forever) para Allegro.

Solo guarda hechos (orden de estadisticas, reparto de talentos, jefes y botin
de mazmorras) con su enlace y fecha. Nunca copia texto de las guias.

Uso: python3 tools/icyveins/update.py [--repo .] [--report /tmp/iv-report.md]
                                      [--game-version 1.60.1.71309]
     python3 tools/icyveins/update.py --check-network   (solo comprueba la red)
Salida: 0 = ok, 2 = alguna pagina fallo (se conserva el dato anterior),
        3 = Icy Veins no se puede leer (se usan las fuentes de respaldo).

Fuentes de respaldo (cuando Icy Veins no se puede leer: Cloudflare o red):
  - Estadisticas: MythicSim (pesos simulados; tools/mythicsim/update.py).
  - Talentos y mazmorras: se conservan los datos anteriores y el informe da los
    enlaces de ForeverDB y Method para revisarlos a mano.

Al final ejecuta tools/consensus/update.py (1.4.0: consenso de Method, ForeverDB,
MythicSim e Icy Veins para pesos, talentos y legado; GearAdvisor/Data/Consensus.lua)
y pega su informe en el de aqui. --no-consensus lo salta.
"""
import argparse, json, os, re, subprocess, sys, time, urllib.request
from html.parser import HTMLParser

BASE = "https://www.icy-veins.com"
TALENT_JSON = "https://static.icy-veins.com/r2/icydb/wowf/talents"
VERSIONS = "https://us.version.battle.net/v2/products/wowf/versions"
UA = ("Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
      "(KHTML, like Gecko) Chrome/131.0 Safari/537.36")
CLASSES = ["druid", "hunter", "mage", "paladin", "priest", "rogue", "shaman",
           "warlock", "warrior"]
DELAY = 1.2
VOID = {"area", "base", "br", "col", "embed", "hr", "img", "input", "link",
        "meta", "param", "source", "track", "wbr"}

# ---------------------------------------------------------------- red
def fetch(url, tries=3):
    last = None
    for i in range(tries):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": UA,
                                         "Accept-Language": "en-US,en;q=0.9"})
            with urllib.request.urlopen(req, timeout=30) as r:
                data = r.read().decode("utf-8", "replace")
            time.sleep(DELAY)
            return data
        except Exception as e:  # noqa
            last = e
            time.sleep(DELAY * (i + 2))
    raise RuntimeError(f"{url}: {last}")

# ---------------------------------------------------------------- comprobar la red
# (nombre, url, para que sirve). Se comprueban al empezar: el informe avisa ANTES que nada si algo esta bloqueado.
PROBES = [
    ("Icy Veins", BASE + "/wow-forever/", "guias, talentos, estadisticas y mazmorras"),
    ("Icy Veins (datos)", f"{TALENT_JSON}/index.json", "arboles de talentos"),
    ("Blizzard", VERSIONS, "version del juego"),
    ("MythicSim", "https://mythicsim.com/wow-forever/stat-priority", "pesos simulados (respaldo de estadisticas)"),
    ("ForeverDB", "https://foreverdb.net/", "hotfixes, talentos y mazmorras (respaldo)"),
    ("Method", "https://www.method.gg/wow-forever", "guias de clase (respaldo)"),
]
# Wowhead (403 de CloudFront) y Mobalytics (Cloudflare) tambien bloquean a los programas: no sirven de respaldo.

def probe(url):
    """'ok', 'cloudflare' (reto de JavaScript), 'proxy' (la red del entorno no deja) u otro fallo."""
    req = urllib.request.Request(url, headers={"User-Agent": UA, "Accept-Language": "en-US,en;q=0.9"})
    try:
        with urllib.request.urlopen(req, timeout=20) as r:
            r.read(2048)
            return "ok"
    except urllib.error.HTTPError as e:
        if e.headers.get("cf-mitigated") or "cloudflare" in (e.headers.get("server") or "").lower():
            return "cloudflare"
        return "sitio" if e.code in (401, 403, 429) else f"http {e.code}"
    except Exception as e:  # noqa
        msg = str(e)
        if "403" in msg or "Tunnel" in msg or "proxy" in msg.lower() or "Name or service" in msg or "getaddrinfo" in msg:
            return "proxy"
        return msg[:80]

def check_network():
    res = [(n, u, why, probe(u)) for n, u, why in PROBES]
    lines = ["### Red (se comprueba al empezar)", ""]
    for n, u, why, st in res:
        txt = {"ok": "OK", "cloudflare": "BLOQUEADO por Cloudflare (pide JavaScript)",
               "proxy": "BLOQUEADO por la red del entorno (falta en la lista de sitios permitidos)",
               "sitio": "BLOQUEADO por el propio sitio (no deja entrar a programas)"}.get(st, "FALLO: " + st)
        lines.append(f"- {n}: {txt} ({why})")
    blocked = [n for n, _, _, st in res if st != "ok"]
    head = []
    if blocked:
        head = ["> **AVISO: red bloqueada para " + ", ".join(blocked) + ".** "
                + ("Icy Veins no se puede leer: se usan las fuentes de respaldo." if res[0][3] != "ok" else ""), ""]
    return {n: st for n, _, _, st in res}, head + lines

# ---------------------------------------------------------------- respaldo
MS_SLUGS = {  # pagina de MythicSim -> clave de Icy Veins (clase:especializacion)
    "arms-warrior": "warrior:arms", "warrior": "warrior:fury", "retribution-paladin": "paladin:retribution",
    "hunter": "hunter:beast-mastery", "marksmanship-hunter": "hunter:marksmanship", "survival-hunter": "hunter:survival",
    "assassination-rogue": "rogue:assassination", "combat-rogue": "rogue:combat", "subtlety-rogue": "rogue:subtlety",
    "shadow-priest": "priest:shadow", "elemental-shaman": "shaman:elemental", "enhancement-shaman": "shaman:enhancement",
    "arcane-mage": "mage:arcane", "fire-mage": "mage:fire", "frost-mage": "mage:frost",
    "affliction-warlock": "warlock:affliction", "demonology-warlock": "warlock:demonology",
    "destruction-warlock": "warlock:destruction", "balance-druid": "druid:balance", "feral-druid": "druid:feral",
    "protection-warrior": "warrior:protection", "protection-paladin": "paladin:protection", "feral-bear-druid": "druid:guardian",
}
MS_NAMES = {"SP": "Spell Power", "STR": "Strength", "AGI": "Agility", "INT": "Intellect", "SPI": "Spirit",
            "AP": "Attack Power", "RAP": "Ranged Attack Power", "FERALAP": "Feral Attack Power", "MP5": "Mp5",
            "HITPCT": "Hit", "SPELLHITPCT": "Spell Hit", "CRITPCT": "Critical Strike", "SPELLCRITPCT": "Spell Critical Strike",
            "HASTEPCT": "Haste", "SPELLHASTEPCT": "Spell Haste", "EXPPCT": "Expertise", "WEAPON": "Weapon Damage"}

def stats_from_mythicsim(errors):
    """Orden de estadisticas medido por MythicSim (por 1 % las de indice), con su enlace y fecha."""
    here = os.path.dirname(os.path.abspath(__file__))
    sys.path.insert(0, os.path.join(here, "..", "mythicsim"))
    try:
        import update as ms  # tools/mythicsim/update.py
    finally:
        sys.path.pop(0)
    out = {}
    for slug, key in MS_SLUGS.items():
        url = ms.BASE + slug
        try:
            d = ms.parse(ms.fetch(url))
        except Exception as e:  # noqa
            errors.append(f"MythicSim {slug}: {e}"); continue
        ep = {k: v for k, v in d["ep"].items() if k in MS_NAMES and v > 0}
        # por punto de objeto: las de indice se dividen por su indice por 1 %
        per_pt = {k: v / ms.RATING_PER_PCT.get(k, 1) for k, v in ep.items()}
        order = sorted(per_pt, key=lambda k: -per_pt[k])
        out[key] = {"source": url, "updated": time.strftime("%Y-%m-%d"), "fallback": "MythicSim",
                    "client": d.get("client"), "build": d.get("build"),
                    "priorities": [{"label": "MythicSim (simulation, damage per item point)",
                                    "stats": [{"stat": MS_NAMES[k]} for k in order],
                                    "relations": [">"] * (len(order) - 1)}]}
    return out

FALLBACK_LINKS = [
    "- Talentos: https://foreverdb.net/classes?go=talents y https://www.method.gg/wow-forever (guia de cada clase)",
    "- Mazmorras: https://foreverdb.net/ (Dungeons & raids)",
    "- Hotfixes: https://foreverdb.net/ (News)",
]

# ---------------------------------------------------------------- mini DOM
class Node:
    __slots__ = ("tag", "attrs", "children", "parent", "data")
    def __init__(self, tag, attrs=None, parent=None, data=None):
        self.tag, self.attrs, self.parent, self.data = tag, dict(attrs or []), parent, data
        self.children = []
    def cls(self):
        return (self.attrs.get("class") or "").split()
    def text(self):
        if self.tag == "#text":
            return self.data
        return "".join(c.text() for c in self.children)
    def clean(self):
        return re.sub(r"\s+", " ", self.text()).strip()
    def iter(self):
        yield self
        for c in self.children:
            yield from c.iter()
    def find_all(self, tag=None, cls=None):
        for n in self.iter():
            if n.tag == "#text":
                continue
            if tag and n.tag != tag:
                continue
            if cls and cls not in n.cls():
                continue
            yield n
    def find(self, tag=None, cls=None):
        return next(self.find_all(tag, cls), None)

class Builder(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.root = Node("#root"); self.cur = self.root
    def handle_starttag(self, tag, attrs):
        n = Node(tag, attrs, self.cur); self.cur.children.append(n)
        if tag not in VOID:
            self.cur = n
    def handle_startendtag(self, tag, attrs):
        self.cur.children.append(Node(tag, attrs, self.cur))
    def handle_endtag(self, tag):
        n = self.cur
        while n is not None and n.tag != tag:
            n = n.parent
        if n is not None and n.parent is not None:
            self.cur = n.parent
    def handle_data(self, data):
        if self.cur.tag not in ("script", "style"):
            self.cur.children.append(Node("#text", parent=self.cur, data=data))

def parse(html):
    b = Builder(); b.feed(html); return b.root

def updated(root):
    n = root.find(cls="guide-header__updated-date")
    return n.clean() if n else None

def headings_before(root):
    """Devuelve {id(nodo): ultimo h2/h3 visto antes} en orden de documento."""
    last, out = None, {}
    for n in root.iter():
        if n.tag in ("h2", "h3"):
            last = n.clean()
        out[id(n)] = last
    return out

# ---------------------------------------------------------------- clases
def discover_specs(root):
    specs = {}
    pat = re.compile(r"/wow-forever/([a-z-]+?)-(%s)-([a-z-]+)-pve-guide$" % "|".join(CLASSES))
    for a in root.find_all("a"):
        href = (a.attrs.get("href") or "").replace("//www.icy-veins.com", "")
        m = pat.search(href)
        if m:
            specs[f"{m.group(2)}:{m.group(1)}"] = href
    return dict(sorted(specs.items()))

def subpages(root, spec_href):
    stem = spec_href.rsplit("-guide", 1)[0].split("/wow-forever/")[1]
    found = {}
    for a in root.find_all("a"):
        href = (a.attrs.get("href") or "").replace("//www.icy-veins.com", "")
        if not href.startswith("/wow-forever/"):
            continue
        if href.endswith("-spec-builds-talents") and stem.split("-")[0] in href:
            found.setdefault("talents", href)
        elif href.endswith("-stat-priority") and stem.split("-")[0] in href:
            found.setdefault("stats", href)
    found.setdefault("talents", f"/wow-forever/{stem}-spec-builds-talents")
    found.setdefault("stats", f"/wow-forever/{stem}-stat-priority")
    return found

_tree_cache = {}
def talent_tree(version, cls):
    key = (version, cls)
    if key not in _tree_cache:
        data = json.loads(fetch(f"{TALENT_JSON}/{version}/{cls}.json"))
        m = {}
        for g, grp in enumerate(data.get("talentGroups", [])):
            for pos, t in enumerate(grp.get("talents") or []):
                if not t:
                    continue
                ranks = [r.get("id") for r in t.get("ranks") or []]
                m[str(t["urlId"])] = {"tree": grp.get("name"), "treeIndex": g + 1,
                                      "pos": pos, "name": t.get("name"),
                                      "max": t.get("maxRank"),
                                      "spellIds": ranks}
        _tree_cache[key] = m
    return _tree_cache[key]

def decode_build(cls, points_url):
    m = re.match(r"#?tc-([^~]*)~(.+)$", points_url or "")
    if not m:
        return None, f"cadena de talentos no reconocida: {points_url!r}"
    seq, version = m.group(1), m.group(2)
    tree = talent_tree(version, cls)
    ranks, unknown = {}, set()
    for ch in seq:
        if ch in tree:
            ranks[ch] = ranks.get(ch, 0) + 1
        else:
            unknown.add(ch)
    talents, per_tree = [], {}
    for ch, r in ranks.items():
        t = tree[ch]
        per_tree[t["tree"]] = per_tree.get(t["tree"], 0) + r
        sp = t["spellIds"][r - 1] if t["spellIds"] and r <= len(t["spellIds"]) else None
        talents.append({"tree": t["treeIndex"], "pos": t["pos"], "name": t["name"],
                        "rank": r, "max": t["max"], "spellId": sp})
    talents.sort(key=lambda t: (t["tree"], t["pos"]))
    # orden en que se suben los puntos (util para subir de nivel)
    order = [tree[ch]["name"] for ch in seq if ch in tree]
    return {"dataVersion": version, "code": seq, "points": per_tree,
            "talents": talents, "order": order}, (
        f"caracteres desconocidos {sorted(unknown)}" if unknown else None)

def parse_talents(root, cls):
    builds, errors = [], []
    heads = headings_before(root)
    for w in root.find_all("section", "tbctalentwrapper"):
        calc = next((n for n in w.iter() if n.tag != "#text"
                     and "data-talentcalculator-pointsurl" in n.attrs), None)
        if calc is None:
            continue
        name = heads.get(id(w)) or "Build"
        name = re.sub(r"^\d+(\.\d+)*\.\s*", "", name)
        b, err = decode_build(calc.attrs.get("data-talentcalculator-class") or cls,
                              calc.attrs["data-talentcalculator-pointsurl"])
        if err:
            errors.append(f"{name}: {err}")
        if b:
            b["name"] = name
            b["calculator"] = f"{BASE}/wow-forever/{cls}-talent-calculator#tc-{b['code']}~{b['dataVersion']}"
            builds.append(b)
    return builds, errors

REL = {"false": ">", "greater": ">", "greater-equal": ">=", "equal": "=",
       "approx": "~="}
def parse_stats(root):
    heads = headings_before(root)
    out = []
    for w in root.find_all("div", "stat-priority-widget"):
        names = [n.clean() for n in w.find_all(cls="stat-name")]
        seps = []
        for s in w.find_all(cls="separator-icon"):
            kind = [c for c in s.cls() if c != "separator-icon"]
            seps.append(REL.get(kind[0] if kind else "false", kind[0] if kind else ">"))
        stats = []
        for nm in names:
            m = re.match(r"^(.*?)\s*\((?:to\s*)?([^)]+)\)\s*$", nm)
            stats.append({"stat": m.group(1) if m else nm,
                          **({"cap": m.group(2)} if m else {})})
        out.append({"label": heads.get(id(w)) or "", "stats": stats,
                    "relations": seps})
    return out

# ---------------------------------------------------------------- mazmorras
def discover_dungeons(root):
    pat = re.compile(r"/wow-forever/([a-z0-9-]+)-guide$")
    skip = {"leveling", "race", "all-class"}
    out = {}
    for a in root.find_all("a"):
        href = (a.attrs.get("href") or "").replace("//www.icy-veins.com", "")
        m = pat.search(href)
        if not m or m.group(1) in skip or "-pve" in href or any(
                f"-{c}-" in href or href.endswith(f"-{c}-guide") for c in CLASSES):
            continue
        out[m.group(1)] = href
    return dict(sorted(out.items()))

def tip_id(a, kind):
    m = re.match(rf"wowf/{kind}/(\d+)", a.attrs.get("data-iv-tooltip") or "")
    return int(m.group(1)) if m else None

def parse_dungeon(root):
    h1 = root.find("h1")
    name = h1.clean() if h1 else None
    desc = next((n.attrs.get("content") for n in root.find_all("meta")
                 if n.attrs.get("name") == "description"), "") or ""
    text = desc + " " + (root.find(cls="guide-intro").clean() if root.find(cls="guide-intro") else "")
    m = re.search(r"Level\s*(\d+)\s*[-–]\s*(\d+)", text)
    levels = [int(m.group(1)), int(m.group(2))] if m else None
    # jefes en orden: seccion "Boss Strategy"; si no, tabla de botin
    bosses, seen, in_boss = [], set(), False
    for n in root.iter():
        if n.tag == "h2":
            in_boss = "boss" in (n.attrs.get("id") or "") and "strateg" in (n.attrs.get("id") or "")
        if in_boss and n.tag == "a":
            i = tip_id(n, "npc")
            if i and i not in seen:
                seen.add(i); bosses.append({"npcId": i, "name": n.clean()})
    loot = {}
    for t in root.find_all("table"):
        ths = [th.clean().lower() for th in t.find_all("th")]
        if not ("boss" in ths and "loot" in ths):
            continue
        for tr in t.find_all("tr"):
            tds = [c for c in tr.children if c.tag == "td"]
            if len(tds) < 2:
                continue
            boss = next((tip_id(a, "npc") for a in tds[0].find_all("a") if tip_id(a, "npc")), None)
            if not boss:
                continue
            items = []
            for a in tds[1].find_all("a"):
                i = tip_id(a, "item")
                if i and i not in items:
                    items.append(i)
            loot[str(boss)] = items
            if boss not in seen:
                seen.add(boss); bosses.append({"npcId": boss, "name": tds[0].clean()})
    return {"name": name, "levels": levels, "bosses": bosses, "loot": loot}

# ---------------------------------------------------------------- Lua
def lua(v, ind=0):
    p = "  " * ind
    if v is None: return "nil"
    if isinstance(v, bool): return "true" if v else "false"
    if isinstance(v, (int, float)): return repr(v)
    if isinstance(v, str): return json.dumps(v, ensure_ascii=False)
    if isinstance(v, list):
        if not v: return "{}"
        if all(not isinstance(x, (dict, list)) for x in v):
            return "{ " + ", ".join(lua(x) for x in v) + " }"
        return "{\n" + "".join(f"{p}  {lua(x, ind + 1)},\n" for x in v) + p + "}"
    if isinstance(v, dict):
        if not v: return "{}"
        out = "{\n"
        for k in sorted(v, key=lambda k: (str(k).lstrip("-").isdigit(), str(k))):
            key = k if re.match(r"^[A-Za-z_][A-Za-z0-9_]*$", str(k)) else f"[{json.dumps(str(k))}]"
            out += f"{p}  {key} = {lua(v[k], ind + 1)},\n"
        return out + p + "}"
    raise TypeError(type(v))

HEADER = ("-- Generado automaticamente por tools/icyveins/update.py. No editar a mano.\n"
          "-- Fuente: Icy Veins (WoW Forever). Solo datos; cada entrada lleva su enlace y fecha.\n"
          "local _, ns = ...\nns.IcyVeins = ns.IcyVeins or {}\n")

def write_lua(path, name, value):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(HEADER + f"ns.IcyVeins.{name} = {lua(value)}\n")

def ensure_toc(repo, files):
    """Los TOC se generan con tools/build_toc.py: solo avisa si faltan."""
    toc = os.path.join(repo, "Allegro_Forever.toc")
    if not os.path.exists(toc):
        return "no existe Allegro_Forever.toc"
    lines = open(toc, encoding="utf-8").read().replace("\\", "/").splitlines()
    missing = [f for f in files if f not in lines]
    return ("faltan en el TOC (anadelos en tools/build_toc.py): " + ", ".join(missing)) if missing else None

# ---------------------------------------------------------------- informe
def diff(old, new, path=""):
    out = []
    if isinstance(old, dict) and isinstance(new, dict):
        for k in sorted(set(old) | set(new), key=str):
            if k not in old: out.append(f"+ {path}{k}")
            elif k not in new: out.append(f"- {path}{k}")
            elif old[k] != new[k]:
                if isinstance(old[k], dict) and len(path.split("/")) < 2:
                    out += diff(old[k], new[k], f"{path}{k}/")
                else:
                    out.append(f"~ {path}{k}")
    return out

def consensus_step(repo):
    """Rehace el consenso de fuentes (tools/consensus/update.py) con lo que se acaba de guardar de Icy Veins y devuelve
    su informe con los titulos un nivel por debajo. Un fallo aqui no tumba lo de Icy Veins: queda en el informe."""
    script = os.path.join(repo, "tools", "consensus", "update.py")
    if not os.path.exists(script):
        return ["## Consenso de fuentes", "- No existe tools/consensus/update.py"]
    out = os.path.join("/tmp", "consensus-report.md")
    try:
        if os.path.exists(out):
            os.remove(out)
        r = subprocess.run([sys.executable, script, "--repo", repo, "--report", out],
                           capture_output=True, text=True, timeout=1800)
        txt = open(out, encoding="utf-8").read() if os.path.exists(out) else (r.stdout + r.stderr)
        lines = [("#" + l) if l.startswith("#") else l for l in txt.rstrip().split("\n")]
        if r.returncode:
            lines.insert(1, f"- AVISO: tools/consensus/update.py salio con {r.returncode} (ver Fallos)")
        return lines
    except Exception as e:  # noqa
        return ["## Consenso de fuentes", f"- Fallo: {e}"]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--repo", default=".")
    ap.add_argument("--report", default="/tmp/icyveins-report.md")
    ap.add_argument("--game-version")
    ap.add_argument("--check-network", action="store_true", help="solo comprobar la red y salir")
    ap.add_argument("--no-consensus", action="store_true", help="no rehacer el consenso de fuentes al final")
    a = ap.parse_args()
    net, net_lines = check_network()
    print("\n".join(net_lines) + "\n", flush=True)
    iv_ok = net.get("Icy Veins") == "ok"
    if a.check_network:
        return 0 if all(v == "ok" for v in net.values()) else 3
    snap_path = os.path.join(a.repo, "tools/data/icyveins/snapshot.json")
    old = json.load(open(snap_path, encoding="utf-8")) if os.path.exists(snap_path) else {}
    errors = []
    new = {"meta": dict(old.get("meta", {})), "talents": {}, "stats": {}, "dungeons": {}}

    # 1. version del juego
    gv = a.game_version
    if not gv:
        try:
            for line in fetch(VERSIONS).splitlines():
                if line.startswith("eu|") or line.startswith("us|"):
                    gv = line.split("|")[5]; break
        except Exception as e:
            errors.append(f"version del juego: {e}")
    new["meta"]["gameVersion"] = gv or old.get("meta", {}).get("gameVersion")
    try:
        idx = json.loads(fetch(f"{TALENT_JSON}/index.json"))
        new["meta"]["talentDataVersion"] = idx.get("latest")
    except Exception as e:
        errors.append(f"indice de talentos: {e}")
    pages = {}

    # 2. clases (si Icy Veins esta bloqueado no se intenta: cada pagina tardaria en fallar)
    specs = {}
    if iv_ok:
        try:
            specs = discover_specs(parse(fetch(f"{BASE}/wow-forever/class-guides")))
        except Exception as e:
            errors.append(f"lista de clases: {e}")
        if not specs:
            errors.append("no se encontro ninguna especializacion")
    for key, href in specs.items():
        cls, spec = key.split(":")
        try:
            sub = subpages(parse(fetch(BASE + href)), href)
        except Exception as e:
            errors.append(f"{key} guia: {e}"); sub = subpages(Node("#root"), href)
        for kind in ("talents", "stats"):
            url = BASE + sub[kind]
            try:
                root = parse(fetch(url))
                if kind == "talents":
                    builds, errs = parse_talents(root, cls)
                    errors += [f"{key}: {x}" for x in errs]
                    if not builds: raise RuntimeError("sin builds")
                    new["talents"][key] = {"source": url, "updated": updated(root), "builds": builds}
                else:
                    st = parse_stats(root)
                    if not st: raise RuntimeError("sin prioridad de estadisticas")
                    new["stats"][key] = {"source": url, "updated": updated(root), "priorities": st}
            except Exception as e:
                errors.append(f"{key} {kind}: {e}")
                prev = old.get(kind, {}).get(key)
                if prev: new[kind][key] = prev

    # 2b. respaldo de estadisticas: MythicSim para las especializaciones que Icy Veins no dio
    used_fallback = []
    if net.get("MythicSim") == "ok":
        missing = [k for k in MS_SLUGS.values() if k not in new["stats"] or new["stats"][k].get("fallback")]
        if missing:
            ms_stats = stats_from_mythicsim(errors)
            for k in missing:
                if k in ms_stats:
                    new["stats"][k] = ms_stats[k]; used_fallback.append(k)

    # 3. mazmorras
    dl = {}
    if iv_ok:
        try:
            dl = discover_dungeons(parse(fetch(f"{BASE}/wow-forever/dungeon-and-raid-guides")))
        except Exception as e:
            errors.append(f"lista de mazmorras: {e}")
    for slug, href in dl.items():
        url = BASE + href
        try:
            root = parse(fetch(url))
            d = parse_dungeon(root)
            if not d["bosses"]: raise RuntimeError("sin jefes")
            d.update({"source": url, "updated": updated(root)})
            new["dungeons"][slug] = d
        except Exception as e:
            errors.append(f"mazmorra {slug}: {e}")
            prev = old.get("dungeons", {}).get(slug)
            if prev: new["dungeons"][slug] = prev
    for k in ("talents", "stats", "dungeons"):  # no borrar lo que dejo de listarse por un fallo
        if not new[k] and old.get(k):
            new[k] = old[k]

    # 4. escribir (si Icy Veins esta bloqueado y no habia datos suyos, no se crea Data/IcyVeins solo con MythicSim,
    # que ya esta en GearAdvisor/Data/SimWeights.lua)
    if iv_ok or old:
        os.makedirs(os.path.dirname(snap_path), exist_ok=True)
        with open(snap_path, "w", encoding="utf-8", newline="\n") as f:
            json.dump(new, f, ensure_ascii=False, indent=1, sort_keys=True); f.write("\n")
        d = os.path.join(a.repo, "Data/IcyVeins")
        write_lua(os.path.join(d, "Meta.lua"), "Meta", new["meta"])
        write_lua(os.path.join(d, "Talents.lua"), "Talents", new["talents"])
        write_lua(os.path.join(d, "StatPriority.lua"), "StatPriority", new["stats"])
        write_lua(os.path.join(d, "Dungeons.lua"), "Dungeons", new["dungeons"])
        t = ensure_toc(a.repo, [f"Data/IcyVeins/{n}.lua" for n in ("Meta", "Talents", "StatPriority", "Dungeons")])
        if t: errors.append(t)

    changes = diff(old, new)
    rep = net_lines + ["", "## Datos de Icy Veins (WoW Forever)", "",
           f"- Version del juego: {old.get('meta', {}).get('gameVersion')} -> {new['meta'].get('gameVersion')}",
           f"- Especializaciones: {len(new['talents'])} con talentos, {len(new['stats'])} con estadisticas",
           f"- Mazmorras: {len(new['dungeons'])}", "", "### Cambios"]
    rep += [f"- `{c}`" for c in changes] or ["- Ninguno"]
    if used_fallback:
        rep += ["", "### Respaldo", f"- Estadisticas de MythicSim en {len(used_fallback)} especializaciones: " + ", ".join(used_fallback)]
    if not iv_ok:
        rep += ["", "### Revisar a mano (Icy Veins no se pudo leer)", "- Talentos y mazmorras: se conservan los datos anteriores."
                if old else "- No se escribe Data/IcyVeins: no hay datos anteriores de Icy Veins (solo saldria MythicSim)."] + FALLBACK_LINKS
    if errors:
        rep += ["", "### Fallos"] + [f"- {e}" for e in errors]
    if not a.no_consensus:
        rep += [""] + consensus_step(a.repo)
    open(a.report, "w", encoding="utf-8").write("\n".join(rep) + "\n")
    print("\n".join(rep[len(net_lines):]))
    if not iv_ok:
        return 3
    return 2 if errors else 0

if __name__ == "__main__":
    sys.exit(main())
