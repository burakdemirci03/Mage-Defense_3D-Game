# Code Reference

Detailed class-level documentation for each `.pde` file in the project.

---

### Main.pde

The main game file. Contains Processing's `setup()` and `draw()` loop, and manages all game objects.

#### Variables

| Variable           | Description                                                               |
| ------------------ | ------------------------------------------------------------------------- |
| `player`           | The player's Mage object.                                                 |
| `activeSpells`     | List of all currently active spells in the scene.                         |
| `activeEnemies`    | List of all currently active enemies in the scene.                        |
| `grassTexture`     | Grass texture image for the ground.                                       |
| `castleTexture`    | Stone pavement texture image for the castle.                              |
| `woodTexture`      | Wood texture image for the wand.                                          |
| `fontMain`         | Font used for the end display texts                                       |
| `fontHP`           | Font used for the HP display.                                             |
| `fontSpell`        | Font used for spell cooldown labels.                                      |
| `fontStats`        | Font used for score and timer text.                                       |
| `fireballEffect`   | Sound file for the fireball spell.                                        |
| `lightningEffect`  | Sound file for the lightning spell.                                       |
| `missileEffect`    | Sound file for the magic missile spell.                                   |
| `heightFromGround` | Vertical offset from the screen center to the ground plane (1000 units).  |
| `lastSpawnTime`    | Timestamp of the last enemy spawn.                                        |
| `spawnCooldown`    | Time interval between enemy spawns in seconds. Decreases over time.       |
| `isEndless`        | Boolean flag to toggle between Endless (true) and Survival (false) modes. |
| `timer`            | Duration in minutes for the Survival mode to count down.                  |

#### Functions

| Function            | Description                                                                                                                                                                                                              |
| ------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `setup()`           | Runs once when Processing starts. Initializes the window in fullscreen P3D mode, creates the player, loads fonts, textures, and sound files.                                                                             |
| `draw()`            | Main game loop that runs every frame. Draws the player, ground, castle, enemies, and spells. Handles spell-enemy collision detection and removes dead entities. Draws the HUD and crosshair with depth testing disabled. |
| `keyPressed()`      | Handles keyboard input. Pressing `ESC` exits the game. Pressing `A` casts a fireball, pressing `S` casts a lightning spell, pressing `D` casts a magic missile at the ground point the camera is looking at. |
| `drawCrosshair()`   | Draws a simple 2D crosshair (horizontal + vertical lines) at the center of the screen.                                                                                                                                   |
| `drawCastle()`      | Draws a gray rectangular platform with the castle texture applied, representing the castle ground near the camera position.                                                                                              |
| `drawGround()`      | Draws a large ground plane with the grass texture applied using texture-mapped vertices.                                                                                                                                 |
| `drawEnemies()`     | Spawns a new random enemy if fewer than 10 are active and the spawn cooldown has elapsed. Gradually decreases the spawn cooldown every 20 seconds (multiplied by 0.95) down to a minimum of 3 seconds.                   |
| `mouseWheel(event)` | Zooms the camera in or out based on the mouse scroll wheel direction.                                                                                                                                                    |

---

### Camera.pde

Mouse-controlled 3D camera system. Provides look-around and zoom from a fixed position.

#### Variables

| Variable              | Description                                                          |
| --------------------- | -------------------------------------------------------------------- |
| `yaw`                 | Horizontal rotation angle in radians (left-right).                   |
| `pitch`               | Vertical rotation angle in radians (up-down).                        |
| `fov`                 | Field of view angle. Smaller values zoom in, larger values zoom out. |
| `yawLeft / yawRight`  | Left and right rotation angle limits (±75°).                         |
| `pitchUp / pitchDown` | Up and down look angle limits (-15° to +75°).                        |
| `fovMin / fovMax`     | Zoom limits (30° to 60°).                                            |
| `zoomSpeed`           | Speed multiplier for mouse wheel zoom.                               |

