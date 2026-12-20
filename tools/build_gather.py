#!/usr/bin/env python3
"""Genera QuestRadar/GatherData.lua: puntos de recolección (hierbas y minerales) y cofres del mundo.

Fuente: base de datos del mundo de AzerothCore (GPL-2.0), tablas gameobject_template y
gameobject_template_locale (raw.githubusercontent.com/azerothcore/azerothcore-wotlk/master/data/sql/base/db_world/).
Cada punto de recolección es un objeto de tipo 3 (cofre) con un candado (Data0). El candado dice la
profesión y el nivel que pide; aquí se saca de unos puntos conocidos (ANCHORS, hechos del juego) y vale para
todas sus variantes (por ejemplo «Ooze Covered Rich Thorium Vein» lleva el candado de «Rich Thorium Vein»).

Uso:  python3 -I tools/build_gather.py <carpeta con los .sql> QuestRadar/GatherData.lua
"""
import collections
import pathlib
import re
import sys

# Nivel de profesión que pide cada punto (Classic, TBC y WotLK; los mismos en WoW Forever). Sin «Frozen Herb»
# ni «Nethercite Deposit»: comparten candado con otros puntos de otro nivel (Black Lotus y Fel Iron Deposit).
HERBS = {
    "Peacebloom": 1, "Silverleaf": 1, "Earthroot": 15, "Mageroyal": 50, "Briarthorn": 70, "Stranglekelp": 85,
    "Bruiseweed": 100, "Wild Steelbloom": 115, "Grave Moss": 120, "Kingsblood": 125, "Liferoot": 150, "Fadeleaf": 160,
    "Goldthorn": 170, "Khadgar's Whisker": 185, "Wintersbite": 195, "Firebloom": 205, "Purple Lotus": 210,
    "Arthas' Tears": 220, "Sungrass": 230, "Blindweed": 235, "Ghost Mushroom": 245, "Gromsblood": 250,
    "Golden Sansam": 260, "Dreamfoil": 270, "Mountain Silversage": 280, "Plaguebloom": 285, "Icecap": 290,
    "Black Lotus": 300,
    "Felweed": 300, "Dreaming Glory": 315, "Ragveil": 325, "Terocone": 325, "Flame Cap": 335, "Ancient Lichen": 340,
    "Netherbloom": 350, "Netherdust Bush": 350, "Nightmare Vine": 365, "Mana Thistle": 375,
    "Goldclover": 350, "Firethorn": 360, "Tiger Lily": 375, "Talandra's Rose": 385, "Adder's Tongue": 400,
    "Lichbloom": 425, "Icethorn": 435, "Frost Lotus": 450,
}
ORES = {
    "Copper Vein": 1, "Tin Vein": 65, "Incendicite Mineral Vein": 65, "Silver Vein": 75, "Lesser Bloodstone Deposit": 75,
    "Iron Deposit": 125, "Indurium Mineral Vein": 150, "Gold Vein": 155, "Mithril Deposit": 175,
    "Truesilver Deposit": 230, "Dark Iron Deposit": 230, "Small Thorium Vein": 245, "Rich Thorium Vein": 275,
    "Hakkari Thorium Vein": 275, "Small Obsidian Chunk": 305, "Large Obsidian Chunk": 305,
    "Fel Iron Deposit": 300, "Adamantite Deposit": 325, "Rich Adamantite Deposit": 350,
    "Khorium Vein": 375, "Cobalt Deposit": 350, "Rich Cobalt Deposit": 375, "Saronite Deposit": 400,
    "Rich Saronite Deposit": 425, "Titanium Vein": 450,
}
# Cofres del mundo (botín para cualquiera): palabras del nombre en inglés
CHEST_WORDS = re.compile(r"\b(chest|coffer|strongbox|footlocker|lockbox|trunk|treasure)\b", re.I)
CHEST_SKIP = re.compile(r"\b(quest|empty|sealed|locked|bolted|monastery|scarlet)\b", re.I)
LOCALES = ("esES", "esMX", "deDE", "frFR", "ruRU", "koKR", "zhCN", "zhTW")

ROW = re.compile(r"\((\d+),(\d+),(\d+),'((?:[^'\\]|\\.)*)','((?:[^'\\]|\\.)*)','((?:[^'\\]|\\.)*)','((?:[^'\\]|\\.)*)',"
                 r"([\d.\-e]+),(-?\d+),(-?\d+)")
