class Boss{
  
  void display(){
    rectMode(CORNERS);
    fill(0, 200, 210);
    rect(15, 15, 385, 175);
  }
  
  void attack(){
    //Boss's attack rng picker
    attackTimer++;
    println(attackTimer);
    //println(attackTimer);
    if (attackTimer > 550) {
      //Will randomly select from between two different attacks
      attackGen = random(0, 2);
      if (attackGen <= 1) {
        attackOn = true;
        attackTimer=0;
      }
      if (attackGen > 1) {
        println("Better Luck Next Time");
        attackTimer=0;
      }
    }
  }
  
}
