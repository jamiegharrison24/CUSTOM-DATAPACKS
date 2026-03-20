# rail_overhaul:tick_main
# Runs every tick via data/minecraft/tags/function/tick.json

# Tag all minecarts on a rail
execute as @e[type=#rail_overhaul:minecarts,tag=ro_boosted] at @s if block ~ ~ ~ #minecraft:rails run tag @s add ro_process

# Assign highest matching tier tag (powered rail only)
execute as @e[tag=ro_process] at @s if block ~ ~ ~ minecraft:powered_rail if block ~ ~-1 ~ #rail_overhaul:tier4_blocks run tag @s add ro_t4
execute as @e[tag=ro_process,tag=!ro_t4] at @s if block ~ ~ ~ minecraft:powered_rail if block ~ ~-1 ~ #rail_overhaul:tier3_blocks run tag @s add ro_t3
execute as @e[tag=ro_process,tag=!ro_t4,tag=!ro_t3] at @s if block ~ ~ ~ minecraft:powered_rail if block ~ ~-1 ~ #rail_overhaul:tier2_blocks run tag @s add ro_t2

# Tier 4 boost
execute as @e[tag=ro_t4] store result score @s ro_mx run data get entity @s Motion[0] 1000
execute as @e[tag=ro_t4] store result score @s ro_mz run data get entity @s Motion[2] 1000
execute as @e[tag=ro_t4] if score @s ro_mx matches 1.. run scoreboard players operation @s ro_mx += #t4inc ro_cfg
execute as @e[tag=ro_t4] if score @s ro_mx matches ..-1 run scoreboard players operation @s ro_mx -= #t4inc ro_cfg
execute as @e[tag=ro_t4] if score @s ro_mz matches 1.. run scoreboard players operation @s ro_mz += #t4inc ro_cfg
execute as @e[tag=ro_t4] if score @s ro_mz matches ..-1 run scoreboard players operation @s ro_mz -= #t4inc ro_cfg
execute as @e[tag=ro_t4] run scoreboard players operation @s ro_mx < #t4max ro_cfg
execute as @e[tag=ro_t4] run scoreboard players operation @s ro_mx > #t4min ro_cfg
execute as @e[tag=ro_t4] run scoreboard players operation @s ro_mz < #t4max ro_cfg
execute as @e[tag=ro_t4] run scoreboard players operation @s ro_mz > #t4min ro_cfg
execute as @e[tag=ro_t4] store result entity @s Motion[0] double 0.001 run scoreboard players get @s ro_mx
execute as @e[tag=ro_t4] store result entity @s Motion[2] double 0.001 run scoreboard players get @s ro_mz

# Tier 3 boost
execute as @e[tag=ro_t3] store result score @s ro_mx run data get entity @s Motion[0] 1000
execute as @e[tag=ro_t3] store result score @s ro_mz run data get entity @s Motion[2] 1000
execute as @e[tag=ro_t3] if score @s ro_mx matches 1.. run scoreboard players operation @s ro_mx += #t3inc ro_cfg
execute as @e[tag=ro_t3] if score @s ro_mx matches ..-1 run scoreboard players operation @s ro_mx -= #t3inc ro_cfg
execute as @e[tag=ro_t3] if score @s ro_mz matches 1.. run scoreboard players operation @s ro_mz += #t3inc ro_cfg
execute as @e[tag=ro_t3] if score @s ro_mz matches ..-1 run scoreboard players operation @s ro_mz -= #t3inc ro_cfg
execute as @e[tag=ro_t3] run scoreboard players operation @s ro_mx < #t3max ro_cfg
execute as @e[tag=ro_t3] run scoreboard players operation @s ro_mx > #t3min ro_cfg
execute as @e[tag=ro_t3] run scoreboard players operation @s ro_mz < #t3max ro_cfg
execute as @e[tag=ro_t3] run scoreboard players operation @s ro_mz > #t3min ro_cfg
execute as @e[tag=ro_t3] store result entity @s Motion[0] double 0.001 run scoreboard players get @s ro_mx
execute as @e[tag=ro_t3] store result entity @s Motion[2] double 0.001 run scoreboard players get @s ro_mz

# Tier 2 boost
execute as @e[tag=ro_t2] store result score @s ro_mx run data get entity @s Motion[0] 1000
execute as @e[tag=ro_t2] store result score @s ro_mz run data get entity @s Motion[2] 1000
execute as @e[tag=ro_t2] if score @s ro_mx matches 1.. run scoreboard players operation @s ro_mx += #t2inc ro_cfg
execute as @e[tag=ro_t2] if score @s ro_mx matches ..-1 run scoreboard players operation @s ro_mx -= #t2inc ro_cfg
execute as @e[tag=ro_t2] if score @s ro_mz matches 1.. run scoreboard players operation @s ro_mz += #t2inc ro_cfg
execute as @e[tag=ro_t2] if score @s ro_mz matches ..-1 run scoreboard players operation @s ro_mz -= #t2inc ro_cfg
execute as @e[tag=ro_t2] run scoreboard players operation @s ro_mx < #t2max ro_cfg
execute as @e[tag=ro_t2] run scoreboard players operation @s ro_mx > #t2min ro_cfg
execute as @e[tag=ro_t2] run scoreboard players operation @s ro_mz < #t2max ro_cfg
execute as @e[tag=ro_t2] run scoreboard players operation @s ro_mz > #t2min ro_cfg
execute as @e[tag=ro_t2] store result entity @s Motion[0] double 0.001 run scoreboard players get @s ro_mx
execute as @e[tag=ro_t2] store result entity @s Motion[2] double 0.001 run scoreboard players get @s ro_mz

# Speed cop - clamp carts on rail with no tier block underneath
execute as @e[tag=ro_process,tag=!ro_t4,tag=!ro_t3,tag=!ro_t2] at @s unless block ~ ~-1 ~ #rail_overhaul:any_tier_blocks run tag @s add ro_vanilla
execute as @e[tag=ro_vanilla] store result score @s ro_mx run data get entity @s Motion[0] 1000
execute as @e[tag=ro_vanilla] store result score @s ro_mz run data get entity @s Motion[2] 1000
execute as @e[tag=ro_vanilla] run scoreboard players operation @s ro_mx < #vanilla_max ro_cfg
execute as @e[tag=ro_vanilla] run scoreboard players operation @s ro_mx > #vanilla_min ro_cfg
execute as @e[tag=ro_vanilla] run scoreboard players operation @s ro_mz < #vanilla_max ro_cfg
execute as @e[tag=ro_vanilla] run scoreboard players operation @s ro_mz > #vanilla_min ro_cfg
execute as @e[tag=ro_vanilla] store result entity @s Motion[0] double 0.001 run scoreboard players get @s ro_mx
execute as @e[tag=ro_vanilla] store result entity @s Motion[2] double 0.001 run scoreboard players get @s ro_mz

# Clean up tags
tag @e[tag=ro_process] remove ro_process
tag @e[tag=ro_t4] remove ro_t4
tag @e[tag=ro_t3] remove ro_t3
tag @e[tag=ro_t2] remove ro_t2
tag @e[tag=ro_vanilla] remove ro_vanilla
