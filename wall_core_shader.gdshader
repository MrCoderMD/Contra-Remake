shader_type canvas_item;

uniform sampler2D pallete;
uniform vec4 target_color : source_color;
uniform float swap_speed : hint_range(1.0, 10.0, 1.0);
uniform float palette_size : hint_range(1.0, 10.0, 1.0);

void fragment(){
	vec4 tex=texture(TEXTURE,UV);
	float index=mod(floor(TIME*swap_speed),palette_size);
	if (distance(tex.rgb,target_color.rgb)<0.1){
		float x=(index+0.5)/palette_size;
		COLOR=texture(pallete,vec2(x,0.5));
	}
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
