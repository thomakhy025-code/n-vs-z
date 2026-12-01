extends Node

# One pass that compiles the special-skill shaders and loads their wavs.
# The loading page runs it before the field exists. A fight opened without
# that page still runs it on the field, and skills stay locked until it finishes.
# Explosion particles, the slash crescent and sparks, the ice sheets, and the
# enhancement blit compile their shaders on first draw. A later cast only replays that work.

const ExplosionVfx = preload("res://scripts/explosion_vfx.gd")
const SlashVfx = preload("res://scripts/slash_vfx.gd")
const IceVfx = preload("res://scripts/ice_vfx.gd")
const EnhanceFire = preload("res://scripts/enhance_fire.gd")
const Stamp = preload("res://scripts/stamp_bake.gd")

static var settled: bool = false

var step: int = 0
var mark: int = 0
var drew: bool = false
var vp: SubViewport = null


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS


func _process(_delta: float) -> void:
	step += 1
	if step == 1:
		return
	if step == 2:
		_arm()
		mark = 1
		return
	if not drew:
		if vp != null:
			vp.render_target_update_mode = SubViewport.UPDATE_ONCE
		drew = true
		mark = 2
		return
	if not _crescent_settled() and step < 30:
		return
	_finish()


func _exit_tree() -> void:
	Sfx.stop_preload()


func _arm() -> void:
	var ids := PackedStringArray([
		"say_ex", "say_ls", "say_fz", "say_en",
		"fx_ex", "fx_ls", "fx_fz", "fx_en",
		"fz_wind", "fz_lock",
	])
	Sfx.preload_ids(ids)
	Stamp.ensure()
	Stamp.glow_material()
	var host: Node = get_parent()
	if host != null:
		SlashVfx.warm(host)
	vp = SubViewport.new()
	vp.name = "SkillWarmView"
	vp.disable_3d = true
	vp.transparent_bg = true
	vp.use_hdr_2d = false
	vp.handle_input_locally = false
	vp.gui_disable_input = true
	vp.msaa_2d = Viewport.MSAA_DISABLED
	vp.render_target_update_mode = SubViewport.UPDATE_DISABLED
	vp.size = Vector2i(128, 128)
	add_child(vp)
	var root := Node2D.new()
	vp.add_child(root)
	_blit_tex(root, Stamp.pixel, Vector2(8.0, 8.0))
	_blit_tex(root, Stamp.disc_tex, Vector2(20.0, 8.0))
	_blit_tex(root, Stamp.ring_tex, Vector2(36.0, 8.0))
	_blit_tex(root, Stamp.aim_tex, Vector2(56.0, 8.0))
	_blit_tex(root, Stamp.arc_ls, Vector2(84.0, 8.0))
	_blit_tex(root, Stamp.arc_fz, Vector2(108.0, 8.0))
	_blit_tex(root, Stamp.flame_red, Vector2(16.0, 112.0))
	_blit_tex(root, Stamp.flame_orange, Vector2(40.0, 112.0))
	ExplosionVfx.hidden_rig(root)
	SlashVfx.hidden_draw(root)
	IceVfx.hidden_draw(root)
	EnhanceFire.hidden_draw(root)


func _blit_tex(parent: Node, tex: Texture2D, at: Vector2) -> void:
	if parent == null or tex == null:
		return
	var sprite: Sprite2D = Sprite2D.new()
	sprite.texture = tex
	sprite.centered = true
	sprite.position = at
	sprite.visible = true
	parent.add_child(sprite)


func _crescent_settled() -> bool:
	return bool(SlashVfx.crescent_ready) or bool(SlashVfx.crescent_failed)


func _finish() -> void:
	mark = 3
	settled = true
	Sfx.stop_preload()
	if vp != null and is_instance_valid(vp):
		vp.render_target_update_mode = SubViewport.UPDATE_DISABLED
		vp.queue_free()
	vp = null
	var field: Node = get_parent()
	if field != null:
		field.set("skills_ready", true)
		if field.has_method("warm_finished"):
			field.warm_finished()
	queue_free()
