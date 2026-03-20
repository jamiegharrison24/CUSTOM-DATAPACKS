# ============================================================
# Better Books | stamp_book.mcfunction
# Executes AS a blank book item entity, AT its position.
# Converts it into a written_book copy of the master.
# ============================================================

# Promote the blank book to a written_book
data modify entity @s Item.id set value "minecraft:written_book"

# Copy the written content (pages, title, author) from the master
data modify entity @s Item.components."minecraft:written_book_content" set from storage betterbooks:press master.components."minecraft:written_book_content"

# Mark as generation 1 (Copy of Original) — shows "Copy of Original" tooltip in-game
data modify entity @s Item.components."minecraft:written_book_content".generation set value 1

# Copy the custom display name if the master has one
data modify entity @s Item.components."minecraft:custom_name" set from storage betterbooks:press master.components."minecraft:custom_name"

# Tag as a copy so it can never be mistaken for a master on the press
data modify entity @s Item.components."minecraft:custom_data" set value {betterbooks_copy:1b}
