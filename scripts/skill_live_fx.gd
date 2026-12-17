extends Node2D

# Live particle effects for the weapon skills that still used flat shapes.
# The skill script still decides when damage happens. This node only follows that state.

const FirePuff = preload("res://scripts/fire_puff.gd")
const BlizzardFx = preload("res://scripts/blizzard_fx.gd")
const IceBlock = preload("res://scripts/ice_block_fx.gd")

var _bands: Dictionary = {}
var _rings: Dictionary = {}
var _leeches: Dictionary = {}
var _fires: Dictionary = {}
var _charge: GPUParticles2D = null
var _bolt: GPUParticles2D = null
var _pull: GPUParticles2D = null
var _magnet: GPUParticles2D = null
var _follow: GPUParticles2D = null
var _follow_kind := ""
var _motions: Dictionary = {}
var _warmed := false
var _ashes: Array = []
var _blizzard: Node2D = null
var _blocks: Dictionary = {}
var _skills = null


func sync_from(skills) -> void:
	_skills = skills
	if z_index < 600:
		z_as_relative = false
		z_index = 680
	queue_redraw()
	_sweep()
	if skills == null or skills.field == null:
		return
	_zones(skills)
	_walls(skills)
	_blizzard_of(skills)
	_bolt_of(skills)
	_pull_of(skills)
	_magnet_of(skills)
	_follow_of(skills)
	_charge_of(skills)
	_leech_of(skills)
	_fire_lanes(skills)


func flash(at: Vector2, element: String) -> void:
	var puff := _emitter(element, 18, 0.55, 18.0, true)
	puff.position = at
	puff.z_index = 560
	puff.set_meta("until", Time.get_ticks_msec() + 700)
	add_child(puff)
	_ashes.append(puff)


func _zones(skills) -> void:
	var want_band: Dictionary = {}
	var want_ring: Dictionary = {}
	for raw in skills.zones:
		var zone: Dictionary = raw
		var kind := str(zone.get("kind", ""))
		var key := int(zone.get("fx", -1))
		if key < 0 or kind == "tornado":
			continue
		var age := float(zone.get("age", 0.0))
		var show := true
		if kind == "spark" or kind == "net":
			var on := float(zone.get("on", 1.0))
			var off := float(zone.get("off", 1.0))
			var span := maxf(0.2, on + off)
			show = fmod(age, span) < on
		if kind == "snow":
			continue
		if kind == "net" or float(zone.get("radius", 0.0)) > 0.0:
			want_ring[key] = true
			_place_ring(key, zone, show, _element(kind))
		else:
			want_band[key] = true
			_place_band(skills, key, kind, zone, show)
	_drop_missing(_bands, want_band)
	_drop_missing(_rings, want_ring)


func _place_band(skills, key: int, kind: String, zone: Dictionary, show: bool) -> void:
	var element := _element(kind)
	var node := _bands.get(key, null) as GPUParticles2D
	if node == null or not is_instance_valid(node):
		node = _emitter(element, 22, 1.1, 10.0, false)
		node.z_index = 500
		add_child(node)
		_bands[key] = node
	var y: float = float(skills.field.lane_y(int(zone.get("lane", 1))))
	var x0 := float(zone.get("x0", 0.0))
	var x1 := float(zone.get("x1", 0.0))
	node.position = Vector2((x0 + x1) * 0.5, y)
	var mat := node.process_material as ParticleProcessMaterial
	if mat != null:
		mat.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_BOX
		mat.emission_box_extents = Vector3(maxf(12.0, absf(x1 - x0) * 0.5), 16.0, 1.0)
	node.emitting = show


func _place_ring(key: int, zone: Dictionary, show: bool, element: String) -> void:
	var node := _rings.get(key, null) as GPUParticles2D
	if node == null or not is_instance_valid(node):
		node = _emitter(element, 26, 0.8, 20.0, false)
		node.z_index = 530
		_orbit(node, 0.6, 1.4)
		add_child(node)
		_rings[key] = node
	node.position = Vector2(float(zone.get("cx", 0.0)), float(zone.get("cy", 0.0)))
	var mat := node.process_material as ParticleProcessMaterial
	if mat != null:
		mat.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_SPHERE
		mat.emission_sphere_radius = maxf(18.0, float(zone.get("radius", 40.0)))
	node.emitting = show


