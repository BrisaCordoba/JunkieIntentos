import processing.sound.*;
SoundFile musicaFondo;


int nivel = 0; // 0 = menu, 1 = botellas, 2 = policia, 3 = jesus, 4 = reglas

PImage fisura;
PImage ciudadog;
PImage poli;
PImage jesus;
PImage vino;
PFont fuenteNegrita;
PImage cigarroImg;
PImage churroImg;
PImage carcelImg;
PImage cieloImg;

ArrayList <Obstaculo> obstaculos;
ArrayList <Botella> listaBotellas;
ArrayList <PVector> recorridoPoli;
ArrayList <PVector> recorridoJesus;
ArrayList<Particula> listaParticulas;


boolean is_w = false;
boolean is_a = false;
boolean is_s = false;
boolean is_d = false;

float relacionWfondo=0, relacionHfondo=0;
boolean fin = false;
boolean gano = false;
boolean nivelSuperado = false; // Bandera para cuando se completa un nivel

Jugador jugador;
Fondo fondo;
Policia policia;
Jesus jesusim;
Botella botellas;

void setup() {
  fullScreen();
  musicaFondo = new SoundFile(this, "villa.mp3");
  musicaFondo.loop();
  
  
  fuenteNegrita = createFont("Arial-Bold", 32);
  //size(800,600);

  fisura = loadImage("fisura.png");
  vino = loadImage("vino.png");
  ciudadog = loadImage("ciudadog.jpg");
  poli = loadImage("poli.png");
  jesus = loadImage("jesus.png");
  cigarroImg = loadImage("marlboro.png"); 
  churroImg = loadImage("faso.png"); 
  carcelImg = loadImage("carcel.png"); 
  cieloImg = loadImage("cielo.png"); 

  relacionWfondo =  float(width)/float(ciudadog.width);
  relacionHfondo =  float(height)/float(ciudadog.height);

  jugador = new Jugador();
  fondo = new Fondo();
  policia = new Policia();
  jesusim = new Jesus();
  botellas = new Botella();


  recorridoPoli = new ArrayList<PVector>();
  recorridoPoli.add(new PVector(135 * relacionWfondo, 100 * relacionHfondo));
  recorridoPoli.add(new PVector(415 * relacionWfondo, 100 * relacionHfondo));
  recorridoPoli.add(new PVector(415 * relacionWfondo, 445 * relacionHfondo));
  recorridoPoli.add(new PVector(720 * relacionWfondo, 445 * relacionHfondo));
  recorridoPoli.add(new PVector(720 * relacionWfondo, 100 * relacionHfondo));

  recorridoJesus = new ArrayList<PVector>();
  recorridoJesus.add(new PVector(725 * relacionWfondo, 120 * relacionHfondo));
  recorridoJesus.add(new PVector(725 * relacionWfondo, 460 * relacionHfondo));
  recorridoJesus.add(new PVector(415 * relacionWfondo, 460 * relacionHfondo));
  recorridoJesus.add(new PVector(415 * relacionWfondo, 780 * relacionHfondo));
  recorridoJesus.add(new PVector(130 * relacionWfondo, 780 * relacionHfondo));
  recorridoJesus.add(new PVector(135 * relacionWfondo, 105 * relacionHfondo));
  recorridoJesus.add(new PVector(1000 * relacionWfondo, 105 * relacionHfondo));
  recorridoJesus.add(new PVector(1000 * relacionWfondo, 780 * relacionHfondo));
  recorridoJesus.add(new PVector(725 * relacionWfondo, 780 * relacionHfondo));

  ciudadog.resize(width, height);
  
  listaParticulas = new ArrayList<Particula>();
  obstaculos = new ArrayList<Obstaculo>();
  Crearmapadeobstaculos();
  crearBotellas();
}


