class MageEnemy extends Enemy{
  boolean isSpellActive = false;
  float spellX, spellY, spellZ;
  float spellSpeed = 80;
  float attackDistanceZ = ((height / 2.0) / tan(PI / 6)) - 3250;
  
  MageEnemy(float startX, float startZ) {
    super(50, 25, 7.5, 5, 15, startX, height/2 + heightFromGround, startZ);
    // 50hp, 25dmg, 7.5px/s, 5s cooldown, 15pts
  }
  
  // update mage
  void updateEnemy(){
    super.updateEnemy();
    
    if (isSpellActive) { // update spell if is in attack mode
      spellZ += spellSpeed;
      
      float castleFrontZ = ((height / 2.0) / tan(PI / 6)) - 30;
      
      if (spellZ >= castleFrontZ) { // give damage to the castle
        player.playerHealth -= damage;
        if (player.playerHealth <= 0) {
          noLoop();
        }
        isSpellActive = false;
      }
    }
  }
  
  // check attack radius collision for mage
  void checkCollision() {
    if (this.z >= attackDistanceZ) { // enable attack mode and stop movement if in attack radius
      this.isAttacking = true;
      this.speed = 0;
      this.maxSpeed = 0;
    }
  }
  
  // initiate fireball
  void giveDamage() {
    if (!isSpellActive) { // check whether spell is inactive
      isSpellActive = true;
      spellX = this.x - 60;
      spellY = this.y - 100;
      spellZ = this.z - spellSpeed;
    }
  }
  
  // draw body of mage
  void drawShape() {
    pushMatrix();
    // draw box body of mage
    translate(x, y - 100, z);
    stroke(#320074);
    strokeWeight(2);
    fill(#7851a9);
    box(150, 200, 100);
    popMatrix();
    
    pushMatrix();
    // draw cone hat of mage
    translate(x, y - 2*100 - 65, z);
    drawBottomlessCone(50, 130, 30);
    popMatrix();
    
    if (isSpellActive) { // draw spell if is in attack mode
      pushMatrix();
      // draw spell of mage
      translate(spellX, spellY, spellZ);
      fill(#ff0000);
      noStroke();
      sphere(30);
      popMatrix();
    }
  }
  
  // helper function to draw bottomless cone
  void drawBottomlessCone(float r, float h, int side){
    float degree = 360.0 / side;
    float topY = -h/2;
    float bottomY = h/2;
    
    pushMatrix();
    // draw side of cone
    beginShape(TRIANGLE_FAN);
    strokeWeight(1);
    stroke(#320074);
    fill(#ffe700);
    vertex(0, topY, 0); // top of cone
    for (int i = 0; i <= side; i++){
      float angle = radians(i * degree);
      float bottomX = cos(angle) * r;
      float bottomZ = sin(angle) * r;
      
      vertex(bottomX, bottomY, bottomZ); 
    }
    endShape();
    popMatrix();
  }
}
