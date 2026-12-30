shader_type canvas_item;
uniform sampler2D noisee;
uniform sampler2D noisee2;
uniform sampler2D noisee3;

uniform float progress_f:hint_range(0.0, 1.0, 0.01);
void fragment() {
    vec4 main_texture = texture(TEXTURE, UV);
    vec4 noise_texture = mix(mix(texture(noisee, UV),texture(noisee2, UV),0.33),texture(noisee3, UV),0.1);
    main_texture.a *= floor(1.0 - progress_f + min(1, noise_texture.x));
    COLOR = main_texture;
}
