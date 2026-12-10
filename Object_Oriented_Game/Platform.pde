class Platform{
  
  PVector platPos;
  
  Platform(float tempPX, float tempYP){
    platPos = new PVector(tempPX, tempYP);
  }
  
  void display(){
    rectMode(CENTER);
    //Creates character's body
    fill(clouds);
    rect(platPos.x, platPos.y, 50, 20);
    ellipse(platPos.x -20, platPos.y + 8, 30, 15);
    ellipse(platPos.x +20, platPos.y, 25, 15);
    ellipse(platPos.x -5, platPos.y - 8, 40, 20);
  }
  
}
