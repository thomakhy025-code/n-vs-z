extends Node2D

const Buff = preload("res://scripts/level_buff.gd")
const Painter = preload("res://scripts/painter.gd")
const FrameBake = preload("res://scripts/frame_bake.gd")
const Stamp = preload("res://scripts/stamp_bake.gd")
const EnhanceFire = preload("res://scripts/enhance_fire.gd")
const SuperFight = preload("res://scripts/super_fight.gd")

var battle = null
var side: int = 0
var facing: float = 1.0
var hp: float = 360.0
var max_hp: float = 360.0
var base_max_hp: float = 360.0
var damage_multiplier: float = 1.0
var level_stacks: int = 0
var level_power: float = 0.0
var alive: bool = true
var attack_reach: float = 78.0
var horse_on: bool = false
var horse_bonus: float = 0.0
var _mount: Node2D = null
var sword_damage: float = 44.0
var sword_interval: float = 0.55
var shoot_damage: float = 36.0
var shoot_interval: float = 0.7
var shoot_reach: float = 380.0
var speed: float = 250.0
var sword_cd: float = 0.0
var shoot_cd: float = 0.0
var pointer_sword: bool = false
var pointer_shoot: bool = false
var dragging: bool = false
var target: Vector2 = Vector2.ZERO
var flash: float = 0.0
var lunge: float = 0.0
var act: float = 0.0
var hurt: float = 0.0
var slash: float = 0.0
var muzzle: float = 0.0
var lane: int = 1
var bob_time: float = 0.0
var stepping: bool = false
var down_timer: float = 0.0
var home_lock: float = 0.0
var gust_lock: float = 0.0
var invuln: float = 0.0
var look: Dictionary = {}
var min_x: float = 80.0
var max_x: float = 1100.0
var min_y: float = 300.0
var max_y: float = 460.0
var bot: bool = false
var bot_axis: Vector2 = Vector2.ZERO
var bot_sword: bool = false
var bot_shoot: bool = false
var driven: bool = false
var net_pos: Vector2 = Vector2.ZERO
var net_step: bool = false
var winding: bool = false
var strike_sent: bool = false
var combo_step: int = -1
var combo_next: int = 0
var combo_window: float = 0.0
var swing_hit: int = 0
var sword_queued: bool = false
var wand_queued: bool = false
var wand_slot: int = -1
var sword_was: bool = false
var slot0_was: bool = false
var slot1_was: bool = false
var pending_slot: int = -1
var bow_from: int = -1
var combo_paid: float = 0.0
var combo_locked: bool = false
var combo_gate: bool = false
var combo_foe = null
var slash_side: int = 0
var slash_full: float = 0.26
var slash_ink: Color = Color("fff3c4")
var slash_at: Vector2 = Vector2.ZERO
var slash_on_target: bool = false
var act_hold: float = 0.0
var act_tool: String = "katana"
var pending_kind: String = ""
var numb: float = 0.0
var web_left: float = 0.0
var bone_t: float = 0.0
var zap_t: float = 0.0
var root_left: float = 0.0
var frost_time: float = 0.0
var blaze: float = 0.0
var blaze_clock: float = 0.0
var blaze_factor: float = 1.0
var _fire: Node2D = null
var _body: Sprite2D = null
var _plain: PlainDraw = null
var _held: HeldBlade = null
var _stowed: HeldBlade = null
var _fist: Sprite2D = null
var _flash_mat: ShaderMaterial = null
var _sheet: Texture2D = null
var _sheet_key: String = ""
var _slot: int = -1
var _wash: float = -1.0
var _bar: Sprite2D = null
var _bar_fill: Sprite2D = null
var _mark: Sprite2D = null
var _gem: Sprite2D = null
var _arc_a: Sprite2D = null
var _arc_b: Sprite2D = null
var _muzzle_glow: Sprite2D = null
var _muzzle_core: Sprite2D = null
var _bone: Sprite2D = null
var _numb: Sprite2D = null
var _slash_fx: OutwardSlash = null
const RESPAWN: float = 6.0
const HERO_SCALE: float = 1.42


func setup(field) -> void:
	battle = field
	look = Painter.look("hero")
	facing = 1.0 if side == 0 else -1.0
	var start_y: float = field.ground_y
	if field.lane_ys.size() > 1:
		start_y = float(field.lane_ys[1])
		lane = 1
	if side == 0:
		position = Vector2(field.player_rear, start_y)
	else:
		position = Vector2(field.enemy_rear, start_y)
	net_pos = position
	z_index = 80
	var factor := 1.0
	if battle != null and battle.has_method("rank_factor"):
		factor = float(battle.rank_factor("hero", side))
	base_max_hp = 360.0 * factor
	max_hp = base_max_hp
	hp = max_hp
	sword_damage = 44.0 * factor
	shoot_damage = 36.0 * factor
	_build_picture()


func set_bounds(a: float, b: float, top: float, bottom: float) -> void:
	min_x = a
	max_x = b
	min_y = top
	max_y = bottom


func set_target(where: Vector2) -> void:
	target = where
	dragging = true


func damage_rating() -> float:
	return sword_damage


func apply_level_buff(power: float = 0.2) -> void:
	Buff.apply(self, power)


func remove_level_buff(power: float = 0.2) -> void:
	Buff.remove(self, power)


func on_buff_death() -> void:
	_go_down()


func apply_numb(seconds: float) -> void:
	numb = maxf(numb, seconds)
	dragging = false
	winding = false
	act = 0.0
	strike_sent = true
	stepping = false


func clear_numb() -> void:
	if numb <= 0.0:
		return
	numb = 0.0
	if battle != null:
		battle.float_text(position + Vector2(0, -40), "clear", Color("8ee0a2"))


func numb_left() -> float:
	return numb


func show_bones() -> void:
	bone_t = 0.9


func show_zap() -> void:
	zap_t = 0.48
	queue_redraw()


func apply_web(seconds: float) -> void:
	web_left = maxf(web_left, seconds)
	queue_redraw()


func webbed() -> bool:
	return web_left > 0.0 and alive


func fall() -> void:
	_go_down()


func take_damage(amount: float, quiet: bool = false, from_id: String = "", _from_reach: float = -1.0, dealer_side: int = -99) -> bool:
	if not alive or invuln > 0.0:
		return false
	var dealer := dealer_side
	if dealer < -10 and battle != null:
		dealer = int(battle.strike_side)
	if battle != null and battle.has_method("road_absorber"):
		var guard = battle.road_absorber(side, lane)
		if guard != null and is_instance_valid(guard):
			return guard.take_damage(amount, quiet, "absorb_self", _from_reach, dealer)
	if battle != null and battle.has_method("invasion_amount"):
		amount = battle.invasion_amount(amount, dealer, side)
	if battle != null and battle.has_method("hero_guarding") and battle.hero_guarding(self):
		amount *= 0.5
	hp -= amount
	flash = 0.26
	hurt = 1.0
	if battle != null and int(battle.local_side) == side and battle.has_method("bump_hit"):
		battle.bump_hit(0.9)
	battle.register_damage()
	if battle.has_method("note_harm"):
		battle.note_harm(amount, dealer, side)
	battle.float_text(position + Vector2(0, -58), str(int(round(amount))), Color("ffd27a"))
	if not quiet:
		Sfx.play("hit", 1.08, -6.0)
	var shared := web_left > 0.0 and (from_id == "storm" or from_id == "fire" or from_id == "freeze" or from_id == "ice" or from_id == "water")
	if hp <= 0.0:
		hp = 0.0
		_go_down()
	if shared and battle != null and battle.has_method("share_web"):
		battle.share_web(self, amount)
	return true


