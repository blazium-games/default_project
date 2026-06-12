extends Control

signal resume_pressed
signal restart_pressed
signal main_menu_pressed

func _ready() -> void:
	var resume_btn: Button = $Center/VBox/ResumeButton
	var restart_btn: Button = $Center/VBox/RestartButton
	var menu_btn: Button = $Center/VBox/MainMenuButton
	if resume_btn:
		resume_btn.pressed.connect(func(): resume_pressed.emit())
	if restart_btn:
		restart_btn.pressed.connect(func(): restart_pressed.emit())
	if menu_btn:
		menu_btn.pressed.connect(func(): main_menu_pressed.emit())
