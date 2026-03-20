# Minecart Overhaul - User Guide

## Overview

This datapack transforms minecart travel into a progression system. By placing
specific blocks underneath your rails, you unlock faster speed tiers. The better
the material, the faster your carts can go.

Normal rails are intentionally slow - you are expected to invest in powered rails
and upgraded track materials to get the most out of your rail network.

---

## How It Works

Speed is determined by two things:

1. The **block directly underneath the rail** sets the speed tier
2. A **powered rail** on top of that block applies the boost

On normal rails with no tier block, carts are capped at a slow vanilla speed.
On tier track, powered rails accelerate the cart up to the tier cap. The cart
holds its speed while coasting on normal rail between powered rails.

### Track Layout

```
[ tier block ]   <- one block below the rail
[ rail       ]   <- the cart rides here
```

---

## Speed Tiers


| Tier |     | Blocks                                            | Top Speed |
| ---- | --- | ------------------------------------------------- | --------- |
| -    |     | no tier block                                     | Very slow |
| 1    |     | Dirt, Cobblestone, Planks, Netherrack             | Very slow |
| 2    |     | Smooth Stone, Polished Andesite, Deepslate Bricks | Medium    |
| 3    |     | Copper Block, Iron Block                          | Fast      |
| 4    |     | Gold Block, Netherite Block                       | Maximum   |


Tier 1 and plain rail behave the same - no boost is applied.

---

## Building Your Track

- Place your **tier block** first, then lay **rail on top of it**
- Mix in **powered rails** along the track to accelerate carts
- The cart will speed up each time it passes over a powered rail on a tier block
- Between powered rails, the cart coasts and holds its speed
- Powered rails need to be **activated** (redstone signal) to work

## Recipe Changes

### Powered Rail (cheaper)

Powered rails can now use **Copper Ingots** instead of Gold Ingots, making them
much more accessible early on.

```
C   C
C S C
C R C

C = Copper Ingot
S = Stick
R = Redstone Dust

Yields: 6 Powered Rails
```

---



