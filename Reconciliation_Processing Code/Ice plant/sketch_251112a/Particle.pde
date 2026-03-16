class Particle {
  PVector pos, vel;
  float r, speed, noiseOffset;

  Particle() {
    float a0 = random(TWO_PI);
    float radius0 = random(width*0.4, width*0.8);
    pos = new PVector(width/2 + cos(a0)*radius0, height/2 + sin(a0)*radius0);
    vel = new PVector();
    r = random(3, 6);
    speed = random(0.5, 2);
    noiseOffset = random(1000);
  }

  void update() {
    // towards the center
    PVector dir = PVector.sub(center, pos);
    float d = dir.mag();
    if (d != 0) dir.normalize();

    // Noise
    float noiseAng = noise(pos.x*0.002, pos.y*0.002, frameCount*0.002 + noiseOffset) * TWO_PI * 2;
    PVector noiseVec = new PVector(cos(noiseAng), sin(noiseAng));
    dir.add(PVector.mult(noiseVec, 0.3));

    float speedFactor = map(d, 0, width/2, 0.05, 1);
    PVector target = PVector.mult(dir, speed * speedFactor);
    vel.lerp(target, 0.05);
    pos.add(vel);

    // Regenerate from the center to the outer ring
    if (d < 10) {
      float a2 = random(TWO_PI);
      float r2 = random(width*0.4, width*0.8);
      pos.set(width/2 + cos(a2)*r2, height/2 + sin(a2)*r2);
      vel.set(0, 0);
    }
  }

  void display() {
    float distToCenter = dist(pos.x, pos.y, center.x, center.y);
    float alpha = map(distToCenter, 0, width/2, 200, 50);
    noStroke();
    // green color
    fill(60, 180, 90, alpha);
    ellipse(pos.x, pos.y, r, r);
  }
}
