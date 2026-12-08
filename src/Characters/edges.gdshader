shader_type spatial;
// Prevent the quad from being affected by lighting and fog. This also improves performance.
render_mode unshaded, fog_disabled;

uniform sampler2D depth_texture : hint_depth_texture, repeat_disable;
uniform sampler2D normal_texture : hint_normal_roughness_texture, repeat_disable;
uniform sampler2D screen_texture : hint_screen_texture, repeat_disable;

void vertex() {
  POSITION = vec4(VERTEX.xy, 1.0, 1.0);
}

float get_depth(vec2 uv, mat4 inv) {
	float depth = texture(normal_texture, uv).r;
	vec3 ndc = vec3(uv * 2.0 - 1.0, depth);
	vec4 view = inv * vec4(ndc, 1.0);
	view.xyz /= view.w;
	
	return -view.z;
}

void fragment() {
	//vec3 normal = texture(normal_texture, UV);
	ivec2 tex_size = textureSize(normal_texture, 0);
	float offset_x = 1.0 / float(tex_size.x);
	float offset_y = 1.0 / float(tex_size.y);
	
	//vec3 top_normal = texture(normal_texture, SCREEN_UV + vec2(0.0 -offset_y)).rgb;
	//vec3 bottom_normal = texture(normal_texture, SCREEN_UV + vec2(0.0, -offset_y)).rgb;
	//vec3 left_normal = texture(normal_texture, SCREEN_UV + vec2(-offset_x, 0.0)).rgb;
	//vec3 right_normal = texture(normal_texture, SCREEN_UV + vec2(offset_x, 0.0)).rgb;
	//vec3 center_normal = texture(normal_texture, SCREEN_UV).rgb;
	
	vec3 top_normal = texture(normal_texture, SCREEN_UV + vec2(-offset_x, -offset_y)).rgb;
	vec3 bottom_normal = texture(normal_texture, SCREEN_UV + vec2(offset_x, -offset_y)).rgb;
	vec3 left_normal = texture(normal_texture, SCREEN_UV + vec2(-offset_x, offset_y)).rgb;
	vec3 right_normal = texture(normal_texture, SCREEN_UV + vec2(offset_x, offset_y)).rgb;
	vec3 center_normal = texture(normal_texture, SCREEN_UV).rgb;
	
	//float top_depth = get_depth(SCREEN_UV + vec2(-offset_x, -offset_y), INV_PROJECTION_MATRIX);
	//float bottom_depth = get_depth(SCREEN_UV + vec2(offset_x, -offset_y), INV_PROJECTION_MATRIX);
	//float left_depth = get_depth(SCREEN_UV + vec2(-offset_x, offset_y), INV_PROJECTION_MATRIX);
	//float right_depth = get_depth(SCREEN_UV + vec2(offset_x, offset_y), INV_PROJECTION_MATRIX);
	//float center_depth = get_depth(SCREEN_UV, INV_PROJECTION_MATRIX);
	
	vec3 top_depth = texture(depth_texture, SCREEN_UV + vec2(-offset_x, -offset_y)).rgb;
	vec3 bottom_depth = texture(depth_texture, SCREEN_UV + vec2(offset_x, -offset_y)).rgb;
	vec3 left_depth = texture(depth_texture, SCREEN_UV + vec2(-offset_x, offset_y)).rgb;
	vec3 right_depth = texture(depth_texture, SCREEN_UV + vec2(offset_x, offset_y)).rgb;
	vec3 center_depth = texture(depth_texture, SCREEN_UV).rgb;
	
	bool depth_mask = false;
	//float total_depth_difference = 0.0;
	//
	//total_depth_difference += top_depth - center_depth;
	//total_depth_difference += bottom_depth - center_depth;
	//total_depth_difference += left_depth - center_depth;
	//total_depth_difference += right_depth - center_depth;
	//
	//if (total_depth_difference > 0.005) {
		//depth_mask = true;
	//}
	
	if (distance(top_depth, center_depth) > 0.002) {
		depth_mask = true;
	}
	if (distance(bottom_depth, center_depth) > 0.002) {
		depth_mask = true;
	}
	if (distance(left_depth, center_depth) > 0.002) {
		depth_mask = true;
	}
	if (distance(right_depth, center_depth) > 0.002) {
		depth_mask = true;
	}
	
	bool normal_mask = false;
	//float total_normal_difference = 0.0;
	//
	//total_normal_difference += dot(top_normal, center_normal);
	//total_normal_difference += dot(bottom_normal, center_normal);
	//total_normal_difference += dot(left_normal, center_normal);
	//total_normal_difference += dot(right_normal, center_normal);
	//
	//if (total_normal_difference < 6.0) {
		//normal_mask = true;
	//}
	
	if (distance(top_normal, center_normal) > 0.2) {
		normal_mask = true;
	}
	if (distance(bottom_normal, center_normal) > 0.2) {
		normal_mask = true;
	}
	if (distance(left_normal, center_normal) > 0.2) {
		normal_mask = true;
	}
	if (distance(right_normal, center_normal) > 0.2) {
		normal_mask = true;
	}
	
	//float depth = texture(depth_texture, SCREEN_UV).x;
	//vec3 ndc = vec3(SCREEN_UV * 2.0 - 1.0, depth);
	//vec4 view = INV_PROJECTION_MATRIX * vec4(ndc, 1.0);
	//view.xyz /= view.w;
	//float linear_depth = -view.z;
	
	//ALPHA = 0.0;
	//ALPHA = vec3(depth_mask || normal_mask ? vec3(1.0) : vec3(0.0)).r;
	
	ALBEDO = vec3(depth_mask || normal_mask ? vec3(1.0) : vec3(0.0));
	//ALBEDO = vec3(depth_mask ? vec3(1.0) : vec3(0.0));
	//ALBEDO = vec3(normal_mask ? vec3(1.0) : vec3(0.0));
	//ALBEDO = vec3(1.0) * depth_texture / 10.0;
	//ALBEDO = texture(normal_texture, SCREEN_UV).rgb;
}
