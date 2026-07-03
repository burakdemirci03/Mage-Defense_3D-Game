class FireballSpell extends Spell{
  static final int cooldown = 2, burnDuration = 5;
  static final float burnDamage = 10;
  // 10hp(max) burn damage each second
  // 5s burn duration
  int hitTime = 0;
  
  FireballSpell(float startX, float startY, float startZ,
                float targetX, float targetY, float targetZ) {
    super(20, 300, cooldown, 100,
          startX, startY, startZ,
          targetX, targetY, targetZ);
    // 20 damage, 300px area, 2s cooldown, 100px/s speed
  }
  
  // update spell
  void updateSpell(){
    if (!hasHit) { // update spell if not hit
        super.updateSpell();
        
    if (y >= height/2 + heightFromGround){ // hit to the ground and apply sound effects
        hasHit = true;
        y = height/2 + heightFromGround - 2;
        hitTime = millis();
        
        fireballEffect.stop();
        fireballEffect.amp(0.25);
        fireballEffect.play();
        fireballEffect.amp(0.25);
      }
    }
    else { // update the spell while on ground
      if (millis() - hitTime > burnDuration * 1000) { // deactivate the spell after burn duration finished
        isActive = false;
      }
    }
  }
 
 // draw spell
  void drawSpell() {
    pushMatrix();
    translate(x, y, z);
    if (!hasHit) { // draw fireball if not hit
      fill(#ff6400);
      noStroke();
      sphere(64);
    }
    else { // draw burned area after hit
      rotateX(PI/2);
      float passedTime = millis() - hitTime;
      float alpha = map(passedTime, 0, burnDuration * 1000, 180, 0);
      fill(200, 30, 0, alpha);
      noStroke();
      circle(0, 0, area);
    }
    popMatrix();
  }
  
  // give damage to the enemy 
  void hitEnemy(Enemy e){
    super.hitEnemy(e);
    this.hasHit = true;
    e.burnTimer = (int) (frameRate * burnDuration); // start the burn timer
    
    this.y = height/2 + heightFromGround - 0.5;
    if (this.hitTime == 0){
      this.hitTime = millis();
    }
  }
}