#### Functions

| Function                       | Description                                                                                                                                                                                     |
| ------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `Camera()`                     | Creates the camera with default values. Starts looking straight ahead with a 30° downward pitch and 60° field of view.                                                                          |
| `getEye()`                     | Returns the camera's fixed position in 3D space as a PVector. Located at screen center with Processing's default Z distance.                                                                    |
| `getLookDir()`                 | Converts the yaw and pitch angles from spherical coordinates to a Cartesian (x, y, z) direction vector. Returns a unit vector indicating where the camera is looking.                           |
| `update()`                     | Runs every frame. Linearly maps the mouse X position to yaw and mouse Y position to pitch.                                                                                                      |
| `applyCamera()`                | Applies the camera position and look direction to Processing's 3D scene using the `camera()` function. Sets the perspective projection using the current FOV.                                   |
| `handleZoom(e)`                | Increases or decreases the FOV based on the mouse wheel value and constrains it within the min/max limits.                                                                                      |
| `getLookTarget(distance)`      | Returns the 3D point at the given distance along the camera's look direction. Calculated as `eye + direction × distance`.                                                                       |
| `screenToWorld(sx, sy, depth)` | Converts a 2D screen pixel (sx, sy) to a 3D world coordinate at the given depth. Uses cross products to compute the camera's right and up vectors, then applies perspective scaling.            |
| `getLookGroundHit(groundY)`    | Finds where the camera's look direction ray intersects the ground plane at y = groundY using ray-plane intersection. Returns a fallback point 2000 units ahead if the camera is looking upward. |

---

### Mage.pde

The player character class. Manages health, the HUD, and holds a reference to the camera and wand.

#### Variables

| Variable               | Description                                         |
| ---------------------- | --------------------------------------------------- |
| `playerHealth / hpMax` | Current and maximum health points (starts at 1000). |
| `hpBar`                | Mapped pixel position for the health bar fill.      |
| `score`                | Total score accumulated from killing enemies.       |
| `mageWand`             | The wand object used to cast spells.                |
| `cam`                  | The camera object used for 3D view control.         |

#### Functions

| Function                 | Description                                                                                                                                                        |
| ------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `Mage()`                 | Creates the mage, initializes the wand and camera.                                                                                                                 |
| `drawMage()`             | Updates the camera angles and applies the camera to the scene each frame.                                                                                          |
| `castSpell()`            | Empty method placeholder (spell casting is handled through the Wand class).                                                                                        |
| `drawHUD()`              | Draws all 2D UI elements: wand, health bar, spell cooldown bars, score, and timer.                                                                                 |
| `drawHealthBar()`        | Draws a green health bar at the top center of the screen with a black border and numeric HP text below it.                                                         |
| `drawSpellCooldownBar()` | Draws two vertical cooldown bars (orange for Fireball, cyan for Lightning) at the bottom left of the screen. Bars fill up from bottom to top as cooldowns recover. |
| `writeScoreAndTimer()`   | Displays the elapsed time in MM:SS format and the player's score at the top left of the screen.                                                                    |

---

### Wand.pde

The mage's wand. Handles spell casting pipeline, cooldown tracking, and draws the 3D wand model on the HUD.

#### Variables

| Variable        | Description                                                              |
| --------------- | ------------------------------------------------------------------------ |
| `wandX, wandY`  | Wand position values (set internally during drawing).                    |
| `cooldowns`     | HashMap mapping spell names to their cooldown durations in milliseconds. |
| `lastShotTimes` | HashMap mapping spell names to the timestamp of their last cast.         |

#### Functions

