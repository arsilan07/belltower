extends CharacterBody3D

@export var walk_speed: float = 5.4
@export var sprint_speed: float = 7.6
@export var jump_velocity: float = 5.2
@export var mouse_sensitivity: float = 0.0022
@export var strike_range: float = 5.5

@onready var head: Node3D = $Head
@onready var interact_ray: RayCast3D = $Head/InteractRay
@onready var hand_bell: Node3D = $Head/HandBell

var mode: int = 0 # 0 = Strike, 1 = Mute, 2 = Toll
var modes: Array[String] = ["Strike", "Mute", "Toll"]
var mute_timer: float = 0.0
var bell_cooldown: float = 0.0

func _ready() -> void:
	add_to_group("player")
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	GameState.set_mode(modes[mode])

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity)
		head.rotate_x(-event.relative.y * mouse_sensitivity)
		head.rotation.x = clamp(head.rotation.x, -1.35, 1.35)
	elif event.is_action_pressed("ui_cancel"):
		var captured := Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE if captured else Input.MOUSE_MODE_CAPTURED)

func _physics_process(delta: float) -> void:
	if not is_on_floor(): velocity += get_gravity() * delta
	if Input.is_action_just_pressed("ui_accept") and is_on_floor(): velocity.y = jump_velocity
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0.0, input_dir.y)).normalized()
	var speed := sprint_speed if Input.is_key_pressed(KEY_SHIFT) else walk_speed
	velocity.x = lerpf(velocity.x, direction.x * speed, 12.0 * delta)
	velocity.z = lerpf(velocity.z, direction.z * speed, 12.0 * delta)
	move_and_slide()
	handle_modes(delta)

func handle_modes(delta: float) -> void:
	bell_cooldown = maxf(0.0, bell_cooldown - delta)
	if mute_timer > 0.0:
		mute_timer = maxf(0.0, mute_timer - delta)
		GameState.mute_active = mute_timer > 0.0
	if Input.is_key_pressed(KEY_1): switch_mode(0)
	elif Input.is_key_pressed(KEY_2): switch_mode(1)
	elif Input.is_key_pressed(KEY_3): switch_mode(2)
	if Input.is_action_just_pressed("interact") and interact_ray.is_colliding():
		var hit := interact_ray.get_collider()
		if hit and hit.has_method("interact"): hit.interact(self)
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and bell_cooldown <= 0.0:
		use_hand_bell()

func switch_mode(new_mode: int) -> void:
	if mode != new_mode:
		mode = new_mode
		GameState.set_mode(modes[mode])

func use_hand_bell() -> void:
	bell_cooldown = 0.55
	var tw := create_tween()
	tw.tween_property(hand_bell, "rotation:x", -0.45, 0.08)
	tw.tween_property(hand_bell, "rotation:x", 0.0, 0.18)
	if mode == 0:
		if interact_ray.is_colliding() and interact_ray.get_collider().has_method("hit_by_strike"):
			interact_ray.get_collider().hit_by_strike(-head.global_basis.z)
		for w in get_tree().get_nodes_in_group("wardens"):
			if global_position.distance_to(w.global_position) <= strike_range: w.apply_knockback((w.global_position - global_position).normalized())
	elif mode == 1:
		mute_timer = 4.0; GameState.mute_active = true; GameState.post_message("Mute aura active")
	elif mode == 2:
		for c in get_tree().get_nodes_in_group("lure_chimes"):
			if global_position.distance_to(c.global_position) < 18.0 and c.has_method("toll"): c.toll(); break
