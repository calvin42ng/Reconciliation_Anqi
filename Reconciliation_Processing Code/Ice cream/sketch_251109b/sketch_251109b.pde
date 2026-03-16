int numFluffs = 3000; // Total number of particles
Fluff[] fluffs;
PVector center; // center of ice-cream
float radius;
float expandFactor = 0; // Factor of expanding
float maxExpand = 1200; // maximum

void setup() {
  size(800, 800);
  smooth();
  center = new PVector(width/2, height/2);
  radius = 250;
  
  fluffs = new Fluff[numFluffs];
  for (int i = 0; i < numFluffs; i++) {
    fluffs[i] = new Fluff();
  }
  
  background(0);
}

void draw() {
  fill(0, 15);
  rect(0, 0, max(width,0), max(height,0)); //fix bug: negative width
  
  // control the expanding limit
  if (expandFactor < maxExpand) {
    expandFactor += 0.5; 
  }
  
  for (Fluff f : fluffs) {
    f.update();
    f.display();
  }
}

// generate random points within a circle
PVector randomPointInCircle(PVector c, float r) {
  r = max(0, r); // Prevent negative radius
  float angle = random(TWO_PI);
  float rad = sqrt(random(1)) * r; 
  return new PVector(c.x + cos(angle)*rad, c.y + sin(angle)*rad);
}
