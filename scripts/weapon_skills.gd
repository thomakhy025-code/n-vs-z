extends RefCounted

const ArmoryScript = preload("res://scripts/armory.gd")
const Catalog = preload("res://scripts/unit_catalog.gd")
const Painter = preload("res://scripts/painter.gd")
const FireTornadoFx = preload("res://scripts/fire_tornado_fx.gd")
const FireLengthFx = preload("res://scripts/fire_length_fx.gd")
const FireNovaFx = preload("res://scripts/fire_nova_fx.gd")
const FireAuraFx = preload("res://scripts/fire_aura_fx.gd")
const SkillLive = preload("res://scripts/skill_live_fx.gd")
const FireDashFx = preload("res://scripts/fire_dash_fx.gd")
const FireArrowRain = preload("res://scripts/fire_arrow_rain.gd")
const ShotArrowFx = preload("res://scripts/shot_arrow_fx.gd")
const LightningFieldFx = preload("res://scripts/lightning_field_fx.gd")

var field = null
var zones: Array = []
var walls: Array = []
var gag: Dictionary = {}
var leech: Dictionary = {}
var blade_left: float = 0.0
var blade_who = null
var guard_left: float = 0.0
var guard_who = null
var dash_left: float = 0.0
var tornado_fx: Node2D = null
var length_fx: Dictionary = {}
var self_charge: Node2D = null
var dash_who = null
var dash_amount: float = 0.0
var dash_hit: Dictionary = {}
var dash_crumb: float = 0.0
var length_left: int = 0
var length_gap: float = 0.0
var length_who = null
var length_amount: float = 0.0
var length_lane: int = 1
var bolt_left: float = 0.0
var bolt_gap: float = 0.0
var bolt_who = null
var bolt_amount: float = 0.0
var bolt_at: Vector2 = Vector2.ZERO
var arcs: Array = []
var glow_at: Vector2 = Vector2.ZERO
var glow_life: float = 0.0
var magnet_left: float = 0.0
var magnet_gap: float = 0.0
var magnet_who = null
var magnet_amount: float = 0.0
var magnet_at: Vector2 = Vector2.ZERO
var follow_left: float = 0.0
var follow_gap: float = 0.0
var follow_kind: String = ""
var follow_who = null
var follow_amount: float = 0.0
var follow_at: Vector2 = Vector2.ZERO
var pull_on: bool = false
var pull_who = null
var pull_at: Vector2 = Vector2.ZERO
var pull_amount: float = 0.0
var pull_dist: Dictionary = {}
var pull_lane: Dictionary = {}
var net_tag: int = 0
var fx_serial: int = 0
var live: Node2D = null
var burst_aura: Node2D = null
var burst_rain: Node2D = null
var spark_fx: Node2D = null
var burst_burn: Dictionary = {}
var dash_fx: Node2D = null


func bind(battle) -> void:
	field = battle


func on_cast(wind: Dictionary) -> void:
	var id := str(wind.get("id", ""))
	if id != "dark_ball":
		return
	var who = wind.get("who", null)
	if not _living(who):
		return
	pull_on = true
	pull_who = who
	pull_amount = float(wind.get("amount", 0.0))
	pull_at = _road_center(who)
	pull_dist.clear()
	pull_lane.clear()
	for body in _foes(who):
		var key := int(body.get_instance_id())
		pull_dist[key] = body.position.distance_to(pull_at)
		pull_lane[key] = int(body.lane)


func release(wind: Dictionary) -> void:
	var id := str(wind.get("id", ""))
	var who = wind.get("who", null)
	if not _living(who):
		return
	var amount := float(wind.get("amount", 0.0))
	match id:
		"fire_self":
			_self_burst(who, amount)
		"fire_dash":
			_start_dash(who, amount)
		"ice_blade":
			_start_blade(who)
		"lightning_guard":
			_start_net(who, amount)
		"dark_team":
			_summon_shadows(who)
		"dark_turn":
			_turn_enemy(who)
		"fire_length":
			_start_length(who, amount)
		"fire_tornado":
			_start_tornado(who, amount)
		"blizzard":
			_start_blizzard(who, amount)
		"ice_castle":
			_start_walls(who)
		"storm":
			_cast_storm(who, amount)
		"lightning_ball":
			_start_ball(who, amount)
		"dark_ball":
			_loose_ball(who, amount)
		"dark_blood":
			_grant_blood(who, amount)
		"fire_shot":
			_lane_shot(who, amount, "fire")
		"fire_burst":
			_start_follow(who, amount, "fire", wind)
		"ice_shot":
			_lane_shot(who, amount, "ice")
		"ice_rain":
			_start_follow(who, amount, "ice", wind)
		"lightning_shot":
			_lane_shot(who, amount, "lightning")
		"lightning_field":
			_start_follow(who, amount, "spark", wind)
		"dark_shot":
			_lane_shot(who, amount, "dark")
		"dark_magnet":
			_start_magnet(who, amount)
		_:
			pass


func tick(delta: float) -> void:
	if field == null:
		return
	_tick_clocks(delta)
	_tick_zones(delta)
	_tick_walls(delta)
	_tick_length(delta)
	_tick_bolts(delta)
	_tick_arcs(delta)
	_tick_magnet(delta)
	_tick_follow(delta)
	_tick_blade(delta)
	if _busy():
		field.queue_redraw()
	_sync_tornado()
	_sync_length()
	_sync_self()
	_sync_burst()
	_sync_spark()
	_sync_dash()
	_sync_live()


func nudge(body, delta: float) -> void:
	if field == null or delta <= 0.0 or not _living(body):
		return
	if pull_on:
		_pull_ball(body, delta)
	for zone in zones:
		if not bool(zone.get("pull", false)):
			continue
		if str(zone.get("kind", "")) == "tornado" and not _is_foe(zone, body):
			continue
		_pull_toward(body, Vector2(float(zone.get("cx", 0.0)), float(zone.get("cy", 0.0))), float(zone.get("speed", 220.0)), delta)
	if magnet_left > 0.0:
		_pull_toward(body, magnet_at, 180.0, delta)
	_hold_wall(body)


