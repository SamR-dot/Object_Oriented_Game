class Platform{
  
  PVector platPos;
  
  Platform(float tempPX, float tempYP){
    platPos = new PVector(tempPX, tempYP);
  }
  
  void display(){
    rectMode(CENTER);
    //Creates platform and the small clouds around it
    fill(clouds);
    rect(platPos.x, platPos.y, 50, 20);
    ellipse(platPos.x -20, platPos.y + 8, 30, 15);
    ellipse(platPos.x +20, platPos.y, 25, 15);
    ellipse(platPos.x -5, platPos.y - 8, 40, 20);
  }
  
}
