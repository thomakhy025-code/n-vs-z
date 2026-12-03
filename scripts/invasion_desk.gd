extends Control

# The attacker assigns unlocked units to three roads for five waves, out of battle.

signal saved(waves_text: String, gems_text: String, skills_text: String)

const Invasion = preload("res://scripts/invasion.gd")
const UiSkin = preload("res://scripts/ui_skin.gd")

var roster: Array = []
var waves: Array = []
var gems: Array = []
var skills: Array = []
var wave_at: int = 0
var lane_at: int = 0
var note: Label = null
var budget_label: Label = null
var wave_buttons: Array = []
var lane_host: HBoxContainer = null
var unit_host: VBoxContainer = null
var gem_host: VBoxContainer = null
var skill_host: VBoxContainer = null
var sheet: String = "place"
var sheet_buttons: Array = []
var hint_label: Label = null
var place_box: VBoxContainer = null
var gem_box: VBoxContainer = null
var skill_box: VBoxContainer = null
var chip_host: HBoxContainer = null
var unit_scroll: ScrollContainer = null
var formation: Formation = null


func open(ids: Array, plan: Dictionary) -> void:
	roster = ids.duplicate()
	var fresh: Dictionary = Invasion.empty_plan()
	var wave_raw: Variant = plan.get("waves", fresh["waves"])
	if wave_raw is Array:
		waves = wave_raw
	else:
		waves = fresh["waves"]
	gems = _copy_list(plan.get("gems", []))
	skills = _copy_list(plan.get("skills", []))
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	size_flags_horizontal = Control.SIZE_EXPAND_FILL
	size_flags_vertical = Control.SIZE_EXPAND_FILL
	_build()
	_rebuild()


func _build() -> void:
	var outer := VBoxContainer.new()
	outer.set_anchors_preset(Control.PRESET_FULL_RECT)
	outer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	outer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	outer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	outer.add_theme_constant_override("separation", 6)
	add_child(outer)
	hint_label = UiSkin.label("", 16, Color("3a2a22"))
	hint_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	outer.add_child(hint_label)
	var wave_row := HBoxContainer.new()
	wave_row.alignment = BoxContainer.ALIGNMENT_CENTER
	wave_row.add_theme_constant_override("separation", 8)
	wave_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	outer.add_child(wave_row)
	var wave_i := 0
	while wave_i < 5:
		var wave_btn := _button("Wave %d" % (wave_i + 1), Color("f6c445"), 0.0)
		wave_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		wave_btn.custom_minimum_size = Vector2(0, 46)
		wave_btn.pressed.connect(_pick_wave.bind(wave_i))
		wave_row.add_child(wave_btn)
		wave_buttons.append(wave_btn)
		wave_i += 1
	var sheet_row := HBoxContainer.new()
	sheet_row.alignment = BoxContainer.ALIGNMENT_CENTER
	sheet_row.add_theme_constant_override("separation", 8)
	sheet_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	outer.add_child(sheet_row)
	_add_sheet(sheet_row, "Place", "place")
	_add_sheet(sheet_row, "Diamonds", "gems")
	_add_sheet(sheet_row, "Skills", "skills")
	budget_label = UiSkin.label("", 18, Color("1c140e"))
	budget_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	budget_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	outer.add_child(budget_label)
	place_box = _sheet_box()
	gem_box = _sheet_box()
	skill_box = _sheet_box()
	outer.add_child(place_box)
	outer.add_child(gem_box)
	outer.add_child(skill_box)
	lane_host = HBoxContainer.new()
	lane_host.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	lane_host.add_theme_constant_override("separation", 8)
	lane_host.mouse_filter = Control.MOUSE_FILTER_IGNORE
	place_box.add_child(lane_host)
	unit_scroll = ScrollContainer.new()
	unit_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	unit_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	unit_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	unit_scroll.mouse_filter = Control.MOUSE_FILTER_STOP
	unit_scroll.custom_minimum_size = Vector2(0, 168)
	place_box.add_child(unit_scroll)
	unit_host = VBoxContainer.new()
	unit_host.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	unit_host.mouse_filter = Control.MOUSE_FILTER_IGNORE
	unit_host.add_theme_constant_override("separation", 6)
	unit_scroll.add_child(unit_host)
	var chip_scroll := ScrollContainer.new()
	chip_scroll.custom_minimum_size = Vector2(0, 54)
	chip_scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	chip_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
	chip_scroll.mouse_filter = Control.MOUSE_FILTER_STOP
	place_box.add_child(chip_scroll)
	chip_host = HBoxContainer.new()
	chip_host.add_theme_constant_override("separation", 6)
	chip_host.mouse_filter = Control.MOUSE_FILTER_IGNORE
	chip_scroll.add_child(chip_host)
	formation = Formation.new()
	place_box.add_child(formation)
	gem_box.add_child(_wrapped_hint("Up to 10. Each character in the last wave can take one diamond."))
	var gem_scroll := _expand_scroll()
	gem_box.add_child(gem_scroll)
	gem_host = VBoxContainer.new()
	gem_host.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	gem_host.mouse_filter = Control.MOUSE_FILTER_IGNORE
	gem_host.add_theme_constant_override("separation", 6)
	gem_scroll.add_child(gem_host)
	skill_box.add_child(_wrapped_hint("The same skill can be listed more than once."))
	var skill_scroll := _expand_scroll()
	skill_box.add_child(skill_scroll)
	skill_host = VBoxContainer.new()
	skill_host.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	skill_host.mouse_filter = Control.MOUSE_FILTER_IGNORE
	skill_host.add_theme_constant_override("separation", 6)
	skill_scroll.add_child(skill_host)
	note = UiSkin.label("", 16, Color("6b3a32"))
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note.mouse_filter = Control.MOUSE_FILTER_IGNORE
	outer.add_child(note)


