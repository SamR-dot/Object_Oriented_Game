class BossBomb {

  PVector bombPos;
  PVector bombVelo;
  PVector bombAccel;

  BossBomb(float tempPX, float tempPY, float tempVX, float tempVY, float tempAX, float tempAY) {
    bombPos = new PVector(tempPX, tempPY);
    bombVelo = new PVector(tempVX, tempVY);
    bombAccel = new PVector(tempAX, tempAY);
  }

  void handDisplay() {
    //Makes the hand so the boss has two hands
    rectMode(CENTER);
    fill(255, 255, 10);
    rect(70, 100, 50, 75);
  }

  void bombObject() {
    //Checks if attack is being called
    if (attackBombOn == true) {
      println("Bombs Away");
      attackBombOn = false;
    }
  }
}