func _go_down() -> void:
	if not alive and down_timer > 0.0:
		return
	alive = false
	hp = 0.0
	blaze = 0.0
	blaze_clock = 0.0
	combo_next = 0
	combo_window = 0.0
	combo_paid = 0.0
	combo_step = -1
	sword_queued = false
	down_timer = RESPAWN
	dragging = false
	home_lock = 0.0
	visible = false
	battle.float_text(position + Vector2(-10, -20), "DOWN", Color("ff8d7a"))


func _process(delta: float) -> void:
	flash = maxf(0.0, flash - delta)
	lunge = maxf(0.0, lunge - delta * 3.4)
	if act_hold > 0.0:
		act_hold = maxf(0.0, act_hold - delta)
	else:
		var swing := 0.36 if pending_kind == "sword" and winding else 0.92
		act = maxf(0.0, act - delta / swing)
	hurt = maxf(0.0, hurt - delta / 0.48)
	if alive and combo_window > 0.0 and (battle == null or (not battle.paused and not battle.finished)):
		combo_window = maxf(0.0, combo_window - delta)
		if combo_window <= 0.0 and not winding:
			combo_next = 0
			combo_paid = 0.0
			combo_locked = false
			combo_gate = false
			combo_foe = null
	slash = maxf(0.0, slash - delta)
	if slash > 0.0 or flash > 0.02:
		queue_redraw()
	if _slash_fx != null:
		var sword_moving := alive and winding and pending_kind == "sword" and act > 0.0 and act < 0.98
		if slash > 0.0 or sword_moving:
			_slash_fx.visible = true
			_slash_fx.queue_redraw()
		elif _slash_fx.visible:
			_slash_fx.visible = false
	muzzle = maxf(0.0, muzzle - delta)
	invuln = maxf(0.0, invuln - delta)
	home_lock = maxf(0.0, home_lock - delta)
	gust_lock = maxf(0.0, gust_lock - delta)
	numb = maxf(0.0, numb - delta)
	var web_was := web_left
	web_left = maxf(0.0, web_left - delta)
	if web_left > 0.0 or web_was > 0.0:
		queue_redraw()
	bone_t = maxf(0.0, bone_t - delta)
	var zap_was := zap_t
	zap_t = maxf(0.0, zap_t - delta)
	if zap_t > 0.0 or zap_was > 0.0:
		queue_redraw()
	if battle != null and battle.puppet:
		if not alive:
			visible = false
		elif self == battle.controlled and not battle.finished and not battle.paused:
			_move(delta)
		if act <= 0.0:
			winding = false
		_sync_aura()
		_sync_picture()
		return
	if not alive:
		visible = false
		winding = false
		act = 0.0
		down_timer -= delta
		if down_timer <= 0.0:
			_revive()
		_sync_aura()
		_sync_picture()
		return
	if battle.finished or battle.paused:
		_sync_aura()
		_sync_picture()
		return
	_tick_blaze(delta)
	_sync_aura()
	if numb > 0.0 or gust_lock > 0.0 or float(get_meta("frost", 0.0)) > 0.5:
		dragging = false
		winding = false
		act = 0.0
		stepping = false
		strike_sent = true
		_sync_picture()
		return
	_move(delta)
	if battle != null and battle.has_method("nudge"):
		battle.nudge(self, delta)
	_combat(delta)
	if act <= 0.0:
		winding = false
	if invuln > 0.0:
		modulate.a = 0.45 if int(invuln * 14.0) % 2 == 0 else 1.0
	else:
		modulate.a = 1.0
	_sync_picture()


func _move(delta: float) -> void:
	if battle != null and battle.has_method("drive_hero") and battle.drive_hero(self, delta):
		lane = battle.lane_index(position.y)
		return
	if driven:
		if home_lock <= 0.0:
			position.x = clampf(net_pos.x, min_x, max_x)
			position.y = clampf(net_pos.y, min_y, max_y)
		lane = battle.lane_index(position.y)
		stepping = false if home_lock > 0.0 else net_step
		return
	var stick := Vector2.ZERO
	if battle != null and not bot:
		stick = battle.stick_axis
	var keys := Vector2.ZERO
	if bot:
		keys = bot_axis
	elif stick.length() <= 0.12:
		keys = Vector2(Input.get_axis("move_left", "move_right"), Input.get_axis("move_up", "move_down"))
	var step := Vector2.ZERO
	if stick.length() > 0.12:
		step = stick.limit_length(1.0)
	elif keys.length() > 0.15:
		step = keys.normalized()
	var pace := _pace()
	if pace <= 0.0:
		dragging = false
		stepping = false
		lane = battle.lane_index(position.y)
		return
	if step.length() > 0.12:
		dragging = false
		position += step * speed * pace * delta
		bob_time += delta
	elif dragging:
		var delta_to: Vector2 = target - position
		if delta_to.length() <= 6.0:
			dragging = false
		else:
			position += delta_to.normalized() * minf(speed * pace * delta, delta_to.length())
			bob_time += delta
	position.x = clampf(position.x, min_x, max_x)
	position.y = clampf(position.y, min_y, max_y)
	lane = battle.lane_index(position.y)
	stepping = dragging or step.length() > 0.12


func _combat(delta: float) -> void:
	var rate := 1.0
	if battle != null and battle.has_method("strike_rate"):
		rate = float(battle.strike_rate(self))
	sword_cd -= delta * rate
	shoot_cd -= delta * rate
	_land_hero()
	if battle != null and battle.has_method("gagged") and battle.gagged(self):
		winding = false
		strike_sent = true
		return
	var foe = _nearest(maxf(sword_reach(), shoot_reach))
	if foe != null:
		facing = -1.0 if foe.position.x < position.x else 1.0
	else:
		facing = 1.0 if side == 0 else -1.0
	var want_shoot := false
	if not bot and battle != null and int(battle.local_side) == side:
		_note_slot(0, pointer_sword or Input.is_action_pressed("sword"))
		_note_slot(1, pointer_shoot or Input.is_action_pressed("shoot"))
		want_shoot = bow_from >= 0
	else:
		want_shoot = pointer_shoot or bot_shoot or (not bot and Input.is_action_pressed("shoot"))
		var sword_held := bot_sword if bot else (pointer_sword or Input.is_action_pressed("sword"))
		if not bot:
			if sword_held and not sword_was:
				sword_queued = true
			sword_was = sword_held
		elif bot_sword:
			sword_queued = true
		else:
			sword_queued = false
	if winding:
		return
	if sword_queued and sword_cd <= 0.0:
		if pending_slot >= 0:
			_wear_slot(pending_slot)
			pending_slot = -1
		if not bot:
			sword_queued = false
		_begin_sword()
	elif wand_queued and shoot_cd <= 0.0:
		var slot := wand_slot
		wand_queued = false
		_loose_orb(slot)
	elif want_shoot and shoot_cd <= 0.0:
		if bow_from >= 0:
			_wear_slot(bow_from)
		shoot_cd = shoot_interval
		act = 1.0
		winding = true
		strike_sent = false
		act_tool = "bow"
		pending_kind = "shoot"


func _worn_family(index: int) -> String:
	if battle == null or not battle.has_method("_gear_at"):
		return ""
	return str(battle._gear_at(index).get("family", ""))


func _wear_slot(index: int) -> void:
	if battle == null or not battle.has_method("sync_hand"):
		return
	if int(battle.hand_slot) == index:
		return
	if not battle.has_method("_gear_ready") or not battle._gear_ready(index):
		return
	battle.hand_slot = index
	battle.sync_hand()
	battle.apply_blade()


