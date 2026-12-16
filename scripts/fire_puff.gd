extends RefCounted

static var flame_tex: Texture2D
static var spark_tex: Texture2D
static var flame_motion: ParticleProcessMaterial
static var spark_motion: ParticleProcessMaterial
static var ember_motion: ParticleProcessMaterial
static var smoke_motion: ParticleProcessMaterial


static func flame(count: int, life: float, radius: float) -> GPUParticles2D:
	_bank()
	return _emitter(flame_motion, flame_tex, count, life, radius, false, 0.35)


static func sparks(count: int) -> GPUParticles2D:
	_bank()
	var p := _emitter(spark_motion, spark_tex, count, 0.9, 6.0, false, 0.2)
	var add := CanvasItemMaterial.new()
	add.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
	p.material = add
	return p


static func embers(count: int) -> GPUParticles2D:
	_bank()
	return _emitter(ember_motion, spark_tex, count, 0.75, 8.0, true, 0.0)


static func smoke(count: int) -> GPUParticles2D:
	_bank()
	return _emitter(smoke_motion, flame_tex, count, 1.3, 12.0, false, 0.25)


static func _emitter(motion: ParticleProcessMaterial, tex: Texture2D, count: int, life: float, radius: float, once: bool, pre: float) -> GPUParticles2D:
	var p := GPUParticles2D.new()
	var copied: ParticleProcessMaterial = motion.duplicate() as ParticleProcessMaterial
	copied.emission_sphere_radius = radius
	p.process_material = copied
	p.texture = tex
	p.amount = count
	p.lifetime = life
	p.one_shot = once
	p.explosiveness = 0.85 if once else 0.0
	p.randomness = 0.45
	p.preprocess = pre
	p.local_coords = true
	p.visibility_rect = Rect2(-220, -280, 440, 360)
	p.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	p.emitting = not once
	return p


static func _bank() -> void:
	if flame_tex != null:
		return
	flame_tex = _flame_image()
	spark_tex = _disc(10)
	flame_motion = _flame_motion()
	spark_motion = _spark_motion()
	ember_motion = _ember_motion()
	smoke_motion = _smoke_motion()


static func _flame_motion() -> ParticleProcessMaterial:
	var mat := ParticleProcessMaterial.new()
	mat.particle_flag_disable_z = true
	mat.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_SPHERE
	mat.emission_sphere_radius = 10.0
	mat.direction = Vector3(0, -1, 0)
	mat.spread = 14.0
	mat.initial_velocity_min = 18.0
	mat.initial_velocity_max = 46.0
	mat.gravity = Vector3(0, -28, 0)
	mat.radial_velocity_min = 0.0
	mat.radial_velocity_max = 10.0
	mat.damping_min = 0.15
	mat.damping_max = 0.45
	mat.angle_min = -180.0
	mat.angle_max = 180.0
	mat.scale_min = 0.55
	mat.scale_max = 1.15
	mat.scale_curve = _curve(PackedVector2Array([
		Vector2(0.0, 0.15),
		Vector2(0.28, 1.0),
		Vector2(0.7, 0.82),
		Vector2(1.0, 0.35),
	]))
	mat.color = Color(1, 1, 1, 1)
	mat.color_ramp = _ramp(PackedFloat32Array([0.0, 0.28, 0.62, 1.0]), PackedColorArray([
		Color(1.0, 0.96, 0.72, 1.0),
		Color(1.0, 0.48, 0.06, 1.0),
		Color(0.82, 0.14, 0.02, 0.85),
		Color(0.22, 0.08, 0.05, 0.0),
	]))
	mat.alpha_curve = _curve(PackedVector2Array([
		Vector2(0.0, 1.0),
		Vector2(0.55, 0.9),
		Vector2(0.82, 0.35),
		Vector2(1.0, 0.0),
	]))
	return mat


static func _spark_motion() -> ParticleProcessMaterial:
	var mat := ParticleProcessMaterial.new()
	mat.particle_flag_disable_z = true
	mat.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_SPHERE
	mat.emission_sphere_radius = 8.0
	mat.direction = Vector3(0, -1, 0)
	mat.spread = 16.0
	mat.initial_velocity_min = 16.0
	mat.initial_velocity_max = 48.0
	mat.gravity = Vector3(0, -20, 0)
	mat.damping_min = 0.1
	mat.damping_max = 0.35
	mat.scale_min = 0.08
	mat.scale_max = 0.2
	mat.scale_curve = _curve(PackedVector2Array([
		Vector2(0.0, 1.0),
		Vector2(0.18, 0.08),
		Vector2(0.36, 0.95),
		Vector2(0.55, 0.05),
		Vector2(0.74, 0.85),
		Vector2(1.0, 0.0),
	]))
	mat.color = Color(1.0, 0.72, 0.22, 1.0)
	mat.alpha_curve = _curve(PackedVector2Array([
		Vector2(0.0, 1.0),
		Vector2(0.7, 0.8),
		Vector2(1.0, 0.0),
	]))
	return mat


