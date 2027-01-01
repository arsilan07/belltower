extends CanvasLayer

@onready var crosshair: ColorRect = $Crosshair
@onready var level_label: Label = $LevelLabel
@onready var mode_label: Label = $ModeLabel

var toast_label: Label
var mute_badge: Label
var toast_timer: float = 0.0

func _ready() -> void:
	toast_label = Label.new()
	toast_label.anchor_left = 0.5
	toast_label.anchor_right = 0.5
	toast_label.anchor_top = 0.14
	toast_label.offset_left = -260.0
	toast_label.offset_right = 260.0
	toast_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	toast_label.add_theme_font_size_override("font_size", 18)
	toast_label.add_theme_color_override("font_color", Color(0.96, 0.92, 0.82, 1.0))
	toast_label.visible = false
	add_child(toast_label)

	mute_badge = Label.new()
	mute_badge.anchor_left = 1.0
	mute_badge.anchor_right = 1.0
	mute_badge.offset_left = -200.0
	mute_badge.offset_top = 20.0
	mute_badge.offset_right = -24.0
	mute_badge.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	mute_badge.add_theme_font_size_override("font_size", 16)
	mute_badge.add_theme_color_override("font_color", Color(0.76, 0.82, 0.72, 1.0))
	mute_badge.text = "MUTE ACTIVE"
	mute_badge.visible = false
	add_child(mute_badge)

	GameState.state_changed.connect(refresh_hud)
	GameState.message_posted.connect(show_toast)
	refresh_hud()

func _process(delta: float) -> void:
	mute_badge.visible = GameState.mute_active
	crosshair.visible = Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED
	if toast_timer > 0.0:
		toast_timer = maxf(0.0, toast_timer - delta)
		if toast_timer <= 0.0:
			toast_label.visible = false

func refresh_hud() -> void:
	level_label.text = "%s — %s" % [GameState.get_current_level_name(), GameState.objective_text]
	var mode_tag := "[1] Strike   [2] Mute   [3] Toll"
	var key_note := ""
	if not GameState.keys_held.is_empty():
		key_note = "   |   Keys: %d" % GameState.keys_held.size()
	mode_label.text = "%s   |   Active: %s%s" % [mode_tag, GameState.current_mode, key_note]

func show_toast(text: String) -> void:
	toast_label.text = text
	toast_label.visible = true
	toast_timer = 3.0

func hide_toast() -> void:
	toast_timer = 0.0
	toast_label.visible = false
