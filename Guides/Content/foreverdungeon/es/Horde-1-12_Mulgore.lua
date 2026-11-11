-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Alliance" then return end
TS.Guide:Add([=[

#forever
<< Horde
#name 1-6 Mulgore
#version 11
#group Forever Guía de Mazmorras (H)
#subgroup Guía de mazmorras 1-22
#defaultfor Tauren
#next 6-12 Mulgore;6-13 Mulgore
]=], [=[
step
.enabledungeon RFC
#include Guía Forever (H)\1-6 Mulgore
]=])
TS.Guide:Add([=[

#forever
<< Horde
#name 6-12 Mulgore
#version 11
#group Forever Guía de Mazmorras (H)
#subgroup Guía de mazmorras 1-22
#defaultfor Tauren
#next 12-16 Los Baldíos
]=], [=[
step
.enabledungeon RFC
#include Guía Forever (H)\6-12 Mulgore
]=])