func _note_slot(index: int, down: bool) -> void:
	var was := slot0_was if index == 0 else slot1_was
	if index == 0:
		slot0_was = down
	else:
		slot1_was = down
	var family := _worn_family(index)
	var edge := down and not was
	if family == "bow":
		if down:
			bow_from = index
		elif bow_from == index:
			bow_from = -1
		return
	if bow_from == index:
		bow_from = -1
	if family == "wand" and edge and not winding:
		_wear_slot(index)
		wand_slot = index
		wand_queued = true
		return
	if family == "sword" and edge:
		pending_slot = index
		sword_queued = true
	elif family == "" and index == 0 and edge:
		pending_slot = -1
		sword_queued = true


func _land_hero() -> void:
	if battle != null and battle.has_method("gagged") and battle.gagged(self):
		strike_sent = true
		winding = false
		return
	if not winding or strike_sent:
		return
	if pending_kind == "sword":
		_land_combo()
		return
	var clock := _act_clock()
	if not Painter.strike_due(act_tool, int(clock.x), clock.y):
		return
	strike_sent = true
	lunge = 1.0
	if battle != null:
		battle.arm_strike(self, side)
	var boosted := blaze > 0.0
	muzzle = 0.2
	Sfx.play(Painter.hit_id("bow"), 1.04, -4.0)
	var road := lane
	var road_y: float = battle.lane_y(road) - 10.0
	var ranged = _nearest(shoot_reach)
	var gate_x: float = float(battle.enemy_front) if side == 0 else float(battle.player_front)
	var aim_x := position.x + facing * shoot_reach
	if ranged != null:
		aim_x = float(ranged.position.x)
	elif _gate_in(shoot_reach):
		aim_x = gate_x
	var shot := shoot_damage * damage_multiplier
	if horse_on:
		shot *= 1.3
	var splash := 0.0
	var burn_kind := ""
	var burn := 0.0
	if boosted:
		shot *= 3.0 * blaze_factor
		splash = 70.0
		burn_kind = "fire"
		burn = 9.0
		if battle.has_method("ember_damage"):
			burn = float(battle.ember_damage())
	var tint := Color("fff6c8")
	if battle != null and battle.has_method("arrow_tint") and int(battle.local_side) == side:
		tint = battle.arrow_tint()
	battle.fire_arrow(Vector2(position.x, road_y), Vector2(aim_x, road_y), shot, side, tint, shoot_reach, road, true, _gate_in(shoot_reach), false, "hero", burn_kind, burn, splash, "", self)
	if battle != null:
		battle.arm_strike(null, -2)


func _loose_orb(index: int) -> void:
	if battle == null:
		return
	shoot_cd = shoot_interval
	muzzle = 0.2
	Sfx.play("hit", 1.24, -6.0)
	var road := lane
	var road_y: float = battle.lane_y(road) - 18.0
	var ranged = _nearest(shoot_reach)
	var gate_x: float = float(battle.enemy_front) if side == 0 else float(battle.player_front)
	var aim_x := position.x + facing * shoot_reach
	if ranged != null:
		aim_x = float(ranged.position.x)
	elif _gate_in(shoot_reach):
		aim_x = gate_x
	var shot := shoot_damage * damage_multiplier
	if horse_on:
		shot *= 1.3
	var splash := 0.0
	var burn_kind := ""
	var burn := 0.0
	if blaze > 0.0:
		shot *= 3.0 * blaze_factor
		splash = 70.0
		burn_kind = "fire"
		burn = 9.0
		if battle.has_method("ember_damage"):
			burn = float(battle.ember_damage())
	var element := ""
	if battle.has_method("_gear_at"):
		element = str(battle._gear_at(index).get("element", ""))
	battle.fire_arrow(Vector2(position.x, road_y), Vector2(aim_x, road_y), shot, side, _orb_color(element), shoot_reach, road, true, _gate_in(shoot_reach), false, "hero", burn_kind, burn, splash, "orb", self)
	act = 1.0
	act_tool = "wand"
	pending_kind = "cast"
	winding = false
	strike_sent = true


func _orb_color(element: String) -> Color:
	match element:
		"fire":
			return Color("e4232a")
		"ice":
			return Color("f7fbff")
		"lightning":
			return Color("ffe14a")
		"dark":
			return Color("141018")
		_:
			return Color("f7fbff")


func _sword_steps() -> int:
	# The night coat plays the five strikes from the slash combo,
	# one button each. Every other skin keeps the three-hit chain.
	if str(look.get("dress", "")) == "night":
		return 5
	return 3


func _night_hit_frame(hit: int, frame: int) -> int:
	# One row is one strike. The frames stay on a single sword path:
	# a thrust, a rising cut, a falling cut, a wide cut, then one spin.
	var at := clampi(frame, 0, 3)
	match clampi(hit, 0, 4):
		0:
			return int([8, 9, 10, 11][at])
		1:
			return int([15, 19, 16, 17][at])
		2:
			return int([17, 12, 13, 14][at])
		3:
			return int([8, 13, 10, 11][at])
		_:
			return int([10, 15, 17, 8][at])


func _begin_sword() -> void:
	sword_cd = 0.30
	act = 1.0
	act_hold = 0.0
	winding = true
	strike_sent = false
	if combo_next < 0 or combo_next >= _sword_steps():
		combo_next = 0
	swing_hit = combo_next
	if swing_hit == 0:
		combo_paid = 0.0
		combo_locked = false
		combo_gate = false
		combo_foe = null
	combo_step = -1
	act_tool = "katana"
	pending_kind = "sword"


func _land_combo() -> void:
	if strike_sent:
		return
	var u := 1.0 - clampf(act, 0.0, 1.0)
	if u < 0.5:
		return
	strike_sent = true
	var full := _sword_power(false)
	combo_step = swing_hit
	_sword_connect(swing_hit, full)
	combo_next = (swing_hit + 1) % _sword_steps()
	combo_window = 2.0
	if combo_next == 0:
		combo_paid = 0.0
		combo_locked = false
		combo_gate = false
		combo_foe = null


func _sword_power(boosted: bool) -> float:
	var power := sword_damage * damage_multiplier
	if battle != null and battle.has_method("blade_power"):
		power *= float(battle.blade_power(self))
	if horse_on:
		power *= 1.3
	if boosted:
		power *= 3.0 * blaze_factor
	return power


func _sword_connect(step: int, full: float) -> void:
	lunge = 1.0
	slash_side = step
	slash_ink = _slash_color()
	slash_on_target = false
	slash_at = position + Vector2(facing * 34.0, -8.0)
	var last := _sword_steps() - 1
	var pitch := 1.08
	var volume := -7.0
	var shake := 0.28
	act_hold = 0.05
	slash = 0.18
	if step == last and step != 0:
		pitch = 0.82
		volume = -2.0
		shake = 1.25
		act_hold = 0.08
		slash = 0.26
	elif step != 0:
		pitch = 0.98
		volume = -5.0
		shake = 0.55
		act_hold = 0.06
		slash = 0.2
	if step == 1 and root_left <= 0.0:
		position.x = clampf(position.x + facing * 28.0, min_x, max_x)
	slash_full = slash
	Sfx.play(Painter.hit_id("katana"), pitch, volume)
	queue_redraw()
	if battle != null:
		battle.arm_strike(self, side)
	var boosted := blaze > 0.0
	if boosted and step == _sword_steps() - 1:
		var blaze_at = _combo_target()
		if blaze_at != null:
			slash_on_target = true
			slash_at = blaze_at.position
		_blaze_melee(blaze_at, _sword_power(true))
		_apply_stun(blaze_at, step)
	elif boosted:
		_touch_flinch(step)
	else:
		var share := 0.2
		if _sword_steps() == 5:
			if step == 1:
				share = 0.16
			elif step == 2:
				share = 0.18
			elif step == 3:
				share = 0.20
			elif step >= 4:
				share = 0.32
			else:
				share = 0.14
		elif step == 1:
			share = 0.32
		elif step >= 2:
			share = 0.48
		var chunk := full * share
		if step == _sword_steps() - 1:
			chunk = maxf(0.0, full - combo_paid)
		combo_paid += chunk
		_pay_chunk(chunk, step)
	if battle != null and int(battle.local_side) == side and battle.has_method("bump_hit"):
		battle.bump_hit(shake)
	if battle != null:
		battle.arm_strike(null, -2)


