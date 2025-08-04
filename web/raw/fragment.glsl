#version 300 es

precision highp float;

in vec3 v_Normal;

uniform vec3 u_ReverseLightDirection;
uniform vec4 u_Color;

out vec4 out_Color;

void main() {
    vec3 normal = normalize(v_Normal);
    float light = dot(normal, u_ReverseLightDirection);
    out_Color = u_Color;
    out_Color.rgb *= light;
}
