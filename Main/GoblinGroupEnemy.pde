class GoblinGroupEnemy extends Enemy{
  static final int maxGroupSize = 7;
  int groupSize;
  float randomX = 150, randomZ = 150;
  ArrayList<GoblinEnemy> goblins;
  
  GoblinGroupEnemy(float startX, float startZ){
    super(0, 0, 15, 5, 0, startX, height/2 + heightFromGround, startZ);
    groupSize = (int) random(1, maxGroupSize);
    
    goblins = new ArrayList<GoblinEnemy>();
    for (int g = 0; g < this.groupSize; g++) { // give random different x,z points for each goblin
      float startDiffX = startX + random(-randomX, randomX);
      float startDiffZ = startZ + random(-randomZ, randomZ);
      
      goblins.add(new GoblinEnemy(startDiffX, startDiffZ));
    }
  }
  
  // update goblin group
  void updateEnemy(){
    super.updateEnemy();
    
    boolean anyAlive = false;
      for (GoblinEnemy g : goblins) {
        if (g.isAlive) { // update each alive goblin
          g.updateEnemy();
          anyAlive = true;
        }
      }
      
      if (!anyAlive) { // deactivate goblin group
        this.isAlive = false;
      }
  }
  
  // draw body of each goblin
  void drawShape() {
    for (GoblinEnemy g : goblins) {
      if (g.isAlive) { // draw goblin if alive
        g.drawEnemy(); 
      }
    }
  }
  
  // gives amount of damage for each alive goblin
  void takeDamage(float amount) {
    for (GoblinEnemy g : goblins) {
      if (g.isAlive) { // give damage if goblin is alive
        g.takeDamage(amount);
      }
    }
  }
}

class GoblinEnemy extends Enemy{
  GoblinEnemy(float startX, float startZ) {
    super(20, 10, 15, 5, 5, startX, height/2 + heightFromGround, startZ);
    // 20hp, 10dmg, 15px/s, 5s cooldown, 5pts
  }
  
  // update goblin
  void updateEnemy() {
    super.updateEnemy();
  }
  
  // draw shape of a goblin
  void drawShape() {
    pushMatrix();
    
    strokeWeight(1.5);
    stroke(#1f4d1e);
    translate(x, y - 10, z);
    fill(#228b22);
    box(60, 200, 40);
    
    popMatrix();
  }
}
