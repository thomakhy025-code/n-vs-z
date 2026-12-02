extends Control

# One loading page for every fight. Show it, prepare pictures, sounds, and
# VFX across frames, then open the fight. A later mode calls load_fight
# in main with the squads that will actually appear.

const UiSkin = preload("res://scripts/ui_skin.gd")
const Painter = preload("res://scripts/painter.gd")
const FrameBake = preload("res://scripts/frame_bake.gd")
const Stamp = preload("res://scripts/stamp_bake.gd")
const SkillWarmScript = preload("res://scripts/skill_warm.gd")

const BAR_W := 720.0

var then: Callable = Callable()
var jobs: Array = []
var job_at: int = 0
var units_done: int = 0
var units_total: int = 1
var phase: String = "work"
var armed: bool = false
var opened: bool = false
var hold_full: bool = false
var warm_done: bool = false
var warm_mark: int = 0
var warmer: Node = null
var sheet_key: String = ""
var sheet_frames: int = 0
var ring_frames: int = 0
var fill: ColorRect = null
var count_label: Label = null


func open(squads: Array, next: Callable) -> void:
	then = next
	process_mode = Node.PROCESS_MODE_ALWAYS
	mouse_filter = Control.MOUSE_FILTER_STOP
	# A full-rect preset applied after this node enters the tree keeps the
	# empty rect (negative offsets). Size it from the parent instead.
	if size.x < 8.0:
		var parent_control := get_parent() as Control
		var parent_size := Vector2(1280.0, 720.0)
		if parent_control != null and parent_control.size.x > 8.0:
			parent_size = parent_control.size
		layout_mode = 0
		position = Vector2.ZERO
		size = parent_size
	_build_ui()
	_queue(squads)


func warm_finished() -> void:
	warm_done = true


func _process(_delta: float) -> void:
	if opened:
		return
	if not armed:
		armed = true
		_paint()
		return
	if phase == "warm":
		_poll_warm()
		return
	if phase == "sheet":
		_poll_sheet()
		return
	if phase == "ring":
		_poll_ring()
		return
	if job_at >= jobs.size():
		if not hold_full:
			hold_full = true
			_paint()
			return
		_finish_open()
		return
	_begin_job()


func _build_ui() -> void:
	var poster := SoldierPoster.new()
	poster.mouse_filter = Control.MOUSE_FILTER_IGNORE
	poster.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(poster)
	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(center)
	var plate := PanelContainer.new()
	plate.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var shade := StyleBoxFlat.new()
	shade.bg_color = Color(0.07, 0.06, 0.05, 0.78)
	shade.set_corner_radius_all(18)
	shade.content_margin_left = 28
	shade.content_margin_right = 28
	shade.content_margin_top = 18
	shade.content_margin_bottom = 18
	plate.add_theme_stylebox_override("panel", shade)
	center.add_child(plate)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 18)
	box.custom_minimum_size = Vector2(BAR_W, 168)
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	plate.add_child(box)
	var title := UiSkin.label("Loading", 42, Color("f3e6c8"))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(title)
	var track := ColorRect.new()
	track.custom_minimum_size = Vector2(BAR_W, 28)
	track.color = Color("2a241c")
	track.clip_contents = true
	track.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(track)
	fill = ColorRect.new()
	fill.color = Color("e6c36a")
	fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	fill.size = Vector2(0, 28)
	track.add_child(fill)
	count_label = UiSkin.label("", 22, Color("f3e6c8"))
	count_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	count_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(count_label)


func _queue(squads: Array) -> void:
	jobs.append("stamps")
	jobs.append("warm")
	jobs.append("ring")
	var looks: Array = _looks_for(squads)
	for item in looks:
		jobs.append(item)
	var calls: PackedStringArray = _calls_for(squads)
	var call_i := 0
	while call_i < calls.size():
		jobs.append("wav:" + calls[call_i])
		call_i += 1
	units_total = jobs.size() + 2
	if units_total < 1:
		units_total = 1


func _begin_job() -> void:
	var job: Variant = jobs[job_at]
	job_at += 1
	if job is String:
		var job_name := str(job)
		if job_name == "stamps":
			Stamp.ensure()
			Stamp.glow_material()
			units_done += 1
			_paint()
			return
		if job_name == "warm":
			phase = "warm"
			warm_done = false
			warm_mark = 0
			warmer = SkillWarmScript.new()
			warmer.name = "SkillWarm"
			add_child(warmer)
			return
		if job_name == "ring":
			phase = "ring"
			ring_frames = 0
			FrameBake.warm_ring(self)
			return
		if job_name.begins_with("wav:"):
			var wav_id := job_name.substr(4)
			Sfx.preload_ids(PackedStringArray([wav_id]))
			units_done += 1
			_paint()
			return
	if job is Dictionary:
		var row: Dictionary = job
		_begin_sheet(row)
		return
	units_done += 1
	_paint()


