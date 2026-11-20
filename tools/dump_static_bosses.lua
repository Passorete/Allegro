-- Vuelca los jefes de DungeonGuide/Data/Dungeons.lua para tools/build_dungeon_geo.py:
-- id \t ala \t índice \t nombre \t 1 raro / 2 opcional / 0 \t mapa de instancia \t nombre del ala
local path = arg[1]
local TS = { FLAVOR = "FOREVER", DG = { Norm = function(s) return (tostring(s):lower():gsub("[%s%p]", "")) end } }
local chunk = assert(loadfile(path))
chunk("TempoSuite", TS)
for _, d in ipairs(TS.DG.StaticDungeons) do
	local wings = d.wings or { { bosses = d.bosses or {} } }
	for wi, w in ipairs(wings) do
		for bi, b in ipairs(w.bosses or {}) do
			print(table.concat({ d.id, wi, bi, b.name, b.rare and "1" or b.optional and "2" or "0",
				tostring(d.mapIDs and d.mapIDs[1] or 0), w.name or "" }, "\t"))
		end
	end
end
