class Policia {
  PVector pos, vel;
  float ancho = 70 * relacionWfondo;
  float alto = 75 * relacionHfondo;
  float vx = 3.5;
  float velPer = 5.5; // velocidad cuando persigue

  float radarX = 500 * relacionWfondo; // alcance del radar
  float radarY = 500 * relacionHfondo;
  int indice = 0; // num del punto del recorrido

  boolean esquivando = false; // verdadero cuando esta rodeando un obstaculo
  float origX = 0; // hacia donde queria ir antes de chocar
  float origY = 0;
  int tiempoEsquive = 0;

  Policia() {
    pos = new PVector(1000 * relacionWfondo, 790 * relacionHfondo);
    vel = new PVector(0, 0);
  }


  void actualizar() {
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
      PVector destino = recorridoPoli.get(indice); // toma el punto actual de recorrido
      objetivoX = destino.x;
      objetivoY = destino.y;
      vx = 3.5; // vuelve a la velocidad normal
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

    //    pos.add(vel);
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
          if (indice >= recorridoPoli.size()) {
            indice = 0;
          }
        }
      }

      // avanza y si choca retrocede y empieza a esquivar
  //    pos.add(vel);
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
  // true si el policia esta tocando algun obstaculo
  boolean chocaObstaculo() {
    float pIzq = pos.x - ancho/3; // un poco mas chico que la imagen para que entre por las calles
    float pDer = pos.x + ancho/3;
    float pArr = pos.y - alto/3;
    float pAba = pos.y + alto/3;

    for (Obstaculo o : obstaculos) {
      if (pDer > o.posInicial.x &&
        pIzq < o.posInicial.x + o.ancho &&
        pAba > o.posInicial.y &&
        pArr < o.posInicial.y + o.alto) {
        return true;
      }
    }
    return false;
  }

  // revisa varios puntos en la linea entre el policia y el jugador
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
    image(poli, pos.x - ancho/2, pos.y - alto/2, ancho, alto);
  }
}
