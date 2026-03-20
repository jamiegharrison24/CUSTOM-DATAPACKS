# Rail Overhaul - Speed Tier Reference

All values use x1000 integer scale (e.g. 1000 = 1.0 blocks/tick).
Minecraft hard cap is 1000 (1.0 b/t).

## Track Layout

```
[tier block]  <- directly under the rail
[rail]        <- cart rides here
```

## Tiers

| Tier    | Name          | Blocks                                            | Cap  | Increment | Approx b/t |
|---------|---------------|---------------------------------------------------|------|-----------|------------|
| Vanilla | Plain rail    | no tier block underneath                          | 200  | none      | ~0.2       |
| 1       | Dirt Line     | dirt, cobblestone, planks, netherrack             | 200  | none      | ~0.2       |
| 2       | Commuter Rail | smooth_stone, polished_andesite, deepslate_bricks | 500  | 20        | ~0.5       |
| 3       | Bullet Train  | copper_block, iron_block                          | 750  | 35        | ~0.75      |
| 4       | Hyperloop     | gold_block, netherite_block                       | 1000 | 50        | ~1.0 (cap) |

## Scoreboard Variables (ro_cfg)

| Variable      | Value | Description                       |
|---------------|-------|-----------------------------------|
| #vanilla_max  | 200   | Plain rail positive axis cap      |
| #vanilla_min  | -200  | Plain rail negative axis cap      |
| #t2max        | 500   | Tier 2 positive axis cap          |
| #t2min        | -500  | Tier 2 negative axis cap          |
| #t2inc        | 20    | Tier 2 boost per tick             |
| #t3max        | 750   | Tier 3 positive axis cap          |
| #t3min        | -750  | Tier 3 negative axis cap          |
| #t3inc        | 35    | Tier 3 boost per tick             |
| #t4max        | 1000  | Tier 4 positive axis cap          |
| #t4min        | -1000 | Tier 4 negative axis cap          |
| #t4inc        | 50    | Tier 4 boost per tick             |
