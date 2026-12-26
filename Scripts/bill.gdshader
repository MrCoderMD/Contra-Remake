shader_type canvas_item;
const vec4 target_color=vec4(0.89,0.14,0.87,1.0);
const vec4 change_color=vec4(0.572,0.203,0.015,1.0);
void fragment() {
	float half_time=TIME*16.0;
	if (sin(half_time)>0.0){
		if (distance(target_color,COLOR)<0.6){
			COLOR=change_color;
		}
	}
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