func pace_of(body) -> float:
	if not _living(body):
		return 1.0
	var pace := 1.0
	for zone in zones:
		if not _inside(body, zone):
			continue
		var kind := str(zone.get("kind", ""))
		if kind == "ice_road":
			if _is_foe(zone, body):
				pace = minf(pace, 0.5)
			else:
				pace = maxf(pace, 2.0)
		elif kind == "snow" and _is_foe(zone, body):
			pace = minf(pace, 0.5)
	return pace


func strike_of(body) -> float:
	if not _living(body):
		return 1.0
	for zone in zones:
		if str(zone.get("kind", "")) != "ice_road":
			continue
		if _inside(body, zone) and _is_foe(zone, body):
			return 0.5
	return 1.0


func is_gagged(body) -> bool:
	if body == null or not is_instance_valid(body):
		return false
	return float(gag.get(int(body.get_instance_id()), 0.0)) > 0.0


func guarding(body) -> bool:
	return guard_left > 0.0 and body == guard_who


func blade_power(body) -> float:
	if blade_left > 0.0 and body == blade_who:
		return 2.0
	return 1.0


func blade_reach(body) -> float:
	if blade_left > 0.0 and body == blade_who:
		return 4.0
	return 1.0


func drive(body, delta: float) -> bool:
	if dash_left <= 0.0 or body != dash_who or not _living(body):
		return false
	var goal := _home_x(1 if int(body.side) == 0 else 0)
	var before: float = body.position.x
	body.position.x = move_toward(before, goal, 980.0 * delta)
	body.facing = 1.0 if goal >= before else -1.0
	if absf(body.position.x - dash_crumb) >= 34.0:
		dash_crumb = body.position.x
		_crumb(body)
	_dash_touch(body)
	dash_left = maxf(0.0, dash_left - delta)
	if absf(body.position.x - goal) <= 6.0:
		dash_left = 0.0
	if dash_left <= 0.0:
		_finish_dash(body)
	return true


func blocks(body, next_x: float) -> bool:
	if not _living(body) or not ("lane" in body):
		return false
	var now: float = body.position.x
	for wall in walls:
		if int(wall.get("lane", -1)) != int(body.lane):
			continue
		if int(wall.get("side", -2)) == int(body.side):
			continue
		var x := float(wall.get("x", now))
		if (now - x) * (next_x - x) < 0.0:
			return true
	return false


func wall_shot(before_x: float, now_x: float, lane: int, side: int, damage: float) -> bool:
	var i := walls.size() - 1
	while i >= 0:
		var wall: Dictionary = walls[i]
		if int(wall.get("lane", -1)) != lane or int(wall.get("side", -2)) == side:
			i -= 1
			continue
		var x := float(wall.get("x", 0.0))
		if (before_x - x) * (now_x - x) > 0.0 and absf(now_x - x) > 8.0:
			i -= 1
			continue
		wall["hp"] = float(wall.get("hp", 0.0)) - maxf(1.0, damage)
		wall["flash"] = 0.16
		walls[i] = wall
		_chip(Vector2(x, field.lane_y(lane)), damage)
		if float(wall["hp"]) <= 0.0:
			walls.remove_at(i)
			_shards(Vector2(x, field.lane_y(lane)))
		return true
	return false


func wall_ahead(body, reach: float) -> bool:
	return _wall_on(body, reach) >= 0


func wall_between(body, target) -> bool:
	if body == null or target == null or not is_instance_valid(target) or not ("position" in body) or not ("position" in target):
		return false
	if "lane" in target and "lane" in body and int(target.lane) != int(body.lane) and not field.is_boss(target):
		return false
	var low := minf(float(body.position.x), float(target.position.x))
	var high := maxf(float(body.position.x), float(target.position.x))
	for wall in walls:
		if int(wall.get("lane", -1)) != int(body.lane):
			continue
		if int(wall.get("side", -2)) == int(body.side):
			continue
		var x := float(wall.get("x", 0.0))
		if x > low + 6.0 and x < high - 6.0:
			return true
	return false


func wall_point(body, reach: float) -> Vector2:
	var at := _wall_on(body, reach)
	if at < 0 or body == null:
		return body.position if body != null else Vector2.ZERO
	var wall: Dictionary = walls[at]
	return Vector2(float(wall.get("x", 0.0)), field.lane_y(int(wall.get("lane", 1))))


func wall_strike(body, amount: float) -> bool:
	var at := _wall_on(body, 220.0)
	if at < 0:
		return false
	var wall: Dictionary = walls[at]
	var x := float(wall.get("x", 0.0))
	var lane := int(wall.get("lane", 1))
	wall["hp"] = float(wall.get("hp", 0.0)) - maxf(1.0, amount)
	wall["flash"] = 0.2
	walls[at] = wall
	var pos := Vector2(x, field.lane_y(lane))
	_chip(pos, amount)
	if float(wall["hp"]) <= 0.0:
		walls.remove_at(at)
		_shards(pos)
	return true


func _wall_on(body, reach: float) -> int:
	if not _living(body) or not ("position" in body) or not ("side" in body) or not ("lane" in body):
		return -1
	var face := 1.0 if int(body.side) == 0 else -1.0
	var best := -1
	var best_d := reach + 16.0
	var i := 0
	while i < walls.size():
		var wall: Dictionary = walls[i]
		if int(wall.get("lane", -1)) == int(body.lane) and int(wall.get("side", -2)) != int(body.side):
			var dx := (float(wall.get("x", 0.0)) - float(body.position.x)) * face
			if dx > 4.0 and dx <= best_d:
				best = i
				best_d = dx
		i += 1
	return best


func _chip(at: Vector2, amount: float) -> void:
	if amount <= 0.0:
		return
	field.float_text(at + Vector2(0, -96), str(int(round(amount))), Color("d7f4ff"))


func on_harm(owner, amount: float) -> void:
	if owner == null or not is_instance_valid(owner) or amount <= 0.0:
		return
	var key := int(owner.get_instance_id())
	if float(leech.get(key, 0.0)) <= 0.0:
		return
	_heal(owner, amount * 0.25)


func draw(node: Node2D) -> void:
	_draw_winds(node)


