class Character {

  PVector charPos;
  PVector charVelo;
  PVector charAccel;
  float charGravity;
  float gravityCheckpoint;
  float charBoost;
  boolean padBoosted;


  Character(float tempXP, float tempYP, float tempXV, float tempYV, float tempXA, float tempYA, float tempG, float tempB) {
    charPos = new PVector(tempXP, tempYP);
    charVelo = new PVector(tempXV, tempYV);
    charAccel = new PVector(tempXA, tempYA);
    charGravity = tempG;
    charBoost = tempB;
    //Used so I can reference the OG gravity if charGravity gets overwriten
    gravityCheckpoint = charGravity;
  }

  void display() {
    rectMode(CENTER);
    //Gives character a little hat
    fill(0, 255, 0);
    ellipse(charPos.x, charPos.y -15, 25, 25);
    //Creates character's body
    fill(255, 0, 0);
    rect(charPos.x, charPos.y, 30, 30);
    //This is so we can tell when the charcater is on a damage cooldown
    if (damageCooldown == true) {
      //Gives character a little hat
      fill(150);
      ellipse(charPos.x, charPos.y -15, 25, 25);
      //Creates character's body
      fill(100);
      rect(charPos.x, charPos.y, 30, 30);
    }
  }

  void movement() {
    //When not on harpoon, it will register that
    isOnHarpoon = false;

    //Changes characters position to the left
    if (goLeft == true) {
      charPos.x = charPos.x - charVelo.x;
    }
    //Changes characters position to the right
    if (goRight == true) {
      charPos.x = charPos.x + charVelo.x;
    }
    //Checks how high the player has jumped or if they are falling; if either are true the player can't jump again
    if (padBoosted == true) {
      //launches the player into the sky
      println("Boing");
      charBoost = -10;
      charGravity = gravityCheckpoint;
      padBoosted = false;
    } else if (jump == true) {
      //Causes player to jump a normal amount
      charBoost = -1.3;
      charGravity = gravityCheckpoint;
      //Checks how high the player has jumped or if they are falling; if either are true the player can't jump again
      if (charVelo.y <= -5 || falling == true) {
        jump = false;
        jumpTimer = 0;
      }
    } else {
      //So the player doesn't fly off into space
      charBoost = 0;
    }

    //Gravity
    charAccel.y = charGravity + charBoost;
    charVelo.y = charVelo.y + charAccel.y;
    charPos.y = charPos.y + charVelo.y;
    //Kills gravity
    for (int i = 0; i < p.length; i++) {
      //platformMemory is stored from the main file and makes it so that the character can have collison with all platforms
      if (charPos.y >= platformMemoryY[i] -20 && charPos.y <= platformMemoryY[i] +10 && charPos.x >= platformMemoryX[i] -30 && charPos.x <= platformMemoryX[i] +30) {
        falling = false;
        //Resets the wolfTime if the player is on a platform
        wolfTimer = 0;
        charVelo.y = 0;
        //Teleports character to the top of the platform so their actually on it
        charPos.y = platformMemoryY[i] -20;
        charGravity = 0;
        //Counts until your able to jump again (only about 5 frames)
        jumpTimer++;

        //Checks if it's on the harpoon
        //If statement here to make sure that the models switch correctly
        if (fireHarpoon == true) {
          if (i == 3 || i == 6 || i == 9) {
            if (i == 3) {
              harpoonCheck = 0;
            }
            if (i == 6) {
              harpoonCheck = 1;
            }
            if (i == 9) {
              harpoonCheck = 2;
            }
            if (charPos.y >= platformMemoryY[i] -80 && charPos.y <= platformMemoryY[i] -20 && charPos.x >= platformMemoryX[i] -20 && charPos.x <= platformMemoryX[i] +20) {
              isOnHarpoon = true;
            }
          }
          //Checks if player is on a jump pad
          if (i == 2 || i == 5 || i == 8) {
            if (charPos.y >= platformMemoryY[i] -60 && charPos.y <= platformMemoryY[i] -20 && charPos.x >= platformMemoryX[i] -25 && charPos.x <= platformMemoryX[i] +25) {
              padBoosted = true;
            }
          }
        }
      } else {
        charGravity = gravityCheckpoint;
        //Starts the counter until you can no longer jump mid air
        wolfTimer++;
        if (wolfTimer >= 100) {
          falling = true;
        }
      }
    }
    //Teleports character back onto the screen if they fall too far down, damages them as well
    if (charPos.y > 850) {
      charPos.y = 250;
      if (damageCooldown == false) {
        //damages character if they fall and the cooldown hasn't been triggered
        playerHealth.remove(0);
        healthCount--;
        damageCooldown = true;
      }
    }
    //Teleports character on either the left or right side depending on where they've strayed too far from
    if (charPos.x > 420) {
      charPos.x = 0;
    }
    if (charPos.x < -20) {
      charPos.x = 400;
    }
    playerMemoryY = charPos.y;
    playerMemoryX = charPos.x;
  }
}
