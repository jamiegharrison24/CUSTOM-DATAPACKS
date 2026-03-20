# NoElytra Datapack

A Minecraft 1.21.x datapack that removes Elytras from the game entirely via a per-tick function loop.

## Project Structure

```
NoElytra/
├── pack.mcmeta                                  # Pack metadata (pack_format: 48)
├── data/
│   ├── minecraft/tags/function/tick.json        # Registers the tick loop
│   └── no_elytra/function/remove.mcfunction     # Runs every tick to clear Elytras
```

## What it does

Every server tick, `no_elytra:remove` runs three commands:
1. Clears Elytras from all player inventories
2. Kills any Elytra item entities on the ground
3. Kills item frames holding an Elytra (targets the End Ship display)

## Installation

Place the `NoElytra/` folder inside the world's `datapacks/` directory.

## Key Details

- **Pack format:** 48 (Minecraft 1.21.x)
- **Namespace:** `no_elytra`
- **Tick function:** `no_elytra:remove`
- The plan for this datapack is in `PLAN-NoElytra-Datapack.md`
