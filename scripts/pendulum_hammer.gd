extends Node3D

@export var swing_angle_deg: float = 42.0
@export var swing_speed: float = 2.1
@export var phase_offset: float = 0.0
@export var knockback_force: float = 10.0

@onready var rod: MeshInstance3D = $Rod
@onready var head: MeshInstance3D = $Head
@onready var hazard_area: Area3D = $Head/HazardArea

var swing_time: float = 0.0
var is_paused: bool = false

func _ready() -> void:
	swing_time = phase_offset
	hazard_area.body_entered.connect(_on_body_entered)

func _process(delta: float) -> void:
	if is_paused:
		return
	var rate := 0.35 if GameState.mute_active else 1.0
	swing_time += delta * swing_speed * rate
	var angle_rad := deg_to_rad(swing_angle_deg) * sin(swing_time)
	rotation.z = angle_rad

func _on_body_entered(body: Node3D) -> void:
	if is_paused:
		return
	if body.is_in_group("player"):
		GameState.post_message("Struck by pendulum hammer!")
		if body is CharacterBody3D:
			var push := (body.global_position - global_position).normalized()
			body.velocity = push * knockback_force + Vector3.UP * 3.5
		await get_tree().create_timer(0.35).timeout
		GameState.restart_level()
	elif body.is_in_group("wardens") and body.has_method("apply_knockback"):
		var push_dir := (body.global_position - global_position).normalized()
		body.apply_knockback(push_dir)

func hit_by_strike(_dir: Vector3) -> void:
	swing_time += 0.65

func set_swing_speed(new_speed: float) -> void:
	swing_speed = maxf(0.2, new_speed)

func set_swing_angle(degrees: float) -> void:
	swing_angle_deg = clampf(degrees, 10.0, 75.0)

func set_paused(paused: bool) -> void:
	is_paused = paused

func get_current_angle_deg() -> float:
	return rad_to_deg(rotation.z)

func reset_swing() -> void:
	swing_time = phase_offset
	is_paused = false
	rotation.z = deg_to_rad(swing_angle_deg) * sin(swing_time)

func is_hammer_paused() -> bool:
	return is_paused
