extends Node2D

const FirePuff = preload("res://scripts/fire_puff.gd")

var radius := 90.0
var age := 0.0
const LIFE := 0.9


func setup(reach: float) -> void:
	radius = maxf(36.0, reach)


func _ready() -> void:
	z_as_relative = false
	z_index = 530
	var bits := FirePuff.embers(20)
	bits.restart()
	bits.emitting = true
	add_child(bits)
	var i := 0
	while i < 12:
		var flame := FirePuff.flame(4, 0.65, 6.0)
		flame.set_meta("ring", true)
		add_child(flame)
		i += 1


func _process(delta: float) -> void:
	age += delta
	var grow := clampf(age / 0.38, 0.0, 1.0)
	var fade := 1.0
	if age > 0.42:
		fade = clampf(1.0 - (age - 0.42) / 0.48, 0.0, 1.0)
	modulate.a = fade
	var reach := radius * grow
	var n := 0
	for child in get_children():
		if not bool(child.get_meta("ring", false)):
			continue
		var ang := TAU * float(n) / 12.0
		child.position = Vector2(cos(ang) * reach, sin(ang) * reach * 0.38)
		child.scale = Vector2(0.5, 0.85) * maxf(grow, 0.15)
		n += 1
	queue_redraw()
	if age >= LIFE:
		queue_free()


func _draw() -> void:
	var grow := clampf(age / 0.38, 0.0, 1.0)
	var reach := radius * grow
	draw_circle(Vector2.ZERO, lerpf(22.0, 8.0, grow), Color(1.0, 0.95, 0.7, 0.65 * (1.0 - grow)))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(1.0, 0.4))
	draw_arc(Vector2.ZERO, reach, 0.0, TAU, 48, Color(1.0, 0.42, 0.05, 0.95), 6.0)
	draw_arc(Vector2.ZERO, reach * 0.78, 0.0, TAU, 36, Color(1.0, 0.9, 0.45, 0.75), 2.5)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
