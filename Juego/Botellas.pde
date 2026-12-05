class Botella {
  float alto;
  float ancho;
  PVector pos;
  boolean recolectada = false;
  boolean gano = false;

  float left;
  float right;
  float high;
  float low;

  Botella() {
    alto = 40 * relacionHfondo;
    ancho = 17 * relacionWfondo;
    pos = new PVector(random(0, width), random(0, height));
  }

  boolean Recolectar(Jugador j) {
   
if (recolectada) return false;
    

    left = pos.x - ancho/2;
    right = pos.x + ancho/2;
    high = pos.y - alto/2;
    low = pos.y + alto/2;


    float IMancho = 65 * relacionWfondo; 
    float IMalto = 60 * relacionHfondo;
    float rectoX = (IMancho - j.ancho) / 2; 
    float rectoY = (IMalto - j.alto) / 2;

    float margen = 0.7; 
    j.left = (j.pos.x - rectoX) + (IMancho * (1 - margen) / 2);
    j.right = j.pos.x - rectoX + IMancho - (IMancho * (1 - margen) / 2);
    j.arriba = (j.pos.y - rectoY) + (IMalto * (1 - margen) / 2);
    j.abajo = j.pos.y - rectoY + IMalto - (IMalto * (1 - margen) / 2);

    if ((right > j.left) &&
      (left < j.right) &&
      (low > j.arriba) &&
      (high < j.abajo)) {
      recolectada = true;
      return true;
    } else {
      return false;
    }
  }

  void mostrar() {
    if (!recolectada) {
      image(vino, pos.x - ancho/2, pos.y - alto/ 2, ancho, alto);
      noFill();
      noStroke();
      rect(pos.x - ancho/2, pos.y - alto/2, ancho, alto);
    }
  }
}
void crearBotellas() {
  listaBotellas = new ArrayList <Botella>();
  int cantidadBotellas = 25;
  for (int i = 0; i < cantidadBotellas; i++) {

    
    Botella b = new Botella();
    boolean ubicacion = false;

    for (int intento = 0; intento < 100; intento++) { //prueba 100 posiciones distintas oara ubicar las botellas
      if (!ubicacion) { //solo busca si todavia no encontro
        b.pos.set(random(b.ancho / 2, width - b.ancho / 2), random(b.alto / 2, height - b.alto / 2));
        boolean colision = false; //supone q no colisiona con nada

        float bIzq = b.pos.x - b.ancho/2; //calcula bordes
        float bDer = b.pos.x + b.ancho/2;
        float bArr = b.pos.y - b.alto /2;
        float bAba = b.pos.y + b.alto /2;

        for ( Obstaculo o : obstaculos) {
          if (bDer > o.posInicial.x &&
            bIzq < o.posInicial.x + o.ancho &&
            bAba > o.posInicial.y &&
            bArr < o.posInicial.y + o.alto) {
            colision = true;
          }
        }

        for (Botella bot : listaBotellas) { //recorre las botellas ya guardadas
          float botIzq = bot.pos.x - bot.ancho/2; //calcula bordes de la botella en pantalla
          float botDer = bot.pos.x + bot.ancho/2;
          float botArr = bot.pos.y - bot.alto/2;
          float botAba = bot.pos.y + bot.alto/2;

          if (bDer > botIzq && //comprueba si se superponen la nueva botella con la vieja
            bIzq < botDer &&
            bAba > botArr &&
            bArr < botAba) {
            colision = true; //la nuevo choca con otra ya existente
          }
        }
        if (!colision) { //si despues de revisar todas las posiciones no colisiona con nada
          ubicacion = true;//la posicion es valida
        }
      }
    }
    listaBotellas.add(b); //agrega labotella a la arraylist
  }
}
