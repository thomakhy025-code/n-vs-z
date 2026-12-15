extends Node2D

const PainterScript = preload("res://scripts/painter.gd")
const FIELD_ART: Array[Texture2D] = [
	preload("res://art/fields/band0.jpg"),
	preload("res://art/fields/band1.jpg"),
	preload("res://art/fields/band2.jpg"),
	preload("res://art/fields/band3.jpg"),
	preload("res://art/fields/band4.jpg"),
	preload("res://art/fields/band5.jpg"),
	preload("res://art/fields/band6.jpg"),
]
# Painted road centers, as a fraction of the picture height.
const FIELD_ROADS: Array[float] = [0.379, 0.571, 0.777]

var stars: PackedVector2Array = PackedVector2Array()
var ash: Array = []
var level_no: int = 0


func _ready() -> void:
	z_index = -10
	if level_no >= 1:
		var plate := BattlePlate.new()
		plate.level_no = level_no
		add_child(plate)
		var spark := BattleSpark.new()
		spark.band = _band(level_no)
		add_child(spark)
		return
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
	if level_no >= 1:
		return
	for i in ash.size():
		var flake: Vector2 = ash[i]
		flake.y += delta * (0.018 + float(i % 5) * 0.006)
		flake.x += sin(Time.get_ticks_msec() * 0.001 + float(i)) * delta * 0.01
		if flake.y > 1.05:
			flake = Vector2(randf(), -0.04)
		ash[i] = flake
	queue_redraw()


func _draw() -> void:
	if level_no >= 1:
		return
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


func _band(level: int) -> int:
	if level <= 20:
		return 0
	if level <= 40:
		return 1
	if level <= 60:
		return 4
	return 6


func _field_art(level: int) -> Texture2D:
	if FIELD_ART.is_empty():
		return null
	var index := clampi(int((level - 1) / 10), 0, FIELD_ART.size() - 1)
	return FIELD_ART[index]


func _field_src(t: float, dst: Array[float], src: Array[float]) -> float:
	var i := 0
	while i < dst.size() - 1:
		var a: float = dst[i]
		var b: float = dst[i + 1]
		if t <= b or i == dst.size() - 2:
			var span := maxf(b - a, 0.0001)
			var u := clampf((t - a) / span, 0.0, 1.0)
			return lerpf(src[i], src[i + 1], u)
		i += 1
	return 1.0


func _paint_field_art(ci: CanvasItem, info: Dictionary, art: Texture2D) -> void:
	var size: Vector2 = info["size"]
	var lanes: Array = info["lane_ys"]
	var dst: Array[float] = [0.0]
	for road_y in lanes:
		dst.append(clampf(float(road_y) / size.y, 0.02, 0.98))
	dst.append(1.0)
	var src: Array[float] = [0.0]
	for road in FIELD_ROADS:
		src.append(road)
	src.append(1.0)
	if dst.size() != src.size():
		ci.draw_texture_rect(art, Rect2(Vector2.ZERO, size), false)
		return
	var strips := 72
	var tw := float(art.get_width())
	var th := float(art.get_height())
	var i := 0
	while i < strips:
		var t0 := float(i) / float(strips)
		var t1 := float(i + 1) / float(strips)
		var s0 := _field_src(t0, dst, src)
		var s1 := _field_src(t1, dst, src)
		ci.draw_texture_rect_region(
			art,
			Rect2(0.0, t0 * size.y, size.x, (t1 - t0) * size.y + 1.0),
			Rect2(0.0, s0 * th, tw, maxf((s1 - s0) * th, 1.0))
		)
		i += 1


