#!/usr/bin/env python3
"""Genera Allegro.toc (multi-interfaz) y los TOC por versión a partir de una sola lista.

Orden de carga (especificación §5): núcleo -> bases de datos -> lógica -> integraciones de la UI.
Uso: python3 tools/build_toc.py   (desde la carpeta Allegro)
"""
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
VERSION = "1.8.0"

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
# Tablas de botín que necesita cada versión (el resto las usa el Diario de encuentros del juego)
LOOT = {
    None: ["Classic", "TBC", "Forever"], "Mainline": [], "Mists": [], "Cata": [], "Wrath": [],
    "TBC": ["Classic", "TBC"], "Vanilla": ["Classic"], "Camelot": ["Classic", "Forever"], "Forever": ["Classic", "Forever"],
}

CORE = ["Core/TempoAPI.lua", "Core/Init.lua", "Core/Build.lua", "Core/Locales.lua", "Locales/Suite_en.lua", "Locales/GearAdvisor_en.lua", "Locales/GearAdvisorData_en.lua", "Locales/QuestRadar_en.lua", "Core/Theme.lua", "Core/UI/Kit.lua", "Core/Events.lua", "Core/Version.lua", "Core/Wowhead.lua"]
DATABASES = [
    "GearAdvisor/Core/Init.lua", "GearAdvisor/Locales/Locales.lua",
    "GearAdvisor/Data/Stats.lua", "GearAdvisor/Data/Specs.lua", "GearAdvisor/Data/SimWeights.lua", "GearAdvisor/Data/Consensus.lua", "GearAdvisor/Data/Weights.lua",
    "GearAdvisor/Data/Flavors.lua", "GearAdvisor/Data/Macros.lua", "GearAdvisor/Data/Rotations.lua", "GearAdvisor/Data/Professions.lua", "GearAdvisor/Data/Talents.lua", "GearAdvisor/Data/TalentsClassic.lua", "GearAdvisor/Data/TalentsMists.lua", "GearAdvisor/Data/TalentsRetail.lua",
    "@LOOT",
    "QuestRadar/Core.lua", "QuestRadar/QuestData.lua", "QuestRadar/GatherData.lua", "QuestRadar/Gather.lua",
]
LOGIC = [
    "GearAdvisor/Core/Items.lua", "GearAdvisor/Core/Character.lua", "GearAdvisor/Core/Scoring.lua",
    "GearAdvisor/Core/Grader.lua", "GearAdvisor/Core/Score.lua", "GearAdvisor/Core/Priority.lua",
    "GearAdvisor/Core/Journal.lua", "GearAdvisor/Core/Loot.lua", "GearAdvisor/Core/Guides.lua",
    "GearAdvisor/Core/Plan.lua", "GearAdvisor/Core/Inspect.lua", "GearAdvisor/Core/Gems.lua", "GearAdvisor/Core/Talents.lua",
    "Tempo/Bridge.lua", "Tempo/Engine.lua", "Tempo/Pull.lua", "Tempo/Interleave.lua",
    "Tempo/Bags.lua", "Tempo/Rewards.lua", "Tempo/Party.lua", "Tempo/Progress.lua",
    "Tempo/Travel.lua", "Tempo/Supplies.lua", "Tempo/Hunt.lua",
    "Tempo/Leveling.lua", "Tempo/Ranks.lua", "Tempo/Crafts.lua", "Tempo/Zones.lua", "Tempo/Comfort.lua", "Tempo/Layers.lua",
    "Core/Data.lua",
]
UI = [
    "GearAdvisor/UI/Widgets.lua", "GearAdvisor/UI/Tooltip.lua", "GearAdvisor/UI/MainFrame.lua",
    "GearAdvisor/UI/BossesTab.lua", "GearAdvisor/UI/GuidesTab.lua", "GearAdvisor/UI/LootAlert.lua",
    "GearAdvisor/UI/Upgrades.lua", "GearAdvisor/UI/Candidates.lua", "GearAdvisor/UI/Auction.lua", "GearAdvisor/UI/Talents.lua",
    "GearAdvisor/UI/Minimap.lua", "GearAdvisor/Core/Core.lua",
    "QuestRadar/Nameplates.lua", "QuestRadar/Objects.lua", "QuestRadar/QuestShapes.lua",
    "QuestRadar/Minimap.lua", "QuestRadar/Toasts.lua",
    "QuestRadar/Announce.lua", "QuestRadar/Automation.lua", "QuestRadar/ItemButton.lua",
    "QuestRadar/Widgets.lua", "QuestRadar/Arrow.lua", "QuestRadar/Party.lua", "QuestRadar/Version.lua",
    "QuestRadar/Tooltips.lua", "QuestRadar/Tracker.lua", "QuestRadar/Journey.lua", "QuestRadar/Config.lua",
    "Tempo/HUD.lua", "Tempo/Options.lua",
    "Core/Shell.lua", "Core/ShellHome.lua", "Core/UI/DataPage.lua", "Core/UI/Pages/Gear.lua", "Core/UI/Pages/Compare.lua", "Core/UI/Pages/Journal.lua", "Core/UI/Pages/Dungeons.lua", "Core/UI/Pages/Leveling.lua", "Core/UI/Pages/Options.lua",
    "Core/Hub.lua",
]

