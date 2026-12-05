class Jesus {
  PVector pos, vel;
  float ancho = 60 * relacionWfondo;
  float alto = 75 * relacionHfondo;
  float vx = 5;
  float velPer = 7;
  float vy = 0;

  float radarX = 600 * relacionWfondo; // alcance del radar
  float radarY = 600 * relacionHfondo;
  int indice = 0; // num del punto del recorrido

  boolean esquivando = false; // verdadero cuando esta rodeando un obstaculo
  float origX = 0; // hacia donde queria ir antes de chocar
  float origY = 0;
  int tiempoEsquive = 0;

  int ultimoTP = 0;
  int tiempoTP = 4000;

  Jesus() {
    pos = new PVector(1000 * relacionWfondo, 120 * relacionHfondo);
    vel = new PVector(0, 0);
  }


  void actualizar() {
    if (millis() - ultimoTP >= tiempoTP) {
      float antX = pos.x;
      float antY = pos.y;
      float distTP = 380 * relacionWfondo;
      boolean listoTP = false;

      for (int i = 0; i < 50; i++) {
        if (!listoTP) {
          int lado = int(random(4));
          float pruebaX = jugador.pos.x;
          float pruebaY = jugador.pos.y;

          if (lado == 0) {
            pruebaX = jugador.pos.x + distTP;
            pruebaY = jugador.pos.y + random(-distTP, distTP);
          } else if (lado == 1) {
            pruebaX = jugador.pos.x - distTP;
            pruebaY = jugador.pos.y + random(-distTP, distTP);
          } else if (lado == 2) {
            pruebaX = jugador.pos.x + random(-distTP, distTP);
            pruebaY = jugador.pos.y + distTP;
          } else {
            pruebaX = jugador.pos.x + random(-distTP, distTP);
            pruebaY = jugador.pos.y - distTP;
          }

          if (pruebaX >= ancho/2 && pruebaX <= width - ancho/2 && pruebaY >= alto/2 && pruebaY <= height - alto/2) {
            pos.x = pruebaX;
            pos.y = pruebaY;
            if (!chocaObstaculo()) {
              esquivando = false;
              tiempoEsquive = 0;
              listoTP = true;
            } else {
              pos.x = antX;
              pos.y = antY;
            }
          }
        }
      }

 
      if (listoTP && listaParticulas != null) {
        for (int p = 0; p < 30; p++) {
        
          listaParticulas.add(new Particula(pos.x, pos.y, color(150, 150, 150))); 
        }
      }

      ultimoTP = millis();
    }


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

    boolean veX = false; // asume q el jugador no sta en el radar
    if (jugador.pos.x <= pos.x + radarX && jugador.pos.x >= pos.x - radarX) { // si esta dentro del limite izq o derecho
      veX = true; // lo ve
    }

    boolean veY = false;
    if (jugador.pos.y <= pos.y + radarY && jugador.pos.y >= pos.y - radarY) { // lo mismo en vertical
      veY = true;
    }

    boolean persecucion = false;
    if (veX && veY && !hayObstaculoEnMedio()) { // solo persigue si esta en el radar y no hay obstaculo
      persecucion = true;
    }

    float objetivoX;
    float objetivoY;
    if (persecucion) {
      objetivoX = jugador.pos.x;
      objetivoY = jugador.pos.y;
      vx = velPer;
    } else {
      PVector destino = recorridoJesus.get(indice); // toma el punto actual de recorrido
      objetivoX = destino.x;
      objetivoY = destino.y;
      vx = 5; 
    }


    if (esquivando) {
      tiempoEsquive = tiempoEsquive + 1;

      pos.x = pos.x + origX;
      pos.y = pos.y + origY;
      if (!chocaObstaculo()) {
        esquivando = false;
        vel.x = origX;
        vel.y = origY;
      } else {
        pos.x = pos.x - origX;
        pos.y = pos.y - origY;

        pos.add(vel);
        if (chocaObstaculo()) {
          pos.sub(vel);
          vel.x = -vel.x;
          vel.y = -vel.y;
        }
      }

      if (tiempoEsquive > 60) {
        esquivando = false;
      }
    } else {
      if (objetivoX > pos.x + vx) {
        vel.x = vx;
        vel.y = 0;
      } else if (objetivoX < pos.x - vx) {
        vel.x = -vx;
        vel.y = 0;
      } else if (objetivoY > pos.y + vx) {
        vel.x = 0;
        vel.y = vx;
      } else if (objetivoY < pos.y - vx) {
        vel.x = 0;
        vel.y = -vx;
      } else {
        vel.x = 0;
        vel.y = 0;
        if (!persecucion) { // si llego al punto pasa al siguiente
          indice = indice + 1;
          if (indice >= recorridoJesus.size()) {
            indice = 0;
          }
        }
      }

      // avanza y si choca retrocede y empieza a esquivar
     pos.add(vel);
      if (chocaObstaculo()) {
        pos.sub(vel);

        origX = vel.x; // se acuerda de hacia donde queria ir
        origY = vel.y;


        if (vel.x != 0) {
          vel.x = 0;
          if (objetivoY > pos.y) {
            vel.y = vx;
          } else {
            vel.y = -vx;
          }
        } else if (vel.y != 0) {
          vel.y = 0;
          if (objetivoX > pos.x) {
            vel.x = vx;
          } else {
            vel.x = -vx;
          }
        }

        esquivando = true;
        tiempoEsquive = 0;
      }
    }
  }

  boolean atrapaJugador() {
    float pIzq = pos.x - ancho/3; // mismo rectangulo chico que usa para los obstaculos
    float pDer = pos.x + ancho/3;
    float pArr = pos.y - alto/3;
    float pAba = pos.y + alto/3;

    // el jugador tiene su pos en la esquina de arriba a la izquierda
    if (pDer > jugador.pos.x &&
      pIzq < jugador.pos.x + jugador.ancho &&
      pAba > jugador.pos.y &&
      pArr < jugador.pos.y + jugador.alto) {
      return true;
    } else {
      return false;
    }
  }
  boolean chocaObstaculo() {
    float jIzq = pos.x - ancho/3; // un poco mas chico que la imagen para que entre por las calles
    float jDer = pos.x + ancho/3;
    float jArr = pos.y - alto/3;
    float jAba = pos.y + alto/3;

    for (Obstaculo o : obstaculos) {
      if (jDer > o.posInicial.x &&
        jIzq < o.posInicial.x + o.ancho &&
        jAba > o.posInicial.y &&
        jArr < o.posInicial.y + o.alto) {
        return true;
      }
    }
    return false;
  }


  boolean hayObstaculoEnMedio() {
    float jx = jugador.pos.x + jugador.ancho/2;
    float jy = jugador.pos.y + jugador.alto/2;

    for (int i = 1; i < 30; i++) {
      float x = pos.x + (jx - pos.x) * i / 30;
      float y = pos.y + (jy - pos.y) * i / 30;

      for (Obstaculo o : obstaculos) {
        if (x > o.posInicial.x &&
          x < o.posInicial.x + o.ancho &&
          y > o.posInicial.y &&
          y < o.posInicial.y + o.alto) {
          return true; // hay un obstaculo en el medio
        }
      }
    }
    return false;
  }

  void mostrar() {
    image(jesus, pos.x - ancho/2, pos.y - alto/ 2, ancho, alto);
  }
}

  void mostrar() {
    image(jesus, pos.x - ancho/2, pos.y - alto/ 2, ancho, alto);
  }
}
