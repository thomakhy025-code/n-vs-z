shader_type canvas_item;
render_mode unshaded;

// The weapon is drawn over the body. This copy of the body keeps only the
// glove, and only next to the fist, so the hand closes on the grip.

uniform vec2 hand_px = vec2(196.0, 308.0);
uniform float radius = 18.0;
uniform vec2 region_size = vec2(0.0);

void fragment() {
	vec2 px = region_size.x > 1.0 ? UV * region_size : UV / TEXTURE_PIXEL_SIZE;
	if (distance(px, hand_px) > radius) {
		discard;
	}
	vec4 c = texture(TEXTURE, UV);
	bool skin = c.r > 0.58 && c.g > 0.42 && c.b > 0.30 && c.r > c.b;
	bool leather = c.r > 0.26 && c.r < 0.80 && c.g > 0.08 && c.g < 0.48 && c.b < 0.34 && c.r > c.g + 0.06;
	if (c.a < 0.45 || !(skin || leather)) {
		discard;
	}
	COLOR = c;
}
