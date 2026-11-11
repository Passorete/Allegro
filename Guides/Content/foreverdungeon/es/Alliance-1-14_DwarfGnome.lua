-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#forever
#version 1
<< Alliance
#group Forever Guía de Mazmorras (A)
#subgroup Guía de mazmorras 1-20
#name 1-5 Valle de Crestanevada
#next 5-11 Dun Morogh
#defaultfor Dwarf/Gnome
]=], [=[
step
#include Guía Forever (A)\1-5 Valle de Crestanevada
]=])
TS.Guide:Add([=[

#forever
#version 1
<< Alliance
#group Forever Guía de Mazmorras (A)
#subgroup Guía de mazmorras 1-20
#name 5-11 Dun Morogh
#next 11-12 Elwynn (Enano/Gnomo);11-12 Misión del Abisario;12-14 Loch Modan (Enano/Gnomo);11-13 Loch Modan (Cazador)
#defaultfor Dwarf/Gnome
]=], [=[
step
#include Guía Forever (A)\5-11 Dun Morogh
]=])
TS.Guide:Add([=[

#forever
<< Alliance !Hunter
#group Forever Guía de Mazmorras (A)
#subgroup Guía de mazmorras 1-20
#name 11-12 Elwynn (Enano/Gnomo)
#version 1
#defaultfor Gnome/Dwarf
#next 12-14 Loch Modan (Enano/Gnomo)
]=], [=[
step
#include Guía Forever (A)\11-12 Elwynn (Enano/Gnomo)
]=])
TS.Guide:Add([=[

#forever
#version 1
<< Alliance !Hunter
#group Forever Guía de Mazmorras (A)
#subgroup Guía de mazmorras 1-20
#name 12-14 Loch Modan (Enano/Gnomo)
#next 13-15 Páramos de Poniente
#defaultfor Gnome/Dwarf
]=], [=[
step
#include Guía Forever (A)\12-14 Loch Modan (Enano/Gnomo)
]=])
TS.Guide:Add([=[

#forever
#version 1
<< Alliance Hunter
#group Forever Guía de Mazmorras (A)
#subgroup Guía de mazmorras 1-20
#name 11-13 Loch Modan (Cazador)
#next 13-15 Páramos de Poniente
#defaultfor Dwarf
]=], [=[
step
#include Guía Forever (A)\11-13 Loch Modan (Cazador)@NormalRouteStart-NormalRouteEnd
]=])
