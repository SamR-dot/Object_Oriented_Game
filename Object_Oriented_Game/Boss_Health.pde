class BossHealth {

  float frontValve = 0;
  float midValve = 0;
  float backValve = 0;
  float perlinUltra;
  float perlinFast;
  float perlinMed;
  float perlinSlow;

  void display() {
    //Perlin values, speeds up the further back a "Valve" is
    perlinUltra = perlinUltra + 0.075;
    perlinFast = perlinFast + 0.06;
    perlinMed = perlinMed + 0.045;
    perlinSlow = perlinSlow + 0.03;

    rectMode(CORNERS);
    fill(175, 105, 0);
    rect(410, 70, 490, 490);
    fill(0);
    rect(420, 80, 480, 480);
    //Death message (Win screen will go here)
    if (bossDead == true) {
      //println("ARGH, THATS IN THE TOP FIVE!");
    } else {
      //My goal was to create an almost water like health effect, had to look through old class notes on how noise worked for these
      //Back health valve
      fill(50, 0, 25);
      quad(420, map(noise(perlinSlow), 0, 1, 80, 95) + backValve, 480, map(noise(perlinMed), 0, 1, 80, 95) + backValve, 480, 480, 420, 480);
      //Middle health valve
      fill(115, 0, 50);
      quad(420, map(noise(perlinMed), 0, 1, 95, 110) + midValve, 480, map(noise(perlinFast), 0, 1, 95, 110) + midValve, 480, 480, 420, 480);
      //Front health valve
      fill(255, 60, 140);
      quad(420, map(noise(perlinFast), 0, 1, 110, 120) + frontValve, 480, map(noise(perlinUltra), 0, 1, 110, 120) + frontValve, 480, 480, 420, 480);
    }
  }

  void spinTheValve() {
    //Resets the bosses health
    frontValve = 0;
    midValve = 0;
    backValve = 0;
  }

  void damage() {
    //Lowers the bosses health in different increments
    frontValve = frontValve +40;
    midValve = midValve +40.4;
    backValve = backValve +41;
    //println(frontValve);
    if (frontValve >= 370) {
      bossDead = true;
    }
  }
}
