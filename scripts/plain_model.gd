extends RefCounted

# The nothing skin, turned side-on toward the enemy.
# The knee bends so the foot clears. A cut chambers at the elbow and then
# reaches. A bow locks the front arm and draws the other hand to the chin.

const TORSO: Texture2D = preload("res://art/hero/plain/side_torso.png")
const THIGH: Texture2D = preload("res://art/hero/plain/side_thigh.png")
const SHIN: Texture2D = preload("res://art/hero/plain/side_shin.png")
const UPPER: Texture2D = preload("res://art/hero/plain/side_upper.png")
const FORE: Texture2D = preload("res://art/hero/plain/side_fore.png")

const CENTER_X: float = 234.0
const SHOE_Y: float = 876.0
const FIT: float = 168.0 / 884.0
const TEX_FEET: Vector2 = Vector2(190.0, 346.0)
const SHOULDER: Vector2 = Vector2(189.5, 403.5)
const ELBOW_PT: Vector2 = Vector2(189.5, 511.5)
const FORE_PIVOT: Vector2 = Vector2(193.3, 520.4)
const FORE_FIST: Vector2 = Vector2(207.0, 639.2)
const HIP: Vector2 = Vector2(231.6, 654.6)
const HIP_LEG: Vector2 = Vector2(263.4, 661.5)
const KNEE: Vector2 = Vector2(256.8, 757.5)
const BACK: Color = Color(0.72, 0.74, 0.82, 1.0)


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
		pose["lean"] = -0.1
		pose["knee_l"] = 0.5
		pose["knee_r"] = 0.55
		pose["sho_l"] = 0.4
		pose["sho_r"] = 0.5
		pose["elb_l"] = 0.8
		pose["elb_r"] = 0.7
	elif phase == "fall":
		pose["bob"] = 10.0 + act_u * 46.0
		pose["lean"] = 0.35 * act_u
		pose["thigh_l"] = 0.4
		pose["thigh_r"] = -0.2
		pose["knee_l"] = 0.9
		pose["knee_r"] = 0.7
		pose["sho_l"] = 0.8
		pose["sho_r"] = -0.4
		pose["elb_l"] = 0.4
		pose["elb_r"] = 0.5
	if phase != "hurt" and phase != "fall":
		if attack == "sword" or attack == "punch":
			pose = _slash(act_u, swing)
		elif attack == "bow":
			pose = _shot(act_u)
		elif attack == "wand":
			pose = _wand(act_u)
		elif phase != "march" and (family == "sword" or family == "bow" or family == "wand"):
			pose["sho_r"] = _hold_shoulder(family)
			pose["elb_r"] = _hold_elbow(family)
	return pose


static func paint_under(ci: CanvasItem, pose: Dictionary, origin: Vector2, view: float) -> void:
	var hip_l := _around(Vector2(-16.0, 2.0), pose)
	var hip_r := _around(Vector2(8.0, 0.0), pose)
	var thigh_l := float(pose["thigh_l"])
	var thigh_r := float(pose["thigh_r"])
	var bone := KNEE - HIP_LEG
	_blit(ci, THIGH, hip_l, HIP_LEG, thigh_l, false, origin, view, BACK)
	var knee_l := _end(hip_l, bone, thigh_l, false)
	_blit(ci, SHIN, knee_l, KNEE, thigh_l + float(pose["knee_l"]), false, origin, view, BACK)
	_blit(ci, THIGH, hip_r, HIP_LEG, thigh_r, false, origin, view)
	var knee_r := _end(hip_r, bone, thigh_r, false)
	_blit(ci, SHIN, knee_r, KNEE, thigh_r + float(pose["knee_r"]), false, origin, view)
	var sho_l := _around(SHOULDER - HIP, pose)
	_blit(ci, UPPER, sho_l, SHOULDER, float(pose["sho_l"]), true, origin, view, BACK)
	_blit(ci, TORSO, _hip(pose), HIP, float(pose["lean"]), false, origin, view)
	var sho_r := _around(SHOULDER - HIP + Vector2(18.0, 6.0), pose)
	_blit(ci, UPPER, sho_r, SHOULDER, float(pose["sho_r"]), false, origin, view)


