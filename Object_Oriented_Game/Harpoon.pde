class Harpoon{
  
  PVector harpPos;
  
  Harpoon(float tempPX, float tempPY){
    harpPos = new PVector(tempPX, tempPY);
  }
  
  void display(){
    rectMode(CENTER);
    fill(150, 225, 35);
    rect (harpPos.x, harpPos.y -30, 25, 40);
  }
  
}
