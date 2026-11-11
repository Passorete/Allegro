-- Tempo Suite · guía de subida de nivel. Licencia: Guides/Content/LICENSE.txt
local _, TS = ...
if TS.Guide.lang ~= "es" then return end
local faction = UnitFactionGroup("player")
if faction == "Alliance" then return end
TS.Guide:Add([=[

#forever
<< Horde
#name 1-6 Durotar
#version 11
#group Forever Guía de Mazmorras (H)
#subgroup Guía de mazmorras 1-22
#defaultfor Troll/Orc
#next 6-10 Durotar
]=], [=[
step
.enabledungeon RFC
#include Guía Forever (H)\1-6 Durotar
]=])
TS.Guide:Add([=[

#forever
<< Horde
#name 6-10 Durotar
#version 11
#group Forever Guía de Mazmorras (H)
#subgroup Guía de mazmorras 1-22
#defaultfor Troll/Orc
#next 10-12 Durotar
]=], [=[
step
.enabledungeon RFC
#include Guía Forever (H)\6-10 Durotar
]=])
TS.Guide:Add([=[

#forever
<< Horde
#name 10-12 Durotar
#version 11
#group Forever Guía de Mazmorras (H)
#subgroup Guía de mazmorras 1-22
#defaultfor Troll/Orc
#next 10-12 Tirisfal (Orco/Trol) << !Hunter !Shaman !Tauren !Skyborne
#next 12-16 Los Baldíos << Orc Hunter/Troll Hunter/Orc Shaman/Troll Shaman
]=], [=[
step
.enabledungeon ROL
.enabledungeon RFC
#include Guía Forever (H)\10-12 Durotar
]=])
TS.Guide:Add([=[

#forever
<< Horde
#name 10-12 Tirisfal (Orco/Trol)
#version 11
#group Forever Guía de Mazmorras (H)
#subgroup Guía de mazmorras 1-22
#defaultfor !Hunter !Shaman !Tauren !Skyborne !Undead
#next 12-14 Bosque de Argénteos << !Hunter !Shaman !Tauren !Skyborne !Undead
]=], [=[
step
.enabledungeon RFC
#include Guía Forever (H)\10-12 Tirisfal (Orco/Trol)
]=])
