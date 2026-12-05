class Platform{
  
  PVector platPos;
  
  Platform(float tempPX, float tempYP){
    platPos = new PVector(tempPX, tempYP);
  }
  
  void display(){
    rectMode(CENTER);
    //Creates character's body
    fill(0, 0, 255);
    rect(platPos.x, platPos.y, 50, 20);
  }
  
}