func _paint_field(ci: CanvasItem, info: Dictionary, level: int) -> void:
	var art := _field_art(level)
	if art != null:
		_paint_field_art(ci, info, art)
		return
	var size: Vector2 = info["size"]
	var lanes: Array = info["lane_ys"]
	var horizon: float = float(lanes[0]) - 28.0
	var band := _band(level)
	var sky := Color("0a1024")
	var sky2 := Color("1c3058")
	var far := Color("1a2744")
	var near := Color("243656")
	var ground := Color("4e3a2c")
	var road := Color("6d5340")
	var wood := Color("6b3a2a")
	var stone := Color("2c3644")
	var glow := Color("3dffa0")
	var fire := Color("ff6a2a")
	var lit := true
	match band:
		1:
			sky = Color("8eb4d8")
			sky2 = Color("f6c9a2")
			far = Color("a08aaa")
			near = Color("c4a0b0")
			ground = Color("8a6a4e")
			road = Color("a07c58")
			wood = Color("c45a3a")
			stone = Color("5c6a78")
			lit = false
		2:
			sky = Color("8aa0aa")
			sky2 = Color("d5e0e4")
			far = Color("7f949c")
			near = Color("9aafb4")
			ground = Color("4e5c58")
			road = Color("5e6e68")
			wood = Color("6e5040")
			stone = Color("4a5860")
			glow = Color("d7fff0")
			lit = false
		3:
			sky = Color("1c3358")
			sky2 = Color("c5d4e6")
			far = Color("d5deea")
			near = Color("eef3f8")
			ground = Color("d5dde6")
			road = Color("b7c0c8")
			wood = Color("8a5a48")
			stone = Color("8a97a4")
			glow = Color("d8fff0")
			fire = Color("ffb088")
		4:
			sky = Color("101612")
			sky2 = Color("2a3a28")
			far = Color("1a2820")
			near = Color("24362c")
			ground = Color("2e3428")
			road = Color("3e4638")
			wood = Color("4a3428")
			stone = Color("2a3330")
			glow = Color("9dffc8")
		5:
			sky = Color("f0a060")
			sky2 = Color("f6d7a0")
			far = Color("a85a38")
			near = Color("c47848")
			ground = Color("6a4a32")
			road = Color("8a6244")
			wood = Color("a84830")
			stone = Color("6a584c")
			lit = false
		6:
			sky = Color("12081c")
			sky2 = Color("3a1848")
			far = Color("2a1430")
			near = Color("4a2040")
			ground = Color("3a241c")
			road = Color("5a382c")
			wood = Color("8a2430")
			stone = Color("322838")
			glow = Color("7dffa8")
			fire = Color("ffd27a")
	var steps := 24
	for i in steps:
		var t := float(i) / float(steps - 1)
		var y := horizon * float(i) / float(steps)
		ci.draw_rect(Rect2(0, y, size.x, horizon / float(steps) + 2.0), sky.lerp(sky2, pow(t, 1.15)))
	if band == 0 or band == 3 or band == 6:
		var star_i := 0
		while star_i < 56:
			var sx := fmod(float(star_i) * 173.0, size.x)
			var sy := fmod(float(star_i) * 41.0, horizon * 0.72)
			ci.draw_circle(Vector2(sx, sy), 1.1 + fmod(float(star_i), 3.0) * 0.45, Color("f7f1df"))
			star_i += 1
		var moon := Vector2(size.x * 0.72, horizon * 0.26)
		ci.draw_circle(moon, 40.0, Color(0.96, 0.9, 0.7, 0.16))
		ci.draw_circle(moon, 26.0, Color("f6e7b4"))
		ci.draw_circle(moon + Vector2(11.0, -2.0), 21.0, sky.lerp(sky2, moon.y / horizon))
	elif band == 1 or band == 5:
		var sun := Vector2(size.x * 0.78, horizon * 0.34)
		ci.draw_circle(sun, 78.0, Color(1, 0.82, 0.45, 0.18))
		ci.draw_circle(sun, 46.0, Color(1, 0.9, 0.55, 0.35))
		ci.draw_circle(sun, 24.0, Color("fff6d2"))
		var ray := 0
		while ray < 10:
			var ang := float(ray) / 10.0 * TAU
			ci.draw_line(sun, sun + Vector2(cos(ang), sin(ang)) * 64.0, Color(1, 0.9, 0.6, 0.22), 3.0)
			ray += 1
	elif band == 4:
		ci.draw_line(Vector2(size.x * 0.62, horizon * 0.08), Vector2(size.x * 0.56, horizon * 0.22), Color("f4fbff"), 3.0)
		ci.draw_line(Vector2(size.x * 0.56, horizon * 0.22), Vector2(size.x * 0.68, horizon * 0.4), Color("f4fbff"), 2.0)
		ci.draw_line(Vector2(size.x * 0.68, horizon * 0.4), Vector2(size.x * 0.6, horizon * 0.58), Color("d7ecff"), 2.0)
	ci.draw_colored_polygon(PackedVector2Array([
		Vector2(0, horizon * 0.98),
		Vector2(size.x * 0.18, horizon * 0.62),
		Vector2(size.x * 0.36, horizon * 0.9),
		Vector2(size.x * 0.55, horizon * 0.5),
		Vector2(size.x * 0.74, horizon * 0.84),
		Vector2(size.x, horizon * 0.46),
		Vector2(size.x, horizon + 4.0),
		Vector2(0, horizon + 4.0),
	]), far)
	ci.draw_colored_polygon(PackedVector2Array([
		Vector2(0, horizon),
		Vector2(size.x * 0.22, horizon * 0.78),
		Vector2(size.x * 0.48, horizon * 0.96),
		Vector2(size.x * 0.7, horizon * 0.74),
		Vector2(size.x, horizon * 0.88),
		Vector2(size.x, horizon + 8.0),
		Vector2(0, horizon + 8.0),
	]), near)
	ci.draw_rect(Rect2(0, horizon - 20.0, size.x, 26.0), Color(sky2.r, sky2.g, sky2.b, 0.28))
	_woods(ci, size, horizon, near, band)
	ci.draw_rect(Rect2(0, horizon - 4.0, size.x, size.y - horizon + 8.0), ground)
	ci.draw_rect(Rect2(0, horizon - 2.0, size.x, 22.0), ground.lightened(0.06))
	if band == 2:
		ci.draw_rect(Rect2(0, horizon - 10.0, size.x, 36.0), Color(0.85, 0.9, 0.92, 0.35))
	if band == 3:
		ci.draw_rect(Rect2(0, horizon - 2.0, size.x, 18.0), Color("f4f7fb"))
	_field_life(ci, size, lanes, ground, band)
	_torii(ci, Vector2(28.0, horizon + 18.0), wood, lit, fire)
	_tower(ci, Vector2(size.x - 148.0, horizon + 28.0), stone, glow, fire, lit)
	if band == 6:
		var lamp := 0
		while lamp < 5:
			var lx := 180.0 + float(lamp) * ((size.x - 360.0) / 4.0)
			ci.draw_rect(Rect2(lx, horizon - 28.0, 4.0, 34.0), Color("5c241c"))
			ci.draw_circle(Vector2(lx + 2.0, horizon - 34.0), 8.0, Color(fire.r, fire.g, fire.b, 0.9))
			lamp += 1
	for road_y in lanes:
		var y := float(road_y)
		ci.draw_rect(Rect2(0, y - 16.0, size.x, 32.0), road.darkened(0.12))
		ci.draw_rect(Rect2(0, y - 9.0, size.x, 18.0), road)
		ci.draw_line(Vector2(0, y - 16.0), Vector2(size.x, y - 16.0), road.darkened(0.35), 3.0)
		ci.draw_line(Vector2(0, y + 16.0), Vector2(size.x, y + 16.0), road.darkened(0.35), 3.0)
		var dash := 0.0
		while dash < size.x:
			ci.draw_rect(Rect2(dash, y - 1.0, 18.0, 2.0), road.lightened(0.14))
			dash += 46.0
	var tuft := 0
	while tuft < 16:
		var tx := 24.0 + fmod(float(tuft) * 97.0, size.x - 48.0)
		var ty := horizon + 8.0 + fmod(float(tuft) * 5.0, 10.0)
		var grass := Color("2f6a34")
		if band == 3:
			grass = Color("e8eef4")
		elif band == 5:
			grass = Color("c47830")
		elif band == 4:
			grass = Color("1e3a28")
		ci.draw_line(Vector2(tx, ty), Vector2(tx - 5.0, ty - 12.0), grass, 2.0)
		ci.draw_line(Vector2(tx, ty), Vector2(tx + 5.0, ty - 11.0), grass.darkened(0.1), 2.0)
		tuft += 1


