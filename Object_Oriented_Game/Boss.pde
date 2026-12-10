class Boss {

  void display() {
    imageMode(CENTER);
    fill(0, 200, 210);
    image(daBoss, 200, 90, 400, 200);
  }

  void attack() {
    //Boss's attack rng picker
    attackTimer++;
    //println(attackTimer);
    if (attackTimer > 550) {
      //Will randomly select from between two different attacks
      attackGen = random(0, 2);
      if (attackGen <= 1) {
        attackHandOn = true;
        //println("Haymaker");
        attackTimer=0;
      }
      if (attackGen > 1) {
        attackBombOn = true;
        //println("Bombs Away");
        attackTimer=0;
      }
    }
  }
}
