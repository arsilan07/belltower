extends Area3D

@export var key_id: String = "gate_key"
@export var key_display_name: String = "Bronze Gate Key"
@export var bob_height: float = 0.12
@export var spin_speed: float = 1.6

@onready var visual: Node3D = $KeyVisual

var start_y: float = 0.0
var elapsed: float = 0.0
var collected: bool = false
var player_near: bool = false

func _ready() -> void:
	start_y = visual.position.y
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _process(delta: float) -> void:
	if collected:
		return
	elapsed += delta
	visual.rotate_y(spin_speed * delta)
	visual.position.y = start_y + sin(elapsed * 2.5) * bob_height
	if player_near and Input.is_action_just_pressed("interact"):
		collect()

func _on_body_entered(body: Node3D) -> void:
	if collected:
		return
	if body.is_in_group("player"):
		player_near = true
		collect()

func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		player_near = false

func collect() -> void:
	if collected:
		return
	collected = true
	GameState.add_key(key_id)
	GameState.post_message("Collected %s" % key_display_name)
	visible = false
	set_deferred("monitoring", false)
	await get_tree().create_timer(0.1).timeout
	queue_free()

func interact(_player: Node) -> void:
	if not collected:
		collect()

func get_prompt() -> String:
	return "" if collected else "[E] Take %s" % key_display_name

func get_key_id() -> String:
	return key_id

func set_key_id(new_id: String) -> void:
	key_id = new_id

func is_collected() -> bool:
	return collected
