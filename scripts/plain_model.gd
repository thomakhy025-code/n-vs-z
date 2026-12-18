extends RefCounted

# The nothing skin, turned side-on toward the enemy.
# The knee bends so the foot clears. A cut chambers at the elbow and then
# reaches. A bow locks the front arm and draws the other hand to the chin.

const TORSO: Texture2D = preload("res://art/hero/plain/side_torso.png")
const CHEST: Texture2D = preload("res://art/hero/plain/side_chest.png")
const HEAD: Texture2D = preload("res://art/hero/plain/side_head.png")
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
const NECK: Vector2 = Vector2(231.1, 397.7)
const HIP_LEG: Vector2 = Vector2(263.4, 661.5)
const KNEE: Vector2 = Vector2(256.8, 757.5)
const BACK: Color = Color(0.72, 0.74, 0.82, 1.0)
const MOTION_PATH: String = "res://art/hero/plain/motion.json"
const FAR_LEG_Z: float = -34.0
const NEAR_LEG_Z: float = 24.0
const FAR_ARM_Z: float = -42.0
const NEAR_ARM_Z: float = 32.0

static var _motion: Dictionary = {}
static var _motion_stamp: int = -1
static var _view_yaw: float = 0.0
static var _view_pitch: float = 0.0


static func pose_of(phase: String, clock: float, act_u: float, attack: String, swing: int, family: String) -> Dictionary:
	var authored := _authored(phase, clock, act_u, attack, swing, family)
	if not authored.is_empty():
		return authored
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
	_paint_pass(ci, pose, origin, view, false)


static func paint_hands(ci: CanvasItem, pose: Dictionary, origin: Vector2, view: float) -> void:
	_paint_pass(ci, pose, origin, view, true)


static func fist_of(pose: Dictionary, origin: Vector2, view: float) -> Dictionary:
	_pull_motion()
	var limbs := _limbs(pose)
	var elbow: Vector3 = limbs["elb_r"]
	var grip := FORE_FIST - FORE_PIVOT
	var turned := _turn(grip, float(pose["sho_r"]) + float(pose["elb_r"]))
	var fist := Vector3(elbow.x + turned.x, elbow.y + turned.y, elbow.z)
	var at := _screen_of(fist, origin, view)
	var direction := _screen_of(fist, origin, view) - _screen_of(elbow, origin, view)
	if direction.length() < 0.001:
		direction = Vector2(0.0, 1.0)
	else:
		direction = direction.normalized()
	return {"at": at, "dir": direction, "span": _span_of(turned), "up_span": _span_of(Vector2(0.0, -1.0))}


static func _authored(phase: String, clock: float, act_u: float, attack: String, swing: int, family: String) -> Dictionary:
	_pull_motion()
	if _motion.is_empty():
		return {}
	var clip_name := "idle"
	var along := 0.0
	if attack == "sword" or attack == "punch":
		clip_name = "slash_%d" % (clampi(swing, 0, 2) + 1)
		along = act_u
	elif attack == "bow":
		clip_name = "bow"
		along = act_u
	elif attack == "wand":
		clip_name = "wand"
		along = act_u
	elif phase == "march":
		clip_name = "walk" if family == "" else "walk_" + family
		along = fmod(clock * 8.0, TAU) / TAU
	elif phase == "hurt":
		clip_name = "hurt"
		along = 0.0
	elif phase == "fall":
		clip_name = "fall"
		along = act_u
	elif family == "sword" or family == "bow" or family == "wand":
		clip_name = "hold_" + family
	var clips: Dictionary = _motion.get("clips", {})
	if not clips.has(clip_name):
		return {}
	return _clip_pose(clips[clip_name], along)


static func _clip_pose(clip: Dictionary, along: float) -> Dictionary:
	var keys: Array = clip.get("keys", [])
	if keys.is_empty():
		return {}
	var t := clampf(along, 0.0, 1.0)
	var prev: Dictionary = keys[0]
	var nxt: Dictionary = keys[keys.size() - 1]
	for i in keys.size():
		var key: Dictionary = keys[i]
		if float(key.get("t", 0.0)) <= t:
			prev = key
		if float(key.get("t", 0.0)) >= t:
			nxt = key
			break
	var span := float(nxt.get("t", 0.0)) - float(prev.get("t", 0.0))
	var k := 0.0 if span <= 0.0001 else _smooth((t - float(prev.get("t", 0.0))) / span)
	var pose := _still()
	pose["head"] = 0.0
	var channels: Array[String] = ["bob", "shift", "lean", "head", "thigh_l", "thigh_r", "knee_l", "knee_r", "sho_l", "sho_r", "elb_l", "elb_r"]
	for channel in channels:
		var from := float(prev.get(channel, pose[channel]))
		var to := float(nxt.get(channel, pose[channel]))
		pose[channel] = lerpf(from, to, k)
	return pose