func _begin_sheet(row: Dictionary) -> void:
	sheet_key = str(row.get("key", ""))
	sheet_frames = 0
	var look: Dictionary = {}
	var look_raw: Variant = row.get("look", {})
	if look_raw is Dictionary:
		look = look_raw
	if sheet_key == "" or FrameBake.has_sheet(sheet_key):
		units_done += 1
		_paint()
		return
	phase = "sheet"
	FrameBake.request(self, sheet_key, look, 0)


func _poll_warm() -> void:
	var mark := 0
	if warmer != null and is_instance_valid(warmer):
		mark = int(warmer.get("mark"))
	if mark > warm_mark and not warm_done:
		warm_mark = mark
		_paint()
	if not warm_done:
		return
	phase = "work"
	units_done += 3
	warm_mark = 0
	_paint()


func _poll_ring() -> void:
	ring_frames += 1
	if _ring_alive() and ring_frames < 40:
		return
	phase = "work"
	ring_frames = 0
	units_done += 1
	_paint()


func _poll_sheet() -> void:
	sheet_frames += 1
	if sheet_key != "" and not FrameBake.has_sheet(sheet_key) and sheet_frames < 45:
		return
	phase = "work"
	sheet_key = ""
	sheet_frames = 0
	units_done += 1
	_paint()


func _ring_alive() -> bool:
	var tree := get_tree()
	if tree == null:
		return false
	for child in tree.root.get_children():
		if str(child.get("kind")) == "ring":
			return true
	return false


func _paint() -> void:
	var shown := units_done
	if phase == "warm":
		shown += warm_mark
	if shown > units_total:
		shown = units_total
	if count_label != null:
		count_label.text = "%d / %d" % [shown, units_total]
	if fill == null:
		return
	var ratio := 0.0
	if units_total > 0:
		ratio = float(shown) / float(units_total)
	fill.size = Vector2(BAR_W * ratio, 28.0)


func _finish_open() -> void:
	if opened:
		return
	opened = true
	set_process(false)
	Sfx.stop_preload()
	var next := then
	then = Callable()
	visible = false
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	var host := get_parent()
	if host != null:
		host.remove_child(self)
	queue_free()
	if next.is_valid():
		next.call()


func _looks_for(squads: Array) -> Array:
	var out: Array = []
	var seen: Dictionary = {}
	if squads.is_empty():
		_add_kind(out, seen, "hero", {"session": true})
		return out
	for raw in squads:
		if not (raw is Dictionary):
			continue
		var squad: Dictionary = raw
		_add_kind(out, seen, "hero", squad)
		var id_raw: Variant = squad.get("ids", [])
		if not (id_raw is Array):
			continue
		var ids: Array = id_raw
		for id_item in ids:
			_add_kind(out, seen, str(id_item), squad)
	return out


func _add_kind(out: Array, seen: Dictionary, kind: String, squad: Dictionary) -> void:
	if kind == "":
		return
	var worn: Dictionary = _resolve_look(kind, squad)
	_push_look(out, seen, worn)
	var plain: Dictionary = Painter.look_as(kind, false, false, "")
	var worn_key := FrameBake.make_key(worn, 0)
	var plain_key := FrameBake.make_key(plain, 0)
	if worn_key != plain_key:
		_push_look(out, seen, plain)
	if kind != "hero":
		return
	var bow: Dictionary = worn.duplicate()
	bow["weapon"] = "bow"
	_push_look(out, seen, bow)
	if worn_key == plain_key:
		return
	var plain_bow: Dictionary = plain.duplicate()
	plain_bow["weapon"] = "bow"
	_push_look(out, seen, plain_bow)


func _push_look(out: Array, seen: Dictionary, look: Dictionary) -> void:
	var key := FrameBake.make_key(look, 0)
	if key == "" or seen.has(key):
		return
	seen[key] = true
	out.append({"key": key, "look": look})


