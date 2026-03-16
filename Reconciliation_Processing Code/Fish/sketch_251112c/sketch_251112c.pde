int cols, rows;
int scl = 30;           // Scale spacing
float time = 0;
float waveSpeed = 0.015;
float noiseScale = 0.08; 
float shimmerNoiseSpeed = 0.5;
float shimmerIntensity = 100;

void setup() {
  size(800, 800);
  cols = width / scl + 1;
  rows = height / scl + 1;
  noStroke();
  colorMode(HSB, 255);
}

void draw() {
  background(0);
  time += waveSpeed;

  for (int y = 0; y < rows; y++) {
    for (int x = 0; x < cols; x++) {
      float px = x * scl + (y % 2) * scl * 0.5;
      float py = y * scl * 0.9;

      // basic wave
      float waveOffset = sin(time + x * 0.3 + y * 0.4) * 5;
      float angle = sin(time * 2 + x * 0.6 + y * 0.7) * 0.3;

      float n = noise(x * noiseScale, y * noiseScale, time * shimmerNoiseSpeed);
      float offset = (n - 0.5) * 10;
      float shimmer = noise(x * noiseScale + 5, y * noiseScale + 5, time * shimmerNoiseSpeed + 10);

      // hue changing
      float baseHue = map(sin(time + x * 0.2 + y * 0.3), -1, 1, 150, 200);
      // brightness changing
      float brightness = map(shimmer, 0, 1, 100, 255);
      // Perlin Noise for saturation
      float sat = map(n, 0, 1, 180, 255);
      float b = (brightness + sin(time + n * 5) * shimmerIntensity * 0.5);

      fill(baseHue, sat, b, 220);

      pushMatrix();
      translate(px + waveOffset + offset, py);
      rotate(angle * 0.5 + (n - 0.5) * 2);  //*0.5
      drawScale(scl * 0.9);
      popMatrix();
    }
  }
}

void drawScale(float size) {
  beginShape();
  for (float a = PI; a <= TWO_PI; a += 0.1) {
    float x = cos(a) * size * 0.5;
    float y = sin(a) * size * 0.4;
    vertex(x, y);
  }
  for (float a = TWO_PI; a >= PI; a -= 0.1) {
    float x = cos(a) * size * 0.45;
    float y = sin(a) * size * 0.25 - size * 0.3;
    vertex(x, y);
  }
  endShape(CLOSE);
}
