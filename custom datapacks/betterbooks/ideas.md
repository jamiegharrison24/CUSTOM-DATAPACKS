1. The Whistleblower Dropbox (The Tip Line)
We want a system where a player can drop a written book into a specific "mailbox" and it instantly vanishes, reappearing in a secure vault hidden under your base.

The Setup:

The Vault: Place a chest somewhere totally hidden and unbreakable (like at bedrock level, 0 -60 0).

The Dropbox: Let's use a Hopper sitting on top of a Lodestone. It looks industrial and stands out as a unique structure.

The Logic Flow (tick.mcfunction):
Instead of checking every container on the server, we just check for an item entity resting on that specific block combination.

Detect the Book: Scan for any dropped written_book item.
execute as @e[type=item, nbt={Item:{id:"minecraft:written_book"}}] at @s ...

Check the Block: Verify it is sitting directly on a hopper, which is on top of a lodestone.
... if block ~ ~-1 ~ minecraft:hopper if block ~ ~-2 ~ minecraft:lodestone ...

Execute the Transfer: If true, run a function that securely moves the data.
... run function prp:secure_transfer

The Transfer Function (secure_transfer.mcfunction):
This function copies the item data into your hidden vault's inventory array, plays a sound to confirm receipt, and deletes the evidence.

Copy Data: data modify block <Vault_X> <Vault_Y> <Vault_Z> Items append from entity @s Item

Feedback: playsound minecraft:block.note_block.chime master @a[distance=..5]

Clean Up: kill @s

Now, if Jonno wants to secretly report Yug for hoarding server resources, he just throws the book on the hopper. Ding! It's gone, safely in your hands.

4. The Printing Press (Custom Drop-Crafter)
This replaces the annoying Book and Quill recipe. You toss your Master Copy of Paul's Real Post and a stack of regular minecraft:book items onto a Smithing Table, and it stamps out copies.

The Logic Flow (tick.mcfunction):
We need to detect two specific items sharing the same space on top of our designated "Press" block.

Locate the Master:
execute as @e[type=item, nbt={Item:{id:"minecraft:written_book"}}] at @s if block ~ ~-1 ~ minecraft:smithing_table ...

Locate the Blank Books:
... if entity @e[type=item, nbt={Item:{id:"minecraft:book"}}, distance=..1, limit=1] ...

Trigger the Press:
... run function prp:run_press

The Copying Function (run_press.mcfunction):
This is where you'll use data storage to clone the specific text and title components of the Master Copy onto the blank books.

Store the Master Data: Save the custom name, lore, and minecraft:written_book_content components from the Master Copy into temporary data storage.

Convert the Blank Book: Modify the blank minecraft:book entity. Change its ID to minecraft:written_book and merge the stored components onto it.

The Polish: Add a cool mechanical sound effect and some smoke particles to sell the illusion that the Smithing Table just acted as a heavy industrial press.

playsound minecraft:block.anvil.land master @a[distance=..5] ~ ~ ~ 0.5 1.5

particle minecraft:campire_cosy_smoke ~ ~ ~ 0.2 0.2 0.2 0.05 10