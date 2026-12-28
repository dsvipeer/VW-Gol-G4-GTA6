# Volkswagen Gol G4 – add-on car for GTA VI

A new car of its own for GTA VI single player. It does not replace any car of the game.

**Download:** get the zip from the [latest release](https://github.com/dsvipeer/VW-Gol-G4-GTA6/releases/latest).

## Features
- Full interior with working dials
- Working headlights, tail lights, brake lights and turn signals
- Wipers fitted to the windshield
- Hood, trunk and doors open
- Crash damage
- Takes the game's paint colours

## You need
- GTA VI build 1.0.2.1
- The VODKA or LarpMoreBetter launcher
- [s21carloader](https://github.com/Parricidium/s21carloader/releases) 1.3 or newer
- Any mod menu with a vehicle spawner that supports add-on vehicles, or the optional spawn menu below

Single player / offline only. Made and tested on VODKA; other setups have different mods and may behave differently.

## Install
1. Close the game and install s21carloader if you do not have it yet.
2. Copy the `mods` folder of the download into your launcher's folder, let it merge and replace files when asked.
3. In the launcher's Mods tab, check that `0-zvipeer-cars`, `s21carloader` and `golg4` are on, then start the game.

`0-zvipeer-cars.dll` finds your game folder and gets the cars that are on ready. All my cars share this one file. To update, copy the `mods` folder over the old one.

| | |
|---|---|
| Vehicle code | `0x94F2B19ACF97833E` |
| Name | `golg4` |

## With my other cars
This download holds only this car, and it works together with my other cars. Copy their `mods` folders in any order.

s21carloader has limited room: when not all cars that are on fit, the ones that fit are loaded and `mods/zvipeer-cars.log` names the rest. My [Gol G4](https://github.com/dsvipeer/VW-Gol-G4-GTA6) and the Golf Mk5 of my [Fast and Furious Pack](https://github.com/dsvipeer/zVipeers-Fast-and-Furious-Pack-GTA6) do not fit together.

## Optional spawn menu (beta)
For when your mod menu does not list the car. It needs [VISE](https://github.com/letilav0/VISE) 0.7.1 or newer with its Luau plugin.

1. Copy the `scripts` folder from `optional-spawner` into your launcher's folder, next to `vise.ini`.
2. Press the **comma** key, or open the **Gol G4** app on the in-game phone.
3. Choose **Spawn**.

Key already used by another mod? Change it in `scripts/lib/golg4_config.luau`. The file lists every key with its name and code.

## Remove
Sell the car first if you own it or parked it in a garage, and save. Otherwise that save can stop on a black screen until the car is put back. Then delete `mods/golg4.dll` and the `mods/golg4` folder.

If you have no other car of mine, delete `mods/0-zvipeer-cars.dll` too.

Does it not show up? `mods/zvipeer-cars.log` says why in plain words. More help, and the instructions in Portuguese, are in [README.txt](README.txt).

## Re-uploading
Please do not re-upload this mod to other websites, in full or in part, and do not sell it or put it behind paid links. Share the link to this page instead. Videos and screenshots are welcome.

The GTA VI conversion, texts, pictures and spawn menu are by zVipeer. The original 3D models belong to their authors.
