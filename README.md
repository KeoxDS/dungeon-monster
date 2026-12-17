# Dungeon Monster

*Dungeon Monster** is a single-player **first-person 3D tower defense** game built in **Godot 4.6**, set in a dark medieval fantasy dungeon. Play as a goblin defending your hoard from waves of invading adventurers.

---

## Storyline

You are **Marius the Greedy Goblin**, living with your best mate, **Andreas, The Greedier Goblin**, in a dungeon. You are getting attacked.



Buy weapons from Andreas to defend yourself.



---

## Controls

| Input           | Action                    |
|:--------------- |:------------------------- |
| `W` `A` `S` `D` | Move                      |
| `Mouse`         | Look / Aim                |
| `Space`         | Jump                      |
| `Shift`         | Sprint                    |
| `Left Click`    | Attack / Place Sentry     |
| `1`             | Equip Melee (Sword)       |
| `2`             | Equip Ranged (Bow)        |
| `3`             | Equip Sentry Placement    |
| `E`             | Open Shop / Manage Sentry |
| `F4`            | Ready / Start Wave        |
| `F11`           | Toggle Fullscreen         |

---

## Tech Stack

* **Game Engine:** Godot 4.6 (Forward Plus)
* **3D Modeling:** Blender
* **Textures & UI:** Substance 3D Painter, Adobe Photoshop
* **Audio:** Audacity
* **Version Control:** Git / GitHub
* **Target Platform:** PC (Steam)

---

## Project Structure

```text
dungeon-monster/
├── AbstractScripts/   # Base controller and finite state machine scripts
├── Menus/             # Pause, Shop, and Sentry management UI scenes & scripts
├── Objects/
│   ├── Enemy/         # Knight, MiniKnight, GiantKnight, Mage, Rogue + AI FSMs
│   ├── Gold/          # Collectible gold coin drops
│   ├── Player/        # First-person goblin player, viewmodels, movement/attack/item FSMs
│   ├── Projectiles/   # Arrow, Fireball, and Pellet projectiles
│   ├── RespawnPad/    # Player respawn point
│   ├── ShopOwner/     # In-world shop interaction (Andreas)
│   ├── Spawner/       # Wave/enemy spawn system
│   ├── Traps/         # Sentry turret scene & logic
│   └── Treasure/      # Dungeon treasure chests to defend
├── Worlds/            # Main World scene and Dungeon 3D level geometry
├── addons/            # Editor plugins (godot_3d_cursor)
└── project.godot      # Godot 4.6 project configuration & input map
```

---

## Getting Started

1. Install **Godot 4.6** (Standard / GDScript edition).
2. Clone the repository and open `project.godot` in the Godot Project Manager.
3. Press **F5** (or click **Run Project**) to launch the main scene (`Worlds/World.tscn`).