static func paint_hands(ci: CanvasItem, pose: Dictionary, origin: Vector2, view: float) -> void:
	var arm := ELBOW_PT - SHOULDER
	var sho_l := _around(SHOULDER - HIP, pose)
	var sho_r := _around(SHOULDER - HIP + Vector2(18.0, 6.0), pose)
	var elbow_r := _end(sho_r, arm, float(pose["sho_r"]), false)
	var elbow_l := _end(sho_l, arm, float(pose["sho_l"]), true)
	_blit(ci, FORE, elbow_r, FORE_PIVOT, float(pose["sho_r"]) + float(pose["elb_r"]), false, origin, view)
	_blit(ci, FORE, elbow_l, FORE_PIVOT, float(pose["sho_l"]) + float(pose["elb_l"]), true, origin, view, BACK)


static func fist_of(pose: Dictionary, origin: Vector2, view: float) -> Dictionary:
	var shoulder := _around(SHOULDER - HIP + Vector2(18.0, 6.0), pose)
	var elbow := _end(shoulder, ELBOW_PT - SHOULDER, float(pose["sho_r"]), false)
	var grip := FORE_FIST - FORE_PIVOT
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
		"thigh_l": 0.05, "thigh_r": -0.08, "knee_l": 0.16, "knee_r": 0.18,
		"sho_l": 0.25, "sho_r": -0.3, "elb_l": 0.35, "elb_r": 0.28,
	}


static func _march(gait: float, family: String) -> Dictionary:
	var s := sin(gait)
	var c := cos(gait)
	var pose := _still()
	pose["bob"] = s * s * 8.0
	pose["shift"] = s * 8.0
	pose["lean"] = 0.05 + s * 0.04
	pose["thigh_r"] = -s * 0.55
	pose["thigh_l"] = s * 0.55
	pose["knee_r"] = 0.14 + maxf(c, 0.0) * 1.15 + maxf(-s, 0.0) * 0.2
	pose["knee_l"] = 0.14 + maxf(-c, 0.0) * 1.15 + maxf(s, 0.0) * 0.2
	pose["sho_l"] = -s * 0.45
	pose["elb_l"] = 0.4
	pose["sho_r"] = s * 0.45
	pose["elb_r"] = 0.35
	if family == "sword":
		pose["sho_r"] = -1.15 + s * 0.12
		pose["elb_r"] = -0.45
		pose["sho_l"] = 0.4 - s * 0.2
		pose["elb_l"] = 0.45
	elif family == "bow":
		pose["sho_r"] = -1.35
		pose["elb_r"] = 0.12
		pose["sho_l"] = 0.55
		pose["elb_l"] = 0.5
	elif family == "wand":
		pose["sho_r"] = -1.15
		pose["elb_r"] = 0.35
		pose["sho_l"] = 0.3
		pose["elb_l"] = 0.4
	return pose


