#!/usr/bin/env python3
"""Sube el zip de una versión a CurseForge marcando todas las versiones del juego compatibles.

Uso:  python3 tools/cf_upload.py <zip> <etiqueta>        sube el archivo
      python3 tools/cf_upload.py --listar                  solo dice qué versiones marcaría

Necesita las variables de entorno CF_API_KEY (token de API) y CF_PROJECT_ID.

Qué versiones marca: lee los «## Interface:» de todos los Allegro*.toc y, para cada
juego (Retail, Mists, Cata, Wrath, Titan, TBC, Classic Era), marca todas las versiones
que CurseForge tiene entre la más baja y la más alta de los TOC; por ejemplo, con
110007 y 120107 marca todo desde 11.0.7 hasta 12.1.7. WoW Forever es un juego nuevo
y para él (y para Titan) marca todas las versiones que tenga CurseForge.

Las novedades salen de .release-notes.md (lo crea tools/release_check.py).
"""
import json
import pathlib
import re
import sys
import urllib.request
import uuid

ROOT = pathlib.Path(__file__).resolve().parent.parent
SITE = "https://wow.curseforge.com"

# Tipos de versión de CurseForge (los mismos que usa el empaquetador de BigWigs, BigWigsMods/packager)
TYPES = {"classic": 67408, "forever": 88568, "bcc": 73246, "wrath": 73713,
         "cata": 77522, "mists": 79434, "titan": 81212, "retail": 517}
# Juegos en los que se marcan todas las versiones: Forever es nuevo y Titan (3.80.x) sube de versión sin que cambie
# la interfaz del TOC (38000), así que también se marca la 3.80.2 que marcaban las subidas a mano
ALL_VERSIONS = {"forever", "titan"}


def game_type(interface):
    s = str(interface)
    if len(s) == 5:
        if s.startswith("380"):
            return "titan"
        return {"11": "classic", "16": "forever", "20": "bcc", "30": "wrath",
                "40": "cata", "50": "mists"}.get(s[:2], "retail")
    return "retail"


def as_tuple(interface):
    i = int(interface)
    return (i // 10000, (i // 100) % 100, i % 100)


def toc_interfaces():
    found = set()
    for toc in ROOT.glob("Allegro*.toc"):
        m = re.search(r"^## Interface:\s*(.+)$", toc.read_text(encoding="utf-8-sig"), re.M)
        if m:
            found.update(int(v) for v in re.findall(r"\d+", m.group(1)))
    return found


def name_tuple(name):
    m = re.fullmatch(r"(\d+)\.(\d+)\.(\d+)", name.strip())
    return tuple(int(x) for x in m.groups()) if m else None


def pick(cf_versions, interfaces):
    """Devuelve {tipo: [(nombre, id), ...]} con las versiones de CurseForge que se marcan."""
    ranges = {}
    for i in interfaces:
        t = game_type(i)
        lo, hi = ranges.get(t, (as_tuple(i), as_tuple(i)))
        ranges[t] = (min(lo, as_tuple(i)), max(hi, as_tuple(i)))
    chosen = {}
    for t, (lo, hi) in ranges.items():
        of_type = [v for v in cf_versions if v.get("gameVersionTypeID") == TYPES[t] and name_tuple(v.get("name", ""))]
        if t in ALL_VERSIONS:
            sel = of_type
        else:
            sel = [v for v in of_type if lo <= name_tuple(v["name"]) <= hi]
        if not sel and of_type:
            # CurseForge aún no tiene ninguna de esas versiones: la más nueva por debajo, o la más nueva
            below = [v for v in of_type if name_tuple(v["name"]) <= hi]
            sel = [max(below or of_type, key=lambda v: name_tuple(v["name"]))]
            print(f"Aviso: CurseForge no tiene versiones de {t} entre {'.'.join(map(str, lo))} y "
                  f"{'.'.join(map(str, hi))}; uso {sel[0]['name']}", file=sys.stderr)
        if sel:
            chosen[t] = sorted(((v["name"], v["id"]) for v in sel), key=lambda x: name_tuple(x[0]))
        else:
            print(f"Aviso: CurseForge no tiene ninguna versión de {t}", file=sys.stderr)
    return chosen


def api(path, token, data=None, headers=None):
    req = urllib.request.Request(SITE + path, data=data, headers={"x-api-token": token, **(headers or {})})
    with urllib.request.urlopen(req, timeout=120) as r:
        return r.status, r.read()


def release_type(tag):
    t = tag.lower()
    return "alpha" if "alpha" in t else "beta" if "beta" in t else "release"


def main():
    import os
    token = os.environ.get("CF_API_KEY", "")
    project = os.environ.get("CF_PROJECT_ID", "")
    if not token:
        sys.exit("Falta CF_API_KEY")
    _, body = api("/api/game/wow/versions", token)
    chosen = pick(json.loads(body), toc_interfaces())
    for t, vs in sorted(chosen.items()):
        print(f"{t}: {', '.join(n for n, _ in vs)}")
    ids = [i for vs in chosen.values() for _, i in vs]
    if not ids:
        sys.exit("No hay ninguna versión del juego que marcar")
    if sys.argv[1:2] == ["--listar"]:
        return
    if len(sys.argv) != 3 or not project.isdigit():
        sys.exit(__doc__)
    zip_path, tag = pathlib.Path(sys.argv[1]), sys.argv[2]
    notes = ROOT / ".release-notes.md"
    meta = {
        "displayName": f"Allegro-{tag.lstrip('vV')}",  # como las subidas a mano (Allegro-1.4.2.zip)
        "gameVersions": ids,
        "releaseType": release_type(tag),
        "changelog": notes.read_text(encoding="utf-8") if notes.exists() else tag,
        "changelogType": "markdown",
    }
    boundary = uuid.uuid4().hex
    parts = [
        f"--{boundary}\r\nContent-Disposition: form-data; name=\"metadata\"\r\n\r\n".encode(),
        json.dumps(meta).encode(), b"\r\n",
        f"--{boundary}\r\nContent-Disposition: form-data; name=\"file\"; filename=\"{zip_path.name}\"\r\n"
        "Content-Type: application/zip\r\n\r\n".encode(),
        zip_path.read_bytes(), f"\r\n--{boundary}--\r\n".encode(),
    ]
    try:
        status, body = api(f"/api/projects/{project}/upload-file", token, b"".join(parts),
                           {"Content-Type": f"multipart/form-data; boundary={boundary}"})
    except urllib.error.HTTPError as e:
        sys.exit(f"CurseForge respondió {e.code}: {e.read().decode(errors='replace')[:500]}")
    print(f"Subido {zip_path.name} ({meta['releaseType']}) a CurseForge: {body.decode(errors='replace')}")


if __name__ == "__main__":
    main()