func _combo_target():
	if combo_gate:
		return null
	if combo_locked:
		if combo_foe != null and is_instance_valid(combo_foe) and combo_foe.alive:
			if absf(float(combo_foe.position.x) - position.x) <= sword_reach() * 1.45:
				if battle == null or battle.is_boss(combo_foe) or _blade_lane(int(combo_foe.lane), lane):
					return combo_foe
		return null
	var found = _nearest(sword_reach())
	if found != null:
		combo_foe = found
		combo_locked = true
	return found


func _pay_chunk(chunk: float, step: int) -> void:
	if chunk <= 0.0:
		return
	if combo_gate:
		if _gate_in(sword_reach()):
			var gate_x: float = float(battle.enemy_front) if side == 0 else float(battle.player_front)
			slash_on_target = true
			slash_at = Vector2(gate_x, position.y)
			battle.damage_gate(1 - side, chunk)
		return
	var melee = _combo_target()
	var ice_wall: bool = battle != null and battle.has_method("wall_ahead") and battle.wall_ahead(self, sword_reach())
	var wall_first: bool = ice_wall and (melee == null or battle.wall_between(self, melee))
	if wall_first:
		slash_on_target = true
		slash_at = battle.wall_point(self, sword_reach())
		battle.wall_strike(self, chunk)
	elif melee != null:
		slash_on_target = true
		slash_at = melee.position
		melee.take_damage(chunk, true, "hero", sword_reach())
		_apply_stun(melee, step)
	elif not combo_locked and _gate_in(sword_reach()):
		combo_gate = true
		var front_x: float = float(battle.enemy_front) if side == 0 else float(battle.player_front)
		slash_on_target = true
		slash_at = Vector2(front_x, position.y)
		battle.damage_gate(1 - side, chunk)


func _apply_stun(who, step: int) -> void:
	if who == null or not is_instance_valid(who):
		return
	var hurt_amt := 0.38
	var flash_amt := 0.14
	if step == _sword_steps() - 1 and step != 0:
		hurt_amt = 1.45
		flash_amt = 0.4
	elif step != 0:
		hurt_amt = 0.8
		flash_amt = 0.22
	if "hurt" in who:
		who.hurt = hurt_amt
	if "flash" in who:
		who.flash = flash_amt
	if who.has_method("queue_redraw"):
		who.queue_redraw()


func _touch_flinch(step: int) -> void:
	var melee = _combo_target()
	if melee == null:
		return
	slash_on_target = true
	slash_at = melee.position
	_apply_stun(melee, step)


func flinch() -> void:
	if not alive:
		return
	flash = maxf(flash, 0.22)
	hurt = maxf(hurt, 0.9)
	queue_redraw()


func _slash_color() -> Color:
	var element := str(look.get("element", ""))
	match element:
		"fire":
			return Color("ff2d22")
		"ice":
			return Color("8fd4ff")
		"lightning":
			return Color("ffe14a")
		"dark":
			return Color("c084fc")
		_:
			return Color("fff3c4")


func _pace() -> float:
	var pace := 1.0
	if root_left > 0.0:
		pace = 0.0
	elif battle != null and battle.has_method("chill_pace"):
		pace = float(battle.chill_pace(self))
	if battle != null and battle.has_method("field_pace") and pace > 0.0:
		pace *= float(battle.field_pace(self))
	if horse_on and pace > 0.0:
		pace *= 2.0
	return pace


func _tick_blaze(delta: float) -> void:
	if blaze <= 0.0 or not alive:
		return
	var before := blaze
	blaze = maxf(0.0, blaze - delta)
	blaze_clock += before - blaze
	while blaze_clock >= 1.0 and alive:
		blaze_clock -= 1.0
		_bleed(max_hp * 0.125)
	if blaze <= 0.0:
		blaze = 0.0
		blaze_clock = 0.0


func _bleed(amount: float) -> void:
	if not alive:
		return
	hp -= amount
	if battle != null:
		battle.register_damage()
		if battle.has_method("note_harm"):
			battle.note_harm(amount, -2, side)
		battle.float_text(position + Vector2(0, -58), str(int(round(amount))), Color("ff7a2a"))
	if hp <= 0.0:
		hp = 0.0
		blaze = 0.0
		blaze_clock = 0.0
		_go_down()


func _blaze_melee(melee, power: float) -> void:
	if battle != null and battle.has_method("wall_ahead") and battle.wall_ahead(self, sword_reach()):
		if melee == null or battle.wall_between(self, melee):
			battle.wall_strike(self, power)
			return
	var at := position + Vector2(facing * 48.0, 0.0)
	var struck := false
	if melee != null:
		at = melee.position
		struck = true
	elif _gate_in(sword_reach()):
		var gate_x: float = float(battle.enemy_front) if side == 0 else float(battle.player_front)
		at = Vector2(gate_x, position.y)
		battle.damage_gate(1 - side, power)
		struck = true
	if not struck:
		return
	if battle.has_method("splash_foes"):
		battle.splash_foes(at, lane, power, side, 70.0)
	elif melee != null:
		melee.take_damage(power, true, "hero", 400.0)
	var burn := 9.0
	if battle.has_method("ember_damage"):
		burn = float(battle.ember_damage())
	battle.lay_hazard("fire", lane, at, 3.0, burn, side)


func _act_clock() -> Vector2:
	var u := 1.0 - clampf(act, 0.0, 1.0)
	var beat := mini(3, int(u * 4.0))
	var along := clampf(u * 4.0 - float(beat), 0.0, 1.0)
	return Vector2(float(beat), along)


func catch_blow(at_x: float) -> void:
	position.x = clampf(at_x, min_x, max_x)
	hurt = 0.8
	gust_lock = 0.45
	dragging = false
	act = 0.0
	winding = false
	strike_sent = true


func shove_back(at_x: float) -> void:
	position.x = at_x
	hurt = 1.0
	act = 0.0
	winding = false
	strike_sent = true
	var left: float = maxf(1.0, hp * 0.5)
	var lost: float = hp - left
	hp = left
	if lost >= 1.0:
		if battle != null and battle.has_method("note_harm"):
			battle.note_harm(lost, -2, side)
		battle.float_text(position + Vector2(0, -58), str(int(round(lost))), Color("9fd4ff"))


func sword_reach() -> float:
	var reach := attack_reach
	if battle != null and battle.has_method("blade_reach_mul"):
		reach *= float(battle.blade_reach_mul(self))
	return reach


func _blade_lane(other: int, mine: int) -> bool:
	if other == mine:
		return true
	if battle == null or not battle.has_method("blade_wide") or not battle.blade_wide(self):
		return false
	if mine == 1:
		return true
	return other == 1


func _nearest(reach: float):
	if battle != null and battle.has_method("lane_absorber"):
		var lure = battle.lane_absorber(side, lane)
		if lure != null and is_instance_valid(lure):
			if absf(float(lure.position.x) - position.x) <= reach:
				return lure
			return null
	var best = null
	var best_d := reach
	var mine := lane
	for foe in battle.hostile_targets(side):
		if foe.has_method("is_perched") and foe.is_perched():
			continue
		if reach <= 120.0 and foe.has_method("is_airborne") and foe.is_airborne():
			continue
		if not battle.is_boss(foe) and not _blade_lane(int(foe.lane), mine):
			continue
		var dist: float = absf(float(foe.position.x) - position.x)
		if dist <= best_d:
			best_d = dist
			best = foe
	return best


