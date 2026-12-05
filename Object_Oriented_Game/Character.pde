class Character {

  PVector charPos;
  PVector charVelo;
  PVector charAccel;
  float charGravity;
  float charBoost;



  Character(float tempXP, float tempYP, float tempXV, float tempYV, float tempXA, float tempYA, float tempG, float tempB) {
    charPos = new PVector(tempXP, tempYP);
    charVelo = new PVector(tempXV, tempYV);
    charAccel = new PVector(tempXA, tempYA);
    charGravity = tempG;
    charBoost = tempB;
  }

  void display() {
    rectMode(CENTER);
    //Gives character a little hat
    fill(0, 255, 0);
    ellipse(charPos.x, charPos.y -15, 25, 25);
    //Creates character's body
    fill(255, 0, 0);
    rect(charPos.x, charPos.y, 30, 30);
  }

  void movement() {

    //Changes characters position to the left
    if (goLeft == true) {
      charPos.x = charPos.x - charVelo.x;
    }
    //Changes characters position to the right
    if (goRight == true) {
      charPos.x = charPos.x + charVelo.x;
    }
    //Causes player to jump (Can be held down which causes issues; add a timer maybe)
    if (jump == true) {
      charBoost = -1.3;
    } else {
      charBoost = 0;
    }



    //Gravity
    charAccel.y = charGravity + charBoost;
    charVelo.y = charVelo.y + charAccel.y;
    charPos.y = charPos.y + charVelo.y;
  }
}
