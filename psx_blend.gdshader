shader_type canvas_item;

// Captures the background behind this object
uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_linear_mipmap;

void fragment() {
    vec4 B = texture(SCREEN_TEXTURE, SCREEN_UV);
    vec4 F = texture(TEXTURE, UV);

    vec3 result = 1.0 * B.rgb + 0.25 * F.rgb;

    COLOR.rgb = result;
    COLOR.a = F.a;
}
