#!/usr/bin/env python3
"""Genera DungeonGuide/Data/Quests.lua: misiones de las mazmorras clásicas para la guía (paso "Entrada").

Las mazmorras nuevas de WoW Forever traen sus misiones escritas a mano en Data/Dungeons.lua; las clásicas
no tenían ninguna. Este script las saca de la base de datos del mundo de AzerothCore (GPL-2.0, la misma
que usa tools/build_dungeon_geo.py): las misiones que el juego clasifica en cada mazmorra (QuestSortID),
con su nivel, su facción y quién las da.

Datos: data/sql/base/db_world de https://github.com/azerothcore/azerothcore-wotlk
  quest_template, creature_queststarter, creature_template, gameobject_queststarter, gameobject_template

Uso: build_dungeon_quests.py <carpeta con los .sql> <salida Quests.lua>
"""
import os
import re
import sys

DATA, OUT = sys.argv[1], sys.argv[2]

# id de DungeonGuide -> QuestSortID (zona de la mazmorra en el juego)
SORT = {
    "ragefire": 2437, "wailing": 718, "deadmines": 1581, "shadowfang": 209, "blackfathom": 719,
    "stockade": 717, "gnomeregan": 133, "razorfenkraul": 1717, "scarlet": 796, "razorfendowns": 722,
    "uldaman": 1517, "zulfarrak": 978, "maraudon": 2100, "sunkentemple": 1417, "brd": 1584,
    "brs": 1583, "diremaul": 2557, "scholomance": 2057, "stratholme": 2017,
}
ORDER = list(SORT)

ALLIANCE = 1 | 4 | 8 | 64 | 1024
HORDE = 2 | 16 | 32 | 128 | 512
SKIP = re.compile(r"[<\[]|unused|deprecated|\btest\b|\bold\b|\bnyi\b|^zz|placeholder", re.I)


def read(name):
    with open(os.path.join(DATA, name + ".sql"), encoding="utf-8", errors="replace") as f:
        return f.read()


def columns(sql, table):
    m = re.search(r"CREATE TABLE `%s` \((.*?)\n\)" % table, sql, re.S)
    return re.findall(r"^\s*`(\w+)`", m.group(1), re.M)


NUM = re.compile(r"-?\d+(\.\d+)?([eE][-+]?\d+)?")


def rows(sql):
    """Filas de los INSERT ... VALUES (...),(...); con textos entre comillas y escapes."""
    for m in re.finditer(r"INSERT INTO `\w+` VALUES\s*", sql):
        i, n = m.end(), len(sql)
        while i < n:
            while i < n and sql[i] in " \n\r\t,":
                i += 1
            if i >= n or sql[i] != "(":
                break
            i += 1
            vals, cur = [], []
            while True:
                c = sql[i]
                if c == "'":
                    i += 1
                    s = []
                    while True:
                        c = sql[i]
                        if c == "\\":
                            s.append(sql[i + 1])
                            i += 2
                        elif c == "'" and sql[i + 1] == "'":
                            s.append("'")
                            i += 2
                        elif c == "'":
                            i += 1
                            break
                        else:
                            s.append(c)
                            i += 1
                    cur = "".join(s)
                elif c in ",)":
                    if isinstance(cur, list):
                        t = "".join(cur).strip()
                        cur = None if t == "NULL" else (int(t) if re.fullmatch(r"-?\d+", t) else (float(t) if NUM.fullmatch(t) else t))
                    vals.append(cur)
                    cur = []
                    i += 1
                    if c == ")":
                        break
                else:
                    cur.append(c)
                    i += 1
            yield vals
            if i < n and sql[i] == ";":
                break


def table(name, key, val):
    sql = read(name)
    cols = columns(sql, name)
    ki, vi = cols.index(key), cols.index(val)
    return [(r[ki], r[vi]) for r in rows(sql)]


