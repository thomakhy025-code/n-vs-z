extends Node2D

# The lightning-arrow circle: the same ring and falling rain as the fire
# burst, drawn as yellow bolts instead of flames.

var radius := 52.0
var age := 0.0
var _rows: Array[Dictionary] = []


func setup(reach: float) -> void:
	radius = maxf(28.0, reach)


func _ready() -> void:
	z_as_relative = false
	z_index = 540
	var count := clampi(int(radius / 6.0), 18, 36)
	var i := 0
	while i < count:
		_rows.append(_fresh(0.0))
		i += 1


func _process(delta: float) -> void:
	age += delta
	_recycle()
	queue_redraw()


func _fresh(delay: float) -> Dictionary:
	var spot := Vector2(randf_range(-1.0, 1.0), randf_range(-1.0, 1.0))
	if spot.length() > 0.92:
		spot = spot.normalized() * randf_range(0.15, 0.88)
	return {
		"at": spot * radius,
		"delay": delay,
		"fall": randf_range(0.22, 0.42),
		"tall": randf_range(radius * 0.45, radius * 0.9),
	}


func _recycle() -> void:
	var i := 0
	while i < _rows.size():
		var row: Dictionary = _rows[i]
		var t := age - float(row["delay"])
		if t > float(row["fall"]) + 0.12:
			_rows[i] = _fresh(age + randf_range(0.0, 0.08))
		i += 1


func _draw() -> void:
	var width := clampf(radius * 0.045, 5.0, 14.0)
	draw_colored_polygon(_ellipse(radius * 0.96), Color(1.0, 0.82, 0.1, 0.16))
	draw_arc(Vector2.ZERO, radius, 0.0, TAU, 64, Color(1.0, 0.84, 0.12, 0.95), width)
	draw_arc(Vector2.ZERO, radius * 0.7, 0.0, TAU, 48, Color(1.0, 0.95, 0.55, 0.4), width * 0.35)
	var n := 0
	while n < 10:
		var ang := TAU * float(n) / 10.0 + age * 1.6
		var outer := Vector2(cos(ang), sin(ang)) * radius
		var inner := Vector2(cos(ang + 0.4), sin(ang + 0.4)) * radius * 0.52
		if n % 2 == int(age * 8.0) % 2:
			_bolt(outer, inner, 0.85)
		n += 1
	for raw in _rows:
		var row: Dictionary = raw
		var t := age - float(row["delay"])
		if t < 0.0:
			continue
		var fall := float(row["fall"])
		var u := clampf(t / fall, 0.0, 1.0)
		var foot := row["at"] as Vector2
		var top := foot + Vector2(sin(age * 6.0 + foot.x) * 8.0, -float(row["tall"]))
		var tip := top.lerp(foot, u * u)
		_bolt(top, tip, clampf(1.15 - u, 0.35, 1.0))
		if u > 0.82:
			draw_circle(foot, 7.0, Color(1.0, 0.95, 0.6, 0.45))


func _bolt(a: Vector2, b: Vector2, fade: float) -> void:
	var span := a.distance_to(b)
	if span < 2.0:
		return
	var dir := (b - a) / span
	var side := Vector2(-dir.y, dir.x)
	var steps := 6
	var prev := a
	var i := 1
	var hot := Color(1.0, 0.82, 0.08, 0.85 * fade)
	var core := Color(1.0, 0.98, 0.75, 0.95 * fade)
	while i <= steps:
		var u := float(i) / float(steps)
		var wobble := sin(float(i) * 2.4 + age * 36.0) * span * 0.09
		var p := a.lerp(b, u) + side * wobble
		if i == steps:
			p = b
		draw_line(prev, p, hot, 4.2)
		draw_line(prev, p, core, 1.6)
		if i == 3 and span > 36.0:
			var fork := p + side * span * 0.22 + dir * span * 0.12
			draw_line(p, fork, hot, 2.2)
		prev = p
		i += 1


func _ellipse(reach: float) -> PackedVector2Array:
	var pts := PackedVector2Array()
	var i := 0
	while i < 28:
		var ang := TAU * float(i) / 28.0
		pts.append(Vector2(cos(ang), sin(ang)) * reach)
		i += 1
	return pts
