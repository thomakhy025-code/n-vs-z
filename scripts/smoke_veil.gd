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
		var fade := clampf(left / 2.5, 0.0, 1.0)
		var at := Vector2(float(puff.get("x", 0.0)), float(puff.get("y", 0.0)))
		var wobble := 0.0
		if battle != null:
			wobble = battle.battle_time
		var drift := sin(wobble * 1.4 + at.x * 0.02) * 8.0
		var rise := cos(wobble * 0.8 + at.y * 0.015) * 5.0
		Stamp.ensure()
		var core := Color(0.46, 0.49, 0.51, 0.99 * fade)
		var bank := Color(0.58, 0.61, 0.63, 0.98 * fade)
		var high := Color(0.68, 0.70, 0.72, 0.96 * fade)
		Stamp.disc(self, at + Vector2(drift * 0.2, -34.0 + rise), 96.0, core)
		Stamp.disc(self, at + Vector2(-40.0 - drift, -24.0 + rise * 0.4), 78.0, bank)
		Stamp.disc(self, at + Vector2(42.0 + drift * 0.5, -46.0 - rise * 0.3), 78.0, bank)
		Stamp.disc(self, at + Vector2(drift * 0.15, -82.0 - rise), 62.0, high)
		Stamp.disc(self, at + Vector2(-12.0, -6.0 + rise * 0.2), 70.0, bank)
		Stamp.disc(self, at + Vector2(-58.0, -58.0), 34.0, Color(0.82, 0.84, 0.84, 0.55 * fade))
		Stamp.disc(self, at + Vector2(60.0, -70.0), 32.0, Color(0.88, 0.89, 0.88, 0.48 * fade))
