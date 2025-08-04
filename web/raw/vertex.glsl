#version 300 es

in vec4 a_Position;
uniform mat4 u_WorldViewMatrix;
uniform mat4 u_World;

in vec3 a_Normal;
out vec3 v_Normal;

void main() {
  gl_Position = u_WorldViewMatrix * a_Position;
  v_Normal = mat3(u_World) * a_Normal;
}