func _walls(skills) -> void:
	var want: Dictionary = {}
	for raw in skills.walls:
		var wall: Dictionary = raw
		var key := "%d:%d" % [int(wall.get("lane", 0)), int(float(wall.get("x", 0.0)))]
		want[key] = true
		var block = _blocks.get(key, null)
		if block == null or not is_instance_valid(block):
			block = IceBlock.new()
			block.z_as_relative = false
			add_child(block)
			_blocks[key] = block
		var y: float = float(skills.field.lane_y(int(wall.get("lane", 1))))
		block.position = Vector2(float(wall.get("x", 0.0)), y)
		block.z_index = int(y)
		block.ratio = clampf(float(wall.get("hp", 1.0)) / maxf(1.0, float(wall.get("max_hp", 1.0))), 0.0, 1.0)
		block.flash = float(wall.get("flash", 0.0))
		block.queue_redraw()
	var gone: Array = []
	for key in _blocks.keys():
		if want.has(key):
			continue
		var old = _blocks[key]
		if old != null and is_instance_valid(old) and old.has_method("collapse"):
			old.collapse()
		elif old != null and is_instance_valid(old):
			old.queue_free()
		gone.append(key)
	for key in gone:
		_blocks.erase(key)


func _blizzard_of(skills) -> void:
	if _blizzard == null or not is_instance_valid(_blizzard):
		_blizzard = BlizzardFx.new()
		add_child(_blizzard)
	_blizzard.sync(skills)


func _bolt_of(skills) -> void:
	# The ball is drawn as crackling bolts. The old flame puff hid that shape.
	_free_one(_bolt)
	_bolt = null
	if skills.bolt_left <= 0.0:
		return


func _pull_of(skills) -> void:
	if not skills.pull_on:
		_free_one(_pull)
		_pull = null
		return
	if _pull == null or not is_instance_valid(_pull):
		_pull = _emitter("dark", 30, 0.7, 36.0, false)
		_pull.z_index = 540
		_orbit(_pull, 1.2, 2.2)
		add_child(_pull)
	_pull.position = skills.pull_at


func _magnet_of(skills) -> void:
	if skills.magnet_left <= 0.0:
		_free_one(_magnet)
		_magnet = null
		return
	if _magnet == null or not is_instance_valid(_magnet):
		_magnet = _emitter("dark", 24, 0.8, 48.0, false)
		_magnet.z_index = 540
		_orbit(_magnet, 0.4, 0.9)
		add_child(_magnet)
	_magnet.position = skills.magnet_at
	var pulse := 1.45 if skills.magnet_gap > 0.85 else 1.0
	_magnet.scale = Vector2(pulse, pulse * 0.72)


func _follow_of(skills) -> void:
	if skills.follow_left <= 0.0 or skills.follow_kind == "fire" or skills.follow_kind == "spark":
		_free_one(_follow)
		_follow = null
		_follow_kind = ""
		return
	if _follow == null or not is_instance_valid(_follow) or _follow_kind != skills.follow_kind:
		_free_one(_follow)
		var element := "ice" if skills.follow_kind == "ice" else "lightning"
		_follow = _emitter(element, 32, 0.7, 20.0, false)
		_follow.z_index = 530
		add_child(_follow)
		_follow_kind = skills.follow_kind
	_follow.position = skills.follow_at
	var mat := _follow.process_material as ParticleProcessMaterial
	if mat != null:
		mat.emission_sphere_radius = float(skills.field._blast_radius())


func _charge_of(skills) -> void:
	var who = null
	var element := ""
	var wave := 0.0
	for raw in skills.field.skill_winds:
		var wind: Dictionary = raw
		var id := str(wind.get("id", ""))
		if _owns_cast(id):
			continue
		var body = wind.get("who", null)
		if body == null or not is_instance_valid(body):
			continue
		who = body
		element = _element(id)
		wave = clampf(float(wind.get("age", 0.0)) / maxf(0.05, float(wind.get("span", 0.7))), 0.0, 1.0)
	if who == null:
		_free_one(_charge)
		_charge = null
		return
	if _charge == null or not is_instance_valid(_charge) or str(_charge.get_meta("element", "")) != element:
		_free_one(_charge)
		_charge = _emitter(element, 20, 0.6, 16.0, false)
		_charge.z_index = 540
		_charge.set_meta("element", element)
		_orbit(_charge, 0.8, 1.6)
		add_child(_charge)
	_charge.position = who.position
	var k := lerpf(0.45, 1.15, wave)
	_charge.scale = Vector2(k, k)


