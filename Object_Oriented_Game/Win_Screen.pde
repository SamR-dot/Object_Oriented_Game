class WinScreen {
  void display() {
    //println("You win nerd");
    //Creates a white screen with instruction on what to do next
    rectMode(CORNERS);
    fill(255);
    rect(0, 0, width, height);
    fill(0);
    text("You've won! Press P to Respawn", width/2 -width/5, height/2);
    //Pressing P will respawn the player and reset the game
    if (key == 'p') {
      //println("YIPPEE");
      platformHarpoonCount =3;
      platformJumpPadCount =2;
      //If the player has leftover health, this will remove them based on how much you had at the time
      //Originally this was a bunch of if statements, until I remembered that while loops were a thing
      while (healthCount >= 0) {
        playerHealth.remove(0);
        healthCount--;
      }
      healthSidestep = 0;
      for (int i = 0; i < 4; i++) {
        playerHealth.add(new PlayerHealth(420 + healthSidestep, 30));
        healthSidestep = healthSidestep + 22;
        healthCount = i;
      }
      //Re-randomizes the platforms
      for (int i = 0; i < p.length; i++) {
        platformMemoryX[i] = random(50, 350);
        platformMemoryY[i] = random(200, 500);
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
      //When respawning player will always start on a platform
      c = new Character(platformMemoryX[0], platformMemoryY[0] -25, 2, 0, 0, 0, 0.2, 0);
      //Sets boss back to alive
      bossDead = false;

      //Boss can no longer fire off attacks instantly
      attackTimer = 0;
      attackBombOn = false;
      attackHandOn = false;
      //Player won't respawn with IFrames now
      damageTimer = 0;
      damageCooldown = false;
      //Gives control back to the player
      bossDead = false;
    }
  }
}
