#!/usr/bin/env python3
"""Crea dist/Allegro-<versión>.zip para instalar de una vez.

Uso:  python3 tools/package.py

El zip lleva solo la carpeta Allegro del repo (el addon) más el LICENSE de la raíz;
nada de docs/ ni tools/. Es el mismo zip que publica .github/workflows/release.yml
en CurseForge y en las releases de GitHub.
"""
import os
import re
import subprocess
import zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ADDON = "Allegro/"  # carpeta del addon dentro del repo; en el zip se llama igual


def version():
    with open(os.path.join(ROOT, "tools", "build_toc.py"), encoding="utf-8") as f:
        return re.search(r'VERSION = "([^"]+)"', f.read()).group(1)


def main():
    files = subprocess.check_output(["git", "-C", ROOT, "ls-files", ADDON], text=True).splitlines()
    out = os.path.join(ROOT, "dist", f"Allegro-{version()}.zip")
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
        for rel in files:
            z.write(os.path.join(ROOT, rel), rel)
        z.write(os.path.join(ROOT, "LICENSE"), ADDON + "LICENSE")
    print(f"{out}: {len(files) + 1} archivos")


if __name__ == "__main__":
    main()