func _leech_of(skills) -> void:
	var want: Dictionary = {}
	for body in skills.field._bodies():
		if body == null or not is_instance_valid(body):
			continue
		var key := int(body.get_instance_id())
		if float(skills.leech.get(key, 0.0)) <= 0.0:
			continue
		want[key] = true
		var node := _leeches.get(key, null) as GPUParticles2D
		if node == null or not is_instance_valid(node):
			node = _emitter("dark", 10, 0.8, 14.0, false)
			node.z_index = 520
			add_child(node)
			_leeches[key] = node
		node.position = body.position + Vector2(0, -18)
		node.emitting = true
	_drop_missing(_leeches, want)


func _fire_lanes(skills) -> void:
	var want: Dictionary = {}
	var dashes: Dictionary = {}
	var hazards: Array = skills.field.hazards
	var i := 0
	while i < hazards.size():
		var patch: Dictionary = hazards[i]
		var paint := str(patch.get("paint", ""))
		if paint == "fire_dash":
			var lane := int(patch.get("lane", 0))
			var x0 := float(patch.get("x0", 0.0))
			var x1 := float(patch.get("x1", 0.0))
			if not dashes.has(lane):
				dashes[lane] = {"x0": x0, "x1": x1, "y": float(patch.get("y", 0.0))}
			else:
				var span := dashes[lane] as Dictionary
				span["x0"] = minf(float(span.get("x0", x0)), x0)
				span["x1"] = maxf(float(span.get("x1", x1)), x1)
			i += 1
			continue
		if paint != "fire_shot":
			i += 1
			continue
		var shot_key := "lane:%d:%d" % [int(patch.get("lane", 0)), int(float(patch.get("x0", 0.0)))]
		want[shot_key] = true
		_seat_lane(shot_key, float(patch.get("x0", 0.0)), float(patch.get("x1", 0.0)), float(patch.get("y", 0.0)), 26)
		i += 1
	for lane in dashes.keys():
		var road := dashes[lane] as Dictionary
		var dash_key := "dash:%d" % int(lane)
		want[dash_key] = true
		var from_x := float(road.get("x0", 0.0))
		var to_x := float(road.get("x1", 0.0))
		var count := clampi(int(absf(to_x - from_x) / 14.0), 12, 56)
		_seat_lane(dash_key, from_x, to_x, float(road.get("y", 0.0)), count)
	_drop_missing(_fires, want)


func _seat_lane(key: String, x0: float, x1: float, y: float, count: int) -> void:
	var node := _fires.get(key, null) as GPUParticles2D
	if node == null or not is_instance_valid(node):
		node = _emitter("fire", count, 0.9, 12.0, false)
		node.z_index = 500
		var mat := node.process_material as ParticleProcessMaterial
		if mat != null:
			mat.gravity = Vector3(0, -36, 0)
		add_child(node)
		_fires[key] = node
	node.amount = count
	node.position = Vector2((x0 + x1) * 0.5, y)
	var mat2 := node.process_material as ParticleProcessMaterial
	if mat2 != null:
		mat2.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_BOX
		mat2.emission_box_extents = Vector3(maxf(16.0, absf(x1 - x0) * 0.5), 16.0, 1.0)
	node.emitting = true


func _owns_cast(id: String) -> bool:
	return id == "fire_tornado" or id == "fire_length" or id == "fire_self" or id == "fire_burst" or id == "fire_dash" or id == "blizzard" or id == "ice_castle" or id == "dark_ball" or id == "ex" or id == "ls" or id == "fz" or id == "en"


func _element(kind: String) -> String:
	if kind == "snow" or kind == "ice_road" or kind == "ice" or kind == "fz" or kind == "blizzard" or kind == "ice_castle" or kind == "ice_shot" or kind == "ice_rain" or kind == "ice_blade":
		return "ice"
	if kind == "spark" or kind == "net" or kind == "lightning" or kind == "storm" or kind == "lightning_ball" or kind == "lightning_shot" or kind == "lightning_field" or kind == "lightning_guard" or kind == "ls":
		return "lightning"
	if kind == "fire" or kind.begins_with("fire"):
		return "fire"
	if kind.find("dark") >= 0 or kind == "pull":
		return "dark"
	return "dark"


