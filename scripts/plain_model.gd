extends RefCounted

# The nothing skin, jointed the way a person is jointed.
# The knee bends so the foot clears the ground. The elbow bends so a cut
# can chamber and then reach, and so a bow hand can pull back to the cheek.

const TORSO: Texture2D = preload("res://art/hero/plain/torso.png")
const THIGH_L: Texture2D = preload("res://art/hero/plain/thigh_l.png")
const THIGH_R: Texture2D = preload("res://art/hero/plain/thigh_r.png")
const SHIN_L: Texture2D = preload("res://art/hero/plain/shin_l.png")
const SHIN_R: Texture2D = preload("res://art/hero/plain/shin_r.png")
const UPPER: Texture2D = preload("res://art/hero/plain/arm_upper.png")
const FORE: Texture2D = preload("res://art/hero/plain/arm_fore.png")

const CENTER_X: float = 234.0
const SHOE_Y: float = 881.0
const FIT: float = 168.0 / 884.0
const TEX_FEET: Vector2 = Vector2(190.0, 346.0)
const ARM_SCALE: float = 0.50
const ARM_PIVOT: Vector2 = Vector2(100.0, 2.0)
const ELBOW_PT: Vector2 = Vector2(109.0, 236.0)
const FORE_PIVOT: Vector2 = Vector2(109.0, 16.0)
const FORE_FIST: Vector2 = Vector2(99.0, 277.0)
const HIP_L: Vector2 = Vector2(183.0, 628.0)
const HIP_R: Vector2 = Vector2(289.0, 628.0)
const HIP: Vector2 = Vector2(236.0, 628.0)
const KNEE_L: Vector2 = Vector2(180.0, 746.0)
const KNEE_R: Vector2 = Vector2(300.0, 746.0)
const SHOULDER_L: Vector2 = Vector2(156.0, 416.0)
const SHOULDER_R: Vector2 = Vector2(310.0, 416.0)


static func pose_of(phase: String, clock: float, act_u: float, attack: String, swing: int, family: String) -> Dictionary:
	var bob := sin(clock * 2.4) * 2.5
	var shift := sin(clock * 1.4) * 2.0
	var lean := 0.0
	var pose := _still()
	pose["bob"] = bob
	pose["shift"] = shift
	pose["lean"] = lean
	if phase == "march":
		pose = _march(clock * 8.0, family)
	elif phase == "hurt":
		pose["bob"] = 6.0
		pose["lean"] = -0.08
		pose["knee_l"] = 0.45
		pose["knee_r"] = 0.45
		pose["sho_l"] = 0.35
		pose["sho_r"] = -0.35
		pose["elb_l"] = 0.7
		pose["elb_r"] = 0.7
	elif phase == "fall":
		pose["bob"] = 10.0 + act_u * 46.0
		pose["lean"] = 0.3 * act_u
		pose["thigh_l"] = 0.25
		pose["thigh_r"] = -0.15
		pose["knee_l"] = 0.8
		pose["knee_r"] = 0.7
		pose["sho_l"] = 0.6
		pose["sho_r"] = -0.8
		pose["elb_l"] = 0.4
		pose["elb_r"] = 0.3
	if phase != "hurt" and phase != "fall":
		if attack == "sword" or attack == "punch":
			pose = _slash(act_u, swing)
		elif attack == "bow":
			pose = _shot(act_u)
		elif attack == "wand":
			var wand := sin(clampf(act_u, 0.0, 1.0) * PI)
			pose["sho_r"] = lerpf(-2.2, -1.35, wand)
			pose["elb_r"] = lerpf(0.55, 0.15, wand)
			pose["lean"] = wand * 0.08
		elif phase != "march" and (family == "sword" or family == "bow" or family == "wand"):
			pose["sho_r"] = _hold_shoulder(family)
			pose["elb_r"] = _hold_elbow(family)
	return pose