func _gate_in(reach: float) -> bool:
	var front: float = float(battle.enemy_front) if side == 0 else float(battle.player_front)
	var cap := reach
	if battle == null or not battle.has_method("blade_wide") or not battle.blade_wide(self):
		cap = minf(reach, 150.0)
	return abs(front - position.x) <= cap


func _revive() -> void:
	alive = true
	hp = max_hp
	invuln = 1.1
	visible = true
	down_timer = 0.0
	dragging = false
	winding = false
	act = 0.0
	var revive_y: float = battle.lane_y(1)
	lane = 1
	var home_x: float = float(battle.player_rear) if side == 0 else float(battle.enemy_rear)
	position = Vector2(home_x, revive_y)
	net_pos = position
	home_lock = 0.55 if battle.duel else 0.0
	battle.float_text(position + Vector2(-16, -40), "RETURN", Color("f3e6c8"))


func _pose() -> Dictionary:
	var phase := "idle"
	var t := 0.0
	var beat := 0
	if not alive:
		phase = "fall"
		t = clampf(1.0 - down_timer / RESPAWN, 0.0, 1.0)
	elif numb > 0.0:
		phase = "hurt"
		t = 0.0
	elif act > 0.0:
		phase = "act"
		var u := 1.0 - clampf(act, 0.0, 1.0)
		beat = mini(3, int(u * 4.0))
		t = clampf(u * 4.0 - float(beat), 0.0, 1.0)
	elif hurt > 0.0:
		phase = "hurt"
		t = 1.0 - clampf(hurt, 0.0, 1.0)
	elif stepping:
		phase = "march"
	var pose := {"phase": phase, "t": t, "clock": bob_time, "flash": flash, "beat": beat}
	if act_tool == "bow" and winding:
		pose["tool"] = "bow"
	return pose


func _build_picture() -> void:
	if _body != null:
		return
	Stamp.ensure()
	_body = Sprite2D.new()
	_body.centered = false
	_body.offset = FrameBake.offset()
	_body.region_enabled = true
	_body.region_filter_clip_enabled = true
	_body.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	_body.region_rect = FrameBake.region(0)
	_flash_mat = FrameBake.flash_material()
	_body.material = _flash_mat
	add_child(_body)
	_held = HeldBlade.new()
	_held.z_index = 1
	_held.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	_held.visible = false
	add_child(_held)
	_fist = Sprite2D.new()
	_fist.centered = false
	_fist.z_index = 2
	_fist.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	_fist.visible = false
	var fist_mat := ShaderMaterial.new()
	fist_mat.shader = load("res://shaders/fist_cover.gdshader")
	_fist.material = fist_mat
	add_child(_fist)
	_stowed = HeldBlade.new()
	_stowed.stowed = true
	_stowed.z_index = 0
	_stowed.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	_stowed.visible = false
	add_child(_stowed)
	_slash_fx = OutwardSlash.new()
	_slash_fx.host = self
	_slash_fx.z_as_relative = false
	_slash_fx.z_index = 520
	_slash_fx.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	_slash_fx.visible = false
	add_child(_slash_fx)
	_fire = EnhanceFire.new()
	_fire.z_index = 2
	add_child(_fire)
	_mark = _px(Vector2(-8, -78), Vector2(16, 3), Color("c44536"))
	_bar = _px(Vector2(-26, -88), Vector2(52, 6), Color(0, 0, 0, 0.7))
	_bar_fill = _px(Vector2(-26, -88), Vector2(52, 6), Color("f2d38a"))
	_gem = Sprite2D.new()
	_gem.texture = Stamp.disc_tex
	_gem.centered = true
	_gem.position = Vector2(32, -85)
	_gem.scale = Vector2.ONE * (3.5 / Stamp.disc_r)
	_gem.modulate = Color("e6c36a")
	_gem.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	_gem.visible = false
	add_child(_gem)
	_arc_a = _arc_sprite(Stamp.arc_outer)
	_arc_b = _arc_sprite(Stamp.arc_inner)
	_muzzle_glow = _disc_sprite()
	_muzzle_core = _disc_sprite()
	_bone = _mark_sprite(Stamp.bone_tex, Stamp.bone_offset)
	_numb = _mark_sprite(Stamp.numb_tex, Stamp.numb_offset)


func _px(at: Vector2, size: Vector2, tint: Color) -> Sprite2D:
	var sprite := Sprite2D.new()
	sprite.texture = Stamp.pixel
	sprite.centered = false
	sprite.position = at
	sprite.scale = size
	sprite.modulate = tint
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(sprite)
	return sprite


func _arc_sprite(tex: Texture2D) -> Sprite2D:
	var sprite := Sprite2D.new()
	sprite.texture = tex
	sprite.centered = true
	sprite.visible = false
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	sprite.z_index = 3
	add_child(sprite)
	return sprite


func _disc_sprite() -> Sprite2D:
	var sprite := Sprite2D.new()
	sprite.texture = Stamp.disc_tex
	sprite.centered = true
	sprite.visible = false
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	sprite.z_index = 3
	add_child(sprite)
	return sprite


func _mark_sprite(tex: Texture2D, offset: Vector2) -> Sprite2D:
	var sprite := Sprite2D.new()
	sprite.texture = tex
	sprite.centered = true
	sprite.offset = offset
	sprite.visible = false
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	sprite.z_index = 4
	add_child(sprite)
	return sprite


func _sync_picture() -> void:
	_sync_body()
	_sync_overlays()
	_sync_mount()


func set_horse_aura(on: bool) -> void:
	if on == horse_on:
		_sync_mount()
		return
	if on:
		if not alive:
			return
		horse_bonus = max_hp * 0.3
		horse_on = true
		max_hp += horse_bonus
		hp += horse_bonus
		_sync_mount()
		return
	var give := horse_bonus
	horse_on = false
	horse_bonus = 0.0
	max_hp = maxf(1.0, max_hp - give)
	if alive:
		hp = maxf(1.0, hp - give)
	_sync_mount()


func grant_life_double() -> void:
	if not alive:
		return
	hp *= 2.0
	base_max_hp *= 2.0
	max_hp = maxf(max_hp * 2.0, hp)
	sword_damage *= 2.0
	shoot_damage *= 2.0


func _sync_mount() -> void:
	if _mount == null:
		_mount = SuperFight.mount_root(self)
	if _mount == null:
		return
	_mount.visible = horse_on and alive
	_mount.scale = Vector2(1.0 if facing >= 0.0 else -1.0, 1.0)


func _sheet_look() -> Dictionary:
	if act_tool == "bow" and act > 0.0:
		var row: Dictionary = look.duplicate()
		row["weapon"] = "bow"
		return row
	return look


func _hero_slot() -> int:
	if act > 0.0 and alive and pending_kind == "sword":
		var u := 1.0 - clampf(act, 0.0, 1.0)
		if swing_hit <= 0:
			return 4
		if swing_hit == 1:
			return 5
		return 6 if u < 0.55 else 7
	if act > 0.0 and alive:
		var wind := 1.0 - clampf(act, 0.0, 1.0)
		var beat := mini(3, int(wind * 4.0))
		return 4 + beat
	if stepping and alive:
		var stride := fposmod(bob_time * 8.0, TAU) / TAU
		return clampi(int(stride * 4.0), 0, 3)
	return 0


func _painted_hero() -> bool:
	var dress := str(look.get("dress", ""))
	return str(look.get("paint", "")) == "hero" and (dress == "" or dress == "school" or dress == "night")


func _hero_cloth() -> String:
	var dress := str(look.get("dress", ""))
	if dress == "school":
		return "school"
	if dress == "night":
		return "night"
	if bool(look.get("sheet", false)):
		return "sheet"
	return "plain"