def lua_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def main():
    sql = read("quest_template")
    cols = columns(sql, "quest_template")
    ix = {c: i for i, c in enumerate(cols)}
    want = {v: k for k, v in SORT.items()}
    quests = {}
    for r in rows(sql):
        sort = r[ix["QuestSortID"]]
        if sort not in want:
            continue
        title = (r[ix["LogTitle"]] or "").strip()
        level = r[ix["QuestLevel"]]
        if not title or SKIP.search(title) or (level and level > 60) or (r[ix["MinLevel"]] or 0) > 60:
            continue
        quests[r[ix["ID"]]] = {"dg": want[sort], "title": title, "level": level, "races": r[ix["AllowableRaces"]] or 0}

    npc_names = dict(table("creature_template", "entry", "name"))
    go_names = dict(table("gameobject_template", "entry", "name"))
    givers = {}
    for npc, q in table("creature_queststarter", "id", "quest"):
        if q in quests and npc in npc_names:
            givers.setdefault(q, []).append(npc_names[npc])
    for go, q in table("gameobject_queststarter", "id", "quest"):
        if q in quests and go in go_names:
            givers.setdefault(q, []).append(go_names[go])

    by_dg = {}
    seen = set()
    for qid in sorted(quests, key=lambda q: (quests[q]["level"] or 0, q)):
        q = quests[qid]
        if qid not in givers:
            continue  # sin quien la dé: misión sin usar en la base del mundo
        races = q["races"]
        side = None
        if races and races & ALLIANCE and not races & HORDE:
            side = "A"
        elif races and races & HORDE and not races & ALLIANCE:
            side = "H"
        key = (q["dg"], q["title"], side)
        if key in seen:
            continue  # la misma misión repetida (una por raza o clase)
        seen.add(key)
        giver = sorted(set(givers[qid]))[0]
        by_dg.setdefault(q["dg"], []).append((q["title"], side, giver, q["level"]))

    out = [
        "-- DungeonGuide - Data/Quests.lua (generado por tools/build_dungeon_quests.py; no editar a mano)",
        "-- Misiones de las mazmorras clásicas: las que el juego clasifica en cada mazmorra, con su nivel, su",
        "-- facción (A Alianza, H Horda, nil las dos) y quién las da. Datos: base de datos del mundo de",
        "-- AzerothCore (GPL-2.0, ver Data/LICENSE.txt). Las mazmorras que ya traen misiones en Data/Dungeons.lua",
        "-- (las nuevas de Forever) se quedan con las suyas.",
        "--   [id] = { { nombre, facción, quién la da, nivel }, ... }",
        "local _, TS = ...; local ns = TS.DG",
        "local Q = {",
    ]
    total = 0
    for dg in ORDER:
        items = by_dg.get(dg, [])
        if not items:
            continue
        out.append("\t%s = {" % dg)
        for title, side, giver, level in items:
            out.append("\t\t{ %s, %s, %s, %d }," % (lua_str(title), lua_str(side) if side else "nil", lua_str(giver), level or 0))
            total += 1
        out.append("\t},")
    out += [
        "}",
        "-- (en Retail las mazmorras clásicas son las renovadas de Cataclysm: estas misiones no valen allí)",
        "if TS.FLAVOR == \"RETAIL\" then return end",
        "for id, list in pairs(Q) do",
        "\tlocal sd = ns.StaticByID and ns.StaticByID[id]",
        "\tif sd and not sd.quests then",
        "\t\tsd.quests = {}",
        "\t\tfor i, q in ipairs(list) do",
        "\t\t\tsd.quests[i] = { name = q[4] >= 10 and (\"[\" .. q[4] .. \"] \" .. q[1]) or q[1], side = q[2], from = q[3] }",
        "\t\tend",
        "\tend",
        "end",
        "",
    ]
    with open(OUT, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(out))
    print("misiones: %d en %d mazmorras" % (total, len(by_dg)), file=sys.stderr)


if __name__ == "__main__":
    main()
