#ifdef GL_ES
precision mediump float;
precision mediump int;
#endif

uniform vec2 resolution;
uniform float time;

#define NUM_PARTICLES 100.0

// Função pseudo-aleatória
float hash(float n) {
    return fract(sin(n) * 43758.5453123);
}

// Função para gerar posição da partícula n ao longo do tempo
vec2 particlePosition(float n, float t) {
    float angle = hash(n) * 6.2831; // 0 a 2pi
    float radius = 0.5 + 0.5 * sin(t + n);
    float speed = 0.5 + 0.5 * hash(n + 1.0);
    float x = 0.5 + radius * cos(angle + t * speed);
    float y = 0.5 + radius * sin(angle + t * speed * 1.3);
    return vec2(x, y);
}

void main() {
    vec2 uv = gl_FragCoord.xy / resolution.xy;

    float brightness = 0.0;

    for (float i = 0.0; i < NUM_PARTICLES; i++) {
        vec2 pos = particlePosition(i, time);

        float d = distance(uv, pos);

        // Partícula fina: brilho decai rápido com a distância
        float particle = smoothstep(0.05, 0.0, d);

        brightness += particle;
    }

    brightness = clamp(brightness, 0.0, 1.0);

    // Cor das partículas: azul clarinho/neon
    vec3 color = vec3(0.3, 0.7, 1.0) * brightness;

    gl_FragColor = vec4(color, brightness);
}

