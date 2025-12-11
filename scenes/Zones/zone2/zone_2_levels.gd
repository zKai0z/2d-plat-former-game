extends Node

#Back to Zones
func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/screens/Zones.tscn")

#levels
func _on_level_1_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Zones/zone2/level1.tscn")


func _on_level_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Zones/zone2/level2.tscn")


func _on_level_3_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Zones/zone2/level3.tscn")
