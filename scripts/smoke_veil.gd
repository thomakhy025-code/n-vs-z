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
				x += 36.0
		else:
			_puff(Vector2(float(puff.get("x", 0.0)), float(puff.get("y", 0.0))), left)


func _puff(at: Vector2, left: float) -> void:
	var fade := clampf(left / 3.0, 0.0, 1.0)
	var wobble := 0.0
	if battle != null:
		wobble = battle.battle_time
	var rise := cos(wobble * 0.8 + at.y * 0.015) * 4.0
	Stamp.ensure()
	Stamp.disc(self, at + Vector2(0.0, -6.0 + rise), 34.0, Color(0.78, 0.80, 0.80, 0.42 * fade))
	Stamp.disc(self, at + Vector2(0.0, -2.0 - rise), 26.0, Color(0.90, 0.91, 0.90, 0.28 * fade))
