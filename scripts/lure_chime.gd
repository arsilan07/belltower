extends Node3D

@export var lure_radius: float = 20.0
@export var cooldown_sec: float = 2.0

@onready var chime_mesh: MeshInstance3D = $Chime
@onready var target_area: Area3D = $TargetArea

var cooldown: float = 0.0
var sway_time: float = 0.0
var is_ringing: bool = false

func _ready() -> void:
	add_to_group("lure_chimes")
	target_area.body_entered.connect(_on_body_entered)

func _process(delta: float) -> void:
	if cooldown > 0.0:
		cooldown = maxf(0.0, cooldown - delta)
	if is_ringing:
		sway_time += delta * 10.0
		chime_mesh.rotation.z = sin(sway_time) * 0.24 * exp(-sway_time * 0.12)
		if sway_time > 14.0:
			is_ringing = false
			chime_mesh.rotation.z = 0.0

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player") and cooldown <= 0.0:
		toll()

func toll() -> void:
	if cooldown > 0.0:
		return
	cooldown = cooldown_sec
	sway_time = 0.0
	is_ringing = true
	alert_wardens()
	GameState.post_message("Chime tolled — Wardens alerted")

func alert_wardens() -> void:
	for warden in get_tree().get_nodes_in_group("wardens"):
		if global_position.distance_to(warden.global_position) <= lure_radius:
			if warden.has_method("investigate_sound"):
				warden.investigate_sound(global_position)

func interact(_player: Node) -> void:
	toll()

func hit_by_strike(_dir: Vector3) -> void:
	toll()

func get_prompt() -> String:
	return "[3] Toll Chime" if cooldown <= 0.0 else "Chime settling..."

func set_lure_radius(radius: float) -> void:
	lure_radius = maxf(4.0, radius)

func get_lure_radius() -> float:
	return lure_radius

func is_active() -> bool:
	return is_ringing
