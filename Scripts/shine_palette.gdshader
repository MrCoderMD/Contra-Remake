shader_type canvas_item;

uniform sampler2D palette;
uniform vec4 target_color:source_color;
uniform float swap_speed:hint_range(0.0, 10.0, 1.0)=4.0;
uniform float palette_size:hint_range(1.0, 4.0, 1.0)=4.0;
void fragment() {
	vec4 tex=texture(TEXTURE,UV);
	float index=mod(floor(TIME*swap_speed),palette_size);
	if(distance(tex.rgb,target_color.rgb)<0.1){
		COLOR=texture(palette,vec2((index+0.5)/palette_size,0.5));
	}
}
