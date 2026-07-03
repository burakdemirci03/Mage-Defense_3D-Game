class MagicMissileSpell extends Spell{
  static final int cooldown = 8;
  float targetedSpeed = 150;
  float spawnTime;
  boolean isTargeted = false;
  Enemy lockedTarget = null;
  int hitTime = 0;
  
  MagicMissileSpell(float startX, float startY, float startZ,
                    float targetX, float targetY, float targetZ) {
    super(60, 450, cooldown, 10,
          startX, startY, startZ,
          targetX, targetY, targetZ);
    // 60 damage, 450px area, 8s cooldown, 10px/s speed
    
    spawnTime = millis();
  }
  
  // update spell
  void updateSpell(){
    if (!hasHit) { // update spell if not hit
      if (!isTargeted && millis() - spawnTime > 750) { // find the closest enemy after 0.75 second and update the speed
        isTargeted = true;
        findNearestEnemy();
        this.speed = this.targetedSpeed;
      }
      
      if (isTargeted && lockedTarget != null && lockedTarget.isAlive) {
        float distance = dist(this.x, this.y, this.z, lockedTarget.x, lockedTarget.y, lockedTarget.z);
        
        if (distance > 0) {
          this.dirX = (lockedTarget.x - this.x) / distance;
          this.dirY = (lockedTarget.y - this.y) / distance;
          this.dirZ = (lockedTarget.z - this.z) / distance;
        }
      }
      
      else if (isTargeted && (lockedTarget == null || !lockedTarget.isAlive)) {
        findNearestEnemy();
      }
      
      super.updateSpell();
        
    if (y >= height/2 + heightFromGround){ // hit to the ground and apply sound effects
        hasHit = true;
        y = height/2 + heightFromGround - 2;
        hitTime = millis();
        
        missileEffect.stop();
        missileEffect.amp(0.4);
        missileEffect.play();
        missileEffect.amp(0.4);
      }
    }
    else { // update the spell while on ground
      if (millis() - hitTime > cooldown * 1000) { // deactivate the spell after cooldown finished
        isActive = false;
      }
    }
  }
 
 // draw spell
  void drawSpell() {
    pushMatrix();
    translate(x, y, z);
    if (!hasHit) { // draw magic missile if not hit
      fill(#ff00ff); 
      noStroke();
      sphere(15);
      fill(#c864ff, 100);
      sphere(25);
      for(int i = 1; i <= 50; i++) { // draw trail of missile
        pushMatrix();
        translate(-dirX * 25 * i, -dirY * 25 * i, -dirZ * 25 * i);
        fill(200, 100, 255, 150 - (i * 25)); 
        sphere(15 - (i * 0.5)); 
        popMatrix();
      }
    }
    else { // draw magical area after hit
      rotateX(PI/2);
      float passedTime = millis() - hitTime;
      float alpha = map(passedTime, 0, cooldown/2 * 1000, 180, 0);
      fill(#5a1981, alpha);
      noStroke();
      circle(0, 0, area);
    }
    popMatrix();
  }
  
  // give damage to the enemy 
  void hitEnemy(Enemy e){
    super.hitEnemy(e);
    
    if (!this.hasHit) {
      missileEffect.stop();
      missileEffect.play();
      missileEffect.amp(0.4);
    }
    
    this.hasHit = true;
  }
  
  // find the closest enemy to lock on
  void findNearestEnemy() {
    float minDistance = 999999;
    lockedTarget = null;
    
    for (Enemy e : activeEnemies) {
      if (e.isAlive) {
        float d = dist(this.x, this.y, this.z, e.x, e.y, e.z);
        if (d < minDistance) { // find the enemy with the closest distance
          minDistance = d;
          lockedTarget = e;
        }
      }
    }
  }
}
