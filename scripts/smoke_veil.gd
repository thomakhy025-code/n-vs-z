extends Node2D

const Stamp = preload("res://scripts/stamp_bake.gd")

var battle = null
var _was_drawing: bool = false


func _process(_delta: float) -> void:
	var active := false
	if battle != null and battle.smokes.size() > 0:
		active = true
	if active or _was_drawing:
		queue_redraw()
	_was_drawing = active


func _draw() -> void:
	if battle == null:
		return
	for puff in battle.smokes:
		var left := float(puff.get("left", 0.0))
		if bool(puff.get("wide", false)):
			var x0 := float(puff.get("x0", 0.0))
			var x1 := float(puff.get("x1", x0))
			var y := float(puff.get("y", 0.0))
			var x := x0
			while x <= x1 + 0.5:
				_puff(Vector2(x, y), left)
				x += 64.0
		else:
			_puff(Vector2(float(puff.get("x", 0.0)), float(puff.get("y", 0.0))), left)


func _puff(at: Vector2, left: float) -> void:
	var fade := clampf(left / 2.5, 0.0, 1.0)
	var wobble := 0.0
	if battle != null:
		wobble = battle.battle_time
	var drift := sin(wobble * 1.4 + at.x * 0.02) * 8.0
	var rise := cos(wobble * 0.8 + at.y * 0.015) * 5.0
	Stamp.ensure()
	Stamp.disc(self, at + Vector2(drift, -10.0 + rise), 42.0, Color(0.62, 0.66, 0.68, 0.78 * fade))
	Stamp.disc(self, at + Vector2(-16.0 - drift * 0.6, -36.0 + rise), 30.0, Color(0.78, 0.8, 0.82, 0.64 * fade))
	Stamp.disc(self, at + Vector2(18.0 + drift * 0.4, -28.0 - rise * 0.5), 26.0, Color(0.9, 0.91, 0.9, 0.58 * fade))
	Stamp.disc(self, at + Vector2(drift * 0.3, -58.0 - rise), 22.0, Color(0.84, 0.86, 0.86, 0.52 * fade))
