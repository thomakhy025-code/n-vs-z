extends Node2D

const SHADER: Shader = preload("res://shaders/fire_tornado.gdshader")
const FirePuff = preload("res://scripts/fire_puff.gd")

const HEIGHT := 310.0


func _ready() -> void:
	var back := _ribbon(true, 0.8)
	back.z_as_relative = false
	back.z_index = 40
	add_child(back)
	var column := FirePuff.flame(32, 1.1, 12.0)
	column.position = Vector2(0, -HEIGHT * 0.46)
	column.scale = Vector2(0.7, 1.15)
	column.z_as_relative = false
	column.z_index = 200
	_orbit(column, 1.1, 1.8)
	add_child(column)
	var crown := FirePuff.flame(34, 0.95, 18.0)
	crown.position = Vector2(0, -HEIGHT * 0.78)
	crown.scale = Vector2(2.5, 0.72)
	crown.z_as_relative = false
	crown.z_index = 210
	_orbit(crown, 0.45, 0.95)
	add_child(crown)
	var pool := FirePuff.flame(22, 1.15, 42.0)
	pool.position = Vector2(0, 2)
	pool.scale = Vector2(1.7, 0.5)
	pool.z_as_relative = false
	pool.z_index = 30
	add_child(pool)
	add_child(FirePuff.smoke(10))
	var front := _ribbon(false, 1.0)
	front.z_as_relative = false
	front.z_index = 500
	add_child(front)
	var bits := FirePuff.sparks(16)
	bits.z_as_relative = false
	bits.z_index = 540
	bits.position = Vector2(0, -HEIGHT * 0.35)
	add_child(bits)
	var grit := FirePuff.embers(14)
	grit.z_as_relative = false
	grit.z_index = 530
	grit.one_shot = false
	grit.explosiveness = 0.0
	grit.emitting = true
	grit.preprocess = 0.3
	add_child(grit)


func set_grow(amount: float) -> void:
	var k := clampf(amount, 0.08, 1.0)
	scale = Vector2(lerpf(0.4, 1.0, k), lerpf(0.25, 1.0, k))


func _orbit(p: GPUParticles2D, a: float, b: float) -> void:
	var mat := p.process_material as ParticleProcessMaterial
	if mat == null:
		return
	mat.orbit_velocity_min = a
	mat.orbit_velocity_max = b


func _ribbon(back: bool, dim: float) -> MeshInstance2D:
	var mesh_node := MeshInstance2D.new()
	mesh_node.mesh = _ribbon_mesh(back)
	var mat := ShaderMaterial.new()
	mat.shader = SHADER
	mat.set_shader_parameter("dim", dim)
	mesh_node.material = mat
	return mesh_node


func _ribbon_mesh(back: bool) -> ArrayMesh:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var steps := 56
	var phase := 0.0
	while phase < TAU - 0.01:
		var i := 0
		while i < steps - 1:
			var t0 := float(i) / float(steps - 1)
			var t1 := float(i + 1) / float(steps - 1)
			var ang := t0 * TAU * 2.4 + phase
			var toward := cos(ang)
			if back and toward > -0.05:
				i += 1
				continue
			if not back and toward < 0.05:
				i += 1
				continue
			var c0 := _point(t0, phase)
			var c1 := _point(t1, phase)
			var n := Vector2(cos(ang), 0.22).normalized()
			var w := lerpf(7.0, 11.0, t0)
			var a := c0 - n * w
			var b := c0 + n * w
			var c := c1 + n * w
			var d := c1 - n * w
			var face := clampf(absf(toward), 0.0, 1.0)
			_tri(st, a, b, c, Vector2(0.0, t0), Vector2(1.0, t0), Vector2(1.0, t1), face)
			_tri(st, a, c, d, Vector2(0.0, t0), Vector2(1.0, t1), Vector2(0.0, t1), face)
			i += 1
		phase += PI
	return st.commit()


func _point(t: float, phase: float) -> Vector2:
	var ang := t * TAU * 2.4 + phase
	var neck := lerpf(18.0, 13.0, smoothstep(0.0, 0.4, t))
	var crown := smoothstep(0.7, 1.0, t)
	var rad := neck + crown * 34.0
	rad += sin(t * 16.0 + phase) * crown * 6.0
	return Vector2(sin(ang) * rad, -t * HEIGHT)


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
