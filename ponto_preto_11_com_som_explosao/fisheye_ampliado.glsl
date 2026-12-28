#ifdef GL_ES
precision mediump float;
precision mediump int;
#endif

// Imagem original
uniform sampler2D image;

// Tamanho da imagem (em pixels)
uniform vec2 size;

// Posição da lente (em pixels, enviada pelo Processing)
uniform vec2 lensPos;

// Raio da lente (diâmetro visual da lupa)
uniform float lensSize;

// 🔧 Parâmetro de controle da ampliação dentro da lupa
uniform float zoomStrength;  // NOVO: você ajusta esse valor no Processing

// Coordenada de textura interpolada (automática do Processing)
varying vec4 vertTexCoord;

void main() {
    // Coordenadas UV (valores entre 0.0 e 1.0)
    vec2 st = vertTexCoord.st;

    // Converte UV para posição real em pixels na imagem
    vec2 pxl = st * size;

    // Calcula a distância do pixel atual até o centro da lente
    float dist = distance(pxl, lensPos);

    if (dist > lensSize) {
        // 🔲 Fora da lente → desenha pixel original (sem efeito)
        gl_FragColor = texture2D(image, st);
    } else {
        // 🔍 Dentro da lente → aplica distorção/ampliação

        // Direção do pixel em relação ao centro da lente
        vec2 direction = pxl - lensPos;

        // 🔧 Fator de distorção/ampliação:
        // Quanto menor o dist, mais zoom.
        // A fórmula usa zoomStrength para controlar o quanto amplia
        float normDist = dist / lensSize; // valor de 0.0 (centro) a 1.0 (borda)
        float factor = mix(1.0, 1.0 / zoomStrength, normDist);
        // → centro = zoomStrength (ex: 2.5), borda = 1.0

        // Calcula nova posição distorcida
        vec2 distortedPos = lensPos + direction * factor;

        // Converte de volta para UV
        vec2 newUV = distortedPos / size;

        // Aplica a imagem com a nova coordenada
        gl_FragColor = texture2D(image, newUV);
    }
}

