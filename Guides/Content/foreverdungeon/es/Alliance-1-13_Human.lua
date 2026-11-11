-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#forever
<< Alliance
#name 1-6 Villanorte
#version 1
#group Forever Guía de Mazmorras (A)
#subgroup Guía de mazmorras 1-20
#defaultfor Human
#next 6-11 Bosque de Elwynn
]=], [=[
step
#include Guía Forever (A)\1-6 Villanorte
]=])
TS.Guide:Add([=[

#forever
#version 1
<< Alliance
#group Forever Guía de Mazmorras (A)
#subgroup Guía de mazmorras 1-20
#name 6-11 Bosque de Elwynn
#next 11-13 Loch Modan
#defaultfor Human
]=], [=[
step
#include Guía Forever (A)\6-11 Bosque de Elwynn
]=])
TS.Guide:Add([=[

#forever
#version 1
<< Alliance
#group Forever Guía de Mazmorras (A)
#subgroup Guía de mazmorras 1-20
#name 11-13 Loch Modan
#next 13-15 Páramos de Poniente
#defaultfor Human
]=], [=[
step
#include Guía Forever (A)\11-13 Loch Modan@NormalRouteStart-NormalRouteEnd
]=])
