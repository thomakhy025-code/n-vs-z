extends Node2D

const SHADER: Shader = preload("res://shaders/fire_tornado.gdshader")

var _back: MeshInstance2D
var _front: MeshInstance2D


func _ready() -> void:
	var puff := _disc(32)
	var grit := _disc(8)
	_back = _funnel(true, 0.85)
	_back.z_as_relative = false
	_back.z_index = 40
	add_child(_back)
	add_child(_column_smoke(puff))
	add_child(_base_smoke(puff))
	_front = _funnel(false, 1.0)
	_front.z_as_relative = false
	_front.z_index = 500
	add_child(_front)
	add_child(_pebbles(grit))


func set_grow(amount: float) -> void:
	var k := clampf(amount, 0.08, 1.0)
	scale = Vector2(lerpf(0.32, 1.0, k), lerpf(0.2, 1.0, k))


func _funnel(back: bool, dim: float) -> MeshInstance2D:
	var mesh_node := MeshInstance2D.new()
	mesh_node.mesh = _funnel_mesh(back)
	var mat := ShaderMaterial.new()
	mat.shader = SHADER
	mat.set_shader_parameter("dim", dim)
	mesh_node.material = mat
	mesh_node.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	return mesh_node


func _funnel_mesh(back: bool) -> ArrayMesh:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var rings := 28
	var segs := 22
	var i := 0
	while i < rings - 1:
		var t0 := float(i) / float(rings - 1)
		var t1 := float(i + 1) / float(rings - 1)
		var j := 0
		while j < segs:
			var u0 := float(j) / float(segs)
			var u1 := float(j + 1) / float(segs)
			var ang0 := u0 * TAU
			var ang1 := u1 * TAU
			var mid := (ang0 + ang1) * 0.5
			var toward := cos(mid)
			if back and toward > -0.02:
				j += 1
				continue
			if not back and toward < 0.02:
				j += 1
				continue
			var a := _skin(t0, ang0, back)
			var b := _skin(t0, ang1, back)
			var c := _skin(t1, ang0, back)
			var d := _skin(t1, ang1, back)
			var face := clampf(absf(toward), 0.0, 1.0)
			_tri(st, a, b, d, Vector2(u0, t0), Vector2(u1, t0), Vector2(u1, t1), face)
			_tri(st, a, d, c, Vector2(u0, t0), Vector2(u1, t1), Vector2(u0, t1), face)
			j += 1
		i += 1
	return st.commit()


func _skin(t: float, ang: float, back: bool) -> Vector2:
	var flare := smoothstep(0.28, 1.0, t)
	var rad := lerpf(22.0, 40.0, t) + flare * 108.0
	if back:
		rad *= 0.88
	return Vector2(sin(ang) * rad, -t * 300.0)


func _tri(st: SurfaceTool, a: Vector2, b: Vector2, c: Vector2, uva: Vector2, uvb: Vector2, uvc: Vector2, face: float) -> void:
	var ink := Color(face, 1.0, 1.0, 1.0)
	st.set_color(ink)
	st.set_uv(uva)
	st.add_vertex(Vector3(a.x, a.y, 0.0))
	st.set_color(ink)
	st.set_uv(uvb)
	st.add_vertex(Vector3(b.x, b.y, 0.0))
	st.set_color(ink)
	st.set_uv(uvc)
	st.add_vertex(Vector3(c.x, c.y, 0.0))


func _column_smoke(tex: Texture2D) -> GPUParticles2D:
	var mat := ParticleProcessMaterial.new()
	mat.particle_flag_disable_z = true
	mat.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_BOX
	mat.emission_box_extents = Vector3(28, 120, 1)
	mat.direction = Vector3(0, -1, 0)
	mat.spread = 18.0
	mat.initial_velocity_min = 12.0
	mat.initial_velocity_max = 36.0
	mat.gravity = Vector3(0, -20, 0)
	mat.orbit_velocity_min = 0.7
	mat.orbit_velocity_max = 1.4
	mat.damping_min = 0.15
	mat.damping_max = 0.4
	mat.scale_min = 0.8
	mat.scale_max = 1.8
	mat.color = Color(0.5, 0.44, 0.38, 0.7)
	mat.alpha_curve = _fade()
	return _emitter(mat, tex, 64, 1.6, Vector2(0, -150), 200, 0.5)


