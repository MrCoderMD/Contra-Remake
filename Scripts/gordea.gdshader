shader_type canvas_item;

uniform float boss_hp=1.0;

void fragment() {
	if(distance(COLOR.rgb,vec3(0.07,0.018,0.73))<0.3){
		if(boss_hp<0.1818){
			COLOR.rgb=vec3(0.878,0.314,0.0);
		}
		else if(boss_hp<0.3636){
			COLOR.rgb=vec3(0.565,0.251,0.941);
		}
	}
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
