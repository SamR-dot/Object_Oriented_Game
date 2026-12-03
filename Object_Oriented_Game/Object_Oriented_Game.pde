
//Welcome to the colour palet section, everything WILL be consistent
color skyline = color(165, 125, 255);

int test = 0;


void setup(){
  size(400, 800);
  rectMode(CORNERS);
}

void draw(){
  background(0);
  for(int i = 0; i < height; i = i + 100){
    fill(skyline);
    noStroke();
    rect(0, i, width, i+100);
    skyline = skyline - 25;
    test++;
    if (test == 8){
      skyline = color(165, 125, 255);
      test = 0;
    }
  }
}
