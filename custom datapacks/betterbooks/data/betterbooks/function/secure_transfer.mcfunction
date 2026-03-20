# ============================================================
# Better Books | secure_transfer.mcfunction
# Executes AS the dropped written_book item entity.
# Copies it into the vault chest, plays a confirmation sound, then kills it.
#
# !!! CHANGE THE VAULT COORDINATES BELOW TO MATCH YOUR SERVER !!!
# ============================================================

# Append the book into the vault chest inventory
data modify block 0 -60 0 Items append from entity @s Item

# Subtle chime confirms receipt (audible only within 5 blocks of the dropbox)
playsound minecraft:block.note_block.chime master @a[distance=..5] ~ ~ ~ 1 1

# Destroy the evidence
kill @s
