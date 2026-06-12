extends Control

signal start_pressed
signal settings_pressed
signal quit_pressed

func _ready() -> void:
	var start_btn: Button = $Center/VBox/StartButton
	var settings_btn: Button = $Center/VBox/SettingsButton
	var quit_btn: Button = $Center/VBox/QuitButton
	if start_btn:
		start_btn.pressed.connect(func(): start_pressed.emit())
	if settings_btn:
		settings_btn.pressed.connect(func(): settings_pressed.emit())
	if quit_btn:
		quit_btn.pressed.connect(func(): quit_pressed.emit())
