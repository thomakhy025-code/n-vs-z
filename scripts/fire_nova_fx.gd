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
	var bits := FirePuff.embers(28)
	bits.restart()
	bits.emitting = true
	bits.scale = Vector2(clampf(radius / 120.0, 1.0, 2.2), clampf(radius / 120.0, 1.0, 2.2))
	add_child(bits)
	var count := clampi(int(radius / 16.0), 18, 32)
	var i := 0
	while i < count:
		var flame := FirePuff.flame(3, 0.7, 8.0)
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
	var count := 0
	for child in get_children():
		if bool(child.get_meta("ring", false)):
			count += 1
	var bulk := clampf(radius / 140.0, 1.0, 2.6)
	var n := 0
	for child in get_children():
		if not bool(child.get_meta("ring", false)):
			continue
		var ang := TAU * float(n) / float(maxi(count, 1))
		child.position = Vector2(cos(ang) * reach, sin(ang) * reach)
		child.scale = Vector2(0.9, 1.25) * bulk * maxf(grow, 0.35)
		n += 1
	queue_redraw()
	if age >= LIFE:
		queue_free()


func _draw() -> void:
	var grow := clampf(age / 0.38, 0.0, 1.0)
	var reach := radius * grow
	var width := clampf(radius * 0.045, 10.0, 22.0)
	draw_circle(Vector2.ZERO, lerpf(radius * 0.22, radius * 0.08, grow), Color(1.0, 0.95, 0.7, 0.7 * (1.0 - grow)))
	draw_arc(Vector2.ZERO, reach, 0.0, TAU, 72, Color(1.0, 0.42, 0.05, 0.95), width)
	draw_arc(Vector2.ZERO, reach * 0.72, 0.0, TAU, 56, Color(1.0, 0.9, 0.45, 0.8), width * 0.4)
