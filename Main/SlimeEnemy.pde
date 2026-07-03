class SlimeEnemy extends Enemy{
  float movementDirX = random(-5, 5);
  float movementY = 0, movementDirY = 0.5;
  int movementLimitY = 10;
  
  SlimeEnemy(float startX, float startZ) {
    super(60, 40, 5, 5, 20, startX, height/2 + heightFromGround, startZ);
    // 60hp, 40dmg, 5px/s, 5s cooldown, 20pts
  }
  
  // update slime
  void updateEnemy(){
    super.updateEnemy();
    
    if (speed > 0) {
      if (frameCount % 120 == 0) {
        movementDirX = random(-5, 5);
      }
      this.x += movementDirX;
      
      if (this.x > 1000 || this.x < -1000) {
        movementDirX *= -1; 
      }
    }
  }
  
  // draw body of slime
  void drawShape() {
    if (stunTimer <= 0){ // movement animation if not stunned
      if (movementY > movementLimitY || -(movementY) > movementLimitY){
        movementDirY *= -1;
      }
      movementY += movementDirY;
    }
    
    pushMatrix();

    translate(x, y - 40 - movementY, z); 
    stroke(#2fbec1);
    strokeWeight(2);
    fill(#73e5e8);
    box(300, 80, 300);
    
    popMatrix();
  }
}
