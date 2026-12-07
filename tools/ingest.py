#!/usr/bin/env python3
"""Lee el bloque de datos que copia la suite en el juego (/allegro datos) y lo resume.

Uso:
    python3 tools/ingest.py pegado.txt [más.txt ...] [--json salida.json]
    python3 tools/ingest.py - < pegado.txt

El bloque empieza por "##ALLEGRO-DATOS v1 | ..." y acaba en "##FIN". Puede haber varios bloques seguidos
(varias sesiones pegadas juntas) y basura alrededor (texto del chat): se ignora. Los apuntes repetidos
entre bloques (copiar todo dos veces) se cuentan una sola vez.

El resumen va ordenado por lo que más sirve para mejorar la suite:
  1. desacuerdos de equipo (te pusiste algo que puntuamos peor) y recompensas distintas a la recomendada;
  2. líneas de objetos que no sabemos leer y datos que faltan;
  3. errores;
  4. tus notas;
  5. mazmorras, niveles, combates, botín y rendimiento.
"""
import json
import re
import sys
from collections import Counter, defaultdict

HEAD = re.compile(r"^##ALLEGRO-DATOS v(\d+)\s*\|(.*)$")
EVENT = re.compile(r"^(\w+) (\d{4}-\d\d-\d\d \d\d:\d\d) \| (.*)$")
COUNTED = re.compile(r"^(linea|falta|error) x(\d+) \| (.*)$")


def fields(rest):
    """'a=1 | b=dos | suelto' -> ({'a': '1', 'b': 'dos'}, ['suelto'])"""
    out, loose = {}, []
    for part in rest.split(" | "):
        part = part.strip()
        if not part:
            continue
        k, sep, v = part.partition("=")
        if sep and re.fullmatch(r"[a-z_]+", k):
            out[k] = v
        else:
            loose.append(part)
    return out, loose


def parse(text):
    """Devuelve la lista de bloques: {'cabecera': {...}, 'apuntes': [...]}"""
    blocks, cur = [], None
    for raw in text.splitlines():
        line = raw.strip()
        # el chat puede añadir "[12:00] Nombre: " delante; se busca la marca en cualquier sitio
        if "##ALLEGRO-DATOS" in line:
            line = line[line.index("##ALLEGRO-DATOS"):]
        m = HEAD.match(line)
        if m:
            head, _ = fields(m.group(2))
            head["formato"] = m.group(1)
            cur = {"cabecera": head, "apuntes": []}
            blocks.append(cur)
            continue
        if cur is None or not line:
            continue
        if line.startswith("##FIN"):
            cur = None
            continue
        if line.startswith("#"):
            continue  # título de sección
        m = COUNTED.match(line)
        if m:
            cat, n, rest = m.group(1), int(m.group(2)), m.group(3)
            f, loose = fields(rest)
            item = {"c": cat, "n": n, "campos": f, "texto": " | ".join(loose)}
            if cat == "linea":
                item["texto"] = rest.split(" | ")[-1]
            cur["apuntes"].append(item)
            continue
        m = EVENT.match(line)
        if m:
            f, loose = fields(m.group(3))
            cur["apuntes"].append({"c": m.group(1), "fecha": m.group(2), "campos": f, "texto": " | ".join(loose)})
            continue
        cat, _, rest = line.partition(" | ")
        f, loose = fields(rest)
        if cat.startswith("combate"):
            f.update(fields(cat.replace("combate ", "", 1))[0])
            cat = "combate"
        cur["apuntes"].append({"c": cat, "campos": f, "texto": " | ".join(loose)})
    return blocks


def dedupe(blocks):
    seen, out = set(), []
    for b in blocks:
        for a in b["apuntes"]:
            key = json.dumps(a, sort_keys=True, ensure_ascii=False)
            if a["c"] in ("linea", "falta", "error", "combate", "rendimiento"):
                # cuentan las veces: se queda la última copia (la más alta)
                texto = re.sub(r"\d{4}-\d\d-\d\d \d\d:\d\d", "", a.get("texto", ""))
                key = a["c"] + "|" + texto + "|" + json.dumps(
                    {k: v for k, v in a["campos"].items() if k not in ("n", "duracion_media", "vida_media", "mana_media", "medido",
                                                                     "memoria_kb", "cpu_ms_por_s")}, sort_keys=True)
            if key in seen:
                for i, prev in enumerate(out):
                    pk = prev.get("_k")
                    if pk == key:
                        out[i] = dict(a, _k=key)
                continue
            seen.add(key)
            out.append(dict(a, _k=key))
    for a in out:
        a.pop("_k", None)
    return out


