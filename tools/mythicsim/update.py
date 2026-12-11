#!/usr/bin/env python3
"""Pesos simulados de MythicSim (WoW Forever) para GearAdvisor.

Lee la pagina de prioridad de estadisticas de cada especializacion de dano en
https://mythicsim.com/wow-forever/stat-priority/<spec> y guarda solo los numeros
medidos (dano por punto respecto a la estadistica de referencia, y por 1 % en
las de indice), con la version del cliente y la fecha. Nunca copia texto.

Uso: python3 tools/mythicsim/update.py [--repo .] [--report /tmp/ms-report.md]
Salida: 0 = ok, 2 = alguna pagina fallo (se conserva el dato anterior).
"""
import argparse, html, json, os, re, sys, time, urllib.request

BASE = "https://mythicsim.com/wow-forever/stat-priority/"
UA = ("Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
      "(KHTML, like Gecko) Chrome/131.0 Safari/537.36")
OUT = "GearAdvisor/Data/SimWeights.lua"

# Especializacion de Allegro -> pagina de MythicSim (las 20 de dano)
SPECS = {
    "WARRIOR_ARMS": "arms-warrior", "WARRIOR_FURY": "warrior",
    "PALADIN_RETRIBUTION": "retribution-paladin",
    "HUNTER_BEASTMASTERY": "hunter", "HUNTER_MARKSMANSHIP": "marksmanship-hunter",
    "HUNTER_SURVIVAL": "survival-hunter",
    "ROGUE_ASSASSINATION": "assassination-rogue", "ROGUE_COMBAT": "combat-rogue",
    "ROGUE_SUBTLETY": "subtlety-rogue", "PRIEST_SHADOW": "shadow-priest",
    "SHAMAN_ELEMENTAL": "elemental-shaman", "SHAMAN_ENHANCEMENT": "enhancement-shaman",
    "MAGE_ARCANE": "arcane-mage", "MAGE_FIRE": "fire-mage", "MAGE_FROST": "frost-mage",
    "WARLOCK_AFFLICTION": "affliction-warlock", "WARLOCK_DEMONOLOGY": "demonology-warlock",
    "WARLOCK_DESTRUCTION": "destruction-warlock",
    "DRUID_BALANCE": "balance-druid", "DRUID_FERAL": "feral-druid",
}

# Nombre en MythicSim -> clave de Allegro. Las de indice se guardan por 1 %.
STATS = {
    "Spell damage": "SP", "Strength": "STR", "Agility": "AGI", "Intellect": "INT",
    "Spirit": "SPI", "Stamina": "STA", "Attack power": "AP", "Ranged attack power": "RAP",
    "Feral attack power": "FERALAP", "Mana per 5": "MP5", "Weapon damage": "WEAPON",
    "Hit rating": "HITPCT", "Spell hit rating": "SPELLHITPCT", "Crit rating": "CRITPCT",
    "Spell crit rating": "SPELLCRITPCT", "Haste rating": "HASTEPCT",
    "Spell haste rating": "SPELLHASTEPCT", "Expertise rating": "EXPPCT",
    "Arcane spell damage": "ARCANE", "Fire spell damage": "FIRE", "Frost spell damage": "FROST",
    "Shadow spell damage": "SHADOW", "Nature spell damage": "NATURE", "Holy spell damage": "HOLY",
    # Nombres cortos: solo en la lista "sin efecto" (ya al tope en su equipo)
    "Hit": "HITPCT", "Spell hit": "SPELLHITPCT", "Expertise": "EXPPCT",
}
RATING_PER_PCT = {"HITPCT": 10, "SPELLHITPCT": 10, "CRITPCT": 14, "SPELLCRITPCT": 14,
                  "HASTEPCT": 10, "SPELLHASTEPCT": 10, "EXPPCT": 10}


def fetch(url, tries=3):
    last = None
    for i in range(tries):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": UA})
            with urllib.request.urlopen(req, timeout=30) as r:
                data = r.read().decode("utf-8", "replace")
            time.sleep(1.0)
            return data
        except Exception as e:  # noqa
            last = e
            time.sleep(2 * (i + 1))
    raise RuntimeError(f"{url}: {last}")


def text_of(page):
    t = re.sub(r"<script.*?</script>|<style.*?</style>", " ", page, flags=re.S)
    t = html.unescape(re.sub(r"<[^>]+>", " ", t))
    return re.sub(r"\s+", " ", t)


NAMES = sorted(STATS, key=len, reverse=True)
ROW = re.compile(r"(?:^|\s)\d+ (" + "|".join(re.escape(n) for n in NAMES) + r")"
                 r"(?: 1% \((\d+) rating\) = [\d.]+ [A-Za-z ]+?)?(?: reference| EP 1)? (-?[\d.]+) (-?[\d.]+) ± [\d.]+")
LOOSE = re.compile(r"(" + "|".join(re.escape(n) for n in NAMES) + r") (-?[\d.]+) (-?[\d.]+) ± [\d.]+")


