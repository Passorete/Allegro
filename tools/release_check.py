#!/usr/bin/env python3
"""Comprueba que todo cuadra antes de publicar una versión y prepara sus notas.

Uso:  python3 tools/release_check.py [etiqueta]

- La versión sale de VERSION en tools/build_toc.py.
- Todos los Allegro/Allegro*.toc deben llevar esa misma «## Version:» (si no, falta
  ejecutar tools/build_toc.py).
- Si se da una etiqueta (p. ej. v1.0.1), debe ser esa versión con o sin «v».
- CHANGELOG.md debe tener una sección «## <versión>»; su contenido se copia a
  .release-notes.md: son las novedades de CurseForge y de la release de GitHub.

Escribe la etiqueta que toca (v<versión>) en la salida estándar.
"""
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent


def fail(msg):
    print(f"::error::{msg}", file=sys.stderr)
    sys.exit(1)


def main():
    build = (ROOT / "tools" / "build_toc.py").read_text(encoding="utf-8")
    version = re.search(r'^VERSION = "([^"]+)"', build, re.M).group(1)

    for toc in sorted((ROOT / "Allegro").glob("Allegro*.toc")):
        m = re.search(r"^## Version:\s*(\S+)", toc.read_text(encoding="utf-8-sig"), re.M)
        if not m or m.group(1) != version:
            fail(f"{toc.name} dice versión {m.group(1) if m else '(ninguna)'} y tools/build_toc.py dice {version}. "
                 "Ejecuta python3 tools/build_toc.py y sube el cambio.")

    if len(sys.argv) > 1 and sys.argv[1]:
        tag = sys.argv[1]
        if tag.lstrip("vV") != version:
            fail(f"La etiqueta {tag} no coincide con la versión del addon ({version}). "
                 "Cambia VERSION en tools/build_toc.py o usa la etiqueta v" + version + ".")

    changelog = (ROOT / "CHANGELOG.md").read_text(encoding="utf-8")
    m = re.search(r"^## " + re.escape(version) + r"\b.*?$(.*?)(?=^## |\Z)", changelog, re.M | re.S)
    if not m or not m.group(1).strip():
        fail(f"CHANGELOG.md no tiene una sección «## {version}». Escribe las novedades de esta versión antes de publicarla.")
    notes = m.group(1).strip() + "\n"  # sin el título: la release ya se llama como la versión
    (ROOT / ".release-notes.md").write_text(notes, encoding="utf-8")

    print(f"v{version}")


if __name__ == "__main__":
    main()
