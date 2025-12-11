extends Node

@onready var finish_panel: Panel = %FinishPanel
@onready var next_level_button: Button = $FinishPanel/Buttons/NextLevel

var game_manager: Node = null

func _ready() -> void:
	game_manager = get_tree().current_scene.get_node("GameManager")
	_update_next_level_visibility()
	_save_points_to_db()

func _update_next_level_visibility() -> void:
	var current_scene_path = get_tree().current_scene.scene_file_path
	var name = current_scene_path.get_file().get_basename()
	
	var zone_folder = current_scene_path.get_base_dir().get_file()

	var level_num := name.trim_prefix("level").to_int()
	var next_level = "res://scenes/Zones/" + zone_folder + "/level" + str(level_num + 1) + ".tscn"
	print(next_level)

	if ResourceLoader.exists(next_level):
		next_level_button.show()
	else:
		next_level_button.hide()


func _on_to_levels_select_pressed() -> void:
	get_tree().paused = false

	var current_scene_path = get_tree().current_scene.scene_file_path
	var zone_folder = current_scene_path.get_base_dir().get_file()

	var level_select_scene = "res://scenes/Zones/" + zone_folder + "/" + zone_folder + "_levels.tscn"

	if ResourceLoader.exists(level_select_scene):
		get_tree().change_scene_to_file(level_select_scene)
	else:
		print("Level Select scene not found!")


func _on_leaderboard_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/screens/Learderboard.tscn")


func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
	finish_panel.hide()


func _on_next_level_pressed() -> void:
	get_tree().paused = false

	var current_scene_path = get_tree().current_scene.scene_file_path
	var name = current_scene_path.get_file().get_basename()
	
	var zone_folder = current_scene_path.get_base_dir().get_file()


	var level_num := name.trim_prefix("level").to_int()
	level_num += 1

	var next_scene = "res://scenes/Zones/" + zone_folder + "/level" + str(level_num) + ".tscn"

	if ResourceLoader.exists(next_scene):
		get_tree().change_scene_to_file(next_scene)
	else:
		next_level_button.hide()

func _save_points_to_db():
	if game_manager and game_manager.has_method("_save_points"):
		game_manager._save_points()
		print("🏁 Level Complete → Points saved")
	else:
		print("⚠️ GameManager not found in scene!")
