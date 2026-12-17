extends RefCounted

# The nothing skin. The walk uses the new skin's stride: one foot reaches
# along the road, the other trails, and the body leans into the step.
# A slash winds up and cuts through. A shot draws the string and lets go.

const TORSO: Texture2D = preload("res://art/hero/plain/torso.png")
const LEG_L: Texture2D = preload("res://art/hero/plain/leg_l.png")
const LEG_R: Texture2D = preload("res://art/hero/plain/leg_r.png")
const ARM: Texture2D = preload("res://art/hero/plain/arm.png")

const CENTER_X: float = 234.0
const SHOE_Y: float = 881.0
const FIT: float = 168.0 / 884.0
const TEX_FEET: Vector2 = Vector2(190.0, 346.0)
const ARM_SCALE: float = 0.50
const ARM_PIVOT: Vector2 = Vector2(100.0, 2.0)
const FIST: Vector2 = Vector2(99.0, 497.0)
const HIP_L: Vector2 = Vector2(183.0, 628.0)
const HIP_R: Vector2 = Vector2(289.0, 628.0)
const HIP: Vector2 = Vector2(236.0, 628.0)
const SHOULDER_L: Vector2 = Vector2(156.0, 416.0)
const SHOULDER_R: Vector2 = Vector2(310.0, 416.0)
const LEG_LEN: float = 250.0
const STRIDE: float = 0.50


static func pose_of(phase: String, clock: float, act_u: float, attack: String, swing: int, family: String) -> Dictionary:
	var step := sin(clock * 8.0)
	var bob := sin(clock * 2.4) * 2.5
	var shift := sin(clock * 1.4) * 2.0
	var lean := 0.0
	var leg_l := 0.0
	var leg_r := 0.0
	var lift_l := 0.0
	var lift_r := 0.0
	var scale_l := 1.0
	var scale_r := 1.0
	var arm_l := 0.16 + sin(clock * 1.7) * 0.04
	var arm_r := -0.16
	if phase == "march":
		var gait := clock * 8.0
		var s := sin(gait)
		var c := cos(gait)
		bob = s * s * 9.0
		shift = s * 12.0
		lean = 0.06 + s * 0.045
		leg_r = -s * STRIDE
		leg_l = s * STRIDE
		lift_r = maxf(c, 0.0) * 26.0
		lift_l = maxf(-c, 0.0) * 26.0
		scale_r = _plant_scale(leg_r, 1.0 - clampf(c, 0.0, 1.0))
		scale_l = _plant_scale(leg_l, 1.0 - clampf(-c, 0.0, 1.0))
		arm_l = -s * 0.52
		if family == "sword":
			arm_r = -1.72 + s * 0.36
		elif family == "bow":
			arm_r = -1.62 + s * 0.08
			arm_l = 0.22 - s * 0.18
		elif family == "wand":
			arm_r = -2.15 + s * 0.12
		else:
			arm_r = s * 0.55
	elif phase == "hurt":
		bob = 6.0
		lean = -0.08
		arm_l = 0.4
		arm_r = -0.45
	elif phase == "fall":
		bob = 10.0 + act_u * 46.0
		lean = 0.35 * act_u
		leg_l = 0.3
		leg_r = -0.2
		arm_l = 0.7
		arm_r = -0.9
	if phase != "hurt" and phase != "fall":
		if attack == "sword" or attack == "punch":
			var slash := _slash(act_u, swing)
			bob = float(slash["bob"])
			shift = float(slash["shift"])
			lean = float(slash["lean"])
			leg_l = float(slash["leg_l"])
			leg_r = float(slash["leg_r"])
			lift_l = float(slash["lift_l"])
			lift_r = float(slash["lift_r"])
			scale_l = _plant_scale(leg_l, 1.0)
			scale_r = _plant_scale(leg_r, 1.0)
			arm_l = float(slash["arm_l"])
			arm_r = float(slash["arm_r"])
		elif attack == "bow":
			var shot := _shot(act_u)
			bob = float(shot["bob"])
			shift = float(shot["shift"])
			lean = float(shot["lean"])
			leg_l = float(shot["leg_l"])
			leg_r = float(shot["leg_r"])
			lift_l = 0.0
			lift_r = 0.0
			scale_l = _plant_scale(leg_l, 1.0)
			scale_r = _plant_scale(leg_r, 1.0)
			arm_l = float(shot["arm_l"])
			arm_r = float(shot["arm_r"])
		elif attack == "wand":
			arm_r = lerpf(-2.35, -1.25, sin(clampf(act_u, 0.0, 1.0) * PI))
			lean = sin(clampf(act_u, 0.0, 1.0) * PI) * 0.08
		elif phase != "march" and (family == "sword" or family == "bow" or family == "wand"):
			arm_r = _hold_angle(family)
	return {
		"bob": bob,
		"shift": shift,
		"lean": lean,
		"leg_l": leg_l,
		"leg_r": leg_r,
		"lift_l": lift_l,
		"lift_r": lift_r,
		"scale_l": scale_l,
		"scale_r": scale_r,
		"arm_l": arm_l,
		"arm_r": arm_r,
	}


