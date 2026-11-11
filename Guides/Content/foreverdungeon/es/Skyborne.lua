-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
TS.Guide:Add([=[

#forever
#version 1
#name 1-9 Isla de Zephras
#displayname 1-9 Cielonato << Alliance
#displayname 1-9 Cielonato << Horde
#group Forever Guía de Mazmorras (A) << Alliance
#group Forever Guía de Mazmorras (H) << Horde
#subgroup Guía de mazmorras 1-20 << Alliance
#subgroup Guía de mazmorras 1-22 << Horde
#defaultfor Skyborne
#next 9-13 Isla de Zephras
]=], [=[
step << Horde
.enabledungeon RFC
#include Guía Forever (H)\1-9 Isla de Zephras
step << Alliance
#include Guía Forever (A)\1-9 Isla de Zephras
]=])
TS.Guide:Add([=[

#forever
#version 1
#name 9-13 Isla de Zephras
#displayname 9-13 Cielonato << Alliance
#displayname 9-12 Cielonato << Horde
#group Forever Guía de Mazmorras (A) << Alliance
#group Forever Guía de Mazmorras (H) << Horde
#subgroup Guía de mazmorras 1-20 << Alliance
#subgroup Guía de mazmorras 1-22 << Horde
#defaultfor Skyborne
#next 13-15 Páramos de Poniente << Alliance
#next 12-14 Bosque de Argénteos << Horde !Hunter
#next 12-16 Los Baldíos << Horde Hunter
]=], [=[
step << Horde
.enabledungeon RFC
#include Guía Forever (H)\9-13 Isla de Zephras
step << Alliance
#include Guía Forever (A)\9-13 Isla de Zephras
]=])
