shader_type canvas_item;

uniform vec2 circ_1_position = vec2(0.5);
uniform vec2 circ_2_position = vec2(0.5);
uniform float size = 0.25;
uniform float kk = 0.0;

float circle(vec2 position, float radius) {
	return length(position) - radius;
}

float rounded_box(vec2 position, vec2 box, float radius) {
	vec2 q = abs(position) - box + radius;
	return min(max(q.x, q.y), 0.0) + length(max(q, 0.0)) - radius;
}


float smin(float a, float b, float k) {
	k *= 2.0;
	float x = b - a;
	return 0.5 * (a + b - sqrt(x * x + k * k));
}


void fragment() {
	COLOR.rgb = vec3(1.0);
	float circ_1 = circle(UV - circ_1_position, size);
	float circ_2 = rounded_box(UV.xy - circ_2_position, vec2(0.2, 0.2),0.1);
	COLOR.rgb *= step(0.0, smin(circ_1, circ_2, kk));
}
