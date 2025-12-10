extends Node

const curve: Curve = preload("res://resources/effects/scale_curve_particle.tres")
const gradient: Gradient = preload("res://resources/effects/color_gradient_particle.tres")
const sound_fx: Array = [
	preload("res://resources/sounds/crops_popout1.wav"),
	preload("res://resources/sounds/crops_popout2.wav"),
	preload("res://resources/sounds/crops_popout3.wav"),
	]
const animation_frames: SpriteFrames = preload("res://resources/effects/animation_particle_ground.tres")

func display_effect(position: Vector2) -> void:
	var particle: CPUParticles2D = CPUParticles2D.new()
	var particle_sfx: AudioStreamPlayer2D = AudioStreamPlayer2D.new()
	var animation_sprite: AnimatedSprite2D = AnimatedSprite2D.new()
	animation_sprite.sprite_frames = animation_frames
	animation_sprite.animation = &"explotion_particles"
	animation_sprite.autoplay = "explotion_particles"
	particle_sfx.stream = sound_fx[randi_range(0, 2)]
	particle_sfx.volume_db = +16.0
	particle_sfx.pitch_scale = randf_range(0.9, 1.1)
	particle_sfx.max_distance = 200.0
	particle_sfx.autoplay = true
	particle.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	particle.global_position = position
	particle.amount = 16
	particle.lifetime = 0.5
	particle.one_shot = true
	particle.explosiveness = 1.0
	particle.spread = 180.0
	particle.gravity = Vector2.ZERO
	particle.initial_velocity_min = 50.0
	particle.initial_velocity_max = 100.0
	particle.scale_amount_min = 0.5
	particle.scale_amount_max = 2.0
	particle.scale_amount_curve = curve
	particle.color_ramp = gradient
	particle.emitting = true
	
	call_deferred("add_child", particle)
	particle.call_deferred("add_child", particle_sfx)
	particle.call_deferred("add_child", animation_sprite)
	
	await get_tree().create_timer(1.0).timeout
	
	particle.queue_free()
