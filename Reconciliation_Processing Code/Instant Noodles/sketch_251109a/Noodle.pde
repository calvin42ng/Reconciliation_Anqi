class Noodle {
  ArrayList<PVector> pts;
  float angleOff;
  float speed;
  float noiseSeed;
  float jitter;   // shaking
  float w;        // width
  int maxLen;     // length
  color baseColor;
  float shinePhase; // control the shining 

  Noodle(float x, float y) {
    pts = new ArrayList<PVector>();
    maxLen = int(random(12, 25)); // length of noodles
    for (int i = 0; i < maxLen; i++) {
      pts.add(new PVector(x, y));
    }
    angleOff = random(1000);
    speed = random(1, 3);
    noiseSeed = random(1000);
    jitter = random(0.5, 1.0);
    w = random(5, 10);
    shinePhase = random(TWO_PI);

    // crystal colour palette
    float t = random(1);
    if (t < 0.33)      baseColor = color(255, 200, 100);
    else if (t < 0.66) baseColor = color(255, 150, 70);
    else               baseColor = color(240, 180, 120);
  }

  void update() {
    float angle = noise(noiseSeed + frameCount * 0.005) * TWO_PI * 2;
    PVector head = pts.get(0).copy();
    head.x += cos(angle) * speed;
    head.y += sin(angle) * speed;

    // using sin/cos replacing random() for performance improvement
    head.x += sin(frameCount * 0.1) * jitter;
    head.y += cos(frameCount * 0.1) * jitter;

    // looping the boundary
    if (head.x < 0) head.x = width;
    if (head.x > width) head.x = 0;
    if (head.y < 0) head.y = height;
    if (head.y > height) head.y = 0;

    pts.add(0, head);
    pts.remove(pts.size() - 1);
  }

  void display() {
    // dynamic shining
    float shine = map(sin(frameCount * 0.02 + shinePhase), -1, 1, 0.7, 1.2);
    color glow = color(
      red(baseColor) * shine,
      green(baseColor) * shine,
      blue(baseColor) * shine,
      200
    );

    // Luminous edge
    for (int layer = 2; layer >= 1; layer--) {  // 2 layers
      float alpha = map(layer, 1, 2, 200, 80);   // outer layers - alpha
      float sw = w * map(layer, 1, 2, 1.0, 2.0);
      stroke(red(glow), green(glow), blue(glow), alpha);
      strokeWeight(sw);
      noFill();
      beginShape();
      for (int i = 0; i < pts.size() - 1; i++) {
        PVector p1 = pts.get(i);
        PVector p2 = pts.get(i + 1);
        if (dist(p1.x, p1.y, p2.x, p2.y) < 80) { // Increase threshold and decrease endShape
          curveVertex(p1.x, p1.y);
        } else {
          endShape();
          beginShape();
        }
      }
      endShape();
    }
  }
}
