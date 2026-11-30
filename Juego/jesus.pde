class Jesus {
  PVector pos, vel;
  float ancho = 60 * relacionWfondo;
  float alto = 75 * relacionHfondo;
  float vx = 5;
  int vy = 0;

  Jesus() {
    pos = new PVector((width/2) * relacionWfondo, (height/2) * relacionHfondo);
    vel = new PVector(vx, vy);  //avanza en x, no se mueve en y
  }


  void actualizar() {
    if (pos.x >= width - ancho/2 && vel.y == 0) { //si la posicion de x es mayor a 800:
      vel.x = vy;
      vel.y =vx;
    } else if (pos.y >= height - ancho/2 && vel.x == 0) { //si la posicion de y es mayor a 600:
      vel.x = -vx;
      vel.y = vy;
    } else if (pos.x <= 0 + ancho/2 && vel.y == 0) { //si la posicion en x es menor a 0:
      vel.x = vy;
      vel.y = -vx;
    } else if (pos.y <= 0 + ancho/2 && vel.x == 0) {  //si la posicion de y es menor a 0:
      vel.x = vx;
      //vel.y = vy;
    }
  }
  
  void mostrar() {
    image(jesus, pos.x - ancho/2, pos.y - alto/ 2, ancho, alto);
    noFill();
    noStroke();
    rect(pos.x - ancho/2, pos.y - alto/2, ancho, alto); //(mitad del size en x, mitad del size en y, 80, 60);
    pos.add(vel);
  }
}
