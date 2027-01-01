extends StaticBody3D

@export_multiline var hint_text: String = "Use [1] Strike to shatter cracked mortar."
@export var objective_update: String = ""
@export var lectern_title: String = "Monastery Note"

@onready var read_area: Area3D = $ReadArea
@onready var note_page: MeshInstance3D = $Desk/NotePage

var player_near: bool = false
var has_been_read: bool = false
var pulse_time: float = 0.0

func _ready() -> void:
	read_area.body_entered.connect(_on_body_entered)
	read_area.body_exited.connect(_on_body_exited)

func _process(delta: float) -> void:
	if not has_been_read:
		pulse_time += delta * 2.5
		note_page.position.y = 0.05 + sin(pulse_time) * 0.004
	if player_near and Input.is_action_just_pressed("interact"):
		show_hint()

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		player_near = true
		GameState.post_message("Press [E] to read %s" % lectern_title)

func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		player_near = false

func show_hint() -> void:
	has_been_read = true
	note_page.position.y = 0.05
	GameState.post_message("%s: %s" % [lectern_title, hint_text])
	if not objective_update.is_empty():
		GameState.set_objective(objective_update)

func interact(_player: Node) -> void:
	show_hint()

func get_prompt() -> String:
	return "[E] Read %s" % lectern_title

func set_hint(text: String) -> void:
	hint_text = text

func get_hint() -> String:
	return hint_text

func was_read() -> bool:
	return has_been_read

func reset_lectern() -> void:
	has_been_read = false
	player_near = false
	note_page.position.y = 0.05

func is_player_near() -> bool:
	return player_near
