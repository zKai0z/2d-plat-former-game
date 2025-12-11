extends Area2D

@onready var finish_panel: Panel = %FinishPanel

func _on_body_entered(body: Node2D) -> void:
	if body.name == "CharacterBody2D":
		print("Player reached finish!")

		var gm = get_tree().get_first_node_in_group("GameManager")
		if gm:
			print("Saving points on finish:", gm.points)
			gm._save_points()

		get_tree().paused = true
		finish_panel.show()
