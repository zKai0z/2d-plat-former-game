extends Node

@onready var pause_panel = %PausePanel
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var esc_pressed = Input.is_action_just_pressed("pause")
	if (esc_pressed == true):
		get_tree().paused = true
		pause_panel.show()


func _on_resume_pressed():
	pause_panel.hide()
	get_tree().paused = false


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
