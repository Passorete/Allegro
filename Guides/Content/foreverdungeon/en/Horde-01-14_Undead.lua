-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Alliance" then return end
TS.Guide:Add([=[

#forever
<< Horde
#version 11
#group Forever Dungeon Guide (H)
#subgroup Dungeon Guide 1-22
#defaultfor Undead
#name 1-6 Tirisfal Glades
#next 6-12 Tirisfal Glades
]=], [=[
step
.enabledungeon RFC
#include Forever Guide (H)\1-6 Tirisfal Glades
]=])
TS.Guide:Add([=[

#forever
<< Horde
#name 6-12 Tirisfal Glades
#displayname 6-13 Tirisfal Glades << Paladin
#version 11
#group Forever Dungeon Guide (H)
#subgroup Dungeon Guide 1-22
#defaultfor Undead
#next 12-14 Silverpine Forest; 12-17 The Barrens
]=], [=[
step
.enabledungeon ROL
.enabledungeon RFC
#include Forever Guide (H)\6-12 Tirisfal Glades
]=])
TS.Guide:Add([=[

#group Forever Dungeon Guide (H)
#subgroup Dungeon Guide 1-22
<< Horde
#version 11
#defaultfor !Hunter !Shaman !Tauren
#forever
#era/som--h
#name 12-14 Silverpine Forest
#displayname 13-15 Silverpine Forest << Paladin
#next 12-16 The Barrens
]=], [=[
step
.enabledungeon RFC
.enabledungeon ROL
#include Forever Guide (H)\12-14 Silverpine Forest
]=])
