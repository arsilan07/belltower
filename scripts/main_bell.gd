extends Node3D

@export var next_delay: float = 1.6

@onready var bell_body: MeshInstance3D = $BellBody
@onready var clapper: MeshInstance3D = $Clapper
@onready var ring_area: Area3D = $RingArea

var rung: bool = false
var player_in_range: bool = false

func _ready() -> void:
	ring_area.body_entered.connect(_on_body_entered)
	ring_area.body_exited.connect(_on_body_exited)

func _process(_delta: float) -> void:
	if player_in_range and not rung and Input.is_action_just_pressed("interact"):
		ring_bell()

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		player_in_range = true
		if not rung:
			GameState.post_message("Press [E] to ring the Main Bell")

func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		player_in_range = false

func ring_bell() -> void:
	rung = true
	GameState.post_message("%s cleared!" % GameState.get_current_level_name())
	var tw := create_tween()
	tw.tween_property(bell_body, "rotation:z", 0.28, 0.16)
	tw.parallel().tween_property(clapper, "rotation:z", -0.35, 0.16)
	tw.tween_property(bell_body, "rotation:z", -0.22, 0.22)
	tw.parallel().tween_property(clapper, "rotation:z", 0.28, 0.22)
	tw.tween_property(bell_body, "rotation:z", 0.0, 0.25)
	tw.parallel().tween_property(clapper, "rotation:z", 0.0, 0.25)
	await get_tree().create_timer(next_delay).timeout
	GameState.next_level()

func hit_by_strike(_dir: Vector3) -> void:
	if not rung:
		ring_bell()

func interact(_player: Node) -> void:
	if not rung:
		ring_bell()

func get_prompt() -> String:
	return "" if rung else "[E] Ring Main Bell"

func is_rung() -> bool:
	return rung

func reset_bell() -> void:
	rung = false
	bell_body.rotation = Vector3.ZERO
	clapper.rotation = Vector3.ZERO
