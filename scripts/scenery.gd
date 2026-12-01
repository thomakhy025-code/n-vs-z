extends Node2D

var stars: PackedVector2Array = PackedVector2Array()
var ash: Array = []


func _ready() -> void:
	z_index = -10
	var rng := RandomNumberGenerator.new()
	rng.seed = 11
	for _i in 48:
		stars.append(Vector2(rng.randf(), rng.randf() * 0.48))
	for _j in 28:
		ash.append(Vector2(rng.randf(), rng.randf()))


func metrics() -> Dictionary:
	var size := get_viewport_rect().size
	if size.x < 200.0:
		size = Vector2(1280, 720)
	var side := sqrt(size.x * size.y / 20.0)
	var button_top := size.y - 14.0 - side
	var top := size.y * 0.34
	var bottom := button_top - 36.0
	if bottom < top + 90.0:
		bottom = top + 90.0
	var mid := (top + bottom) * 0.5
	return {
		"size": size,
		"ground_y": mid,
		"lane_ys": [top, mid, bottom],
	}


func _process(delta: float) -> void:
	for i in ash.size():
		var flake: Vector2 = ash[i]
		flake.y += delta * (0.018 + float(i % 5) * 0.006)
		flake.x += sin(Time.get_ticks_msec() * 0.001 + float(i)) * delta * 0.01
		if flake.y > 1.05:
			flake = Vector2(randf(), -0.04)
		ash[i] = flake
	queue_redraw()


func _draw() -> void:
	var info := metrics()
	var size: Vector2 = info["size"]
	var lanes: Array = info["lane_ys"]
	var horizon: float = float(lanes[0]) - 28.0
	var bands := 10
	for band in bands:
		var t := float(band) / float(bands)
		var color := Color("0c1020").lerp(Color("5a3040"), t)
		draw_rect(Rect2(0, horizon * t, size.x, horizon / float(bands) + 1.0), color)
	for star in stars:
		draw_circle(Vector2(star.x * size.x, star.y * horizon), 1.4, Color("f3e6c8"))
	var moon := Vector2(size.x * 0.78, horizon * 0.28)
	draw_circle(moon, 42, Color("f4e2b0"))
	draw_circle(moon + Vector2(-14, -2), 34, Color("12162a"))
	draw_colored_polygon(PackedVector2Array([
		Vector2(0, horizon * 0.92),
		Vector2(size.x * 0.22, horizon * 0.58),
		Vector2(size.x * 0.4, horizon * 0.86),
		Vector2(size.x * 0.58, horizon * 0.52),
		Vector2(size.x * 0.78, horizon * 0.82),
		Vector2(size.x, horizon * 0.48),
		Vector2(size.x, horizon),
		Vector2(0, horizon),
	]), Color("1b2438"))
	_tree(Vector2(size.x * 0.9, horizon), 1.0)
	_tree(Vector2(size.x * 0.84, horizon + 4), 0.7)
	draw_rect(Rect2(0, horizon - 6, size.x, size.y - horizon + 6), Color("241c16"))
	for road_y in lanes:
		var y := float(road_y)
		draw_rect(Rect2(0, y - 16.0, size.x, 32.0), Color("3d3126"))
		draw_line(Vector2(0, y - 16.0), Vector2(size.x, y - 16.0), Color("2a2118"), 3.0)
		draw_line(Vector2(0, y + 16.0), Vector2(size.x, y + 16.0), Color("2a2118"), 3.0)
		draw_line(Vector2(0, y), Vector2(size.x, y), Color("6b5340"), 1.0)
	for i in 18:
		var x := 40.0 + float(i) * (size.x / 18.0)
		draw_line(Vector2(x, horizon + 8.0), Vector2(x + 8.0, horizon + 22.0), Color("3e4a32"), 2.0)
	for flake in ash:
		draw_circle(Vector2(flake.x * size.x, flake.y * size.y), 1.6, Color(1, 1, 1, 0.28))


func _tree(at: Vector2, scale: float) -> void:
	draw_rect(Rect2(at.x - 3 * scale, at.y - 46 * scale, 6 * scale, 46 * scale), Color("1a1714"))
	draw_colored_polygon(PackedVector2Array([
		Vector2(at.x, at.y - 78 * scale),
		Vector2(at.x - 16 * scale, at.y - 40 * scale),
		Vector2(at.x + 14 * scale, at.y - 42 * scale),
	]), Color("152033"))


