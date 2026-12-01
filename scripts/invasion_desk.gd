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
var body: ScrollContainer = null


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
	outer.add_theme_constant_override("separation", 8)
	add_child(outer)
	var hint := UiSkin.label("You build five waves, then save them. You do not fight that battle live.", 16, Color("3a2a22"))
	hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	outer.add_child(hint)
	var rules := UiSkin.label("Empty lanes are allowed. Only units you have unlocked can be placed.", 15, Color("6b3a32"))
	rules.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	rules.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	rules.mouse_filter = Control.MOUSE_FILTER_IGNORE
	outer.add_child(rules)
	var wave_row := HBoxContainer.new()
	wave_row.alignment = BoxContainer.ALIGNMENT_CENTER
	wave_row.add_theme_constant_override("separation", 8)
	wave_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	outer.add_child(wave_row)
	var wave_i := 0
	while wave_i < 5:
		var wave_btn := _button("Wave %d" % (wave_i + 1), Color("f6c445"), 140.0)
		wave_btn.pressed.connect(_pick_wave.bind(wave_i))
		wave_row.add_child(wave_btn)
		wave_buttons.append(wave_btn)
		wave_i += 1
	budget_label = UiSkin.label("", 18, Color("1c140e"))
	budget_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	budget_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	outer.add_child(budget_label)
	body = ScrollContainer.new()
	body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	body.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	body.mouse_filter = Control.MOUSE_FILTER_STOP
	outer.add_child(body)
	var inner := VBoxContainer.new()
	inner.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	inner.mouse_filter = Control.MOUSE_FILTER_IGNORE
	inner.add_theme_constant_override("separation", 8)
	body.add_child(inner)
	lane_host = HBoxContainer.new()
	lane_host.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	lane_host.add_theme_constant_override("separation", 8)
	lane_host.mouse_filter = Control.MOUSE_FILTER_IGNORE
	inner.add_child(lane_host)
	unit_host = VBoxContainer.new()
	unit_host.mouse_filter = Control.MOUSE_FILTER_IGNORE
	unit_host.add_theme_constant_override("separation", 6)
	inner.add_child(unit_host)
	inner.add_child(_heading("Diamond order"))
	var gem_hint := UiSkin.label("Up to 10. The next diamond empowers the next one still waiting.", 14, Color("6b3a32"))
	gem_hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	gem_hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	inner.add_child(gem_hint)
	gem_host = VBoxContainer.new()
	gem_host.mouse_filter = Control.MOUSE_FILTER_IGNORE
	gem_host.add_theme_constant_override("separation", 6)
	inner.add_child(gem_host)
	inner.add_child(_heading("Skill order"))
	var skill_hint := UiSkin.label("The same skill can be listed more than once.", 14, Color("6b3a32"))
	skill_hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	inner.add_child(skill_hint)
	skill_host = VBoxContainer.new()
	skill_host.mouse_filter = Control.MOUSE_FILTER_IGNORE
	skill_host.add_theme_constant_override("separation", 6)
	inner.add_child(skill_host)
	note = UiSkin.label("", 16, Color("6b3a32"))
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note.mouse_filter = Control.MOUSE_FILTER_IGNORE
	outer.add_child(note)
	var save_btn := _button("Save the plan", Color("f6c445"), 280.0)
	save_btn.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	save_btn.pressed.connect(_save_plan)
	outer.add_child(save_btn)


func _rebuild() -> void:
	var kept := 0
	if body != null:
		kept = body.scroll_vertical
	_paint_waves()
	_paint_budget()
	_clear_box(lane_host)
	_clear_box(unit_host)
	_clear_box(gem_host)
	_clear_box(skill_host)
	_paint_lanes()
	_paint_units(unit_host, "place")
	_paint_listed(gem_host, gems, true)
	_paint_units(gem_host, "gem")
	_paint_listed(skill_host, skills, false)
	_paint_skill_add(skill_host)
	if body != null:
		body.scroll_vertical = kept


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


func _paint_lanes() -> void:
	var wave: Array = _current_wave()
	var lane_i := 0
	while lane_i < 3:
		var column := VBoxContainer.new()
		column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		column.mouse_filter = Control.MOUSE_FILTER_IGNORE
		column.add_theme_constant_override("separation", 4)
		lane_host.add_child(column)
		var on := lane_i == lane_at
		var header := _button(Invasion.lane_name(lane_i), Color("f6c445") if on else Color("a9b8c9"), 180.0)
		header.pressed.connect(_pick_lane.bind(lane_i))
		column.add_child(header)
		var lane: Array = []
		if lane_i < wave.size() and wave[lane_i] is Array:
			lane = wave[lane_i]
		var step := 0
		while step < lane.size():
			var ident := str(lane[step])
			var chip := _button("%s %d" % [Tr.t(Invasion.short_of(ident)), Invasion.cost_of(ident)], Color("d7c4a3"), 160.0)
			chip.pressed.connect(_remove_unit.bind(lane_i, step))
			column.add_child(chip)
			step += 1
		var clear_btn := _button("Clear the lane", Color("f3e6c8"), 160.0)
		clear_btn.pressed.connect(_clear_lane.bind(lane_i))
		column.add_child(clear_btn)
		lane_i += 1


func _paint_units(host: VBoxContainer, kind: String) -> void:
	var row: HBoxContainer = null
	var n := 0
	for raw in roster:
		if n % 6 == 0:
			row = HBoxContainer.new()
			row.add_theme_constant_override("separation", 6)
			row.mouse_filter = Control.MOUSE_FILTER_IGNORE
			host.add_child(row)
		var ident := str(raw)
		var caption := "%s %d" % [Tr.t(Invasion.short_of(ident)), Invasion.cost_of(ident)]
		var button := _button(caption, Color("f6c445"), 150.0)
		if kind == "place":
			button.disabled = not Invasion.can_place(_current_wave(), wave_at, ident)
			button.pressed.connect(_add_unit.bind(ident))
		else:
			button.pressed.connect(_add_gem.bind(ident))
		row.add_child(button)
		n += 1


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
	if gems.has(id):
		_say("That unit is already listed.")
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
	Sfx.play("click", 1.0, -6.0)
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