static func paint_under(ci: CanvasItem, pose: Dictionary, origin: Vector2, view: float) -> void:
	var drop := Vector2(float(pose["shift"]), float(pose["bob"]))
	var hip_l := HIP_L + drop
	var hip_r := HIP_R + drop
	var thigh_l := float(pose["thigh_l"])
	var thigh_r := float(pose["thigh_r"])
	_blit(ci, THIGH_L, hip_l, HIP_L, thigh_l, Vector2.ONE, false, origin, view)
	_blit(ci, THIGH_R, hip_r, HIP_R, thigh_r, Vector2.ONE, false, origin, view)
	var knee_l := _end(hip_l, KNEE_L - HIP_L, thigh_l, false)
	var knee_r := _end(hip_r, KNEE_R - HIP_R, thigh_r, false)
	_blit(ci, SHIN_L, knee_l, KNEE_L, thigh_l + float(pose["knee_l"]), Vector2.ONE, false, origin, view)
	_blit(ci, SHIN_R, knee_r, KNEE_R, thigh_r + float(pose["knee_r"]), Vector2.ONE, false, origin, view)
	_blit(ci, TORSO, _hip(pose), HIP, float(pose["lean"]), Vector2.ONE, false, origin, view)
	var arm_scale := Vector2(ARM_SCALE, ARM_SCALE)
	_blit(ci, UPPER, _shoulder(SHOULDER_L, pose), ARM_PIVOT, float(pose["sho_l"]), arm_scale, true, origin, view)
	_blit(ci, UPPER, _shoulder(SHOULDER_R, pose), ARM_PIVOT, float(pose["sho_r"]), arm_scale, false, origin, view)


static func paint_hands(ci: CanvasItem, pose: Dictionary, origin: Vector2, view: float) -> void:
	var arm_scale := Vector2(ARM_SCALE, ARM_SCALE)
	var left := _shoulder(SHOULDER_L, pose)
	var right := _shoulder(SHOULDER_R, pose)
	var elbow_l := _end(left, (ELBOW_PT - ARM_PIVOT) * ARM_SCALE, float(pose["sho_l"]), true)
	var elbow_r := _end(right, (ELBOW_PT - ARM_PIVOT) * ARM_SCALE, float(pose["sho_r"]), false)
	_blit(ci, FORE, elbow_l, FORE_PIVOT, float(pose["sho_l"]) + float(pose["elb_l"]), arm_scale, true, origin, view)
	_blit(ci, FORE, elbow_r, FORE_PIVOT, float(pose["sho_r"]) + float(pose["elb_r"]), arm_scale, false, origin, view)


static func fist_of(pose: Dictionary, origin: Vector2, view: float) -> Dictionary:
	var shoulder := _shoulder(SHOULDER_R, pose)
	var elbow := _end(shoulder, (ELBOW_PT - ARM_PIVOT) * ARM_SCALE, float(pose["sho_r"]), false)
	var grip := (FORE_FIST - FORE_PIVOT) * ARM_SCALE
	var turned := _turn(grip, float(pose["sho_r"]) + float(pose["elb_r"]))
	var at := origin + _src_to_tex(elbow + turned) * view
	var direction := turned
	if direction.length() < 0.001:
		direction = Vector2(0.0, 1.0)
	else:
		direction = direction.normalized()
	return {"at": at, "dir": direction}


static func _still() -> Dictionary:
	return {
		"bob": 0.0, "shift": 0.0, "lean": 0.0,
		"thigh_l": 0.0, "thigh_r": 0.0, "knee_l": 0.14, "knee_r": 0.14,
		"sho_l": 0.16, "sho_r": -0.16, "elb_l": 0.35, "elb_r": 0.35,
	}


static func _march(gait: float, family: String) -> Dictionary:
	var s := sin(gait)
	var c := cos(gait)
	var pose := _still()
	pose["bob"] = s * s * 8.0
	pose["shift"] = s * 8.0
	pose["lean"] = 0.04 + s * 0.03
	pose["thigh_r"] = -s * 0.42
	pose["thigh_l"] = s * 0.42
	pose["knee_r"] = 0.16 + maxf(c, 0.0) * 1.05 + maxf(-s, 0.0) * 0.22
	pose["knee_l"] = 0.16 + maxf(-c, 0.0) * 1.05 + maxf(s, 0.0) * 0.22
	pose["sho_l"] = -s * 0.42
	pose["elb_l"] = 0.42
	pose["sho_r"] = s * 0.42
	pose["elb_r"] = 0.42
	if family == "sword":
		pose["sho_r"] = -1.55 + s * 0.22
		pose["elb_r"] = 0.38
		pose["sho_l"] = -s * 0.35
		pose["elb_l"] = 0.4
	elif family == "bow":
		pose["sho_r"] = -1.5
		pose["elb_r"] = 0.18
		pose["sho_l"] = 0.35
		pose["elb_l"] = 0.55
	elif family == "wand":
		pose["sho_r"] = -2.05 + s * 0.1
		pose["elb_r"] = 0.4
	return pose


