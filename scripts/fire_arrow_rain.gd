extends Node2D

const COUNT := 14

var age := 0.0
var _rows: Array[Dictionary] = []


func _ready() -> void:
	z_as_relative = false
	z_index = 560
	var i := 0
	while i < COUNT:
		_rows.append({
			"x": randf_range(-40.0, 40.0),
			"ground": randf_range(-14.0, 14.0),
			"delay": randf_range(0.0, 0.42),
			"fall": randf_range(0.26, 0.48),
			"lean": randf_range(-0.35, 0.35),
			"tall": randf_range(26.0, 44.0),
		})
		i += 1


func _process(delta: float) -> void:
	age += delta
	queue_redraw()
	if age > 1.8:
		queue_free()


func _draw() -> void:
	for raw in _rows:
		var row: Dictionary = raw
		var t := age - float(row["delay"])
		if t < 0.0:
			continue
		var fall := float(row["fall"])
		var u := clampf(t / fall, 0.0, 1.0)
		var y := lerpf(-160.0, float(row["ground"]), u * u)
		var at := Vector2(float(row["x"]), y)
		var tall := float(row["tall"])
		var lean := float(row["lean"])
		var tip := at + Vector2(lean * tall, -tall)
		draw_line(at, tip, Color(1.0, 0.42, 0.06), 3.2)
		draw_colored_polygon(PackedVector2Array([
			tip + Vector2(-5.0, 4.0),
			tip + Vector2(5.0, 4.0),
			tip + Vector2(lean * 6.0, -8.0),
		]), Color(1.0, 0.92, 0.45))
		if u >= 1.0 and t < fall + 0.16:
			var spark := (t - fall) / 0.16
			var fade := 1.0 - spark
			var k := 0
			while k < 5:
				var ang := TAU * float(k) / 5.0 + lean
				var far := at + Vector2(cos(ang), sin(ang) * 0.45) * (10.0 + spark * 16.0)
				draw_line(at, far, Color(1.0, 0.85, 0.4, fade), 1.6)
				k += 1
