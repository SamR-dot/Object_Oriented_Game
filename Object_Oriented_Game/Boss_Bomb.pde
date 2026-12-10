class BossBomb {

  int motion;
  float speed;
  boolean explode;
  float locationCharX;
  float locationCharY;

  PVector bombPos;
  float bombAccel;

  BossBomb(float tempPX, float tempPY, float tempA) {
    bombPos = new PVector(tempPX, tempPY);
    bombAccel = tempA;
  }

  void handDisplay() {
    //Makes the hand so the boss has two hands
    imageMode(CENTER);
    image(openHandL, 70, 100, 75, 100);
  }

  void bombObject() {
    //Checks if attack is being called
    if (attackBombOn == false) {
      motion = 0;
      speed = 0;
      explode = false;
      bombPos.x = random(10, 390);
      bombPos.y = random(10, 175);
    }

    if (attackBombOn == true) {
      //Code here is assisted from a previous assignment (See TV Toy Prototype)
      //Will fall until it reaches the bottom
      while (motion < speed && speed < height + 600) {
        //If a bomb has exploded, it will sit in the air, otherwise it is consitered active
        if (explode == true) {
          fill(100, 0, 0);
          imageMode(CENTER);
          image(explostion, locationCharX, locationCharY, 80, 80);
        } else {
          imageMode(CENTER);
          image(bomb, bombPos.x, bombPos.y + motion, 20, 20);
        }
        //Damage Hit detection
        if (damageCooldown == false) {
          //The hitbox of the hand (It's alot)
          if (bombPos.x +20 >= playerMemoryX && bombPos.x -20 <= playerMemoryX && bombPos.y +motion +20 >= playerMemoryY && bombPos.y +motion -20 <= playerMemoryY) {
            //println("Bombed ME");
            //Trigger the bomb to explode and hang out for a sec
            explode = true;
            locationCharX = playerMemoryX;
            locationCharY = playerMemoryY;
            playerHealth.remove(0);
            healthCount--;
            damageCooldown = true;
          }
        }
        motion = motion +1;
      }
      speed = speed + bombAccel;
      //Lets all the bombs fall off screen before ending
      if (speed >= height + 600) {
        //println("Boom");
        attackBombOn = false;
      }
    }
  }
}
