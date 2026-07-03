abstract class Enemy {
  float health, damage, speed, cooldown, point;
  float x, y, z;
  float maxSpeed;
  boolean isAttacking= false; 
  float lastAttackTime = -1;
  boolean isAlive;
  int burnTimer = 0, stunTimer = 0;
  
  Enemy(float health, float damage, float speed, float cooldown, float point,
        float startX, float startY, float startZ) {
          this.health = health;
          this.damage = damage;
          this.speed = speed;
          this.cooldown = cooldown;
          this.point = point;
          this.x = startX;
          this.y = startY;
          this.z = startZ;
          this.isAlive = true;
          this.maxSpeed = speed;
  }
  
  // gives amount of damage to enemy and gives score to the player when enemy is killed
  void takeDamage(float amount) {
    health -= amount;
    if (health <= 0 && isAlive) {
      player.score += point;
      isAlive = false;
    }
  }
  
  // gives damage to the castle and stops the loops when health is dropped to 0
  void giveDamage(){
    player.playerHealth -= this.damage;
  
    if (player.playerHealth <= 0) {
      noLoop();
    }
  }
  
  // check attack condition for enemy
  void checkAttack(){
    if (isAlive && isAttacking) { // check alive & attacking condition
      if (lastAttackTime == -1) { // cooldown to attack when reached first
        lastAttackTime = millis() - (cooldown * 1000 / 2.0);
      }
      if (millis() - lastAttackTime >= cooldown * 1000) { // give damage to the castle after cooldown finishes
        giveDamage();
        lastAttackTime = millis();
      }
    }
  }
  
  // check castle wall collision for enemy
  void checkCollision() {
    float castleFrontZ = ((height / 2.0) / tan(PI / 6)) - 500;
    
    if (this.z >= castleFrontZ) { // stop move when reached to the castle
      this.isAttacking = true;
      this.speed = 0;
      this.maxSpeed = 0;
    }
  }
    
  // move enemy
  void updateEnemy(){
    if (isAlive) { // move enemy if alive
      checkEffects();
      z += speed;
      checkCollision();
      checkAttack();
    }
  }
  
  // draw enemy
  void drawEnemy(){
  if (!isAlive) return;
  
  pushMatrix();
  if (stunTimer > 0) { // apply shiver effect if stunned
    translate(random(-3, 3), 0, random(-3, 3)); 
  }
  drawShape();
  popMatrix();
  }
  
  // draw shapes for enemies
  abstract void drawShape();
  
  // check spell effects
  void checkEffects() {
    if (burnTimer > 0) { // check burn effect and give random damage
      if (burnTimer % frameRate == 0){ // give damage in 1 sec intervals for burn timer
       float currDamage = random(FireballSpell.burnDamage);
       takeDamage(currDamage);
      }
      burnTimer--;
    }
    
    if (stunTimer > 0) { // check stun effect and reset the attack timer
      speed = 0;
      stunTimer--;
      lastAttackTime = millis();
    } else {
      speed = maxSpeed;
    }
  }
}

// spawn random enemy
void spawnRandomEnemy(float startX, float startZ) {
  int enemyDecider = (int) random(4);
  
  switch(enemyDecider){
    case 0:
      activeEnemies.add(new GolemEnemy(startX, startZ));
      break;
    case 1:
      activeEnemies.add(new GoblinGroupEnemy(startX, startZ));
      break;
    case 2:
      activeEnemies.add(new MageEnemy(startX, startZ));
      break;
    case 3:
      activeEnemies.add(new SlimeEnemy(startX, startZ));
      break;
  }
}