static func _ember_motion() -> ParticleProcessMaterial:
	var mat := ParticleProcessMaterial.new()
	mat.particle_flag_disable_z = true
	mat.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_SPHERE
	mat.emission_sphere_radius = 8.0
	mat.direction = Vector3(0, -1, 0)
	mat.spread = 38.0
	mat.initial_velocity_min = 50.0
	mat.initial_velocity_max = 120.0
	mat.gravity = Vector3(0, 180, 0)
	mat.radial_velocity_min = 10.0
	mat.radial_velocity_max = 40.0
	mat.damping_min = 0.2
	mat.damping_max = 0.5
	mat.scale_min = 0.12
	mat.scale_max = 0.28
	mat.scale_curve = _curve(PackedVector2Array([
		Vector2(0.0, 1.0),
		Vector2(0.7, 0.7),
		Vector2(1.0, 0.0),
	]))
	mat.color = Color(1.0, 0.42, 0.08, 1.0)
	mat.alpha_curve = _curve(PackedVector2Array([
		Vector2(0.0, 1.0),
		Vector2(0.6, 0.8),
		Vector2(1.0, 0.0),
	]))
	return mat


static func _smoke_motion() -> ParticleProcessMaterial:
	var mat := ParticleProcessMaterial.new()
	mat.particle_flag_disable_z = true
	mat.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_SPHERE
	mat.emission_sphere_radius = 12.0
	mat.direction = Vector3(0, -1, 0)
	mat.spread = 22.0
	mat.initial_velocity_min = 8.0
	mat.initial_velocity_max = 22.0
	mat.gravity = Vector3(0, -12, 0)
	mat.damping_min = 0.25
	mat.damping_max = 0.6
	mat.scale_min = 0.7
	mat.scale_max = 1.4
	mat.scale_curve = _curve(PackedVector2Array([
		Vector2(0.0, 0.3),
		Vector2(0.4, 1.0),
		Vector2(1.0, 0.7),
	]))
	mat.color = Color(0.28, 0.12, 0.08, 0.45)
	mat.alpha_curve = _curve(PackedVector2Array([
		Vector2(0.0, 0.0),
		Vector2(0.2, 0.7),
		Vector2(1.0, 0.0),
	]))
	return mat


static func _curve(points: PackedVector2Array) -> CurveTexture:
	var curve := Curve.new()
	curve.min_value = 0.0
	curve.max_value = 1.0
	var i := 0
	while i < points.size():
		curve.add_point(points[i])
		i += 1
	var tex := CurveTexture.new()
	tex.curve = curve
	tex.width = 64
	return tex


static func _ramp(offsets: PackedFloat32Array, colors: PackedColorArray) -> GradientTexture1D:
	var grad := Gradient.new()
	grad.offsets = offsets
	grad.colors = colors
	var ramp := GradientTexture1D.new()
	ramp.gradient = grad
	ramp.width = 64
	return ramp


static func _flame_image() -> Texture2D:
	var w := 48
	var h := 64
	var img := Image.create(w, h, false, Image.FORMAT_RGBA8)
	var y := 0
	while y < h:
		var x := 0
		var v := (float(y) + 0.5) / float(h)
		var up := 1.0 - v
		var pinch := lerpf(0.46, 0.06, pow(up, 0.7))
		var wobble := sin(up * 11.0) * 0.04 * up
		while x < w:
			var u := (float(x) + 0.5) / float(w)
			var dx := absf(u - 0.5 - wobble) / pinch
			var a := clampf(1.0 - dx, 0.0, 1.0)
			a *= smoothstep(0.0, 0.08, 1.0 - up)
			a = pow(a, 1.35)
			if a > 0.01:
				img.set_pixel(x, y, Color(1, 1, 1, a))
			x += 1
		y += 1
	return ImageTexture.create_from_image(img)


static func _disc(side: int) -> Texture2D:
	var img := Image.create(side, side, false, Image.FORMAT_RGBA8)
	var mid := (float(side) - 1.0) * 0.5
	var y := 0
	while y < side:
		var x := 0
		while x < side:
			var d := Vector2(float(x) - mid, float(y) - mid).length() / mid
			var a := clampf(1.0 - d, 0.0, 1.0)
			img.set_pixel(x, y, Color(1, 1, 1, a * a))
			x += 1
		y += 1
	return ImageTexture.create_from_image(img)
