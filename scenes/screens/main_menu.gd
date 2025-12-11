extends Node

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/screens/Zones.tscn")

func _on_settings_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/screens/settings.tscn")

func _on_achivements_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/screens/achivements.tscn")


func _on_leaderboard_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/screens/Learderboard.tscn")
