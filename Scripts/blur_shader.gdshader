shader_type canvas_item;

uniform float blur_amount : hint_range(0.0, 10.0) = 4.0;

void fragment() {
    vec2 uv = UV;
    vec4 col = vec4(0.0);

    float radius = blur_amount / 300.0;

    // simple 9-tap blur
    col += texture(TEXTURE, uv + vec2(-radius, -radius));
    col += texture(TEXTURE, uv + vec2(0.0, -radius));
    col += texture(TEXTURE, uv + vec2(radius, -radius));

    col += texture(TEXTURE, uv + vec2(-radius, 0.0));
    col += texture(TEXTURE, uv);
    col += texture(TEXTURE, uv + vec2(radius, 0.0));

    col += texture(TEXTURE, uv + vec2(-radius, radius));
    col += texture(TEXTURE, uv + vec2(0.0, radius));
    col += texture(TEXTURE, uv + vec2(radius, radius));

    COLOR = col / 9.0;
}
