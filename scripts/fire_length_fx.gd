extends Node2D

const FirePuff = preload("res://scripts/fire_puff.gd")
const SPIKES := 9
const RISE: Array[float] = [0.55, 0.9, 1.25, 0.7, 1.1, 1.45, 0.75, 1.2, 0.95]

var progress := 0.0
var sink := 0.0
var keep_ground := false
var _spikes: Array[Node2D] = []
var _grounds: Array[GPUParticles2D] = []
var _embers: Array[GPUParticles2D] = []
var _popped: Array[bool] = []


func _ready() -> void:
	_build()


func _build() -> void:
	if not _spikes.is_empty():
		return
	var i := 0
	while i < SPIKES:
		var spike := Node2D.new()
		spike.z_as_relative = false
		spike.z_index = 480
		var flame := FirePuff.flame(12, 1.05, 9.0)
		flame.position = Vector2(0, -8)
		spike.add_child(flame)
		spike.add_child(FirePuff.sparks(6))
		spike.add_child(FirePuff.smoke(5))
		var bits := FirePuff.embers(8)
		bits.set_meta("ember", true)
		spike.add_child(bits)
		add_child(spike)
		_spikes.append(spike)
		_embers.append(bits)
		_popped.append(false)
		var coal := FirePuff.flame(10, 1.2, 16.0)
		coal.z_as_relative = false
		coal.z_index = 460
		coal.scale = Vector2(0.72, 0.55)
		coal.emitting = false
		add_child(coal)
		_grounds.append(coal)
		i += 1


func place(from_x: float, to_x: float, y: float) -> void:
	_build()
	var i := 0
	while i < SPIKES:
		var t := float(i) / float(SPIKES - 1)
		var at := Vector2(lerpf(from_x, to_x, t), y)
		_spikes[i].position = at
		_grounds[i].position = at + Vector2(0, 6)
		i += 1
	queue_redraw()


func show_state(wave: float, drop: float, ground: bool) -> void:
	progress = clampf(wave, 0.0, 1.0)
	sink = clampf(drop, 0.0, 1.0)
	keep_ground = ground


func _process(_delta: float) -> void:
	var i := 0
	while i < SPIKES:
		var h := _height(i)
		var spike := _spikes[i]
		var rise := RISE[i] * h
		spike.scale = Vector2(lerpf(0.32, 0.55, h), maxf(rise, 0.001) * 1.55)
		spike.position.y = _grounds[i].position.y - 6.0 + (1.0 - h) * 26.0
		spike.visible = h > 0.04
		var flame_on := h > 0.2
		for child in spike.get_children():
			if child is GPUParticles2D and not bool(child.get_meta("ember", false)):
				child.emitting = flame_on
		if h > 0.35 and not _popped[i]:
			_popped[i] = true
			_embers[i].restart()
			_embers[i].emitting = true
		if h < 0.05:
			_popped[i] = false
		var coal := _grounds[i]
		coal.emitting = keep_ground or h > 0.55
		i += 1
	queue_redraw()


func _height(i: int) -> float:
	var order := float(i) / float(SPIKES - 1)
	var local := progress * 1.35 - order
	if sink > 0.0:
		var back := float(SPIKES - 1 - i) / float(SPIKES - 1)
		var down := sink * 1.35 - back
		if down > 0.0:
			local = 1.0 - down
	local = clampf(local, 0.0, 1.0)
	if local <= 0.0:
		return 0.0
	if local < 0.42:
		return local / 0.42 * 1.16
	return lerpf(1.16, 1.0, (local - 0.42) / 0.58)


func _draw() -> void:
	if _spikes.is_empty():
		return
	var i := 0
	var shown := 0.0
	while i < SPIKES:
		var h := _height(i)
		shown = maxf(shown, h)
		if h > 0.08 or keep_ground:
			var at := _grounds[i].position
			var a := 0.55 if keep_ground else h
			draw_line(at + Vector2(-16, 2), at + Vector2(18, 5), Color(0.18, 0.03, 0.01, 0.75 * a), 2.0)
			draw_line(at + Vector2(-8, 6), at + Vector2(10, -2), Color(0.45, 0.08, 0.02, 0.45 * a), 1.5)
		i += 1
	if shown < 0.05 and not keep_ground:
		return
	var a0 := _grounds[0].position
	var a1 := _grounds[SPIKES - 1].position
	var band := 0.42 if keep_ground else shown * 0.35
	draw_line(a0 + Vector2(0, 8), a1 + Vector2(0, 8), Color(0.12, 0.02, 0.01, band), 10.0)
