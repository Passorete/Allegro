# Allegro

*English · [Español](docs/README.es.md)*

**Download:** green **Code** button → **Download ZIP**, then **rename the folder `Allegro-main` to `Allegro`**
(see [Install](#install)). Also on [CurseForge](https://www.curseforge.com/wow/addons/allegro) and in the [releases](https://github.com/Passorete/Allegro/releases/latest), ready to use.

**Allegro** is an all-in-one leveling companion for World of Warcraft, built first for **WoW Forever**.
It brings four parts together in one addon, and they share what they know with each other:

| Part | What it does | Command |
|---|---|---|
| **GearAdvisor** | Tells you whether an item is an upgrade: a card in the item tooltip, upgrade arrows on bags, vendor and loot, an item comparer, an S–F grade for your gear, stat priority per spec and level, a per-slot plan, a wishlist, recommended talents, rotation and macros, professions, and boss loot tables. | `/ga` |
| **Quest Radar** | Quests: its own tracker, an arrow to the next objective, icons over quest mobs, glowing quest objects, minimap icons, party progress, a quest journal and history, and automatic turn-in and reward choice. | `/qr` |
| **Metronome** | Pacing: learns from your fights how much health and mana the next pull needs, tells you when to stop resting and regenerate on the way, predicts when your bags will be full and what to sell, and tracks XP per hour. | `/allegro` |
| **Dungeon Guide** | Step-by-step dungeon guide (Forever and Retail): a large arrow with distance and walking time, a route map with floors, rooms, bosses and zoom, a mini guide, a path on the minimap, and loot per boss. | `/dg` |

Everything opens from a **single window** with a sidebar (`/allegro`) or from the minimap button.
Allegro needs no other addon and reads no data from other addons.

**Language (1.5.0):** English by default, including the dungeon tips, rotations and talent notes. If your game
client is in Spanish, Allegro switches to Spanish by itself; you can change it in Settings. Chat commands are
in English (`/layer`, `/dg list`, `/allegro errors`...); the old Spanish names still work.

## Install

1. **Download:** green **Code** button → **Download ZIP**, and unzip it.
2. **Rename** the folder `Allegro-main` to **`Allegro`**. The game only loads it with that name.
3. **Copy** it into `World of Warcraft\<version>\Interface\AddOns\` (the Forever folder, `_retail_`,
   `_classic_`, `_anniversary_` or `_classic_era_`). The final path must be
   `...\Interface\AddOns\Allegro\Allegro.toc`.

The zip from [CurseForge](https://www.curseforge.com/wow/addons/allegro) or from the [releases](https://github.com/Passorete/Allegro/releases/latest)
(`Allegro-<version>.zip`) already has the `Allegro` folder: skip step 2.
In game: `/allegro` (window and HUD), `/ga` (gear), `/qr` (quests), `/dg` (dungeons).

To build the zip uploaded to CurseForge: `python3 tools/package.py` (creates `dist/Allegro-<version>.zip`
with the `Allegro` folder inside and without `tools/`).

### Supported game versions

| Version | TOC | Interface | Dungeon Guide |
|---|---|---|---|
| World of Warcraft: Forever | `Allegro_Forever.toc` / `Allegro_Camelot.toc` | 16001 | Yes |
| Retail (Midnight) | `Allegro_Mainline.toc` | 120107, 120105 (and 110007) | Yes |
| Mists of Pandaria Classic | `Allegro_Mists.toc` | 50505, 50504 | No |
| Cataclysm Classic | `Allegro_Cata.toc` | 40402 | No |
| Wrath of the Lich King Classic | `Allegro_Wrath.toc` | 38000, 30404, 30403 | No |
| Burning Crusade Classic / Anniversary | `Allegro_TBC.toc` | 20506, 20505 | No |
| Classic Era / Hardcore | `Allegro_Vanilla.toc` | 11509, 11508, 11506 | No |
| Any other | `Allegro.toc` (multi-interface) | all of the above | No |

## Highlights

- **Upgrade arrows** on bag, vendor and loot items, with a gold arrow for the best upgrade per slot. Scores
  use spec weights, hit caps, your class's armor type, paired slots and one- vs two-handed weapons.
  Ctrl+Alt+click any item to compare it with what you wear.
- **Smallest safe pull.** Metronome learns your average health and mana cost per fight and marks the threshold
  on its HUD bars, with Safe, Normal, Bold and Auto profiles (Auto is Safe on Hardcore). A sound plays
  when you are ready.
- **Rest on the move.** With the quest arrow set, Metronome works out whether you reach the objective with
  enough for the next pull: *"Leave now"* or *"Rest 6 s more"*. It also flags quest mobs ahead of you and
  elites on the way.
- **Travel planner.** Compares walking with flying from the flight points you know and with your Hearthstone,
  and tells you the fastest way to the quest arrow's objective (*"Fly to Stormwind (-3 min)"*).
- **Restock and train.** At a vendor it tops up the food, drink and ammo you already carry; at your class
  trainer it learns the spells you can afford. Hold Shift to skip.
- **Quest mob button and rare alerts.** One button (with a keybinding) targets the handiest quest mob and
  marks it; rares nearby get an on-screen warning and a sound.
- **Works with Polestar.** If Polestar is installed and the quest arrow has no target, Metronome uses
  Polestar's destination (through its public API).
- **Leveling page (new in 1.3).** XP left to level as kills and quests (learned from your own kills and
  quests, or the classic XP formula), time per level history, zones and dungeons for your level, grey quests
  you can abandon in one click and low weapon skill. Enemy tooltips show their XP and how many like them you
  still need. On level up: a summary and your next steps (talent points, riding, dungeon and zone).
  In WoW Forever it also shows where to spend your 16 Legacy points (new in 1.4): leveling, dungeons and
  raids, professions or PvP, in buying order.
- **XP from finished quests (new in 1.6).** Adds up the XP of the quests you can turn in now and tells you when it is
  enough to level up (Leveling page and `/allegro left`).
- **Old spell ranks on your bars (new in 1.7).** In Forever, Classic Era, TBC and Wrath, tells you when you know a higher
  rank of a spell that is still at its old rank on your action bars (Leveling page and `/allegro ranks`).
- **Profession cooldowns (new in 1.8).** In Forever, Classic Era, TBC and Wrath, tells you when a transmute, Mooncloth or
  another cooldown of 10 hours or more is ready again, on all your characters (Leveling page and `/allegro crafts`).
- **Weights and talents from several sources (new in 1.4).** In WoW Forever, stat weights and talent builds
  are a consensus of MythicSim's simulations and the Method and ForeverDB.net guides (Wowhead, added by hand,
  counts double where available); the talents window says how many sources take each talent.
- **Comfort helpers (new in 1.3).** Skips the chat of vendors, flight masters, trainers and bankers with a
  single option, dismounts at the flight master, fast auto loot, and optionally declines duels and accepts
  invites from friends and guild. Hold Shift to skip.
- **Layer swapper (new in 1.4.1, full group-invite round trip in 1.4.2).** In WoW Forever, Classic Era and TBC
  Anniversary, one click on the layer bar (or `/layer`) asks Allegro players in your zone and then your guild
  for an invite, accepts it, waits until the game moves you and leaves the group (on a flight it waits until
  you land). Since 1.5.0 it works only by group invites, like LayerSwap: the public layer channel mode is gone.
  Right-click the bar for the panel: who heard you, who invited you, what to do if nobody answered, ask your
  guild, pause hosting, remove your guest and, in Classic, ask for a specific layer. You host for others
  (solo, out of combat and queues, same zone, at most 5 invites every 10 minutes, and 4 minutes after your
  own swap to return the favour). In Forever, where add-ons can't see your layer, it tells you when you were
  moved (or moved back), counts the game's ~10 moves per zone and hour, and counts down to world refreshes.
  Written from scratch; it stays off if another layer add-on is loaded.
- **Bag prediction.** Warns before your bags fill up and lists what to sell: grey junk and gear that is not
  an upgrade for any of your specs (never quest items or wishlist items).
- **Quest rewards that matter.** The tracker highlights quests whose reward is an upgrade, and the turn-in
  window marks (and can pick) the best one.
- **Where you are inside a dungeon (new in 1.5).** In Forever, the game hides your position inside
  instances; Allegro works it out from the distance to a few known points, the same idea as Dungeon Maps
  Navigation (written from scratch), and draws you and your party on the route map in real time (`/dg locator`).
- **Useful-object alerts only (new in 1.5).** Glow and on-screen alerts are limited to quest objects, chests
  and the gathering nodes of your own professions (`/qr objects quest | useful | all | none`).
- **Dungeon routes.** In Forever, the route map draws each dungeon's floors from the game's own textures,
  with rooms, bosses and the path between them. The arrow follows that path from your room, since the game
  hides your position inside instances.
- **Party sync.** Party members with Allegro share whether they are ready for the pull and their quest
  progress, without chat spam.
- **No Lua error pop-ups.** Errors are logged quietly and listed with `/allegro errors`.

Full Spanish documentation, commands and architecture: [docs/README.es.md](docs/README.es.md).
Changes: [CHANGELOG.md](CHANGELOG.md).

## Testing

Allegro is tested without the game in an API simulator (`tools/sim`, Lua 5.1):

```
lua5.1 tools/sim/run.lua <RETAIL|MISTS|WRATH|TBC|VANILLA|FOREVER|LEGACY> [full|conflict|migrate]
```

All 7 game versions and 3 scenarios run with no errors. This does not replace playing it in game.

## License

Allegro is released under the GNU General Public License, version 2 (GPL-2.0); see `LICENSE`.

Some bundled data has its own license:

- Classic and TBC loot tables (`GearAdvisor/Data/Loot_*.lua`): GPL-2.0, see `GearAdvisor/Data/LICENSE.txt`.
- Dungeon entrances, routes and bosses (`DungeonGuide/Data/Geo.lua`) and classic dungeon quests
  (`DungeonGuide/Data/Quests.lua`), built from the AzerothCore world database: GPL-2.0, see `DungeonGuide/Data/LICENSE.txt`.
- Dungeon floors, drawn routes, rooms and encounters (`DungeonGuide/Data/Maps.lua`): MIT, see
  `DungeonGuide/Data/LICENSE.txt`. No images are included: textures are loaded from the game itself.

## Credits

- Loot tables and Classic drop chances: [AtlasLootClassic](https://github.com/Hoizame/AtlasLootClassic) by Hoizame
  (GPL-2.0), whose drop chances come from Wowhead.
- Dungeon entrances, routes, bosses and quests: the [AzerothCore](https://github.com/azerothcore/azerothcore-wotlk)
  world database (GPL-2.0).
- Dungeon floors, drawn routes and rooms for WoW Forever: data by Checkov23 (Forever Dungeon Routes 1.5.6, MIT).
- WoW Forever dungeon bosses and loot, stat priorities, talent builds and the Legacy tree:
  [ForeverDB](https://foreverdb.net).
- Idea for the XP of finished quests: Turn-In Queue by [Tziera](https://github.com/Tziera/wow-forever-addons)
  (GPL-3.0; no code copied, written from scratch).
- Idea for the old spell ranks on your bars: [Forever++](https://github.com/xIGBClutchIx/ForeverPlusPlus) by Cameron Weaver
  (MIT; no code copied, written from scratch).
- Idea for the profession cooldowns: [Craft Cooldown Alert](https://github.com/itsbreaded/CraftCooldownAlert) by itsbreaded
  (MIT; no code copied, written from scratch).
- WoW Forever simulated stat weights: [MythicSim](https://mythicsim.com).
- Stat priorities, talents and rotations: facts gathered from public class guides (Wowhead, Method,
  Warcraft Tavern and others); each source, with its link and date, is listed in `docs/GearAdvisor_SOURCES.md`.
