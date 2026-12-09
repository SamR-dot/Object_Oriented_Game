class JumpPad {

  PVector jumPadPos;

  JumpPad(float tempPX, float tempPY) {
    jumPadPos = new PVector(tempPX, tempPY);
  }

  void display() {
    rectMode(CENTER);
    fill(255, 145, 35);
    ellipse (jumPadPos.x, jumPadPos.y -10, 50, 25);
  }
}
