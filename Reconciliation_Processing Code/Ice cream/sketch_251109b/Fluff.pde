class Fluff {
  PVector pos;
  PVector vel;
  float size;
  float noiseOffsetX, noiseOffsetY;
  color c;
  
  Fluff() {
    pos = randomPointInCircle(center, radius);
    vel = new PVector(0,0);
    noiseOffsetX = random(1000);
    noiseOffsetY = random(2000);
    updateSizeAndColor();
  }
  
  void update() {
    vel.x = map(noise(noiseOffsetX), 0, 1, -0.5, 0.5); //Perlin Noise
    vel.y = map(noise(noiseOffsetY), 0, 1, -0.5, 0.5);
    pos.add(vel);
    
    float maxDist = radius + expandFactor;
    maxDist = max(0, maxDist); // fix bug: negative width
    
    // Keep particles within valid range
    if (PVector.dist(pos, center) > maxDist) {
      pos = randomPointInCircle(center, maxDist);
      updateSizeAndColor();
    }
    
    noiseOffsetX += 0.005;
    noiseOffsetY += 0.005;
  }
  
  void display() {
    stroke(c);
    strokeWeight(size);
    point(pos.x, pos.y);
  }
  
  void updateSizeAndColor() {
    float yRel = (pos.y - (center.y - radius)) / (radius*2); 
    size = map(yRel, 0, 1, random(2,5), random(1,3));
    
    if (yRel < 0.33) {
      c = color(random(240,255), random(180,220), random(200,230), 180); 
    } else if (yRel < 0.66) {
      c = color(random(240,255), random(240,255), random(180,220), 180); 
    } else {
      c = color(random(250,255), random(210,230), random(150,180), 150); 
    }
  }
}
