shader_type canvas_item;
render_mode blend_mix;

// Scrolling flame strips on a funnel mesh. face is 1 toward the camera.
varying float face;
uniform float dim = 1.0;

void vertex() {
	face = COLOR.r;
}

void fragment() {
	float rise = UV.y;
	float slice = fract(UV.x * 5.0 - rise * 2.2 - TIME * 1.1);
	float band = smoothstep(0.05, 0.22, slice) * smoothstep(0.96, 0.42, slice);
	float flick = sin(UV.x * 28.0 + rise * 24.0 - TIME * 7.0) * 0.5 + 0.5;
	float flame = clamp(band * 0.8 + flick * 0.4, 0.0, 1.0);
	vec3 col = mix(vec3(0.62, 0.1, 0.02), vec3(1.0, 0.4, 0.05), flame);
	col = mix(col, vec3(1.0, 0.94, 0.5), smoothstep(0.62, 1.0, flame));
	float rim = smoothstep(0.0, 0.5, 1.0 - face);
	float alpha = max(mix(0.82, 0.34, face), rim);
	alpha *= mix(0.7, 1.0, flame);
	float lip = rise + band * 0.12;
	float ends = smoothstep(0.0, 0.03, rise) * smoothstep(1.08, 0.78, lip);
	COLOR = vec4(col, clamp(alpha * ends * dim, 0.0, 1.0));
}
