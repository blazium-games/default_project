extends Control

signal restart_pressed
signal main_menu_pressed

@onready var score_label: Label = $Center/VBox/ScoreLabel

func set_final_score(value: int) -> void:
	if score_label:
		score_label.text = "Final Score: %d" % value

func _ready() -> void:
	var restart_btn: Button = $Center/VBox/RestartButton
	var menu_btn: Button = $Center/VBox/MainMenuButton
	if restart_btn:
		restart_btn.pressed.connect(func(): restart_pressed.emit())
	if menu_btn:
		menu_btn.pressed.connect(func(): main_menu_pressed.emit())
