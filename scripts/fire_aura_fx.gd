extends Node2D

const FirePuff = preload("res://scripts/fire_puff.gd")

var radius := 52.0


func setup(reach: float) -> void:
	radius = maxf(28.0, reach)


func _ready() -> void:
	z_as_relative = false
	z_index = 520
	var count := clampi(int(radius / 24.0), 8, 18)
	var bulk := clampf(radius / 80.0, 0.7, 2.4)
	var i := 0
	while i < count:
		var ang := TAU * float(i) / float(count)
		var flame := FirePuff.flame(4, 1.15, 8.0)
		flame.position = Vector2(cos(ang) * radius * 0.62, sin(ang) * radius * 0.62)
		flame.scale = Vector2(0.55, 0.95) * bulk
		add_child(flame)
		i += 1
	var sparks := FirePuff.sparks(12)
	sparks.scale = Vector2(bulk, bulk * 0.7)
	add_child(sparks)


func _process(_delta: float) -> void:
	queue_redraw()


func _draw() -> void:
	var width := clampf(radius * 0.04, 6.0, 18.0)
	draw_colored_polygon(_ellipse(radius * 0.92), Color(0.55, 0.1, 0.01, 0.28))
	draw_arc(Vector2.ZERO, radius, 0.0, TAU, 72, Color(1.0, 0.38, 0.04, 0.95), width)
	draw_arc(Vector2.ZERO, radius * 0.7, 0.0, TAU, 56, Color(1.0, 0.78, 0.28, 0.6), width * 0.4)


func _ellipse(reach: float) -> PackedVector2Array:
	var pts := PackedVector2Array()
	var i := 0
	while i < 24:
		var ang := TAU * float(i) / 24.0
		pts.append(Vector2(cos(ang), sin(ang)) * reach)
		i += 1
	return pts
