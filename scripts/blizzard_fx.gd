extends Node2D

var _gather: Dictionary = {}
var _storms: Dictionary = {}
var _grounds: Array = []
var _frosts: Array = []
var _dot: Texture2D
var _puff: Texture2D
var _streak: Texture2D
var _carpet: Carpet
var _shells: Shells


func sync(skills) -> void:
	_ensure()
	var want_gather: Dictionary = {}
	for raw in skills.field.skill_winds:
		var wind: Dictionary = raw
		if str(wind.get("id", "")) != "blizzard" or bool(wind.get("blocked", false)):
			continue
		var who = wind.get("who", null)
		if who == null or not is_instance_valid(who):
			continue
		var wave := clampf(float(wind.get("age", 0.0)) / maxf(0.05, float(wind.get("span", 0.7))), 0.0, 1.0)
		var roads: Array = skills._busiest(who)
		for road in roads:
			var band: Vector2 = skills._busy_quarter(who, int(road))
			var key := "%d:%d" % [int(who.get_instance_id()), int(road)]
			want_gather[key] = true
			_seat_gather(skills, key, int(road), band, wave)
	_drop(_gather, want_gather)
	_mark_frost(skills)
	var want_storm: Dictionary = {}
	for raw_zone in skills.zones:
		var zone: Dictionary = raw_zone
		if str(zone.get("kind", "")) != "snow":
			continue
		var id := int(zone.get("fx", -1))
		if id < 0:
			continue
		want_storm[id] = true
		_seat_storm(skills, id, zone)
	_drop(_storms, want_storm)


func _seat_gather(skills, key: String, road: int, band: Vector2, wave: float) -> void:
	var node := _gather.get(key, null) as GPUParticles2D
	if node == null or not is_instance_valid(node):
		node = _particles(_dot, 96, 1.15, false)
		var mat := node.process_material as ParticleProcessMaterial
		mat.direction = Vector3(0, 0, 0)
		mat.spread = 180.0
		mat.initial_velocity_min = 8.0
		mat.initial_velocity_max = 28.0
		mat.gravity = Vector3.ZERO
		mat.radial_velocity_min = -36.0
		mat.radial_velocity_max = -10.0
		mat.damping_min = 0.4
		mat.damping_max = 1.2
		mat.scale_min = 0.28
		mat.scale_max = 0.7
		mat.color_ramp = _ramp(Color(1, 1, 1, 1), Color(0.9, 0.96, 1, 0.8), Color(0.85, 0.93, 1, 0))
		node.z_index = 24
		add_child(node)
		_gather[key] = node
	var y: float = float(skills.field.lane_y(road)) - 188.0
	node.position = Vector2((band.x + band.y) * 0.5, y)
	node.z_index = 24
	var mat_now := node.process_material as ParticleProcessMaterial
	var half := maxf(18.0, absf(band.y - band.x) * 0.5 * (1.0 - wave * 0.72))
	mat_now.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_BOX
	mat_now.emission_box_extents = Vector3(half, 16.0 + (1.0 - wave) * 18.0, 1.0)
	node.amount_ratio = lerpf(0.12, 1.0, wave)
	node.emitting = true


func _seat_storm(skills, id: int, zone: Dictionary) -> void:
	var node := _storms.get(id, null) as Node2D
	if node == null or not is_instance_valid(node):
		node = Node2D.new()
		node.z_as_relative = false
		node.add_child(_cloud(false))
		node.add_child(_cloud(true))
		node.add_child(_snow())
		node.add_child(_rain())
		node.add_child(_ground())
		add_child(node)
		_storms[id] = node
	var road := int(zone.get("lane", 1))
	var x0 := float(zone.get("x0", 0.0))
	var x1 := float(zone.get("x1", 0.0))
	var y: float = float(skills.field.lane_y(road)) - 112.0
	node.position = Vector2((x0 + x1) * 0.5, y)
	var half := maxf(24.0, absf(x1 - x0) * 0.5)
	for child in node.get_children():
		var p := child as GPUParticles2D
		if p == null:
			continue
		var mat := p.process_material as ParticleProcessMaterial
		if mat == null:
			continue
		var role := str(p.get_meta("role", ""))
		var tall := 14.0
		if role == "cloud":
			tall = 16.0
		elif role == "ground":
			tall = 7.0
		mat.emission_box_extents = Vector3(half, tall, 1.0)
		p.emitting = true


