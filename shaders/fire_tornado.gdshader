shader_type canvas_item;
render_mode blend_mix;

varying float face;
uniform float dim = 1.0;

void vertex() {
	face = COLOR.r;
}

void fragment() {
	float along = UV.y;
	float across = UV.x;
	float slice = fract(across * 2.0 + along * 5.0 - TIME * 1.7);
	float band = smoothstep(0.02, 0.25, slice) * smoothstep(0.98, 0.4, slice);
	float core = smoothstep(0.55, 0.0, abs(across - 0.5));
	vec3 col = mix(vec3(0.85, 0.16, 0.02), vec3(1.0, 0.55, 0.05), band);
	col = mix(col, vec3(1.0, 0.95, 0.62), core * band);
	float rim = smoothstep(0.0, 0.45, 1.0 - face);
	float alpha = (0.72 + rim * 0.28) * (0.55 + 0.45 * band);
	float ends = smoothstep(0.0, 0.04, along) * smoothstep(1.05, 0.82, along + band * 0.08);
	COLOR = vec4(col, clamp(alpha * ends * dim, 0.0, 1.0));
}
