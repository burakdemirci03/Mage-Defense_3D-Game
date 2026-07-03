import java.util.HashMap;
import java.util.Map;
import processing.sound.*;

Mage player;
ArrayList<Spell> activeSpells;
ArrayList<Enemy> activeEnemies;
PImage grassTexture, castleTexture, woodTexture;
PFont fontMain, fontHP, fontSpell, fontStats;
SoundFile fireballEffect, lightningEffect, missileEffect;

int heightFromGround = 1000;
float lastSpawnTime = 7.5, spawnCooldown = 5;

// configuration for endless and survival mode
boolean isEndless = true; // change between endless and survival mode, endless in default
int timer = 5; // minutes to stay alive if specified survival mode


void setup(){
  fullScreen(P3D);
  player = new Mage();
  activeSpells = new ArrayList<Spell>();
  activeEnemies = new ArrayList<Enemy>();
  fontMain = createFont("fonts/48pt-Black.ttf", 64);
  fontHP = createFont("fonts/48pt-Black.ttf", 28);
  fontSpell = createFont("fonts/24pt-Black.ttf", 12);
  fontStats = createFont("fonts/24pt-Black.ttf", 20);
  grassTexture = loadImage("textures/grass-texture.jpg");
  woodTexture = loadImage("textures/wood-texture.jpg");
  castleTexture = loadImage("textures/walkway-texture.jpg");
  textureMode(NORMAL);
  textureWrap(REPEAT);
  fireballEffect = new SoundFile(this, "sounds/explosion-effect.mp3");
  lightningEffect = new SoundFile(this, "sounds/lightning-strike.mp3");
  missileEffect = new SoundFile(this, "sounds/spell-impact.mp3");
  noCursor();
}

void draw(){
  background(#87ceeb); // azure sky background

  player.drawMage();
  drawGround();
  drawCastle();
  drawEnemies();
  
   // update & draw each spell and give damage to enemies
  for (int i = 0; i < activeSpells.size(); i++) {
    Spell s = activeSpells.get(i);
    
    boolean wasFlying = !s.hasHit; 
    
    s.updateSpell();
    s.drawSpell();
    
    if (wasFlying) { // check and give damage to each enemy whether a spell hit
      for (int j = activeEnemies.size() - 1; j >= 0; j--) {
        Enemy e = activeEnemies.get(j);
        
        ArrayList<Enemy> hitTargets = s.checkCollision(e);
        
        for (Enemy target : hitTargets) {
          s.hitEnemy(target); 
        }
      }
    }
    
    if (s.isActive == false) { // remove the spell from list if hit
       activeSpells.remove(i);
    }
  }
  
  // update & draw each enemy
  for (int i = activeEnemies.size() - 1; i >= 0; i--) {
    Enemy e = activeEnemies.get(i);
    e.updateEnemy();
    e.drawEnemy();
    
    if (e.isAlive == false) { // remove the enemy from list if hit
      activeEnemies.remove(i);
    }
  }
  hint(DISABLE_DEPTH_TEST); // disable 3D
  camera();
  perspective();
  noLights();
  player.drawHUD();
  drawCrosshair();
  
  if (!isEndless && player.totalSeconds <= 0) { // check survival mode win condition
    fill(#00ff00);
    textAlign(CENTER, CENTER);
    textFont(fontMain);
    textSize(64);
    text("YOU SURVIVED!", width/2, height/2 - 150);
    noLoop(); // stop the game
  }
  
  if (player.playerHealth <= 0) { // show game over text and score upon endless mode death
    fill(#ff0000);
    textAlign(CENTER, CENTER);
    textFont(fontMain);
    textSize(64);
    text("GAME OVER!\nScore: " + (int) player.score, width/2, height/2 - 150);
    noLoop(); // stop the game
  }
  
  hint(ENABLE_DEPTH_TEST); // enable 3D
}


void keyPressed(){
  if(keyCode == ESC){ // stop the game if Escape is pressed
    exit();
  }
  if (key == 'a' || key == 'A') { // cast fireball spell on A key
    PVector target = player.cam.getLookGroundHit(height/2 + heightFromGround);
    player.mageWand.spellPipeline("FIREBALL", target.x, target.y, target.z);
  }
  if (key == 's' || key == 'S') { // cast lightning spell on S key
    PVector target = player.cam.getLookGroundHit(height/2 + heightFromGround);
    player.mageWand.spellPipeline("LIGHTNING", target.x, target.y, target.z);
  }
  if (key == 'd' || key == 'D') { // cast magic missile spell on D key
    PVector target = player.cam.getLookGroundHit(height/2 + heightFromGround);
    player.mageWand.spellPipeline("MAGIC_MISSILE", target.x, target.y, target.z);
  }
}

// draw 2D crosshair on the middle of screen
void drawCrosshair(){
  pushMatrix();
  stroke(0, 0, 0, 100);
  strokeWeight(2);
  line(width/2-10, height/2, width/2+10, height/2);
  line(width/2, height/2-10, width/2, height/2+10);
  popMatrix();
}

// draw castle ground
void drawCastle() {
  float eyeZ = (height / 2.0) / tan(PI / 6);
  
  pushMatrix();
  fill(255);
  noStroke();
  beginShape(QUADS);
  texture(castleTexture);
  vertex(width/2 - 800, height/2 + 100, eyeZ - 30, 0, 0);
  vertex(width/2 + 800, height/2 + 100, eyeZ - 30, 10, 0);
  vertex(width/2 + 800, height/2 + 100, eyeZ + 500, 10, 10);
  vertex(width/2 - 800, height/2 + 100, eyeZ + 500, 0, 10);
  endShape();
  popMatrix();
}

// draw earth ground and apply grass texture
void drawGround() {
  pushMatrix();
  noStroke();
  beginShape(QUADS);
  texture(grassTexture);
  vertex(-5000, height/2 + heightFromGround, -10000, 0, 0);
  vertex(5000, height/2 + heightFromGround, -10000, 10, 0);
  vertex(5000, height/2 + heightFromGround, 5000, 10, 10);
  vertex(-5000, height/2 + heightFromGround, 5000, 0, 10);
  endShape();
  popMatrix();
}

// draw enemies
void drawEnemies() {
  if ((activeEnemies.size() < 10) && (millis() - lastSpawnTime >= spawnCooldown * 1000)){ // limit 10 enemy at once and spawn a new enemy in spawnCooldown
    float startX = random(-1000, 1000); 
    float startZ = random(-6000, -7500);
    spawnRandomEnemy(startX, startZ);
    lastSpawnTime = millis();
  }
  
  // decrease spawnCooldown each 20sec by 0.95 until 3 seconds
  int periodCount = millis() / 20_000;
  if (spawnCooldown >= 3) {
    spawnCooldown = max(3.0, 5.0 * pow(0.95, periodCount));
  }
}

// zoom in or out with mouse scroll movement
void mouseWheel(MouseEvent event) {
  player.cam.handleZoom(event.getCount());
}
