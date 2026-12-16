extends Node2D

const Stamp = preload("res://scripts/stamp_bake.gd")
const EnhanceFire = preload("res://scripts/enhance_fire.gd")

var velocity: Vector2 = Vector2.RIGHT
var damage: float = 0.0
var shooter_side: int = 0
var tint: Color = Color("f2d38a")
var traveled: float = 0.0
var max_dist: float = 360.0
var battle = null
var flying: bool = true
var lane: int = 0
var road_y: float = 0.0
var bold: bool = false
var hits_gate: bool = true
var homing: bool = false
var cosmetic: bool = false
var from_id: String = ""
var hazard: String = ""
var hazard_dmg: float = 0.0
var splash: float = 0.0
var shot_style: String = ""
var shot_owner = null
var trail: Array[Vector2] = []
var arc: bool = false
var gravity: float = 0.0
var flight: float = 0.0
var flight_max: float = 0.0
var aim_point: Vector2 = Vector2.ZERO
var _shaft: Sprite2D
var _flick_a: Sprite2D
var _flick_b: Sprite2D
var _flames: Array[Sprite2D] = []


func setup(from: Vector2, aim: Vector2, amount: float, side: int, color: Color, reach: float, road: int, field, heavy: bool = false, may_hit_gate: bool = true, seek_cross: bool = false, shot_from: String = "", hazard_kind: String = "", hazard_amount: float = 0.0, splash_reach: float = 0.0, style: String = "", owner = null) -> void:
	battle = field
	position = from
	damage = amount
	shooter_side = side
	tint = color
	max_dist = reach
	lane = road
	road_y = from.y
	bold = heavy
	hits_gate = may_hit_gate
	homing = seek_cross
	from_id = shot_from
	hazard = hazard_kind
	hazard_dmg = hazard_amount
	splash = splash_reach
	shot_style = style
	shot_owner = owner
	if style == "lance":
		_arm_lance(from, aim)
		z_index = 640
		return
	var delta := aim - from
	if not seek_cross:
		delta.y = 0.0
	if delta.length() < 1.0:
		delta = Vector2(1.0 if aim.x >= from.x else -1.0, 0.0)
	velocity = delta.normalized() * (760.0 if heavy else 640.0)
	z_index = 560 if heavy else 520


func _ready() -> void:
	Stamp.ensure()
	_shaft = Sprite2D.new()
	_shaft.centered = true
	_shaft.texture = Stamp.arrow_bold if bold else Stamp.arrow_tex
	_shaft.offset = Stamp.arrow_offset(bold)
	_shaft.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	_shaft.modulate = tint
	var dir := velocity.normalized()
	if dir == Vector2.ZERO:
		dir = Vector2.RIGHT
	_shaft.rotation = dir.angle()
	add_child(_shaft)
	if shot_style == "orb":
		_shaft.visible = false
	if arc:
		_shaft.visible = false
	if shot_style == "road":
		cosmetic = true
		_shaft.scale = Vector2(2.6, 2.6)
		call_deferred("_hit_road")
	if hazard == "fire" and from_id == "hero":
		EnhanceFire.ensure()
		var flame_i: int = 0
		while flame_i < 4:
			var flame: Sprite2D = Sprite2D.new()
			flame.centered = true
			flame.texture = EnhanceFire.flame_tex
			flame.region_enabled = true
			flame.region_filter_clip_enabled = true
			flame.region_rect = EnhanceFire.frame_rect(0, 2)
			flame.offset = Vector2(0.0, -float(EnhanceFire.CELL_H) * 0.5)
			flame.material = EnhanceFire.add_mat
			flame.visible = false
			flame.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
			add_child(flame)
			_flames.append(flame)
			flame_i += 1
	elif hazard == "fire":
		_flick_a = _dot()
		_flick_b = _dot()