def parse(page):
    t = text_of(page)
    out = {}
    m = re.search(r"Client (1\.\d+\.\d+\.\d+)", t)
    out["client"] = m.group(1) if m else None
    m = re.search(r"pinned ([A-Z][a-z]+ \d+, \d{4})", t)
    out["pinned"] = m.group(1) if m else None
    m = re.search(r"weights, damage EP: ([A-Za-z ]+?) = 1", t)
    if not m:
        raise ValueError("sin tabla de pesos de dano")
    ref = STATS.get(m.group(1).strip())
    out["ref"] = ref
    m = re.search(r"on the (.{3,60}?) reference build", t)
    out["build"] = m.group(1).strip() if m else None
    # Solo la primera tabla (dano), hasta los topes o la tabla de amenaza
    i = t.find("# Stat EP")
    j = min(x for x in (t.find("Hit and expertise caps", i), t.find("threat EP", i), len(t)) if x > 0)
    table = t[i:j]
    dps, ref_dps = {}, None
    for name, _rating, _ep, per_pt in ROW.findall(table):
        dps[STATS[name]] = float(per_pt)
    nf = table.find("Not in the line")
    if nf > 0:
        for name, _ep, per_pt in LOOSE.findall(table[nf:]):
            dps.setdefault(STATS[name], float(per_pt))
    zero = re.search(r"measured at exactly zero\): ([^.]+)\.", table)
    if zero:
        for n in zero.group(1).split(","):
            k = STATS.get(n.strip())
            if k:
                dps.setdefault(k, 0.0)
    ref_dps = dps.get(ref)
    if not ref_dps:
        raise ValueError("sin la estadistica de referencia")
    ep = {}
    for k, v in dps.items():
        e = v / ref_dps * RATING_PER_PCT.get(k, 1)
        ep[k] = round(e, 3 if abs(e) < 10 else 2)
    out["ep"] = ep
    return out


def lua_table(data, meta):
    lines = ["-- GearAdvisor - Data/SimWeights.lua (generado por tools/mythicsim/update.py; no editar a mano)",
             "-- Pesos de dano medidos por MythicSim en WoW Forever: dano por punto respecto a la estadistica",
             "-- de referencia (ref = 1); golpe, critico, celeridad y pericia, por cada 1 %. Weights.lua los pasa",
             "-- a la escala de Allegro. Fuente: " + BASE,
             "local _, TS = ...; local ns = TS.GA", "",
             "ns.SIM_WEIGHTS = {",
             f'\tsource = "MythicSim", url = "{BASE}", date = "{meta["date"]}", client = "{meta["client"]}",',
             "\tspecs = {"]
    for spec in sorted(data):
        d = data[spec]
        ep = ", ".join(f"{k} = {d['ep'][k]:g}" for k in sorted(d["ep"]))
        build = (d.get("build") or "").replace('"', "'")
        lines.append(f'\t\t{spec} = {{ ref = "{d["ref"]}", build = "{build}", {ep} }},')
    lines += ["\t},", "}", ""]
    return "\n".join(lines)


def read_old(path):
    if not os.path.exists(path):
        return {}
    old = {}
    for m in re.finditer(r"\t\t(\w+) = \{ (.*?) \},\n", open(path, encoding="utf-8").read()):
        old[m.group(1)] = m.group(2)
    return old


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--repo", default=".")
    ap.add_argument("--report")
    a = ap.parse_args()
    path = os.path.join(a.repo, OUT)
    data, errors, clients = {}, [], set()
    for spec, slug in SPECS.items():
        try:
            data[spec] = parse(fetch(BASE + slug))
            clients.add(data[spec]["client"])
        except Exception as e:  # noqa
            errors.append(f"{spec} ({slug}): {e}")
    if not data:
        print("MythicSim: no se pudo leer ninguna pagina", file=sys.stderr)
        for e in errors:
            print("  " + e, file=sys.stderr)
        return 2
    old = read_old(path)
    if errors and old:
        print("MythicSim: faltan paginas; se conserva el archivo anterior", file=sys.stderr)
        for e in errors:
            print("  " + e, file=sys.stderr)
        return 2
    meta = {"date": time.strftime("%Y-%m-%d"), "client": ", ".join(sorted(c for c in clients if c))}
    text = lua_table(data, meta)
    new = {}
    for m in re.finditer(r"\t\t(\w+) = \{ (.*?) \},\n", text):
        new[m.group(1)] = m.group(2)
    changed = [s for s in new if old.get(s) != new[s]]
    if changed or not old:
        with open(path, "w", encoding="utf-8") as f:
            f.write(text)
    rep = [f"# MythicSim ({meta['date']}, cliente {meta['client']})", "",
           f"Especializaciones leidas: {len(data)} de {len(SPECS)}.",
           "Cambiadas: " + (", ".join(changed) if changed and old else ("todas (archivo nuevo)" if not old else "ninguna"))]
    if errors:
        rep += ["", "Errores:"] + [f"- {e}" for e in errors]
    out = "\n".join(rep) + "\n"
    if a.report:
        open(a.report, "w", encoding="utf-8").write(out)
    print(out)
    return 2 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