func request_save() -> void:
	_save_plan()


func _rebuild() -> void:
	var kept := 0
	if unit_scroll != null:
		kept = unit_scroll.scroll_vertical
	_prune_gems()
	_paint_waves()
	_paint_sheets()
	_paint_budget()
	_show_sheet()
	_clear_box(lane_host)
	_clear_box(chip_host)
	_clear_box(unit_host)
	_clear_box(gem_host)
	_clear_box(skill_host)
	_paint_roads()
	_paint_chips()
	_paint_units(unit_host, "place")
	_paint_listed(gem_host, gems, true)
	_paint_units(gem_host, "gem")
	if formation != null:
		formation.waves = waves
		formation.lane_at = lane_at
		formation.queue_redraw()
	_paint_listed(skill_host, skills, false)
	_paint_skill_add(skill_host)
	if unit_scroll != null:
		unit_scroll.scroll_vertical = kept


func _add_sheet(row: HBoxContainer, label: String, id: String) -> void:
	var button := _button(label, Color("e6c36a"), 0.0)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.custom_minimum_size = Vector2(0, 44)
	button.pressed.connect(_pick_sheet.bind(id))
	row.add_child(button)
	sheet_buttons.append(button)
	button.set_meta("sheet", id)


func _sheet_box() -> VBoxContainer:
	var box := VBoxContainer.new()
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	box.size_flags_vertical = Control.SIZE_EXPAND_FILL
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_theme_constant_override("separation", 6)
	return box


func _expand_scroll() -> ScrollContainer:
	var scroll := ScrollContainer.new()
	scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.mouse_filter = Control.MOUSE_FILTER_STOP
	return scroll


func _wrapped_hint(text: String) -> Label:
	var label := UiSkin.label(text, 15, Color("6b3a32"))
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return label


func _pick_sheet(id: String) -> void:
	Sfx.play("click", 1.0, -6.0)
	sheet = id
	_rebuild()


func _paint_sheets() -> void:
	var i := 0
	while i < sheet_buttons.size():
		var button: Button = sheet_buttons[i]
		var on := str(button.get_meta("sheet", "")) == sheet
		var color := Color("c44536") if on else Color("e6c36a")
		var lum := color.r * 0.3 + color.g * 0.59 + color.b * 0.11
		UiSkin.apply(button, color, 16, Color("1c140e") if lum > 0.62 else Color("f3e6c8"))
		i += 1
	if hint_label == null:
		return
	if sheet == "gems":
		hint_label.text = Tr.t("Up to 10. Each character in the last wave can take one diamond.")
	elif sheet == "skills":
		hint_label.text = Tr.t("The same skill can be listed more than once.")
	else:
		hint_label.text = Tr.t("Adding to %s." % Invasion.lane_name(lane_at))


func _show_sheet() -> void:
	_fit_sheet(place_box, sheet == "place")
	_fit_sheet(gem_box, sheet == "gems")
	_fit_sheet(skill_box, sheet == "skills")
	if budget_label != null:
		budget_label.visible = sheet == "place"