func _process(delta: float) -> void:
	if not flying or battle == null or battle.finished or battle.paused:
		return
	if arc or shot_style == "orb":
		if arc:
			velocity.y += gravity * delta
			flight += delta
		queue_redraw()
	var step := velocity * delta
	var before_x := position.x
	position += step
	traveled += step.length()
	if arc and (flight >= flight_max or _passed_mark()):
		_land_lance()
		return
	if hazard == "fire":
		if from_id == "hero":
			trail.append(position)
			while trail.size() > 4:
				trail.pop_front()
		_sync_fire()
	if not cosmetic:
		if battle.has_method("wall_shot") and battle.wall_shot(before_x, position.x, lane, shooter_side, damage):
			battle.arm_strike(null, -2)
			_end()
			return
		battle.arm_strike(shot_owner, shooter_side)
		for foe in battle.hostile_targets(shooter_side):
			if _perch_miss(foe):
				continue
			if _hits(foe):
				var road := lane
				if "lane" in foe:
					road = int(foe.lane)
				var at := Vector2(float(foe.position.x), battle.lane_y(road))
				_drop_hazard(at, road)
				if splash > 0.0 and battle.has_method("splash_foes"):
					battle.splash_foes(at, road, damage, shooter_side, splash)
					battle.poof(at, Color("e7eef6"))
				else:
					foe.take_damage(damage, false, from_id, max_dist)
				battle.arm_strike(null, -2)
				_end()
				return
		if hits_gate and _gate_on_step(before_x):
			return
		battle.arm_strike(null, -2)
	if traveled >= max_dist:
		queue_free()


func _perch_miss(foe) -> bool:
	if from_id == "archer":
		return false
	if foe != null and foe.has_method("is_perched") and foe.is_perched():
		return true
	return false


func _gate_on_step(before_x: float) -> bool:
	var gate = battle.gate_for_attacker(shooter_side)
	if gate == null or gate.hp <= 0.0:
		return false
	var front := float(gate.front_x)
	var low := minf(before_x, position.x) - 22.0
	var high := maxf(before_x, position.x) + 22.0
	if front < low or front > high:
		return false
	var gate_at := Vector2(front, road_y)
	_drop_hazard(gate_at, lane)
	gate.take_damage(damage)
	if splash > 0.0 and battle.has_method("splash_foes"):
		battle.splash_foes(gate_at, lane, damage, shooter_side, splash)
	battle.arm_strike(null, -2)
	_end()
	return true


func _hits(foe) -> bool:
	var dx: float = foe.position.x - position.x
	if dx * velocity.x < -10.0:
		return false
	if battle.is_boss(foe):
		return absf(dx) <= 56.0
	if homing and battle.is_berserker(foe):
		return Vector2(dx, foe.position.y - position.y).length() <= 26.0
	if int(foe.lane) != lane:
		return false
	if abs(position.y - road_y) > 30.0:
		return false
	return abs(dx) <= 20.0


func _drop_hazard(at: Vector2, road: int) -> void:
	if hazard == "" or battle == null or not battle.has_method("lay_hazard"):
		return
	battle.lay_hazard(hazard, road, at, 3.0, hazard_dmg, shooter_side, hazard == "fire")


func _hit_road() -> void:
	if battle != null and battle.has_method("strike_road"):
		battle.strike_road(lane, damage, shooter_side, shot_owner, from_id)


func _arm_lance(from: Vector2, aim: Vector2) -> void:
	arc = true
	aim_point = aim
	road_y = aim.y
	max_dist = 4000.0
	var dx := aim.x - from.x
	var span := maxf(absf(dx), 48.0)
	flight_max = clampf(span / 540.0, 0.38, 1.05)
	var arc_h := clampf(span * 0.28, 56.0, 150.0)
	var mid_y := minf(from.y, aim.y) - arc_h
	gravity = 4.0 * (aim.y - 2.0 * mid_y + from.y) / (flight_max * flight_max)
	var vy := (aim.y - from.y) / flight_max - 0.5 * gravity * flight_max
	velocity = Vector2(dx / flight_max, vy)


func _passed_mark() -> bool:
	if flight < flight_max * 0.45:
		return false
	var past := (position.x - aim_point.x) * velocity.x
	return past > 16.0 and absf(position.y - road_y) < 42.0


