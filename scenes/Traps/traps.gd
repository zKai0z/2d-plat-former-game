extends Node

@onready var game_over_panel: Panel = %GameOverPanel

func _on_spikes_body_entered(body: Node2D) -> void:
	if (body.name == "CharacterBody2D"):
		get_tree().paused = true
		game_over_panel.show()


func _on_saw_body_entered(body: Node2D) -> void:
	if (body.name == "CharacterBody2D"):
		get_tree().paused = true
		game_over_panel.show()
