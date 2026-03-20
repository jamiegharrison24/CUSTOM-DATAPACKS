# ============================================================
# Better Books | run_press.mcfunction
# Executes AS the master copy written_book entity, AT its position.
# Saves master data to storage, stamps one blank book, plays press effects.
# ============================================================

# Save the master book's full item data to temporary storage
data modify storage betterbooks:press master set from entity @s Item

# Stamp the nearest blank book (limit 1 = one copy stamped per tick)
execute as @e[type=item, nbt={Item:{id:"minecraft:book"}}, distance=..1, limit=1] at @s run function betterbooks:stamp_book

# Heavy press sound and smoke — sell the illusion of an industrial machine
playsound minecraft:block.anvil.land master @a[distance=..5] ~ ~ ~ 0.5 1.5
particle minecraft:campfire_cosy_smoke ~ ~ ~ 0.2 0.2 0.2 0.05 10
