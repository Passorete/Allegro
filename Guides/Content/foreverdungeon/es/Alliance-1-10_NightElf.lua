-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Horde" then return end
TS.Guide:Add([=[

#forever
#season 0,1
<< Alliance
#name 1-6 Cañada Umbría
#version 1
#group Forever Guía de Mazmorras (A)
#subgroup Guía de mazmorras 1-20
#defaultfor NightElf
#next 6-11 Teldrassil
]=], [=[
step
#include Guía Forever (A)\1-6 Cañada Umbría
]=])
TS.Guide:Add([=[

#forever
#season 0,1
<< Alliance
#name 6-11 Teldrassil
#version 1
#group Forever Guía de Mazmorras (A)
#subgroup Guía de mazmorras 1-20
#defaultfor NightElf
#next 11-16 Costa Oscura/Loch Modan
]=], [=[
step
#include Guía Forever (A)\6-11 Teldrassil
]=])
