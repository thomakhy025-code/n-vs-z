extends Node2D

# A flying arrow wrapped in a ribbon, swirling sparks, and a smoke trail.
# The colours are the skill: red fire, white ice, yellow lightning, black darkness.

var kind := "fire"
var _from := Vector2.ZERO
var _to := Vector2.ZERO
var _age := 0.0
var _span := 0.5
var _done := false
var _pts: Array[Vector2] = []
var _orbit: GPUParticles2D
var _trail: GPUParticles2D
var _smoke: GPUParticles2D

static var _disc: Texture2D
static var _streak: Texture2D


func launch(from_at: Vector2, to_at: Vector2, element: String) -> void:
	kind = element
	_from = from_at
	_to = to_at
	position = from_at
	var span_px := from_at.distance_to(to_at)
	_span = clampf(span_px / 820.0, 0.34, 0.9)
	rotation = (to_at - from_at).angle()
	scale = Vector2(1.75, 1.75)
	z_as_relative = false
	z_index = 640
	_orbit = _cloud(true, 56, 0.38, 0.15)
	_trail = _cloud(false, 34, 0.42, 0.0)
	_smoke = _cloud(false, 16, 0.7, 0.0)
	_tune_trail(_trail, 70.0, 170.0, 14.0, true)
	_tune_trail(_smoke, 16.0, 48.0, 46.0, false)
	add_child(_orbit)
	add_child(_trail)
	add_child(_smoke)


func _process(delta: float) -> void:
	_age += delta
	if not _done:
		var u := clampf(_age / _span, 0.0, 1.0)
		position = _from.lerp(_to, u)
		_pts.append(global_position)
		if _pts.size() > 28:
			_pts.remove_at(0)
		if u >= 1.0:
			_done = true
			position = _to
			_stop()
	queue_redraw()
	if _done and _age >= _span + 0.5:
		queue_free()


func _stop() -> void:
	if _orbit != null:
		_orbit.emitting = false
	if _trail != null:
		_trail.emitting = false
	if _smoke != null:
		_smoke.emitting = false


func _cloud(around: bool, count: int, life: float, orbit: float) -> GPUParticles2D:
	var p := GPUParticles2D.new()
	var mat := ParticleProcessMaterial.new()
	mat.particle_flag_disable_z = true
	mat.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_BOX
	mat.emission_box_extents = Vector3(20.0, 7.0, 1.0)
	mat.direction = Vector3(-1, 0, 0)
	mat.spread = 22.0
	mat.initial_velocity_min = 8.0
	mat.initial_velocity_max = 28.0
	mat.gravity = Vector3.ZERO
	mat.scale_min = 0.2
	mat.scale_max = 0.48
	mat.color_ramp = _ramp()
	if orbit > 0.0:
		mat.orbit_velocity_min = orbit
		mat.orbit_velocity_max = orbit * 2.4
	p.process_material = mat
	p.texture = _disc_tex() if around else _streak_tex()
	p.amount = count
	p.lifetime = life
	p.explosiveness = 0.0
	p.preprocess = 0.2 if around else 0.0
	p.emitting = true
	p.local_coords = around
	p.visibility_rect = Rect2(-2000, -500, 4000, 1000)
	p.z_as_relative = false
	if kind != "dark":
		var add := CanvasItemMaterial.new()
		add.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
		p.material = add
	return p


func _tune_trail(p: GPUParticles2D, slow: float, fast: float, spread: float, streak: bool) -> void:
	var mat := p.process_material as ParticleProcessMaterial
	if mat == null:
		return
	mat.initial_velocity_min = slow
	mat.initial_velocity_max = fast
	mat.spread = spread
	mat.particle_flag_align_y = streak
	p.texture = _streak_tex() if streak else _disc_tex()
	if streak:
		mat.scale_min = 0.5
		mat.scale_max = 1.05
	else:
		mat.scale_min = 0.35
		mat.scale_max = 0.8
		mat.gravity = Vector3(0, 18, 0)


func _ramp() -> GradientTexture1D:
	var grad := Gradient.new()
	grad.offsets = PackedFloat32Array([0.0, 0.45, 1.0])
	if kind == "ice":
		grad.colors = PackedColorArray([Color(1, 1, 1, 1), Color(0.9, 0.96, 1, 0.75), Color(1, 1, 1, 0)])
	elif kind == "lightning":
		grad.colors = PackedColorArray([Color(1, 0.98, 0.7, 1), Color(1, 0.86, 0.08, 0.85), Color(0.7, 0.5, 0, 0)])
	elif kind == "dark":
		grad.colors = PackedColorArray([Color(0.08, 0.07, 0.1, 0.95), Color(0.02, 0.02, 0.03, 0.8), Color(0, 0, 0, 0)])
	else:
		grad.colors = PackedColorArray([Color(1, 0.28, 0.08, 1), Color(0.85, 0.02, 0.0, 0.85), Color(0.25, 0, 0, 0)])
	var tex := GradientTexture1D.new()
	tex.gradient = grad
	return tex


