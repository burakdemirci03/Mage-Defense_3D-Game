class Wand{
  float wandX, wandY;
  HashMap<String, Integer> cooldowns;
  HashMap<String, Integer> lastShotTimes;

  Wand() {
    cooldowns = new HashMap<String, Integer>();
    lastShotTimes = new HashMap<String, Integer>();
    
    cooldowns.put("FIREBALL", (FireballSpell.cooldown * 1_000));
    lastShotTimes.put("FIREBALL", (FireballSpell.cooldown * -1_000));
    
    cooldowns.put("LIGHTNING", (LightningSpell.cooldown * 1_000));
    lastShotTimes.put("LIGHTNING", (LightningSpell.cooldown * -1_000));
    
    cooldowns.put("MAGIC_MISSILE", (MagicMissileSpell.cooldown * 1_000));
    lastShotTimes.put("MAGIC_MISSILE", (MagicMissileSpell.cooldown * -1_000));
  }
  
  // main function to cast a spell
  void spellPipeline(String spellType, float targetX, float targetY, float targetZ){
    boolean isCastable = checkSpell(spellType);
    if(isCastable){ // cast a spell if its castable (e.g. is not in cooldown)
      castSpell(spellType, targetX, targetY, targetZ);
    }
  }
  
  // cast a specified spell to the target
  void castSpell(String spellType, float targetX, float targetY, float targetZ){
    if (spellType.equals("FIREBALL")){
      PVector orb = player.cam.screenToWorld(displayWidth - 200, displayHeight - 500, player.cam.getEye().z); // get the location of wand's orb
      activeSpells.add(new FireballSpell(orb.x, orb.y, orb.z, targetX, targetY, targetZ));
    }
    if (spellType.equals("LIGHTNING")){
      activeSpells.add(new LightningSpell(targetX, targetY, targetZ));
    }
    
    if (spellType.equals("MAGIC_MISSILE")){
      PVector orb = player.cam.screenToWorld(displayWidth - 200, displayHeight - 500, player.cam.getEye().z); // get the location of wand's orb
      activeSpells.add(new MagicMissileSpell(orb.x, orb.y, orb.z, targetX, targetY, targetZ));
    }
  }
  
  // check whether a spell is castable
  boolean checkSpell(String spellType){
    if (!cooldowns.containsKey(spellType)) { // check the spell name
      return false;
    }
    
    int cd = cooldowns.get(spellType);
    int lastShot = lastShotTimes.get(spellType);
    
    if (millis() - lastShot >= cd) { // check cooldown timer
      lastShotTimes.put(spellType, millis());
      return true;
    }
    return false;
  }
  
  // main function to draw wand
  void drawWand(){
    drawHandheld();
    drawOrb();
  }
  
  // draw function for handheld
  void drawHandheld(){
    pushMatrix();
    noStroke();
    fill(#8b4513);
    translate(displayWidth - 175, displayHeight - 250);
    rotateZ(radians(-5));
    drawCylinder(30, 30, 500); // 30 sides, r=30, h=500
    popMatrix();
  }
  
  // draw function for orb
  void drawOrb(){
    pushMatrix();
    noStroke();
    fill(255);
    directionalLight(255, 0, 0, 1, -1, -1); // apply directional red light from left front bottom
    translate(displayWidth - 200, displayHeight - 500);
    sphere(64);
    popMatrix();
  }
  
  // helper function to draw cylinder
  void drawCylinder(int side, float r, float len) {
    float degree = 360.0 / side;
    
    // draw side of cyclinder
    beginShape(QUAD_STRIP);
    texture(woodTexture); // apply wooden texture
    for (int i = 0; i <= side; i++) {
      float x = cos(radians(i * degree)) * r;
      float z = sin(radians(i * degree)) * r;
      
      float u = (float) i / side;
      
      vertex(x, -len/2, z, u, 0);
      vertex(x, len/2, z, u, 1);
    }
    endShape();

    // draw top of cylinder
    beginShape(TRIANGLE_FAN);
    for (int i = 0; i <= side; i++) {
      float x = cos(radians(i * degree)) * r;
      float z = sin(radians(i * degree)) * r;
      vertex(x, -len/2, z);
    }
    endShape(CLOSE);

    // draw bottom of cylinder
    beginShape(TRIANGLE_FAN);
    for (int i = 0; i <= side; i++) {
      float x = cos(radians(i * degree)) * r;
      float z = sin(radians(i * degree)) * r;
      vertex(x, len/2, z);
    }
    endShape(CLOSE);
  }
}