func _fit_sheet(box: VBoxContainer, on: bool) -> void:
	if box == null:
		return
	box.visible = on
	if on:
		box.size_flags_vertical = Control.SIZE_EXPAND_FILL
	else:
		box.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		box.custom_minimum_size.y = 0


func _paint_waves() -> void:
	var wave_i := 0
	while wave_i < wave_buttons.size():
		var button: Button = wave_buttons[wave_i]
		var on := wave_i == wave_at
		var color := Color("c44536") if on else Color("e6c36a")
		var lum := color.r * 0.3 + color.g * 0.59 + color.b * 0.11
		UiSkin.apply(button, color, 16, Color("1c140e") if lum > 0.62 else Color("f3e6c8"))
		wave_i += 1


func _paint_budget() -> void:
	if budget_label == null:
		return
	var spent := Invasion.wave_cost(_current_wave())
	budget_label.text = Tr.t("Budget %d / %d" % [spent, Invasion.budget_at(wave_at)])


func _paint_roads() -> void:
	var lane_i := 0
	while lane_i < 3:
		var on := lane_i == lane_at
		var header := _button(Invasion.lane_name(lane_i), Color("f6c445") if on else Color("a9b8c9"), 0.0)
		header.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		header.custom_minimum_size = Vector2(0, 48)
		header.pressed.connect(_pick_lane.bind(lane_i))
		lane_host.add_child(header)
		lane_i += 1


func _paint_chips() -> void:
	var wave: Array = _current_wave()
	var lane: Array = []
	if lane_at < wave.size() and wave[lane_at] is Array:
		lane = wave[lane_at]
	var step := 0
	while step < lane.size():
		var ident := str(lane[step])
		var chip := _button("%s %d" % [Tr.t(Invasion.short_of(ident)), Invasion.cost_of(ident)], Color("d7c4a3"), 148.0)
		chip.pressed.connect(_remove_unit.bind(lane_at, step))
		chip_host.add_child(chip)
		step += 1
	var clear_btn := _button("Clear the lane", Color("f3e6c8"), 160.0)
	clear_btn.pressed.connect(_clear_lane.bind(lane_at))
	chip_host.add_child(clear_btn)


func _paint_units(host: VBoxContainer, kind: String) -> void:
	var row: HBoxContainer = null
	var n := 0
	var source: Array = roster
	if kind == "gem":
		source = _gem_choices()
	for raw in source:
		if n % 5 == 0:
			row = HBoxContainer.new()
			row.add_theme_constant_override("separation", 8)
			row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			row.mouse_filter = Control.MOUSE_FILTER_IGNORE
			host.add_child(row)
		var ident := str(raw)
		var caption := "%s %d" % [Tr.t(Invasion.short_of(ident)), Invasion.cost_of(ident)]
		var button := _button(caption, Color("f6c445"), 0.0)
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.custom_minimum_size = Vector2(120, 52)
		if kind == "place":
			var open := Invasion.can_place(_current_wave(), wave_at, ident)
			if ident == "absorber" and Invasion.count_wave(_current_wave(), "absorber") > 0:
				open = false
			button.disabled = not open
			button.pressed.connect(_add_unit.bind(ident))
		else:
			var have := _gem_count(ident)
			var room := int(Invasion.last_wave_counts(waves).get(ident, 0))
			button.disabled = have >= room or gems.size() >= 10
			button.pressed.connect(_add_gem.bind(ident))
		row.add_child(button)
		n += 1
	if kind == "gem" and n == 0:
		var empty := UiSkin.label("The last wave is empty.", 15, Color("6b3a32"))
		empty.mouse_filter = Control.MOUSE_FILTER_IGNORE
		host.add_child(empty)


func _paint_listed(host: VBoxContainer, items: Array, gems_row: bool) -> void:
	if items.is_empty():
		return
	var row: HBoxContainer = null
	var n := 0
	while n < items.size():
		if n % 5 == 0:
			row = HBoxContainer.new()
			row.add_theme_constant_override("separation", 6)
			row.mouse_filter = Control.MOUSE_FILTER_IGNORE
			host.add_child(row)
		var ident := str(items[n])
		var caption := Tr.t(Invasion.skill_name(ident))
		if gems_row:
			caption = Tr.t(Invasion.short_of(ident))
		var chip := _button("%d. %s" % [n + 1, caption], Color("d5ecff"), 180.0)
		if gems_row:
			chip.pressed.connect(_remove_gem.bind(n))
		else:
			chip.pressed.connect(_remove_skill.bind(n))
		row.add_child(chip)
		n += 1


