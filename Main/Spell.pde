abstract class Spell {
  float damage, area, cooldown, speed; // spell attributes
  float x, y, z; // spell current points
  float dirX, dirY, dirZ; // spell direction values
  boolean isActive, hasHit;

  Spell(float damage, float area, float cooldown, float speed,
        float startX, float startY, float startZ,
        float targetX, float targetY, float targetZ) {
    this.damage = damage;
    this.area = area;
    this.cooldown = cooldown;
    this.speed = speed;
    
    this.x = startX;
    this.y = startY;
    this.z = startZ;
    
    float distance = dist(startX, startY, startZ, targetX, targetY, targetZ);
    this.dirX = (targetX - startX) / distance;
    this.dirY = (targetY - startY) / distance;
    this.dirZ = (targetZ - startZ) / distance;
    
    isActive = true;
  }

  // update the spell to the direction
  void updateSpell() {
    x += dirX * speed;
    y += dirY * speed;
    z += dirZ * speed;
  }
  
  // abstract function to draw spell
  abstract void drawSpell();
  
  // check which enemies are effected by spell
  ArrayList<Enemy> checkCollision(Enemy e) {
    float triggerHitbox = 50; // hitbox distance while spell is in air
    ArrayList<Enemy> hitList = new ArrayList<Enemy>();
    
    if (e instanceof GoblinGroupEnemy) { // check group enemies one-by-one
      GoblinGroupEnemy group = (GoblinGroupEnemy) e;
      
      boolean isTriggered = this.hasHit;
      
      if (!isTriggered) { // air-hit
        for (GoblinEnemy g : group.goblins) {
          if (g.isAlive && dist(this.x, this.y, this.z, g.x, g.y, g.z) < triggerHitbox) { // trigger the spell to explode mid-air
            isTriggered = true;
            break;
          }
        }
      }
      
      if (isTriggered) { // ground-hit or triggered air hits
        for (GoblinEnemy g : group.goblins) {
          if (g.isAlive && dist(this.x, this.y, this.z, g.x, g.y, g.z) < this.area) { // add enemies to the list within the hit radius
            hitList.add(g);
          }
        }
      }
    }
    
    else { // check single enemies
      if (this.hasHit || dist(this.x, this.y, this.z, e.x, e.y, e.z) < triggerHitbox) { // check damage conditions
         if (dist(this.x, this.y, this.z, e.x, e.y, e.z) < this.area) { // add enemy to the list if in the hit radius
           hitList.add(e);
         }
       }
    }
    
    return hitList;
  }
  
  // give damage to the enemy
  void hitEnemy(Enemy e){
    e.takeDamage(this.damage);
  }
}
