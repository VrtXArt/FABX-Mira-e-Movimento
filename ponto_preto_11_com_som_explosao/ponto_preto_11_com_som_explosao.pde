// =========================
// IMPORTAÇÃO DE BIBLIOTECAS
// =========================

import processing.serial.*;

import boofcv.processing.*;
import boofcv.struct.image.*;
import georegression.struct.point.*;
import boofcv.alg.filter.binary.BinaryImageOps;
import boofcv.struct.ConnectRule;
import boofcv.alg.filter.binary.Contour;


// =========================
// SONS
// =========================

SomSoproX somSoproX;
SomSoproY somSoproY;
SomExplosao somExplosao;

boolean alvoAtingido = false;


// =========================
// IMAGEM E SHADERS
// =========================

PImage input;
PImage img;

PShader fisheyeShader;
PShader particlesShader;


// =========================
// DETECÇÃO DA BOLA
// =========================

GrayU8 gray, binary;

int minX, minY, maxX, maxY;
boolean ballDetected = false;


// =========================
// FLASH
// =========================

boolean flashActive = false;
int flashFrames = 0;
int maxFlashFrames = 5;


// =========================
// TEMPO
// =========================

float time = 0;


// =========================
// SENSOR
// =========================

Serial arduinoPort;

float targetX = 0, targetY = 0;
float currentX = 0, currentY = 0;


// =========================
// ESCALA RESPONSIVA
// =========================

float scaleFactor;
float offsetX, offsetY;


// =========================
// SETTINGS
// =========================

void settings() {
  size(900, 1200, P2D); // janela com borda
}


// =========================
// SETUP
// =========================

void setup() {

  noCursor();

  surface.setResizable(true);
  surface.setTitle("Lupa Interativa");

  // -------------------------
  // IMAGEM
  // -------------------------

  // To use your own painting, place it in the sketch data folder.
  // Replace the line below with: input = loadImage("my_painting.jpeg");
  input = loadImage("bola 2.jpeg");
  input.resize(720, 960);
  img = input;

  updateScale();


  // -------------------------
  // SERIAL
  // -------------------------

  String portName = Serial.list()[0];
  arduinoPort = new Serial(this, portName, 9600);
  arduinoPort.bufferUntil('\n');


  // -------------------------
  // BOOFCV
  // -------------------------

  SimpleGray<GrayU8> grayBoof = Boof.gray(input, ImageDataType.U8);
  gray = grayBoof.getImage();

  binary = new GrayU8(gray.width, gray.height);

  for (int y = 0; y < gray.height; y++) {
    for (int x = 0; x < gray.width; x++) {
      int value = gray.get(x, y);
      binary.set(x, y, value < 50 ? 1 : 0);
    }
  }

  java.util.List<Contour> contours =
    BinaryImageOps.contour(binary, ConnectRule.EIGHT, null);

  int maxArea = 0;

  for (Contour c : contours) {

    int curMinX = width, curMinY = height;
    int curMaxX = 0, curMaxY = 0;

    for (Point2D_I32 p : c.external) {
      if (p.x < curMinX) curMinX = p.x;
      if (p.y < curMinY) curMinY = p.y;
      if (p.x > curMaxX) curMaxX = p.x;
      if (p.y > curMaxY) curMaxY = p.y;
    }

    int w = curMaxX - curMinX;
    int h = curMaxY - curMinY;
    int area = w * h;

    float aspect = float(w) / float(h);

    if (area > maxArea && aspect > 0.75 && aspect < 1.25) {
      maxArea = area;
      minX = curMinX;
      minY = curMinY;
      maxX = curMaxX;
      maxY = curMaxY;
    }
  }

  ballDetected = maxArea > 0;


  // -------------------------
  // SHADERS
  // -------------------------

  fisheyeShader = loadShader("fisheye_ampliado.glsl");

  fisheyeShader.set("zoomStrength", 4.0);
  fisheyeShader.set("lensSize", 100.0);
  fisheyeShader.set("image", img);
  fisheyeShader.set("size", float(img.width), float(img.height));

  particlesShader = loadShader("particles.glsl", "particles.vert");
  particlesShader.set("resolution", float(width), float(height));


  // -------------------------
  // SONS
  // -------------------------

  somSoproX = new SomSoproX(this);
  somSoproX.iniciar(currentX);

  somSoproY = new SomSoproY(this);
  somSoproY.iniciar(currentY);

  somExplosao = new SomExplosao(this);
}


