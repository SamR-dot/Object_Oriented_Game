class BossHand {

  float motion;
  float locationChar;
  float punch;
  int punchTimer;

  PVector bosHanPos;
  PVector bosHanVelo;

  BossHand(float tempXP, float tempYP, float tempXV, float tempYV) {
    bosHanPos = new PVector(tempXP, tempYP);
    bosHanVelo = new PVector(tempXV, tempYV);
    punch = 100;
    motion = 0;
  }

  void display() {
    //If false, attack isn't heppening
    if (attackHandOn == false) {
      rectMode(CENTER);
      fill(255, 255, 10);
      rect(bosHanPos.x, bosHanPos.y, 50, 75);
      punchTimer = 0;
      punch = 100;
      motion = 0;
    }
  }

  void attack() {
    //If true, attack is happening
    if (attackHandOn == true) {
      //Wind-up timer for the punch
      punchTimer++;
      //The fist will follow the character's location before the punch
      if (punchTimer < 100) {
        rectMode(CENTER);
        fill(255, 255, 10);
        rect(bosHanPos.x, playerMemoryY, 100, 150);
        //This will remember the last location of the character when it strikes
        locationChar = playerMemoryY;
      }
      //When the punch is ready
      if (punchTimer >= 100) {
        //Code here is assisted from a previous assignment (See TV Toy Prototype)
        while (motion > punch && punch > -300) {
          rect(bosHanPos.x +motion, locationChar, 100, 150);
          //Damage Hit detection
          if (damageCooldown == false) {
            //The hitbox of the hand (It's alot)
            if (bosHanPos.x +motion +50 >= playerMemoryX && bosHanPos.x +motion -50 <= playerMemoryX && locationChar+75 >= playerMemoryY && locationChar-75 <= playerMemoryY) {
              println("Hit ME");
              playerHealth.remove(0);
              healthCount--;
              damageCooldown = true;
            }
          }
          motion = motion -1;
        }
        punch = punch -3;
        //Sets the hand back to it's neutral state
        if (punch <= -300) {
          println("Punched");
          attackHandOn = false;
        }
      }
    }
  }
}
