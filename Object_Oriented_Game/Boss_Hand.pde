class BossHand {

  int motion;
  float locationChar;
  int speed;
  int punchTimer;

  PVector bosHanPos;
  PVector bosHanVelo;

  BossHand(float tempXP, float tempYP, float tempXV, float tempYV) {
    bosHanPos = new PVector(tempXP, tempYP);
    bosHanVelo = new PVector(tempXV, tempYV);
    speed = 100;
    motion = 0;
  }

  void display() {
    //If false, attack isn't heppening
    if (attackHandOn == false) {
      imageMode(CENTER);
      image(openHandR, bosHanPos.x, bosHanPos.y, 75, 100);
      punchTimer = 0;
      speed = 100;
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
        imageMode(CENTER);
        image(fist, bosHanPos.x, playerMemoryY, 100, 150);
        //This will remember the last location of the character when it strikes
        locationChar = playerMemoryY;
      }
      //When the punch is ready
      if (punchTimer >= 100) {
        //Code here is assisted from a previous assignment (See TV Toy Prototype: Line 505)
        while (motion > speed && speed > -300) {
          image(fist, bosHanPos.x +motion, locationChar, 100, 150);
          //Code from previous assignment ends here
          //Damage Hit detection
          if (damageCooldown == false) {
            //The hitbox of the hand (It's alot)
            if (bosHanPos.x +motion +50 >= playerMemoryX && bosHanPos.x +motion -50 <= playerMemoryX
              && locationChar+75 >= playerMemoryY && locationChar-75 <= playerMemoryY) {
              //println("Hit ME");
              playerHealth.remove(0);
              healthCount--;
              damageCooldown = true;
            }
          }
          motion = motion -1;
        }
        speed = speed -4;
        //Sets the hand back to it's neutral state
        if (speed <= -300) {
          //println("Punched");
          attackHandOn = false;
        }
      }
    }
  }
}
