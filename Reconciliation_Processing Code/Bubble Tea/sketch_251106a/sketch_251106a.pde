ArrayList<Particle> particles;
ArrayList<Dot> dots;
PGraphics trail;

void setup() {
  size(1000, 600);
  smooth(8);

  //background with trail
  trail = createGraphics(width, height);
  trail.beginDraw();
  trail.background(0);
  trail.endDraw();

  // initialise particles
  particles = new ArrayList<Particle>();
  for (int i = 0; i < 1200; i++) {
    particles.add(new Particle(random(width), random(height)));
  }

  // initialise dots
  dots = new ArrayList<Dot>();
  for (int i = 0; i < 40; i++) {
    dots.add(new Dot(random(width), random(height), random(8, 22)));
  }
}

void draw() {

  trail.beginDraw();
  trail.noStroke();
  trail.fill(0, 15); // alpha for the flowing length
  trail.rect(0, 0, width, height);

  // update particles
  for (Particle p : particles) {
    p.follow();
    p.update();
    p.edges();
    p.display(trail);
  }
  trail.endDraw();

  // display trail background
  image(trail, 0, 0);

  // update dots
  for (Dot d : dots) {
    d.update();
    d.display();
  }
}
