# Personal Red

Personal Red is an enhancement of the English Game Boy release of **Pokémon Red**, built on [Shin Pokémon Red](https://github.com/jojobear13/shinpokered) and [pret's Pokémon Red/Blue disassembly](https://github.com/pret/pokered). It keeps the original Kanto adventure and 151 Pokémon, with more to explore, a fuller postgame, and fewer trips through menus.

## What's different from vanilla Red?

### New places and encounters

- **Cinnabar Volcano:** Surf to an expanded Route 21 shoreline to find a three-room volcano. Moltres now lives here instead of in Victory Road.
- **Power Plant:** Explore an expanded plant with a reactor chamber and an open roof. Zapdos is on the roof, which you can leave using Fly. Catching or defeating Zapdos powers up the reactor and lets its magnet make your lead Pokémon shiny once. To recharge it, use the Route 25 legendary reset, then catch or defeat Zapdos again.
- **Seafoam Islands:** Icy graphics, animated currents, and rushing-water sounds near the currents. The original boulder puzzle still works.
- **Legendary encounters:** Articuno, Moltres, Zapdos, and Mewtwo have their own animated scenes before battle. Snorlax keeps its original encounter presentation.
- **Celadon rooftops:** Fly works from the Department Store and Mansion roofs, and the buildings' sides are visible from above.
- **One-cartridge Pokédex:** All 151 Pokémon can be obtained without linking to a second game. Encounter tables include starters, former version exclusives, and formerly trade- or gift-only Pokémon. Trade evolutions also have stone-based alternatives.
- **Fishing and late-game encounters:** Expanded rod pools, new fishing and Surf encounters, and higher levels for selected wild encounters after the Earth Badge. Rare fossils become available for purchase after the Elite Four, and a Special Safari setting adds more encounters while keeping Safariballs, bait, rocks, and the step limit.
- **Postgame:** The S.S. Anne returns with a tournament. There are optional superbosses, random and mirror-match trainers, and quests involving Mew, Bill's garden, and the Mist Stone. A Route 25 challenge lets you reset legendary encounters.

### Trainers, battles, and Pokémon

- **Trainer roster:** Many battle portraits now use Gold/Silver art, favoring the Japanese variants where selected. The Burglar keeps the Gen I portrait. The Silph Co. president has a dedicated portrait, and the MissingNo. superbosses use the Pokémon Tower ghost.
- **Additional classes and cameos:** Meet Rookie, Ranger, Teacher, Kiddo, Soldier, Grappler, Fitness Pro, and Sprinter. The names Maniac, Nerd, Cool Guy, and Cool Gal replace their old class labels. Route 11 has the Sandshrew trainer and dialogue inspired by the anime.
- **NPC trades:** Ten in-game trades have their own Pokémon nicknames and Original Trainer names. Trainer IDs are still generated at trade time; previous trades are not rewritten.
- **Battle improvements:** An EXP bar, expanded trainer AI with optional switching, repeatable trainer battles, a separate burn animation, and a Poké Doll animation. SHIFT skips its switch prompt when no reserve Pokémon can battle.
- **Gen I battle system with fixes:** Single-player battles use updated matchups for existing Gen I types. Link battles retain the preexisting matchup table. There are no new types or physical/special split. Inherited fixes include the Focus Energy bug, unintended misses at full accuracy, stacking badge boosts, and several trapping and Transform glitches.
- **Shinies and training:** Gen II-compatible shiny DVs, visible shiny indicators, DV and Stat EXP views, Cinnabar Lab cloning, M.Gene and the Mist Stone. M.Gene sets the highest Attack DV that makes the Pokémon female in Gen II without changing shininess. Saffron has a move deleter/relearner, and the daycare scales with progress, accepts Pokémon with HM moves, and lets you handle missed moves on pickup.
- **Optional challenge and replay settings:** Hard Mode, Nuzlocke, level scaling or an obedience cap, alternative trainer moves, randomizer toggles, battle clauses, and experimental New Game+.

### Menus, travel, and everyday play

- **Pokédex Area maps:** Press Left/Right to cycle between the general map and Old, Good, and Super Rod locations. Fishing maps are available from the start. If a view has no matching areas, the map stays visible without markers or an “Area Unknown” box.
- **Storage:** Deposit, Withdraw, and Release show the selected Pokémon's species, party icon, and type(s). The item PC opens directly to its menu. A second bag list adds 20 slots, and items can be sorted.
- **Shops and items:** TMs can be repurchased across Kanto, and TM/HM item names show the move they teach. The Celadon Hotel offers a way to earn Game Corner coins by showing Pokémon, and Celadon's postgame vendor sells normally limited items. Mist Stones cost 30,000 each after you collect the first one from the Route 13 journal.
- **Fewer repeat prompts:** Use **START** to confirm the move to forget when teaching a new move. Elevators show your current floor. A Pokémon Center nurse won't offer to heal you again until you step away.
- **Field shortcuts:** Running Shoes, quick HM use, quick bike and fishing controls, and a directional Dowser. Temporary field-move slots let you use HMs without giving up a battle move.
- **Travel safety:** Towns set blackout checkpoints as you enter; healing can set a newer checkpoint. Dig and Escape Rope remember the dungeon entrance. The Pokémon Mansion 3F Burglar no longer wanders into your path. There's also a softlock recovery shortcut.
- **Restored scenes and text:** Rival-loss dialogue, Lance turning to face the player, the Silph rival visibly warping away, the Porygon monitor on Silph 11F, a swimming Lapras in Fuchsia, and gym trainers who acknowledge their leader's defeat. Dig also has an overworld animation.

### Art, text, and sound

- **New presentation:** Professor Oak on the title screen, a varied opening Pokémon and “Gotta catch ’em all!”, a custom Super Game Boy border, selected Pokémon sprite replacements, Blue-style slot machines, rounded text boxes, and a redesigned Pokédex diploma signed by Professor Oak. Hold **START** at boot to skip the intro.
- **Polished English text:** Mixed-case menus and dialogue, revised names and descriptions, and more consistent signs, battle messages, and line breaks.
- **Color and hardware features:** Play as a boy or girl. Game Boy Color adds enhanced palettes and colored battle effects. Yellow's stereo audio, a Sound Test, and Game Boy Printer support are carried over from Shin Pokémon Red.
- **New music:** Added or restored music for Giovanni, female-trainer victories, Mom's healing, NPC trades, Safari Zone, Mewtwo, and Diglett's Cave. Overworld music restarts after battle instead of resuming mid-track.

## Build and compatibility

Use **RGBDS 0.6.x** (0.6.1 was used for the current builds) and run `make` from the repository root. This fork builds **`red.gbc`** only. See [toolchain setup](INSTALL.md). The older Shin BPS patches under `patches_and_info/` are not Personal Red builds.

The ROM supports monochrome Game Boy and Game Boy Color modes; both have been exercised in emulation. Retail link trading and Pokémon Stadium 1/2 connectivity are compatibility goals. The recent ports preserve the cartridge header and save, party, and box layouts, and the offline type-chart changes are kept out of link battles. Physical retail-cartridge and Stadium testing has not been done for the current build. Back up your save before moving it between builds.

## Credits and further reading

- [Shin Pokémon Red documentation and full original credits](README.shinpokered.md), preserved for the inherited features, fixes, and project terms. Its release, branch, and device notes refer to the upstream project.
- [Guide to New Player Functions](patches_and_info/Guide_to_New_Player_Functions.md) for inherited shortcuts and options. Some details differ in Personal Red.
- [PureRGB by Vortyne](https://github.com/Vortyne/pureRGB) for map, menu, audio, and encounter features. See the [port notes](patches_and_info/purergb-compat-ports.md) for implementation details.
- [Kanto Expansion Pak](https://github.com/MementoMartha/kep-hack) and its audio contributors for the Stadium-inspired Mewtwo theme and restored prototype Diglett's Cave track.

Personal Red is an unofficial, non-commercial fan project and is not affiliated with Nintendo, Creatures, or GAME FREAK.
