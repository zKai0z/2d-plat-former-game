extends Node

@onready var game_over_panel: Panel = %GameOverPanel

func _on_main_menu_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/screens/main_menu.tscn")


func _on_levels_pressed() -> void:
	get_tree().paused = false

	var current_scene_path = get_tree().current_scene.scene_file_path
	var zone_folder = current_scene_path.get_base_dir().get_file() 
	
	var level_select_scene = "res://scenes/Zones/" + zone_folder + "/" + zone_folder + "_levels.tscn"

	if ResourceLoader.exists(level_select_scene):
		get_tree().change_scene_to_file(level_select_scene)
	else:
		print("Level Select scene not found!")


func _on_restart_pressed() -> void:
	game_over_panel.hide()
	get_tree().paused = false
	get_tree().reload_current_scene()