func _night_sheet_cell() -> Vector2i:
	var family := str(Painter._seat_item(look, "hand").get("family", ""))
	var phase := "idle"
	var act_u := 0.0
	var swing := 0
	if act > 0.0 and alive and pending_kind == "sword":
		phase = "act"
		family = "sword"
		act_u = 1.0 - clampf(act, 0.0, 1.0)
		swing = swing_hit
	elif act > 0.0 and alive and pending_kind == "shoot":
		phase = "act"
		family = "bow"
		act_u = 1.0 - clampf(act, 0.0, 1.0)
	elif act > 0.0 and alive and pending_kind == "cast":
		phase = "act"
		family = "wand"
		act_u = 1.0 - clampf(act, 0.0, 1.0)
	elif stepping and alive:
		phase = "march"
	return Painter.night_coat_cell(phase, bob_time, act_u, family, swing)


func _hero_frame_index() -> int:
	if act > 0.0 and alive and pending_kind == "sword":
		var u := 1.0 - clampf(act, 0.0, 1.0)
		var frame := mini(3, int(u * 4.0))
		if _hero_cloth() == "night":
			return _night_hit_frame(swing_hit, frame)
		return 8 + swing_hit * 4 + frame
	# A bow stays in the forward hand, the way the archer and the firebow
	# hold one. It does not drop back against the hip or lift over the head.
	var bow := str(Painter._seat_item(look, "hand").get("family", "")) == "bow"
	if act > 0.0 and alive and pending_kind == "shoot":
		var shot := 1.0 - clampf(act, 0.0, 1.0)
		if shot < 0.28 or shot > 0.72:
			return 2
		return 1
	# A wand stands up, then the head comes forward.
	if act > 0.0 and alive and pending_kind == "cast":
		var wind := 1.0 - clampf(act, 0.0, 1.0)
		if wind < 0.22:
			return 0
		if wind < 0.48:
			return 6
		if wind < 0.74:
			return 2
		return 0
	if stepping and alive:
		var stride := fposmod(bob_time * 8.0, TAU) / TAU
		var step := clampi(int(stride * 4.0), 0, 3)
		if bow and (step == 0 or step == 3):
			return 2
		return step
	if bow:
		return 2
	return 0


func _uses_action_sheet() -> bool:
	# Fighting poses for the nothing skin, the school uniform, and the new
	# skin. The body is painted. The weapon is drawn on afterwards.
	if not _painted_hero():
		return false
	var cloth := _hero_cloth()
	if cloth != "plain" and cloth != "school" and cloth != "sheet":
		return false
	return act > 0.0 and alive and (pending_kind == "sword" or pending_kind == "shoot" or pending_kind == "cast")


func _action_cell() -> Vector2i:
	var family := "sword"
	if pending_kind == "shoot":
		family = "bow"
	elif pending_kind == "cast":
		family = "wand"
	var along := 1.0 - clampf(act, 0.0, 1.0)
	return Painter.action_cell(along, family, swing_hit)


func _school_move_col() -> int:
	if stepping and alive:
		var stride := fposmod(bob_time * 8.0, TAU) / TAU
		return clampi(int(stride * 4.0), 0, 3)
	return 0


func _show_baked_sword() -> bool:
	# The school uniform and the action-sheet strikes have empty hands.
	# The paper doll draws whichever element is worn.
	if _hero_cloth() == "school" or _uses_action_sheet():
		return false
	# The night coat portrait is the fire sword. Any other element, and the
	# bow and the wand, use that same pose with the weapon drawn on top.
	if _hero_cloth() == "night":
		if not _ice_blade_view().is_empty():
			return false
		var worn: Dictionary = Painter._seat_item(look, "hand")
		if worn.is_empty():
			return true
		return str(worn.get("family", "")) == "sword" and str(worn.get("element", "")) == "fire"
	# The fire sword is part of the illustrated frame, the same way the new skin draws it.
	if not _ice_blade_view().is_empty():
		return false
	var item: Dictionary = Painter._seat_item(look, "hand")
	return str(item.get("family", "")) == "sword" and str(item.get("element", "")) == "fire"


func _paint_tex() -> Texture2D:
	var item: Dictionary = Painter._seat_item(look, "hand")
	var armed: bool = not item.is_empty() or not _ice_blade_view().is_empty()
	var bare := armed and not _show_baked_sword()
	return Painter.hero_cloth_frame(_hero_cloth(), _hero_frame_index(), bare)


func _sync_body() -> void:
	if _body == null:
		return
	var cloth := _hero_cloth()
	var action := _uses_action_sheet()
	var plain := _painted_hero() and cloth == "plain" and not action
	var school := _painted_hero() and cloth == "school"
	if plain:
		_body.visible = false
	elif action or school:
		_body.visible = true
		if _plain != null:
			_plain.visible = false
		var act_tex: Texture2D = Painter.SCHOOL_MOVE
		var cell := Vector2i(_school_move_col(), 0)
		if action:
			act_tex = Painter.action_tex(cloth)
			cell = _action_cell()
		if _body.texture != act_tex:
			_body.texture = act_tex
		_body.region_enabled = true
		_body.offset = Vector2(-190.0, -304.286)
		var act_rect := Rect2(float(cell.x) * 460.0, float(cell.y) * 380.0, 460.0, 380.0)
		if _body.region_rect != act_rect:
			_body.region_rect = act_rect
		_sheet = null
		_slot = -1
	elif _painted_hero() and cloth == "night":
		_body.visible = true
		if _plain != null:
			_plain.visible = false
		var night_tex: Texture2D = Painter.NIGHT_COAT if _show_baked_sword() else Painter.NIGHT_COAT_BARE
		if _body.texture != night_tex:
			_body.texture = night_tex
		_body.region_enabled = true
		_body.offset = Vector2(-190.0, -304.286)
		var cell := _night_sheet_cell()
		var rect := Rect2(float(cell.x) * 460.0, float(cell.y) * 380.0, 460.0, 380.0)
		if _body.region_rect != rect:
			_body.region_rect = rect
		_sheet = null
		_slot = -1
	elif _painted_hero():
		_body.visible = true
		if _plain != null:
			_plain.visible = false
		_body.region_enabled = false
		_body.offset = Vector2(-190.0, -304.286)
		var frame_tex := _paint_tex()
		if _body.texture != frame_tex:
			_body.texture = frame_tex
		_sheet = null
		_slot = -1
	else:
		_body.visible = true
		if _plain != null:
			_plain.visible = false
		if not _body.region_enabled:
			_body.region_enabled = true
			_body.offset = FrameBake.offset()
			_sheet = null
			_slot = -1
		var sheet_look: Dictionary = _sheet_look()
		var key := FrameBake.make_key(sheet_look, 0)
		if key != _sheet_key:
			_sheet = null
			_body.texture = null
			_sheet_key = key
			_slot = -1
		if _sheet == null:
			var tex := FrameBake.request(self, key, sheet_look, 0)
			if tex != null:
				_sheet = tex
				_body.texture = tex
				_slot = -1
		var slot := _hero_slot()
		if _sheet != null and slot != _slot:
			_slot = slot
			_body.region_rect = FrameBake.region(slot)
	var bob := 0.0
	if stepping and alive:
		bob = sin(bob_time * 8.0) * 1.5
	var pos := Vector2(0.0, bob)
	if alive and hurt > 0.0:
		pos.x -= facing * hurt * 18.0
		pos.y -= hurt * 6.0
	var surge := 0.0
	if alive and slash > 0.0:
		surge = clampf(slash / maxf(slash_full, 0.01), 0.0, 1.0)
		pos.x += facing * surge * 8.0
		pos.y += surge * (5.0 if slash_side == _sword_steps() - 1 else 3.0)
	if alive and winding and pending_kind == "sword" and act > 0.0 and _hero_cloth() == "night":
		var along := 1.0 - clampf(act, 0.0, 1.0)
		if swing_hit == 3:
			pos.x += facing * along * 12.0
		elif swing_hit == 0:
			pos.x += facing * along * 5.0
	if zap_t > 0.02 and alive:
		pos.x += sin(bob_time * 74.0) * 2.6
		pos.y += cos(bob_time * 57.0) * 1.8
	if _body.position != pos:
		_body.position = pos
	var fit := 168.0 / 380.0 if _painted_hero() else 1.0
	var face := HERO_SCALE * fit
	if facing < 0.0:
		face = -face
	var punch := 0.0
	if alive and hurt > 0.0:
		punch = hurt
	var pop := surge * 0.07
	var scl := Vector2(face * (1.0 + punch * 0.12 + pop), HERO_SCALE * fit * (1.0 - punch * 0.1 + pop))
	if _body.scale != scl:
		_body.scale = scl
	var tint := Color(1.0, 1.0, 1.0, 1.0)
	if alive and flash > 0.12:
		tint = Color(1.0, 1.0, 1.0, 1.0)
	elif alive and (hurt > 0.0 or numb > 0.0):
		tint = Color(1.0, 0.58, 0.54, 1.0)
	if alive and zap_t > 0.02:
		tint = tint.lerp(Color(0.72, 0.9, 1.0, 1.0), clampf(zap_t / 0.48, 0.0, 1.0))
	if alive and float(get_meta("frost", 0.0)) > 0.5:
		tint = Color(0.55, 0.84, 1.0, 1.0)
	if _body.modulate != tint:
		_body.modulate = tint
	var wash := 0.0
	if flash > 0.04:
		wash = clampf((flash - 0.02) / 0.1, 0.0, 1.0)
	if _flash_mat != null and absf(wash - _wash) > 0.03:
		_wash = wash
		_flash_mat.set_shader_parameter("wash", wash)
	if plain:
		var planted := pos
		if stepping and alive:
			planted.y -= sin(bob_time * 8.0) * 1.5
		_sync_plain(planted, scl, tint)
		return
	if _painted_hero():
		_sync_held_blade()
	else:
		if _held != null:
			_held.visible = false
		if _fist != null:
			_fist.visible = false
		if _stowed != null:
			_stowed.visible = false


