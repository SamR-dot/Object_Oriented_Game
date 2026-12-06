class DeathScreen{
  
  void display(){
    println("Your dead nerd");
  }
  
  void death(){
    //Checks if player is dead
    if (healthCount == -1){
      playerDead = true;
    }
  }
}