| Function                                              | Description                                                                                                                                                                   |
| ----------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `Wand()`                                              | Creates the wand and initializes cooldown maps for both Fireball and Lightning spells. Initial last shot times are set to negative values so spells are immediately castable. |
| `spellPipeline(spellType, targetX, targetY, targetZ)` | Main entry point for casting a spell. Checks if the spell is off cooldown, then casts it if available.                                                                        |
| `castSpell(spellType, targetX, targetY, targetZ)`     | Creates a new spell object and adds it to the active spells list.                                                                                                             |
| `checkSpell(spellType)`                               | Checks whether the given spell is off cooldown. If ready, updates the last shot timestamp and returns true.                                                                   |
| `drawWand()`                                          | Draws the complete wand by calling `drawHandheld()` and `drawOrb()`.                                                                                                          |
| `drawHandheld()`                                      | Draws the wand's wooden handle as a textured cylinder, positioned at the bottom right of the screen and slightly rotated.                                                     |
| `drawOrb()`                                           | Draws the wand's glowing orb as a white sphere with red directional lighting, positioned at the top of the handle.                                                            |
| `drawCylinder(side, r, len)`                          | Helper function that draws a 3D cylinder with the given number of sides, radius, and length. Applies the wood texture to the side surface.                                    |

---

### Spell.pde

Abstract base class for all spells. Handles directional movement toward a target, collision detection with enemies, and damage application.

#### Variables

| Variable           | Description                                       |
| ------------------ | ------------------------------------------------- |
| `damage`           | Direct hit damage value.                          |
| `area`             | Area of effect radius in pixels.                  |
| `cooldown`         | Cooldown duration in seconds.                     |
| `speed`            | Movement speed in pixels per frame.               |
| `x, y, z`          | Current 3D position of the spell projectile.      |
| `dirX, dirY, dirZ` | Normalized direction vector toward the target.    |
| `isActive`         | Whether the spell still exists in the scene.      |
| `hasHit`           | Whether the spell has hit the ground or an enemy. |

#### Functions

| Function            | Description                                                                                                                                         |
| ------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- |
| `Spell(...)`        | Creates a spell with the given stats and computes the normalized direction vector from start to target.                                             |
| `updateSpell()`     | Moves the spell along its direction vector by its speed each frame.                                                                                 |
| `drawSpell()`       | Abstract method — each spell subclass implements its own visual.                                                                                    |
| `checkCollision(e)` | Checks if the spell hits an enemy. Uses a 50px trigger hitbox for air-hits and the spell's area for ground-hits. Returns a list of all hit enemies. |
| `hitEnemy(e)`       | Applies the spell's damage to the given enemy. Subclasses override this to add extra effects (burn, stun).                                          |

---

### FireballSpell.pde

Extends Spell. A fireball projectile that leaves a burning area on the ground after impact.

**Stats:** 20 damage, 300px area, 2s cooldown, 100px/s speed.
**Effect (Burn):** Leaves a burning area for 5 seconds, dealing 0-10 random damage per second to enemies.

#### Variables

| Variable       | Description                                                                                             |
| -------------- | ------------------------------------------------------------------------------------------------------- |
| `cooldown`     | Static cooldown of 2 seconds.                                                                           |
| `burnDuration` | Static burn duration of 5 seconds.                                                                      |
| `burnDamage`   | Static max burn damage per tick (10). Actual damage is randomized between 0 and this value each second. |
| `hitTime`      | Timestamp of when the fireball hit the ground.                                                          |

#### Functions

| Function                  | Description                                                                                                                                                                    |
| ------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `FireballSpell(from, to)` | Creates a fireball with 20 damage, 300px area, 2s cooldown, and 100px/s speed. Spawns inside the orb and moves toward the direction.                                           |
| `updateSpell()`           | Moves the fireball toward the target. On ground impact, sets `hasHit` to true and plays the explosion sound effect. After the burn duration expires, the spell is deactivated. |
| `drawSpell()`             | While flying, draws an orange sphere. After impact, draws a fading red circle on the ground representing the burn area.                                                        |
| `hitEnemy(e)`             | Applies direct damage and starts the burn timer on the enemy. The burn effect deals random damage each second for the burn duration.                                           |

