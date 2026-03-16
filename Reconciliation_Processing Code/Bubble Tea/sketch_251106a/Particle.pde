class Particle {
  PVector pos, vel, acc;
  float maxSpeed = 2.3;

  Particle(float x, float y) {
    pos = new PVector(x, y);
    vel = new PVector();
    acc = new PVector();
  }

  void follow() {
    float angle = noise(pos.x * 0.004, pos.y * 0.004, frameCount * 0.002) * TWO_PI * 3;
    PVector force = PVector.fromAngle(angle);
    force.mult(0.2);
    acc.add(force);
  }

  void update() {
    vel.add(acc);
    vel.limit(maxSpeed);
    pos.add(vel);
    acc.mult(0);
  }

  void edges() {
    if (pos.x < 0) pos.x = width;
    if (pos.x > width) pos.x = 0;
    if (pos.y < 0) pos.y = height;
    if (pos.y > height) pos.y = 0;
  }

  void display(PGraphics pg) {
    pg.noStroke();
    pg.fill(160, 210, 255, 150);
    pg.ellipse(pos.x, pos.y, 2, 2);
  }
}