func _tick_clocks(delta: float) -> void:
	var drop: Array = []
	for key in gag.keys():
		var left := float(gag[key]) - delta
		if left <= 0.0:
			drop.append(key)
		else:
			gag[key] = left
	for key in drop:
		gag.erase(key)
	drop.clear()
	for key in leech.keys():
		var left := float(leech[key]) - delta
		if left <= 0.0:
			drop.append(key)
		else:
			leech[key] = left
	for key in drop:
		leech.erase(key)
	guard_left = maxf(0.0, guard_left - delta)
	if guard_left <= 0.0:
		guard_who = null


func _tick_zones(delta: float) -> void:
	var write := 0
	var i := 0
	while i < zones.size():
		var zone: Dictionary = zones[i]
		var follow = zone.get("follow", null)
		if follow != null and is_instance_valid(follow):
			zone["cx"] = follow.position.x
			zone["cy"] = follow.position.y
		zone["left"] = float(zone.get("left", 0.0)) - delta
		zone["age"] = float(zone.get("age", 0.0)) + delta
		if float(zone["left"]) <= 0.0:
			i += 1
			continue
		_zone_effect(zone, delta)
		zones[write] = zone
		write += 1
		i += 1
	if write < zones.size():
		zones.resize(write)
	_refresh_dark(delta)


func _zone_effect(zone: Dictionary, delta: float) -> void:
	var kind := str(zone.get("kind", ""))
	if kind == "tornado":
		var tick := float(zone.get("tick", 0.0)) - delta
		if tick <= 0.0:
			tick = 0.5
			for body in _foes(zone.get("owner", null)):
				if _inside(body, zone):
					_hit(zone.get("owner", null), body, float(zone.get("dmg", 0.0)) * 0.25, "fire")
		zone["tick"] = tick
	elif kind == "snow":
		for body in _foes(zone.get("owner", null)):
			if not _inside(body, zone):
				if body.has_meta("snow_t"):
					body.remove_meta("snow_t")
				continue
			var held := float(body.get_meta("snow_t", 0.0)) + delta
			body.set_meta("snow_t", held)
			if held >= 2.0 and not bool(body.get_meta("snow_done", false)):
				body.set_meta("snow_done", true)
				_numb(body, 2.0, false)
	elif kind == "spark" or kind == "net":
		var on := float(zone.get("on", 1.0))
		var off := float(zone.get("off", 1.0))
		var span := maxf(0.2, on + off)
		var tag := str(zone.get("tag", ""))
		for body in _foes(zone.get("owner", null)):
			var clock_key := "spark_" + tag
			if not _inside(body, zone):
				if body.has_meta(clock_key):
					body.remove_meta(clock_key)
				continue
			var held := float(body.get_meta(clock_key, 0.0)) + delta
			body.set_meta(clock_key, held)
			if fmod(held, span) < on:
				_numb(body, 0.25, true)
			if kind == "net" and not bool(body.get_meta("net_" + tag, false)):
				body.set_meta("net_" + tag, true)
				_hit(zone.get("owner", null), body, float(zone.get("dmg", 0.0)), "lightning")


func _refresh_dark(delta: float) -> void:
	if field == null:
		return
	for body in field._bodies():
		if not _living(body):
			continue
		var standing := false
		var rate := 0.0
		for zone in zones:
			if str(zone.get("kind", "")) != "dark_road":
				continue
			if not _inside(body, zone) or _is_foe(zone, body):
				continue
			standing = true
			rate += float(zone.get("heal", 0.0))
		if rate > 0.0:
			var bank := float(body.get_meta("dark_bank", 0.0)) + rate * delta
			if bank >= maxf(rate, 1.0):
				_heal(body, bank)
				bank = 0.0
			body.set_meta("dark_bank", bank)
		_set_rank(body, standing)


func _tick_walls(delta: float) -> void:
	var write := 0
	for wall in walls:
		wall["left"] = float(wall.get("left", 0.0)) - delta
		wall["flash"] = maxf(0.0, float(wall.get("flash", 0.0)) - delta)
		if float(wall["left"]) <= 0.0 or float(wall.get("hp", 0.0)) <= 0.0:
			_shards(Vector2(float(wall.get("x", 0.0)), field.lane_y(int(wall.get("lane", 1)))))
			continue
		walls[write] = wall
		write += 1
	if write < walls.size():
		walls.resize(write)


func _tick_length(delta: float) -> void:
	if length_left <= 0 or not _living(length_who):
		length_left = 0
		return
	length_gap -= delta
	if length_gap > 0.0:
		return
	length_gap = 0.45
	length_left -= 1
	_burn_lane(length_who, length_lane, length_amount, 5.0)


func _tick_bolts(delta: float) -> void:
	if bolt_left <= 0.0 or not _living(bolt_who):
		bolt_left = 0.0
		return
	bolt_left -= delta
	bolt_gap -= delta
	if bolt_gap > 0.0:
		return
	bolt_gap = 0.5
	var roads := maxi(field.lane_ys.size(), 1)
	var road := 0
	while road < roads:
		var nearest = _nearest_on(bolt_who, road, true)
		if nearest != null:
			_hit(bolt_who, nearest, bolt_amount, "lightning")
			_numb(nearest, 1.0, true)
			_fx().flash(nearest.position, "lightning")
			_arc(bolt_at, nearest.position + Vector2(0, -24.0), 0.48)
		road += 1


func _tick_magnet(delta: float) -> void:
	if magnet_left <= 0.0:
		return
	magnet_left -= delta
	magnet_gap -= delta
	if magnet_gap <= 0.0:
		magnet_gap = 1.0
		_fx().flash(magnet_at, "dark")
		for body in field._bodies():
			if _living(body):
				_hit(magnet_who, body, magnet_amount / 5.0, "dark")
	if magnet_left > 0.0:
		return
	var nearest = null
	var best := 99999.0
	for body in field._bodies():
		if not _living(body):
			continue
		var dist: float = body.position.distance_to(magnet_at)
		if dist < best:
			best = dist
			nearest = body
	if nearest != null:
		_eliminate(nearest)


