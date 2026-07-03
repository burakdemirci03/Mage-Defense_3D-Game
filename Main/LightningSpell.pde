class LightningSpell extends Spell{
  static final int cooldown = 5, stunDuration = 3;
  // 3s stun duration
  float chainNum, chainDamage, chainMaxLength, stunPossibility;
  int hitTime = 0;
  
  LightningSpell(float targetX, float targetY, float targetZ) {
    super(25, 250, cooldown, 120,
          targetX, targetY - height, targetZ,
          targetX, targetY, targetZ);
    // 25 damage, 250px area, 5s cooldown, 120px/s speed
    
    /* WIP
    chainNum = 8; // chain damage to (max) 8 close enemies
    chainDamage = 5; // 5 extra damage to the close enemies
    chainMaxLength = 20; // 20px to chain to apply
    */
    stunPossibility = 80; // 80% chance to stun enemy
  }
  
  // update spell
  void updateSpell(){
    if (!hasHit) { // update spell if not hit
        super.updateSpell();
        
    if (y >= heightFromGround + height){ // hit to the ground and apply sound effects
        hasHit = true;
        y = heightFromGround + height/2 - 0.5;
        hitTime = millis();
        
        lightningEffect.stop();
        lightningEffect.amp(0.5);
        lightningEffect.play();
        lightningEffect.amp(0.5);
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
    if (!hasHit) { // draw lightning if not hit
      pushMatrix();
      stroke(#00ffff);
      strokeWeight(8);
      line(0, -500, 0, 0, 60, 0);
      popMatrix();
    }
    else { // draw charred area after hit
      rotateX(PI/2);
      float passedTime = millis() - hitTime;
      float alpha = map(passedTime, 0, cooldown * 1000, 180, 0);
      fill(#6d756f, alpha);
      noStroke();
      circle(0, 0, area);
    }
    popMatrix();
  }
  
  // give damage to the enemy 
  void hitEnemy(Enemy e){
    super.hitEnemy(e);
    this.hasHit = true;
    
    this.y = height/2 + heightFromGround - 0.5;
    if (this.hitTime == 0){
      this.hitTime = millis();
    }

    if (random(100) < stunPossibility){ // check if stun is applied
      e.stunTimer = (int) (frameRate * stunDuration);  // start the stun timer
    }
  }
}