func _paint_skill_add(host: VBoxContainer) -> void:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 6)
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	host.add_child(row)
	for ident in Invasion.SKILL_IDS:
		var button := _button(Invasion.skill_name(str(ident)), Color("f6c445"), 170.0)
		button.pressed.connect(_add_skill.bind(str(ident)))
		row.add_child(button)


func _pick_wave(index: int) -> void:
	Sfx.play("click", 1.0, -6.0)
	wave_at = clampi(index, 0, 4)
	_rebuild()


func _pick_lane(index: int) -> void:
	Sfx.play("click", 1.0, -6.0)
	lane_at = clampi(index, 0, 2)
	_rebuild()


func _add_unit(id: String) -> void:
	Sfx.play("click", 1.0, -6.0)
	if id == "absorber" and Invasion.count_wave(_current_wave(), "absorber") > 0:
		_say("One absorber each wave.")
		return
	if not Invasion.can_place(_current_wave(), wave_at, id):
		_say("This wave is over the budget.")
		return
	var wave: Array = _current_wave()
	var lane: Array = wave[lane_at]
	lane.append(id)
	_say("")
	_rebuild()


func _remove_unit(lane_index: int, index: int) -> void:
	Sfx.play("click", 1.0, -6.0)
	var wave: Array = _current_wave()
	if lane_index < 0 or lane_index >= wave.size() or not (wave[lane_index] is Array):
		return
	var lane: Array = wave[lane_index]
	if index < 0 or index >= lane.size():
		return
	lane.remove_at(index)
	_rebuild()


func _clear_lane(lane_index: int) -> void:
	Sfx.play("click", 1.0, -6.0)
	var wave: Array = _current_wave()
	if lane_index < 0 or lane_index >= wave.size():
		return
	wave[lane_index] = []
	_rebuild()


func _add_gem(id: String) -> void:
	Sfx.play("click", 1.0, -6.0)
	if not _last_ids().has(id):
		_say("Only a unit in the last wave can be chosen.")
		return
	if _gem_count(id) >= int(Invasion.last_wave_counts(waves).get(id, 0)):
		_say("Each character can take only one diamond.")
		return
	if gems.size() >= 10:
		_say("The list is full.")
		return
	gems.append(id)
	_say("")
	_rebuild()


func _remove_gem(index: int) -> void:
	Sfx.play("click", 1.0, -6.0)
	if index < 0 or index >= gems.size():
		return
	gems.remove_at(index)
	_rebuild()


func _add_skill(id: String) -> void:
	Sfx.play("click", 1.0, -6.0)
	if skills.size() >= 10:
		_say("The list is full.")
		return
	skills.append(id)
	_say("")
	_rebuild()


func _remove_skill(index: int) -> void:
	Sfx.play("click", 1.0, -6.0)
	if index < 0 or index >= skills.size():
		return
	skills.remove_at(index)
	_rebuild()


func _save_plan() -> void:
	var plan := {"waves": waves, "gems": gems, "skills": skills}
	if not Invasion.within_budget(plan):
		_say("This wave is over the budget.")
		return
	var packed: Dictionary = Invasion.pack_plan(plan)
	saved.emit(str(packed["waves"]), str(packed["gems"]), str(packed["skills"]))
	_say("The plan is saved on this device.")


func _say(text: String) -> void:
	if note == null:
		return
	note.text = Tr.t(text)


func _last_ids() -> Dictionary:
	var bag: Dictionary = {}
	if waves.size() < 5 or not (waves[4] is Array):
		return bag
	var wave: Array = waves[4]
	for lane_v in wave:
		if not (lane_v is Array):
			continue
		var lane: Array = lane_v
		for raw in lane:
			bag[str(raw)] = true
	return bag


func _gem_choices() -> Array:
	var allowed := _last_ids()
	var out: Array = []
	for raw in roster:
		var ident := str(raw)
		if allowed.has(ident):
			out.append(ident)
	return out


func _gem_count(id: String) -> int:
	var count := 0
	for raw in gems:
		if str(raw) == id:
			count += 1
	return count


func _prune_gems() -> void:
	gems = Invasion.fit_gems(gems, waves)


