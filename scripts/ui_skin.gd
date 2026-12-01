extends RefCounted


static func panel(bg: Color, border: Color, radius: int = 14, width: int = 3) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = bg
	box.border_color = border
	box.corner_radius_top_left = radius
	box.corner_radius_top_right = radius
	box.corner_radius_bottom_right = radius
	box.corner_radius_bottom_left = radius
	box.border_width_left = width
	box.border_width_top = width
	box.border_width_right = width
	box.border_width_bottom = width
	box.content_margin_left = 12
	box.content_margin_top = 8
	box.content_margin_right = 12
	box.content_margin_bottom = 8
	return box


static func apply(btn: Button, bg: Color, font_px: int, ink: Color = Color("1c140e")) -> void:
	btn.add_theme_stylebox_override("normal", panel(bg, Color("e6c36a"), 18, 3))
	btn.add_theme_stylebox_override("hover", panel(bg.lightened(0.1), Color("f6e2a8"), 18, 3))
	btn.add_theme_stylebox_override("pressed", panel(bg.darkened(0.08), Color("e6c36a"), 18, 3))
	btn.add_theme_stylebox_override("disabled", panel(Color(bg.r, bg.g, bg.b, 0.45), Color("8a93a3"), 18, 3))
	btn.add_theme_font_size_override("font_size", font_px)
	btn.add_theme_color_override("font_color", ink)
	btn.add_theme_color_override("font_hover_color", ink)
	btn.add_theme_color_override("font_pressed_color", ink)
	btn.add_theme_color_override("font_disabled_color", Color("3a3228"))
	btn.focus_mode = Control.FOCUS_NONE


static func wood_frame() -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = Color("6b4124")
	box.border_color = Color("3e2412")
	box.set_border_width_all(5)
	box.set_corner_radius_all(20)
	box.content_margin_left = 8
	box.content_margin_top = 8
	box.content_margin_right = 8
	box.content_margin_bottom = 8
	return box


static func parchment() -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = Color("f7e7c4")
	box.border_color = Color("e6c36a")
	box.set_border_width_all(3)
	box.set_corner_radius_all(12)
	box.content_margin_left = 12
	box.content_margin_top = 6
	box.content_margin_right = 12
	box.content_margin_bottom = 8
	return box


static func card() -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = Color("fff8ea")
	box.border_color = Color("e2b03a")
	box.set_border_width_all(8)
	box.set_corner_radius_all(26)
	box.content_margin_left = 16
	box.content_margin_top = 10
	box.content_margin_right = 16
	box.content_margin_bottom = 12
	box.shadow_color = Color(0.35, 0.2, 0.05, 0.28)
	box.shadow_size = 10
	box.shadow_offset = Vector2(0, 4)
	return box


static func tray() -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = Color("edd7b0")
	box.border_color = Color("8d5a32")
	box.set_border_width_all(3)
	box.set_corner_radius_all(14)
	box.content_margin_left = 5
	box.content_margin_top = 4
	box.content_margin_right = 5
	box.content_margin_bottom = 4
	return box


static func apply_cloud(btn: Button) -> void:
	var yellow := Color("f6c445")
	btn.add_theme_stylebox_override("normal", _cloud_box(yellow, Color("e09620")))
	btn.add_theme_stylebox_override("hover", _cloud_box(yellow.lightened(0.08), Color("f3e6c8")))
	btn.add_theme_stylebox_override("pressed", _cloud_box(yellow.darkened(0.08), Color("c98416")))
	btn.add_theme_stylebox_override("disabled", _cloud_box(Color("d9d0c3"), Color("8a8175")))
	btn.add_theme_font_size_override("font_size", 22)
	btn.add_theme_color_override("font_color", Color("5c3b12"))
	btn.add_theme_color_override("font_hover_color", Color("5c3b12"))
	btn.add_theme_color_override("font_pressed_color", Color("5c3b12"))
	btn.add_theme_color_override("font_disabled_color", Color("3a3228"))
	btn.focus_mode = Control.FOCUS_NONE


static func _cloud_box(bg: Color, border: Color) -> StyleBoxFlat:
	var box := panel(bg, border, 28, 4)
	box.content_margin_left = 28
	box.content_margin_right = 28
	box.content_margin_top = 8
	box.content_margin_bottom = 8
	return box


static func label(text: String, size: int, color: Color) -> Label:
	var node := Label.new()
	node.text = Tr.t(text)
	node.add_theme_font_size_override("font_size", size)
	node.add_theme_color_override("font_color", color)
	return node
