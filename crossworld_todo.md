Future todo
* Linked game

Cane of Somaria/Power Gloves/Shooter/Switch Hook/Mermaid Suit/Harp
Magic boomerang/Rod of Seasons/Slingshot/Fool's ore/Magnet gloves/Rocs Cape
* Texts
* interactionData.s/treasureObjectData.s/etc for rando when getting as treasure

Harp
* background blank sprites
* music

Rando todo:
*. Skip credits


Graphical bugs
* exclamation mark/talking to pirate captain - creates black box on harp icon
* getting heart container in d5 changes N in magnet glove - FR: not reproduced since the status bar tiles of the Seasons items moved (frRestoreHudExtras)
* tokay trading shop glitches??? - ask Nitroz
* grabbing strange flute in ages from shop shows 000 rupees - FR: fixed (status bar tiles over the shop prices, see gfxHeader20)
* flying in to rolling ridge peg tree, the tree has 123, etc graphics - FR: fixed (gfx_hud back to 32 tiles)
* rosa doors re-lock after some condition??? - ask Nitroz
Seasons finished first, then Ages (reported on romhacking.net, v1.5) - FR: fixed
* past portal below the maku tree stayed closed after saving it: it opened "until the seed satchel", which comes from Seasons; now until the Tune of Echoes (fr/test_seasons_first.py)
* Moosh called with the flute from Seasons couldn't be ridden (Ages' wMooshState knows nothing of it): the companion whose flute Link has can be ridden when called with it or left somewhere (frCompanionFluteOwned), story scenes unchanged; both games
* mystery seeds from Seasons: after Ambi's guard took them at the palace gate, the mystery seed tree still had the soldier take Link to the palace, where nothing plays anymore (menu and items disabled)
Seasons linked game, Sunken City underwater cave (reported on romhacking.net, v1.6) - FR: fixed
* Vire put down a scent seedling instead of the pyramid jewel (raw $4d = pyramid jewel in the original Seasons numbering, scent seedling in the crossworld one); if Link already had the seedling from Ages, nothing appeared and room flag bit 7 was set. The jewel now comes back as long as Link neither has it nor put it in the Tarm Ruins gate, so stuck saves are repaired (fr/test_pyramid_jewel.py)
Secrets between the games and maxed items (reported on romhacking.net, v1.6) - FR: fixed, see fr/test_secrets_max.py
* Farore froze on every return secret given automatically: frAutoFaroreSecret lost d (her object), which the script engine needs
* the satchel is shared but both games upgrade it (up to 5 times): from level 4, Tingle's script jumped out of its table (lockup) and the Deku scrub compared the seeds with garbage. Capped at 3 in giveTreasure_body; _loadFile repairs older saves
* low health beep at full health with more than 16 hearts: health*4 overflowed (_playHeartBeepAtInterval)
Reported on GitHub (v1.6 to v1.8) - FR: fixed in v1.9
* Facade froze in Seasons dungeon 2, and characters in the Seasons ending: jump tables with fixed addresses that had moved (fr/test_facade.py)
* long note in the file menus: the sound engine read its data in the other game's banks while SRAM code was copied (fr/test_menu_sound.py)
* more than 20 hearts: the status bar wrote past its row, over w4PaletteData. 16 hearts displayed at most
* secret entry screen: B on an empty field closes it (fr/test_farore_menu.py)
Doors between the games: OPT_DOORS_PLACE ($3ffc), Vasu's shop (0) or Farore's library in the Maku Tree (1), see fr/test_doors.py
