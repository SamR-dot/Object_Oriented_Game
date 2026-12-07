class BossHealth {

  float test1 = 0;
  float test2 = 0;
  float test3 = 0;
  float perlinUltra;
  float perlinFast;
  float perlinMed;
  float perlinSlow;

  void display() {
    //Perlin values 
    perlinUltra = perlinUltra + 0.075;
    perlinFast = perlinFast + 0.06;
    perlinMed = perlinMed + 0.045;
    perlinSlow = perlinSlow + 0.03;

    rectMode(CORNERS);
    fill(175, 105, 0);
    rect(410, 70, 490, 790);
    fill(0);
    rect(420, 80, 480, 780);
    //My goal was to create an almost water like health effect
    //Back health juice
    fill(50, 0, 25);
    quad(420, map(noise(perlinSlow), 0, 1, 80, 95) + test3, 480, map(noise(perlinMed), 0, 1, 80, 95) + test3, 480, 780, 420, 780);
    //Middle health juice
    fill(115, 0, 50);
    quad(420, map(noise(perlinMed), 0, 1, 95, 110) + test2, 480, map(noise(perlinFast), 0, 1, 95, 110) + test2, 480, 780, 420, 780);
    //Front health juice
    fill(255, 60, 140);
    quad(420, map(noise(perlinFast), 0, 1, 110, 120) + test1, 480, map(noise(perlinUltra), 0, 1, 110, 120) + test1, 480, 780, 420, 780);
    test1 = test1 +1;
    test2 = test2 +1.015;
    test3 = test3 +1.04;
  }
}