---

### LightningSpell.pde

Extends Spell. A lightning bolt that strikes from above and can stun enemies.

**Stats:** 25 damage, 250px area, 5s cooldown, 120px/s speed.
**Effect (Stun):** 80% chance to stun the enemy on hit for 3 seconds (stops movement and resets their attack timer).

#### Variables

| Variable          | Description                                     |
| ----------------- | ----------------------------------------------- |
| `cooldown`        | Static cooldown of 5 seconds.                   |
| `stunDuration`    | Static stun duration of 3 seconds.              |
| `stunPossibility` | 80% chance to apply stun on hit.                |
| `hitTime`         | Timestamp of when the lightning hit the ground. |

#### Functions

| Function                                    | Description                                                                                                                                                          |
| ------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `LightningSpell(targetX, targetY, targetZ)` | Creates a lightning bolt with 25 damage, 250px area, 5s cooldown, and 120px/s speed. Spawns above the target and strikes downward.                                   |
| `updateSpell()`                             | Moves the bolt downward. On ground impact, sets `hasHit` to true and plays the lightning sound effect. The charred ground effect persists for the cooldown duration. |
| `drawSpell()`                               | While flying, draws a cyan vertical line. After impact, draws a fading gray circle on the ground representing the charred area.                                      |
| `hitEnemy(e)`                               | Applies direct damage. Has an 80% chance to stun the enemy for 3 seconds, which stops their movement and resets their attack timer.                                  |

---

### MagicMissileSpell.pde

Extends Spell. A homing projectile that locks onto the nearest enemy after a brief delay and strikes with high damage and speed.

**Stats:** 60 damage, 450px area, 8s cooldown, 10px/s initial speed, 150 px/s targeted speed.
**Effect (Homing):** After 0.75 seconds of flight, locks onto the nearest alive enemy and continuously adjusts its trajectory.

#### Variables

| Variable        | Description                                                              |
| --------------- | ------------------------------------------------------------------------ |
| `cooldown`      | Static cooldown of 8 seconds.                                            |
| `targetedSpeed` | Speed of the missile after it locks onto a target (150 px/frame).        |
| `spawnTime`     | Timestamp of when the missile was cast.                                  |
| `isTargeted`    | Whether the missile has finished its initial 0.75s flight and locked on. |
| `lockedTarget`  | Reference to the currently locked Enemy object.                          |
| `hitTime`       | Timestamp of when the missile hit the ground or target.                  |

#### Functions

| Function                      | Description                                                                                                                                                                           |
| ----------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `MagicMissileSpell(from, to)` | Creates a magic missile with 60 damage, 450px area, 8s cooldown, and 10px/s initial speed.                                                                                            |
| `updateSpell()`               | Moves the missile. After 0.75s, it calls `findNearestEnemy()` and increases its speed to `targetedSpeed`. Continuously adjusts its trajectory toward the locked target until it hits. |
| `drawSpell()`                 | Draws a glowing magenta sphere with an inner pink core and a fading trail behind it. After impact, draws a fading purple magical circle on the ground.                                |
| `hitEnemy(e)`                 | Applies direct damage. Plays the missile impact sound effect if it hasn't already played.                                                                                             |
| `findNearestEnemy()`          | Scans all active enemies and assigns the closest alive enemy to `lockedTarget`. Called when the missile first targets, or if its current target dies before impact.                   |

---

### Enemy.pde

Abstract base class for all enemy types. Handles movement toward the castle, attack behavior, damage intake, and status effects (burn, stun).

#### Variables

