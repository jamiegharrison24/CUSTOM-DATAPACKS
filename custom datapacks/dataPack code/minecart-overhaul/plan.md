## Minecraft Minecart Overhaul – PRD

### Overview
- **Goal**: Overhaul minecart gameplay with:
  - Block-based speed tiers (Maglev-style track).
  - Station utilities (braking, healing).
  - Freight improvements (safer cargo on rails).
- **Target version**: Minecraft Java 1.21.x datapack.
- **Scope**: Survival-friendly, progression-based upgrade for a long-term SMP.

### Player Experience

- **Early game (Dirt Line)**
  - Uses cheap blocks (dirt, cobble, wood, netherrack).
  - Feels like vanilla: same speed and friction.
  - Used for first tunnels / basic transport.

- **Mid game (Commuter Rail & Bullet Train)**
  - Players invest in smelted stone and decorative blocks for 2× speed.
  - Copper / iron infrastructure gives 4× "bullet train" lines, ideal for Nether highways.

- **Late game (Hyperloop)**
  - Gold / netherite-based lines deliver the **maximum allowed speed** (capped to avoid lag).
  - Feels like true endgame infrastructure: rare, expensive, and very fast.

- **Stations**
  - Soul Sand braking zones that stop trains exactly at platforms.
  - Emerald healer tiles that refill hunger and give a quick heal while moving.

- **Freight**
  - Chest/hopper minecarts are safe while on rails (no creeper- or ghast-destroyed carts).

### Functional Requirements

#### 1. Speed Tiers

- **Behavior**
  - System checks the block directly under the rail (`~ ~-1 ~`) each tick for each minecart.
  - Speed tiers are determined by **block tags**, not hard-coded blocks.
  - Uses `execute store` + `data get` with integer scale factors for Motion arithmetic (no native float math in `.mcfunction`).
  - Boost is applied **incrementally along the existing Motion vector** — Motion is never set to a fixed value, preserving cart direction.
  - Per-axis clamping is used as a practical approximation of magnitude clamping (true vector magnitude requires sqrt, which is not available natively).

- **Tiers**
  - **Tier 1 – Dirt Line (baseline)**
    - Blocks: dirt, cobblestone, planks, netherrack (configurable via tag).
    - Effect: No change to vanilla speed/physics.
  - **Tier 2 – Commuter Rail (~2× speed)**
    - Blocks: smooth stone, polished andesite, deepslate bricks.
    - Effect: Gradual boost to cart Motion up to a Tier 2 max-speed cap.
  - **Tier 3 – Industrial Bullet Train (~4× speed)**
    - Blocks: copper block, iron block.
    - Effect: Stronger acceleration and higher speed cap than Tier 2.
  - **Tier 4 – Hyperloop (maximum server-safe speed)**
    - Blocks: gold block, netherite block.
    - Effect: Fastest acceleration and highest cap, still hard-limited for server stability.

- **Constraints**
  - Must clamp Motion so carts do not exceed a configurable safe maximum (per-axis approximation).
  - Only apply boosts when the cart is **on rails** (including powered, detector, activator) — verified via `#minecraft:rails` block tag.
  - Must feel smooth and directional (boost primarily along existing motion vector).
  - Tier 1 = vanilla behaviour (no changes applied).

#### 2. Station Utilities

- **Braking Zone**
  - Block: Soul Sand (configurable via tag).
  - Behavior: Carts over a braking block instantly have their Motion set to zero.
  - Use case: Exact stopping at stations.
  - Target selector: `#rail_overhaul:minecarts` entity type tag (covers all rideable minecart types).

- **Drive-Thru Healer**
  - Block: Emerald Block (configurable via tag).
  - Behavior:
    - Target players via `execute as <player> on vehicle at @s` — checks `~ ~-1 ~` of the vehicle.
    - Apply short `saturation` and small `instant_health` effect.
    - Must respect a per-player scoreboard **cooldown** (≥ 2 seconds / 40 ticks) to avoid effect spam.
  - Use case: Regain hunger/health without stopping.

#### 3. Freight Physics

- **Indestructible Freight (on-rail only)**
  - Applies to: chest minecarts and hopper minecarts (entity type tag `#rail_overhaul:freight_minecarts`).
  - Behavior:
    - While `~ ~-1 ~` matches `#minecraft:rails`: set `Invulnerable:1b`.
    - Off rails: revert to `Invulnerable:0b`.
  - Requirement: Carts must **not** be permanently invulnerable once off the rail system.

### Non-Functional Requirements

- **Performance**
  - All logic runs via `tick` functions and must scale reasonably with:
    - Dozens of active minecarts.
    - Several players on large rail networks.
  - Use entity tags and block tags to scope operations tightly.