func _paint_motes(ci: CanvasItem, info: Dictionary, band: int, clock: float) -> void:
	var size: Vector2 = info["size"]
	if band == 1 or band == 5:
		return
	var count := 14
	var ink := Color(1.0, 0.92, 0.55, 0.85)
	var fall := false
	if band == 2:
		ink = Color(0.85, 0.9, 0.95, 0.45)
		count = 22
		fall = true
	elif band == 3:
		ink = Color(1, 1, 1, 0.8)
		count = 20
		fall = true
	elif band == 4:
		ink = Color(0.75, 0.85, 0.7, 0.35)
		fall = true
	var i := 0
	while i < count:
		var speed := 40.0 if fall else 8.0
		var px := fmod(float(i) * 113.0 + clock * (18.0 if fall else 8.0), size.x)
		var span := size.y if fall else float(info["lane_ys"][0])
		var py := fmod(float(i) * 67.0 + clock * speed, span)
		var alpha := 0.35 + 0.65 * absf(sin(clock * 2.0 + float(i)))
		var dot := Color(ink.r, ink.g, ink.b, ink.a * alpha)
		if band == 0 or band == 6:
			ci.draw_circle(Vector2(px, py), 7.0, Color(dot.r, dot.g, dot.b, 0.16))
		ci.draw_circle(Vector2(px, py), 2.2, dot)
		i += 1


func _woods(ci: CanvasItem, size: Vector2, horizon: float, near: Color, band: int) -> void:
	var leaf := near.darkened(0.45)
	if band == 5:
		leaf = Color("c45a20")
	elif band == 1:
		leaf = Color("3d6a48")
	elif band == 3:
		leaf = Color("d5deea")
	var count := 16
	if band == 1:
		count = 8
	var i := 0
	while i < count:
		var x := size.x * (0.03 + float(i) / float(count - 1) * 0.94)
		var edge := absf(x / size.x - 0.5) * 2.0
		if band == 1 and edge < 0.62:
			i += 1
			continue
		var scale := 0.45 + edge * 0.85
		var at := Vector2(x, horizon + 4.0)
		if band == 5:
			_round_canopy(ci, at, leaf.lightened(edge * 0.15))
		else:
			_pine(ci, at, scale, leaf.lightened(0.05 + edge * 0.08))
		i += 1


func _field_life(ci: CanvasItem, size: Vector2, lanes: Array, ground: Color, band: int) -> void:
	var grass := Color("2a6a34")
	if band == 0 or band == 6:
		grass = Color("1d4a2c")
	elif band == 3:
		grass = Color("f4f7fb")
	elif band == 4:
		grass = Color("1c3a28")
	elif band == 5:
		grass = Color("c47830")
	elif band == 2:
		grass = Color("3d6a62")
	var ranges: Array[Vector2] = [
		Vector2(float(lanes[0]) + 20.0, float(lanes[1]) - 20.0),
		Vector2(float(lanes[1]) + 20.0, float(lanes[2]) - 20.0),
		Vector2(float(lanes[2]) + 22.0, size.y - 12.0),
	]
	var i := 0
	while i < 36:
		var span: Vector2 = ranges[i % 3]
		if span.y <= span.x + 6.0:
			i += 1
			continue
		var x := 30.0 + _unit(i, 4) * (size.x - 60.0)
		var y := span.x + _unit(i, 8) * (span.y - span.x)
		var at := Vector2(x, y)
		if i % 4 == 0:
			var radius := 10.0 + _unit(i, 2) * 14.0
			var rock := ground.lightened(0.08 + _unit(i, 6) * 0.16)
			if band == 3:
				rock = Color("f7f9fc")
			ci.draw_circle(at, radius, rock.darkened(0.08))
			ci.draw_circle(at + Vector2(-radius * 0.2, -radius * 0.28), radius * 0.55, rock.lightened(0.12))
		else:
			_fern(ci, at, grass.lightened(_unit(i, 1) * 0.12))
		i += 1


func _fern(ci: CanvasItem, at: Vector2, ink: Color) -> void:
	ci.draw_line(at, at + Vector2(-7.0, -16.0), ink, 2.0)
	ci.draw_line(at, at + Vector2(0.0, -18.0), ink.lightened(0.08), 2.0)
	ci.draw_line(at, at + Vector2(7.0, -14.0), ink.darkened(0.08), 2.0)


func _unit(i: int, salt: int) -> float:
	return float((i * 97 + salt * 53) % 100) / 100.0


func _pine(ci: CanvasItem, at: Vector2, scale: float, leaf: Color) -> void:
	ci.draw_rect(Rect2(at.x - 4.0 * scale, at.y - 36.0 * scale, 8.0 * scale, 40.0 * scale), Color("2a2118"))
	ci.draw_colored_polygon(PackedVector2Array([
		at + Vector2(0, -92.0 * scale),
		at + Vector2(-28.0 * scale, -28.0 * scale),
		at + Vector2(28.0 * scale, -28.0 * scale),
	]), leaf)
	ci.draw_colored_polygon(PackedVector2Array([
		at + Vector2(0, -70.0 * scale),
		at + Vector2(-34.0 * scale, -8.0 * scale),
		at + Vector2(34.0 * scale, -8.0 * scale),
	]), leaf.darkened(0.08))


func _round_canopy(ci: CanvasItem, at: Vector2, leaf: Color) -> void:
	ci.draw_rect(Rect2(at.x - 5.0, at.y - 28.0, 10.0, 36.0), Color("5c3a28"))
	ci.draw_circle(at + Vector2(0, -48.0), 26.0, leaf)
	ci.draw_circle(at + Vector2(-16.0, -36.0), 16.0, leaf.lightened(0.08))


