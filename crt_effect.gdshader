shader_type canvas_item;
//render_mode unshaded,skip_vertex_transform;
uniform float curvature:hint_range(1.0, 10.0, 0.01)=0.01;
uniform sampler2D screen_texture:hint_screen_texture,filter_linear_mipmap;

void fragment(){
	vec2 centered_uv=SCREEN_UV;
	centered_uv=centered_uv*2.0-1.0;
	vec2 uv_offset=centered_uv.yx/curvature;
	vec2 warped_uv=centered_uv+centered_uv*uv_offset*uv_offset;
	vec3 cutoff=vec3(step(abs(warped_uv.x),1.0)*step(abs(warped_uv.y),1.0));
	vec3 scanlines=vec3(sin(2.0*warped_uv.y*240.0)*0.25+0.75);
	vec3 vignette=vec3(length(pow(abs(centered_uv),vec2(2.0))/4.0));
	vec3 screen_color=textureLod(screen_texture,(warped_uv+1.0)/2.0,0.5).rgb*cutoff*scanlines;
	screen_color-=vignette*2.0;
	COLOR=vec4(screen_color,1.0);
}