static func _slash(act_u: float, swing: int) -> Dictionary:
	var wind := {"sho": -2.55, "elb": -0.4, "lean": -0.14, "shift": -8.0, "tr": 0.15, "kr": 0.3, "tl": -0.05, "kl": 0.2, "bob": 2.0}
	var hit := {"sho": -1.57, "elb": 0.05, "lean": 0.16, "shift": 14.0, "tr": -0.72, "kr": 0.28, "tl": 0.62, "kl": 0.16, "bob": 4.0}
	if swing == 1:
		wind = {"sho": -2.4, "elb": -0.2, "lean": 0.08, "shift": 2.0, "tr": -0.3, "kr": 0.45, "tl": 0.95, "kl": 0.25, "bob": -8.0}
		hit = {"sho": -1.5, "elb": 0.06, "lean": 0.2, "shift": 16.0, "tr": -0.62, "kr": 0.22, "tl": 0.5, "kl": 0.4, "bob": 3.0}
	elif swing >= 2:
		wind = {"sho": -2.95, "elb": -0.25, "lean": -0.16, "shift": -4.0, "tr": 0.05, "kr": 0.35, "tl": 0.25, "kl": 0.2, "bob": -2.0}
		hit = {"sho": -0.65, "elb": 0.08, "lean": 0.3, "shift": 10.0, "tr": -0.68, "kr": 0.4, "tl": 0.72, "kl": 0.12, "bob": 6.0}
	var guard := {"sho": -1.15, "elb": -0.45, "lean": 0.04, "shift": 0.0, "tr": -0.08, "kr": 0.18, "tl": 0.05, "kl": 0.16, "bob": 2.0}
	var u := clampf(act_u, 0.0, 1.0)
	var a := guard
	var b := wind
	var k := 0.0
	var late := false
	if u < 0.28:
		k = _smooth(u / 0.28)
		a = guard
		b = wind
	elif u < 0.62:
		k = 1.0 - pow(1.0 - (u - 0.28) / 0.34, 2.2)
		a = wind
		b = hit
		late = true
	else:
		k = _smooth((u - 0.62) / 0.38)
		a = hit
		b = guard
	var sho := lerpf(float(a["sho"]), float(b["sho"]), k)
	var elb := lerpf(float(a["elb"]), float(b["elb"]), k)
	if late:
		var arm_k := _smooth((u - 0.28) / 0.34)
		var elb_k := _smooth(maxf(0.0, (u - 0.42) / 0.2))
		sho = lerpf(float(wind["sho"]), float(hit["sho"]), arm_k)
		elb = lerpf(float(wind["elb"]), float(hit["elb"]), elb_k)
	var pose := _still()
	pose["bob"] = lerpf(float(a["bob"]), float(b["bob"]), k)
	pose["shift"] = lerpf(float(a["shift"]), float(b["shift"]), k)
	pose["lean"] = lerpf(float(a["lean"]), float(b["lean"]), k)
	pose["thigh_r"] = lerpf(float(a["tr"]), float(b["tr"]), k)
	pose["knee_r"] = lerpf(float(a["kr"]), float(b["kr"]), k)
	pose["thigh_l"] = lerpf(float(a["tl"]), float(b["tl"]), k)
	pose["knee_l"] = lerpf(float(a["kl"]), float(b["kl"]), k)
	pose["sho_r"] = sho
	pose["elb_r"] = elb
	pose["sho_l"] = 0.7
	pose["elb_l"] = 0.45
	return pose


static func _shot(act_u: float) -> Dictionary:
	var u := clampf(act_u, 0.0, 1.0)
	var sho_r := -1.57
	var elb_r := 0.05
	var sho_l := -2.8
	var elb_l := 1.7
	var lean := -0.08
	var shift := -3.0
	if u < 0.18:
		var k := _smooth(u / 0.18)
		sho_r = lerpf(-0.4, -1.57, k)
		elb_r = lerpf(0.45, 0.06, k)
		sho_l = lerpf(0.2, -1.0, k)
		elb_l = lerpf(0.3, 0.6, k)
		lean = -0.02 * k
		shift = 0.0
	elif u < 0.62:
		var d := _smooth((u - 0.18) / 0.44)
		sho_r = -1.57
		elb_r = 0.05
		sho_l = lerpf(-1.0, -2.8, d)
		elb_l = lerpf(0.6, 1.7, d)
		lean = lerpf(-0.02, -0.08, d)
		shift = lerpf(0.0, -3.0, d)
	else:
		var r := _smooth((u - 0.62) / 0.38)
		sho_r = -1.57
		elb_r = 0.05
		sho_l = lerpf(-2.8, -3.25, r)
		elb_l = lerpf(1.7, 1.95, r)
		lean = lerpf(-0.08, -0.04, r)
		shift = -3.0
	var pose := _still()
	pose["bob"] = 1.0
	pose["shift"] = shift
	pose["lean"] = lean
	pose["thigh_r"] = -0.22
	pose["knee_r"] = 0.16
	pose["thigh_l"] = 0.28
	pose["knee_l"] = 0.14
	pose["sho_r"] = sho_r
	pose["elb_r"] = elb_r
	pose["sho_l"] = sho_l
	pose["elb_l"] = elb_l
	return pose


