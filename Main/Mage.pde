class Mage {
  float playerHealth = 1000, hpMax = 1000;
  float hpBar = 0;
  float score = 0;
  int totalSeconds, seconds, minutes;
  Wand mageWand;
  Camera cam;
  
  Mage(){
    mageWand = new Wand();
    cam = new Camera();
  }
  
  // draw player
  void drawMage(){
    cam.update();
    cam.applyCamera();
  }
  
  // cast spell
  void castSpell(){
  }
  
  // draw UI elements
  void drawHUD(){
    mageWand.drawWand();
    drawHealthBar();
    drawSpellCooldownBar();
    writeScoreAndTimer();
  }
  
  // draw health bar in the top middle
  void drawHealthBar(){
    if (this.playerHealth < 0) {
      this.playerHealth = 0;
    }
    hpBar = map(this.playerHealth, 0, hpMax, width/2 - 250, width/2 + 250);
    
    // draw health bar
    pushMatrix();
    stroke(#00ff00);
    strokeWeight(40);
    line(width/2 - 250, 60, hpBar, 60);
    popMatrix();
    
    // draw outer layer for health bar
    pushMatrix();
    stroke(0);
    strokeWeight(5);
    noFill();
    rect(width/2 - 250, 40, 500, 40);
    popMatrix();
    
    // write hp as text
    pushMatrix();
    fill(0);
    textAlign(CENTER, CENTER);
    textFont(fontHP);
    text((int) this.playerHealth, width/2, 100);
    popMatrix();
  }
  
  // draw spell cooldown bars to the left bottom
  void drawSpellCooldownBar(){
    HashMap<String, Integer> cooldowns = mageWand.cooldowns;
    HashMap<String, Integer> lastShotTimes = mageWand.lastShotTimes;
    
    float passedFB = millis() - lastShotTimes.get("FIREBALL");
    float cdFB = cooldowns.get("FIREBALL");
    float percentFB = constrain(passedFB / cdFB, 0, 1);
    
    float passedL = millis() - lastShotTimes.get("LIGHTNING");
    float cdL = cooldowns.get("LIGHTNING");
    float percentL = constrain(passedL / cdL, 0, 1);
    
    float passedMM = millis() - lastShotTimes.get("MAGIC_MISSILE");
    float cdMM = cooldowns.get("MAGIC_MISSILE");
    float percentMM = constrain(passedMM / cdMM, 0, 1);
    
    pushMatrix();
    int barWidth = 40;
    int barHeight = 100;
    int startX_FB = 50;
    int startX_L = startX_FB + 80;
    int startX_MM = startX_L + 80;
    int startY = height - 150;
    
    int textStartX_FB = startX_FB + barWidth/2;
    int textStartX_L = startX_L + barWidth/2;
    int textStartX_MM = startX_MM + barWidth/2;
    int textStartY = startY + barHeight + 20;
    
    // draw spell bar background
    fill(0, 50);
    noStroke();
    rect(startX_FB, startY, barWidth, barHeight, 5); 
    rect(startX_L, startY, barWidth, barHeight, 5);
    rect(startX_MM, startY, barWidth, barHeight, 5);
    
    // draw fireball bar
    float fillH_FB = barHeight * percentFB;
    fill(#ff6400);
    rect(startX_FB, startY + (barHeight - fillH_FB), barWidth, fillH_FB, 5);
    fill(0);
    textAlign(CENTER, CENTER);
    textFont(fontSpell);
    text("FIREBALL", textStartX_FB, textStartY);

    // draw lightning bar
    float fillH_L = barHeight * percentL;
    fill(#00ffff);
    rect(startX_L, startY + (barHeight - fillH_L), barWidth, fillH_L, 5);
    fill(0);
    textAlign(CENTER, CENTER);
    textFont(fontSpell);
    text("LIGHTNING", textStartX_L, textStartY);
    
    // draw magic missile bar
    float fillH_MM = barHeight * percentMM;
    fill(#ff00ff);
    rect(startX_MM, startY + (barHeight - fillH_MM), barWidth, fillH_MM, 5);
    fill(0);
    textAlign(CENTER, CENTER);
    textFont(fontSpell);
    text("MAGIC\nMISSILE", textStartX_MM, textStartY);
    popMatrix();
  }
  
  // write score and timer to the left top
  void writeScoreAndTimer(){
    if (isEndless == true){ // show passed time
      totalSeconds = millis() / 1000;
      seconds = totalSeconds % 60;
      minutes = totalSeconds / 60;
    }
    else { // show remained time
      totalSeconds = (timer * 60 - millis() / 1000);
      
      if (totalSeconds <= 0){ // prevent timer from going into negative values
        totalSeconds = 0;
      }
      
      seconds = totalSeconds % 60;
      minutes = totalSeconds / 60;
    }
    
    String timeString = nf(minutes, 2) + ":" + nf(seconds, 2); 
    
    pushMatrix();
    fill(0);
    textAlign(LEFT, CENTER);
    textFont(fontStats);
    text("Timer: " + timeString, 40, 50); // write timer in format of MM:SS
    text("Score: " + (int) this.score, 40, 75); // write score of player
    popMatrix();
  }
}