def summary(blocks, items):
    by = defaultdict(list)
    for a in items:
        by[a["c"]].append(a)
    L = []
    for b in blocks:
        h = b["cabecera"]
        L.append("Bloque: suite %s · %s · build %s · %s · %s%s" % (
            h.get("suite", "?"), h.get("version", "?"), h.get("build", "?"), h.get("idioma", "?"), h.get("fecha", "?"),
            (" · desde " + h["desde"]) if h.get("desde") else ""))
    L.append("Apuntes: " + ", ".join("%s %d" % (c, len(v)) for c, v in sorted(by.items())))

    def section(title, rows):
        if rows:
            L.append("")
            L.append("== " + title)
            L.extend("  " + r for r in rows)

    section("Desacuerdos de equipo (te pusiste algo que puntuamos peor)", [
        "%s · ranura %s · %s (%s) -> %s (%s) · %s" % (a["campos"].get("spec", "?"), a["campos"].get("ranura", "?"),
                                                  a["campos"].get("antes"), a["campos"].get("p_antes"),
                                                  a["campos"].get("ahora"), a["campos"].get("p_ahora"),
                                                  a["campos"].get("cambio"))
        for a in by["equipo"] if a["campos"].get("aviso") == "DESACUERDO"])
    section("Recompensas distintas a la recomendada", [
        "%s · elegida %s · recomendada %s · opciones %s" % (a["campos"].get("titulo", a["campos"].get("id")),
                                                       a["campos"].get("elegida"), a["campos"].get("recomendada"),
                                                       a["campos"].get("opciones"))
        for a in by["mision"] if a["campos"].get("aviso") == "OTRA_RECOMPENSA"])
    section("Líneas de objetos sin entender (más vistas primero)", [
        "x%-3d %s  (objeto %s, %s)" % (a["n"], a["texto"], a["campos"].get("id"), a["campos"].get("tipo"))
        for a in sorted(by["linea"], key=lambda a: -a["n"])])
    section("Datos que faltan", ["x%-3d %s" % (a["n"], a["texto"] or json.dumps(a["campos"], ensure_ascii=False))
                                 for a in sorted(by["falta"], key=lambda a: -a["n"])])
    section("Errores", ["x%-3d %s" % (a["n"], a["texto"]) for a in sorted(by["error"], key=lambda a: -a["n"])])
    section("Tus notas", [
        "%s · %s · %s%s%s" % (a.get("fecha"), a["campos"].get("texto"), a["campos"].get("zona"),
                              (" " + a["campos"]["pos"]) if a["campos"].get("pos") else "",
                              (" · paso " + a["campos"]["paso"]) if a["campos"].get("paso") else "")
        for a in by["nota"]])
    runs = defaultdict(list)
    for a in by["mazmorra"]:
        runs[a["campos"].get("nombre", "?")].append(a["campos"])
    section("Mazmorras (visitas · minutos de media · muertes · jefes)", [
        "%s: %d · %.0f min · %d muertes · %s" % (
            name, len(v), sum(float(x.get("minutos", 0)) for x in v) / len(v), sum(int(x.get("muertes", 0)) for x in v),
            "; ".join(sorted({j for x in v for j in x.get("jefes", "").split(" ; ") if j})) or "-")
        for name, v in sorted(runs.items())])
    section("Subidas de nivel", [
        "nivel %s · %s min jugados · %s xp/h · %s" % (a["campos"].get("nivel"), a["campos"].get("minutos_jugados"),
                                                    a["campos"].get("xph"), a["campos"].get("zona"))
        for a in by["nivel"]])
    section("Combates por nivel", [
        "nivel %s · %s combates · %s s · vida %s %% · maná %s %%" % (
            a["campos"].get("nivel"), a["campos"].get("n"), a["campos"].get("duracion_media"),
            a["campos"].get("vida_media"), a["campos"].get("mana_media"))
        for a in sorted(by["combate"], key=lambda a: int(a["campos"].get("nivel", 0) or 0))])
    verdicts = Counter(a["campos"].get("veredicto", "-") for a in by["botin"])
    if by["botin"]:
        section("Botín", ["%d objetos · veredictos: %s" % (len(by["botin"]), ", ".join("%s %d" % kv for kv in verdicts.most_common()))])
    q = by["mision"]
    if q:
        mins = [float(a["campos"]["minutos"]) for a in q if a["campos"].get("minutos")]
        section("Misiones", ["%d entregadas · %.1f min de media" % (len(q), sum(mins) / len(mins) if mins else 0)])
    section("Rendimiento", ["memoria %s KB · cpu %s ms/s" % (a["campos"].get("memoria_kb"), a["campos"].get("cpu_ms_por_s"))
                            for a in by["rendimiento"]])
    return "\n".join(L)


def main(argv):
    out_json, paths = None, []
    i = 0
    while i < len(argv):
        if argv[i] == "--json":
            out_json = argv[i + 1]
            i += 2
            continue
        paths.append(argv[i])
        i += 1
    if not paths:
        print(__doc__)
        return 2
    text = ""
    for p in paths:
        text += (sys.stdin.read() if p == "-" else open(p, encoding="utf-8", errors="replace").read()) + "\n"
    blocks = parse(text)
    if not blocks:
        print("No hay ningún bloque ##ALLEGRO-DATOS en lo pegado.")
        return 1
    items = dedupe(blocks)
    print(summary(blocks, items))
    if out_json:
        with open(out_json, "w", encoding="utf-8") as fh:
            json.dump({"bloques": [b["cabecera"] for b in blocks], "apuntes": items}, fh, ensure_ascii=False, indent=1)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