func _tick_follow(delta: float) -> void:
	if follow_left <= 0.0 or not _living(follow_who):
		follow_left = 0.0
		follow_kind = ""
		return
	follow_left -= delta
	if follow_kind != "fire" and field.get_viewport() != null and not field.puppet:
		follow_at = field.get_viewport().get_mouse_position()
	var radius: float = field._blast_radius()
	if follow_kind == "spark":
		for body in _foes(follow_who):
			if body.position.distance_to(follow_at) <= radius:
				_numb(body, 1.5, true)
		return
	follow_gap -= delta
	if follow_gap > 0.0:
		return
	follow_gap = 1.0
	for body in _foes(follow_who):
		if body.position.distance_to(follow_at) <= radius:
			_hit(follow_who, body, follow_amount * 0.5, follow_kind)
	if follow_kind == "ice":
		_add_zone({
			"kind": "ice_road",
			"lane": -1,
			"cx": follow_at.x,
			"cy": follow_at.y,
			"radius": radius,
			"x0": follow_at.x - radius,
			"x1": follow_at.x + radius,
			"left": 5.0,
			"side": int(follow_who.side),
			"owner": follow_who,
		})
	if follow_left <= 0.0:
		follow_kind = ""


func _tick_blade(delta: float) -> void:
	if blade_left <= 0.0:
		return
	blade_left = maxf(0.0, blade_left - delta)
	if blade_left > 0.0 or not _living(blade_who):
		return
	blade_who.look["element"] = str(field.blade_element)
	blade_who.look["wide"] = 0


func _self_burst(who, amount: float) -> void:
	var radius: float = field.road_cover(who.position)
	field._hurt_circle(who, who.position, radius, amount)
	field._lay_fire_circle(who.position, radius, 3.0, field.ember_damage(), who, "fire_self")
	field._note_burst_at(who.position, radius, false)
	var nova := FireNovaFx.new()
	nova.position = who.position
	nova.setup(radius)
	field.add_child(nova)


func _start_dash(who, amount: float) -> void:
	dash_who = who
	dash_left = 2.4
	dash_amount = amount
	dash_hit.clear()
	dash_crumb = who.position.x
	_slash_near(who, amount)
	_crumb(who)


func _start_blade(who) -> void:
	blade_who = who
	blade_left = 7.0
	who.look["element"] = "ice"
	who.look["wide"] = 1


func _start_net(who, amount: float) -> void:
	net_tag += 1
	guard_who = who
	guard_left = 8.0
	var reach := 78.0
	if "attack_reach" in who:
		reach = float(who.attack_reach)
	_add_zone({
		"kind": "net",
		"lane": -1,
		"cx": who.position.x,
		"cy": who.position.y,
		"radius": reach * 2.0,
		"left": 8.0,
		"side": int(who.side),
		"owner": who,
		"follow": who,
		"on": 1.0,
		"off": 1.0,
		"dmg": amount,
		"tag": str(net_tag),
	})


func _summon_shadows(who) -> void:
	var lane := int(who.lane)
	var side := int(who.side)
	var taken := field.living_absorber(side) != null
	var i := 0
	for raw in field.loadout:
		var id := str(raw)
		if id == "absorber" and taken:
			continue
		var entry: Dictionary = Catalog.find_in(field.player_roster, id)
		if entry.is_empty():
			continue
		var copy := entry.duplicate()
		copy["shadow"] = true
		var back := 48.0 + float(i) * 28.0
		var at: Vector2 = who.position + Vector2(-back if side == 0 else back, 0.0)
		field.spawn_shadow(copy, side, lane, at)
		_fx().flash(at, "dark")
		if id == "absorber":
			taken = true
		i += 1
	field.refresh_sides()


func _turn_enemy(who) -> void:
	var foe = _nearest_any(who)
	if foe == null:
		return
	var blocked := false
	if "data" in foe and str(foe.data.get("id", "")) == "absorber" and field.living_absorber(int(who.side)) != null:
		blocked = true
	if not blocked and float(foe.hp) < float(who.hp):
		foe.side = int(who.side)
		foe.facing = 1.0 if int(who.side) == 0 else -1.0
		field.paint_shadow(foe)
		field.refresh_sides()
		_fx().flash(foe.position, "dark")
		return
	var blood := float(who.hp)
	_hit(who, foe, blood, "dark")
	_fx().flash(foe.position, "dark")
	if who.has_method("fall"):
		who.fall()


func _start_length(who, amount: float) -> void:
	length_who = who
	length_amount = amount
	length_lane = int(who.lane)
	length_left = 4
	length_gap = 0.45
	_burn_lane(who, length_lane, amount, 5.0)


func _start_tornado(who, amount: float) -> void:
	var at := _field_center()
	_add_zone({
		"kind": "tornado",
		"lane": -1,
		"cx": at.x,
		"cy": at.y,
		"radius": field._blast_radius(),
		"left": 6.0,
		"side": int(who.side),
		"owner": who,
		"pull": true,
		"speed": 260.0,
		"dmg": amount,
		"tick": 0.2,
	})


func _start_blizzard(who, amount: float) -> void:
	var roads := _busiest(who)
	for road in roads:
		var band := _busy_quarter(who, int(road))
		var zone := {
			"kind": "snow",
			"lane": int(road),
			"x0": band.x,
			"x1": band.y,
			"left": 10.0,
			"side": int(who.side),
			"owner": who,
		}
		_add_zone(zone)
		for body in _foes(who):
			if _inside(body, zone):
				_hit(who, body, amount, "ice")


func _start_walls(who) -> void:
	var lane := int(who.lane)
	var side := int(who.side)
	var dir := 1.0 if side == 0 else -1.0
	var blood := maxf(1.0, float(who.hp))
	var i := 1
	while i <= 3:
		var x := clampf(who.position.x + dir * 72.0 * float(i), field.player_front + 20.0, field.enemy_front - 20.0)
		walls.append({
			"x": x,
			"lane": lane,
			"hp": blood,
			"max_hp": blood,
			"side": side,
			"left": 15.0,
		})
		i += 1


func _cast_storm(who, amount: float) -> void:
	var foes := _foes(who)
	if foes.is_empty():
		return
	var origin: Vector2 = who.position + Vector2(0, -34.0)
	glow_at = origin
	glow_life = 0.9
	var ray := 0
	while ray < 6:
		var ang := TAU * float(ray) / 6.0
		_arc(origin, origin + Vector2(cos(ang), sin(ang)) * 46.0, 0.9)
		ray += 1
	var each := amount / float(foes.size())
	for body in foes:
		_hit(who, body, each, "lightning")
		_numb(body, 1.5, true)
		_fx().flash(body.position, "lightning")
		_arc(origin, body.position + Vector2(0, -24.0), 0.75)