func _core() -> Color:
	if kind == "ice":
		return Color(1, 1, 1, 1)
	if kind == "lightning":
		return Color(1, 0.92, 0.15, 1)
	if kind == "dark":
		return Color(0.03, 0.02, 0.04, 1)
	return Color(1, 0.08, 0.02, 1)


func _edge() -> Color:
	if kind == "ice":
		return Color(0.72, 0.86, 1, 1)
	if kind == "lightning":
		return Color(1, 0.98, 0.72, 1)
	if kind == "dark":
		return Color(0.58, 0.58, 0.66, 1)
	return Color(1, 0.35, 0.12, 1)


func _glow() -> Color:
	if kind == "ice":
		return Color(0.94, 0.98, 1, 0.72)
	if kind == "lightning":
		return Color(1, 0.84, 0.08, 0.7)
	if kind == "dark":
		return Color(0.02, 0.02, 0.03, 0.9)
	return Color(0.85, 0.04, 0.01, 0.75)


func _draw() -> void:
	_paint_ribbon()
	_paint_arrow()


func _paint_ribbon() -> void:
	var n := _pts.size()
	if n < 2:
		return
	var glow := _glow()
	var hot := _core()
	var i := 1
	while i < n:
		var u := float(i) / float(n)
		var a := to_local(_pts[i - 1])
		var b := to_local(_pts[i])
		var wave := sin(_age * 24.0 + u * 9.0) * lerpf(2.0, 13.0, u)
		var a2 := a + Vector2(0, -wave)
		var b2 := b + Vector2(0, -sin(_age * 24.0 + (u + 0.07) * 9.0) * lerpf(2.0, 13.0, u))
		a.y += wave
		b.y += sin(_age * 24.0 + (u + 0.07) * 9.0) * lerpf(2.0, 13.0, u)
		glow.a = 0.1 + 0.42 * u
		hot.a = 0.3 + 0.65 * u
		var wide := lerpf(7.0, 18.0, u)
		draw_circle(b, wide * 0.55, glow)
		draw_circle(b2, wide * 0.38, glow)
		draw_line(a, b, glow, wide)
		draw_line(a2, b2, glow, wide * 0.7)
		draw_circle(b, wide * 0.18, hot)
		draw_line(a, b, hot, wide * 0.22)
		i += 1


func _paint_arrow() -> void:
	var fill := _core()
	var edge := _edge()
	draw_circle(Vector2(8, 0), 16.0, Color(fill.r, fill.g, fill.b, 0.22))
	draw_line(Vector2(-36, 0), Vector2(6, 0), edge, 5.2)
	draw_line(Vector2(-36, 0), Vector2(6, 0), fill, 2.6)
	draw_colored_polygon(PackedVector2Array([
		Vector2(2, -8),
		Vector2(2, 8),
		Vector2(32, 0),
	]), fill)
	draw_polyline(PackedVector2Array([
		Vector2(2, -8),
		Vector2(32, 0),
		Vector2(2, 8),
	]), edge, 1.6)
	draw_line(Vector2(-26, 0), Vector2(-36, -9), fill, 2.4)
	draw_line(Vector2(-26, 0), Vector2(-36, 9), fill, 2.4)
	var n := 0
	while n < 9:
		var along := -20.0 + float(n) * 5.0
		var ang := _age * 16.0 + float(n) * 0.85
		draw_circle(Vector2(along, sin(ang) * 11.0), 2.3, fill)
		n += 1


func _disc_tex() -> Texture2D:
	if _disc != null:
		return _disc
	var img := Image.create(48, 48, false, Image.FORMAT_RGBA8)
	var y := 0
	while y < 48:
		var x := 0
		while x < 48:
			var d := Vector2(x - 23.5, y - 23.5).length() / 24.0
			var a := clampf(1.0 - d, 0.0, 1.0)
			img.set_pixel(x, y, Color(1, 1, 1, a * a))
			x += 1
		y += 1
	_disc = ImageTexture.create_from_image(img)
	return _disc


func _streak_tex() -> Texture2D:
	if _streak != null:
		return _streak
	var img := Image.create(12, 64, false, Image.FORMAT_RGBA8)
	var y := 0
	while y < 64:
		var along := clampf(1.0 - absf(float(y) - 31.5) / 32.0, 0.0, 1.0)
		var x := 0
		while x < 12:
			var across := clampf(1.0 - absf(float(x) - 5.5) / 6.0, 0.0, 1.0)
			img.set_pixel(x, y, Color(1, 1, 1, along * across))
			x += 1
		y += 1
	_streak = ImageTexture.create_from_image(img)
	return _streak