static func _wand(act_u: float) -> Dictionary:
	var gather := {"sho": -0.4, "elb": 2.35, "lean": -0.08, "shift": -6.0, "tr": 0.05, "kr": 0.3, "tl": 0.15, "kl": 0.2}
	var cast := {"sho": -1.85, "elb": 0.12, "lean": 0.14, "shift": 12.0, "tr": -0.48, "kr": 0.32, "tl": 0.3, "kl": 0.16}
	var settle := {"sho": -1.45, "elb": 0.32, "lean": 0.06, "shift": 6.0, "tr": -0.3, "kr": 0.22, "tl": 0.18, "kl": 0.16}
	var rest := {"sho": -0.35, "elb": 0.3, "lean": 0.0, "shift": 0.0, "tr": -0.08, "kr": 0.18, "tl": 0.05, "kl": 0.16}
	var u := clampf(act_u, 0.0, 1.0)
	var a := rest
	var b := gather
	var k := 0.0
	var late := false
	if u < 0.3:
		k = _smooth(u / 0.3)
		a = rest
		b = gather
	elif u < 0.68:
		k = 1.0 - pow(1.0 - (u - 0.3) / 0.38, 2.0)
		a = gather
		b = cast
		late = true
	else:
		k = _smooth((u - 0.68) / 0.32)
		a = cast
		b = settle
	var sho := lerpf(float(a["sho"]), float(b["sho"]), k)
	var elb := lerpf(float(a["elb"]), float(b["elb"]), k)
	if late:
		var arm_k := _smooth((u - 0.3) / 0.38)
		var elb_k := _smooth(maxf(0.0, (u - 0.46) / 0.22))
		sho = lerpf(float(gather["sho"]), float(cast["sho"]), arm_k)
		elb = lerpf(float(gather["elb"]), float(cast["elb"]), elb_k)
	var pose := _still()
	pose["bob"] = 2.0
	pose["shift"] = lerpf(float(a["shift"]), float(b["shift"]), k)
	pose["lean"] = lerpf(float(a["lean"]), float(b["lean"]), k)
	pose["thigh_r"] = lerpf(float(a["tr"]), float(b["tr"]), k)
	pose["knee_r"] = lerpf(float(a["kr"]), float(b["kr"]), k)
	pose["thigh_l"] = lerpf(float(a["tl"]), float(b["tl"]), k)
	pose["knee_l"] = lerpf(float(a["kl"]), float(b["kl"]), k)
	pose["sho_r"] = sho
	pose["elb_r"] = elb
	pose["sho_l"] = 0.15
	pose["elb_l"] = 0.25
	return pose


static func _hold_shoulder(family: String) -> float:
	if family == "bow":
		return -1.4
	if family == "wand":
		return -1.15
	return -1.15


static func _hold_elbow(family: String) -> float:
	if family == "bow":
		return 0.12
	if family == "wand":
		return 0.35
	return -0.45


static func _smooth(t: float) -> float:
	var u := clampf(t, 0.0, 1.0)
	return u * u * (3.0 - 2.0 * u)


static func _hip(pose: Dictionary) -> Vector2:
	return HIP + Vector2(float(pose["shift"]), float(pose["bob"]))


static func _around(local: Vector2, pose: Dictionary) -> Vector2:
	return _hip(pose) + _turn(local, float(pose["lean"]))


static func _end(anchor: Vector2, local: Vector2, ang: float, mirror: bool) -> Vector2:
	var v := local
	if mirror:
		v.x = -v.x
	return anchor + _turn(v, ang)


static func _turn(v: Vector2, ang: float) -> Vector2:
	return Vector2(v.x * cos(ang) - v.y * sin(ang), v.x * sin(ang) + v.y * cos(ang))


static func _src_to_tex(src: Vector2) -> Vector2:
	return Vector2((src.x - CENTER_X) * FIT + TEX_FEET.x, (src.y - SHOE_Y) * FIT + TEX_FEET.y)


static func _blit(ci: CanvasItem, tex: Texture2D, anchor: Vector2, pivot: Vector2, ang: float, mirror: bool, origin: Vector2, view: float, tint: Color = Color(1, 1, 1, 1)) -> void:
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
		var rel := Vector2(local.x - pv.x, local.y - pv.y)
		var turned := Vector2(rel.x * c - rel.y * s, rel.x * s + rel.y * c)
		corners.append(origin + _src_to_tex(anchor + turned) * view)
	ci.draw_polygon(corners, PackedColorArray([tint, tint, tint, tint]), uvs, tex)
