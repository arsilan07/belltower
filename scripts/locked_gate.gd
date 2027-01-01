extends StaticBody3D

@export var required_key_id: String = "gate_key"
@export var open_offset: Vector3 = Vector3(0.0, 2.9, 0.0)
@export var open_duration: float = 0.7

@onready var bars: Node3D = $Bars
@onready var collision: CollisionShape3D = $Collision
@onready var interact_area: Area3D = $InteractArea

var is_open: bool = false
var player_near: bool = false
var closed_pos: Vector3

func _ready() -> void:
	closed_pos = bars.position
	interact_area.body_entered.connect(_on_body_entered)
	interact_area.body_exited.connect(_on_body_exited)

func _process(_delta: float) -> void:
	if player_near and not is_open and Input.is_action_just_pressed("interact"):
		try_unlock()

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		player_near = true
		if not is_open:
			if GameState.has_key(required_key_id):
				GameState.post_message("Press [E] to unlock gate")
			else:
				GameState.post_message("Locked — requires %s" % required_key_id)

func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		player_near = false

func try_unlock() -> void:
	if is_open:
		return
	if not GameState.has_key(required_key_id):
		GameState.post_message("Need key: %s" % required_key_id)
		return
	open_gate()

func open_gate() -> void:
	is_open = true
	collision.disabled = true
	GameState.post_message("Gate unlocked")
	var tw := create_tween()
	tw.tween_property(bars, "position", closed_pos + open_offset, open_duration)

func interact(_player: Node) -> void:
	try_unlock()

func get_prompt() -> String:
	if is_open:
		return ""
	return "[E] Unlock Gate" if GameState.has_key(required_key_id) else "Locked"

func reset_gate() -> void:
	is_open = false
	collision.disabled = false
	bars.position = closed_pos