void draw() {
  background(255);
  fondo.mostrar();

  for (int i = listaParticulas.size() - 1; i >= 0; i--) {
    Particula p = listaParticulas.get(i);
    p.actualizar();
    p.mostrar();
    
    if (p.estaMuerta()) {
      listaParticulas.remove(i);
    }
  }

  if (nivel == 0) {
    noStroke();
    fill(0, 170);
    rect(0, 0, width, height);

    textAlign(CENTER, CENTER);

    fill(255);
    textSize(90);
    text("Bienvenido a Junkie", width / 2, height * 0.25);


    if (mouseX > width / 2 - 175 && mouseX < width / 2 + 175 &&
      mouseY > height * 0.45 && mouseY < height * 0.45 + 80) {
      fill(255, 200, 0);
    } else {
      fill(255);
    }
    stroke(0);
    strokeWeight(4);
    rect(width / 2 - 175, height * 0.45, 350, 80, 15);


    if (mouseX > width / 2 - 175 && mouseX < width / 2 + 175 &&
      mouseY > height * 0.60 && mouseY < height * 0.60 + 80) {
      fill(255, 200, 0);
    } else {
      fill(255);
    }
    rect(width / 2 - 175, height * 0.60, 350, 80, 15);

    fill(0);
    noStroke();
    textSize(35);
    text("Jugar", width / 2, height * 0.45 + 40);
    text("Reglas Del Juego", width / 2, height * 0.60 + 40);

    strokeWeight(1);
    return;
  }


  if (nivel == 4) {
    noStroke();
    fill(0, 200);
    rect(0, 0, width, height);

    textAlign(CENTER, CENTER);
    fill(255);
   
    textSize(60);
    text("Reglas del Juego", width / 2, height * 0.10);

    textSize(24);
    text("Vas a mover tu personaje con las teclas W, A,S ,D.\n\n Objetivo: Recolectar todas las botellas de la pantalla. \n\n Primer nivel: De pratica, solo recolecta las botellas. \n\n Segundo nivel: Recolecta todas las botellas, sin que te atrape el policia. \n\n Tercer nivel: No dejes que jesus te atrape, ojo que tiene sus trucos.", width / 2, height * 0.42);
    
    textSize(60);
    text("Suertee", width / 2, height * 0.65);
    
    stroke(0);
    strokeWeight(4);
    
    if (mouseX > width / 2 - 150 && mouseX < width / 2 + 150 &&
      mouseY > height * 0.75 && mouseY < height * 0.75 + 80) {
      fill(255, 200, 0);
    } else {
      fill(255);
    }
    rect(width / 2 - 150, height * 0.75, 300, 80, 15);

    fill(0);
    noStroke();
    textSize(35);
    text("Volver", width / 2, height * 0.75 + 40);

    strokeWeight(1);
    return;
  }

 
  if (nivelSuperado) {
    textAlign(CENTER, CENTER);
    float flotacionY = sin(frameCount * 0.1) * 15; 

    textSize(80);
    fill(255, 255, 255);
    if (nivel == 1) {
      text("¡Lo lograste fisurita!", width / 2, (height * 0.18) + flotacionY);
      text("Ahora escapa de la canaa", width / 2, (height * 0.50));
    } else if (nivel == 2) {
      text("¡Ganaste unos puchitos!", width / 2, (height * 0.18) + flotacionY);
      textSize(50);
      text("Ahora ganate unas sequitas", width / 2, (height * 0.30));
    } else if (nivel == 3) {
      text("¡Ganaste un porrito!", width / 2, (height * 0.18) + flotacionY);
    }


    float imgAnchoVic = 500 * relacionWfondo;
    float imgAltoVic = 500 * relacionHfondo;
    

    if (nivel == 2 && cigarroImg != null) {

      image(cigarroImg, width / 2 - imgAnchoVic / 2, (height / 2 - imgAltoVic / 2) + flotacionY, imgAnchoVic, imgAltoVic);
    } else if (nivel == 3 && churroImg != null) {
      image(churroImg, width / 2 - imgAnchoVic / 2, (height / 2 - imgAltoVic / 2) + flotacionY, imgAnchoVic, imgAltoVic);
    }
  
    stroke(0);
    strokeWeight(4);

    if (nivel < 3) {
   
      float anchoBoton = 360;
      float altoBoton = 80;
      float posYBotones = height * 0.75;
      
      float posXIzquierda = width / 2 - anchoBoton - 30; 
      float posXDerecha = width / 2 + 30;                

      if (mouseX > posXIzquierda && mouseX < posXIzquierda + anchoBoton &&
          mouseY > posYBotones && mouseY < posYBotones + altoBoton) {
        fill(255, 200, 0);
      } else {
        fill(255);
      }
      rect(posXIzquierda, posYBotones, anchoBoton, altoBoton, 15);

      if (mouseX > posXDerecha && mouseX < posXDerecha + anchoBoton &&
          mouseY > posYBotones && mouseY < posYBotones + altoBoton) {
        fill(255, 200, 0);
      } else {
        fill(255);
      }
      rect(posXDerecha, posYBotones, anchoBoton, altoBoton, 15);

      fill(0);
      noStroke();
      textSize(30);
      text("Siguiente Nivel", posXIzquierda + anchoBoton / 2, posYBotones + altoBoton / 2);
      text("Volver Al Menu", posXDerecha + anchoBoton / 2, posYBotones + altoBoton / 2);

    } else {
    
      float anchoBoton = 400;
      float altoBoton = 90;
      float posYBoton = height * 0.75;
      float posXCentro = width / 2 - anchoBoton / 2;

      if (mouseX > posXCentro && mouseX < posXCentro + anchoBoton &&
          mouseY > posYBoton && mouseY < posYBoton + altoBoton) {
        fill(255, 200, 0);
      } else {
        fill(255);
      }
      rect(posXCentro, posYBoton, anchoBoton, altoBoton, 15);

      fill(0);
      noStroke();
      textSize(35);
      text("Volver Al Menu", width / 2, posYBoton + altoBoton / 2);
    }

    strokeWeight(1);
    return;
  }


  if (fin) {
    textAlign(CENTER, CENTER);
  
    fill(255, 255, 255);
    
    if (nivel == 2) {
      textSize(80);
      text("Noo, te agarro la yutaaa", width / 2, height * 0.18);
    } else if (nivel == 3) {
      textSize(70);
      text("Te van a llevar por el camino del bien", width / 2, height * 0.18);
    } 


    float imgAnchoDer = 400 * relacionWfondo;
    float imgAltoDer = 300 * relacionHfondo;
    
    if (nivel == 2 && carcelImg != null) {
      image(carcelImg, width / 2 - imgAnchoDer / 2, height / 2 - imgAltoDer / 2, imgAnchoDer, imgAltoDer);
    } else if (nivel == 3 && cieloImg != null) {
      image(cieloImg, width / 2 - imgAnchoDer / 2, height / 2 - imgAltoDer / 2, imgAnchoDer, imgAltoDer);
    }


    stroke(0);
    strokeWeight(4);

    float anchoBoton = 360;
    float altoBoton = 80;
    float posYBotones = height * 0.75;
    
    float posXIzquierda = width / 2 - anchoBoton - 30; 
    float posXDerecha = width / 2 + 30;                


    if (mouseX > posXIzquierda && mouseX < posXIzquierda + anchoBoton &&
        mouseY > posYBotones && mouseY < posYBotones + altoBoton) {
      fill(255, 200, 0);
    } else {
      fill(255);
    }
    rect(posXIzquierda, posYBotones, anchoBoton, altoBoton, 15);


    if (mouseX > posXDerecha && mouseX < posXDerecha + anchoBoton &&
        mouseY > posYBotones && mouseY < posYBotones + altoBoton) {
      fill(255, 200, 0);
    } else {
      fill(255);
    }
    rect(posXDerecha, posYBotones, anchoBoton, altoBoton, 15);

    fill(0);
    noStroke();
    textSize(30);
    text("Reiniciar Nivel", posXIzquierda + anchoBoton / 2, posYBotones + altoBoton / 2);
    text("Volver Al Menu", posXDerecha + anchoBoton / 2, posYBotones + altoBoton / 2);

    strokeWeight(1);
    return;
  }

  jugador.actualizar();

  boolean JugadorChoca = false;
  for (Obstaculo o : obstaculos) {
    JugadorChoca = jugador.colisionaObs(o)||JugadorChoca;
  }
  if (JugadorChoca) jugador.pos.sub(jugador.vel);
  jugador.mostrar();

  if (nivel == 2) {
    policia.actualizar();
    policia.mostrar();
    if (policia.atrapaJugador()) {
      fin = true;
    }
  }


  if (nivel == 3) {
    jesusim.actualizar();
    jesusim.mostrar();
    if (jesusim.atrapaJugador()) {
      fin = true;
    }
  }

  for (Obstaculo o : obstaculos) {
    o.mostrar();
  }

  boolean todasRecolectadas = true;
  for (Botella b : listaBotellas) {
    b.mostrar();
    b.Recolectar(jugador);

    if (!b.recolectada) {
      todasRecolectadas = false;
    }
  }


  if (todasRecolectadas && listaBotellas.size() > 0) {
    nivelSuperado = true;
  }
 

  textFont(fuenteNegrita);
  fill(255);
  textSize(30);
  textAlign(LEFT, BASELINE);
  text("Nivel " + nivel, 20, 40);

  strokeWeight(1);
}

