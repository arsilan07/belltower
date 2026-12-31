extends CharacterBody3D

@export var patrol_speed: float = 2.4
@export var chase_speed: float = 4.1
@export var detect_range: float = 9.5
@export var point_a: NodePath
@export var point_b: NodePath
@onready var lantern: SpotLight3D = $LanternCone

var waypoints: Array[Vector3] = []
var wp_index: int = 0
var lure_target: Vector3 = Vector3.ZERO
var lure_timer: float = 0.0
var knockback_vel: Vector3 = Vector3.ZERO
var player_ref: Node3D = null

func _ready() -> void:
	add_to_group("wardens")
	if not point_a.is_empty(): waypoints.append(get_node(point_a).global_position)
	if not point_b.is_empty(): waypoints.append(get_node(point_b).global_position)
	if waypoints.is_empty():
		waypoints.append(global_position + Vector3(3.0, 0.0, 0.0))
		waypoints.append(global_position - Vector3(3.0, 0.0, 0.0))

func _physics_process(delta: float) -> void:
	if not is_on_floor(): velocity += get_gravity() * delta
	if player_ref == null: player_ref = get_tree().get_first_node_in_group("player")

	var slow_factor := 0.35 if GameState.mute_active else 1.0
	var target_pos := waypoints[wp_index]
	var move_speed := patrol_speed

	if lure_timer > 0.0:
		lure_timer = maxf(0.0, lure_timer - delta)
		target_pos = lure_target
	elif can_see_player():
		target_pos = player_ref.global_position
		move_speed = chase_speed
		if global_position.distance_to(player_ref.global_position) < 1.35:
			GameState.post_message("Caught by a Warden!")
			GameState.restart_level()
			return
	elif global_position.distance_to(target_pos) < 0.6:
		wp_index = (wp_index + 1) % waypoints.size()
		target_pos = waypoints[wp_index]

	var flat_dir := target_pos - global_position
	flat_dir.y = 0.0
	if flat_dir.length() > 0.1:
		flat_dir = flat_dir.normalized()
		look_at(global_position + flat_dir, Vector3.UP)
		velocity.x = flat_dir.x * move_speed * slow_factor + knockback_vel.x
		velocity.z = flat_dir.z * move_speed * slow_factor + knockback_vel.z
	else:
		velocity.x = knockback_vel.x
		velocity.z = knockback_vel.z

	knockback_vel = knockback_vel.lerp(Vector3.ZERO, 6.0 * delta)
	move_and_slide()

func can_see_player() -> bool:
	if player_ref == null or GameState.mute_active:
		return false
	var to_player := player_ref.global_position - global_position
	if to_player.length() > detect_range or (-global_transform.basis.z).dot(to_player.normalized()) < 0.55:
		return false
	var space := get_world_3d().direct_space_state
	var query := PhysicsRayQueryParameters3D.create(global_position + Vector3.UP * 1.4, player_ref.global_position + Vector3.UP * 1.2)
	query.exclude = [self]
	var result := space.intersect_ray(query)
	return result.is_empty() or result.collider == player_ref

func investigate_sound(pos: Vector3) -> void:
	lure_target = pos
	lure_timer = 5.5

func apply_knockback(dir: Vector3) -> void:
	knockback_vel = dir * 9.5