func _start_ball(who, amount: float) -> void:
	bolt_who = who
	bolt_amount = amount
	bolt_left = 8.0
	bolt_gap = 0.15
	var home := _home_x(1 if int(who.side) == 0 else 0)
	bolt_at = Vector2((who.position.x + home) * 0.5, field.lane_y(int(who.lane)))


func _tick_arcs(delta: float) -> void:
	var write := 0
	var i := 0
	while i < arcs.size():
		var arc: Dictionary = arcs[i]
		arc["life"] = float(arc.get("life", 0.0)) - delta
		if float(arc["life"]) > 0.0:
			arcs[write] = arc
			write += 1
		i += 1
	if write < arcs.size():
		arcs.resize(write)
	glow_life = maxf(0.0, glow_life - delta)


func _arc(a: Vector2, b: Vector2, life: float) -> void:
	arcs.append({"a": a, "b": b, "life": life, "max": life})


func _loose_ball(who, amount: float) -> void:
	var span := maxf(1.0, absf(field.enemy_front - field.player_front))
	for body in _foes(who):
		var key := int(body.get_instance_id())
		var dist := float(pull_dist.get(key, body.position.distance_to(pull_at)))
		var along := clampf(dist / span, 0.0, 1.0)
		var mul := lerpf(1.0, 0.5, along)
		_hit(who, body, amount * mul, "dark")
		var lane := int(pull_lane.get(key, int(body.lane)))
		body.lane = lane
		body.position = Vector2(_home_x(int(body.side)), field.lane_y(lane))
	_fx().flash(pull_at, "dark")
	pull_on = false
	pull_dist.clear()
	pull_lane.clear()


func _grant_blood(who, amount: float) -> void:
	for body in _allies_on(who):
		var gain := amount
		if bool(body.get_meta("shadowed", false)):
			gain *= 2.0
		_heal(body, gain)
		leech[int(body.get_instance_id())] = 8.0


func _lane_shot(who, amount: float, kind: String) -> void:
	var lane := int(who.lane)
	for body in _foes(who):
		if int(body.lane) == lane or field.is_boss(body):
			_hit(who, body, amount, kind)
	var home := _home_x(1 if int(who.side) == 0 else 0)
	var x0 := minf(who.position.x, home)
	var x1 := maxf(who.position.x, home)
	_fly_shot(who, lane, home, kind)
	if kind == "fire":
		_lay_span(who, lane, x0, x1, 10.0, field.ember_damage(), "fire_shot")
	elif kind == "ice":
		_add_zone({
			"kind": "ice_road",
			"lane": lane,
			"x0": x0,
			"x1": x1,
			"left": 10.0,
			"side": int(who.side),
			"owner": who,
		})
	elif kind == "lightning":
		net_tag += 1
		_add_zone({
			"kind": "spark",
			"lane": lane,
			"x0": x0,
			"x1": x1,
			"left": 10.0,
			"side": int(who.side),
			"owner": who,
			"on": 2.0,
			"off": 1.0,
			"tag": "shot" + str(net_tag),
		})
	else:
		_add_zone({
			"kind": "dark_road",
			"lane": lane,
			"x0": x0,
			"x1": x1,
			"left": 10.0,
			"side": int(who.side),
			"owner": who,
			"heal": amount / 20.0,
		})


func _fly_shot(who, lane: int, home: float, kind: String) -> void:
	if field == null or who == null or not is_instance_valid(who):
		return
	var y: float = float(field.lane_y(lane)) - 18.0
	var start := Vector2(float(who.position.x), y)
	var end := Vector2(home, y)
	if start.distance_to(end) < 24.0:
		return
	var arrow := ShotArrowFx.new()
	field.add_child(arrow)
	arrow.launch(start, end, kind)


func _start_follow(who, amount: float, kind: String, wind: Dictionary) -> void:
	follow_who = who
	follow_amount = amount
	follow_kind = kind
	follow_left = 6.0
	follow_gap = 0.0 if kind == "fire" else 0.2
	var aim: Vector2 = who.position
	var raw: Variant = wind.get("aim", aim)
	if raw is Vector2:
		aim = raw
	follow_at = aim


func _start_magnet(who, amount: float) -> void:
	magnet_who = who
	magnet_amount = amount
	magnet_left = 5.0
	magnet_gap = 0.2
	magnet_at = _field_center()


func _pull_ball(body, delta: float) -> void:
	if not _is_foe_of(pull_who, body):
		return
	_pull_toward(body, pull_at, 220.0, delta)
	_gag(body, 0.25)


func _pull_toward(body, at: Vector2, speed: float, delta: float) -> void:
	var toward: Vector2 = at - body.position
	var dist := toward.length()
	if dist <= 4.0:
		return
	var step := minf(speed * delta, dist)
	body.position += toward / dist * step
	if "lane" in body and field.has_method("lane_index"):
		body.lane = field.lane_index(body.position.y)


func _hold_wall(body) -> void:
	if not ("position" in body) or not ("side" in body):
		return
	var now: float = body.position.x
	var prev := float(body.get_meta("wall_x", now))
	for wall in walls:
		if int(wall.get("lane", -1)) != int(body.lane):
			continue
		if int(wall.get("side", -2)) == int(body.side):
			continue
		var x := float(wall.get("x", now))
		if (prev - x) * (now - x) >= 0.0:
			continue
		now = x + signf(prev - x) * 3.0
		body.position.x = now
	body.set_meta("wall_x", body.position.x)


func _burn_lane(who, lane: int, amount: float, seconds: float) -> void:
	for body in _foes(who):
		if int(body.lane) == lane or field.is_boss(body):
			_hit(who, body, amount, "fire")
	_lay_span(who, lane, field.player_front, field.enemy_front, seconds, field.ember_damage(), "fire_length")


func _lay_span(who, lane: int, x0: float, x1: float, seconds: float, dmg: float, paint: String = "") -> void:
	field.hazards.append({
		"kind": "fire",
		"lane": lane,
		"x0": minf(x0, x1),
		"x1": maxf(x0, x1),
		"y": field.lane_y(lane),
		"left": seconds,
		"age": 0.0,
		"tick": 0.4,
		"dmg": dmg,
		"spare": who,
		"side": int(who.side),
		"paint": paint,
	})
	field.queue_redraw()