void mousePressed() {
  if (nivel == 0) {
  
    if (mouseX > width / 2 - 175 && mouseX < width / 2 + 175 &&
      mouseY > height * 0.45 && mouseY < height * 0.45 + 80) {
      nivel = 1;
      jesusim.ultimoTP = millis();
    }
    
   
    if (mouseX > width / 2 - 175 && mouseX < width / 2 + 175 &&
      mouseY > height * 0.60 && mouseY < height * 0.60 + 80) {
      nivel = 4;
    }
  }

  else if (nivel == 4) {
    // Clic en el botón "Volver" desde reglas
    if (mouseX > width / 2 - 150 && mouseX < width / 2 + 150 &&
      mouseY > height * 0.75 && mouseY < height * 0.75 + 80) {
      nivel = 0;
    }
  }

  else if (nivelSuperado) {
    if (nivel < 3) {
      float anchoBoton = 360;
      float altoBoton = 80;
      float posYBotones = height * 0.75;
      float posXIzquierda = width / 2 - anchoBoton - 30;
      float posXDerecha = width / 2 + 30;

  
      if (mouseX > posXIzquierda && mouseX < posXIzquierda + anchoBoton &&
          mouseY > posYBotones && mouseY < posYBotones + altoBoton) {
        nivelSuperado = false;
        nivel = nivel + 1;
        jugador = new Jugador();
        policia = new Policia();
        jesusim = new Jesus();
        jesusim.ultimoTP = millis();
        crearBotellas();
      }
      
    
      if (mouseX > posXDerecha && mouseX < posXDerecha + anchoBoton &&
          mouseY > posYBotones && mouseY < posYBotones + altoBoton) {
        nivelSuperado = false;
        nivel = 0;
        jugador = new Jugador();
        policia = new Policia();
        jesusim = new Jesus();
        jesusim.ultimoTP = millis();
        crearBotellas();
      }
    } else {
   
      float anchoBoton = 400;
      float altoBoton = 90;
      float posYBoton = height * 0.75;
      float posXCentro = width / 2 - anchoBoton / 2;

      if (mouseX > posXCentro && mouseX < posXCentro + anchoBoton &&
          mouseY > posYBoton && mouseY < posYBoton + altoBoton) {
        nivelSuperado = false;
        nivel = 0;
        jugador = new Jugador();
        policia = new Policia();
        jesusim = new Jesus();
        jesusim.ultimoTP = millis();
        crearBotellas();
      }
    }
  }

  else if (fin) {
    float anchoBoton = 360;
    float altoBoton = 80;
    float posYBotones = height * 0.75;
    float posXIzquierda = width / 2 - anchoBoton - 30;
    float posXDerecha = width / 2 + 30;

   
    if (mouseX > posXIzquierda && mouseX < posXIzquierda + anchoBoton &&
        mouseY > posYBotones && mouseY < posYBotones + altoBoton) {
      fin = false;
      jugador = new Jugador();
      policia = new Policia();
      jesusim = new Jesus();
      jesusim.ultimoTP = millis();
      crearBotellas();
    }
    

    if (mouseX > posXDerecha && mouseX < posXDerecha + anchoBoton &&
        mouseY > posYBotones && mouseY < posYBotones + altoBoton) {
      fin = false;
      nivel = 0;
      jugador = new Jugador();
      policia = new Policia();
      jesusim = new Jesus();
      jesusim.ultimoTP = millis();
      crearBotellas();
    }
  }
}