- **Configurability**
  - All block choices for tiers and utilities must be defined in **tag JSONs**.
  - Speed caps and heal cooldown must be tunable via scoreboards.

- **Compatibility**
  - No base game behavior replaced; only datapack tick-based logic.
  - Should not break vanilla rails/redstone; can coexist with existing builds.

---

## Technical Plan

### 1. Datapack Structure

- **Namespace**: `rail_overhaul`
- **Folders**
  - `data/rail_overhaul/function/`
    - `tick_main.mcfunction`
    - `speed/…`
    - `station/…`
    - `freight/…`
    - `config.mcfunction`
  - `data/rail_overhaul/tags/blocks/`
    - `tier1_blocks.json`
    - `tier2_blocks.json`
    - `tier3_blocks.json`
    - `tier4_blocks.json`
    - `brake_blocks.json`
    - `heal_blocks.json`
  - `data/rail_overhaul/tags/entity_types/`
    - `minecarts.json`         — all rideable minecart types
    - `freight_minecarts.json` — chest_minecart, hopper_minecart
  - `data/minecraft/tags/function/`
    - `tick.json` (to include `rail_overhaul:tick_main`)
    - `load.json` (to include `rail_overhaul:config`)

- **Tick entrypoint**
  - `tick.json` → `rail_overhaul:tick_main`
  - `tick_main.mcfunction` calls:
    - `rail_overhaul:speed/apply_speed_tiers`
    - `rail_overhaul:station/apply_brakes`
    - `rail_overhaul:station/apply_heal`
    - `rail_overhaul:freight/apply_invulnerability`

- **Load entrypoint**
  - `load.json` → `rail_overhaul:config`
  - Resets all scoreboards on `/reload`.

### 2. Speed Tier Implementation

- **Core logic (per tick)**
  - Select all minecarts via `#rail_overhaul:minecarts` entity type tag.
  - For each cart, at its position:
    - Check block `~ ~-1 ~` against tier tags in order (4 → 3 → 2 → 1).
    - For highest matching tier:
      - Read current `Motion` NBT components using `execute store result score` + `data get entity @s Motion[0/1/2]` with a scale factor (e.g. ×1000 to work in integer milliblocks/tick).
      - Add a fixed increment to each non-zero axis (preserves direction without normalisation).
      - Clamp each axis score to ±tier_max, then write back with `data modify entity @s Motion set value`.
  - Tier 1 match (or no match): no action taken.

- **Config**
  - Scoreboards for:
    - `tier2_max`, `tier3_max`, `tier4_max` — per-axis speed caps (scaled integers).
    - `heal_cooldown` — ticks between heal triggers per player.

### 3. Station Utilities Implementation

- **Brakes**
  - Function `station/apply_brakes`:
    - `execute as @e[type=#rail_overhaul:minecarts] at @s if block ~ ~-1 ~ #rail_overhaul:brake_blocks run data modify entity @s Motion set value [0.0d,0.0d,0.0d]`

- **Healer**
  - Function `station/apply_heal`:
    - `execute as @a on vehicle at @s if block ~ ~-1 ~ #rail_overhaul:heal_blocks` — runs as the player, positioned at the vehicle.
    - Check and decrement per-player `heal_cooldown` scoreboard; skip if > 0.
    - Apply:
      - `effect give @s saturation 2 1`
      - `effect give @s instant_health 1 0`
    - Reset cooldown to configured value (e.g. 40 ticks).

### 4. Freight Logic Implementation

- **Invulnerability on rails**
  - Function `freight/apply_invulnerability`:
    - Target `@e[type=#rail_overhaul:freight_minecarts]`.
    - If `block ~ ~-1 ~ #minecraft:rails` → `data modify entity @s Invulnerable set value 1b`.
    - Else → `data modify entity @s Invulnerable set value 0b`.

### 5. Configuration & Tuning

- **`config.mcfunction`**
  - Called via `load.json`; runs on world load and `/reload`.
  - Creates scoreboards and sets default values for:
    - `tier2_max`, `tier3_max`, `tier4_max` — speed caps per tier (scaled integers).
    - `heal_cooldown` — ticks between heal triggers.

- **Tag JSONs**
  - Provide default entries as per PRD, but allow easy edits:
    - Server admins can add/remove blocks without touching functions.

### 6. Testing Notes

- Build a simple test world with:
  - Four straight tracks (one per tier) and timing markers.
  - One station with:
    - Soul Sand brake.
    - Emerald heal strip.
  - A freight line with:
    - Chest minecarts on rail and off rail.
    - Creepers/ghasts nearby to verify invulnerability only applies on rail.

- Verify:
  - Progression feels meaningful (each tier noticeably faster).
  - Stopping is predictable (hard stop on soul sand).
  - Heal cooldown prevents spam; effect applies correctly to riding player only.
  - Freight carts become vulnerable again once pushed off rails.
