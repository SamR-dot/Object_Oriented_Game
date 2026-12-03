
//Welcome to the colour palet section, everything WILL be consistent
color skyline = color(165, 125, 255);

int test = 0;


void setup(){
  size(400, 800);
  rectMode(CORNERS);
}

void draw(){
  background(0);
  //For statement cause the background to become a dusk gradient
  for(int i = 0; i < height; i = i + 100){
    fill(skyline);
    noStroke();
    rect(0, i, width, i+100); //Prints the rectangle
    skyline = skyline - 25; //Changes the rectangles colour for each itteration
    test++;
    //The if statement is here so it can be reset back to it's point of origin (And so we don't get hit with a flashbang)
    if (test == 8){
      skyline = color(165, 125, 255);
      test = 0;
    }
  }
}
