#!/bin/sh
# Render de la interfaz: tools/sim/render.sh <VERSIÓN> <carpeta> [páginas]  (p. ej. FOREVER /tmp/ui HOME,GEAR)
set -e
FLAVOR=${1:-FOREVER}
OUT=${2:-/tmp/tempo_ui}
rm -rf "$OUT"
SIM_RENDER="$OUT" SIM_RENDER_ONLY="$3" lua5.1 tools/sim/run.lua "$FLAVOR" full | tail -1
python3 tools/sim/media.py "$OUT"
node tools/sim/shot.js "$OUT" "${SCALE:-1}"
ls "$OUT"/*.png | wc -l
