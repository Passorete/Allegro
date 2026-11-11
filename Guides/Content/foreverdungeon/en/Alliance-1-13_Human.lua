-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#forever
<< Alliance
#name 1-6 Northshire
#version 1
#group Forever Dungeon Guide (A)
#subgroup Dungeon Guide 1-20
#defaultfor Human
#next 6-11 Elwynn Forest
]=], [=[
step
#include Forever Guide (A)\1-6 Northshire
]=])
TS.Guide:Add([=[

#forever
#version 1
<< Alliance
#group Forever Dungeon Guide (A)
#subgroup Dungeon Guide 1-20
#name 6-11 Elwynn Forest
#next 11-13 Loch Modan
#defaultfor Human
]=], [=[
step
#include Forever Guide (A)\6-11 Elwynn Forest
]=])
TS.Guide:Add([=[

#forever
#version 1
<< Alliance
#group Forever Dungeon Guide (A)
#subgroup Dungeon Guide 1-20
#name 11-13 Loch Modan
#next 13-15 Westfall
#defaultfor Human
]=], [=[
step
#include Forever Guide (A)\11-13 Loch Modan@NormalRouteStart-NormalRouteEnd
]=])