static func _pull_motion() -> void:
	if not FileAccess.file_exists(MOTION_PATH):
		_motion = {}
		_motion_stamp = -1
		_view_yaw = 0.0
		_view_pitch = 0.0
		return
	var stamp := FileAccess.get_modified_time(MOTION_PATH)
	if stamp == _motion_stamp:
		return
	_motion_stamp = stamp
	var text := FileAccess.get_file_as_string(MOTION_PATH)
	var parsed = JSON.parse_string(text)
	if typeof(parsed) != TYPE_DICTIONARY:
		_motion = {}
		return
	var data: Dictionary = parsed
	var view: Dictionary = data.get("view", {})
	_view_yaw = deg_to_rad(clampf(float(view.get("yaw", 0.0)), -360.0, 360.0))
	_view_pitch = deg_to_rad(clampf(float(view.get("pitch", 0.0)), -85.0, 85.0))
	if not bool(data.get("live", false)):
		_motion = {}
		return
	_motion = data


static func _paint_pass(ci: CanvasItem, pose: Dictionary, origin: Vector2, view: float, front: bool) -> void:
	_pull_motion()
	var limbs := _limbs(pose)
	var hand_depth := _depth_of(limbs["elb_r"]) + 0.5
	var cards: Array[Dictionary] = []
	cards.append(_card(THIGH, limbs["hip_l"], HIP_LEG, float(pose["thigh_l"]), BACK, _depth_of(limbs["hip_l"])))
	cards.append(_card(SHIN, limbs["knee_l"], KNEE, float(pose["thigh_l"]) + float(pose["knee_l"]), BACK, _depth_of(limbs["knee_l"])))
	cards.append(_card(THIGH, limbs["hip_r"], HIP_LEG, float(pose["thigh_r"]), Color.WHITE, _depth_of(limbs["hip_r"])))
	cards.append(_card(SHIN, limbs["knee_r"], KNEE, float(pose["thigh_r"]) + float(pose["knee_r"]), Color.WHITE, _depth_of(limbs["knee_r"])))
	cards.append(_card(UPPER, limbs["sho_l"], SHOULDER, float(pose["sho_l"]), BACK, _depth_of(limbs["sho_l"])))
	cards.append(_card(FORE, limbs["elb_l"], FORE_PIVOT, float(pose["sho_l"]) + float(pose["elb_l"]), BACK, _depth_of(limbs["elb_l"])))
	if pose.has("head"):
		cards.append(_card(CHEST, limbs["chest"], HIP, float(pose["lean"]), Color.WHITE, _depth_of(limbs["chest"])))
		cards.append(_card(HEAD, limbs["neck"], NECK, float(pose["lean"]) + float(pose["head"]), Color.WHITE, _depth_of(limbs["neck"])))
	else:
		cards.append(_card(TORSO, limbs["chest"], HIP, float(pose["lean"]), Color.WHITE, _depth_of(limbs["chest"])))
	cards.append(_card(UPPER, limbs["sho_r"], SHOULDER, float(pose["sho_r"]), Color.WHITE, _depth_of(limbs["sho_r"])))
	cards.append(_card(FORE, limbs["elb_r"], FORE_PIVOT, float(pose["sho_r"]) + float(pose["elb_r"]), Color.WHITE, _depth_of(limbs["elb_r"]) + 1.0))
	cards.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return float(a["depth"]) < float(b["depth"]))
	for card in cards:
		var closer := float(card["depth"]) >= hand_depth
		if closer != front:
			continue
		_blit3(ci, card["tex"], card["anchor"], card["pivot"], float(card["ang"]), origin, view, card["tint"])


