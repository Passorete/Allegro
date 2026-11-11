#!/usr/bin/env python3
"""Importa las guías gratuitas de subida de nivel (repositorio público, licencia CC BY-NC-SA 4.0)
al formato de Tempo Suite. Ver Guides/Content/LICENSE.txt para la autoría.

Uso:  python3 tools/import_guides.py <carpeta del repositorio de guías>

Toma las mismas guías que carga el addon original en cada versión del juego (sus listas
Guides/GuideList-*.xml) y la traducción al español si existe (lang/Guides-esES/...). Cambios:
  - la forma de registrar cada guía y la elección de idioma;
  - fuera los comentarios, los enlaces externos y las referencias a otros programas;
  - otros nombres para los grupos y otros códigos de color;
  - el texto de los pasos se guarda comprimido (tools/guidepack.py).
Después: python3 tools/build_toc.py
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import guidepack  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, "Guides", "Content")

# versión de Tempo Suite -> lista de guías del original
FLAVORS = {"Vanilla": "classic", "TBC": "tbc", "Forever": "forever"}
# carpeta del original -> conjunto de Tempo Suite (lo que no está aquí no se importa)
SETS = [
    (re.compile(r"^Guides/forever/dungeon/[^/]+\.lua$"), "foreverdungeon"),
    (re.compile(r"^Guides/forever/[^/]+\.lua$"), "forever"),
    (re.compile(r"^Guides/SurvivalGuide/[^/]+\.lua$"), "survival"),
    (re.compile(r"^Guides/tbc/(?!Herbalism|Mining|Skinning)[^/]+\.lua$"), "tbc"),
    (re.compile(r"^Guides/Classic-(Alliance|Horde)-[^/]+\.lua$"), "classic"),
]
# guías que no son para la versión: las de Forever solo en Forever
ONLY = {"forever": {"Forever"}, "foreverdungeon": {"Forever"}}

COLORS = {"WARN": "w", "FRIENDLY": "f", "ENEMY": "e", "LOOT": "l", "PICK": "p", "BUY": "b"}
DROP_CMDS = re.compile(r"^\.(link|clicknext)\b")
BRAND = re.compile(r"\b(RestedXP|RXP)\s+")
HEAD = "-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt\nlocal _, TS = ...\n"
GUIDE_RX = re.compile(r"RXPGuides\.RegisterGuide\(?\s*\[(=*)\[(.*?)\]\1\]\s*\)?", re.S)


def safe_name(name):
    name = BRAND.sub("", name)
    name = re.sub(r"^RestedXP-", "", name)
    return re.sub(r"[^A-Za-z0-9_\-]+", "_", name)


# frases que nombran otros programas: se quitan o se dicen sin nombrarlos
REWRITE = [
    ("any autocomplete functions from addons such as Questie or Leatrix Plus", "any quest autocomplete functions"),
    ("cualquier función de autocompletar de addons como Questie o Leatrix Plus", "cualquier función de autocompletar misiones"),
]
DROP_TEXT = re.compile(r"itemrack", re.I)
OTHER_ADDONS = re.compile(r"RXP|RestedXP|Questie|Leatrix|ItemRack|\bPawn\b|TomTom|GearScore|Zygor|Ardent", re.I)


def clean_line(line):
    line = line.strip()
    if not line or line.startswith("--") or DROP_TEXT.search(line):
        return None
    for a, b in REWRITE:
        line = line.replace(a, b)
    line = re.sub(r"\s+--.*$", "", line)
    if DROP_CMDS.match(line) or re.match(r"^#groupid\b", line):
        return None
    line = re.sub(r"\|cRXP_([A-Z]+)_", lambda m: "|c#" + COLORS[m.group(1)] if m.group(1) in COLORS else m.group(0), line)
    if line.startswith("#"):
        line = BRAND.sub("", line)
    return line


def clean_guide(body):
    out = [ln for ln in (clean_line(x) for x in body.split("\n")) if ln is not None]
    return "\n" + "\n".join(out) + "\n"


def convert(src, lang, has_es):
    head = HEAD
    if lang == "es":
        head += 'if TS.Guide.lang ~= "es" then return end\n'
    elif has_es:
        head += 'if TS.Guide.lang == "es" then return end\n'
    pos, parts = 0, []
    for m in GUIDE_RX.finditer(src):
        # código suelto antes de la guía: solo se queda la comprobación de facción
        for line in src[pos:m.start()].split("\n"):
            line = line.strip()
            if line.startswith("local faction") or re.match(r'^if faction == "(Horde|Alliance)" then return end$', line):
                if line + "\n" not in head:
                    head += line + "\n"
        parts.append("TS.Guide:Register([[" + clean_guide(m.group(2)) + "]])")
        pos = m.end()
    if not parts:
        return None
    text = head + "\n".join(parts) + "\n"
    bad = [m.group(0) for m in re.finditer(r".{0,30}(?:" + OTHER_ADDONS.pattern + r").{0,30}", text, re.I)
           if not re.search(r"spawn", m.group(0), re.I)]
    if bad:
        raise SystemExit("queda el nombre de otro programa: " + repr(bad[:3]))
    return guidepack.pack_file(text.encode("utf-8"))


def guide_list(repo, kind):
    with open(os.path.join(repo, "Guides", f"GuideList-{kind}.xml"), encoding="utf-8") as f:
        return [p.replace("\\", "/") for p in dict.fromkeys(re.findall(r'file="([^"]+)"', f.read()))]


def main():
    if len(sys.argv) < 2:
        raise SystemExit(__doc__)
    repo = sys.argv[1]
    done = {}       # archivo del original -> archivos de Tempo Suite
    lists = {}
    for flavor, kind in FLAVORS.items():
        lists[flavor] = []
        for rel in guide_list(repo, kind):
            set_name = next((s for rx, s in SETS if rx.match(rel)), None)
            if not set_name or (set_name in ONLY and flavor not in ONLY[set_name]):
                continue
            if rel not in done:
                done[rel] = []
                es_rel = "lang/Guides-esES/" + rel[len("Guides/"):]
                has_es = os.path.isfile(os.path.join(repo, es_rel))
                base = safe_name(os.path.splitext(os.path.basename(rel))[0])
                for lang, path in (("en", rel), ("es", es_rel if has_es else None)):
                    if not path:
                        continue
                    with open(os.path.join(repo, path), encoding="utf-8-sig") as f:
                        text = convert(f.read(), lang, has_es)
                    if not text:
                        continue
                    out_rel = f"{set_name}/{lang}/{base}.lua"
                    full = os.path.join(OUT, out_rel)
                    os.makedirs(os.path.dirname(full), exist_ok=True)
                    with open(full, "wb") as f:
                        f.write(text)
                    done[rel].append(out_rel)
            lists[flavor].extend(done[rel])
    for flavor, files in lists.items():
        lines = ['<Ui xmlns="http://www.blizzard.com/wow/ui/">']
        lines += [f'\t<Script file="{p.replace("/", chr(92))}"/>' for p in files]
        lines.append("</Ui>")
        with open(os.path.join(OUT, f"{flavor}.xml"), "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(lines) + "\n")
        print(f"{flavor}: {len(files)} archivos")


if __name__ == "__main__":
    main()
