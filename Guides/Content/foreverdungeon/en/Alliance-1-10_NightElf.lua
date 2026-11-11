-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#forever
#season 0,1
<< Alliance
#name 1-6 Shadowglen
#version 1
#group Forever Dungeon Guide (A)
#subgroup Dungeon Guide 1-20
#defaultfor NightElf
#next 6-11 Teldrassil
]=], [=[
step
#include Forever Guide (A)\1-6 Shadowglen
]=])
TS.Guide:Add([=[

#forever
#season 0,1
<< Alliance
#name 6-11 Teldrassil
#version 1
#group Forever Dungeon Guide (A)
#subgroup Dungeon Guide 1-20
#defaultfor NightElf
#next 11-16 Darkshore/Loch Modan
]=], [=[
step
#include Forever Guide (A)\6-11 Teldrassil
]=])
