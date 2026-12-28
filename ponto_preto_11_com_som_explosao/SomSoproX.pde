import processing.sound.*;

class SomSoproX {
  WhiteNoise sopro;
  Env env;
  LowPass filtro;

  float lastX = -1;
  float limiar = 6.0;  // sensibilidade ao movimento
  boolean somTocando = false;

  int framesMovendo = 0;
  int minimoFramesParaTocar = 4;

  SomSoproX(PApplet parent) {
    sopro = new WhiteNoise(parent);
    filtro = new LowPass(parent);
    filtro.process(sopro);
    env = new Env(parent);
  }

  void iniciar(float x) {
    lastX = x;
  }

  void update(float x) {
    float dx = abs(x - lastX);

    // Contagem de frames com movimento acima do limiar
    if (dx > limiar) {
      framesMovendo++;
    } else {
      framesMovendo = 0;
    }

    // Ativa som apenas se movimento for sustentado e som estiver liberado
    if (!somTocando && framesMovendo >= minimoFramesParaTocar) {
      sopro.play();
      env.play(sopro, 0.5, 0.02, 0.3, 1.2);
      somTocando = true;
      framesMovendo = 0;

      // Libera para novo som após término
      final int duracao = 1200;
      new Thread(() -> {
        try {
          Thread.sleep(duracao);
          somTocando = false;
        } catch (InterruptedException e) {
          println("Erro no timer do som.");
        }
      }).start();
    }

    lastX = x;

    filtro.freq(420);
    filtro.res(1.3);
  }
}
