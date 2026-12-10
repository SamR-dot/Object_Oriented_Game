//Hello, welcome to my Object Oriented Game; a boss battle!!!
//Controls: A/Right Arrow = Move right      D/Left Arrow = Move left
//          Spacebar = Jump                 W = Fires Harpoon when on them
//          P = Resets the game upon  a win or a loss

//Welcome to the colour palet section, everything WILL be consistent
color skyline = color(165, 125, 255);
color clouds = color(225, 220, 210);

//Class section
Boss b;
ArrayList<BossBomb> bossBomb;
BossHand bh;
BossHealth bheal;
Character c;
DeathScreen ds;
Harpoon[] h;
JumpPad[] jp;
Platform[] p;
//Player Health has been changed from an array to an array list because it allows the objects to be removed easier
ArrayList<PlayerHealth> playerHealth;
WinScreen ws;

//PImages so I can remeber them
PImage playerHeart;
PImage bomb;
PImage explostion;
PImage daBoss;
PImage openHandL;
PImage openHandR;
PImage fist;
PImage[] harpoonShot;
PImage[] pump;

//Remebers where the player is so other classes can reference it
float playerMemoryY;
float playerMemoryX;

//How the boss is able to choose what attack is used
float attackGen;

//Moves hearts over to the side so they don't overlap
float healthSidestep;

//Remembers how much health the player has so it can trigger death conditions
int healthCount;

//Base for what platforms the harpoons will spawn on: 3, 6, 9
int platformHarpoonCount = 3;
int harpoonCheck;

//Base for what platforms the jump pads will spawn on: 2, 5, 8
int platformJumpPadCount = 2;

//Timers
int backGradientTimer = 0;
float attackTimer;
float damageTimer;
float harpoonTimer = 300;
float jumpTimer = 5;
float wolfTimer;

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
boolean bossDead;
boolean isOnHarpoon;
boolean fireHarpoon = true;
boolean falling;

void setup() {
  size(500, 500);
  //Class/array setups
  b = new Boss();
  bossBomb = new ArrayList<BossBomb>();
  bh = new BossHand(330, 100, 0, 0);
  bheal = new BossHealth();
  ds = new DeathScreen();
  h = new Harpoon[3];
  jp = new JumpPad[3];
  p = new Platform[12];
  playerHealth = new ArrayList<PlayerHealth>();
  ws = new WinScreen();
  platformMemoryX = new float[12];
  platformMemoryY = new float[12];

  //PImage Initializing
  playerHeart = loadImage("PlayerHeart.png");
  bomb = loadImage("Bomb.png");
  explostion = loadImage("Explostion.png");
  daBoss = loadImage("DaBoss.png");
  openHandL = loadImage("HandOpenL.png");
  openHandR = loadImage("HandOpenR.png");
  fist = loadImage("Fist.png");

  harpoonShot = new PImage[2];
  pump = new PImage[4];

  for (int i = 0; i < harpoonShot.length; i++) {
    harpoonShot[i] = loadImage("Harpoon" + (i + 1) + ".png");
  }
  for (int i = 0; i < pump.length; i++) {
    pump[i] = loadImage("Pump" + (i + 1) + ".png");
  }

  //Initialize bombs
  for (int i = 0; i < 12; i++) {
    bossBomb.add(new BossBomb(random(10, 390), random(10, 175), random(6, 10)));
  }

  //Creates the locations for the platforms, and stores them as arrays so they can be used for the character
  for (int i = 0; i < p.length; i++) {
    platformMemoryX[i] = random(50, 350);
    platformMemoryY[i] = random(250, 500);
  }
  //Inputs the locations for each platform
  for (int i = 0; i < p.length; i++) {
    p[i] = new Platform(platformMemoryX[i], platformMemoryY[i]);
  }
  //Inputs the locations for each harpoon
  for (int i = 0; i < h.length; i++) {
    h[i] = new Harpoon(platformMemoryX[platformHarpoonCount], platformMemoryY[platformHarpoonCount]);
    platformHarpoonCount = platformHarpoonCount + 3;
  }
  //Inputs the locations for each jump pad
  for (int i = 0; i < jp.length; i++) {
    jp[i] = new JumpPad(platformMemoryX[platformJumpPadCount], platformMemoryY[platformJumpPadCount]);
    platformJumpPadCount = platformJumpPadCount + 3;
  }
  //Player will always spawn on a platform
  c = new Character(platformMemoryX[0], platformMemoryY[0] -25, 3, 0, 0, 0, 0.2, 0);
  //Initialize the health for player, and moves them over a bit so they don't overlap via healthSidestep
  for (int i = 0; i < 4; i++) {
    playerHealth.add(new PlayerHealth(420 + healthSidestep, 30));
    healthSidestep = healthSidestep + 22;
    healthCount = i;
  }
}

void draw() {
  //Checks if the player is dead
  if (playerDead == true) {
    ds.display();
    bheal.spinTheValve();
    //Checks if the player has killed the boss
  } else if (bossDead == true) {
    ws.display();
    bheal.spinTheValve();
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
      if (backGradientTimer == 5) {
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

    //Harpoon class
    for (int i = 0; i < h.length; i++) {
      h[i].display();
      h[harpoonCheck].cooldown();
    }

    //JumpPad class
    for (int i = 0; i < jp.length; i++) {
      jp[i].display();
    }

    //Character class
    c.display(); //Creates a player character (See Character Class)
    c.movement(); //Gives player character movement (See Character Class)

    //Platform class
    for (int i = 0; i < p.length; i++) {
      p[i].display();
    }

    //BossBomb class
    for (BossBomb bb : bossBomb) {
      bb.handDisplay();
      bb.bombObject();
    }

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

    //Boss Healthbar class
    bheal.display();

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
  if (key == ' ' && jumpTimer >= 5) {
    jump = true;
  }
  //Temp button to check if boss hand attack works
  if (key == 'w' && harpoonTimer >= 300 && isOnHarpoon == true) {
    //println("Pain to You");
    bheal.damage();
    harpoonTimer = 0;
    fireHarpoon = false;
  }
  
  ////////////////////////DEV KEYS; ONLY USE IF TESTING//////////////////////////////////////////////
  
  //Temp button to check if boss hand attack works
  //if (key == 'k') {
  //  println("Attack Dammit");
  //  attackHandOn = !attackHandOn;
  //}
  //Temp button to check if boss bomb attack works
  //if (key == 'l') {
  //  println("Attack Dammit 2");
  //  attackBombOn = !attackBombOn;
  //}
  //Temp button that removes player health
  //if (key == 'o') {
  //  println("Hurts");
  //  playerHealth.remove(0);
  //  healthCount--;
  //}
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
