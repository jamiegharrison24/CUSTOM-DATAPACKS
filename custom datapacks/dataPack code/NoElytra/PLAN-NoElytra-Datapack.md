# Plan: NoElytra Minecraft 1.21.11 Datapack

**Purpose:** Build a datapack that completely removes Elytras from the game by running a function every server tick.

**Audience:** An agent (e.g. Claude) should follow this plan to create all files. Paths are relative to the workspace root unless noted.

---

## 1. Create pack metadata

**File:** `NoElytra/pack.mcmeta`

**Contents (exact):**

```json
{
  "pack": {
    "pack_format": 48,
    "description": "Server-side Elytra eradication loop."
  }
}
```

---

## 2. Register the tick function

**File:** `NoElytra/data/minecraft/tags/function/tick.json`

**Contents (exact):**

```json
{
  "values": [
    "no_elytra:remove"
  ]
}
```

---

## 3. Create the remove function (tick loop)

**File:** `NoElytra/data/no_elytra/function/remove.mcfunction`

**Contents (exact):**

```
# Wipe from all player inventories instantly
clear @a minecraft:elytra

# Destroy any Elytra dropped on the ground
execute as @e[type=item] if items entity @s contents minecraft:elytra run kill @s

# Destroy the Item Frame holding the Elytra in the End Ship
execute as @e[type=item_frame,nbt={Item:{id:"minecraft:elytra"}}] run kill @s
```

---

## Summary

| Step | Path | Action |
|------|------|--------|
| 1 | `NoElytra/pack.mcmeta` | Create file with JSON above |
| 2 | `NoElytra/data/minecraft/tags/function/tick.json` | Create file with JSON above |
| 3 | `NoElytra/data/no_elytra/function/remove.mcfunction` | Create file with mcfunction lines above |

After creation, the datapack is ready. Users install it by placing the `NoElytra` folder inside the world’s `datapacks` folder.
