class JumpPad {

  PVector jumPadPos;

  JumpPad(float tempPX, float tempPY) {
    jumPadPos = new PVector(tempPX, tempPY);
  }

  void display() {
    rectMode(CENTER);
    fill(75, 205, 175);
    ellipse (jumPadPos.x, jumPadPos.y -10, 50, 25);
  }

  void boing() {
  }
}
