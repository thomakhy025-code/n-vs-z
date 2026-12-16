extends Node2D

const FirePuff = preload("res://scripts/fire_puff.gd")

const COLUMN := 210.0
const TURNS := 3.2

var _age := 0.0


func _ready() -> void:
	var back := FlameLayer.new()
	back.front = false
	back.tornado = self
	back.z_as_relative = false
	back.z_index = 80
	add_child(back)
	_base()
	_bits()
	var front := FlameLayer.new()
	front.front = true
	front.tornado = self
	front.z_as_relative = false
	front.z_index = 530
	add_child(front)
	var haze := FirePuff.smoke(10)
	haze.position = Vector2(0, -COLUMN * 0.92)
	haze.scale = Vector2(2.2, 0.9)
	haze.z_as_relative = false
	haze.z_index = 120
	add_child(haze)


func _process(delta: float) -> void:
	_age += delta


func set_grow(amount: float) -> void:
	var k := clampf(amount, 0.08, 1.0)
	scale = Vector2(lerpf(0.35, 1.0, k), lerpf(0.2, 1.0, k))


func paint_flames(ci: CanvasItem, front: bool) -> void:
	if FirePuff.flame_tex == null:
		return
	if front:
		_ring(ci)
	_column(ci, front)
	_crown(ci, front)


func _ring(ci: CanvasItem) -> void:
	var flick := 0.86 + 0.14 * sin(_age * 15.0)
	ci.draw_set_transform(Vector2(0, 8), 0.0, Vector2(1.0, 0.32))
	var pts := PackedVector2Array()
	var n := 0
	while n < 36:
		var ang := TAU * float(n) / 36.0
		pts.append(Vector2(cos(ang), sin(ang)) * 100.0)
		n += 1
	ci.draw_colored_polygon(pts, Color(1.0, 0.28, 0.02, 0.38))
	ci.draw_arc(Vector2.ZERO, 92.0, 0.0, TAU, 64, Color(1.0, 0.32, 0.02, 0.95 * flick), 12.0)
	ci.draw_arc(Vector2.ZERO, 68.0, 0.0, TAU, 48, Color(1.0, 0.8, 0.22, 0.9 * flick), 4.0)
	ci.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	var n2 := 0
	while n2 < 8:
		var a2 := TAU * float(n2) / 8.0 + _age
		_lick(ci, Vector2(cos(a2) * 28.0, sin(a2) * 8.0), 42.0, 0.0, Color(1.0, 0.55, 0.08, 0.85))
		n2 += 1


func _column(ci: CanvasItem, front: bool) -> void:
	var phase := 0.0
	while phase < TAU - 0.01:
		var i := 0
		while i < 16:
			var t := float(i) / 15.0
			var ang := t * TAU * TURNS + phase + _age * 3.8
			if (cos(ang) >= 0.0) != front:
				i += 1
				continue
			var rad := lerpf(34.0, 52.0, t) + sin(ang * 2.0) * 4.0
			var at := Vector2(sin(ang) * rad, -t * COLUMN)
			var heat := clampf(cos(ang) * 0.45 + 0.6, 0.4, 1.0)
			var tall := lerpf(50.0, 68.0, t)
			_lick(ci, at, tall, cos(ang) * 0.18, Color(1.0, 0.26 + heat * 0.28, 0.02, 0.9))
			i += 1
		phase += TAU / 3.0
	var j := 0
	while j < 18:
		var t2 := float(j) / 17.0
		var ang2 := t2 * TAU * TURNS + _age * 3.8
		if (cos(ang2) >= 0.0) != front:
			j += 1
			continue
		var at2 := Vector2(sin(ang2) * lerpf(38.0, 56.0, t2), -t2 * COLUMN)
		_lick(ci, at2, 40.0, cos(ang2) * 0.22, Color(1.0, 0.92, 0.48, 0.95))
		j += 1


