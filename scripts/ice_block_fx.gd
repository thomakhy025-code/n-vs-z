extends Node2D

var ratio: float = 1.0
var flash: float = 0.0
var collapsing: bool = false
var age: float = 0.0


func collapse() -> void:
	if collapsing:
		return
	collapsing = true
	set_process(true)
	queue_redraw()


func _process(delta: float) -> void:
	if not collapsing:
		return
	age += delta
	queue_redraw()
	if age >= 0.62:
		queue_free()


func _draw() -> void:
	if collapsing:
		_draw_collapse()
		return
	var h := 126.0
	var w := 58.0
	var foot := 18.0
	draw_colored_polygon(PackedVector2Array([
		Vector2(-34, foot + 6), Vector2(38, foot + 6), Vector2(24, foot + 16), Vector2(-22, foot + 16),
	]), Color(0.15, 0.22, 0.3, 0.35))
	draw_colored_polygon(PackedVector2Array([
		Vector2(-w * 0.5, foot),
		Vector2(w * 0.08, foot - 6),
		Vector2(w * 0.08, foot - h + 8),
		Vector2(-w * 0.5, foot - h + 18),
	]), Color(0.28, 0.52, 0.74, 0.96))
	draw_colored_polygon(PackedVector2Array([
		Vector2(-w * 0.32, foot),
		Vector2(w * 0.48, foot),
		Vector2(w * 0.48, foot - h + 10),
		Vector2(-w * 0.32, foot - h + 2),
	]), Color(0.62, 0.86, 0.96, 0.94))
	draw_colored_polygon(PackedVector2Array([
		Vector2(-w * 0.18, foot - 10),
		Vector2(w * 0.28, foot - 14),
		Vector2(w * 0.22, foot - h + 28),
		Vector2(-w * 0.12, foot - h + 22),
	]), Color(0.82, 0.95, 1.0, 0.45))
	draw_colored_polygon(PackedVector2Array([
		Vector2(-w * 0.32, foot - h + 2),
		Vector2(w * 0.48, foot - h + 10),
		Vector2(w * 0.62, foot - h - 14),
		Vector2(-w * 0.16, foot - h - 18),
	]), Color(0.9, 0.98, 1.0, 0.98))
	draw_line(Vector2(-w * 0.32, foot), Vector2(-w * 0.32, foot - h + 2), Color(1, 1, 1, 0.85), 2.0)
	draw_line(Vector2(w * 0.48, foot), Vector2(w * 0.48, foot - h + 10), Color(0.75, 0.9, 1, 0.9), 2.0)
	draw_line(Vector2(-w * 0.32, foot - h + 2), Vector2(w * 0.48, foot - h + 10), Color(1, 1, 1, 0.95), 2.0)
	_cracks(foot, h)
	var bar := clampf(ratio, 0.0, 1.0)
	draw_rect(Rect2(-22, foot - h - 28, 44, 5), Color(0.1, 0.16, 0.22, 0.7))
	draw_rect(Rect2(-22, foot - h - 28, 44.0 * bar, 5), Color(0.75, 0.94, 1, 0.95))
	if flash > 0.02:
		draw_rect(Rect2(-w * 0.32, foot - h, w * 0.8, h), Color(1, 1, 1, clampf(flash, 0.0, 0.45)))


func _cracks(foot: float, h: float) -> void:
	var ink := Color(0.35, 0.58, 0.78, 0.9)
	if ratio < 0.72:
		draw_line(Vector2(-8, foot - 20), Vector2(4, foot - h * 0.45), ink, 1.5)
		draw_line(Vector2(4, foot - h * 0.45), Vector2(16, foot - h * 0.62), ink, 1.5)
	if ratio < 0.4:
		draw_line(Vector2(10, foot - 12), Vector2(-2, foot - h * 0.35), ink, 1.5)
		draw_line(Vector2(-2, foot - h * 0.35), Vector2(-14, foot - h * 0.55), ink, 1.5)
		draw_line(Vector2(-6, foot - h * 0.7), Vector2(12, foot - h * 0.82), ink, 1.5)


func _draw_collapse() -> void:
	var t := clampf(age / 0.62, 0.0, 1.0)
	var fade := 1.0 - t
	var bits: Array[Vector2] = [
		Vector2(-18, -70), Vector2(16, -90), Vector2(-8, -30), Vector2(22, -40), Vector2(0, -110),
	]
	var falls: Array[Vector2] = [
		Vector2(-50, 40), Vector2(60, 20), Vector2(-20, 70), Vector2(36, 80), Vector2(8, -10),
	]
	var i := 0
	while i < bits.size():
		var at: Vector2 = bits[i] + falls[i] * t + Vector2(0, 160.0 * t * t)
		var s := 16.0 - float(i) * 2.0
		draw_colored_polygon(PackedVector2Array([
			at + Vector2(-s, s * 0.4),
			at + Vector2(s * 0.8, s * 0.2),
			at + Vector2(s * 0.3, -s),
			at + Vector2(-s * 0.6, -s * 0.7),
		]), Color(0.75, 0.92, 1, fade))
		i += 1