func _emitter(element: String, count: int, life: float, radius: float, once: bool) -> GPUParticles2D:
	_warm()
	var p := GPUParticles2D.new()
	p.process_material = _motion(element, radius)
	p.texture = FirePuff.flame_tex
	p.amount = count
	p.lifetime = life
	p.one_shot = once
	p.explosiveness = 0.9 if once else 0.0
	p.preprocess = 0.0 if once else 0.25
	p.emitting = not once
	p.local_coords = true
	p.visibility_rect = Rect2(-420, -180, 840, 320)
	p.z_as_relative = false
	if element == "lightning":
		var add := CanvasItemMaterial.new()
		add.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
		p.material = add
	if once:
		p.restart()
		p.emitting = true
	return p


func _motion(element: String, radius: float) -> ParticleProcessMaterial:
	if not _motions.has(element):
		var mat := ParticleProcessMaterial.new()
		mat.particle_flag_disable_z = true
		mat.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_SPHERE
		mat.direction = Vector3(0, -1, 0)
		mat.spread = 28.0
		mat.initial_velocity_min = 12.0
		mat.initial_velocity_max = 36.0
		mat.gravity = _gravity(element)
		mat.scale_min = 0.45
		mat.scale_max = 1.05
		mat.color_ramp = _ramp(element)
		_motions[element] = mat
	var copied := (_motions[element] as ParticleProcessMaterial).duplicate() as ParticleProcessMaterial
	copied.emission_sphere_radius = radius
	return copied


func _gravity(element: String) -> Vector3:
	if element == "ice":
		return Vector3(0, 40, 0)
	if element == "lightning":
		return Vector3(0, -10, 0)
	if element == "dark":
		return Vector3(0, -16, 0)
	return Vector3(0, -28, 0)


func _ramp(element: String) -> GradientTexture1D:
	var grad := Gradient.new()
	if element == "ice":
		grad.offsets = PackedFloat32Array([0.0, 0.45, 1.0])
		grad.colors = PackedColorArray([Color(0.95, 0.98, 1, 1), Color(0.55, 0.82, 1, 0.9), Color(0.7, 0.85, 1, 0)])
	elif element == "lightning":
		grad.offsets = PackedFloat32Array([0.0, 0.35, 1.0])
		grad.colors = PackedColorArray([Color(1, 1, 0.85, 1), Color(1, 0.86, 0.2, 0.9), Color(1, 0.7, 0.1, 0)])
	elif element == "dark":
		grad.offsets = PackedFloat32Array([0.0, 0.4, 1.0])
		grad.colors = PackedColorArray([Color(0.72, 0.45, 0.95, 1), Color(0.28, 0.08, 0.4, 0.85), Color(0.08, 0.02, 0.12, 0)])
	else:
		grad.offsets = PackedFloat32Array([0.0, 0.4, 1.0])
		grad.colors = PackedColorArray([Color(1, 0.95, 0.7, 1), Color(1, 0.4, 0.05, 0.9), Color(0.4, 0.08, 0.02, 0)])
	var tex := GradientTexture1D.new()
	tex.gradient = grad
	return tex


func _orbit(p: GPUParticles2D, a: float, b: float) -> void:
	var mat := p.process_material as ParticleProcessMaterial
	if mat == null:
		return
	mat.orbit_velocity_min = a
	mat.orbit_velocity_max = b


func _draw() -> void:
	if _skills == null:
		return
	if str(_skills.follow_kind) == "ice" and float(_skills.follow_left) > 0.0 and _skills.field != null:
		var ice_at: Vector2 = _skills.follow_at
		var reach: float = float(_skills.field._blast_radius())
		draw_circle(ice_at, reach, Color(0.82, 0.94, 1.0, 0.16))
		draw_arc(ice_at, reach, 0.0, TAU, 48, Color(0.96, 0.99, 1.0, 0.95), 4.0)
		draw_arc(ice_at, reach * 0.62, 0.0, TAU, 32, Color(0.75, 0.9, 1.0, 0.4), 2.0)
	var life: float = float(_skills.glow_life)
	if life > 0.02:
		var at: Vector2 = _skills.glow_at
		var glow := clampf(life / 0.9, 0.0, 1.0)
		draw_circle(at, 10.0 + (1.0 - glow) * 8.0, Color(1, 0.95, 0.7, 0.35 * glow))
		draw_arc(at, 22.0, 0, TAU, 16, Color(0.75, 0.9, 1, 0.9 * glow), 3.0)
	var ball_on := float(_skills.bolt_left) > 0.0
	var ball := Vector2.ZERO
	if ball_on:
		ball = _skills.bolt_at + Vector2(0, -42.0)
		_spark_ball(ball)
	for raw in _skills.arcs:
		var arc: Dictionary = raw
		var left: float = float(arc.get("life", 0.0))
		var span: float = maxf(0.05, float(arc.get("max", 0.5)))
		var fade := clampf(left / span, 0.0, 1.0)
		var a: Vector2 = arc.get("a", Vector2.ZERO) as Vector2
		var b: Vector2 = arc.get("b", Vector2.ZERO) as Vector2
		if ball_on and a.distance_squared_to(_skills.bolt_at) < 64.0:
			a = ball
		_jagged(a, b, fade, true)


