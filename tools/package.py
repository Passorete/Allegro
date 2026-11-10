#!/usr/bin/env python3
"""Crea dist/TempoSuite-<versión>.zip para instalar de una vez.

Uso:  python3 tools/package.py [carpeta QuestieDB]

El zip lleva la carpeta TempoSuite (sin tools/) y, si se indica, la carpeta QuestieDB tal cual
(la versión publicada del addon QuestieDB, sin tocar, con su LICENSE.md y gpl-3.0.md).
QuestieDB es un addon aparte con licencia GPL-3.0 (https://github.com/Questie/QuestieDB);
Tempo Suite solo lo usa en el juego a través de su API pública (LibQuestieDB).
"""
import os
import re
import subprocess
import sys
import zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def version():
    with open(os.path.join(ROOT, "tools", "build_toc.py"), encoding="utf-8") as f:
        return re.search(r'VERSION = "([^"]+)"', f.read()).group(1)


def main():
    qdb = sys.argv[1] if len(sys.argv) > 1 else None
    if qdb:
        toc = [n for n in os.listdir(qdb) if n.startswith("QuestieDB") and n.endswith(".toc")]
        if not toc:
            raise SystemExit("La carpeta indicada no parece QuestieDB (no hay QuestieDB*.toc): " + qdb)
        lic = [n for n in os.listdir(qdb) if n.lower().startswith(("license", "gpl"))]
        if not lic:
            raise SystemExit("QuestieDB debe ir con su licencia (LICENSE.md / gpl-3.0.md) y no la encuentro.")
    files = subprocess.check_output(["git", "-C", ROOT, "ls-files"], text=True).splitlines()
    out = os.path.join(ROOT, "dist", f"TempoSuite-{version()}.zip")
    os.makedirs(os.path.dirname(out), exist_ok=True)
    n = 0
    with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
        for rel in files:
            if rel.startswith("tools/") or rel in (".gitignore",):
                continue
            z.write(os.path.join(ROOT, rel), "TempoSuite/" + rel)
            n += 1
        if qdb:
            for base, _, names in os.walk(qdb):
                for name in names:
                    full = os.path.join(base, name)
                    rel = os.path.relpath(full, qdb).replace(os.sep, "/")
                    if rel.startswith(".git/") or rel == ".git":
                        continue
                    z.write(full, "QuestieDB/" + rel)
                    n += 1
    print(f"{out}: {n} archivos" + (" (con QuestieDB)" if qdb else ""))


if __name__ == "__main__":
    main()