static func _slash(act_u: float, swing: int) -> Dictionary:
	var wind := {"sho": -2.4, "elb": -0.65, "lean": -0.16, "shift": -10.0, "tr": 0.2, "kr": 0.35, "tl": -0.05, "kl": 0.2}
	var hit := {"sho": -0.85, "elb": 0.12, "lean": 0.2, "shift": 16.0, "tr": -0.38, "kr": 0.22, "tl": 0.28, "kl": 0.18}
	if swing == 1:
		wind = {"sho": -0.55, "elb": 0.15, "lean": 0.06, "shift": 4.0, "tr": -0.15, "kr": 0.2, "tl": 0.1, "kl": 0.2}
		hit = {"sho": -2.15, "elb": 0.85, "lean": -0.08, "shift": -4.0, "tr": 0.05, "kr": 0.3, "tl": -0.2, "kl": 0.2}
	elif swing >= 2:
		wind = {"sho": -0.7, "elb": -1.15, "lean": -0.1, "shift": -6.0, "tr": 0.05, "kr": 0.3, "tl": 0.05, "kl": 0.2}
		hit = {"sho": -1.5, "elb": 0.1, "lean": 0.16, "shift": 18.0, "tr": -0.48, "kr": 0.28, "tl": 0.32, "kl": 0.15}
	var guard := {"sho": -1.55, "elb": 0.38, "lean": 0.04, "shift": 0.0, "tr": 0.0, "kr": 0.16, "tl": 0.0, "kl": 0.16}
	var u := clampf(act_u, 0.0, 1.0)
	var a := guard
	var b := wind
	var k := 0.0
	if u < 0.32:
		k = _smooth(u / 0.32)
		a = guard
		b = wind
	elif u < 0.62:
		k = 1.0 - pow(1.0 - (u - 0.32) / 0.30, 2.2)
		a = wind
		b = hit
	else:
		k = _smooth((u - 0.62) / 0.38)
		a = hit
		b = guard
	var sho := lerpf(float(a["sho"]), float(b["sho"]), k)
	var elb := lerpf(float(a["elb"]), float(b["elb"]), k)
	if swing == 0 and u >= 0.32 and u < 0.62:
		var arm_k := _smooth((u - 0.32) / 0.30)
		var elb_k := _smooth(maxf(0.0, (u - 0.46) / 0.16))
		sho = lerpf(float(wind["sho"]), float(hit["sho"]), arm_k)
		elb = lerpf(float(wind["elb"]), float(hit["elb"]), elb_k)
	var pose := _still()
	pose["bob"] = 3.0
	pose["shift"] = lerpf(float(a["shift"]), float(b["shift"]), k)
	pose["lean"] = lerpf(float(a["lean"]), float(b["lean"]), k)
	pose["thigh_r"] = lerpf(float(a["tr"]), float(b["tr"]), k)
	pose["knee_r"] = lerpf(float(a["kr"]), float(b["kr"]), k)
	pose["thigh_l"] = lerpf(float(a["tl"]), float(b["tl"]), k)
	pose["knee_l"] = lerpf(float(a["kl"]), float(b["kl"]), k)
	pose["sho_r"] = sho
	pose["elb_r"] = elb
	pose["sho_l"] = 0.45
	pose["elb_l"] = 0.5
	return pose


