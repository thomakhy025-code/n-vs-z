extends RefCounted

# The nothing skin. One painted boy, cut into a torso, two legs, and an arm,
# so the limbs can move every frame and a weapon can sit in the fist.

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
const SHOULDER_L: Vector2 = Vector2(156.0, 416.0)
const SHOULDER_R: Vector2 = Vector2(310.0, 416.0)


static func pose_of(phase: String, clock: float, act_u: float, attack: String, swing: int, family: String) -> Dictionary:
	var step := sin(clock * 8.0)
	var bob := sin(clock * 2.4) * 2.5
	var leg_a := 0.0
	var lift_l := 0.0
	var lift_r := 0.0
	var arm_l := 0.18 + sin(clock * 1.7) * 0.045
	var arm_r := -0.18
	if phase == "march":
		bob = -absf(step) * 8.0
		leg_a = step * 0.16
		lift_l = maxf(step, 0.0) * 26.0
		lift_r = maxf(-step, 0.0) * 26.0
		arm_l = 0.235 + step * 0.185
		arm_r = -0.235 + step * 0.185
	elif phase == "hurt":
		bob = 5.0
		arm_l = 0.35
		arm_r = -0.35
	elif phase == "fall":
		bob = 8.0 + act_u * 40.0
		leg_a = 0.22
		arm_l = 0.55
		arm_r = -0.7
	var armed := family == "sword" or family == "bow" or family == "wand"
	if phase != "hurt" and phase != "fall":
		if attack == "sword" or attack == "punch":
			arm_r = _sword_angle(act_u, swing)
		elif attack == "bow":
			arm_r = lerpf(-1.45, -0.95, sin(clampf(act_u, 0.0, 1.0) * PI))
		elif attack == "wand":
			arm_r = lerpf(-2.35, -1.35, sin(clampf(act_u, 0.0, 1.0) * PI))
		elif armed:
			arm_r = _hold_angle(family)
	return {
		"bob": bob,
		"leg_a": leg_a,
		"lift_l": lift_l,
		"lift_r": lift_r,
		"arm_l": arm_l,
		"arm_r": arm_r,
	}


static func paint_under(ci: CanvasItem, pose: Dictionary, origin: Vector2, view: float) -> void:
	var bob := float(pose["bob"])
	var drop := Vector2(0.0, bob)
	_blit(ci, LEG_L, HIP_L + drop + Vector2(0.0, -float(pose["lift_l"])), HIP_L, float(pose["leg_a"]), 1.0, false, origin, view)
	_blit(ci, LEG_R, HIP_R + drop + Vector2(0.0, -float(pose["lift_r"])), HIP_R, -float(pose["leg_a"]), 1.0, false, origin, view)
	_blit(ci, TORSO, drop, Vector2.ZERO, 0.0, 1.0, false, origin, view)
	_blit(ci, ARM, SHOULDER_L + drop, ARM_PIVOT, float(pose["arm_l"]), ARM_SCALE, true, origin, view)


static func paint_weapon_arm(ci: CanvasItem, pose: Dictionary, origin: Vector2, view: float) -> void:
	var drop := Vector2(0.0, float(pose["bob"]))
	_blit(ci, ARM, SHOULDER_R + drop, ARM_PIVOT, float(pose["arm_r"]), ARM_SCALE, false, origin, view)


static func fist_of(pose: Dictionary, origin: Vector2, view: float) -> Dictionary:
	var shoulder := SHOULDER_R + Vector2(0.0, float(pose["bob"]))
	var ang := float(pose["arm_r"])
	var rel := (FIST - ARM_PIVOT) * ARM_SCALE
	var turned := Vector2(rel.x * cos(ang) - rel.y * sin(ang), rel.x * sin(ang) + rel.y * cos(ang))
	var src := shoulder + turned
	var at := origin + _src_to_tex(src) * view
	var direction := turned
	if direction.length() < 0.001:
		direction = Vector2(0.0, 1.0)
	else:
		direction = direction.normalized()
	return {"at": at, "dir": direction}


static func _hold_angle(family: String) -> float:
	if family == "bow":
		return -1.25
	if family == "wand":
		return -2.2
	return -2.35


static func _sword_angle(act_u: float, swing: int) -> float:
	var u := clampf(act_u, 0.0, 1.0)
	var eased := u * u * (3.0 - 2.0 * u)
	var a0 := -2.35
	var a1 := -1.0
	if swing == 1:
		a0 = -1.15
		a1 = -2.6
	elif swing >= 2:
		a0 = -2.55
		a1 = -0.9
	return lerpf(a0, a1, eased)


static func _src_to_tex(src: Vector2) -> Vector2:
	return Vector2((src.x - CENTER_X) * FIT + TEX_FEET.x, (src.y - SHOE_Y) * FIT + TEX_FEET.y)


static func _blit(ci: CanvasItem, tex: Texture2D, anchor: Vector2, pivot: Vector2, ang: float, scale: float, mirror: bool, origin: Vector2, view: float) -> void:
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
		var rel := Vector2((local.x - pivot.x) * scale, (local.y - pivot.y) * scale)
		var turned := Vector2(rel.x * c - rel.y * s, rel.x * s + rel.y * c)
		corners.append(origin + _src_to_tex(anchor + turned) * view)
	var white := Color(1, 1, 1, 1)
	ci.draw_polygon(corners, PackedColorArray([white, white, white, white]), uvs, tex)
