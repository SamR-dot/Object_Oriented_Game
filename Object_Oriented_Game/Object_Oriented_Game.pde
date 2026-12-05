//Welcome to the colour palet section, everything WILL be consistent
color skyline = color(165, 125, 255);

//Class section
Character c;
Platform p; 

//Int section
int backGradientTimer = 0;

PVector platPos;

//Boolean section
boolean goLeft;
boolean goRight;
boolean jump;

void setup() {
  size(400, 800);
  c = new Character(200, 500, 2, 0, 0, 0, 0.2, 0);
  p = new Platform(200, 600);
}

void draw() {
  background(0);
  //For statement cause the background to become a dusk gradient
  rectMode(CORNERS);
  for (int i = 0; i < height; i = i + 100) {
    fill(skyline);
    noStroke();
    rect(0, i, width, i+100); //Prints the rectangle
    skyline = skyline - 25; //Changes the rectangles colour for each itteration
    backGradientTimer++;
    //The if statement is here so it can be reset back to it's point of origin (And so we don't get hit with a flashbang)
    if (backGradientTimer == 8) {
      skyline = color(165, 125, 255);
      backGradientTimer = 0;
    }
  }
  
  //Character class
  c.display(); //Creates a player character (See Character Class)
  c.movement(); //Gives player character movement (See Character Class)
  
  p.display();
}

void keyPressed() {
  //Allows both keys to be held down without movement getting screwy
  //If a or left arrow is pressed, character will go left
  if (key == 'a' || keyCode == LEFT) {
    goLeft = true;
  }
  //If d or right arrow is pressed, character will go right
  if (key == 'd' || keyCode == RIGHT) {
    goRight = true;
  }
  //If spacebar is pressed, character will jump
  if (key == ' ') {
    jump = true;
  }
}

void keyReleased() {
  //Once one key is released, the other will keep going
  if (key == 'a' || keyCode == LEFT) {
    goLeft = false;
  }
  if (key == 'd' || keyCode == RIGHT) {
    goRight = false;
  }
  //Gravity will kick back in
  if (key == ' ') {
    jump = false;
  }
}
