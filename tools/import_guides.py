#!/usr/bin/env python3
"""Importa las guías gratuitas de RestedXP (RXPGuides) al formato de Tempo Suite.

Uso:  python3 tools/import_guides.py <carpeta RXPGuides>

Las guías de RestedXP se publican con licencia Creative Commons BY-NC-SA 4.0. Este script:
  - copia el TEXTO de cada guía tal cual (no lo modifica),
  - cambia solo la llamada de registro (RXPGuides.RegisterGuide -> TS.Guide:Register) y la
    comprobación de idioma, y añade una cabecera con la autoría y la licencia,
  - deja el texto de la licencia en Guides/Content/LICENSE.txt,
  - genera una lista XML por versión del juego (Guides/Content/<Version>.xml) para el TOC.
No copia ningún código del addon RestedXP: el motor que lee las guías es de Tempo Suite.
"""
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, "Guides", "Content")

# conjunto -> (carpeta en inglés, carpeta en español, filtro de archivos)
SETS = {
    "classic": ("Guides", "lang/Guides-esES", re.compile(r"^Classic-(Alliance|Horde)-.*\.lua$")),
    "survival": ("Guides/SurvivalGuide", "lang/Guides-esES/SurvivalGuide", re.compile(r".*\.lua$")),
    "tbc": ("Guides/tbc", "lang/Guides-esES/tbc", re.compile(r"^(?!Herbalism|Mining|Skinning).*\.lua$")),
    "forever": ("Guides/forever", "lang/Guides-esES/forever", re.compile(r".*\.lua$")),
}
# versión del juego -> conjuntos que carga
FLAVORS = {
    "Vanilla": ["classic", "survival"],
    "TBC": ["classic", "survival", "tbc"],
    "Forever": ["forever"],
}

HEADER = """-- Guía de RestedXP (https://github.com/RestedXP/RXPGuides) · © RestedXP
-- Licencia Creative Commons BY-NC-SA 4.0: ver Guides/Content/LICENSE.txt
-- Origen: {src}
-- Cambios para Tempo Suite: solo la forma de registrarla y la elección de idioma.
-- El texto de la guía es el original de RestedXP.
local _, TS = ...
"""

RXP_LOCALE_LINES = [
    re.compile(r"^local L = GetLocale\(\) if L and RXP\.enabledLocale\[L\] then return end\s*$", re.M),
    re.compile(r'^if GetLocale\(\) ~= "esES" and GetLocale\(\) ~= "esMX" then return end\s*$', re.M),
]


def safe_name(name):
    return re.sub(r"[^A-Za-z0-9_\-]+", "_", name)


def convert(text, src, lang, has_es):
    for rx in RXP_LOCALE_LINES:
        text = rx.sub("", text)
    if "RXP." in text.replace("RXP.enabledLocale", ""):
        raise SystemExit("referencia a RXP sin convertir en " + src)
    text = text.replace("RXPGuides.RegisterGuide(", "TS.Guide:Register(")
    if lang == "es":
        check = 'if TS.Guide.lang ~= "es" then return end\n'
    elif has_es:
        check = 'if TS.Guide.lang == "es" then return end\n'
    else:
        check = ""
    return HEADER.format(src=src) + check + text.lstrip("﻿")


def main():
    if len(sys.argv) < 2:
        raise SystemExit(__doc__)
    rxp = sys.argv[1]
    os.makedirs(OUT, exist_ok=True)
    produced = {}
    for set_name, (en_dir, es_dir, rx) in SETS.items():
        en_path, es_path = os.path.join(rxp, en_dir), os.path.join(rxp, es_dir)
        files = []
        for fname in sorted(os.listdir(en_path)):
            full = os.path.join(en_path, fname)
            if not (os.path.isfile(full) and rx.match(fname)):
                continue
            es_full = os.path.join(es_path, fname)
            has_es = os.path.isfile(es_full)
            base = safe_name(os.path.splitext(fname)[0])
            for lang, path in (("en", full), ("es", es_full if has_es else None)):
                if not path:
                    continue
                with open(path, encoding="utf-8-sig") as f:
                    text = f.read()
                rel = os.path.relpath(path, rxp).replace(os.sep, "/")
                out_rel = f"{set_name}/{lang}/{base}.lua"
                out_full = os.path.join(OUT, out_rel)
                os.makedirs(os.path.dirname(out_full), exist_ok=True)
                with open(out_full, "w", encoding="utf-8", newline="\n") as f:
                    f.write(convert(text, "RXPGuides/" + rel, lang, has_es))
                files.append(out_rel)
        produced[set_name] = files
        print(f"{set_name}: {len(files)} archivos")
    for flavor, sets in FLAVORS.items():
        lines = ['<Ui xmlns="http://www.blizzard.com/wow/ui/">']
        for s in sets:
            for rel in produced[s]:
                lines.append(f'\t<Script file="{rel.replace("/", chr(92))}"/>')
        lines.append("</Ui>")
        with open(os.path.join(OUT, f"{flavor}.xml"), "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(lines) + "\n")
    lic = os.path.join(rxp, "LICENSE")
    with open(lic, encoding="utf-8") as f:
        license_text = f.read()
    with open(os.path.join(OUT, "LICENSE.txt"), "w", encoding="utf-8", newline="\n") as f:
        f.write("Las guías de esta carpeta son de RestedXP (https://github.com/RestedXP/RXPGuides),\n"
                "© RestedXP, y se distribuyen con la misma licencia con la que las publica RestedXP:\n"
                "Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International.\n"
                "Uso no comercial. Tempo Suite solo ha cambiado la forma de registrarlas.\n\n")
        f.write(license_text)


if __name__ == "__main__":
    main()