func _torii(ci: CanvasItem, base: Vector2, wood: Color, lit: bool, fire: Color) -> void:
	var roof := Color("7a241c")
	ci.draw_rect(Rect2(base.x + 8.0, base.y - 188.0, 18.0, 188.0), wood)
	ci.draw_rect(Rect2(base.x + 92.0, base.y - 188.0, 18.0, 188.0), wood.darkened(0.08))
	ci.draw_rect(Rect2(base.x + 4.0, base.y - 118.0, 110.0, 12.0), wood.lightened(0.06))
	ci.draw_rect(Rect2(base.x - 6.0, base.y - 146.0, 130.0, 14.0), roof.lightened(0.05))
	ci.draw_colored_polygon(PackedVector2Array([
		base + Vector2(-18.0, -148.0),
		base + Vector2(8.0, -168.0),
		base + Vector2(59.0, -198.0),
		base + Vector2(110.0, -168.0),
		base + Vector2(136.0, -148.0),
		base + Vector2(110.0, -156.0),
		base + Vector2(59.0, -182.0),
		base + Vector2(8.0, -156.0),
	]), roof)
	ci.draw_line(base + Vector2(17.0, -118.0), base + Vector2(101.0, -118.0), Color("e6d2a4"), 2.0)
	if lit:
		_lantern(ci, base + Vector2(17.0, -104.0), fire)
		_lantern(ci, base + Vector2(101.0, -104.0), fire)


func _lantern(ci: CanvasItem, at: Vector2, fire: Color) -> void:
	ci.draw_rect(Rect2(at.x - 1.0, at.y, 2.0, 16.0), Color("5c3a28"))
	ci.draw_circle(at + Vector2(0.0, 28.0), 16.0, Color(fire.r, fire.g, fire.b, 0.22))
	ci.draw_rect(Rect2(at.x - 7.0, at.y + 16.0, 14.0, 18.0), fire)
	ci.draw_rect(Rect2(at.x - 7.0, at.y + 16.0, 14.0, 4.0), fire.darkened(0.25))
	ci.draw_circle(at + Vector2(0.0, 25.0), 3.0, Color("fff1c4"))


func _tower(ci: CanvasItem, base: Vector2, stone: Color, glow: Color, fire: Color, lit: bool) -> void:
	ci.draw_rect(Rect2(base.x + 8.0, base.y - 248.0, 108.0, 248.0), stone)
	ci.draw_rect(Rect2(base.x, base.y - 258.0, 124.0, 16.0), stone.darkened(0.18))
	var course := 0
	while course < 9:
		var cy := base.y - 28.0 - float(course) * 22.0
		ci.draw_line(Vector2(base.x + 8.0, cy), Vector2(base.x + 116.0, cy), stone.lightened(0.1), 1.0)
		course += 1
	var merlon := 0
	while merlon < 5:
		ci.draw_rect(Rect2(base.x + 8.0 + float(merlon) * 24.0, base.y - 278.0, 14.0, 24.0), stone.lightened(0.05))
		merlon += 1
	var window := Rect2(base.x + 40.0, base.y - 176.0, 40.0, 52.0)
	ci.draw_rect(window.grow(4.0), stone.darkened(0.2))
	ci.draw_rect(window, glow)
	ci.draw_circle(window.get_center(), 28.0, Color(glow.r, glow.g, glow.b, 0.18))
	ci.draw_rect(Rect2(base.x + 44.0, base.y - 64.0, 32.0, 64.0), stone.darkened(0.4))
	ci.draw_colored_polygon(PackedVector2Array([
		base + Vector2(44.0, -64.0),
		base + Vector2(60.0, -84.0),
		base + Vector2(76.0, -64.0),
	]), stone.darkened(0.25))
	if lit:
		var flame := base + Vector2(112.0, -18.0)
		ci.draw_circle(flame, 26.0, Color(fire.r, fire.g * 0.35, 0.05, 0.28))
		ci.draw_colored_polygon(PackedVector2Array([
			flame + Vector2(-10.0, 8.0),
			flame + Vector2(-4.0, -22.0),
			flame + Vector2(2.0, -40.0),
			flame + Vector2(8.0, -18.0),
			flame + Vector2(12.0, 8.0),
		]), fire)
		ci.draw_colored_polygon(PackedVector2Array([
			flame + Vector2(-4.0, 4.0),
			flame + Vector2(1.0, -16.0),
			flame + Vector2(6.0, 4.0),
		]), Color("ffe08a"))


class BattlePlate:
	extends Node2D

	var level_no: int = 1

	func _ready() -> void:
		z_index = -10
		texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
		var view := get_viewport()
		if view != null and not view.size_changed.is_connected(queue_redraw):
			view.size_changed.connect(queue_redraw)

	func _draw() -> void:
		var host := get_parent()
		if host == null or not host.has_method("metrics"):
			return
		var info: Dictionary = host.call("metrics")
		host.call("_paint_field", self, info, level_no)


class BattleSpark:
	extends Node2D

	var band: int = 0
	var clock: float = 0.0

	func _ready() -> void:
		z_index = -9

	func _process(delta: float) -> void:
		clock += delta
		queue_redraw()

	func _draw() -> void:
		var host := get_parent()
		if host == null or not host.has_method("metrics"):
			return
		var info: Dictionary = host.call("metrics")
		host.call("_paint_motes", self, info, band, clock)


