shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;
uniform float color_depth : hint_range(2.0, 256.0) = 8.0; // Number of steps per channel

void fragment() {
    // Sample the original screen color
    vec4 screen_color = texture(screen_texture, SCREEN_UV);
    
    // Quantize the colors to match the target color depth
    screen_color.rgb = floor(screen_color.rgb * color_depth) / color_depth;
    
    COLOR = screen_color;
}