class Meadow:
	extends Node2D

	var diamonds: int = 0
	var flies: Array = []
	var clock: float = 0.0

	func _ready() -> void:
		var rng := RandomNumberGenerator.new()
		rng.seed = 19
		for i in 28:
			flies.append({
				"x": rng.randf_range(0.03, 0.56),
				"y": rng.randf_range(0.38, 0.94),
				"p": rng.randf() * TAU,
				"s": rng.randf_range(0.6, 1.5),
			})

	func _process(delta: float) -> void:
		clock += delta
		queue_redraw()

	func _draw() -> void:
		var size := get_viewport_rect().size
		if size.x < 200.0:
			size = Vector2(1280, 720)
		var horizon := size.y * 0.46
		var bands := 18
		for band in bands:
			var t := float(band) / float(bands - 1)
			var y := horizon * float(band) / float(bands)
			draw_rect(Rect2(0, y, size.x, horizon / float(bands) + 1.0), _sky(t))
		var star_i := 0
		while star_i < 70:
			var sx := fmod(float(star_i) * 173.0, size.x)
			var sy := fmod(float(star_i) * 47.0, horizon * 0.82)
			var sr := 1.1 + fmod(float(star_i), 3.0) * 0.45
			draw_circle(Vector2(sx, sy), sr, Color("f7f1df"))
			star_i += 1
		var moon := Vector2(size.x * 0.38, horizon * 0.30)
		_moon(moon, _sky(moon.y / horizon))
		draw_colored_polygon(PackedVector2Array([
			Vector2(0, horizon * 0.98),
			Vector2(size.x * 0.16, horizon * 0.62),
			Vector2(size.x * 0.34, horizon * 0.9),
			Vector2(size.x * 0.52, horizon * 0.56),
			Vector2(size.x * 0.74, horizon * 0.86),
			Vector2(size.x, horizon * 0.5),
			Vector2(size.x, horizon + 2.0),
			Vector2(0, horizon + 2.0),
		]), Color("243652"))
		draw_colored_polygon(PackedVector2Array([
			Vector2(0, horizon * 0.99),
			Vector2(size.x * 0.22, horizon * 0.74),
			Vector2(size.x * 0.48, horizon * 0.96),
			Vector2(size.x * 0.7, horizon * 0.7),
			Vector2(size.x, horizon * 0.88),
			Vector2(size.x, horizon + 8.0),
			Vector2(0, horizon + 8.0),
		]), Color("1c3044"))
		draw_rect(Rect2(0, horizon - 2.0, size.x, size.y - horizon + 4.0), Color("2f6b3c"))
		draw_rect(Rect2(0, horizon + size.y * 0.08, size.x, size.y), Color("3c8746"))
		draw_rect(Rect2(0, size.y * 0.72, size.x, size.y), Color("4a9a4c"))
		var tuft := 0
		while tuft < 46:
			var tx := fmod(float(tuft) * 97.3, size.x)
			var ty := horizon + 18.0 + fmod(float(tuft) * 61.0, size.y - horizon - 24.0)
			_tuft(Vector2(tx, ty))
			tuft += 1
		var foot := Vector2(clampf(size.x * 0.22, 200.0, 360.0), size.y * 0.64)
		_round_tree(foot + Vector2(-168.0, 8.0))
		_cottage(foot)
		_fence(foot + Vector2(150.0, 6.0), Vector2(minf(size.x * 0.58, foot.x + 420.0), foot.y - 28.0))
		_sign(foot + Vector2(126.0, 28.0))
		var fly_i := 0
		while fly_i < flies.size():
			var raw: Variant = flies[fly_i]
			var spot: Dictionary = raw
			var wobble := sin(clock * float(spot["s"]) + float(spot["p"]))
			var px := float(spot["x"]) * size.x + wobble * 12.0
			var py := float(spot["y"]) * size.y + cos(clock * 0.7 * float(spot["s"]) + float(spot["p"])) * 8.0
			var glow := 0.4 + 0.6 * absf(sin(clock * 2.2 + float(spot["p"])))
			draw_circle(Vector2(px, py), 8.0, Color(1.0, 0.9, 0.35, 0.16 * glow))
			draw_circle(Vector2(px, py), 2.3, Color(1.0, 0.96, 0.62, 0.9 * glow))
			fly_i += 1

	func _sky(t: float) -> Color:
		var u := clampf(t, 0.0, 1.0)
		var dusk := Color("0b1a38").lerp(Color("6a3a68"), u * 0.85)
		return dusk.lerp(Color("e7a06a"), pow(u, 1.65))

	func _moon(at: Vector2, cover: Color) -> void:
		draw_circle(at, 34.0, Color("f6e7b4"))
		draw_circle(at + Vector2(16.0, -4.0), 28.0, cover)

	func _tuft(at: Vector2) -> void:
		draw_line(at, at + Vector2(-6.0, -14.0), Color("246b34"), 2.0)
		draw_line(at, at + Vector2(0.0, -16.0), Color("2f7a3c"), 2.0)
		draw_line(at, at + Vector2(6.0, -12.0), Color("1f5c2e"), 2.0)

	func _cottage(foot: Vector2) -> void:
		draw_circle(foot + Vector2(8.0, -80.0), 130.0, Color(1.0, 0.62, 0.28, 0.14))
		draw_ellipse(foot + Vector2(6.0, 16.0), 120.0, 16.0, Color(0, 0, 0, 0.28))
		var wall := Rect2(foot.x - 108.0, foot.y - 156.0, 216.0, 156.0)
		draw_rect(wall, Color("f3e0c0"))
		draw_rect(Rect2(wall.position.x, wall.position.y, 16.0, wall.size.y), Color("e4cba6"))
		draw_rect(Rect2(wall.position.x, wall.position.y, wall.size.x, 10.0), Color("6b4428"))
		draw_rect(Rect2(wall.position.x, wall.end.y - 12.0, wall.size.x, 12.0), Color("6b4428"))
		draw_rect(Rect2(wall.position.x, wall.position.y, 10.0, wall.size.y), Color("6b4428"))
		draw_rect(Rect2(wall.end.x - 10.0, wall.position.y, 10.0, wall.size.y), Color("6b4428"))
		draw_rect(Rect2(wall.position.x, wall.position.y + 68.0, wall.size.x, 8.0), Color("6b4428"))
		draw_line(wall.position + Vector2(18.0, 10.0), wall.position + Vector2(54.0, 68.0), Color("6b4428"), 6.0)
		draw_line(wall.position + Vector2(54.0, 10.0), wall.position + Vector2(18.0, 68.0), Color("6b4428"), 6.0)
		draw_colored_polygon(PackedVector2Array([
			Vector2(foot.x - 128.0, foot.y - 148.0),
			Vector2(foot.x, foot.y - 232.0),
			Vector2(foot.x + 128.0, foot.y - 148.0),
		]), Color("7a4a32"))
		var row := 0
		while row < 6:
			var t := float(row) / 6.0
			var y := lerpf(foot.y - 150.0, foot.y - 220.0, t)
			var half := lerpf(120.0, 22.0, t)
			draw_line(Vector2(foot.x - half, y), Vector2(foot.x + half, y), Color("5c3424"), 2.0)
			row += 1
		var chim := Vector2(foot.x - 52.0, foot.y - 196.0)
		draw_rect(Rect2(chim.x, chim.y, 22.0, 46.0), Color("8d7b72"))
		draw_rect(Rect2(chim.x - 3.0, chim.y - 6.0, 28.0, 8.0), Color("6e625c"))
		_smoke(chim + Vector2(11.0, -6.0))
		_glow_window(foot + Vector2(-56.0, -100.0))
		_glow_window(foot + Vector2(54.0, -100.0))
		draw_rect(Rect2(foot.x - 22.0, foot.y - 84.0, 44.0, 84.0), Color("4a2e1c"))
		draw_rect(Rect2(foot.x - 16.0, foot.y - 78.0, 32.0, 78.0), Color("f0b429"))
		draw_rect(Rect2(foot.x - 16.0, foot.y - 78.0, 12.0, 78.0), Color("ffe08a"))
		draw_colored_polygon(PackedVector2Array([
			Vector2(foot.x - 16.0, foot.y),
			Vector2(foot.x + 16.0, foot.y),
			Vector2(foot.x + 52.0, foot.y + 34.0),
			Vector2(foot.x - 40.0, foot.y + 34.0),
		]), Color(1.0, 0.75, 0.35, 0.3))

	func _smoke(from: Vector2) -> void:
		var i := 0
		while i < 5:
			var age := fmod(clock * 0.35 + float(i) * 0.55, 2.4)
			var puff := from + Vector2(sin(clock * 0.8 + float(i)) * 8.0 + age * 7.0, -age * 26.0)
			var alpha := clampf(0.32 - age * 0.12, 0.0, 0.32)
			draw_circle(puff, 7.0 + age * 6.0, Color(0.9, 0.91, 0.93, alpha))
			i += 1

	func _glow_window(at: Vector2) -> void:
		draw_circle(at, 28.0, Color(1.0, 0.75, 0.3, 0.16))
		draw_rect(Rect2(at.x - 20.0, at.y - 24.0, 40.0, 48.0), Color("6b4428"))
		draw_rect(Rect2(at.x - 14.0, at.y - 18.0, 28.0, 36.0), Color("f6c453"))
		draw_rect(Rect2(at.x - 14.0, at.y - 18.0, 12.0, 16.0), Color("ffe7a3"))
		draw_line(at + Vector2(0.0, -18.0), at + Vector2(0.0, 18.0), Color("6b4428"), 3.0)
		draw_line(at + Vector2(-14.0, 0.0), at + Vector2(14.0, 0.0), Color("6b4428"), 3.0)

	func _round_tree(at: Vector2) -> void:
		draw_rect(Rect2(at.x - 7.0, at.y - 64.0, 14.0, 72.0), Color("5c3a28"))
		draw_circle(at + Vector2(0.0, -86.0), 42.0, Color("2f6a3a"))
		draw_circle(at + Vector2(-26.0, -66.0), 28.0, Color("3d7d48"))
		draw_circle(at + Vector2(24.0, -70.0), 26.0, Color("2a5c34"))

	func _fence(a: Vector2, b: Vector2) -> void:
		draw_line(a + Vector2(0.0, -26.0), b + Vector2(0.0, -34.0), Color("6b4a2e"), 4.0)
		draw_line(a + Vector2(0.0, -10.0), b + Vector2(0.0, -14.0), Color("6b4a2e"), 4.0)
		var posts := 5
		for i in posts:
			var t := float(i) / float(posts - 1)
			var p := a.lerp(b, t)
			draw_rect(Rect2(p.x - 4.0, p.y - 38.0, 8.0, 42.0), Color("7a5534"))

	func _sign(at: Vector2) -> void:
		draw_rect(Rect2(at.x - 2.0, at.y - 44.0, 7.0, 50.0), Color("6b4a2e"))
		var font := Tr.font()
		var caption := str(diamonds)
		var text_w := 64.0
		if font != null:
			text_w = font.get_string_size(caption, HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x
		var board_w := maxf(96.0, text_w + 40.0)
		draw_rect(Rect2(at.x + board_w - 28.0, at.y - 44.0, 7.0, 50.0), Color("6b4a2e"))
		var board := Rect2(at.x - 14.0, at.y - 54.0, board_w, 34.0)
		draw_rect(board, Color("8a5a32"))
		draw_rect(Rect2(board.position.x + 3.0, board.position.y + 3.0, board.size.x - 6.0, board.size.y - 6.0), Color("c4925a"))
		var gem := board.position + Vector2(16.0, 17.0)
		draw_colored_polygon(PackedVector2Array([
			gem + Vector2(0.0, -7.0),
			gem + Vector2(6.0, 0.0),
			gem + Vector2(0.0, 7.0),
			gem + Vector2(-6.0, 0.0),
		]), Color("f4d56a"))
		if font != null:
			draw_string(font, board.position + Vector2(28.0, 23.0), caption, HORIZONTAL_ALIGNMENT_LEFT, board.size.x - 34.0, 16, Color("3a2414"))


class Festive:
	extends Control

	func _ready() -> void:
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		set_anchors_preset(Control.PRESET_FULL_RECT)
		resized.connect(queue_redraw)

	func _draw() -> void:
		if size.x < 8.0:
			return
		draw_rect(Rect2(Vector2.ZERO, size), Color("14243f"))
		draw_circle(Vector2(-10.0, -8.0), 190.0, Color("f08a2a"))
		draw_circle(Vector2(70.0, 48.0), 54.0, Color("f6c445"))
		draw_circle(Vector2(size.x + 16.0, -20.0), 170.0, Color("f6c445"))
		draw_circle(Vector2(size.x - 70.0, 78.0), 28.0, Color("fff1b0"))
		draw_circle(Vector2(size.x + 30.0, size.y + 16.0), 210.0, Color("3aa0d8"))
		draw_circle(Vector2(size.x - 30.0, size.y - 10.0), 80.0, Color("7fd0f2"))
		draw_circle(Vector2(-16.0, size.y + 8.0), 150.0, Color("f08a2a"))
		_star(Vector2(46.0, 34.0), 16.0, Color("fff4c4"))
		_star(Vector2(size.x - 52.0, 30.0), 20.0, Color("fff4c4"))
		_star(Vector2(size.x * 0.5, 22.0), 12.0, Color("ffe08a"))
		_star(Vector2(36.0, size.y - 28.0), 14.0, Color("fff4c4"))
		_star(Vector2(size.x - 40.0, size.y - 34.0), 16.0, Color("fff4c4"))
		var spark := 0
		while spark < 16:
			var sx := fmod(40.0 + float(spark) * 137.0, size.x)
			var sy := fmod(24.0 + float(spark) * 89.0, size.y)
			draw_circle(Vector2(sx, sy), 2.4, Color(1, 1, 0.86, 0.75))
			spark += 1

	func _star(at: Vector2, radius: float, ink: Color) -> void:
		var pts := PackedVector2Array()
		for i in 10:
			var ang := -PI * 0.5 + float(i) * PI / 5.0
			var rad := radius if i % 2 == 0 else radius * 0.4
			pts.append(at + Vector2(cos(ang), sin(ang)) * rad)
		draw_colored_polygon(pts, ink)
