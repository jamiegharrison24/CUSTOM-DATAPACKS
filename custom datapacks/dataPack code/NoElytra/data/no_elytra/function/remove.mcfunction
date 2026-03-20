# Reschedule this function to run every tick
schedule function no_elytra:remove 1t

# Wipe from all player inventories instantly
clear @a minecraft:elytra

# Destroy any Elytra dropped on the ground
execute as @e[type=item] if items entity @s contents minecraft:elytra run kill @s

# Destroy the Item Frame holding the Elytra in the End Ship
execute as @e[type=item_frame,nbt={Item:{id:"minecraft:elytra"}}] run kill @s