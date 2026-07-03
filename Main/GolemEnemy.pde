class GolemEnemy extends Enemy{
  
  GolemEnemy(float startX, float startZ) {
    super(100, 50, 2.5, 10, 25, startX, height/2 + heightFromGround, startZ);
    // 100hp, 50dmg, 2.5px/s, 10s cooldown, 25pts
  }
  
  // update golem
  void updateEnemy(){
    super.updateEnemy();
  }
  
  // draw body of golem
  void drawShape() {
    pushMatrix();

    translate(x, y - 150, z); 
    stroke(#323232);
    strokeWeight(4);
    fill(#5a5a5a);
    box(200, 300, 200);
    
    popMatrix();
  }
}
