# Allegro 1.0.0

*English · [Español](README.es.md)*

**Allegro** is an all-in-one leveling companion for World of Warcraft, built first for **WoW Forever**.
It brings four parts together in one addon, and they share what they know with each other:

| Part | What it does | Command |
|---|---|---|
| **GearAdvisor** | Tells you whether an item is an upgrade: a card in the item tooltip, upgrade arrows on bags, vendor and loot, an item comparer, an S–F grade for your gear, stat priority per spec and level, a per-slot plan, a wishlist, recommended talents, rotation and macros, professions, and boss loot tables. | `/ga` |
| **Quest Radar** | Quests: its own tracker, an arrow to the next objective, icons over quest mobs, glowing quest objects, minimap icons, party progress, a quest journal and history, and automatic turn-in and reward choice. | `/qr` |
| **Tempo Engine** | Pacing: learns from your fights how much health and mana the next pull needs, tells you when to stop resting and regenerate on the way, predicts when your bags will be full and what to sell, and tracks XP per hour. | `/allegro` |
| **Dungeon Guide** | Step-by-step dungeon guide (Forever and Retail): a large arrow with distance and walking time, a route map with floors, rooms, bosses and zoom, a mini guide, a path on the minimap, and loot per boss. | `/dg` |

Everything opens from a **single window** with a sidebar (`/allegro`) or from the minimap button.
Allegro needs no other addon and reads no data from other addons.

> **Allegro used to be called Tempo Suite** (up to 5.2.0). With the new name, versions start again at 1.0.0.
> See [Coming from Tempo Suite](#coming-from-tempo-suite) to keep your settings.

**Language:** the interface is in Spanish by default. The core, the Tempo HUD and GearAdvisor are also
available in English (`/ga idioma en`); Quest Radar and Dungeon Guide are Spanish only for now.

## Install

1. Close the game.
2. Copy the `Allegro` folder into `World of Warcraft\<version>\Interface\AddOns\`
   (the Forever folder, `_retail_`, `_classic_`, `_anniversary_` or `_classic_era_`).
   The final path must be `...\Interface\AddOns\Allegro\Allegro.toc`.
3. In game: `/allegro` (window and HUD), `/ga` (gear), `/qr` (quests), `/dg` (dungeons).

To build the zip uploaded to CurseForge: `python3 tools/package.py` (creates `dist/Allegro-<version>.zip`
with the `Allegro` folder inside and without `tools/`).

### Coming from Tempo Suite

The game stores each addon's settings in a file named after its folder. Since the folder changes from
`TempoSuite` to `Allegro`, do this once:

1. With the game closed, delete `Interface\AddOns\TempoSuite` and copy `Allegro`.
2. To keep your settings, rename `WTF\Account\<ACCOUNT>\SavedVariables\TempoSuite.lua` to `Allegro.lua`.
   Do the same in `WTF\Account\<ACCOUNT>\<Realm>\<Character>\SavedVariables\` for each character.
3. On login Allegro brings over your settings, journal, wishlist and learned data, and says so in chat.
   If you don't rename the files, Allegro starts with default settings.

Also:

- The main command is `/allegro`. `/tempo` still works; `/temposuite` does not.
- The suite's **key bindings** have new names: set them again under Options > Keybindings > AddOns >
  Allegro. Quest Radar bindings are unchanged.
- The version check between players only compares with other Allegro users (Tempo Suite 5.2.0 does not
  count as newer).
- If Tempo Suite is still enabled, Allegro warns you in chat so you can remove it.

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
- **Smallest safe pull.** Tempo learns your average health and mana cost per fight and marks the threshold
  on its HUD bars, with Safe, Normal, Bold and Auto profiles (Auto is Safe on Hardcore). A sound plays
  when you are ready.
- **Rest on the move.** With the quest arrow set, Tempo works out whether you reach the objective with
  enough for the next pull: *"Leave now"* or *"Rest 6 s more"*. It also flags quest mobs ahead of you and
  elites on the way.
- **Bag prediction.** Warns before your bags fill up and lists what to sell: grey junk and gear that is not
  an upgrade for any of your specs (never quest items or wishlist items).
- **Quest rewards that matter.** The tracker highlights quests whose reward is an upgrade, and the turn-in
  window marks (and can pick) the best one.
- **Dungeon routes.** In Forever, the route map draws each dungeon's floors from the game's own textures,
  with rooms, bosses and the path between them. The arrow follows that path from your room, since the game
  hides your position inside instances.
- **Party sync.** Party members with Allegro share whether they are ready for the pull and their quest
  progress, without chat spam.
- **No Lua error pop-ups.** Errors are logged quietly and listed with `/allegro errores`.

Full Spanish documentation, commands and architecture: [README.es.md](README.es.md).
Changes: [CHANGELOG.md](CHANGELOG.md).

## Testing

Allegro is tested without the game in an API simulator (`tools/sim`, Lua 5.1):

```
lua5.1 tools/sim/run.lua <RETAIL|MISTS|WRATH|TBC|VANILLA|FOREVER|LEGACY> [full|conflict|migrate]
```

All 7 game versions and 3 scenarios run with no errors. This does not replace playing it in game.

## Data licenses

Some bundled data has its own license:

- Classic and TBC loot tables (`GearAdvisor/Data/Loot_*.lua`): GPL-2.0, see `GearAdvisor/Data/LICENSE.txt`.
- Dungeon entrances, routes and bosses (`DungeonGuide/Data/Geo.lua`, built from the AzerothCore world
  database): GPL-2.0, see `DungeonGuide/Data/LICENSE.txt`.
- Dungeon floors, drawn routes, rooms and encounters (`DungeonGuide/Data/Maps.lua`): MIT, see
  `DungeonGuide/Data/LICENSE.txt`. No images are included: textures are loaded from the game itself.
