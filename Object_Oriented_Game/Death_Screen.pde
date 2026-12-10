class DeathScreen {

  void display() {
    //println("Your dead nerd");
    //Creates a black screen with instruction on what to do next
    rectMode(CORNERS);
    fill(0);
    rect(0, 0, width, height);
    fill(255);
    text("You've died! Press P to Respawn", width/2 -width/5, height/2);
    //Pressing P will respawn the player and reset the game
    if (key == 'p') {
      //println("Hurts");
      platformHarpoonCount = 3;
      platformJumpPadCount = 2;
      for (int i = 0; i < 4; i++) {
        playerHealth.add(new PlayerHealth(420 + healthSidestep, 30));
        healthSidestep = healthSidestep + 22;
        healthCount = i;
      }
      //Re-randomizes the platforms
      for (int i = 0; i < p.length; i++) {
        platformMemoryX[i] = random(50, 350);
        platformMemoryY[i] = random(200, 800);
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
      playerDead = false;
    }
  }

  void death() {
    //Checks if player is dead
    if (healthCount == -1) {
      playerDead = true;
      //need to reset the healthSidestep so the health doesn't spawn outside of the frame
      healthSidestep = 0;
    }
  }
}