func _sync_plain(pos: Vector2, scl: Vector2, tint: Color) -> void:
	if _plain == null:
		_plain = PlainDraw.new()
		_plain.z_index = 1
		_plain.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
		add_child(_plain)
	if _held != null:
		_held.visible = false
	if _fist != null:
		_fist.visible = false
	if _stowed != null:
		_stowed.visible = false
	_plain.visible = true
	_plain.position = pos
	_plain.scale = scl
	if flash > 0.04:
		var wash := clampf((flash - 0.02) / 0.1, 0.0, 1.0)
		tint = tint.lerp(Color(1.6, 1.6, 1.6, 1.0), wash)
	_plain.modulate = tint
	var phase := "idle"
	var act_u := 0.0
	var attack := ""
	if not alive:
		phase = "fall"
		act_u = clampf(1.0 - down_timer / RESPAWN, 0.0, 1.0)
	elif hurt > 0.0 and act <= 0.0:
		phase = "hurt"
	elif act > 0.0 and alive:
		phase = "act"
		act_u = 1.0 - clampf(act, 0.0, 1.0)
		if pending_kind == "shoot":
			attack = "bow"
		elif pending_kind == "cast":
			attack = "wand"
		else:
			attack = "sword"
	elif stepping and alive:
		phase = "march"
	var item := Painter._seat_item(look, "hand")
	var ice := _ice_blade_view()
	_plain.phase = phase
	_plain.clock = bob_time
	_plain.act_u = act_u
	_plain.attack = attack
	_plain.swing = swing_hit
	_plain.family = str(item.get("family", ""))
	_plain.element = str(item.get("element", ""))
	_plain.ice_phase = str(ice.get("phase", ""))
	_plain.ice_t = float(ice.get("t", 0.0))
	_plain.queue_redraw()


func _sync_overlays() -> void:
	var living := alive
	if _mark != null:
		_mark.visible = living
	if _bar != null:
		_bar.visible = living
	if _bar_fill != null:
		_bar_fill.visible = living
		if living:
			var ratio := clampf(hp / maxf(1.0, max_hp), 0.0, 1.0)
			_bar_fill.scale = Vector2(52.0 * ratio, 6.0)
			var fill := Color("f2d38a") if ratio > 0.35 else Color("e24b3b")
			if _bar_fill.modulate != fill:
				_bar_fill.modulate = fill
	if _gem != null:
		_gem.visible = living and level_stacks > 0
	_sync_slash()
	_sync_muzzle()
	_sync_ailment()


func _sync_slash() -> void:
	if _arc_a != null:
		_arc_a.visible = false
	if _arc_b != null:
		_arc_b.visible = false


func _place_arc(sprite: Sprite2D, show: bool, at: Vector2, flip: float, tint: Color) -> void:
	if sprite == null:
		return
	sprite.visible = show
	if not show:
		return
	sprite.position = at
	sprite.scale = Vector2(flip, 1.0)
	sprite.modulate = tint


func _sync_muzzle() -> void:
	var show := muzzle > 0.0 and alive
	if _muzzle_glow != null:
		_muzzle_glow.visible = show
	if _muzzle_core != null:
		_muzzle_core.visible = show
	if not show:
		return
	var alpha := clampf(muzzle / 0.2, 0.0, 1.0)
	var at := Vector2(facing * 34.0, -16.0)
	var rad: float = 8.0 + alpha * 14.0
	if _muzzle_glow != null:
		_muzzle_glow.position = at
		_muzzle_glow.scale = Vector2.ONE * (rad / Stamp.disc_r)
		_muzzle_glow.modulate = Color(1, 0.95, 0.7, alpha * 0.9)
	if _muzzle_core != null:
		_muzzle_core.position = at
		_muzzle_core.scale = Vector2.ONE * (4.0 / Stamp.disc_r)
		_muzzle_core.modulate = Color("fff6c8")


func _draw() -> void:
	if flash > 0.08 and alive:
		var ring := clampf(flash / 0.26, 0.0, 1.0)
		draw_arc(Vector2(0, -24), 18.0 + (1.0 - ring) * 12.0, 0.0, TAU, 16, Color(1, 1, 1, ring * 0.9), 2.4)
	if web_left > 0.02 and alive:
		var silk := Color(0.92, 0.94, 0.86, 0.9)
		draw_arc(Vector2(0, -28), 22.0, 0.3, PI - 0.3, 7, silk, 1.6)
		draw_line(Vector2(-16, -40), Vector2(16, -16), silk, 1.4)
		draw_line(Vector2(-14, -14), Vector2(18, -36), silk, 1.4)
	if zap_t <= 0.02 or not alive:
		return
	Stamp.paint_shock(self, zap_t, bob_time)


func _paint_slash(ci: CanvasItem) -> void:
	if not alive:
		return
	if not _ice_blade_view().is_empty():
		return
	var moving := winding and pending_kind == "sword" and act > 0.0 and act < 0.98
	var fading := slash > 0.0
	if not moving and not fading:
		return
	var life := 0.0
	var step := swing_hit
	if fading:
		life = clampf(slash / maxf(slash_full, 0.01), 0.0, 1.0)
		step = slash_side
	else:
		life = clampf((1.0 - act) * 1.15, 0.18, 0.82)
	var impact := Vector2(facing * 34.0, -18.0)
	if fading and slash_on_target:
		impact = to_local(slash_at) + Vector2(0.0, -18.0)
	var element := str(look.get("element", ""))
	if _hero_cloth() == "night":
		Painter.paint_night_slash(ci, impact, facing, step, life, _slash_color())
		return
	if Painter.paint_sword_trait(ci, impact, facing, step, life, element):
		return
	Painter.paint_outward_slash(ci, impact, facing, step, life, _slash_color())


