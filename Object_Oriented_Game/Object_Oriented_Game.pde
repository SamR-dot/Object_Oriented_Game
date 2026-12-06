//Welcome to the colour palet section, everything WILL be consistent
color skyline = color(165, 125, 255);

//Class section
Boss b;
BossBomb bb;
BossHand bh;
Character c;
DeathScreen ds;
Platform[] p;
//Player Health has been changed from an array to an array list because it allows the objects to be removed easier
ArrayList<PlayerHealth> playerHealth;

float playerMemoryY;
float playerMemoryX;
float attackGen;
float healthSidestep;
int healthCount;

//Timers
int backGradientTimer = 0;
float attackTimer;
float damageTimer;

//Pieces need to make the platforms Arrays
float[] platformMemoryX;
float[] platformMemoryY;

//Boolean section
boolean goLeft;
boolean goRight;
boolean jump;
boolean attackHandOn;
boolean attackBombOn;
boolean damageCooldown;
boolean playerDead;

void setup() {
  size(500, 800);
  b = new Boss();
  bb = new BossBomb(0, 0, 0, 0, 0, 0);
  bh = new BossHand(330, 100, 0, 0);
  c = new Character(200, 500, 2, 0, 0, 0, 0.2, 0);
  ds = new DeathScreen();
  p = new Platform[12];
  playerHealth = new ArrayList<PlayerHealth>();
  platformMemoryX = new float[12];
  platformMemoryY = new float[12];
  //Creates the locations for the platforms, and stores them as arrays so they can be used for the character
  for (int i = 0; i < p.length; i++) {
    platformMemoryX[i] = random(50, 350);
    platformMemoryY[i] = random(200, 800);
  }
  //Inputs the locations for each platform
  for (int i = 0; i < p.length; i++) {
    p[i] = new Platform(platformMemoryX[i], platformMemoryY[i]);
  }
  //Initialize the health for player, and moves them over a bit so they don't overlap via healthSidestep
  for (int i = 0; i < 4; i++) {
    playerHealth.add(new PlayerHealth(420 + healthSidestep, 30));
    healthSidestep = healthSidestep + 20;
    healthCount = i;
  }
}

void draw() {
  if (playerDead == true) {
    ds.display();
  } else {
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

    //Damage cooldown trigger/counter
    if (damageCooldown == true) {
      damageTimer++;
      if (damageTimer >= 100) {
        //Resets the timer after it's been triggered
        damageTimer = 0;
        damageCooldown = false;
      }
    }


    //Boss class
    b.display();
    b.attack();

    //Character class
    c.display(); //Creates a player character (See Character Class)
    c.movement(); //Gives player character movement (See Character Class)

    //Platform class
    for (int i = 0; i < p.length; i++) {
      p[i].display();
    }
    
    //BossBomb class
    bb.handDisplay();
    bb.bombObject();
    
    //BossHand class
    bh.display();
    bh.attack();

    //PlayerHealth class
    rectMode(CORNERS);
    fill(50);
    rect(400, 0, 500, 800);
    //Displays all health pieces
    for (PlayerHealth ph : playerHealth) {
      ph.display();
    }
    //Checking for players death
    ds.death();
  }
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
  //Temp button to check if boss hand attack works
  if (key == 'k') {
    println("Attack Dammit");
    attackHandOn = !attackHandOn;
  }
  //Temp button to check if boss bomb attack works
  if (key == 'l') {
    println("Attack Dammit 2");
    attackBombOn = !attackBombOn;
  }
  //Temp button that removes player health
  if (key == 'o') {
    println("Hurts");
    playerHealth.remove(0);
    healthCount--;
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
