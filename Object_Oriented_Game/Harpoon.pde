class Harpoon {

  PVector harpPos;

  Harpoon(float tempPX, float tempPY) {
    harpPos = new PVector(tempPX, tempPY);
  }

  void cooldown() {
    //Turns cooldown on
    if (fireHarpoon == false) {
      rectMode(CENTER);
      fill(150);
      rect (harpPos.x, harpPos.y -30, 25, 40);
    }
    harpoonTimer++;
    //Turns cooldown back off
    if (harpoonTimer >= 300){
      fireHarpoon = true;
    }
  }

  void display() {
    imageMode(CENTER);
    image (harpoonFull, harpPos.x, harpPos.y -30, 40, 55);
  }
}
