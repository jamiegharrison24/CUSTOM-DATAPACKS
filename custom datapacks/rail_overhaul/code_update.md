We are working on our Minecraft 1.21.11 Minecart Overhaul datapack. Since the server will have its global minecart speed limit uncapped via a mod/plugin, we need to enforce vanilla speeds natively via the datapack for standard rails, and make powered rails cheaper to craft.

Please do the following two tasks:

Task 1: Update tick_main.mcfunction with the "Speed Cop"
Add logic just before the final tag cleanup section to clamp the speed of minecarts that are on powered rails but do NOT have a tier block underneath them.

Tag carts with ro_vanilla if they have the ro_process tag but lack ro_t4, ro_t3, and ro_t2.

Read their Motion[0] and Motion[2] into ro_mx and ro_mz (scaled by 1000).

Clamp the ro_mx and ro_mz scores between -400 and 400 (which represents the vanilla max speed of 0.4 blocks/tick).

Write the clamped scores back to Motion[0] and Motion[2].

Add tag @e[tag=ro_vanilla] remove ro_vanilla to the cleanup section at the very bottom.
CRITICAL CONSTRAINT: You must use strict, standard spaces (ASCII 32). Do NOT output any invisible characters, non-breaking spaces, or em-dashes in the comments, as these will crash the Minecraft 1.21 parser.

Task 2: Create a Custom Recipe for Powered Rails
Create a new JSON file to override the vanilla powered rail recipe so it uses Copper instead of Gold.

File path: data/minecraft/recipe/powered_rail.json (Ensure the directory structure matches 1.21+ standards).

Pattern: Standard powered rail shape (sticks and redstone in the middle), but replace minecraft:gold_ingot with minecraft:copper_ingot.

Output: 6 minecraft:powered_rail
