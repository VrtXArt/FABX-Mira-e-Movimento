import processing.sound.*;

class SomExplosao {
  WhiteNoise white;
  Reverb reverb;
  boolean tocando = false;

  SomExplosao(PApplet parent) {
    white = new WhiteNoise(parent);
    reverb = new Reverb(parent);
  }

  void iniciar() {
    if (!tocando) {
      white.amp(0.5);
      white.play();
      reverb.process(white);
      tocando = true;
    }
  }

  void parar() {
    if (tocando) {
      white.stop();
      tocando = false;
    }
  }
}