func _land_lance() -> void:
	if not flying or battle == null:
		return
	flying = false
	var best = null
	var best_d := 42.0
	for foe in battle.hostile_targets(shooter_side):
		if _perch_miss(foe):
			continue
		if not battle.is_boss(foe) and int(foe.lane) != lane:
			continue
		var gap := absf(float(foe.position.x) - aim_point.x)
		if gap < best_d:
			best_d = gap
			best = foe
	battle.arm_strike(shot_owner, shooter_side)
	if splash > 0.0 and battle.has_method("splash_foes"):
		battle.splash_foes(aim_point, lane, damage, shooter_side, splash)
		battle.poof(aim_point, Color("e7eef6"))
		if hits_gate:
			var splash_gate = battle.gate_for_attacker(shooter_side)
			if splash_gate != null and splash_gate.hp > 0.0 and absf(splash_gate.front_x - aim_point.x) <= 36.0:
				splash_gate.take_damage(damage)
		battle.arm_strike(null, -2)
		_end()
		return
	if best != null:
		best.take_damage(damage, false, from_id, max_dist)
	elif hits_gate:
		var gate = battle.gate_for_attacker(shooter_side)
		if gate != null and gate.hp > 0.0 and absf(gate.front_x - aim_point.x) <= 36.0:
			gate.take_damage(damage)
	battle.arm_strike(null, -2)
	_end()


func _draw() -> void:
	if shot_style == "orb" and flying:
		var rim := tint.lightened(0.42)
		if tint.get_luminance() < 0.18:
			rim = Color(0.78, 0.74, 0.86)
		draw_circle(Vector2.ZERO, 13.0, rim)
		draw_circle(Vector2.ZERO, 9.5, tint)
		draw_circle(Vector2(-3.0, -3.2), 3.2, rim.lightened(0.25))
		return
	if not arc or not flying:
		return
	var shade := Vector2(0.0, road_y - position.y)
	draw_circle(shade, 6.0, Color(0, 0, 0, 0.22))
	var dir := velocity
	if dir.length() < 1.0:
		dir = Vector2.RIGHT
	else:
		dir = dir.normalized()
	var tail := -dir * 18.0
	var neck := dir * 8.0
	var tip := dir * 22.0
	var side := Vector2(-dir.y, dir.x)
	draw_line(tail, neck, Color("8a6844"), 3.6)
	draw_colored_polygon(PackedVector2Array([
		neck + side * 3.4,
		neck - side * 3.4,
		tip,
	]), Color("e7eef6"))


func _end() -> void:
	flying = false
	Sfx.play("hit", randf_range(1.02, 1.18), -8.0)
	queue_free()


func _dot() -> Sprite2D:
	var sprite := Sprite2D.new()
	sprite.texture = Stamp.disc_tex
	sprite.centered = true
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	add_child(sprite)
	return sprite


func _sync_fire() -> void:
	var dir := velocity.normalized()
	if dir == Vector2.ZERO:
		dir = Vector2.RIGHT
	if _flick_a != null:
		var tail := 14.0
		var flick := sin(Time.get_ticks_msec() * 0.02) * 3.0
		_flick_a.position = -dir * tail * 0.45 + Vector2(flick, -3.0)
		_flick_a.scale = Vector2.ONE * (3.2 / Stamp.disc_r)
		_flick_a.modulate = Color("ffb15a")
		_flick_b.position = -dir * tail * 0.75
		_flick_b.scale = Vector2.ONE * (2.2 / Stamp.disc_r)
		_flick_b.modulate = Color("ff7a2a")
		return
	var count: int = trail.size()
	var i: int = 0
	while i < _flames.size():
		var flame: Sprite2D = _flames[i]
		if i >= count:
			flame.visible = false
			i += 1
			continue
		var spot: Vector2 = trail[i] - position
		var fade: float = float(i + 1) / float(maxi(count, 1))
		var pulse: float = 0.65 + fade * 0.55
		var frame: int = int(Time.get_ticks_msec() / 90) + i
		flame.visible = true
		flame.position = spot
		flame.region_rect = EnhanceFire.frame_rect(0, frame % EnhanceFire.FRAMES)
		flame.scale = Vector2(0.34 * pulse, 0.48 * pulse)
		flame.modulate = Color(1.0, 1.0, 1.0, 0.45 + fade * 0.45)
		i += 1