class Meadow:
	extends Node2D

	var diamonds: int = 0
	var company: Array = []
	var flies: Array = []
	var clock: float = 0.0

	func _ready() -> void:
		var rng := RandomNumberGenerator.new()
		rng.seed = 19
		for i in 46:
			flies.append({
				"x": rng.randf_range(0.02, 0.62),
				"y": rng.randf_range(0.22, 0.96),
				"p": rng.randf() * TAU,
				"s": rng.randf_range(0.55, 1.6),
				"r": rng.randf_range(1.6, 3.4),
			})

	func _process(delta: float) -> void:
		clock += delta
		queue_redraw()

	func _draw() -> void:
		var size := get_viewport_rect().size
		if size.x < 200.0:
			size = Vector2(1280, 720)
		var horizon := size.y * 0.50
		_paint_sky(size, horizon)
		_paint_stars(size, horizon)
		var moon := Vector2(size.x * 0.40, horizon * 0.24)
		_moon(moon, _sky(moon.y / horizon))
		_roll(size, horizon * 0.78, 36.0, 110.0, Color("6d92b8"), 0.4)
		_roll(size, horizon * 0.86, 28.0, 96.0, Color("5b82aa"), 1.7)
		_roll(size, horizon * 0.98, 22.0, 88.0, Color("4a7398"), 3.1)
		_roll(size, horizon + 18.0, 26.0, 120.0, Color("3e6d56"), 0.8)
		_roll(size, horizon + 46.0, 18.0, 130.0, Color("4e8a44"), 2.2)
		draw_rect(Rect2(0, horizon - 10.0, size.x, 36.0), Color(0.98, 0.74, 0.5, 0.16))
		_roll(size, horizon + 70.0, 16.0, 150.0, Color("3f7c38"), 1.1)
		_roll(size, size.y * 0.78, 12.0, 160.0, Color("2c642c"), 2.6)
		_roll(size, size.y * 0.92, 8.0, 140.0, Color("245828"), 0.3)
		var tuft := 0
		while tuft < 70:
			var tx := fmod(float(tuft) * 83.7, size.x * 0.64)
			var ty := horizon + 24.0 + fmod(float(tuft) * 53.0, size.y - horizon - 20.0)
			_tuft(Vector2(tx, ty), 1.0 + fmod(float(tuft), 3.0) * 0.25)
			tuft += 1
		var foot := Vector2(clampf(size.x * 0.20, 210.0, 290.0), size.y * 0.69)
		_round_tree(foot + Vector2(-188.0, 18.0))
		_cottage(foot)
		_fence(foot + Vector2(138.0, -8.0), Vector2(minf(size.x * 0.60, foot.x + 470.0), foot.y - 78.0))
		_sign(foot + Vector2(-96.0, 52.0))
		_plant(Vector2(36.0, size.y - 18.0), 1.15)
		_plant(Vector2(78.0, size.y - 8.0), 0.85)
		_plant(Vector2(foot.x - 150.0, size.y - 12.0), 0.7)
		_home_life(foot)
		var fly_i := 0
		while fly_i < flies.size():
			var raw: Variant = flies[fly_i]
			var spot: Dictionary = raw
			var wobble := sin(clock * float(spot["s"]) + float(spot["p"]))
			var px := float(spot["x"]) * size.x + wobble * 14.0
			var py := float(spot["y"]) * size.y + cos(clock * 0.7 * float(spot["s"]) + float(spot["p"])) * 9.0
			var glow := 0.35 + 0.65 * absf(sin(clock * 2.1 + float(spot["p"])))
			var rad := float(spot["r"])
			draw_circle(Vector2(px, py), rad * 3.4, Color(1.0, 0.88, 0.35, 0.14 * glow))
			draw_circle(Vector2(px, py), rad, Color(1.0, 0.96, 0.62, 0.92 * glow))
			fly_i += 1

	func _paint_sky(size: Vector2, horizon: float) -> void:
		var bands := 72
		for band in bands:
			var t := float(band) / float(bands - 1)
			var y := horizon * float(band) / float(bands)
			draw_rect(Rect2(0, y, size.x, horizon / float(bands) + 1.0), _sky(t))

	func _paint_stars(size: Vector2, horizon: float) -> void:
		var star_i := 0
		while star_i < 110:
			var sx := fmod(float(star_i) * 173.0 + 18.0, size.x)
			var sy := fmod(float(star_i) * 47.0, horizon * 0.78)
			var sr := 0.8 + fmod(float(star_i), 4.0) * 0.45
			var tw := 0.45 + 0.55 * absf(sin(clock * 1.3 + float(star_i)))
			draw_circle(Vector2(sx, sy), sr, Color(0.98, 0.96, 0.88, tw))
			if star_i % 11 == 0:
				draw_line(Vector2(sx - 4.0, sy), Vector2(sx + 4.0, sy), Color(1, 1, 0.9, tw * 0.7), 1.0)
				draw_line(Vector2(sx, sy - 4.0), Vector2(sx, sy + 4.0), Color(1, 1, 0.9, tw * 0.7), 1.0)
			star_i += 1

	func _sky(t: float) -> Color:
		var keys: Array[Color] = [
			Color("0c1844"),
			Color("1a3270"),
			Color("3d457f"),
			Color("7a4c78"),
			Color("e07a72"),
			Color("f0b06a"),
		]
		var u := clampf(t, 0.0, 1.0) * float(keys.size() - 1)
		var step := mini(int(u), keys.size() - 2)
		return keys[step].lerp(keys[step + 1], u - float(step))

	func _roll(size: Vector2, base_y: float, lift: float, radius: float, tint: Color, phase: float) -> void:
		var x := -radius * 0.4
		while x < size.x + radius:
			var wave := sin(x * 0.005 + phase) * lift + sin(x * 0.013 + phase * 1.7) * lift * 0.35
			draw_circle(Vector2(x, base_y + radius * 0.25 + wave), radius, tint)
			x += radius * 0.42

	func _moon(at: Vector2, cover: Color) -> void:
		draw_circle(at, 64.0, Color(1.0, 0.94, 0.72, 0.10))
		draw_circle(at, 26.0, Color("f8ecc0"))
		draw_circle(at + Vector2(-11.0, -3.0), 22.0, cover)

	func _tuft(at: Vector2, scale: float) -> void:
		draw_line(at, at + Vector2(-5.0 * scale, -13.0 * scale), Color("245c30"), 1.6)
		draw_line(at, at + Vector2(0.0, -16.0 * scale), Color("3d8a40"), 1.6)
		draw_line(at, at + Vector2(5.0 * scale, -11.0 * scale), Color("1d4e28"), 1.6)

	func _cottage(foot: Vector2) -> void:
		var pulse := 0.82 + 0.18 * sin(clock * 1.8)
		draw_circle(foot + Vector2(10.0, -90.0), 150.0, Color(1.0, 0.72, 0.32, 0.10 * pulse))
		draw_ellipse(foot + Vector2(4.0, 18.0), 132.0, 16.0, Color(0.05, 0.08, 0.04, 0.28))
		var wall := Rect2(foot.x - 116.0, foot.y - 150.0, 232.0, 150.0)
		draw_rect(wall, Color("f4e2c4"))
		draw_rect(Rect2(wall.position.x, wall.position.y, 18.0, wall.size.y), Color("e6d0aa"))
		var peak := Vector2(foot.x - 4.0, foot.y - 248.0)
		var eave_l := Vector2(foot.x - 142.0, foot.y - 142.0)
		var eave_r := Vector2(foot.x + 138.0, foot.y - 142.0)
		draw_colored_polygon(PackedVector2Array([eave_l, peak, eave_r]), Color("6a3c28"))
		var row := 0
		while row < 10:
			var t := float(row) / 10.0
			var y := lerpf(eave_l.y, peak.y, t)
			var lx := lerpf(eave_l.x, peak.x, t)
			var rx := lerpf(eave_r.x, peak.x, t)
			draw_line(Vector2(lx, y), Vector2(rx, y), Color("4a2818"), 2.0)
			var ticks := int((rx - lx) / 16.0)
			var tick := 0
			while tick < ticks:
				var x := lx + (rx - lx) * (float(tick) + 0.5) / float(maxi(ticks, 1))
				draw_line(Vector2(x, y), Vector2(x + 1.0, y + 8.0), Color("3a2014"), 1.4)
				tick += 1
			row += 1
		draw_line(eave_l, eave_r, Color("3e2416"), 6.0)
		_stones(Rect2(wall.position.x - 4.0, wall.end.y - 42.0, wall.size.x + 8.0, 46.0))
		draw_rect(Rect2(wall.position.x - 2.0, wall.position.y, 12.0, wall.size.y), Color("5a3824"))
		draw_rect(Rect2(wall.end.x - 10.0, wall.position.y, 12.0, wall.size.y), Color("5a3824"))
		draw_rect(Rect2(wall.position.x, wall.position.y + 4.0, wall.size.x, 8.0), Color("5a3824"))
		var chim := Vector2(foot.x - 78.0, foot.y - 214.0)
		_chimney(chim)
		_smoke(chim + Vector2(12.0, -8.0))
		_glow_window(foot + Vector2(-62.0, -108.0), 16.0, 20.0, pulse)
		_glow_window(foot + Vector2(-58.0, -48.0), 22.0, 26.0, pulse)
		var door := Rect2(foot.x + 28.0, foot.y - 92.0, 52.0, 92.0)
		draw_rect(door.grow(5.0), Color("4a2c1a"))
		draw_rect(door, Color("ffd36a"))
		draw_rect(Rect2(door.position.x, door.position.y, 16.0, door.size.y), Color("ffe7a0"))
		draw_colored_polygon(PackedVector2Array([
			Vector2(door.position.x, door.position.y + 6.0),
			Vector2(door.position.x + 18.0, door.position.y + 2.0),
			Vector2(door.position.x + 22.0, door.end.y),
			Vector2(door.position.x - 4.0, door.end.y),
		]), Color("6b4228"))
		draw_circle(door.position + Vector2(16.0, door.size.y * 0.55), 3.0, Color("e6c36a"))
		var pool := door.position + Vector2(door.size.x * 0.45, door.size.y + 18.0)
		draw_ellipse(pool, 78.0, 22.0, Color(1.0, 0.78, 0.36, 0.22 * pulse))
		draw_ellipse(pool + Vector2(6.0, 16.0), 46.0, 14.0, Color(1.0, 0.86, 0.5, 0.28 * pulse))
		_bush(foot + Vector2(-96.0, 6.0), 22.0)
		_bush(foot + Vector2(108.0, 8.0), 18.0)

	func _stones(rect: Rect2) -> void:
		draw_rect(rect, Color("6e6762"))
		var row := 0
		while row < 2:
			var x := rect.position.x + (8.0 if row == 1 else 0.0)
			var y := rect.position.y + float(row) * rect.size.y * 0.48
			var h := rect.size.y * 0.46
			while x < rect.end.x - 8.0:
				var w := 18.0 + fmod(x * 1.3 + float(row) * 9.0, 16.0)
				draw_rect(Rect2(x, y, w - 2.0, h - 2.0), Color("8d8680"))
				draw_rect(Rect2(x, y, w - 2.0, 3.0), Color("a39890"))
				x += w
			row += 1

	func _chimney(at: Vector2) -> void:
		draw_rect(Rect2(at.x, at.y, 26.0, 52.0), Color("7a736c"))
		draw_rect(Rect2(at.x - 3.0, at.y - 6.0, 32.0, 8.0), Color("5e5854"))
		var block := 0
		while block < 3:
			draw_line(Vector2(at.x, at.y + 12.0 + float(block) * 14.0), Vector2(at.x + 26.0, at.y + 12.0 + float(block) * 14.0), Color("5e5854"), 1.5)
			block += 1

	func _bush(at: Vector2, radius: float) -> void:
		draw_circle(at + Vector2(-radius * 0.4, 4.0), radius * 0.7, Color("24562c"))
		draw_circle(at + Vector2(radius * 0.35, 2.0), radius * 0.62, Color("2f6a34"))
		draw_circle(at + Vector2(0.0, -radius * 0.2), radius * 0.55, Color("3d7c40"))

	func _smoke(from: Vector2) -> void:
		var i := 0
		while i < 7:
			var age := fmod(clock * 0.28 + float(i) * 0.42, 2.8)
			var curl := sin(age * 1.6 + float(i)) * 16.0 - age * 6.0
			var puff := from + Vector2(curl, -age * 34.0)
			var alpha := clampf(0.38 - age * 0.12, 0.0, 0.38)
			draw_circle(puff, 6.0 + age * 7.0, Color(0.90, 0.92, 0.94, alpha))
			i += 1

	func _glow_window(at: Vector2, half_w: float, half_h: float, pulse: float) -> void:
		draw_circle(at, half_w * 2.4, Color(1.0, 0.72, 0.28, 0.16 * pulse))
		draw_rect(Rect2(at.x - half_w - 4.0, at.y - half_h - 4.0, (half_w + 4.0) * 2.0, (half_h + 4.0) * 2.0), Color("5a3824"))
		draw_rect(Rect2(at.x - half_w, at.y - half_h, half_w * 2.0, half_h * 2.0), Color("ffc14a"))
		draw_rect(Rect2(at.x - half_w, at.y - half_h, half_w * 0.8, half_h * 0.7), Color("ffe7a6"))
		draw_line(at + Vector2(0.0, -half_h), at + Vector2(0.0, half_h), Color("5a3824"), 3.0)
		draw_line(at + Vector2(-half_w, 0.0), at + Vector2(half_w, 0.0), Color("5a3824"), 3.0)

	func _round_tree(at: Vector2) -> void:
		draw_colored_polygon(PackedVector2Array([
			at + Vector2(-12.0, 10.0),
			at + Vector2(-22.0, -78.0),
			at + Vector2(-4.0, -110.0),
			at + Vector2(10.0, -86.0),
			at + Vector2(16.0, 10.0),
		]), Color("4a301c"))
		draw_line(at + Vector2(-10.0, -72.0), at + Vector2(-58.0, -118.0), Color("3e2818"), 6.0)
		draw_line(at + Vector2(2.0, -90.0), at + Vector2(48.0, -132.0), Color("3e2818"), 5.0)
		draw_circle(at + Vector2(-6.0, -150.0), 78.0, Color(0.08, 0.22, 0.1, 0.35))
		var puffs: Array[Vector2] = [
			Vector2(-6.0, -158.0), Vector2(-54.0, -132.0), Vector2(36.0, -140.0),
			Vector2(-78.0, -96.0), Vector2(62.0, -104.0), Vector2(-24.0, -114.0),
			Vector2(10.0, -184.0), Vector2(-40.0, -170.0), Vector2(44.0, -168.0),
			Vector2(-16.0, -138.0), Vector2(18.0, -112.0),
		]
		var radii: Array[float] = [58.0, 44.0, 40.0, 34.0, 32.0, 36.0, 30.0, 28.0, 24.0, 22.0, 20.0]
		var greens: Array[Color] = [
			Color("1a4626"), Color("245c30"), Color("2e6c38"), Color("163e22"),
			Color("3a7c40"), Color("286432"), Color("4a8a48"), Color("1e522c"),
			Color("5a9a52"), Color("2a6234"), Color("34743c"),
		]
		var puff_i := 0
		while puff_i < puffs.size():
			draw_circle(at + puffs[puff_i], radii[puff_i], greens[puff_i])
			draw_circle(at + puffs[puff_i] + Vector2(-6.0, -8.0), radii[puff_i] * 0.35, Color(0.55, 0.75, 0.4, 0.28))
			puff_i += 1

	func _fence(a: Vector2, b: Vector2) -> void:
		var posts := 6
		for i in posts:
			var t := float(i) / float(posts - 1)
			var p := a.lerp(b, t)
			var h := lerpf(46.0, 30.0, t)
			draw_rect(Rect2(p.x - 4.0, p.y - h, 8.0, h + 6.0), Color("6b4a30"))
			draw_rect(Rect2(p.x - 5.0, p.y - h - 3.0, 10.0, 5.0), Color("8a6240"))
		draw_line(a + Vector2(0.0, -34.0), b + Vector2(0.0, -24.0), Color("7a5536"), 4.0)
		draw_line(a + Vector2(0.0, -16.0), b + Vector2(0.0, -10.0), Color("6b4a30"), 4.0)

	func _plant(at: Vector2, scale: float) -> void:
		draw_line(at, at + Vector2(-8.0 * scale, -28.0 * scale), Color("1d4a28"), 2.0)
		draw_line(at, at + Vector2(2.0 * scale, -34.0 * scale), Color("245c30"), 2.0)
		draw_line(at, at + Vector2(12.0 * scale, -24.0 * scale), Color("1a4022"), 2.0)
		draw_colored_polygon(PackedVector2Array([
			at + Vector2(-16.0 * scale, -18.0 * scale),
			at + Vector2(-4.0 * scale, -30.0 * scale),
			at + Vector2(2.0 * scale, -16.0 * scale),
		]), Color("2f6a34"))
		draw_colored_polygon(PackedVector2Array([
			at + Vector2(4.0 * scale, -16.0 * scale),
			at + Vector2(16.0 * scale, -32.0 * scale),
			at + Vector2(18.0 * scale, -12.0 * scale),
		]), Color("3d7c40"))

	func _sign(at: Vector2) -> void:
		var font := Tr.font()
		var caption := str(diamonds)
		var text_w := 64.0
		if font != null:
			text_w = font.get_string_size(caption, HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x
		var board_w := maxf(108.0, text_w + 48.0)
		var board := Rect2(at.x - board_w * 0.5, at.y - 62.0, board_w, 38.0)
		draw_rect(Rect2(board.position.x + 14.0, board.end.y - 4.0, 8.0, 58.0), Color("5c3a24"))
		draw_rect(Rect2(board.end.x - 22.0, board.end.y - 4.0, 8.0, 58.0), Color("5c3a24"))
		draw_rect(board.grow(3.0), Color("6b4424"))
		draw_rect(board, Color("e0b06a"))
		draw_rect(Rect2(board.position.x + 3.0, board.position.y + 3.0, board.size.x - 6.0, board.size.y - 6.0), Color("c4924e"))
		var gem := board.position + Vector2(18.0, 19.0)
		draw_colored_polygon(PackedVector2Array([
			gem + Vector2(0.0, -8.0),
			gem + Vector2(7.0, 0.0),
			gem + Vector2(0.0, 8.0),
			gem + Vector2(-7.0, 0.0),
		]), Color("f6d76a"))
		if font != null:
			draw_string(font, board.position + Vector2(32.0, 25.0), caption, HORIZONTAL_ALIGNMENT_LEFT, board.size.x - 40.0, 18, Color("3a2414"))

	func _home_life(foot: Vector2) -> void:
		if company.is_empty():
			return
		var view := get_viewport_rect().size
		if view.x < 200.0:
			view = Vector2(1280, 720)
		var right := view.x - 560.0
		var tree := foot + Vector2(-188.0, 18.0)
		var fire := Vector2(foot.x + 284.0, view.y * 0.86)
		if fire.x > right - 180.0:
			fire.x = right - 180.0
		_campfire(fire)
		if _home_has("archer") and _home_has("lancer"):
			_villager("archer", Vector2(minf(foot.x + 284.0, right - 150.0), view.y * 0.52), 1.0, 1.1, "talk")
			_villager("lancer", Vector2(right - 8.0, view.y * 0.56), -1.0, 1.1, "talk")
		elif _home_has("archer"):
			_villager("archer", Vector2(lerpf(foot.x + 220.0, right, 0.55), view.y * 0.54), -1.0, 1.15, "talk")
		elif _home_has("lancer"):
			_villager("lancer", Vector2(lerpf(foot.x + 220.0, right, 0.55), view.y * 0.56), 1.0, 1.15, "talk")
		if _home_has("shield"):
			_villager("shield", Vector2(minf(foot.x + 174.0, right - 220.0), view.y * 0.60), 1.0, 1.15, "sit")
		if _home_has("horse"):
			_villager("horse", Vector2(minf(foot.x + 324.0, right - 110.0), view.y * 0.64), -1.0, 1.05, "graze")
		if _home_has("assassin"):
			_villager("assassin", tree + Vector2(-15.0, -61.0), 1.0, 1.1, "sleep")
		if _home_has("suicide"):
			_villager("suicide", tree + Vector2(22.0, -60.0), -1.0, 1.05, "sleep")
		if _home_has("berserker"):
			_villager("berserker", Vector2(foot.x + 224.0, view.y * 0.77), 1.0, 1.3, "sit")
		if _home_has("sword"):
			_villager("sword", foot + Vector2(104.0, 128.0), 1.0, 1.15, "clean")
		if _home_has("heal"):
			_villager("heal", Vector2(right - 40.0, view.y * 0.83), -1.0, 1.15, "sit")
		if _home_has("saber"):
			_villager("saber", Vector2(foot.x + 34.0, view.y - 48.0), 1.0, 1.15, "clean")
		if _home_has("hero"):
			_villager("hero", Vector2(foot.x + 234.0, view.y - 56.0), 1.0, 1.35, "sit")
		if _home_has("level"):
			_villager("level", Vector2(right - 80.0, view.y - 48.0), -1.0, 1.1, "read")

	func _home_has(kind: String) -> bool:
		return company.has(kind)

	func _campfire(at: Vector2) -> void:
		var flick := 0.82 + 0.18 * sin(clock * 7.0)
		draw_ellipse(at + Vector2(0.0, 10.0), 34.0, 9.0, Color(0, 0, 0, 0.28))
		draw_line(at + Vector2(-18.0, 6.0), at + Vector2(16.0, 2.0), Color("4a2e1c"), 5.0)
		draw_line(at + Vector2(-14.0, 1.0), at + Vector2(18.0, 7.0), Color("6b4428"), 5.0)
		draw_circle(at + Vector2(0.0, -6.0), 16.0 * flick, Color(1.0, 0.42, 0.12, 0.28))
		draw_colored_polygon(PackedVector2Array([
			at + Vector2(-8.0, 4.0),
			at + Vector2(8.0, 4.0),
			at + Vector2(0.0, -22.0 * flick),
		]), Color("f08a2a"))
		draw_colored_polygon(PackedVector2Array([
			at + Vector2(-4.0, 2.0),
			at + Vector2(4.0, 2.0),
			at + Vector2(0.0, -14.0 * flick),
		]), Color("ffe08a"))

	func _villager(kind: String, at: Vector2, face: float, zoom: float, job: String) -> void:
		var look: Dictionary = PainterScript.look(kind)
		var weapon := str(look.get("weapon", "katana"))
		var phase := "idle"
		var beat := 0
		var along := 0.0
		var rot := 0.0
		if job == "clean":
			phase = "act"
			beat = PainterScript.contact_beat(weapon)
			along = 0.28 + 0.28 * absf(sin(clock * 1.3 + face))
		elif job == "read" or job == "talk":
			phase = "model"
		elif job == "sleep":
			phase = "idle"
			rot = 1.2 * face
		draw_set_transform(at, rot, Vector2(face * zoom, zoom))
		PainterScript.paint_local(self, look, {
			"phase": phase,
			"t": along,
			"clock": clock,
			"flash": 0.0,
			"beat": beat,
		})
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		if job == "sleep":
			var font := ThemeDB.fallback_font
			var drift := sin(clock * 1.6) * 4.0
			var z_side := -28.0 if face > 0.0 else 28.0
			draw_string(font, at + Vector2(z_side, -22.0 + drift), "z", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color(0.96, 0.95, 0.88, 0.75))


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


# The start screen's fight. These stances exist only here.
class GatePoster:
	extends Node2D

	func _draw() -> void:
		var size := get_viewport_rect().size
		if size.x < 200.0:
			size = Vector2(1280, 720)
		var horizon := size.y * 0.46
		var band := 0
		while band < 16:
			var t := float(band) / 15.0
			var y := horizon * float(band) / 15.0
			draw_rect(Rect2(0, y, size.x, horizon / 15.0 + 1.0), Color("0c1844").lerp(Color("c45a48"), t))
			band += 1
		draw_rect(Rect2(0, horizon, size.x, size.y - horizon), Color("243628"))
		draw_rect(Rect2(0, horizon, size.x, 18), Color("3d5a32"))
		draw_circle(Vector2(size.x * 0.12, size.y * 0.10), size.y * 0.055, Color(0.96, 0.94, 0.88, 0.92))
		draw_circle(Vector2(size.x * 0.135, size.y * 0.085), size.y * 0.042, Color("1a2748"))
		var cast: Array = [
			["archer", 0.12, 0.74, 3.7, 1.0],
			["firebow", 0.86, 0.70, 3.7, -1.0],
			["saber", 0.30, 0.82, 4.3, 1.0],
			["viper", 0.70, 0.76, 4.1, -1.0],
			["hero", 0.42, 0.88, 4.7, 1.0],
			["shell", 0.58, 0.88, 4.6, -1.0],
		]
		for item in cast:
			var row: Array = item
			var zoom := size.y / 720.0 * float(row[3])
			var face := float(row[4])
			draw_set_transform(Vector2(size.x * float(row[1]), size.y * float(row[2])), 0.0, Vector2(zoom * face, zoom))
			PainterScript.paint_gate(self, str(row[0]))
			draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