func _resolve_look(kind: String, squad: Dictionary) -> Dictionary:
	if bool(squad.get("session", false)):
		return Painter.look(kind)
	var pack: Dictionary = {}
	var raw: Variant = squad.get("pack", {})
	if raw is Dictionary:
		pack = raw
	return _pack_look(kind, pack)


func _pack_look(kind: String, pack: Dictionary) -> Dictionary:
	var sheet_raw: Variant = pack.get("sheets", [])
	var sheets: Array = []
	if sheet_raw is Array:
		sheets = sheet_raw
	var sheet := false
	var dress := ""
	for item in sheets:
		var skin_name := str(item)
		var night_who := Painter.night_kind(skin_name)
		if skin_name == "hero_nc":
			night_who = "hero"
		if night_who == kind:
			dress = "night"
		elif dress == "night":
			continue
		elif skin_name == kind:
			sheet = true
		elif skin_name == "hero_school" and kind == "hero":
			dress = "school"
		elif skin_name.ends_with("_u") and skin_name.substr(0, skin_name.length() - 2) == kind:
			dress = "school"
	if dress != "":
		sheet = false
	return Painter.look_as(kind, sheet, false, dress)


func _calls_for(squads: Array) -> PackedStringArray:
	var out := PackedStringArray()
	var seen: Dictionary = {}
	_add_call(out, seen, "hero")
	for raw in squads:
		if not (raw is Dictionary):
			continue
		var squad: Dictionary = raw
		var id_raw: Variant = squad.get("ids", [])
		if not (id_raw is Array):
			continue
		var ids: Array = id_raw
		for id_item in ids:
			_add_call(out, seen, str(id_item))
	return out


func _add_call(out: PackedStringArray, seen: Dictionary, kind: String) -> void:
	if kind == "":
		return
	var wav_id := Painter.call_id(kind)
	if wav_id == "" or seen.has(wav_id):
		return
	seen[wav_id] = true
	out.append(wav_id)


class SoldierPoster:
	extends Control

	var clock: float = 0.0

	func _process(delta: float) -> void:
		clock += delta
		queue_redraw()

	func _draw() -> void:
		if size.x < 8.0:
			return
		draw_rect(Rect2(Vector2.ZERO, size), Color("141820"))
		var horizon := size.y * 0.42
		var band := 0
		while band < 24:
			var t := float(band) / 23.0
			var y := horizon * float(band) / 23.0
			var ink := Color("0c1844").lerp(Color("c46a62"), t)
			draw_rect(Rect2(0, y, size.x, horizon / 23.0 + 1.0), ink)
			band += 1
		draw_rect(Rect2(0, horizon, size.x, size.y - horizon), Color("2a3a28"))
		draw_rect(Rect2(0, size.y * 0.72, size.x, size.y), Color("243228"))
		var line: Array = ["ward", "knives", "javelin", "firebow", "fan", "drum", "crow"]
		var jobs: Array = ["brace", "lunge", "ready", "aim", "open", "beat", "hover"]
		var i := 0
		while i < line.size():
			var kind := str(line[i])
			var x := size.x * (0.08 + 0.84 * float(i) / 6.0)
			var y := size.y * 0.78
			var zoom := clampf(size.y / 280.0, 1.6, 2.8)
			if kind == "crow":
				y = size.y * 0.70
				zoom *= 0.9
			_soldier(kind, Vector2(x, y), 1.0 if i < 4 else -1.0, zoom, str(jobs[i]))
			i += 1

	func _soldier(kind: String, at: Vector2, face: float, zoom: float, job: String) -> void:
		var look: Dictionary = Painter.look(kind)
		var weapon := str(look.get("weapon", "spear"))
		var phase := "act"
		var beat := Painter.contact_beat(weapon)
		var along := 0.55
		var spin := clock
		if job == "brace":
			along = 0.72
		elif job == "lunge":
			along = 0.38 + 0.2 * absf(sin(clock * 1.6))
		elif job == "ready":
			phase = "model"
			beat = 0
			along = 0.0
		elif job == "aim":
			beat = 3
			along = 0.42
		elif job == "open":
			along = 0.82
		elif job == "beat":
			along = 0.25 + 0.35 * absf(sin(clock * 2.4))
		elif job == "hover":
			phase = "idle"
			beat = 0
			along = 0.0
			spin = clock * 2.2
		draw_set_transform(at, 0.0, Vector2(face * zoom, zoom))
		Painter.paint_local(self, look, {
			"phase": phase,
			"t": along,
			"clock": spin,
			"flash": 0.0,
			"beat": beat,
		})
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
