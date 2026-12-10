class Harpoon {

  PVector harpPos;
  int fire;

  Harpoon(float tempPX, float tempPY) {
    harpPos = new PVector(tempPX, tempPY);
  }

  void cooldown() {
    //Turns cooldown on
    if (fireHarpoon == false) {
      fire = 1;
      //Turns cooldown back off
      if (harpoonTimer >= 300) {
        fireHarpoon = true;
        fire = 0;
      }
    }
  }

  void display() {
    imageMode(CENTER);
    image (harpoonShot[fire], harpPos.x, harpPos.y -30, 40, 55);
    harpoonTimer++;
  }
}
