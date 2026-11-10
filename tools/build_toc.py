#!/usr/bin/env python3
"""Genera TempoSuite.toc (multi-interfaz) y los TOC por versión a partir de una sola lista.

Orden de carga (especificación §5): núcleo -> bases de datos -> lógica -> integraciones de la UI.
Uso: python3 tools/build_toc.py   (desde la carpeta TempoSuite)
"""
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
VERSION = "3.2.0"

# Interfaces: las de la especificación (110007, 11506, 30403) más las actuales de cada cliente
FLAVORS = {
    None:       [120107, 120105, 110007, 50505, 50504, 40402, 30404, 30403, 20506, 20505, 16001, 11509, 11508, 11506],
    "Mainline": [120107, 120105, 110007],
    "Mists":    [50505, 50504],
    "Cata":     [40402],
    "Wrath":    [30404, 30403, 38000],
    "TBC":      [20506, 20505],
    "Vanilla":  [11509, 11508, 11506],
    "Camelot":  [16001],
    "Forever":  [16001],
}
# Guías de RestedXP incluidas en cada versión (Guides/Content/<nombre>.xml)
GUIDES = {
    None: "Vanilla", "Mainline": None, "Mists": None, "Cata": None, "Wrath": None,
    "TBC": "TBC", "Vanilla": "Vanilla", "Camelot": "Forever", "Forever": "Forever",
}
# Tablas de botín que necesita cada versión (el resto las usa el Diario de encuentros del juego)
LOOT = {
    None: ["Classic", "TBC"], "Mainline": [], "Mists": [], "Cata": [], "Wrath": [],
    "TBC": ["Classic", "TBC"], "Vanilla": ["Classic"], "Camelot": ["Classic"], "Forever": ["Classic"],
}

CORE = ["Core/TempoAPI.lua", "Core/Init.lua", "Core/Locales.lua", "Core/Events.lua"]
DATABASES = [
    "GearAdvisor/Core/Init.lua", "GearAdvisor/Locales/Locales.lua",
    "GearAdvisor/Data/Stats.lua", "GearAdvisor/Data/Specs.lua", "GearAdvisor/Data/Weights.lua",
    "GearAdvisor/Data/Flavors.lua", "GearAdvisor/Data/Macros.lua", "GearAdvisor/Data/Professions.lua",
    "@LOOT",
    "QuestRadar/Core.lua", "QuestRadar/Data/QuestFilter.lua",
    "QuestRadar/QuestData.lua", "QuestRadar/Database.lua",
]
LOGIC = [
    "GearAdvisor/Core/Items.lua", "GearAdvisor/Core/Character.lua", "GearAdvisor/Core/Scoring.lua",
    "GearAdvisor/Core/Grader.lua", "GearAdvisor/Core/GearScore.lua", "GearAdvisor/Core/Priority.lua",
    "GearAdvisor/Core/Journal.lua", "GearAdvisor/Core/Loot.lua", "GearAdvisor/Core/Guides.lua",
    "GearAdvisor/Core/Plan.lua", "GearAdvisor/Core/Inspect.lua", "GearAdvisor/Core/Gems.lua",
    "GearAdvisor/Core/PawnLink.lua",
    "Tempo/Bridge.lua", "Tempo/Engine.lua", "Tempo/Pull.lua", "Tempo/Interleave.lua",
    "Tempo/Bags.lua", "Tempo/Rewards.lua", "Tempo/Party.lua",
    "Guides/Guide.lua", "Guides/Zones.lua", "Guides/Parser.lua", "@GUIDES", "Guides/Engine.lua",
]
UI = [
    "GearAdvisor/UI/Widgets.lua", "GearAdvisor/UI/Tooltip.lua", "GearAdvisor/UI/MainFrame.lua",
    "GearAdvisor/UI/BossesTab.lua", "GearAdvisor/UI/GuidesTab.lua", "GearAdvisor/UI/LootAlert.lua",
    "GearAdvisor/UI/Upgrades.lua",
    "GearAdvisor/UI/Minimap.lua", "GearAdvisor/Core/Core.lua",
    "QuestRadar/Nameplates.lua", "QuestRadar/Objects.lua", "QuestRadar/QuestShapes.lua",
    "QuestRadar/MapNotes.lua", "QuestRadar/Minimap.lua", "QuestRadar/Toasts.lua",
    "QuestRadar/Announce.lua", "QuestRadar/Automation.lua", "QuestRadar/ItemButton.lua",
    "QuestRadar/Widgets.lua", "QuestRadar/Arrow.lua", "QuestRadar/Hunt.lua", "QuestRadar/Party.lua", "QuestRadar/Version.lua",
    "QuestRadar/Tooltips.lua", "QuestRadar/Tracker.lua", "QuestRadar/Journey.lua", "QuestRadar/Config.lua",
    "Tempo/HUD.lua", "Tempo/Options.lua", "Guides/Window.lua",
    "Core/Hub.lua",
]

