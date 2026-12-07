class BossBomb {
  
  int motion;
  float speed;
  
  PVector bombPos;
  float bombAccel;

  BossBomb(float tempPX, float tempPY, float tempA) {
    bombPos = new PVector(tempPX, tempPY);
    bombAccel = tempA;
  }

  void handDisplay() {
    //Makes the hand so the boss has two hands
    rectMode(CENTER);
    fill(255, 255, 10);
    rect(70, 100, 50, 75);
  }

  void bombObject() {
    //Checks if attack is being called
    if (attackBombOn == false){
      motion = 0;
      speed = 0;
      bombPos.x = random(10, 390);
      bombPos.y = random(10, 175);
    }
    
    if (attackBombOn == true) {
      //Code here is assisted from a previous assignment (See TV Toy Prototype)
      //Will fall until it reaches the bottom
      while (motion < speed && speed < height + 600) {
        ellipse(bombPos.x, bombPos.y + motion, 20, 20);
        //Damage Hit detection
        if (damageCooldown == false) {
          //The hitbox of the hand (It's alot)
          //if (bosHanPos.x +motion +50 >= playerMemoryX && bosHanPos.x +motion -50 <= playerMemoryX && locationChar+75 >= playerMemoryY && locationChar-75 <= playerMemoryY) {
           // println("Hit ME");
          //  playerHealth.remove(0);
          //  healthCount--;
          //  damageCooldown = true;
         // }
        }
        motion = motion +1;
      }
      speed = speed + bombAccel;
      //Lets all the bombs fall off screen before ending
      if (speed >= height + 600) {
        println("Boom");
        attackBombOn = false;
      }
    }
  }
}
