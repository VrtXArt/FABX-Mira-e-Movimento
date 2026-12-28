#ifdef GL_ES
precision mediump float;
precision mediump int;
#endif

attribute vec4 vertex;
attribute vec2 texCoord;

varying vec2 vertTexCoord;

void main() {
  vertTexCoord = texCoord;
  gl_Position = vertex;
}