void keyPressed() {
  if (key == 'w' || key == 'W') is_w = true;
  if (key == 'a' || key == 'A') is_a = true;
  if (key == 's' || key == 'S') is_s = true;
  if (key == 'd' || key == 'D') is_d = true;
}

void keyReleased () {
  if (key == 'w' || key == 'W') is_w = false;
  if (key == 'a' || key == 'A') is_a = false;
  if (key == 's' || key == 'S') is_s = false;
  if (key == 'd' || key == 'D') is_d = false;
}

void Crearmapadeobstaculos() {
  obstaculos.add(new Obstaculo(0, 0, 89, 62));
  obstaculos.add(new Obstaculo(0, 138, 88, 415));
  obstaculos.add(new Obstaculo(0, 486, 90, 722));
  obstaculos.add(new Obstaculo(10, 818, 90, 818));

  obstaculos.add(new Obstaculo(183, 0, 364, 60));
  obstaculos.add(new Obstaculo(466, 0, 670, 60));
  obstaculos.add(new Obstaculo(773, 0, 946, 60));
  obstaculos.add(new Obstaculo(1046, 0, 1135, 60));

  obstaculos.add(new Obstaculo(184, 137, 251, 411));
  obstaculos.add(new Obstaculo(290, 137, 366, 411));
  obstaculos.add(new Obstaculo(465, 137, 671, 411));
  obstaculos.add(new Obstaculo(773, 139, 839, 408));
  obstaculos.add(new Obstaculo(870, 139, 946, 216));
  obstaculos.add(new Obstaculo(890, 216, 947, 408));
  obstaculos.add(new Obstaculo(1044, 137, 1135, 411));

  obstaculos.add(new Obstaculo(183, 487, 252, 714));
  obstaculos.add(new Obstaculo(291, 487, 363, 714));
  obstaculos.add(new Obstaculo(465, 487, 670, 714));
  obstaculos.add(new Obstaculo(774, 487, 840, 714));
  obstaculos.add(new Obstaculo(878, 487, 945, 714));
  obstaculos.add(new Obstaculo(1046, 487, 1135, 714));

  obstaculos.add(new Obstaculo(0, 819, 84, 927));
  obstaculos.add(new Obstaculo(185, 819, 363, 927));
  obstaculos.add(new Obstaculo(465, 819, 670, 927));
  obstaculos.add(new Obstaculo(773, 819, 946, 927));
  obstaculos.add(new Obstaculo(1046, 819, 1135, 927));
}
