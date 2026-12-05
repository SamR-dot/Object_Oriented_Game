class Character {

  PVector charPos;
  PVector charVelo;
  PVector charAccel;



  Character(float tempXP, float tempYP, float tempXV, float tempYV, float tempXA, float tempYA) {
    charPos = new PVector(tempXP, tempYP);
    charVelo = new PVector(tempXV, tempYV);
    charAccel = new PVector(tempXA, tempYA);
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
  }
}