LOC = re.compile(r"\((\d+),'(\w{4})','((?:[^'\\]|\\.)*)'")


def unescape(s):
    return s.replace("\\'", "'").replace('\\"', '"').replace("\\\\", "\\")


def lua_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def main(src, out):
    src = pathlib.Path(src)
    rows = []
    for m in ROW.finditer((src / "gameobject_template.sql").read_text(encoding="utf-8")):
        rows.append({"id": int(m.group(1)), "type": int(m.group(2)), "name": unescape(m.group(4)), "lock": int(m.group(9))})
    # candado -> (profesión, nivel) a partir de los puntos conocidos
    locks = {}
    for r in rows:
        if r["type"] != 3:
            continue
        for kind, table in (("herb", HERBS), ("ore", ORES)):
            req = table.get(r["name"])
            if req is not None:
                old = locks.get(r["lock"])
                if old and old != (kind, req):
                    print(f"aviso: candado {r['lock']} con dos valores {old} y {(kind, req)} ({r['name']})", file=sys.stderr)
                locks[r["lock"]] = (kind, req)
    nodes = {"herb": collections.defaultdict(list), "ore": collections.defaultdict(list)}
    chests = []
    names_en = {"herb": {}, "ore": {}}
    kind_of = {}
    for r in rows:
        if r["type"] != 3:
            continue
        lk = locks.get(r["lock"])
        if lk:
            kind, req = lk
            nodes[kind][req].append(r["id"])
            names_en[kind][r["name"]] = req
            kind_of[r["id"]] = (kind, req)
        elif CHEST_WORDS.search(r["name"]) and not CHEST_SKIP.search(r["name"]) and r["lock"] != 0:
            chests.append(r["id"])
    # nombres en los demás idiomas de los mismos objetos
    names = {"herb": dict(names_en["herb"]), "ore": dict(names_en["ore"])}
    for m in LOC.finditer((src / "gameobject_template_locale.sql").read_text(encoding="utf-8")):
        oid, loc, name = int(m.group(1)), m.group(2), unescape(m.group(3)).strip()
        if loc in LOCALES and oid in kind_of and name:
            kind, req = kind_of[oid]
            prev = names[kind].get(name)
            names[kind][name] = req if prev is None else min(prev, req)

    lines = [
        "-- Quest Radar · Data/GatherData.lua (generado por tools/build_gather.py: no editar a mano)",
        "-- Puntos de recolección del mundo y el nivel de profesión que piden, y cofres. Fuente: base de datos",
        "-- del mundo de AzerothCore (GPL-2.0): gameobject_template y gameobject_template_locale.",
        "local _, TS = ...; local ns = TS.QR",
        "local G = {}",
        "ns.GatherData = G",
        "",
        "-- ID del objeto (6º campo de su GUID) -> nivel de profesión que pide",
    ]
    for kind, var in (("herb", "HERB"), ("ore", "ORE")):
        lines.append(f"G.{var} = {{}}")
        lines.append(f"for req, ids in pairs({{")
        for req in sorted(nodes[kind]):
            ids = sorted(set(nodes[kind][req]))
            lines.append(f"\t[{req}] = {{ " + ", ".join(str(i) for i in ids) + " },")
        lines.append(f"}}) do for _, id in ipairs(ids) do G.{var}[id] = req end end")
    lines.append("-- cofres del mundo (botín para cualquiera)")
    lines.append("G.CHEST = {}")
    lines.append("for _, id in ipairs({ " + ", ".join(str(i) for i in sorted(set(chests))) + " }) do G.CHEST[id] = true end")
    lines.append("-- nombre (en minúsculas, en cualquier idioma del juego) -> nivel: por si el juego no da el GUID")
    for kind, var in (("herb", "HERB_NAMES"), ("ore", "ORE_NAMES")):
        lines.append(f"G.{var} = {{")
        for name in sorted(names[kind], key=lambda n: (names[kind][n], n)):
            lines.append(f"\t[{lua_str(name.lower())}] = {names[kind][name]},")
        lines.append("}")
    pathlib.Path(out).write_text("\n".join(lines) + "\n", encoding="utf-8")
    nh = sum(len(v) for v in nodes["herb"].values())
    no = sum(len(v) for v in nodes["ore"].values())
    print(f"{out}: {nh} hierbas, {no} minerales, {len(chests)} cofres, {len(names['herb'])} + {len(names['ore'])} nombres")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    main(sys.argv[1], sys.argv[2])
