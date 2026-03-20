# Rail Overhaul - Speed Tier Reference

All values use x1000 integer scale (e.g. 1000 = 1.0 blocks/tick).
Server plugin cap is 3000 (3.0 b/t).

## Speed Context

| Reference point         | Approx scale value |
|-------------------------|--------------------|
| Vanilla plain rail cop  | 250                |
| Horse (fast)            | ~710               |
| Boat on regular ice     | ~1800              |
| Boat on packed ice      | ~2000              |
| Boat on blue ice        | ~3600 (above cap)  |

## Track Layout

```
[tier block]  <- directly under the rail
[rail]        <- cart rides here
```

## Tiers

| Tier    | Name          | Blocks                                            | Cap  | Increment | Beats          |
|---------|---------------|---------------------------------------------------|------|-----------|----------------|
| Vanilla | Plain rail    | no tier block underneath                          | 250  | none      | -              |
| 1       | Dirt Line     | dirt, cobblestone, planks, netherrack             | 250  | none      | -              |
| 2       | Commuter Rail | smooth_stone, polished_andesite, deepslate_bricks | 800  | 75        | Horse          |
| 3       | Bullet Train  | copper_block, iron_block                          | 1600 | 125       | Regular ice    |
| 4       | Hyperloop     | gold_block, netherite_block                       | 3635 | 188       | Blue ice       |

## Scoreboard Variables (ro_cfg)

| Variable      | Value | Description                  |
|---------------|-------|------------------------------|
| #vanilla_max  | 250   | Plain rail positive axis cap |
| #vanilla_min  | -250  | Plain rail negative axis cap |
| #t2max        | 800   | Tier 2 positive axis cap     |
| #t2min        | -800  | Tier 2 negative axis cap     |
| #t2inc        | 75    | Tier 2 boost per tick        |
| #t3max        | 1600  | Tier 3 positive axis cap     |
| #t3min        | -1600 | Tier 3 negative axis cap     |
| #t3inc        | 125   | Tier 3 boost per tick        |
| #t4max        | 3635  | Tier 4 positive axis cap     |
| #t4min        | -3635 | Tier 4 negative axis cap     |
| #t4inc        | 188   | Tier 4 boost per tick        |