func _current_wave() -> Array:
	if wave_at < 0 or wave_at >= waves.size() or not (waves[wave_at] is Array):
		return [[], [], []]
	return waves[wave_at]


func _heading(text: String) -> Label:
	var label := UiSkin.label(text, 20, Color("1c140e"))
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return label


func _button(text: String, color: Color, wide: float) -> Button:
	var button := Button.new()
	button.text = text
	if not text.contains("\n") and not text.contains("%"):
		button.text = Tr.t(text)
		button.set_meta("en", text)
	button.custom_minimum_size = Vector2(wide, 42)
	button.clip_text = true
	var lum := color.r * 0.3 + color.g * 0.59 + color.b * 0.11
	UiSkin.apply(button, color, 15, Color("1c140e") if lum > 0.62 else Color("f3e6c8"))
	return button


func _clear_box(node: Node) -> void:
	if node == null:
		return
	var doomed: Array = []
	for child in node.get_children():
		doomed.append(child)
	for child in doomed:
		node.remove_child(child)
		child.queue_free()


func _copy_list(raw: Variant) -> Array:
	var out: Array = []
	if raw is Array:
		var items: Array = raw
		for item in items:
			out.append(str(item))
	return out


class Formation:
	extends Control

	const Painter = preload("res://scripts/painter.gd")

	var lane_at: int = 0
	var waves: Array = []

	func _ready() -> void:
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		clip_contents = true
		custom_minimum_size = Vector2(0, 120)
		size_flags_horizontal = Control.SIZE_EXPAND_FILL
		size_flags_vertical = Control.SIZE_SHRINK_END
		resized.connect(queue_redraw)

	func _draw() -> void:
		var box := size
		if box.x < 80.0 or box.y < 40.0:
			box = Vector2(960, 120)
		draw_rect(Rect2(Vector2.ZERO, box), Color("1a2430"))
		draw_rect(Rect2(0, box.y * 0.16, box.x, box.y), Color("4a382c"))
		var lane_ys: Array[float] = [box.y * 0.34, box.y * 0.58, box.y * 0.82]
		for road_y in lane_ys:
			draw_rect(Rect2(0, road_y - 14.0, box.x, 28.0), Color("6a503c"))
			draw_line(Vector2(0, road_y - 14.0), Vector2(box.x, road_y - 14.0), Color("3a2c22"), 2.0)
			draw_line(Vector2(0, road_y + 14.0), Vector2(box.x, road_y + 14.0), Color("3a2c22"), 2.0)
		if lane_at >= 0 and lane_at < lane_ys.size():
			var mark := lane_ys[lane_at]
			draw_rect(Rect2(0, mark - 16.0, box.x, 32.0), Color(0.96, 0.77, 0.27, 0.28))
		var left := 28.0
		var right := box.x - 12.0
		var band := (right - left) / 5.0
		var font := Tr.font()
		var wave_i := 4
		while wave_i >= 0:
			var x0 := left + band * float(wave_i)
			if font != null:
				draw_string(font, Vector2(x0 + 6.0, 22.0), str(wave_i + 1), HORIZONTAL_ALIGNMENT_LEFT, band - 8.0, 16, Color("f3e6c8"))
			if wave_i < waves.size() and waves[wave_i] is Array:
				var wave: Array = waves[wave_i]
				var lane_i := 0
				while lane_i < 3 and lane_i < wave.size():
					if wave[lane_i] is Array:
						var lane: Array = wave[lane_i]
						var count := lane.size()
						var step := count - 1
						while step >= 0:
							var along := (float(step) + 0.5) / float(maxi(count, 1))
							var stand := Vector2(x0 + band * along, lane_ys[lane_i])
							_stand(str(lane[step]), stand, band, count, box.y)
							step -= 1
					lane_i += 1
			wave_i -= 1

	func _stand(id: String, at: Vector2, band: float, count: int, box_h: float) -> void:
		var look := Painter.look(id)
		if look.is_empty() or not look.has("cloth"):
			return
		var fig := minf(0.5, band / float(maxi(count, 1)) / 36.0)
		fig = minf(fig, box_h * 0.2 / 48.0)
		fig = maxf(fig, 0.26)
		draw_set_transform(Vector2(at.x, at.y - 20.0 * fig), 0.0, Vector2(-fig, fig))
		Painter.paint_local(self, look, {
			"phase": "idle",
			"t": 0.0,
			"clock": 0.0,
			"beat": 0,
			"flash": 0.0,
			"tale": "",
		})
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
