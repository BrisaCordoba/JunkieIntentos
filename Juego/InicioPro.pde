int nivel = 0; // 0 = menu, 1 = botellas, 2 = policia, 3 = jesus

PImage fisura;
PImage ciudadog;
PImage poli;
PImage jesus;
PImage vino;

ArrayList <Obstaculo> obstaculos;
ArrayList <Botella> listaBotellas;
ArrayList <PVector> recorridoPoli;
ArrayList <PVector> recorridoJesus;


boolean is_w = false;
boolean is_a = false;
boolean is_s = false;
boolean is_d = false;

float relacionWfondo=0, relacionHfondo=0;
boolean fin = false;
boolean gano = false;

Jugador jugador;
Fondo fondo;
Policia policia;
Jesus jesusim;
Botella botellas;

void setup() {
  fullScreen();
  //size(800,600);

  fisura = loadImage("fisura.png");
  vino = loadImage("vino.png");
  ciudadog = loadImage("ciudadog.jpg");
  poli = loadImage("poli.png");
  jesus = loadImage("jesus.png");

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

  // println(relacionWfondo, relacionHfondo);
  ciudadog.resize(width, height);

  obstaculos = new ArrayList<Obstaculo>();
  Crearmapadeobstaculos();
  crearBotellas();
}


void draw() {
  // println(mouseX, mouseY);
  background(255);
  fondo.mostrar();

  if (nivel == 0) {
    noStroke();
    fill(0, 170);
    rect(0, 0, width, height);

    fill(255);
    textSize(90);
    text("MENU", width / 2, height * 0.30);

    if (mouseX > width / 2 - 150 && mouseX < width / 2 + 150 &&
      mouseY > height * 0.55 && mouseY < height * 0.55 + 90) {
      fill(255, 200, 0);
    } else {
      fill(255);
    }
    stroke(0);
    strokeWeight(4);
    rect(width / 2 - 150, height * 0.55, 300, 90, 15);

    fill(0);
    noStroke();
    textSize(48);
    text("JUGAR", width / 2, height * 0.55 + 45);

    strokeWeight(1);
    return;
  }
  if (fin || gano) {
    textSize(120);
    if (fin) {
      fill(255, 0, 0);
      text("atrapadaa", width / 5 * relacionWfondo, height * 0.10 * relacionHfondo);
    } else {
      fill(0, 255, 0);
      text("gano", width / 5 * relacionWfondo, height * 0.10 * relacionHfondo);
    }

    stroke(0);
    strokeWeight(4);
    if (mouseX > width / 2 - 200 && mouseX < width / 2 + 200 &&
      mouseY > height * 0.40 && mouseY < height * 0.40 + 90) {
      fill(255, 200, 0);
    } else {
      fill(255);
    }
    rect(width / 2 - 200, height * 0.40, 400, 90, 15);

    if (mouseX > width / 2 - 200 && mouseX < width / 2 + 200 &&
      mouseY > height * 0.40 + 120 && mouseY < height * 0.40 + 210) {
      fill(255, 200, 0);
    } else {
      fill(255);
    }
    rect(width / 2 - 200, height * 0.40 + 120, 400, 90, 15);

    fill(0);
    noStroke();
    textSize(40);
    text("REINICIAR", width / 2, height * 0.40 + 45);
    text("VOLVER AL MENU", width / 2, height * 0.40 + 165);

    strokeWeight(1);
    return;
  }

  jugador.actualizar();

  boolean JugadorChoca = false;
  for (Obstaculo o : obstaculos) {
    JugadorChoca = jugador.colisionaObs(o)||JugadorChoca;
    if ( jugador.colisionaObs(o)) o.c= color(0);
  }
  if (JugadorChoca) jugador.pos.sub(jugador.vel);
  jugador.mostrar(JugadorChoca);

  if (nivel == 2) {
    policia.actualizar();
    policia.mostrar();
    if (policia.atrapaJugador()) {
      fin = true;
    }
  }

  // jesus aparece solo en el nivel 3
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
    if (nivel == 3) {
      gano = true; // termino el ultimo nivel
    } else {
      nivel = nivel + 1; // pasa al siguiente nivel
      jugador = new Jugador();
      jesusim = new Jesus();
      jesusim.ultimoTP = millis();
      crearBotellas();
    }
  }

  fill(255);
  textSize(30);
  text("Nivel " + nivel, 20, 40);
}
void mousePressed() {

  if (nivel == 0) {
    if (mouseX > width / 2 - 150 && mouseX < width / 2 + 150 &&
      mouseY > height * 0.55 && mouseY < height * 0.55 + 90) {
      nivel = 1;
      jesusim.ultimoTP = millis();
    }
  }

  else if (fin || gano) {

     if (mouseX > width / 2 - 200 && mouseX < width / 2 + 200 &&
      mouseY > height * 0.40 && mouseY < height * 0.40 + 90) {
      if (gano) nivel = 1;   // <-- linea nueva
      fin = false;
      gano = false;
      jugador = new Jugador();
      policia = new Policia();
      jesusim = new Jesus();
      jesusim.ultimoTP = millis();
      crearBotellas();
    }
    if (mouseX > width / 2 - 200 && mouseX < width / 2 + 200 &&
      mouseY > height * 0.40 + 120 && mouseY < height * 0.40 + 210) {
      fin = false;
      gano = false;
      jugador = new Jugador();
      policia = new Policia();
      jesusim = new Jesus();
      jesusim.ultimoTP = millis();
      crearBotellas();
      nivel = 0;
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
void   Crearmapadeobstaculos() {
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

  // obstaculos.add(new Obstaculo(179, 507, 244, 727));
  obstaculos.add(new Obstaculo(183, 487, 252, 714));
  obstaculos.add(new Obstaculo(291, 487, 363, 714));
  obstaculos.add(new Obstaculo(465, 487, 670, 714));
  obstaculos.add(new Obstaculo(774, 487, 840, 714));
  obstaculos.add(new Obstaculo(878, 487, 945, 714));
  obstaculos.add(new Obstaculo(1046, 487, 1135, 714));
  // obstaculos.add(new Obstaculo(1042, 508, 1090, 725));

  obstaculos.add(new Obstaculo(0, 819, 84, 927));
  obstaculos.add(new Obstaculo(185, 819, 363, 927));
  obstaculos.add(new Obstaculo(465, 819, 670, 927));
  obstaculos.add(new Obstaculo(773, 819, 946, 927));
  obstaculos.add(new Obstaculo(1046, 819, 1135, 927));
}
