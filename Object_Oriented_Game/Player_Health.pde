class PlayerHealth{
  
  PVector plaHealPos;
  
  PlayerHealth(float tempXP, float tempYP){
    plaHealPos = new PVector(tempXP, tempYP);
  }
  
  void display(){
    //Displays the health of player
    imageMode(CENTER);
    fill(25, 160, 15);
    //rect(plaHealPos.x, plaHealPos.y, 15, 15);
    image(playerHeart, plaHealPos.x, plaHealPos.y, 25, 25);
  }
  
}
