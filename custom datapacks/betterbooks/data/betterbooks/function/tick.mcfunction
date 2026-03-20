# ============================================================
# Better Books | tick.mcfunction
# Runs every game tick.
# ============================================================

# --- PRINTING PRESS ---
# Detects a *master copy* written_book dropped on a smithing_table alongside a
# blank book, then stamps one copy.  Only books marked with betterbooks:mark_master
# can act as a master (prevents stamped copies from self-replicating).
execute as @e[type=item, nbt={Item:{id:"minecraft:written_book", components:{"minecraft:custom_data":{betterbooks_master:1b}}}}] at @s if block ~ ~-1 ~ minecraft:smithing_table if entity @e[type=item, nbt={Item:{id:"minecraft:book"}}, distance=..1, limit=1] run function betterbooks:run_press