func _slash_near(who, amount: float) -> void:
	var reach := 78.0
	if who.has_method("sword_reach"):
		reach = float(who.sword_reach())
	for body in _foes(who):
		if int(body.lane) != int(who.lane) and not field.is_boss(body):
			continue
		if absf(body.position.x - who.position.x) <= reach:
			_hit(who, body, amount, "fire")
			dash_hit[int(body.get_instance_id())] = true


func _crumb(who) -> void:
	var x: float = who.position.x
	_lay_span(who, int(who.lane), x - 18.0, x + 18.0, 5.0, field.ember_damage(), "fire_dash")


func _dash_touch(who) -> void:
	for body in _foes(who):
		var key := int(body.get_instance_id())
		if bool(dash_hit.get(key, false)):
			continue
		if int(body.lane) != int(who.lane) and not field.is_boss(body):
			continue
		if absf(body.position.x - who.position.x) > 42.0:
			continue
		dash_hit[key] = true
		_hit(who, body, dash_amount, "fire")


func _add_zone(zone: Dictionary) -> void:
	fx_serial += 1
	zone["fx"] = fx_serial
	zone["age"] = 0.0
	if not zone.has("tick"):
		zone["tick"] = 0.5
	zones.append(zone)


func _hit(who, body, amount: float, kind: String) -> void:
	if amount <= 0.0 or not _living(body) or not body.has_method("take_damage"):
		return
	var side := -2
	if _living(who) and "side" in who:
		side = int(who.side)
	field.arm_strike(who, side)
	body.take_damage(amount, true, kind, 400.0)
	field.arm_strike(null, -2)


func _heal(body, amount: float) -> void:
	if amount <= 0.0 or not _living(body) or not ("hp" in body):
		return
	var room := float(body.max_hp) - float(body.hp)
	var gain := minf(amount, maxf(0.0, room))
	if gain <= 0.0:
		return
	body.hp += gain
	field.float_text(body.position + Vector2(0, -36), str(int(round(gain))), Color("c9a0e0"))


func _numb(body, seconds: float, spark: bool) -> void:
	if not _living(body):
		return
	if body.has_method("apply_numb"):
		body.apply_numb(seconds)
	if not spark:
		return
	if body.has_method("show_zap"):
		body.show_zap()
	elif "zap_t" in body:
		body.zap_t = maxf(float(body.zap_t), 0.48)


func _gag(body, seconds: float) -> void:
	var key := int(body.get_instance_id())
	gag[key] = maxf(float(gag.get(key, 0.0)), seconds)


func _eliminate(body) -> void:
	if body.has_method("fall"):
		body.fall()
		return
	var tries := 6
	while tries > 0 and _living(body) and body.has_method("take_damage"):
		body.take_damage(float(body.hp) + float(body.max_hp), true, "dark", 9999.0)
		tries -= 1
	if _living(body):
		body.hp = 0.0
		body.alive = false


func _set_rank(body, standing: bool) -> void:
	var had := bool(body.get_meta("dark_rank", false))
	if standing == had:
		return
	body.set_meta("dark_rank", standing)
	if standing:
		var bump := float(body.max_hp) * 0.05
		body.set_meta("dark_bump", bump)
		body.max_hp += bump
		body.hp += bump
		if "damage_multiplier" in body:
			body.damage_multiplier += 0.05
		return
	var bump := float(body.get_meta("dark_bump", 0.0))
	body.max_hp = maxf(1.0, float(body.max_hp) - bump)
	body.hp = minf(float(body.hp), float(body.max_hp))
	if "damage_multiplier" in body:
		body.damage_multiplier = maxf(0.1, float(body.damage_multiplier) - 0.05)


func _shards(at: Vector2) -> void:
	_fx().flash(at, "ice")


func _foes(who) -> Array:
	var out: Array = []
	if not _living(who) or not ("side" in who):
		return out
	for body in field.hostile_targets(int(who.side)):
		if _living(body):
			out.append(body)
	return out


func _allies_on(who) -> Array:
	var out: Array = []
	if not _living(who):
		return out
	out.append(who)
	for unit in field.units:
		if not _living(unit) or unit == who:
			continue
		if int(unit.side) != int(who.side) or int(unit.lane) != int(who.lane):
			continue
		out.append(unit)
	return out


func _nearest_any(who):
	var best = null
	var best_d := 99999.0
	for body in _foes(who):
		var dist: float = body.position.distance_to(who.position)
		if int(body.lane) == int(who.lane):
			dist *= 0.5
		if dist < best_d:
			best_d = dist
			best = body
	return best


func _nearest_on(who, road: int, skip_numb: bool):
	var best = null
	var best_d := 99999.0
	for body in _foes(who):
		if int(body.lane) != road and not field.is_boss(body):
			continue
		if skip_numb and "numb" in body and float(body.numb) > 0.0:
			continue
		var dist := absf(body.position.x - bolt_at.x)
		if dist < best_d:
			best_d = dist
			best = body
	return best


func _busiest(who) -> Array:
	var counts: Array = [0, 0, 0]
	for body in _foes(who):
		var lane := clampi(int(body.lane), 0, 2)
		counts[lane] = int(counts[lane]) + 1
	var first := 0
	var second := 1
	if int(counts[1]) > int(counts[first]):
		second = first
		first = 1
	if int(counts[2]) > int(counts[first]):
		second = first
		first = 2
	elif int(counts[2]) > int(counts[second]) and 2 != first:
		second = 2
	if second == first:
		second = 0 if first != 0 else 1
	return [first, second]


func _busy_quarter(who, road: int) -> Vector2:
	var span: float = float(field.enemy_front) - float(field.player_front)
	var quarter: float = span / 4.0
	var best := 0
	var at: float = float(field.player_front)
	var i := 0
	while i < 4:
		var x0: float = float(field.player_front) + quarter * float(i)
		var x1: float = x0 + quarter
		var n := 0
		for body in _foes(who):
			if int(body.lane) != road:
				continue
			if body.position.x >= x0 and body.position.x <= x1:
				n += 1
		if n > best:
			best = n
			at = x0
		i += 1
	return Vector2(at, at + quarter)


