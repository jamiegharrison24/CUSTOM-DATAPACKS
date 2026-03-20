# rail_overhaul:config
# Runs on world load and /reload. Resets all scoreboards.

# Reset scoreboards
scoreboard objectives remove ro_mx
scoreboard objectives remove ro_mz
scoreboard objectives remove ro_cfg
scoreboard objectives add ro_mx dummy
scoreboard objectives add ro_mz dummy
scoreboard objectives add ro_cfg dummy

# Vanilla speed cop cap
scoreboard players set #vanilla_max ro_cfg 250
scoreboard players set #vanilla_min ro_cfg -250

# Tier 2 - Commuter Rail (above horse speed)
scoreboard players set #t2max ro_cfg 800
scoreboard players set #t2min ro_cfg -800
scoreboard players set #t2inc ro_cfg 75

# Tier 3 - Bullet Train
scoreboard players set #t3max ro_cfg 1600
scoreboard players set #t3min ro_cfg -1600
scoreboard players set #t3inc ro_cfg 125

# Tier 4 - Hyperloop (beats blue ice boats)
scoreboard players set #t4max ro_cfg 3635
scoreboard players set #t4min ro_cfg -3635
scoreboard players set #t4inc ro_cfg 188
