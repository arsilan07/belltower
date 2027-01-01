extends Node

signal state_changed
signal message_posted(text: String)

const LEVELS: Array[String] = [
	"res://scenes/levels/level_01.tscn",
	"res://scenes/levels/level_02.tscn",
	"res://scenes/levels/level_03.tscn",
	"res://scenes/levels/level_04.tscn",
	"res://scenes/levels/level_05.tscn",
	"res://scenes/levels/level_06.tscn",
	"res://scenes/levels/level_07.tscn",
]

const LEVEL_NAMES: Array[String] = [
	"Outer Gatehouse",
	"Cloister Walk",
	"Stone Kitchen",
	"Archive Loft",
	"Foundry Yard",
	"Chime Bridge",
	"Summit Belfry",
]

var current_level_index: int = 0
var keys_held: Array[String] = []
var current_mode: String = "Strike"
var objective_text: String = "Ring the main bronze bell"
var mute_active: bool = false

func reset_level_items() -> void:
	keys_held.clear()
	mute_active = false
	objective_text = "Ring the main bronze bell"
	state_changed.emit()

func add_key(key_id: String) -> void:
	if not keys_held.has(key_id):
		keys_held.append(key_id)
		post_message("Picked up key: %s" % key_id)
		state_changed.emit()

func has_key(key_id: String) -> bool:
	return keys_held.has(key_id)

func set_mode(mode_name: String) -> void:
	current_mode = mode_name
	state_changed.emit()

func set_objective(text: String) -> void:
	objective_text = text
	state_changed.emit()

func post_message(text: String) -> void:
	message_posted.emit(text)

func sync_current_level() -> void:
	var scene := get_tree().current_scene
	if scene and LEVELS.has(scene.scene_file_path):
		current_level_index = LEVELS.find(scene.scene_file_path)

func get_current_level_name() -> String:
	sync_current_level()
	if current_level_index >= 0 and current_level_index < LEVEL_NAMES.size():
		return LEVEL_NAMES[current_level_index]
	return "Belltower"

func start_new_game() -> void:
	load_level(0)

func load_level(index: int) -> void:
	if index < 0 or index >= LEVELS.size():
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
		return
	current_level_index = index
	reset_level_items()
	get_tree().change_scene_to_file(LEVELS[index])

func next_level() -> void:
	sync_current_level()
	load_level(current_level_index + 1)

func restart_level() -> void:
	sync_current_level()
	load_level(current_level_index)
