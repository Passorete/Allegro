#!/usr/bin/env python3
"""Crea dist/Allegro-<versión>.zip para instalar de una vez.

Uso:  python3 tools/package.py

El zip lleva solo la carpeta Allegro, sin lo que es de desarrollo (tools/, archivos que
empiezan por punto, docs de publicación). Es el mismo zip que publica .github/workflows/release.yml
en CurseForge y en las releases de GitHub.
"""
import os
import re
import subprocess
import zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEV_FILES = {"docs/CURSEFORGE.md", "docs/INVENTARIO.md"}


def version():
    with open(os.path.join(ROOT, "tools", "build_toc.py"), encoding="utf-8") as f:
        return re.search(r'VERSION = "([^"]+)"', f.read()).group(1)


def main():
    files = subprocess.check_output(["git", "-C", ROOT, "ls-files"], text=True).splitlines()
    out = os.path.join(ROOT, "dist", f"Allegro-{version()}.zip")
    os.makedirs(os.path.dirname(out), exist_ok=True)
    n = 0
    with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
        for rel in files:
            if rel.startswith("tools/") or rel in DEV_FILES or any(p.startswith(".") for p in rel.split("/")):
                continue
            z.write(os.path.join(ROOT, rel), "Allegro/" + rel)
            n += 1
    print(f"{out}: {n} archivos")


if __name__ == "__main__":
    main()