| Variable         | Description                                                                               |
| ---------------- | ----------------------------------------------------------------------------------------- |
| `health`         | Current health points.                                                                    |
| `damage`         | Damage dealt to the castle per attack.                                                    |
| `speed`          | Movement speed in pixels per frame.                                                       |
| `cooldown`       | Time between attacks in seconds.                                                          |
| `point`          | Score value awarded to the player when killed.                                            |
| `x, y, z`        | Current 3D position.                                                                      |
| `maxSpeed`       | Original speed value, stored so speed can be restored after stun passes.                  |
| `isAttacking`    | Whether the enemy has reached the castle and is currently attacking.                      |
| `lastAttackTime` | Timestamp of the last attack. Used for cooldown calculation.                              |
| `isAlive`        | Whether the enemy is alive.                                                               |
| `burnTimer`      | Remaining burn effect duration in frames. Deals damage each second while active.          |
| `stunTimer`      | Remaining stun effect duration in frames. Stops movement and delays attacks while active. |

#### Functions

| Function                                                 | Description                                                                                                                                                    |
| -------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `Enemy(health, damage, speed, cooldown, point, x, y, z)` | Creates an enemy with the given stats at the given position.                                                                                                   |
| `takeDamage(amount)`                                     | Reduces health by the given amount. If health drops to zero, awards point to the player and marks the enemy as dead.                                           |
| `giveDamage()`                                           | Deals this enemy's damage to the player's castle. Stops the game loop if castle health reaches zero.                                                           |
| `checkAttack()`                                          | Manages the attack cycle. On first contact, starts a half-cooldown delay. After each cooldown period, calls `giveDamage()`.                                    |
| `checkCollision()`                                       | Checks if the enemy has reached the castle wall. If so, stops movement and enables attacking mode.                                                             |
| `updateEnemy()`                                          | Main update method called each frame. Processes status effects, moves the enemy forward, checks for castle collision, and handles attacks.                     |
| `drawEnemy()`                                            | Draws the enemy if alive. Applies a shiver (random offset) visual effect while stunned. Delegates to the abstract `drawShape()` method.                        |
| `drawShape()`                                            | Abstract method — each enemy subclass implements its own 3D model.                                                                                             |
| `checkEffects()`                                         | Processes active status effects. Burn deals random damage each second. Stun sets speed to zero and resets the attack timer. Both effects decrement each frame. |
| `spawnRandomEnemy(startX, startZ)`                       | Global function (not a method). Randomly selects and spawns one of the four enemy types (Golem, GoblinGroup, Mage, or Slime) at the given position.            |

---

### GolemEnemy.pde

Extends Enemy. A slow but heavily armored enemy.

**Stats:** 100 HP, 50 damage, 2.5 px/s speed, 10s attack cooldown, 25 points.

#### Functions

| Function                     | Description                                                                                                |
| ---------------------------- | ---------------------------------------------------------------------------------------------------------- |
| `GolemEnemy(startX, startZ)` | Creates a Golem at the given position with high health, high damage, slow speed, and long attack cooldown. |
| `updateEnemy()`              | Calls the parent's update method. No additional behavior.                                                  |
| `drawShape()`                | Draws the Golem as a large dark gray box with dark stroke outlines.                                        |

---

### GoblinGroupEnemy.pde

Extends Enemy. A group of 1–7 goblins that move and are managed as a single enemy unit.

Stats: 20 HP, 10 damage, 15 px/s speed, 5s attack cooldown, 5 points for each Goblin.

#### Variables

| Variable            | Description                                                                     |
| ------------------- | ------------------------------------------------------------------------------- |
| `maxGroupSize`      | Maximum number of goblins in a group (7).                                       |
| `groupSize`         | Actual number of goblins in this group (randomly determined).                   |
| `randomX / randomZ` | Maximum random offset from group center for individual goblin positions (±150). |
| `goblins`           | ArrayList of individual GoblinEnemy objects in this group.                      |

#### Functions