func _spark_ball(at: Vector2) -> void:
	var tick := int(Time.get_ticks_msec() / 45)
	draw_circle(at, 24.0, Color(0.4, 0.65, 1.0, 0.22))
	draw_circle(at, 12.0, Color(0.75, 0.9, 1.0, 0.5))
	draw_circle(at, 5.0, Color(1.0, 1.0, 0.92, 0.95))
	var i := 0
	while i < 12:
		var ang := float(tick % 8) * 0.18 + float(i) * TAU / 12.0
		var long := 16.0 + float((i * 5 + tick) % 6) * 7.0
		var tip := at + Vector2(cos(ang), sin(ang)) * long
		_jagged(at, tip, 0.92, false)
		if i % 2 == 0:
			var mid := at.lerp(tip, 0.58)
			var fork := ang + (0.65 if (i + tick) % 4 < 2 else -0.65)
			_jagged(mid, mid + Vector2(cos(fork), sin(fork)) * (long * 0.5), 0.7, false)
		i += 1
	var ring := float(tick) * 0.35
	draw_arc(at, 16.0, ring, ring + 2.1, 8, Color(0.9, 0.97, 1.0, 0.85), 1.6)
	draw_arc(at, 16.0, ring + 3.4, ring + 5.0, 6, Color(1.0, 1.0, 0.85, 0.7), 1.2)


func _jagged(a: Vector2, b: Vector2, fade: float, branch: bool = true) -> void:
	if a.distance_squared_to(b) < 4.0:
		return
	var dir := b - a
	var n := Vector2(-dir.y, dir.x).normalized()
	var tick := int(Time.get_ticks_msec() / 50)
	var seed := float((tick * 17 + int(a.x) + int(b.y) * 3) % 360) * 0.02
	var pts := PackedVector2Array()
	pts.append(a)
	var steps := 7
	var step := 1
	while step < steps:
		var u := float(step) / float(steps)
		var wave := sin(u * PI)
		var wobble := sin(seed + float(step) * 2.1) * 16.0 * wave
		wobble += cos(seed * 1.3 + float(step) * 0.9) * 7.0 * wave
		pts.append(a.lerp(b, u) + n * wobble)
		step += 1
	pts.append(b)
	var i := 0
	while i < pts.size() - 1:
		draw_line(pts[i], pts[i + 1], Color(0.35, 0.6, 1.0, 0.45 * fade), 7.0)
		draw_line(pts[i], pts[i + 1], Color(0.75, 0.9, 1.0, fade), 2.6)
		draw_line(pts[i], pts[i + 1], Color(1.0, 1.0, 0.92, fade), 1.1)
		i += 1
	draw_circle(b, 4.0, Color(1.0, 0.98, 0.85, 0.9 * fade))
	if branch and a.distance_squared_to(b) > 2300.0 and pts.size() > 4:
		var mid: Vector2 = pts[3]
		var side := 1.0 if sin(seed * 4.0) >= 0.0 else -1.0
		var bud := mid + n * side * 26.0 + dir.normalized() * 12.0
		_jagged(mid, bud, fade * 0.75, false)


func _sweep() -> void:
	var now := Time.get_ticks_msec()
	var keep: Array = []
	for puff in _ashes:
		if puff == null or not is_instance_valid(puff):
			continue
		if now >= int(puff.get_meta("until", 0)):
			puff.queue_free()
		else:
			keep.append(puff)
	_ashes = keep


func _warm() -> void:
	if _warmed:
		return
	var puff := FirePuff.flame(1, 0.2, 1.0)
	puff.queue_free()
	_warmed = true


func _drop_missing(bag: Dictionary, want: Dictionary) -> void:
	var gone: Array = []
	for key in bag.keys():
		if want.has(key):
			continue
		_free_one(bag[key])
		gone.append(key)
	for key in gone:
		bag.erase(key)


func _free_one(node) -> void:
	if node != null and is_instance_valid(node):
		node.queue_free()
