class Particula {
  PVector pos;
  PVector vel;
  float vida;
  color col;
  
  Particula(float x, float y, color c) {
    pos = new PVector(x, y);
   
    vel = PVector.random2D().mult(random(2, 6));
    vida = 255; 
    col = c;
  }
  
  void actualizar() {
    pos.add(vel);
    vel.mult(0.92); 
    vida -= 10;     
  }
  
  void mostrar() {
    noStroke();
    
    fill(red(col), green(col), blue(col), vida);
    ellipse(pos.x, pos.y, 10, 10);
  }
  
  boolean estaMuerta() {
    return vida <= 0;
  }
}
