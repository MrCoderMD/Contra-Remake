shader_type canvas_item;

uniform bool boss_area = false;

void fragment() {
	if (boss_area && distance(COLOR.rgb,vec3(0.0,0.392,0.0))<0.3){
		COLOR.rgb=vec3(0.565,0.251,0.941);
	}
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