static func paint_under(ci: CanvasItem, pose: Dictionary, origin: Vector2, view: float) -> void:
	var hip := _hip(pose)
	var drop := Vector2(float(pose["shift"]), float(pose["bob"]))
	_blit(ci, LEG_L, HIP_L + drop + Vector2(0.0, -float(pose["lift_l"])), HIP_L, float(pose["leg_l"]), Vector2(1.0, float(pose["scale_l"])), false, origin, view)
	_blit(ci, LEG_R, HIP_R + drop + Vector2(0.0, -float(pose["lift_r"])), HIP_R, float(pose["leg_r"]), Vector2(1.0, float(pose["scale_r"])), false, origin, view)
	_blit(ci, TORSO, hip, HIP, float(pose["lean"]), Vector2.ONE, false, origin, view)
	_blit(ci, ARM, _shoulder(SHOULDER_L, pose), ARM_PIVOT, float(pose["arm_l"]), Vector2(ARM_SCALE, ARM_SCALE), true, origin, view)


static func paint_weapon_arm(ci: CanvasItem, pose: Dictionary, origin: Vector2, view: float) -> void:
	_blit(ci, ARM, _shoulder(SHOULDER_R, pose), ARM_PIVOT, float(pose["arm_r"]), Vector2(ARM_SCALE, ARM_SCALE), false, origin, view)


static func fist_of(pose: Dictionary, origin: Vector2, view: float) -> Dictionary:
	var ang := float(pose["arm_r"])
	var rel := (FIST - ARM_PIVOT) * ARM_SCALE
	var turned := Vector2(rel.x * cos(ang) - rel.y * sin(ang), rel.x * sin(ang) + rel.y * cos(ang))
	var src: Vector2 = _shoulder(SHOULDER_R, pose) + turned
	var at := origin + _src_to_tex(src) * view
	var direction := turned
	if direction.length() < 0.001:
		direction = Vector2(0.0, 1.0)
	else:
		direction = direction.normalized()
	return {"at": at, "dir": direction}


static func _slash(act_u: float, swing: int) -> Dictionary:
	# 0 overhead cut, 1 rising cut, 2 step-in thrust.
	var wind_arm := -2.95
	var cut_arm := -0.72
	var wind_lean := -0.2
	var cut_lean := 0.26
	var wind_shift := -12.0
	var cut_shift := 20.0
	var wind_leg_r := 0.18
	var cut_leg_r := -0.52
	var wind_leg_l := -0.08
	var cut_leg_l := 0.4
	var arm_l := 0.55
	if swing == 1:
		wind_arm = -0.42
		cut_arm = -2.45
		wind_lean = 0.1
		cut_lean = -0.12
		wind_shift = 8.0
		cut_shift = -6.0
		wind_leg_r = -0.2
		cut_leg_r = 0.1
		wind_leg_l = 0.15
		cut_leg_l = -0.28
		arm_l = -0.2
	elif swing >= 2:
		wind_arm = -2.45
		cut_arm = -1.15
		wind_lean = -0.16
		cut_lean = 0.22
		wind_shift = -10.0
		cut_shift = 26.0
		wind_leg_r = -0.12
		cut_leg_r = -0.62
		wind_leg_l = 0.08
		cut_leg_l = 0.42
		arm_l = 0.35
	var u := clampf(act_u, 0.0, 1.0)
	var arm := _hold_angle("sword")
	var lean := 0.0
	var shift := 0.0
	var leg_r := 0.0
	var leg_l := 0.0
	var bob := 2.0
	if u < 0.30:
		var w := _smooth(u / 0.30)
		arm = lerpf(_hold_angle("sword"), wind_arm, w)
		lean = lerpf(0.0, wind_lean, w)
		shift = lerpf(0.0, wind_shift, w)
		leg_r = lerpf(0.0, wind_leg_r, w)
		leg_l = lerpf(0.0, wind_leg_l, w)
		bob = lerpf(2.0, 5.0, w)
	elif u < 0.78:
		var e := 1.0 - pow(1.0 - (u - 0.30) / 0.48, 2.5)
		arm = lerpf(wind_arm, cut_arm, e)
		lean = lerpf(wind_lean, cut_lean, e)
		shift = lerpf(wind_shift, cut_shift, e)
		leg_r = lerpf(wind_leg_r, cut_leg_r, e)
		leg_l = lerpf(wind_leg_l, cut_leg_l, e)
		bob = lerpf(5.0, 1.0, e)
	else:
		var r := _smooth((u - 0.78) / 0.22)
		arm = lerpf(cut_arm, _hold_angle("sword"), r)
		lean = lerpf(cut_lean, 0.04, r)
		shift = lerpf(cut_shift, 0.0, r)
		leg_r = lerpf(cut_leg_r, -0.08, r)
		leg_l = lerpf(cut_leg_l, 0.06, r)
		bob = lerpf(1.0, 2.0, r)
		arm_l = lerpf(arm_l, 0.2, r)
	return {
		"bob": bob,
		"shift": shift,
		"lean": lean,
		"leg_l": leg_l,
		"leg_r": leg_r,
		"lift_l": 0.0,
		"lift_r": 0.0,
		"arm_l": arm_l,
		"arm_r": arm,
	}


