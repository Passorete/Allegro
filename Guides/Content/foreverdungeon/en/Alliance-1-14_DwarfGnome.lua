-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang == "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#forever
#version 1
<< Alliance
#group Forever Dungeon Guide (A)
#subgroup Dungeon Guide 1-20
#name 1-5 Coldridge Valley
#next 5-11 Dun Morogh
#defaultfor Dwarf/Gnome
]=], [=[
step
#include Forever Guide (A)\1-5 Coldridge Valley
]=])
TS.Guide:Add([=[

#forever
#version 1
<< Alliance
#group Forever Dungeon Guide (A)
#subgroup Dungeon Guide 1-20
#name 5-11 Dun Morogh
#next 11-12 Elwynn (Dwarf/Gnome);11-12 Voidwalker Quest;12-14 Loch Modan (Dwarf/Gnome);11-13 Loch Modan (Hunter)
#defaultfor Dwarf/Gnome
]=], [=[
step
#include Forever Guide (A)\5-11 Dun Morogh
]=])
TS.Guide:Add([=[

#forever
<< Alliance !Hunter
#group Forever Dungeon Guide (A)
#subgroup Dungeon Guide 1-20
#name 11-12 Elwynn (Dwarf/Gnome)
#version 1
#defaultfor Gnome/Dwarf
#next 12-14 Loch Modan (Dwarf/Gnome)
]=], [=[
step
#include Forever Guide (A)\11-12 Elwynn (Dwarf/Gnome)
]=])
TS.Guide:Add([=[

#forever
#version 1
<< Alliance !Hunter
#group Forever Dungeon Guide (A)
#subgroup Dungeon Guide 1-20
#name 12-14 Loch Modan (Dwarf/Gnome)
#next 13-15 Westfall
#defaultfor Gnome/Dwarf
]=], [=[
step
#include Forever Guide (A)\12-14 Loch Modan (Dwarf/Gnome)
]=])
TS.Guide:Add([=[

#forever
#version 1
<< Alliance Hunter
#group Forever Dungeon Guide (A)
#subgroup Dungeon Guide 1-20
#name 11-13 Loch Modan (Hunter)
#next 13-15 Westfall
#defaultfor Dwarf
]=], [=[
step
#include Forever Guide (A)\11-13 Loch Modan (Hunter)@NormalRouteStart-NormalRouteEnd
]=])