func _crown(ci: CanvasItem, front: bool) -> void:
	var i := 0
	while i < 20:
		var ang := TAU * float(i) / 20.0 + _age * 0.9
		if (cos(ang) >= -0.05) != front:
			i += 1
			continue
		var ring := float(i % 4)
		var rad := 36.0 + ring * 22.0
		var lift := COLUMN * 0.86 + ring * 16.0 + sin(_age * 7.0 + float(i)) * 8.0
		var at := Vector2(cos(ang) * rad, -lift)
		var tall := 52.0 + ring * 12.0
		var rot := sin(ang + _age) * 0.28
		_lick(ci, at, tall, rot, Color(1.0, 0.42 + ring * 0.08, 0.05, 0.82))
		i += 1
	if not front:
		return
	var k := 0
	while k < 6:
		var bob := sin(_age * 5.0 + float(k)) * 10.0
		var at3 := Vector2(sin(float(k) * 1.7 + _age) * 18.0, -COLUMN * 0.9 - float(k) * 6.0 + bob)
		_lick(ci, at3, 58.0, sin(float(k) + _age) * 0.4, Color(1.0, 0.72, 0.18, 0.75))
		k += 1


func _lick(ci: CanvasItem, at: Vector2, tall: float, rot: float, col: Color) -> void:
	var tex: Texture2D = FirePuff.flame_tex
	if tex == null:
		return
	var wide := tall * 0.4
	ci.draw_set_transform(at, rot, Vector2.ONE)
	ci.draw_texture_rect(tex, Rect2(-wide * 0.5, -tall, wide, tall), false, col)
	ci.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


func _base() -> void:
	var i := 0
	while i < 14:
		var ang := TAU * float(i) / 14.0
		var puff := _puff(4, 0.7, 6.0, Vector2(cos(ang) * 78.0, sin(ang) * 22.0), Vector2(0.85, 1.2), 200, 0.12, 0.4)
		_rise(puff, -50.0, 16.0, 38.0, 12.0)
		i += 1


func _bits() -> void:
	var bits := FirePuff.sparks(22)
	bits.position = Vector2(0, -COLUMN * 0.4)
	bits.scale = Vector2(1.4, 1.8)
	bits.z_as_relative = false
	bits.z_index = 560
	_orbit(bits, 1.3, 2.2)
	add_child(bits)
	var grit := FirePuff.embers(16)
	grit.one_shot = false
	grit.explosiveness = 0.0
	grit.emitting = true
	grit.preprocess = 0.25
	grit.position = Vector2(0, -COLUMN * 0.3)
	grit.z_as_relative = false
	grit.z_index = 548
	_widen(grit, 24.0)
	add_child(grit)


func _puff(count: int, life: float, radius: float, at: Vector2, scl: Vector2, z: int, orbit_a: float, orbit_b: float) -> GPUParticles2D:
	var p := FirePuff.flame(count, life, radius)
	p.position = at
	p.scale = scl
	p.z_as_relative = false
	p.z_index = z
	_orbit(p, orbit_a, orbit_b)
	add_child(p)
	return p


func _orbit(p: GPUParticles2D, a: float, b: float) -> void:
	var mat := p.process_material as ParticleProcessMaterial
	if mat == null:
		return
	mat.orbit_velocity_min = a
	mat.orbit_velocity_max = b


func _rise(p: GPUParticles2D, gravity: float, vmin: float, vmax: float, spread: float) -> void:
	var mat := p.process_material as ParticleProcessMaterial
	if mat == null:
		return
	mat.gravity = Vector3(0.0, gravity, 0.0)
	mat.initial_velocity_min = vmin
	mat.initial_velocity_max = vmax
	mat.spread = spread


func _widen(p: GPUParticles2D, radius: float) -> void:
	var mat := p.process_material as ParticleProcessMaterial
	if mat == null:
		return
	mat.emission_sphere_radius = radius


class FlameLayer extends Node2D:
	var front: bool = true
	var tornado: Node2D

	func _process(_delta: float) -> void:
		queue_redraw()

	func _draw() -> void:
		if tornado != null and tornado.has_method("paint_flames"):
			tornado.paint_flames(self, front)
