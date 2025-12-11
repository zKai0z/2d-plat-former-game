extends RigidBody2D

@onready var game_manager: Node = %GameManager

func _on_area_2d_body_entered(body: Node2D) -> void:
	if (body.name == "CharacterBody2D"):
		var y_delta = position.y - body.position.y
		var x_delta = body.position.x - position.x
		
		print(y_delta)
		print(x_delta)
		if (y_delta > 33):
			print("Destroy Enemies")
			queue_free()
			body.jump()
		else:
			print("Health decrease")
			body.take_damage()
			game_manager.decrease_health()
			if (x_delta > 50):
				body.jump_side(200)
			else:
				body.jump_side(-200)