static func _shot(act_u: float) -> Dictionary:
	var u := clampf(act_u, 0.0, 1.0)
	var sho_r := -1.55
	var elb_r := 0.12
	var sho_l := 1.55
	var elb_l := 1.45
	var lean := -0.09
	var shift := -4.0
	if u < 0.2:
		var k := _smooth(u / 0.2)
		sho_r = lerpf(-0.4, -1.55, k)
		elb_r = lerpf(0.5, 0.12, k)
		sho_l = lerpf(0.2, 0.9, k)
		elb_l = lerpf(0.4, 0.3, k)
		lean = -0.03 * k
		shift = 0.0
	elif u < 0.62:
		var d := _smooth((u - 0.2) / 0.42)
		sho_r = -1.55
		elb_r = 0.12
		sho_l = lerpf(0.9, 1.55, d)
		elb_l = lerpf(0.3, 1.45, d)
		lean = lerpf(-0.03, -0.09, d)
		shift = lerpf(0.0, -4.0, d)
	else:
		var r := _smooth((u - 0.62) / 0.38)
		sho_r = -1.55
		elb_r = 0.12
		sho_l = 1.55 + 0.15 * r
		elb_l = 1.45 - 0.15 * r
		lean = lerpf(-0.09, -0.04, r)
		shift = -4.0
	var pose := _still()
	pose["bob"] = 2.0
	pose["shift"] = shift
	pose["lean"] = lean
	pose["thigh_r"] = -0.12
	pose["knee_r"] = 0.22
	pose["thigh_l"] = 0.1
	pose["knee_l"] = 0.22
	pose["sho_r"] = sho_r
	pose["elb_r"] = elb_r
	pose["sho_l"] = sho_l
	pose["elb_l"] = elb_l
	return pose


static func _hold_shoulder(family: String) -> float:
	if family == "bow":
		return -1.45
	if family == "wand":
		return -2.05
	return -1.55


static func _hold_elbow(family: String) -> float:
	if family == "bow":
		return 0.18
	if family == "wand":
		return 0.45
	return 0.38


static func _smooth(t: float) -> float:
	var u := clampf(t, 0.0, 1.0)
	return u * u * (3.0 - 2.0 * u)


static func _hip(pose: Dictionary) -> Vector2:
	return HIP + Vector2(float(pose["shift"]), float(pose["bob"]))


static func _shoulder(rest: Vector2, pose: Dictionary) -> Vector2:
	return _hip(pose) + _turn(rest - HIP, float(pose["lean"]))


static func _end(anchor: Vector2, local: Vector2, ang: float, mirror: bool) -> Vector2:
	var v := local
	if mirror:
		v.x = -v.x
	return anchor + _turn(v, ang)


static func _turn(v: Vector2, ang: float) -> Vector2:
	return Vector2(v.x * cos(ang) - v.y * sin(ang), v.x * sin(ang) + v.y * cos(ang))


static func _src_to_tex(src: Vector2) -> Vector2:
	return Vector2((src.x - CENTER_X) * FIT + TEX_FEET.x, (src.y - SHOE_Y) * FIT + TEX_FEET.y)


static func _blit(ci: CanvasItem, tex: Texture2D, anchor: Vector2, pivot: Vector2, ang: float, scale: Vector2, mirror: bool, origin: Vector2, view: float) -> void:
	var wide := float(tex.get_width())
	var tall := float(tex.get_height())
	var pv := pivot
	if mirror:
		pv = Vector2(wide - pivot.x, pivot.y)
	var c := cos(ang)
	var s := sin(ang)
	var uvs := PackedVector2Array([Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1)])
	if mirror:
		uvs = PackedVector2Array([Vector2(1, 0), Vector2(0, 0), Vector2(0, 1), Vector2(1, 1)])
	var locals: Array[Vector2] = [Vector2(0.0, 0.0), Vector2(wide, 0.0), Vector2(wide, tall), Vector2(0.0, tall)]
	var corners := PackedVector2Array()
	for local in locals:
		var rel := Vector2((local.x - pv.x) * scale.x, (local.y - pv.y) * scale.y)
		var turned := Vector2(rel.x * c - rel.y * s, rel.x * s + rel.y * c)
		corners.append(origin + _src_to_tex(anchor + turned) * view)
	var white := Color(1, 1, 1, 1)
	ci.draw_polygon(corners, PackedColorArray([white, white, white, white]), uvs, tex)