static func _limbs(pose: Dictionary) -> Dictionary:
	var bone := KNEE - HIP_LEG
	var arm := ELBOW_PT - SHOULDER
	var sho := SHOULDER - HIP
	var hip_l := _placed(pose, -4.0, 1.0, FAR_LEG_Z)
	var hip_r := _placed(pose, 5.0, 0.0, NEAR_LEG_Z)
	var sho_l := _placed(pose, sho.x + 24.0, sho.y + 6.0, FAR_ARM_Z)
	var sho_r := _placed(pose, sho.x + 10.0, sho.y + 4.0, NEAR_ARM_Z)
	return {
		"hip_l": hip_l,
		"hip_r": hip_r,
		"knee_l": _end3(hip_l, bone, float(pose["thigh_l"])),
		"knee_r": _end3(hip_r, bone, float(pose["thigh_r"])),
		"sho_l": sho_l,
		"sho_r": sho_r,
		"elb_l": _end3(sho_l, arm, float(pose["sho_l"])),
		"elb_r": _end3(sho_r, arm, float(pose["sho_r"])),
		"chest": _placed(pose, 0.0, 0.0, 0.0),
		"neck": _placed(pose, NECK.x - HIP.x, NECK.y - HIP.y, 2.0),
	}


static func _card(tex: Texture2D, anchor: Vector3, pivot: Vector2, ang: float, tint: Color, depth: float) -> Dictionary:
	return {"tex": tex, "anchor": anchor, "pivot": pivot, "ang": ang, "tint": tint, "depth": depth}


static func _placed(pose: Dictionary, dx: float, dy: float, z: float) -> Vector3:
	var flat := _turn(Vector2(dx, dy), float(pose["lean"]))
	var hip := _hip(pose)
	return Vector3(hip.x + flat.x, hip.y + flat.y, z)


static func _end3(anchor: Vector3, local: Vector2, ang: float) -> Vector3:
	var turned := _turn(local, ang)
	return Vector3(anchor.x + turned.x, anchor.y + turned.y, anchor.z)


static func _basis() -> Dictionary:
	var yaw := _view_yaw
	var pitch := _view_pitch
	return {
		"right": Vector3(cos(yaw), 0.0, -sin(yaw)),
		"up": Vector3(-sin(yaw) * sin(pitch), cos(pitch), -cos(yaw) * sin(pitch)),
		"closer": Vector3(sin(yaw) * cos(pitch), sin(pitch), cos(yaw) * cos(pitch)),
	}


static func _depth_of(point: Vector3) -> float:
	var q := Vector3(point.x - CENTER_X, -(point.y - SHOE_Y), point.z)
	return q.dot(_basis()["closer"])


static func _screen_of(point: Vector3, origin: Vector2, view: float) -> Vector2:
	var q := Vector3(point.x - CENTER_X, -(point.y - SHOE_Y), point.z)
	var basis := _basis()
	var sx := q.dot(basis["right"])
	var sy_up := q.dot(basis["up"])
	return origin + (TEX_FEET + Vector2(sx, -sy_up) * FIT) * view


static func _span_of(delta: Vector2) -> float:
	var length := delta.length()
	if length < 0.001:
		return 1.0
	var start := _screen_of(Vector3(CENTER_X, SHOE_Y, 0.0), Vector2.ZERO, 1.0)
	var moved := _screen_of(Vector3(CENTER_X + delta.x, SHOE_Y + delta.y, 0.0), Vector2.ZERO, 1.0)
	return start.distance_to(moved) / (length * FIT)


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
	pose["sho_l"] = 0.18
	pose["elb_l"] = 0.42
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


static func _blit3(ci: CanvasItem, tex: Texture2D, anchor: Vector3, pivot: Vector2, ang: float, origin: Vector2, view: float, tint: Color) -> void:
	var wide := float(tex.get_width())
	var tall := float(tex.get_height())
	var c := cos(ang)
	var s := sin(ang)
	var uvs := PackedVector2Array([Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1)])
	var locals: Array[Vector2] = [Vector2(0.0, 0.0), Vector2(wide, 0.0), Vector2(wide, tall), Vector2(0.0, tall)]
	var corners := PackedVector2Array()
	for local in locals:
		var rel := Vector2(local.x - pivot.x, local.y - pivot.y)
		var turned := Vector2(rel.x * c - rel.y * s, rel.x * s + rel.y * c)
		corners.append(_screen_of(Vector3(anchor.x + turned.x, anchor.y + turned.y, anchor.z), origin, view))
	var edge_a := corners[1] - corners[0]
	var edge_b := corners[3] - corners[0]
	if abs(edge_a.cross(edge_b)) < 0.5:
		return
	ci.draw_polygon(corners, PackedColorArray([tint, tint, tint, tint]), uvs, tex)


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
