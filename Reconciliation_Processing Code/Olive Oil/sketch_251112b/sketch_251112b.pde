int w = 800;
int h = 800;
float noiseScale = 0.001; // Oil texture 
float time = 0;

void setup() {
  size(800, 800);
  noStroke();
  pixelDensity(1);
  background(0);
}

void draw() {
  loadPixels();
  time += 0.01; // flow speed

  for (int x = 0; x < w; x++) {
    for (int y = 0; y < h; y++) {
      // Perlin noise generation oil flow
      float n = noise(x * noiseScale, y * noiseScale + time, time);

      // color (black + yellow)
      float r = lerp(0, 255, n); 
      float g = lerp(0, 200, n);
      float b = lerp(0, 50, n);

      pixels[y * w + x] = color(r, g, b, 220);
    }
  }

  updatePixels();
}
