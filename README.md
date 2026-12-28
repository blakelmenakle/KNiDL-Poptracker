# Kirby Nightmare in Dream Land Tracker for Archipelago

## AI Disclosure

No AI was knowingly used to create this pack outside of VS Code's auto-complete feature.

## Features

* Ability Unlock Tracking
* Star Rod Piece Tracking
* Arena, Museum, Warp Station, and Stage Keys Tracking
* Enemy Ability Shuffle Tracking
* Stage Shuffle Tracking

## Settings

* Autofill Logic Settings: Autofills logic settings (including star rod piece requirements and enemy ability shuffle data) when connecting to a slot.
  * May be toggled on to autofill after connecting to a slot (default: on).
* Autofill Unlocked Enemy Abilities: When Enemy Ability Shuffle is enabled, automatically fills which enemies have an ability when the ability is acquired (default: on).
* Basic or Advanced Logic
* Kracko Requires Hi-Jump Logic
* Level Lock Logic
* Level Shuffle Logic: Adds a diamond to the left of each stage entrance on the stage select screen showing which stage it leads to.
* Warp Station Skips Logic
* Enemy Ability Shuffle Logic
* Show Enemy Abilities: Adds a diamond to the right of each stage on the stage select screen showing which abilities are in the stage.
  * May be set to only show unlocked abilities (default), show all abilities, or hide all abilities.
  * Also effects whether enemies appear on individual stage maps. Enemies with unknown abilities will be shown under unlocked abilities.
* Show Stage Enemies: Hides enemy locations in individual stages if the enemy has no ability or an unknown ability (default: hides no and unknown abilities).

## Ability Auto-Fill Options

* Found under the Enemy Ability tab.
* Reset Abilities: Sets all enemy abilities to their default non-randomized ability.
* Clear Abilities: Sets all enemies to Unknown ability. 
  * Recommended to press this upon starting a new abilty shuffle file to clear the base abilities.
* Fill Abilities: Sets the enemy abilities for any ability you have unlocked (or any enemy with no ability).
* Fill All Abilities: Sets all enemy abilities to their randomized ability.
  * If ability shuffle is off, then abilities will be set to their default non-randomized ability.
  * Note: If you are not connected to a slot, then abilities will be set to their default non-randomized ability.

## Installation

Download the latest release from the releases section, place it into `/poptracker/packs/` and you're all set!

PopTracker v0.35.4 or higher is recommended.

## More Info

Download Poptracker [here](https://github.com/black-sliver/PopTracker)

Join the ['Unofficial' PopTracker Discord Server](https://discord.com/invite/gwThqMCPgK)!

## Special Thanks

VizCount for creating the [Kirby Nightmare in Dream Land AP World](https://github.com/VizCount467/Kirby-NIDL-AP/releases).  
Stripes007 for creating the [PopTracker Pack Builder](https://github.com/StripesOO7/poptracker-pack-builder).


## Known Issues

* Enemies in individual stage maps will show as available even if the stage is not available (this is a visual bug on the stage maps and does not impact logic nor the indicators on the Stage Select maps).
* Stages in Levels 5, 6, or 7 may incorrectly show in logic when Kracko Requires Hi-Jump is enabled but the only access to those levels is via defeating Kracko without Hi-Jump.
