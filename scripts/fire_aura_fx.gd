extends Node2D

const FirePuff = preload("res://scripts/fire_puff.gd")

var radius := 52.0


func setup(reach: float) -> void:
	radius = maxf(28.0, reach)


func _ready() -> void:
	z_as_relative = false
	z_index = 430
	var i := 0
	while i < 8:
		var ang := TAU * float(i) / 8.0
		var flame := FirePuff.flame(5, 1.15, 7.0)
		flame.position = Vector2(cos(ang) * radius * 0.55, sin(ang) * radius * 0.22)
		flame.scale = Vector2(0.42, 0.72)
		add_child(flame)
		i += 1
	var sparks := FirePuff.sparks(8)
	sparks.scale = Vector2(0.8, 0.45)
	add_child(sparks)


func _process(_delta: float) -> void:
	queue_redraw()


func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(1.0, 0.4))
	draw_colored_polygon(_ellipse(radius * 0.92), Color(0.35, 0.06, 0.01, 0.28))
	draw_arc(Vector2.ZERO, radius, 0.0, TAU, 52, Color(1.0, 0.38, 0.04, 0.92), 4.5)
	draw_arc(Vector2.ZERO, radius * 0.72, 0.0, TAU, 40, Color(1.0, 0.78, 0.28, 0.55), 2.0)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


func _ellipse(reach: float) -> PackedVector2Array:
	var pts := PackedVector2Array()
	var i := 0
	while i < 24:
		var ang := TAU * float(i) / 24.0
		pts.append(Vector2(cos(ang), sin(ang)) * reach)
		i += 1
	return pts
