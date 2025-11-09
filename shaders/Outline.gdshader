shader_type canvas_item;

uniform vec3 outline_color : source_color;
uniform float outline_width = 1.0;
uniform bool constant_width = true;

uniform vec4 mix_color : source_color;
uniform float min_value : hint_range(0.0, 1.0, 0.01);
uniform float alpha : hint_range(0.0, 1.0, 0.01);

void fragment() {
	vec4 tex_color = texture(TEXTURE , UV);
	vec2 pixel_size = TEXTURE_PIXEL_SIZE;

	for(int y = -1*int(outline_width); y <= 1*int(outline_width); y++){
	for(int x = -1*int(outline_width); x <= 1*int(outline_width); x++)
	{
		vec4 iter_tex = texture(TEXTURE, UV + vec2(float(x),float(y)) * pixel_size );
		if(abs(x) != abs(y) && tex_color.a == 0.0 && iter_tex.a > 0.0 )
		{

			COLOR.rgb = outline_color.rgb;
			COLOR.a = 1.0;
		}

		//COLOR = tex_color
	}}
	if(COLOR.r >= min_value || COLOR.g >= min_value || COLOR.b >= min_value)
		{
			COLOR.rgb = mix(COLOR.rgb , mix_color.rgb , pow(alpha , 1));
		}
}