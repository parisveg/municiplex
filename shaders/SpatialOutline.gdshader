shader_type spatial;
render_mode cull_front;

uniform vec3 color : source_color = vec3(0,0,0);
uniform float thickness : hint_range(0.0, 1.0, 0.01) = 0.05;
uniform float normal_thickness : hint_range(0.0, 1.0, 0.01) = 0.05;
uniform float explode :  hint_range(0.0, 1.0, 0.001) = 0.05;

uniform sampler2D depth_texture : hint_depth_texture;

void vertex() {
	NORMAL *= vec3(1.0 + normal_thickness);
	VERTEX *= vec3(1.0) + (thickness);
	VERTEX += NORMAL * (explode);
}

void fragment() {
	ALBEDO = color;
}