shader_type canvas_item;

uniform sampler2D slide_texture;
uniform vec2 slide_size;
uniform float speed : hint_range(0.0,10.0,0.1);
uniform float slide_factor : hint_range(0.0,1.0,0.01);
uniform int operation_type : hint_range(1,4);
void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec2 slide_mod = slide_size;
	vec2 uv_slide = UV* slide_mod + (TIME * speed);
	vec4 color = texture(slide_texture , mod(uv_slide , vec2(1)) );
	
	switch(operation_type){
		case 2:
			COLOR.rgb *= color.rgb;
			break;
		case 3:
			COLOR.rgb /= color.rgb;
			break;
		case 4:
			COLOR.rgb = mix(COLOR.rgb , color.rgb , color.a);
		default:
			COLOR.rgb += color.rgb * color.a;
			break;
	}
	
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