func _inside(body, zone: Dictionary) -> bool:
	if not _living(body):
		return false
	var radius := float(zone.get("radius", 0.0))
	if radius > 0.0:
		return body.position.distance_to(Vector2(float(zone.get("cx", 0.0)), float(zone.get("cy", 0.0)))) <= radius
	var lane := int(zone.get("lane", -1))
	if lane >= 0 and int(body.lane) != lane and not field.is_boss(body):
		return false
	var x: float = body.position.x
	return x >= float(zone.get("x0", 0.0)) and x <= float(zone.get("x1", 0.0))


func _is_foe(zone: Dictionary, body) -> bool:
	return _is_foe_of(zone.get("owner", null), body)


func _is_foe_of(who, body) -> bool:
	if not _living(who) or not _living(body):
		return false
	if not ("side" in who) or not ("side" in body):
		return false
	return int(body.side) != int(who.side)


func _living(body) -> bool:
	return body != null and is_instance_valid(body) and "alive" in body and bool(body.alive)


func _home_x(side: int) -> float:
	if side == 0:
		return field.player_front + 18.0
	return field.enemy_front - 18.0


func _road_center(who) -> Vector2:
	return Vector2((field.player_front + field.enemy_front) * 0.5, field.lane_y(int(who.lane)))


func _field_center() -> Vector2:
	return Vector2((field.player_front + field.enemy_front) * 0.5, field.lane_y(1))


func _busy() -> bool:
	return not zones.is_empty() or not walls.is_empty() or follow_left > 0.0 or bolt_left > 0.0 or pull_on or magnet_left > 0.0 or dash_left > 0.0 or blade_left > 0.0 or not field.skill_winds.is_empty()


func _kind_color(kind: String) -> Color:
	match kind:
		"fire":
			return ArmoryScript.tint("fire")
		"ice":
			return ArmoryScript.tint("ice")
		"spark":
			return ArmoryScript.tint("lightning")
		_:
			return ArmoryScript.tint("dark")


func _draw_winds(_node: Node2D) -> void:
	return


func _draw_zone(node: Node2D, zone: Dictionary) -> void:
	var kind := str(zone.get("kind", ""))
	if kind == "tornado":
		return
	var tint := _kind_color(kind)
	var radius := float(zone.get("radius", 0.0))
	if radius > 0.0:
		var at := Vector2(float(zone.get("cx", 0.0)), float(zone.get("cy", 0.0)))
		node.draw_circle(at, radius, Color(tint.r, tint.g, tint.b, 0.16))
		node.draw_arc(at, radius, 0.0, TAU, 28, Color(tint.r, tint.g, tint.b, 0.75), 2.5)
		return
	var lane := int(zone.get("lane", 1))
	if lane < 0:
		return
	var y: float = float(field.lane_y(lane))
	var x0 := float(zone.get("x0", 0.0))
	var x1 := float(zone.get("x1", 0.0))
	node.draw_rect(Rect2(Vector2(minf(x0, x1), y - 18.0), Vector2(absf(x1 - x0), 36.0)), Color(tint.r, tint.g, tint.b, 0.22), true)


func _sync_self() -> void:
	if field == null:
		return
	var who = null
	var wave := 0.0
	for raw in field.skill_winds:
		var wind: Dictionary = raw
		if str(wind.get("id", "")) != "fire_self":
			continue
		var body = wind.get("who", null)
		if not _living(body):
			continue
		who = body
		wave = clampf(float(wind.get("age", 0.0)) / maxf(0.05, float(wind.get("span", 0.7))), 0.0, 1.0)
	if who == null:
		if self_charge != null and is_instance_valid(self_charge):
			self_charge.queue_free()
		self_charge = null
		return
	if self_charge == null or not is_instance_valid(self_charge):
		self_charge = FireAuraFx.new()
		self_charge.setup(field.road_cover(who.position))
		field.add_child(self_charge)
	self_charge.position = who.position
	var k := lerpf(0.35, 1.0, wave)
	self_charge.scale = Vector2(k, k)


func _lane_span(side: int) -> Vector2:
	if side == 0:
		return Vector2(field.player_front, field.enemy_front)
	return Vector2(field.enemy_front, field.player_front)


func _sync_length() -> void:
	if field == null:
		return
	var want: Dictionary = {}
	for raw in field.skill_winds:
		var wind: Dictionary = raw
		if str(wind.get("id", "")) != "fire_length":
			continue
		var who = wind.get("who", null)
		if not _living(who):
			continue
		var lane := int(who.lane)
		var span := _lane_span(int(who.side))
		var wave := clampf(float(wind.get("age", 0.0)) / maxf(0.05, float(wind.get("span", 1.0))), 0.0, 1.0)
		want[lane] = {
			"y": field.lane_y(lane),
			"from": span.x,
			"to": span.y,
			"wave": wave,
			"sink": 0.0,
			"ground": false,
		}
	var oldest: Dictionary = {}
	for raw_h in field.hazards:
		var patch: Dictionary = raw_h
		if str(patch.get("paint", "")) != "fire_length":
			continue
		var lane_h := int(patch.get("lane", 1))
		var age := float(patch.get("age", 0.0))
		if not oldest.has(lane_h) or age > float(oldest[lane_h]):
			oldest[lane_h] = age
		var side := int(patch.get("side", 0))
		var span_h := _lane_span(side)
		var row: Dictionary = want.get(lane_h, {})
		row["y"] = float(patch.get("y", field.lane_y(lane_h)))
		row["from"] = span_h.x
		row["to"] = span_h.y
		if not row.has("wave"):
			row["wave"] = 1.0
		row["ground"] = true
		want[lane_h] = row
	for lane_key in want.keys():
		var spec: Dictionary = want[lane_key]
		var drop := 0.0
		if float(spec.get("wave", 1.0)) >= 1.0 and oldest.has(lane_key):
			var lived := float(oldest[lane_key])
			if lived > 3.4:
				drop = clampf((lived - 3.4) / 0.9, 0.0, 1.0)
		spec["sink"] = drop
		want[lane_key] = spec
		var fx = length_fx.get(lane_key, null)
		if fx == null or not is_instance_valid(fx):
			fx = FireLengthFx.new()
			field.add_child(fx)
			length_fx[lane_key] = fx
		fx.place(float(spec["from"]), float(spec["to"]), float(spec["y"]))
		fx.show_state(float(spec["wave"]), drop, bool(spec["ground"]))
	var gone: Array = []
	for lane_key in length_fx.keys():
		if want.has(lane_key):
			continue
		var old = length_fx[lane_key]
		if old != null and is_instance_valid(old):
			old.queue_free()
		gone.append(lane_key)
	for lane_key in gone:
		length_fx.erase(lane_key)