| Function                           | Description                                                                                                      |
| ---------------------------------- | ---------------------------------------------------------------------------------------------------------------- |
| `GoblinGroupEnemy(startX, startZ)` | Creates a group with a random number of goblins (up to 7), each placed at a random offset from the group center. |
| `updateEnemy()`                    | Updates the group and each individual alive goblin. If all goblins are dead, marks the group as dead.            |
| `drawShape()`                      | Draws each alive goblin by delegating to their individual `drawEnemy()` method.                                  |
| `takeDamage(amount)`               | Applies damage to every alive goblin in the group simultaneously.                                                |

#### GoblinEnemy (Inner Class)

| Function                      | Description                                                                       |
| ----------------------------- | --------------------------------------------------------------------------------- |
| `GoblinEnemy(startX, startZ)` | Creates a single goblin with low health and low attack capability and high speed. |
| `updateEnemy()`               | Calls the parent's update method. No additional behavior.                         |
| `drawShape()`                 | Draws the goblin as a green box with dark green stroke outlines.                  |

---

### MageEnemy.pde

Extends Enemy. A ranged enemy that stops at a distance and casts fireballs at the castle.

**Stats:** 50 HP, 25 damage, 7.5 px/s speed, 5s attack cooldown, 15 points.

#### Variables

| Variable                 | Description                                                                                  |
| ------------------------ | -------------------------------------------------------------------------------------------- |
| `isSpellActive`          | Whether the mage's spell projectile is currently in flight.                                  |
| `spellX, spellY, spellZ` | Current 3D position of the mage's spell projectile.                                          |
| `spellSpeed`             | Movement speed of the spell projectile (80 px/frame).                                        |
| `attackDistanceZ`        | Z coordinate at which the mage stops and begins attacking (calculated from camera distance). |

#### Functions

| Function                         | Description                                                                                                                                                   |
| -------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `MageEnemy(startX, startZ)`      | Creates a mage enemy at the given position with moderate health and ranged attack capability.                                                                 |
| `updateEnemy()`                  | Calls the parent's update method. If a spell is active, moves it toward the castle. On impact, deals damage and stops the game if castle health reaches zero. |
| `checkCollision()`               | Overrides the parent method. The mage stops at a farther distance from the castle (attack range) instead of at the castle wall.                               |
| `giveDamage()`                   | Overrides the parent method. Instead of directly damaging the castle, initiates a spell projectile from the mage's position.                                  |
| `drawShape()`                    | Draws the mage as a purple box body with a yellow cone hat. If a spell is active, draws a red sphere projectile.                                              |
| `drawBottomlessCone(r, h, side)` | Helper function that draws a cone with the given radius, height, and number of sides using a triangle fan. Does not draw a bottom.                            |

---

### SlimeEnemy.pde

Extends Enemy. A medium-sized enemy that moves with a bouncing animation and randomly shifts left and right in 2 seconds while advancing toward the castle.

**Stats:** 60 HP, 40 damage, 5 px/s speed, 5s attack cooldown, 20 points.

#### Variables

| Variable         | Description                                                                                      |
| ---------------- | ------------------------------------------------------------------------------------------------ |
| `movementDirX`   | Random horizontal drift speed, re-randomized every 120 frames. Reverses at the ±1000 X boundary. |
| `movementY`      | Current vertical offset used for the bouncing animation.                                         |
| `movementDirY`   | Vertical bounce speed (0.5 units per frame). Reverses direction at the movement limit.           |
| `movementLimitY` | Maximum vertical bounce distance (10 units up and down).                                         |

#### Functions

| Function                     | Description                                                                                                                                                                             |
| ---------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `SlimeEnemy(startX, startZ)` | Creates a Slime at the given position with moderate health and damage, medium speed, and a random initial lateral drift direction.                                                      |
| `updateEnemy()`              | Calls the parent's update method, then applies random horizontal drift. Every 120 frames, a new random lateral direction is chosen. Reverses direction if the slime reaches ±1000 on X. |
| `drawShape()`                | Draws the Slime as a wide, flat cyan box with a teal stroke outline. Applies a vertical bouncing animation when the slime is not stunned.                                               |