func _base_smoke(tex: Texture2D) -> GPUParticles2D:
	var mat := ParticleProcessMaterial.new()
	mat.particle_flag_disable_z = true
	mat.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_SPHERE
	mat.emission_sphere_radius = 46.0
	mat.direction = Vector3(0, -1, 0)
	mat.spread = 40.0
	mat.initial_velocity_min = 6.0
	mat.initial_velocity_max = 22.0
	mat.gravity = Vector3(0, -8, 0)
	mat.radial_velocity_min = 18.0
	mat.radial_velocity_max = 48.0
	mat.orbit_velocity_min = 0.15
	mat.orbit_velocity_max = 0.45
	mat.damping_min = 0.3
	mat.damping_max = 0.7
	mat.scale_min = 0.7
	mat.scale_max = 1.5
	mat.color = Color(0.42, 0.34, 0.28, 0.6)
	mat.alpha_curve = _fade()
	return _emitter(mat, tex, 36, 1.8, Vector2(0, -8), 30, 0.7)


func _pebbles(tex: Texture2D) -> GPUParticles2D:
	var mat := ParticleProcessMaterial.new()
	mat.particle_flag_disable_z = true
	mat.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_SPHERE
	mat.emission_sphere_radius = 26.0
	mat.direction = Vector3(0, -1, 0)
	mat.spread = 50.0
	mat.initial_velocity_min = 70.0
	mat.initial_velocity_max = 180.0
	mat.gravity = Vector3(0, 140, 0)
	mat.radial_velocity_min = 40.0
	mat.radial_velocity_max = 120.0
	mat.orbit_velocity_min = 0.2
	mat.orbit_velocity_max = 0.7
	mat.damping_min = 0.15
	mat.damping_max = 0.4
	mat.scale_min = 0.16
	mat.scale_max = 0.38
	mat.color = Color(0.72, 0.42, 0.18, 1.0)
	mat.alpha_curve = _fade()
	return _emitter(mat, tex, 36, 0.9, Vector2(0, -16), 540, 0.35)


func _emitter(mat: ParticleProcessMaterial, tex: Texture2D, count: int, life: float, at: Vector2, z: int, pre: float) -> GPUParticles2D:
	var p := GPUParticles2D.new()
	p.process_material = mat
	p.texture = tex
	p.amount = count
	p.lifetime = life
	p.explosiveness = 0.0
	p.randomness = 0.5
	p.preprocess = pre
	p.local_coords = true
	p.visibility_rect = Rect2(-480, -620, 960, 760)
	p.position = at
	p.z_as_relative = false
	p.z_index = z
	p.emitting = true
	return p


func _fade() -> CurveTexture:
	var curve := Curve.new()
	curve.add_point(Vector2(0.0, 0.0))
	curve.add_point(Vector2(0.12, 1.0))
	curve.add_point(Vector2(0.7, 0.7))
	curve.add_point(Vector2(1.0, 0.0))
	var tex := CurveTexture.new()
	tex.curve = curve
	return tex


func _disc(side: int) -> Texture2D:
	var img := Image.create(side, side, false, Image.FORMAT_RGBA8)
	var mid := (float(side) - 1.0) * 0.5
	var y := 0
	while y < side:
		var x := 0
		while x < side:
			var d := Vector2(float(x) - mid, float(y) - mid).length() / mid
			var a := clampf(1.0 - d, 0.0, 1.0)
			img.set_pixel(x, y, Color(1, 1, 1, a * a))
			x += 1
		y += 1
	return ImageTexture.create_from_image(img)
