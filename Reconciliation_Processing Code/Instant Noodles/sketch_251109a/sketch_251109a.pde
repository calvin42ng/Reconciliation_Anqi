int numNoodles = 60;   // number of the noodles
Noodle[] noodles;

void setup() {
  size(800, 800);
  smooth(8);
  noodles = new Noodle[numNoodles];
  for (int i = 0; i < numNoodles; i++) {
    noodles[i] = new Noodle(random(width), random(height));
  }
}

void draw() {
  background(0, 25);
  for (Noodle n : noodles) {
    n.update();
    n.display();
  }
}
