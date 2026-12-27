extends Control

func _ready() -> void:
	# Leave the reusable menu intact until this project has a settings screen.
	$MainMenu/Center/VBox/SettingsButton.hide()
	_show_menu()

func _start() -> void:
	$MainMenu.hide()
	$Hud.show()
	$Hud/Back.grab_focus()

func _show_menu() -> void:
	$Hud.hide()
	$MainMenu.show()
	$MainMenu/Center/VBox/StartButton.grab_focus()

func _quit() -> void:
	get_tree().quit()
