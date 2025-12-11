extends Node

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/screens/main_menu.tscn")

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Zones/zone1/zone1_levels.tscn")

func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Zones/zone2/zone2_levels.tscn")