# Dungeon Guide: solo en los clientes modernos con Diario de encuentros (Forever y Retail)
DG_FLAVORS = {"Mainline", "Camelot", "Forever"}
DG = [
    "Locales/DungeonGuide_en.lua", "Locales/DungeonGuideData_en.lua", "DungeonGuide/Core.lua", "DungeonGuide/Data/Dungeons.lua", "DungeonGuide/Data/Quests.lua", "DungeonGuide/Data/Geo.lua",
    "DungeonGuide/Journal.lua", "DungeonGuide/Nav.lua", "DungeonGuide/Route.lua", "DungeonGuide/Arrow.lua",
    "DungeonGuide/MapOverlay.lua", "DungeonGuide/MapPins.xml", "DungeonGuide/UI.lua", "DungeonGuide/RouteMap.lua",
    "DungeonGuide/MiniGuide.lua",
    "DungeonGuide/MinimapPath.lua",
    "DungeonGuide/Loot.lua", "DungeonGuide/Gear.lua", "DungeonGuide/Share.lua",
]
# Mapas de las plantas, rutas dibujadas y salas: solo hacen falta sin Diario de encuentros
DG_MAPS = "DungeonGuide/Data/Maps.lua"
DG_MAPS_FLAVORS = {"Camelot", "Forever"}
# 2.0.0: el localizador (tu posición dentro de las mazmorras, con los maestros de vuelo de Forever), tras Nav.lua
DG_LOCATOR = ["DungeonGuide/Data/TaxiNodes.lua", "DungeonGuide/Locator.lua"]

HEADER = """## Interface: {iface}
## Title: |cffE9B520Allegro|r
## Title-esES: |cffE9B520Allegro|r |cff33ccff(equipo + misiones + mazmorras)|r
## Title-esMX: |cffE9B520Allegro|r |cff33ccff(equipo + misiones + mazmorras)|r
## Notes: All-in-one leveling companion: gear advisor with upgrade arrows, quest tracker and arrow, dungeon guide with route map, smallest safe pull and bag prediction.
## Notes-esES: Compañero de subida todo en uno: asesor de equipo con flechas de mejora, rastreador y flecha de misiones, guía de mazmorras con mapa de ruta, pull mínimo y predicción de bolsas.
## Notes-esMX: Compañero de subida todo en uno: asesor de equipo con flechas de mejora, rastreador y flecha de misiones, guía de mazmorras con mapa de ruta, pull mínimo y predicción de bolsas.
## Author: Passorete
## Version: {version}
## X-Website: https://github.com/Passorete/Allegro
## SavedVariables: AllegroDB
## SavedVariablesPerCharacter: AllegroCharDB
## IconTexture: Interface\\AddOns\\Allegro\\Media\\logo
## AddonCompartmentFunc: Allegro_OnAddonCompartmentClick
## AddonCompartmentFuncOnEnter: Allegro_OnAddonCompartmentEnter
## AddonCompartmentFuncOnLeave: Allegro_OnAddonCompartmentLeave
## Category-esES: Misiones
## Category-esMX: Misiones
## Category-enUS: Quests
## X-License: GPL-2.0
"""


def files_for(flavor):
    out = []
    for section, items in (("Núcleo: capa multiversión, espacio de nombres y motor de eventos", CORE),
                           ("Bases de datos (GearAdvisor: estadísticas, pesos, botín; Quest Radar: registro de misiones)", DATABASES),
                           ("Lógica de los módulos (GearAdvisor y Tempo Engine)", LOGIC),
                           ("Integraciones de la interfaz", UI)):
        out.append("")
        out.append("# " + section)
        for f in items:
            if f == "@LOOT":
                out.extend("GearAdvisor\\Data\\Loot_%s.lua" % k for k in LOOT[flavor])
            else:
                out.append(f.replace("/", "\\"))
        if items is LOGIC and flavor in DG_FLAVORS:
            out.append("")
            out.append("# Dungeon Guide (guía de mazmorras)")
            for f in DG:
                out.append(f.replace("/", "\\"))
                if f.endswith("Geo.lua") and flavor in DG_MAPS_FLAVORS:
                    out.append(DG_MAPS.replace("/", "\\"))
                if f.endswith("Nav.lua") and flavor in DG_MAPS_FLAVORS:
                    out.extend(x.replace("/", "\\") for x in DG_LOCATOR)
    return out


def write_build():
    """Core/Build.lua: versión de la suite y versiones del juego para las que está hecho el paquete."""
    ifaces = sorted({i for lst in FLAVORS.values() for i in lst}, reverse=True)
    body = ("-- Allegro - Core/Build.lua\n"
            "-- GENERADO por tools/build_toc.py: no editar a mano (sale de la misma lista que los TOC).\n"
            "local _, TS = ...\n"
            "TS.BUILT_VERSION = \"%s\"\n"
            "TS.BUILT_FOR = { %s }\n") % (VERSION, ", ".join(str(i) for i in ifaces))
    (ROOT / "Core" / "Build.lua").write_text(body, encoding="utf-8", newline="\n")
    print("escrito Core/Build.lua")


def main():
    write_build()
    for flavor, ifaces in FLAVORS.items():
        name = "Allegro.toc" if flavor is None else "Allegro_%s.toc" % flavor
        body = HEADER.format(iface=", ".join(str(i) for i in ifaces), version=VERSION)
        body += "\n".join(files_for(flavor)) + "\n"
        for line in files_for(flavor):
            if line and not line.startswith("#"):
                assert (ROOT / line.replace("\\", "/")).is_file(), line
        (ROOT / name).write_text(body, encoding="utf-8", newline="\r\n")
        print("escrito", name)


if __name__ == "__main__":
    main()