// =========================
// FUNÇÃO DE ESCALA
// =========================

void updateScale() {

  float scaleX = width / float(img.width);
  float scaleY = height / float(img.height);

  scaleFactor = min(scaleX, scaleY);

  offsetX = (width - img.width * scaleFactor) / 2;
  offsetY = (height - img.height * scaleFactor) / 2;
}


// =========================
// DRAW
// =========================

void draw() {

  background(128);

  updateScale();

  // -------------------------
  // SUAVIZAÇÃO
  // -------------------------

  currentX = lerp(currentX, targetX, 0.1);
  currentY = lerp(currentY, targetY, 0.1);

  somSoproX.update(currentX);
  somSoproY.update(currentY);


  // -------------------------
  // CONVERSÃO PARA IMAGEM
  // -------------------------

  float imgX = (currentX - offsetX) / scaleFactor;
  float imgY = (currentY - offsetY) / scaleFactor;

  imgX = constrain(imgX, 0, img.width);
  imgY = constrain(imgY, 0, img.height);


  // -------------------------
  // LUPA
  // -------------------------

  fisheyeShader.set("lensPos", imgX, imgY);

  shader(fisheyeShader);

  pushMatrix();
  translate(offsetX, offsetY);
  scale(scaleFactor);
  image(img, 0, 0);
  popMatrix();

  resetShader();


  // -------------------------
  // DETECÇÃO + RETÂNGULO
  // -------------------------

  if (ballDetected) {

    float screenMinX = offsetX + minX * scaleFactor;
    float screenMinY = offsetY + minY * scaleFactor;
    float screenW = (maxX - minX) * scaleFactor;
    float screenH = (maxY - minY) * scaleFactor;

    // azul (debug)
    noFill();
    stroke(0, 0, 255, 100);
    strokeWeight(2);
    rect(screenMinX, screenMinY, screenW, screenH);

    boolean overBall =
      imgX >= minX && imgX <= maxX &&
      imgY >= minY && imgY <= maxY;

    if (overBall) {

      // vermelho (acerto)
      stroke(255, 0, 0);
      strokeWeight(3);
      rect(screenMinX, screenMinY, screenW, screenH);

      println("ACERTOU!");

      if (!flashActive) {
        flashActive = true;
        flashFrames = maxFlashFrames;
      }

      time += 0.02;
      particlesShader.set("time", time);

      shader(particlesShader);
      rect(0, 0, width, height);
      resetShader();

      if (!alvoAtingido) {
        somExplosao.iniciar();
        alvoAtingido = true;
      }

    } else {
      alvoAtingido = false;
      somExplosao.parar();
    }
  }


  // -------------------------
  // FLASH
  // -------------------------

  if (flashActive) {

    fill(255, 255 * float(flashFrames) / maxFlashFrames);
    noStroke();
    rect(0, 0, width, height);

    flashFrames--;

    if (flashFrames <= 0) flashActive = false;
  }
}


// =========================
// SERIAL
// =========================

void serialEvent(Serial port) {

  String inData = port.readStringUntil('\n');

  if (inData != null) {

    String[] parts = trim(inData).split(",");

    if (parts.length == 2) {

      try {

        float s1 = float(parts[0]);
        float s2 = float(parts[1]);

        if (s1 > 5 && s1 < 40) {
          targetX = map(s1, 5, 40, 0, width);
        }

        if (s2 > 5 && s2 < 40) {
          targetY = map(s2, 5, 40, 0, height);
        }

      } catch (Exception e) {
        println("Erro: " + e.getMessage());
      }
    }
  }
}
