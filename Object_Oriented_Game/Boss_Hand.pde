class BossHand {

  PVector bosHanPos;
  PVector bosHanVelo;

  BossHand(float tempXP, float tempYP, float tempXV, float tempYV) {
    bosHanPos = new PVector(tempXP, tempYP);
    bosHanVelo = new PVector(tempXV, tempYV);
  }

  void display() {
    //If false, attack isn't heppening
    if (attackOn == false) {
      rectMode(CENTER);
      fill(255, 255, 10);
      rect(bosHanPos.x, bosHanPos.y, 50, 75);
    }
  }

  void attack() {
    //If true, attack is happening
    if (attackOn == true) {
      rectMode(CENTER);
      fill(255, 255, 10);
      rect(bosHanPos.x, playerMemory, 50, 75);
    }
  }
}
