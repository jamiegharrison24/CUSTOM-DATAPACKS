# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

**Minecart Overhaul** — a Minecraft Java 1.21.x datapack (pack_format: 48) that adds speed tiers, station utilities, and freight improvements to minecarts. See `plan.md` for the full PRD.

- **Namespace**: `rail_overhaul`
- **Load entrypoint**: `data/minecraft/tags/function/load.json` → `rail_overhaul:config`
- **Tick loop**: `config.mcfunction` schedules `rail_overhaul:tick_main 1t`; `tick_main` reschedules itself at the end each tick.

## Datapack Structure

```
rail_overhaul/
├── pack.mcmeta
└── data/
    ├── minecraft/tags/function/
    │   └── load.json                          # Registers config (runs on load/reload; arms tick loop)
    └── rail_overhaul/
        ├── function/
        │   ├── tick_main.mcfunction           # Calls all subsystems each tick
        │   ├── config.mcfunction              # Scoreboard init (run via load tag)
        │   ├── speed/
        │   │   └── apply_speed_tiers.mcfunction
        │   ├── station/
        │   │   ├── apply_brakes.mcfunction
        │   │   └── apply_heal.mcfunction
        │   └── freight/
        │       └── apply_invulnerability.mcfunction
        └── tags/
            ├── block/             # NOTE: singular — matches Minecraft's registry name
            │   ├── tier1_blocks.json          # dirt, cobblestone, planks, netherrack
            │   ├── tier2_blocks.json          # smooth_stone, polished_andesite, deepslate_bricks
            │   ├── tier3_blocks.json          # copper_block, iron_block
            │   ├── tier4_blocks.json          # gold_block, netherite_block
            │   ├── brake_blocks.json          # soul_sand
            │   └── heal_blocks.json           # emerald_block
            └── entity_type/               # NOTE: singular — matches Minecraft's registry name
                ├── minecarts.json             # all rideable minecart types
                └── freight_minecarts.json     # chest_minecart, hopper_minecart
```

## Key Mechanics & Constraints

### Speed Tiers
- Check block at `~ ~-1 ~` (under the rail) each tick per minecart.
- Evaluate tiers highest-first (4→3→2→1); apply only the highest match. Tier 1 = no action.
- Boost is **incremental along the existing Motion vector** — do **not** set Motion to a fixed value or the cart loses its direction.
- Per-axis integer clamping used as a practical approximation of magnitude clamping (true sqrt-based magnitude is not available natively).
- Use `execute store result score` + `data get entity @s Motion[0]` (etc.) with a scale factor (×1000) to work in integers, then write back with `execute as @e[tag=roX] store result entity @s Motion[0] double 0.001 run scoreboard players get @s ro_mx`.
- **Do NOT use `execute as @e[...] run function` for boost logic** — in 1.21.11, calling a sub-function via `execute run function` from within a scheduled function's entity loop does not correctly propagate `@s` to the sub-function. All boost logic is inlined directly in `apply_speed_tiers.mcfunction`.
- Tier tags used: `ro_process` (on rail), `ro_t4/t3/t2` (tier-specific). All cleaned up at end of each tick.

### Station Utilities
- **Brakes**: `data modify entity @s Motion set value [0.0d,0.0d,0.0d]` when `~ ~-1 ~` matches `#rail_overhaul:brake_blocks`. Target via `#rail_overhaul:minecarts`.
- **Healer**: Use `execute as @a on vehicle at @s if block ~ ~-1 ~ #rail_overhaul:heal_blocks` — runs as the player, positioned at the vehicle. Per-player scoreboard cooldown (≥ 40 ticks). Applies `saturation` + `instant_health`.

### Freight
- `apply_invulnerability`: Checks `#minecraft:rails` tag at `~ ~-1 ~` — sets `Invulnerable:1b` on rail, `0b` off rail. Must **not** leave carts permanently invulnerable.

## Configuration

`config.mcfunction` initialises all scoreboards. Called via `load.json` so values reset on `/reload`. Tuneable values:
- `tier2_max`, `tier3_max`, `tier4_max` — per-axis speed caps (scaled integers, e.g. ×1000)
- `heal_cooldown` — ticks between heal triggers per player

## Tick Loop Pattern

This datapack uses `tick.json` to drive the per-tick loop (not the self-scheduling `schedule function ... 1t` pattern used in NoElytra).

**Decision: use `load.json` + `schedule` (consistent with NoElytra, more control).**
- `load.json` → `rail_overhaul:config` — arms the loop on world load and `/reload`.
- `config.mcfunction` ends with `schedule function rail_overhaul:tick_main 1t`.
- `tick_main.mcfunction` ends with `schedule function rail_overhaul:tick_main 1t` to perpetuate the loop.
- Loop can be stopped in-game with `schedule clear rail_overhaul:tick_main` (useful for debugging).
- No `tick.json` used in this datapack.

## Minecraft 1.21.x Specifics

- Pack format **48** (base, targeting 1.21/1.21.1), with `supported_formats` range **48–2147483647** so it loads without warnings on all later 1.21.x versions (e.g. 1.21.11 = format 94). No overlays needed — our functions use no version-specific syntax.
- Pack format **48** base.
- Functions folder path is `function/` (singular), not `functions/`.
- Tag folder for functions is `data/minecraft/tags/function/` (singular).
- Entity selectors for minecart types: `minecraft:minecart`, `minecraft:chest_minecart`, `minecraft:hopper_minecart`, `minecraft:furnace_minecart`.
- `#minecraft:rails` block tag covers all six rail types.
- NBT Motion array is `[Xd, Yd, Zd]` (doubles). Index access: `Motion[0]`, `Motion[1]`, `Motion[2]`.
- Use `execute store` + `data get` with a scale factor for Motion arithmetic — no native float math in `.mcfunction`.
