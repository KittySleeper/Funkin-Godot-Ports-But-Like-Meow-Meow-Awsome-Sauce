shader_type canvas_item;
render_mode unshaded;
uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;


float quad_in_out(float t) {
	if (t <= 0.5) {
		return t * t * 2.0;
	} else {
		t -= 1.0;
		return 1.0 - t * t * 2.0;
	}
}


void fragment() {
		vec4 c = textureLod(screen_texture, SCREEN_UV, 0.0);

	if (c.a > 0.0001) {
		c.rgb /= c.a;
	}
	COLOR *= c;

	vec2 uv = SCREEN_UV;
	
	COLOR = texture(screen_texture, vec2(quad_in_out(uv.x), quad_in_out(uv.y)));
}
