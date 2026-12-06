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
    if (attackOn == false) {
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
    if (attackOn == true) {
      //Wind-up timer for the punch
      punchTimer++;
      //The fist will follow the character's location before the punch
      if (punchTimer < 100) {
        rectMode(CENTER);
        fill(255, 255, 10);
        rect(bosHanPos.x, playerMemory, 100, 150);
        //This will remember the last location of the character when it strikes
        locationChar = playerMemory;
      }
      //When the punch is ready
      if (punchTimer >= 100) {
        //Code here is assisted from a previous assignment (See TV Toy Prototype)
        while (motion > punch && punch > -300) {
          rect(bosHanPos.x +motion, locationChar, 100, 150);
          motion = motion -3;
        }
        punch = punch -3;
        //Sets the hand back to it's neutral state
        if (punch <= -300) {
          println("Punched");
          attackOn = false;
        }
      }
    }
  }
}
