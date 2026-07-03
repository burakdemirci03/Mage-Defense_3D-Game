# Mage Defense

> Developed as a course project for **SEN3301 — Computer Graphics and Animation** lesson.

Mage Defense is a 3D tower defense game built with Processing. The player controls a mage defending a fixed position against waves of enemies using spells. Survive as long as possible and achieve the highest score — if your health drops to zero, the game is over.

## Game Mechanics

- Enemies spawn continuously with a cooldown that decreases over time (starts at 5s, minimum 3s).
- A maximum of **10 enemies** can be active at once.
- Enemies walk toward the castle. Upon reaching it, they attack periodically based on their cooldown.
- **Fireball**: 20 damage on hit, 300px area, leaves a burning ground for 5 seconds dealing up to 10 random damage per second.
- **Lightning**: 25 damage on hit, 250px area, 80% chance to stun the enemy for 3 seconds (stops movement and delays attacks).
- **Magic Missile**: 60 damage, 450px area, 8s cooldown. After 0.75 seconds of flight, it locks onto the nearest alive enemy and homes in at high speed, dealing area damage upon impact.
- The game ends when the castle health (1000 HP) drops to zero.
- **Game Modes**: Features an Endless mode (survive as long as possible) and a Survival mode (survive for a set duration, default 5 minutes). This is configured via the `isEndless` and `timer` variable.

## Controls

| Input              | Action                                                                  |
| ------------------ | ----------------------------------------------------------------------- |
| Mouse movement     | Rotates the camera left-right and up-down                               |
| Mouse scroll wheel | Zooms the camera in or out                                              |
| A key              | Casts a Fireball spell at the ground point the camera is aiming at      |
| S key              | Casts a Lightning spell at the ground point the camera is aiming at     |
| D key              | Casts a Magic Missile spell at the ground point the camera is aiming at |
| ESC key            | Exits the game                                                          |

## Project Structure

```
Main/
├── Main.pde                 # Main game loop, setup/draw and scene management
├── Camera.pde               # 3D camera controls (mouse-based aiming, zoom)
├── Mage.pde                 # Player mage class (health, drawing, HUD)
├── Wand.pde                 # Wand class (spell selection, cooldown, sound effects)
├── Spell.pde                # Base spell class (movement, explosion, collision)
├─── FireballSpell.pde        # Fireball spell (burn effect, damage over time)
├─── LightningSpell.pde       # Lightning spell (stun chance, strikes from above)
├─── MagicMissileSpell.pde    # Magic Missile spell (homing, high damage)
├── Enemy.pde                # Base enemy class (movement, damage, death effect)
├─── GolemEnemy.pde           # Golem enemy type (slow, high HP)
├─── GoblinGroupEnemy.pde     # Goblin group enemy type (1–7 goblins as one unit)
├─── MageEnemy.pde            # Mage enemy type (ranged attack)
├─── SlimeEnemy.pde           # Slime enemy type (random lateral movement, bouncing)
├── textures/                 # Texture images (ground, wand, castle) folder
├── sounds/                   # Sound effects (fireball, lightning, missile) folder
└── fonts/                    # UI font (24p, 48pt) folder
```

---

## Assets (Not Included)

Asset files are not included in this repository due to potential licensing issues. To run the game, manually add the required files.

### `Main/fonts/`

| File             | Description                                             |
| ---------------- | ------------------------------------------------------- |
| `48pt-Black.ttf` | Bold font for large screen text (game over, win screen) |
| `24pt-Black.ttf` | Smaller font for UI text (spell labels, score, timer)   |

### `Main/sounds/`

| File                   | Description                                                    |
| ---------------------- | -------------------------------------------------------------- |
| `explosion-effect.mp3` | Explosion sound effect for when the fireball hits the ground   |
| `lightning-strike.mp3` | Lightning strike sound effect for when the bolt lands          |
| `spell-impact.mp3`     | Magic impact sound effect for when the missile hits its target |

### `Main/textures/`

| File                  | Description                                         |
| --------------------- | --------------------------------------------------- |
| `grass-texture.jpg`   | A plain grass/greenery texture image for the ground |
| `walkway-texture.jpg` | A stone/pavement texture image for the castle floor |
| `wood-texture.jpg`    | A wood texture image for the wand handle            |

---

## Code Reference

For detailed class-level documentation (variables, functions, and descriptions for each `.pde` file), see [CODE_REFERENCE.md](CODE_REFERENCE.md).
