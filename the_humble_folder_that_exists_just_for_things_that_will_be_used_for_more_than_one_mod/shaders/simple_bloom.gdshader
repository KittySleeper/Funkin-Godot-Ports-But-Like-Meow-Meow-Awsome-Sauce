shader_type canvas_item;

uniform float Threshold = 0.05; // Default is 0.05
uniform float Intensity = 1.0; // Default is 1.0
uniform sampler2D screen_texture:hint_screen_texture;
vec4 blend(in vec2 Coord, in sampler2D Tex, in float MipBias,vec2 iResolution)
{
	vec2 TexelSize = MipBias/iResolution.xy;

	vec4 Color = texture(Tex, Coord);
    
    // Take 6 samples from the texture (Thanks to Envy24 for optimizing)
    for (float i = 1.; i <= 6.; i += 1.)
    {
        float inv = 1./i;
        Color += texture(Tex, Coord + vec2( TexelSize.x, TexelSize.y)*inv);
        Color += texture(Tex, Coord + vec2(-TexelSize.x, TexelSize.y)*inv);
        Color += texture(Tex, Coord + vec2( TexelSize.x,-TexelSize.y)*inv);
        Color += texture(Tex, Coord + vec2(-TexelSize.x,-TexelSize.y)*inv);
    }

	return Color/24.0;
}

void fragment()
{
	if(Intensity == 0.0f){
		discard;
	}
	vec2 uv = SCREEN_UV;

	vec4 Color = texture(screen_texture, uv);

	vec4 Highlight = clamp(blend(uv, screen_texture, 4.0,1.0 / SCREEN_PIXEL_SIZE)-Threshold,0.0,1.0)*1.0/(1.0-Threshold);
	COLOR = 1.0-(1.0-Color)*(1.0-Highlight*Intensity);

	
}