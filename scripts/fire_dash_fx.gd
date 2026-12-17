extends Node2D

# Particle dash: an opening slash, a blazing streak, then an impact burst.
# The skill script still moves the hero and applies the hits.

const FirePuff = preload("res://scripts/fire_puff.gd")

var _trail: GPUParticles2D
var _sparks: GPUParticles2D
var _die := -1.0
var _opened := false


func _ready() -> void:
	z_as_relative = false
	z_index = 545
	_trail = FirePuff.flame(52, 0.8, 18.0)
	_trail.local_coords = false
	_aim(_trail, 220.0, 460.0, -0.15)
	add_child(_trail)
	_sparks = FirePuff.sparks(30)
	_sparks.local_coords = false
	_aim(_sparks, 260.0, 520.0, -0.05)
	add_child(_sparks)


func follow(at: Vector2, dir: float, elapsed: float) -> void:
	if _die >= 0.0:
		return
	position = at
	var way := -1.0 if dir >= 0.0 else 1.0
	_aim(_trail, 220.0, 460.0, way)
	_aim(_sparks, 260.0, 520.0, way)
	if not _opened:
		_opened = true
		_slash(dir)
	if elapsed < 0.28:
		_trail.scale = Vector2(1.35, 1.35)
	else:
		_trail.scale = Vector2.ONE


func finish() -> void:
	if _die >= 0.0:
		return
	if _trail != null:
		_trail.emitting = false
	if _sparks != null:
		_sparks.emitting = false
	_impact()
	_die = 0.65


func _process(delta: float) -> void:
	if _die < 0.0:
		return
	_die -= delta
	if _die <= 0.0:
		queue_free()


func _aim(p: GPUParticles2D, slow: float, fast: float, way: float) -> void:
	var mat := p.process_material as ParticleProcessMaterial
	if mat == null:
		return
	mat.direction = Vector3(way, -0.35, 0)
	mat.spread = 16.0
	mat.initial_velocity_min = slow
	mat.initial_velocity_max = fast
	mat.gravity = Vector3(0, -24, 0)


func _slash(dir: float) -> void:
	var i := 0
	while i < 8:
		var puff := FirePuff.flame(6, 0.38, 6.0)
		var along := float(i) / 7.0
		var ang := lerpf(-0.9, 0.7, along)
		var reach := lerpf(48.0, 150.0, along)
		puff.position = Vector2(cos(ang) * reach * dir, -sin(ang) * reach - 16.0)
		puff.scale = Vector2(0.85, 1.35)
		_once(puff)
		add_child(puff)
		i += 1
	var core := FirePuff.sparks(28)
	core.position = Vector2(dir * 28.0, -24.0)
	core.scale = Vector2(1.6, 1.6)
	_once(core)
	add_child(core)


func _impact() -> void:
	var puff := FirePuff.flame(24, 0.55, 22.0)
	puff.scale = Vector2(1.8, 1.8)
	_once(puff)
	add_child(puff)
	var bits := FirePuff.embers(18)
	bits.scale = Vector2(1.4, 1.4)
	add_child(bits)
	bits.restart()
	bits.emitting = true


func _once(p: GPUParticles2D) -> void:
	p.one_shot = true
	p.explosiveness = 0.92
	p.restart()
	p.emitting = true
