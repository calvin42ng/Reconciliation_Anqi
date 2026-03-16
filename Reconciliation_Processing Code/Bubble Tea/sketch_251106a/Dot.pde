class Dot {
  PVector pos;
  PVector vel;
  float baseR;
  float t;      
  float speed;   
  float driftAmp; 

  Dot(float x_, float y_, float r_) {
    pos = new PVector(x_, y_);
    vel = PVector.random2D().mult(random(0.1, 0.5));
    baseR = r_;
    t = random(TWO_PI);
    speed = random(0.01, 0.03);
    driftAmp = random(0.2, 0.8);
  }

  void update() {

    t += speed;
    
    float angle = noise(pos.x * 0.005, pos.y * 0.005, frameCount * 0.003) * TWO_PI * 2;
    PVector dir = PVector.fromAngle(angle);
    dir.mult(driftAmp * 0.3);
    vel.add(dir);
    vel.limit(driftAmp);
    pos.add(vel);

    // surrounding rings
    if (pos.x < 0) pos.x = width;
    if (pos.x > width) pos.x = 0;
    if (pos.y < 0) pos.y = height;
    if (pos.y > height) pos.y = 0;
  }

  void display() {
    float pulse = (sin(t) * 0.5 + 0.5);   // 0~1 breathing
    float r = baseR * (0.7 + pulse * 0.5);
    float alpha = 120 + 135 * pulse;

    noStroke();
    // soft ring
    fill(255, 255, 255, alpha * 0.3);
    ellipse(pos.x, pos.y, r * 2.2, r * 2.2);
    // main ring
    fill(230, 245, 255, alpha);
    ellipse(pos.x, pos.y, r, r);
  }
}
