int numParticles =100;
Particle[] particles;
PVector center;

void setup() {
  size(800, 800, P2D);
  smooth(8);
  center = new PVector(width/2, height/2);
  particles = new Particle[numParticles];
  for (int i = 0; i < numParticles; i++) {
    particles[i] = new Particle();
  }
  background(0);
}

void draw() {
  noStroke();
  fill(0, 10);
  rect(0, 0, width, height); 
  for (Particle p : particles) {
    p.update();
    p.display();
  }
}
