#ifdef GL_ES
precision mediump float;
precision mediump int;
#endif

uniform sampler2D image;

// Tamanho da imagem redimensionada (em pixels)
uniform vec2 size;

// Posição da lente (em pixels)
uniform vec2 lensPos;

// Raio da lente
uniform float lensSize;

varying vec4 vertTexCoord;

void main() {
    // Coordenada UV (0.0 a 1.0)
    vec2 st = vertTexCoord.st;

    // Posição real do pixel na imagem
    vec2 pxl = st * size;

    // Distância do pixel até o centro da lente
    float dist = distance(pxl, lensPos);

    if (dist > lensSize) {
        // Fora da lente → sem distorção
        gl_FragColor = texture2D(image, st);
    } else {
        // Dentro da lente → aplica distorção
        vec2 direction = pxl - lensPos;
        float factor = 0.4 + 1.19 * dist / lensSize;
        vec2 distortedPos = lensPos + direction * factor;
        vec2 newUV = distortedPos / size;
        gl_FragColor = texture2D(image, newUV);
    }
}

