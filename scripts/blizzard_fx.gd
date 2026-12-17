extends Node2D

var _gather: Dictionary = {}
var _storms: Dictionary = {}
var _dot: Texture2D
var _streak: Texture2D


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
		node.z_index = 540
		add_child(node)
		_gather[key] = node
	var y: float = float(skills.field.lane_y(road)) - 108.0
	node.position = Vector2((band.x + band.y) * 0.5, y)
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
		node.add_child(_cloud())
		node.add_child(_snow())
		node.add_child(_rain())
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
		mat.emission_box_extents = Vector3(half, 14.0, 1.0)
		p.emitting = true


func _cloud() -> GPUParticles2D:
	var p := _particles(_dot, 42, 1.8, false)
	var mat := p.process_material as ParticleProcessMaterial
	mat.direction = Vector3(0.2, -0.05, 0)
	mat.spread = 30.0
	mat.initial_velocity_min = 4.0
	mat.initial_velocity_max = 16.0
	mat.gravity = Vector3(0, -6, 0)
	mat.orbit_velocity_min = 0.05
	mat.orbit_velocity_max = 0.2
	mat.scale_min = 1.4
	mat.scale_max = 2.6
	mat.damping_min = 0.6
	mat.damping_max = 1.4
	mat.color_ramp = _ramp(Color(0.82, 0.9, 0.96, 0.55), Color(0.95, 0.97, 1, 0.35), Color(1, 1, 1, 0))
	p.z_index = 500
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
	p.z_index = 560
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
	p.z_index = 570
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
	_streak = _line()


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