static func _shot(act_u: float) -> Dictionary:
	var u := clampf(act_u, 0.0, 1.0)
	var aim := -1.62
	var arm_r := aim
	var arm_l := 0.2
	var lean := 0.0
	var shift := 0.0
	var bob := 2.0
	if u < 0.18:
		var w := _smooth(u / 0.18)
		arm_r = lerpf(-1.2, aim, w)
		arm_l = lerpf(0.16, 0.35, w)
		lean = lerpf(0.0, -0.04, w)
	elif u < 0.62:
		var d := _smooth((u - 0.18) / 0.44)
		arm_r = aim
		arm_l = lerpf(0.35, -1.15, d)
		lean = lerpf(-0.04, -0.12, d)
		shift = lerpf(0.0, -10.0, d)
		bob = lerpf(2.0, 4.0, d)
	elif u < 0.8:
		var r := 1.0 - pow(1.0 - (u - 0.62) / 0.18, 2.2)
		arm_r = aim + r * 0.08
		arm_l = lerpf(-1.15, 0.7, r)
		lean = lerpf(-0.12, 0.08, r)
		shift = lerpf(-10.0, 8.0, r)
		bob = lerpf(4.0, 1.0, r)
	else:
		var r := _smooth((u - 0.8) / 0.2)
		arm_r = lerpf(-1.54, -1.25, r)
		arm_l = lerpf(0.7, 0.2, r)
		lean = lerpf(0.08, 0.0, r)
		shift = lerpf(8.0, 0.0, r)
	return {
		"bob": bob,
		"shift": shift,
		"lean": lean,
		"leg_l": 0.26,
		"leg_r": -0.32,
		"arm_l": arm_l,
		"arm_r": arm_r,
	}


static func _hold_angle(family: String) -> float:
	if family == "bow":
		return -1.25
	if family == "wand":
		return -2.2
	return -2.3


static func _plant_scale(ang: float, plant: float) -> float:
	var reach := maxf(cos(absf(ang)), 0.62)
	return lerpf(1.0, 1.0 / reach, clampf(plant, 0.0, 1.0))


static func _smooth(t: float) -> float:
	var u := clampf(t, 0.0, 1.0)
	return u * u * (3.0 - 2.0 * u)


static func _hip(pose: Dictionary) -> Vector2:
	return HIP + Vector2(float(pose["shift"]), float(pose["bob"]))


static func _shoulder(rest: Vector2, pose: Dictionary) -> Vector2:
	return _hip(pose) + _turn(rest - HIP, float(pose["lean"]))


static func _turn(v: Vector2, ang: float) -> Vector2:
	return Vector2(v.x * cos(ang) - v.y * sin(ang), v.x * sin(ang) + v.y * cos(ang))


static func _src_to_tex(src: Vector2) -> Vector2:
	return Vector2((src.x - CENTER_X) * FIT + TEX_FEET.x, (src.y - SHOE_Y) * FIT + TEX_FEET.y)


static func _blit(ci: CanvasItem, tex: Texture2D, anchor: Vector2, pivot: Vector2, ang: float, scale: Vector2, mirror: bool, origin: Vector2, view: float) -> void:
	var wide := float(tex.get_width())
	var tall := float(tex.get_height())
	var c := cos(ang)
	var s := sin(ang)
	var uvs := PackedVector2Array([Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1)])
	if mirror:
		uvs = PackedVector2Array([Vector2(1, 0), Vector2(0, 0), Vector2(0, 1), Vector2(1, 1)])
	var locals: Array[Vector2] = [Vector2(0.0, 0.0), Vector2(wide, 0.0), Vector2(wide, tall), Vector2(0.0, tall)]
	var corners := PackedVector2Array()
	for local in locals:
		var rel := Vector2((local.x - pivot.x) * scale.x, (local.y - pivot.y) * scale.y)
		var turned := Vector2(rel.x * c - rel.y * s, rel.x * s + rel.y * c)
		corners.append(origin + _src_to_tex(anchor + turned) * view)
	var white := Color(1, 1, 1, 1)
	ci.draw_polygon(corners, PackedColorArray([white, white, white, white]), uvs, tex)