HEADER = """## Interface: {iface}
## Title: |cffE9B520Tempo|r Suite
## Title-esES: |cffE9B520Tempo|r Suite |cff33ccff(equipo + misiones + ritmo)|r
## Title-esMX: |cffE9B520Tempo|r Suite |cff33ccff(equipo + misiones + ritmo)|r
## Notes: GearAdvisor + Quest Radar + Tempo Engine + leveling guides: gear advice and upgrade arrows, quest tracker/arrow/map notes, step-by-step guides, minimum viable pull, regen while traveling and bag prediction.
## Notes-esES: GearAdvisor + Quest Radar + Tempo Engine + guías: asesor de equipo y flechas de mejora, rastreador, flecha y notas de misiones, guías paso a paso, pull mínimo y predicción de bolsas.
## Notes-esMX: GearAdvisor + Quest Radar + Tempo Engine + guías: asesor de equipo y flechas de mejora, rastreador, flecha y notas de misiones, guías paso a paso, pull mínimo y predicción de bolsas.
## Author: Tempo Suite
## Version: {version}
## SavedVariables: TempoSuiteDB
## SavedVariablesPerCharacter: TempoSuiteCharDB
## OptionalDeps: QuestieDB, TomTom, Pawn
## IconTexture: Interface\\AddOns\\TempoSuite\\Media\\logo
## AddonCompartmentFunc: TempoSuite_OnAddonCompartmentClick
## AddonCompartmentFuncOnEnter: TempoSuite_OnAddonCompartmentEnter
## AddonCompartmentFuncOnLeave: TempoSuite_OnAddonCompartmentLeave
## Category-esES: Misiones
## Category-esMX: Misiones
## Category-enUS: Quests
## X-Data-Sources: QuestieDB (GPL-3.0, optional dependency), AtlasLootClassic (GPL-2.0, loot tables), RestedXP guides (CC BY-NC-SA 4.0, Guides/Content), Wowhead, Icy Veins, Method, Archon, Noxxic (SimC)
"""


def files_for(flavor):
    out = []
    for section, items in (("Núcleo: capa multiversión, espacio de nombres y motor de eventos", CORE),
                           ("Bases de datos (GearAdvisor: estadísticas, pesos, botín; Quest Radar: registro y QuestieDB)", DATABASES),
                           ("Lógica de los módulos (GearAdvisor y Tempo Engine)", LOGIC),
                           ("Integraciones de la interfaz", UI)):
        out.append("")
        out.append("# " + section)
        for f in items:
            if f == "@LOOT":
                out.extend("GearAdvisor\\Data\\Loot_%s.lua" % k for k in LOOT[flavor])
            elif f == "@GUIDES":
                if GUIDES[flavor]:
                    out.append("Guides\\Content\\%s.xml" % GUIDES[flavor])
            else:
                out.append(f.replace("/", "\\"))
    return out


def main():
    for flavor, ifaces in FLAVORS.items():
        name = "TempoSuite.toc" if flavor is None else "TempoSuite_%s.toc" % flavor
        body = HEADER.format(iface=", ".join(str(i) for i in ifaces), version=VERSION)
        body += "\n".join(files_for(flavor)) + "\n"
        for line in files_for(flavor):
            if line and not line.startswith("#"):
                assert (ROOT / line.replace("\\", "/")).is_file(), line
        (ROOT / name).write_text(body, encoding="utf-8", newline="\r\n")
        print("escrito", name)


if __name__ == "__main__":
    main()
