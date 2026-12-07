extends RefCounted

const Stamp = preload("res://scripts/stamp_bake.gd")

const STEP := 3000
const CAP := 9000
const BODY := 1.45


static func bodies(id: String) -> int:
	if id == "sword":
		return 9
	if id == "suicide":
		return 6
	if id == "walker":
		return 10
	if id == "runner":
		return 9
	if id == "viper" or id == "moth" or id == "brood":
		return 3
	if id == "knives":
		return 9
	if id == "crow":
		return 3
	if id == "cow":
		return 10
	if id == "buck" or id == "bomber":
		return 6
	return 1


static func empower(entry: Dictionary) -> Dictionary:
	var copy := entry.duplicate()
	var id := str(copy.get("id", ""))
	var hp_m := 1.0
	var dmg_m := 1.0
	var spd_m := 1.0
	var reach_m := 1.0
	var scale_m := BODY
	match id:
		"sword":
			hp_m = 3.0
			dmg_m = 3.0
			spd_m = 2.0
		"archer":
			hp_m = 2.0
		"shield":
			hp_m = 3.0
			dmg_m = 2.0
			spd_m = 2.0
		"saber":
			hp_m = 3.0
		"lancer":
			hp_m = 3.0
			reach_m = 2.0
		"berserker":
			scale_m = 1.0
		"horse":
			hp_m = 2.0
			dmg_m = 2.0
		"suicide":
			dmg_m = 3.0
			spd_m = 2.0
		"assassin":
			hp_m = 2.0
			dmg_m = 2.0
			spd_m = 2.0
		"heal":
			hp_m = 2.0
		"level":
			hp_m = 2.0
			copy["buff_power_mult"] = 3.0
		"walker", "runner":
			hp_m = 3.0
			dmg_m = 3.0
			spd_m = 2.0
		"viper":
			hp_m = 2.0
			dmg_m = 2.0
			spd_m = 2.0
		"herald":
			hp_m = 2.0
		"shell":
			hp_m = 3.0
			dmg_m = 2.0
			spd_m = 2.0
		"howler":
			scale_m = 1.0
		"storm", "oni", "elder", "moth", "brood", "firebow":
			hp_m = 2.0
			dmg_m = 2.0
		"glut", "fan":
			hp_m = 2.0
		"knives":
			hp_m = 3.0
			dmg_m = 3.0
			spd_m = 2.0
		"ward":
			hp_m = 3.0
			dmg_m = 2.0
			spd_m = 2.0
		"javelin", "drum", "smog", "aria":
			hp_m = 2.0
			dmg_m = 2.0
		"crow", "cow":
			hp_m = 2.0
			dmg_m = 2.0
			spd_m = 2.0
		"buck":
			hp_m = 3.0
			dmg_m = 3.0
			spd_m = 2.0
		"scope":
			hp_m = 2.0
			dmg_m = 2.0
			reach_m = 2.0
		"bomber":
			dmg_m = 3.0
			spd_m = 2.0
	if id == "fan":
		copy["interval"] = 5.0
	if id == "scope":
		copy["interval"] = 2.0
	if id == "crow" or id == "cow":
		copy["opening"] = maxi(1, int(round(float(copy.get("opening", 1)) * 4.0)))
	if id == "drum" or id == "smog" or id == "aria":
		copy["damage"] = 0
	copy["hp"] = maxi(1, int(round(float(copy["hp"]) * hp_m)))
	var dmg := int(copy.get("damage", 0))
	if dmg > 0 and dmg_m != 1.0:
		copy["damage"] = maxi(1, int(round(float(dmg) * dmg_m)))
	copy["speed"] = float(copy["speed"]) * spd_m
	copy["reach"] = float(copy["reach"]) * reach_m
	if scale_m != 1.0:
		copy["scale"] = float(copy.get("scale", 1.0)) * scale_m
	copy["super"] = true
	return copy


static func mount_root(parent: Node2D) -> Node2D:
	Stamp.ensure()
	var root := Node2D.new()
	root.z_index = -2
	root.visible = false
	root.position = Vector2(0, 14)
	parent.add_child(root)
	var body := Sprite2D.new()
	body.texture = Stamp.disc_tex
	body.centered = true
	body.position = Vector2(2, 2)
	body.scale = Vector2(1.05, 0.46)
	body.modulate = Color("6a3b24")
	body.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	root.add_child(body)
	var head := Sprite2D.new()
	head.texture = Stamp.disc_tex
	head.centered = true
	head.position = Vector2(34, -8)
	head.scale = Vector2(0.36, 0.32)
	head.modulate = Color("7a4a2e")
	head.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	root.add_child(head)
	var neck := Sprite2D.new()
	neck.texture = Stamp.pixel
	neck.centered = true
	neck.position = Vector2(22, -2)
	neck.scale = Vector2(16, 5)
	neck.rotation = -0.6
	neck.modulate = Color("6a3b24")
	root.add_child(neck)
	var leg_i := 0
	while leg_i < 4:
		var leg := Sprite2D.new()
		leg.texture = Stamp.pixel
		leg.centered = false
		leg.position = Vector2(-16.0 + float(leg_i) * 12.0, 10)
		leg.scale = Vector2(3, 14)
		leg.modulate = Color("3d2418")
		root.add_child(leg)
		leg_i += 1
	var tail := Sprite2D.new()
	tail.texture = Stamp.pixel
	tail.centered = false
	tail.position = Vector2(-28, -6)
	tail.scale = Vector2(14, 3)
	tail.rotation = 0.5
	tail.modulate = Color("2a1810")
	root.add_child(tail)
	return root


static func lance_sprite(parent: Node2D) -> Sprite2D:
	Stamp.ensure()
	var lance := Sprite2D.new()
	lance.texture = Stamp.pixel
	lance.centered = false
	lance.modulate = Color("d7dde6")
	lance.z_index = 2
	parent.add_child(lance)
	return lance


static func saber_fx(parent: Node2D) -> Dictionary:
	Stamp.ensure()
	var root := Node2D.new()
	root.z_index = 3
	root.visible = false
	parent.add_child(root)
	var blade := Sprite2D.new()
	blade.texture = Stamp.pixel
	blade.centered = true
	blade.scale = Vector2(6, 78)
	blade.modulate = Color("f6edd0")
	blade.position = Vector2(0, -62)
	root.add_child(blade)
	var sparks: Array = []
	var spark_i := 0
	while spark_i < 6:
		var spark := Sprite2D.new()
		spark.texture = Stamp.disc_tex
		spark.centered = true
		spark.scale = Vector2(0.16, 0.16)
		spark.modulate = Color("fff2b0")
		spark.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
		root.add_child(spark)
		sparks.append(spark)
		spark_i += 1
	var arcs: Array = []
	var arc_i := 0
	while arc_i < 3:
		var arc := Sprite2D.new()
		arc.texture = Stamp.arc_outer
		arc.centered = true
		arc.scale = Vector2(1.7, 1.15)
		arc.visible = false
		arc.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
		arc.modulate = Color("fff6c8")
		root.add_child(arc)
		arcs.append(arc)
		arc_i += 1
	return {"root": root, "blade": blade, "sparks": sparks, "arcs": arcs}
