extends SceneTree

func _initialize() -> void:
	call_deferred("_check_startup")

func _check_startup() -> void:
	var scene: PackedScene = load(ProjectSettings.get_setting("application/run/main_scene"))
	if scene == null:
		quit(1)
		return
	var starter := scene.instantiate()
	root.add_child(starter)
	var menu: Control = starter.get_node("MainMenu")
	var hud: Control = starter.get_node("Hud")
	if not menu.visible or hud.visible or not hud.has_method("set_score"):
		quit(1)
		return
	menu.get_node("Center/VBox/StartButton").emit_signal("pressed")
	if menu.visible or not hud.visible:
		quit(1)
		return
	hud.get_node("Back").emit_signal("pressed")
	if not menu.visible or hud.visible:
		quit(1)
		return
	print("Starter menu and HUD passed")
	quit(0)