func _cloud(back: bool) -> GPUParticles2D:
	# The storm node sits just above the road. These banks sit higher still,
	# so the cloud marks the range without covering the fighters.
	var count := 40
	var puff := _particles(_puff, count, 2.6, false)
	if not back:
		count = 64
		puff.amount = count
	var mat := puff.process_material as ParticleProcessMaterial
	mat.direction = Vector3(0.12, -0.2, 0)
	mat.spread = 28.0
	mat.initial_velocity_min = 2.0
	mat.initial_velocity_max = 10.0
	mat.gravity = Vector3(0, -10, 0)
	mat.orbit_velocity_min = 0.04
	mat.orbit_velocity_max = 0.16
	mat.damping_min = 0.8
	mat.damping_max = 1.6
	puff.set_meta("role", "cloud")
	puff.z_index = 22
	if back:
		mat.scale_min = 1.5
		mat.scale_max = 2.4
		mat.color_ramp = _ramp(Color(0.55, 0.7, 0.88, 0.85), Color(0.7, 0.82, 0.94, 0.6), Color(0.85, 0.92, 1, 0.15))
		puff.position = Vector2(0, -96)
		puff.z_index = 18
	else:
		mat.scale_min = 1.15
		mat.scale_max = 1.9
		mat.color_ramp = _ramp(Color(0.94, 0.97, 1, 0.9), Color(1, 1, 1, 0.72), Color(0.88, 0.94, 1, 0.2))
		puff.position = Vector2(0, -74)
	return puff


func _ground() -> GPUParticles2D:
	var p := _particles(_dot, 150, 1.5, false)
	var mat := p.process_material as ParticleProcessMaterial
	mat.direction = Vector3(0.05, 1, 0)
	mat.spread = 12.0
	mat.initial_velocity_min = 4.0
	mat.initial_velocity_max = 16.0
	mat.gravity = Vector3(0, 12, 0)
	mat.scale_min = 0.35
	mat.scale_max = 1.05
	mat.damping_min = 0.4
	mat.damping_max = 1.0
	mat.color_ramp = _ramp(Color(1, 1, 1, 1), Color(0.94, 0.98, 1, 0.95), Color(0.85, 0.93, 1, 0.4))
	p.position = Vector2(0, 108)
	p.z_index = 200
	p.set_meta("role", "ground")
	return p


func _snow() -> GPUParticles2D:
	var p := _particles(_dot, 120, 1.35, false)
	var mat := p.process_material as ParticleProcessMaterial
	mat.direction = Vector3(0.45, 1, 0)
	mat.spread = 22.0
	mat.initial_velocity_min = 30.0
	mat.initial_velocity_max = 80.0
	mat.gravity = Vector3(18, 90, 0)
	mat.scale_min = 0.22
	mat.scale_max = 0.72
	mat.damping_min = 0.05
	mat.damping_max = 0.25
	mat.color_ramp = _ramp(Color(1, 1, 1, 1), Color(0.92, 0.97, 1, 0.9), Color(0.8, 0.9, 1, 0))
	p.position = Vector2(0, -70)
	p.z_index = 200
	return p


func _rain() -> GPUParticles2D:
	var p := _particles(_streak, 90, 0.48, false)
	var mat := p.process_material as ParticleProcessMaterial
	mat.direction = Vector3(0.18, 1, 0)
	mat.spread = 6.0
	mat.initial_velocity_min = 160.0
	mat.initial_velocity_max = 280.0
	mat.gravity = Vector3(10, 220, 0)
	mat.scale_min = 0.7
	mat.scale_max = 1.15
	mat.color_ramp = _ramp(Color(0.82, 0.92, 1, 0.95), Color(0.7, 0.84, 1, 0.7), Color(0.6, 0.78, 1, 0))
	p.position = Vector2(0, -64)
	p.z_index = 210
	return p


func _particles(tex: Texture2D, count: int, life: float, once: bool) -> GPUParticles2D:
	var p := GPUParticles2D.new()
	var mat := ParticleProcessMaterial.new()
	mat.particle_flag_disable_z = true
	mat.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_BOX
	mat.emission_box_extents = Vector3(40, 12, 1)
	p.process_material = mat
	p.texture = tex
	p.amount = count
	p.lifetime = life
	p.one_shot = once
	p.explosiveness = 0.0
	p.randomness = 0.55
	p.preprocess = 0.2
	p.local_coords = true
	p.visibility_rect = Rect2(-480, -80, 960, 420)
	p.z_as_relative = false
	p.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	p.emitting = true
	return p


func _ramp(a: Color, b: Color, c: Color) -> GradientTexture1D:
	var grad := Gradient.new()
	grad.offsets = PackedFloat32Array([0.0, 0.55, 1.0])
	grad.colors = PackedColorArray([a, b, c])
	var tex := GradientTexture1D.new()
	tex.gradient = grad
	return tex


func _ensure() -> void:
	if _dot != null:
		return
	_dot = _disc(12)
	_puff = _disc(40)
	_streak = _line()
	_carpet = Carpet.new()
	_carpet.fx = self
	_carpet.z_index = 160
	_carpet.z_as_relative = false
	add_child(_carpet)
	_shells = Shells.new()
	_shells.fx = self
	_shells.z_index = 720
	_shells.z_as_relative = false
	add_child(_shells)