func _sync_ailment() -> void:
	var chalk_on := bone_t > 0.0 and alive
	var numb_on := numb > 0.0 and alive
	if _bone != null:
		_bone.visible = chalk_on
		if chalk_on:
			var blink: float = 0.2 + 0.8 * absf(sin(bob_time * 16.0))
			var chalk_a: float = clampf(bone_t / 0.9, 0.0, 1.0) * blink
			_bone.modulate = Color(0.96, 0.94, 0.88, chalk_a)
	if _numb != null:
		_numb.visible = numb_on
		if numb_on:
			var ring_a: float = 0.28 + 0.22 * sin(bob_time * 6.0)
			_numb.modulate = Color(0.62, 0.9, 0.7, ring_a)


func _sync_aura() -> void:
	if _fire == null:
		return
	var burning: bool = alive and blaze > 0.0
	var bob: float = 0.0
	if stepping and alive:
		bob = sin(bob_time * 8.0) * 1.5
	var rig: Dictionary = {}
	if burning:
		rig = Painter.blaze_rig(_sheet_look(), _baked_pose())
	_fire.call("sync", burning, rig, facing, HERO_SCALE, bob)


func _baked_pose() -> Dictionary:
	var slot: int = _hero_slot()
	var phase: String = "march"
	var beat: int = 0
	var along: float = 0.0
	if slot >= 4:
		phase = "act"
		beat = slot - 4
		if beat == 0:
			along = 0.25
		elif beat == 1:
			along = 0.55
		elif beat == 2:
			along = 0.72
		else:
			along = 0.40
	var pose: Dictionary = {
		"phase": phase,
		"t": along,
		"clock": _slot_clock(slot),
		"flash": 0.0,
		"beat": beat,
	}
	if act_tool == "bow" and act > 0.0:
		pose["tool"] = "bow"
	return pose


func _slot_clock(slot: int) -> float:
	var idx: int = slot
	if slot >= 4:
		idx = slot - 4
	var theta: float = 0.45
	if idx == 1:
		theta = 1.20
	elif idx == 2:
		theta = 3.59
	elif idx == 3:
		theta = 4.34
	return theta / 8.0


func _ice_blade_view() -> Dictionary:
	if battle == null:
		return {}
	var gear = battle.get("weapons")
	if gear != null and float(gear.get("blade_left")) > 0.0 and gear.get("blade_who") == self:
		var swinging := winding and pending_kind == "sword" and act > 0.0 and act < 0.98
		if swinging:
			return {"phase": "slash", "t": clampf(1.0 - act, 0.0, 0.999)}
		return {"phase": "hold", "t": 0.0}
	var winds: Variant = battle.get("skill_winds")
	if not (winds is Array):
		return {}
	for raw in winds:
		if not (raw is Dictionary):
			continue
		var wind: Dictionary = raw
		if wind.get("who") != self or str(wind.get("id", "")) != "ice_blade":
			continue
		var span := maxf(float(wind.get("span", 1.0)), 0.05)
		return {"phase": "cast", "t": clampf(float(wind.get("age", 0.0)) / span, 0.0, 0.999)}
	return {}


func _sync_held_blade() -> void:
	if _held == null or _body == null:
		return
	var ice := _ice_blade_view()
	var item := Painter._seat_item(look, "hand")
	var frame := _hero_frame_index()
	var cloth := _hero_cloth()
	var night := cloth == "night"
	var action := _uses_action_sheet()
	var school := cloth == "school"
	var grip: Dictionary = Painter.hero_grip(frame)
	if night:
		var cell := _night_sheet_cell()
		grip = Painter.night_grip(cell.x, cell.y)
	elif action:
		var struck := _action_cell()
		grip = Painter.action_grip(cloth, struck.x, struck.y)
	elif school:
		grip = Painter.school_move_grip(_school_move_col())
	var posing := ""
	var pose_u := -1.0
	# The painted sheet already poses the arm. The weapon follows that picture.
	if not night and not action and not school and act > 0.0 and (act_tool == "wand" or act_tool == "bow"):
		posing = act_tool
		pose_u = 1.0 - clampf(act, 0.0, 1.0)
	if (item.is_empty() and ice.is_empty()) or _show_baked_sword():
		_held.visible = false
		if _fist != null:
			_fist.visible = false
	else:
		var at: Vector2 = grip["at"]
		var family := str(item.get("family", ""))
		_held.family = family
		_held.element = str(item.get("element", ""))
		_held.hand = Vector2(at.x - 190.0, at.y - 304.286)
		_held.direction = grip["dir"]
		_held.reach = Painter.gear_reach(family, float(grip["reach"]))
		_held.posing = posing
		_held.pose_u = pose_u
		_held.ice_phase = str(ice.get("phase", ""))
		_held.ice_t = float(ice.get("t", 0.0))
		_held.position = _body.position
		_held.scale = _body.scale
		_held.modulate = _body.modulate
		_held.visible = true
		_held.queue_redraw()
		if _fist != null:
			_fist.texture = _body.texture
			_fist.offset = _body.offset
			_fist.region_enabled = _body.region_enabled
			_fist.region_rect = _body.region_rect
			_fist.position = _body.position
			_fist.scale = _body.scale
			_fist.modulate = _body.modulate
			var fist_mat := _fist.material as ShaderMaterial
			if fist_mat != null:
				fist_mat.set_shader_parameter("hand_px", at)
				fist_mat.set_shader_parameter("radius", 18.0)
				var region := Vector2.ZERO
				if _body.region_enabled:
					region = _body.region_rect.size
				fist_mat.set_shader_parameter("region_size", region)
			_fist.visible = true
	if _stowed != null:
		_stowed.visible = false


class PlainDraw extends Node2D:
	const Painter = preload("res://scripts/painter.gd")

	var phase: String = "idle"
	var clock: float = 0.0
	var act_u: float = 0.0
	var attack: String = ""
	var swing: int = 0
	var family: String = ""
	var element: String = ""
	var ice_phase: String = ""
	var ice_t: float = 0.0

	func _draw() -> void:
		Painter.paint_plain_hero(self, phase, clock, act_u, attack, swing, family, element, Vector2(-190.0, -304.286), 1.0, ice_phase, ice_t)


class HeldBlade extends Node2D:
	const Painter = preload("res://scripts/painter.gd")

	var stowed: bool = false
	var family: String = ""
	var element: String = ""
	var hand: Vector2 = Vector2.ZERO
	var direction: Vector2 = Vector2.RIGHT
	var reach: float = 0.0
	var posing: String = ""
	var pose_u: float = -1.0
	var ice_phase: String = ""
	var ice_t: float = 0.0

	func _draw() -> void:
		if ice_phase != "":
			Painter.paint_ice_skill(self, hand, direction, ice_phase, ice_t)
			return
		if family == "" or reach <= 1.0:
			return
		var tilt := 0.0
		var at := hand
		if not stowed:
			var along := pose_u if posing == family else -1.0
			var pose := Painter.gear_pose(family, along)
			tilt = pose.x
			at += Vector2(pose.y * 10.0, -48.0 * pose.y)
		Painter.paint_equipped_weapon(self, family, element, at, direction, reach, tilt)


class OutwardSlash extends Node2D:
	var host: Node = null

	func _draw() -> void:
		if host != null:
			host.call("_paint_slash", self)
