shader_type canvas_item;

uniform vec4 target_color : source_color;
uniform vec4 replace_color : source_color;

void fragment() {
    vec4 tex = texture(TEXTURE, UV);
	if (distance(tex.rgb,cover_color.rgb)<0.1){
		tex.rgb=vec3(0.0,0.26,0.0);
		COLOR=tex;
	}
    if (distance(tex.rgb, target_color.rgb) < 0.25) {
        tex.rgb = replace_color.rgb;
    }

    COLOR = tex;
}


//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
