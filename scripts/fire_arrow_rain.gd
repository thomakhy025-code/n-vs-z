extends Node2D

var age := 0.0
var reach := 52.0
var _rows: Array[Dictionary] = []


func setup(span: float) -> void:
	reach = maxf(36.0, span)


func _ready() -> void:
	z_as_relative = false
	z_index = 560
	var count := clampi(int(reach / 7.0), 14, 32)
	var i := 0
	while i < count:
		_rows.append({
			"x": randf_range(-reach, reach),
			"ground": randf_range(-reach * 0.55, reach * 0.55),
			"delay": randf_range(0.0, 0.5),
			"fall": randf_range(0.28, 0.52),
			"lean": randf_range(-0.35, 0.35),
			"tall": randf_range(reach * 0.28, reach * 0.5),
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
		var y := lerpf(-reach * 1.7, float(row["ground"]), u * u)
		var at := Vector2(float(row["x"]), y)
		var tall := float(row["tall"])
		var lean := float(row["lean"])
		var tip := at + Vector2(lean * tall, -tall)
		var thick := clampf(reach * 0.035, 3.0, 7.0)
		draw_line(at, tip, Color(1.0, 0.42, 0.06), thick)
		var head := maxf(6.0, tall * 0.18)
		draw_colored_polygon(PackedVector2Array([
			tip + Vector2(-head, head * 0.7),
			tip + Vector2(head, head * 0.7),
			tip + Vector2(lean * head, -head * 1.3),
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
