shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture;
uniform sampler2D noise : hint_default_black, repeat_enable;
const float SPEED = 0.1;

//void vertex() {
	//// Called for every vertex the material is visible on.
//}

void fragment() {
	vec2 uv = COLOR.rg - 0.5;
	float nose_1 = texture(noise, SCREEN_UV + (vec2(0.5, 0.0) * TIME * SPEED)).r;
	float nose_2 = texture(noise, SCREEN_UV + (vec2(-0.5, 0.2) * TIME * SPEED)).g;
	float nose_3 = texture(noise, SCREEN_UV + (vec2(0.2, -0.4) * TIME * SPEED)).b;
	
	float nose = (nose_1 / 2.5) + (nose_2 / 2.5) + (nose_3 / 2.5);
	float alpha = COLOR.a;
	
	float fresnel = dot(COLOR.rgb, vec3(0.0, 0.0, 3.0));
	//float edge = clamp(length(COLOR.rgb) - 0.75, 0.0, 1.0) * 3.0;
	
	COLOR = texture(screen_texture, SCREEN_UV + (uv * nose) + (vec2(nose_1,nose_2)) * 0.05 - 0.025);
	COLOR.rgb *= (0.25 + (fresnel * 2.0) + (nose * 0.5)) * alpha;
	//COLOR.rgb = vec3(1.0) * edge;
	COLOR.a = alpha;
	
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