func _disc(n: int) -> Texture2D:
	var img := Image.create(n, n, false, Image.FORMAT_RGBA8)
	var mid := (float(n) - 1.0) * 0.5
	var y := 0
	while y < n:
		var x := 0
		while x < n:
			var d := Vector2(float(x) - mid, float(y) - mid).length() / mid
			var a := clampf(1.0 - d, 0.0, 1.0)
			a = a * a
			img.set_pixel(x, y, Color(1, 1, 1, a))
			x += 1
		y += 1
	return ImageTexture.create_from_image(img)


func _line() -> Texture2D:
	var img := Image.create(4, 18, false, Image.FORMAT_RGBA8)
	var y := 0
	while y < 18:
		var a := 1.0 - absf(float(y) - 8.5) / 9.0
		img.set_pixel(1, y, Color(0.9, 0.96, 1, a))
		img.set_pixel(2, y, Color(1, 1, 1, a))
		y += 1
	return ImageTexture.create_from_image(img)


func _mark_frost(skills) -> void:
	_grounds.clear()
	_frosts.clear()
	var held: Dictionary = {}
	if skills.field == null:
		_redraw_marks()
		return
	for raw_zone in skills.zones:
		var zone: Dictionary = raw_zone
		if str(zone.get("kind", "")) != "snow":
			continue
		var road := int(zone.get("lane", 1))
		_grounds.append({
			"x0": float(zone.get("x0", 0.0)),
			"x1": float(zone.get("x1", 0.0)),
			"y": float(skills.field.lane_y(road)),
		})
		for body in skills.field._bodies():
			if not skills._inside(body, zone):
				continue
			held[int(body.get_instance_id())] = body
	if float(skills.follow_left) > 0.0 and str(skills.follow_kind) == "ice":
		var reach: float = float(skills.field._blast_radius())
		var center: Vector2 = skills.follow_at
		for body in skills.field._bodies():
			if body == null or not is_instance_valid(body):
				continue
			if not ("alive" in body) or not body.alive:
				continue
			if body.position.distance_to(center) > reach:
				continue
			held[int(body.get_instance_id())] = body
	for body in skills.field._bodies():
		if body == null or not is_instance_valid(body):
			continue
		var key := int(body.get_instance_id())
		if held.has(key):
			body.set_meta("frost", 1.0)
			_frosts.append((body as Node2D).position)
		elif body.has_meta("frost"):
			body.set_meta("frost", 0.0)
	_redraw_marks()


func _redraw_marks() -> void:
	if _carpet != null and is_instance_valid(_carpet):
		_carpet.queue_redraw()
	if _shells != null and is_instance_valid(_shells):
		_shells.queue_redraw()


func _paint_carpet(ci: CanvasItem) -> void:
	for raw in _grounds:
		var band: Dictionary = raw
		var x0: float = float(band["x0"])
		var x1: float = float(band["x1"])
		var y: float = float(band["y"])
		var span := maxf(8.0, x1 - x0)
		ci.draw_rect(Rect2(x0, y - 7.0, span, 16.0), Color(0.86, 0.94, 1, 0.72))
		ci.draw_rect(Rect2(x0, y - 10.0, span, 5.0), Color(1, 1, 1, 0.95))
		var x := x0 + 8.0
		while x < x1:
			ci.draw_circle(Vector2(x, y + 1.0), 6.0, Color(1, 1, 1, 0.55))
			x += 22.0


func _paint_ice(ci: CanvasItem) -> void:
	var clock := float(Time.get_ticks_msec()) * 0.001
	for raw in _frosts:
		var feet: Vector2 = raw as Vector2
		var body := feet + Vector2(0, -28)
		ci.draw_circle(body, 18.0, Color(0.62, 0.88, 1, 0.28))
		var s := 0
		while s < 7:
			var ang := -2.6 + float(s) * 0.55 + sin(clock * 1.4 + float(s)) * 0.06
			var reach := 16.0 + float(s % 3) * 7.0
			var tip := body + Vector2(cos(ang), sin(ang)) * reach
			var side := Vector2(-sin(ang), cos(ang)) * 4.2
			var root := body + Vector2(cos(ang), sin(ang)) * 7.0
			ci.draw_colored_polygon(PackedVector2Array([root - side, tip, root + side]), Color(0.78, 0.94, 1, 0.94))
			ci.draw_line(root, tip, Color(1, 1, 1, 0.85), 1.5)
			s += 1
		ci.draw_arc(body, 15.0, 0.4, PI - 0.4, 10, Color(0.9, 0.98, 1, 0.7), 2.0)


func _drop(bag: Dictionary, want: Dictionary) -> void:
	var gone: Array = []
	for key in bag.keys():
		if want.has(key):
			continue
		var node = bag[key]
		if node != null and is_instance_valid(node):
			node.queue_free()
		gone.append(key)
	for key in gone:
		bag.erase(key)


class Carpet extends Node2D:
	var fx: Node = null

	func _draw() -> void:
		if fx != null:
			fx.call("_paint_carpet", self)


class Shells extends Node2D:
	var fx: Node = null

	func _draw() -> void:
		if fx != null:
			fx.call("_paint_ice", self)