func _fx() -> Node2D:
	if live != null and is_instance_valid(live):
		return live
	live = SkillLive.new()
	live.z_index = 500
	field.add_child(live)
	return live


func steer_burst(at: Vector2) -> void:
	if follow_kind != "fire" or follow_left <= 0.0:
		return
	follow_at = at


func _sync_spark() -> void:
	var going := follow_kind == "spark" and follow_left > 0.0 and _living(follow_who)
	if not going:
		if spark_fx != null and is_instance_valid(spark_fx):
			spark_fx.queue_free()
		spark_fx = null
		return
	if spark_fx == null or not is_instance_valid(spark_fx):
		var made := LightningFieldFx.new()
		made.setup(field._blast_radius())
		field.add_child(made)
		spark_fx = made
	spark_fx.position = follow_at


func _sync_burst() -> void:
	var going := follow_kind == "fire" and follow_left > 0.0 and _living(follow_who)
	if not going:
		_drop_burst()
		return
	var radius := float(field._blast_radius())
	if burst_aura == null or not is_instance_valid(burst_aura):
		var aura := FireAuraFx.new()
		aura.setup(radius)
		field.add_child(aura)
		burst_aura = aura
	burst_aura.position = follow_at
	if burst_rain == null or not is_instance_valid(burst_rain):
		var rain := FireArrowRain.new()
		rain.setup(radius)
		rain.hold()
		field.add_child(rain)
		burst_rain = rain
	burst_rain.position = follow_at
	_place_burst_burn(radius)


func _place_burst_burn(radius: float) -> void:
	if burst_burn.is_empty():
		burst_burn = {
			"kind": "fire",
			"lane": -1,
			"round": true,
			"cx": follow_at.x,
			"cy": follow_at.y,
			"radius": radius,
			"origin": follow_at.x,
			"from_x": follow_at.x,
			"x0": follow_at.x - radius,
			"x1": follow_at.x + radius,
			"y": follow_at.y,
			"left": follow_left,
			"age": 0.0,
			"tick": 0.25,
			"dmg": field.ember_damage(),
			"spare": follow_who,
			"side": int(follow_who.side),
			"paint": "fire_burst",
			"quiet": true,
		}
		field.hazards.append(burst_burn)
	burst_burn["cx"] = follow_at.x
	burst_burn["cy"] = follow_at.y
	burst_burn["radius"] = radius
	burst_burn["x0"] = follow_at.x - radius
	burst_burn["x1"] = follow_at.x + radius
	burst_burn["y"] = follow_at.y
	burst_burn["left"] = maxf(follow_left, 0.05)


func _drop_burst() -> void:
	if burst_aura != null and is_instance_valid(burst_aura):
		burst_aura.queue_free()
	burst_aura = null
	if burst_rain != null and is_instance_valid(burst_rain):
		burst_rain.queue_free()
	burst_rain = null
	if not burst_burn.is_empty():
		burst_burn["left"] = 0.0
		burst_burn = {}


func _sync_dash() -> void:
	if dash_left <= 0.0 or not _living(dash_who):
		if dash_fx != null and is_instance_valid(dash_fx):
			dash_fx.finish()
		dash_fx = null
		return
	if dash_fx == null or not is_instance_valid(dash_fx):
		dash_fx = FireDashFx.new()
		field.add_child(dash_fx)
	var elapsed := maxf(0.0, 2.4 - dash_left)
	dash_fx.follow(dash_who.position, float(dash_who.facing), elapsed)


func _finish_dash(who) -> void:
	if dash_fx != null and is_instance_valid(dash_fx):
		dash_fx.finish()
	dash_fx = null
	if _living(who):
		_fx().flash(who.position, "fire")


func _sync_live() -> void:
	if field == null:
		return
	_fx().sync_from(self)


func _sync_tornado() -> void:
	if field == null:
		return
	var live := false
	var at := _field_center()
	var grow := 1.0
	for raw in field.skill_winds:
		var wind: Dictionary = raw
		if str(wind.get("id", "")) != "fire_tornado":
			continue
		var who = wind.get("who", null)
		if not _living(who):
			continue
		live = true
		at = _field_center()
		var span := maxf(0.05, float(wind.get("span", 0.7)))
		grow = clampf(float(wind.get("age", 0.0)) / span, 0.08, 1.0)
	for zone in zones:
		if str(zone.get("kind", "")) != "tornado":
			continue
		live = true
		at = Vector2(float(zone.get("cx", 0.0)), float(zone.get("cy", 0.0)))
		grow = 1.0
	if not live:
		if tornado_fx != null and is_instance_valid(tornado_fx):
			tornado_fx.queue_free()
		tornado_fx = null
		return
	if tornado_fx == null or not is_instance_valid(tornado_fx):
		tornado_fx = FireTornadoFx.new()
		field.add_child(tornado_fx)
	tornado_fx.position = at
	tornado_fx.set_grow(grow)


func _draw_wall(node: Node2D, wall: Dictionary) -> void:
	var x := float(wall.get("x", 0.0))
	var y: float = float(field.lane_y(int(wall.get("lane", 1))))
	var ratio := clampf(float(wall.get("hp", 1.0)) / maxf(1.0, float(wall.get("max_hp", 1.0))), 0.0, 1.0)
	node.draw_rect(Rect2(Vector2(x - 8.0, y - 34.0), Vector2(16.0, 58.0)), Color(0.62, 0.84, 0.96, 0.9), true)
	node.draw_rect(Rect2(Vector2(x - 8.0, y - 34.0), Vector2(16.0, 58.0 * (1.0 - ratio))), Color(0.75, 0.9, 1.0, 0.35), true)

