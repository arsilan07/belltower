extends Node3D

@onready var play_button: Button = $UI/Panel/PlayButton
@onready var quit_button: Button = $UI/Panel/QuitButton
@onready var title_label: Label = $UI/Panel/Title
@onready var subtitle_label: Label = $UI/Panel/Subtitle
@onready var menu_camera: Camera3D = $MenuCamera
@onready var sun_light: DirectionalLight3D = $SunLight

var base_cam_pos: Vector3
var base_cam_rot: Vector3
var sway_time: float = 0.0

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	base_cam_pos = menu_camera.position
	base_cam_rot = menu_camera.rotation
	title_label.text = "BELLTOWER"
	subtitle_label.text = "Alpine Monastery & Clockwork Spire"
	play_button.pressed.connect(_on_play_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	play_button.grab_focus()

func _process(delta: float) -> void:
	sway_time += delta * 0.45
	menu_camera.position.x = base_cam_pos.x + sin(sway_time) * 0.25
	menu_camera.position.y = base_cam_pos.y + cos(sway_time * 0.7) * 0.1
	menu_camera.rotation.y = base_cam_rot.y + sin(sway_time * 0.5) * 0.02

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		_on_play_pressed()
	elif event.is_action_pressed("ui_cancel"):
		_on_quit_pressed()

func _on_play_pressed() -> void:
	set_menu_enabled(false)
	GameState.start_new_game()

func _on_quit_pressed() -> void:
	get_tree().quit()

func set_menu_enabled(enabled: bool) -> void:
	play_button.disabled = not enabled
	quit_button.disabled = not enabled

func set_sun_energy(energy: float) -> void:
	if sun_light:
		sun_light.light_energy = clampf(energy, 0.4, 2.5)

func get_menu_title() -> String:
	return title_label.text

func is_menu_ready() -> bool:
	return is_inside_tree() and not play_button.disabled

func reset_camera() -> void:
	sway_time = 0.0
	menu_camera.position = base_cam_pos
	menu_camera.rotation = base_cam_rot
