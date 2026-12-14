# Personal Red: compatibility-focused PureRGB ports

Source reference: [PureRGB v2.7.8](https://github.com/Vortyne/pureRGB/releases/tag/v2.7.8).
Base: Personal Red's Cinnabar Volcano and restored Route 21 shoreline
(`a180268`). Build with `make` and RGBDS 0.6.x. Keep a backup of your save
before switching test builds.

To apply the bundled source diff, start from a clean checkout at `a180268`
and run `git apply --index personal-red-purergb.patch`.

## Controls and menus

- Hold **START** during boot to skip the introduction.
- When teaching a move to a Pokémon that already knows four, press **START**
  to select the move to forget. **B** backs out; **A** does not confirm.
- Elevator menus label the current floor.
- Deposit, withdraw, and release show the highlighted Pokémon's species, party
  icon, and stored types. The existing nickname screen already identifies the
  species and was left alone.
- Open a Pokémon's Pokédex **Area** page and press **Left/Right** to cycle between
  the general map and Old, Good, and Super Rod locations. There is no unlock.
  Locations use Personal Red's rod tables.

## Audio, battles, and maps

- Added the Giovanni encounter track, female-trainer victory arrangement,
  Mom's healing cue, and NPC-trade music. The Safari Zone uses PureRGB's
  extended four-channel arrangement, while evolution keeps the original cue.
  Overworld music still restarts instead of resuming a saved playback position
  after battle.
- Burn and poison use different effects; the Poké Doll animates. SHIFT does
  not offer a switch if every reserve has fainted.
- Updated the matchups for types that exist in Gen I in offline battles only.
  Every nonzero link state uses the preexisting chart. No new types were added.
- Reintroduced Rookie, Ranger, Firefighter, Cool Kid, Soldier, Chief,
  Fist Fighter, Fitness Pro, and Sprinter with their prototype portraits.
  Representative Kanto trainers use those classes without changing their
  parties or rematch flags. Existing Chief encounters are retained.
- Fly works from both Celadon roofs, which now show building facades.
  The Pokémon Center nurse cannot be re-triggered until the player steps
  away. The Mansion 3F burglar no longer wanders into the path.
- Fuchsia's Lapras swims; Lance turns to face the player; Silph's rival visibly
  warps away; Silph's 11F monitor mentions Porygon. Five gym trainers now
  acknowledge that their leader has been beaten. Dig has a short overworld
  animation without changing where it takes the player.
- The Power Plant uses the expanded reactor layout and tileset, with a direct
  stair connection and Personal Red’s existing Zapdos event and reset flags.
  A save made inside the old Power Plant loads at the new entrance.
- Seafoam has icy graphics and animated currents, with running-water sounds
  close to the currents on B3F and B4F. The existing boulder puzzle is retained.
- Articuno, Moltres, Zapdos, and Mewtwo each get a short pre-battle animation
  adapted to Personal Red’s sprites and map scripts. Snorlax is unchanged.
- Already present in the base: rival loss text, HMs accepted at daycare,
  the Route 17 sign accessible from below, and Transform move-reordering
  protection.

## Compatibility boundary

The original species, move and type IDs, save format, and cable routines
are retained. NPC-trade audio is separate from link trades. Emulator checks
covered the menus, replacement trainer rematches, legendary battle entry,
roof Fly destinations, Seafoam animation and sound, and damage calculations
for both offline and link states. No physical
retail-cartridge or Pokémon Stadium 1/2 connectivity test has been run.

### Seafoam and Power Plant visual follow-up

The Power Plant uses PureRGB 2.7.8's warm background palette. Its layout,
annex stairs, encounters and scripts are unchanged. This does not add the
reactor's switch mechanics or animated machinery.

Seafoam uses PureRGB's ice palette and exact 32×32 tile layouts for 657 of
the 675 map blocks in Personal Red's five existing floors. The other 18
retain Personal Red's shore-corner collision or boulder landing. The wider
PureRGB entrance is not imported: both entrances, warps and puzzle
coordinates stay where Personal Red expects them. New art blocks are
appended to the shared cavern table without changing existing indices.
The three full-band current tiles are treated as ordinary water by the
existing collision logic on B3F and B4F, leaving the boulder flags in
control of where the current carries the player.

### Power Plant rooftop encounter

The checkered pad and far-side stairs now connect to PureRGB's rooftop
instead of directly to each other. Zapdos only appears on the roof. The port
uses PureRGB's rooftop map, warning sign, bird art and rain drop, with a
Personal Red thunder sequence (dark clouds, rain, wing spread, and a single
lightning flash before battle). It does not add the indoor switch puzzle.

The encounter preserves the existing Zapdos event and object-hide bits, so
existing saves and the Route 25 reset use the same state. The roof occupies
an unused map ID; no retail trading, Stadium link data, or existing save
field is renumbered.

### Reactor reward

Catching or defeating Zapdos restores power to the four reactor consoles.
Inspecting the magnet then makes the first party Pokémon shiny using the
ordinary Gen II-compatible DV pattern. Already-shiny Pokémon do not use up
the charge. After one successful use, the Route 25 legendary reset and
another Zapdos victory or capture are needed before the magnet can be used
again. Fleeing does not restore power.

### Legendary scene follow-up

The short Articuno, Moltres and Mewtwo effects from the first pass have
been replaced with the full visual sequences from PureRGB v2.7.8,
adapted to Personal Red's maps and sound engine:

- Articuno opens its wings, sends two waves of sparkling ice crystals
  diagonally across the screen, and freezes the water and rocks.
- Moltres opens the wings of its existing sprite and drives an expanding
  fire orbit. Lava briefly surges at the perch without changing the map's
  collision or adding PureRGB's heat mechanic.
- Mewtwo moves before the screen fills with PureRGB's psychic-eye pattern
  and horizontal scanline ripples. The effect uses the secondary tilemap
  and restores the display before battle.

Zapdos's rooftop scene is unchanged. The three updated encounters retain
their species, levels, capture and reset flags, and battle sprites.

### Kanto Expansion Pak music

Two scores were adapted from the [Kanto Expansion Pak](https://github.com/MementoMartha/kep-hack/tree/77c92b487eb427aa20fc58f16f4584692032b3c6),
with credit to its audio contributors:

- LuciShrimp's Stadium-inspired Mewtwo battle theme plays at the Cerulean
  Cave encounter after the existing intro scene. Battle effects and the
  low-HP alarm still use the usual battle audio bank.
- The restored prototype track **Digda01** plays in Diglett's Cave and both
  entrance rooms. The hidden Mist Stone room remains unchanged.

No map or encounter data, sprite art, or link or save structures were ported.
