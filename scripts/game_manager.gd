extends Node

@onready var points_label: Label = %PointsLabel
@export var hearts : Array[Node]
@onready var game_over_panel: Panel = %GameOverPanel

var points = 0
var lives = 3

func _ready():
	add_to_group("GameManager")
	points_label.text = "Points : 0"

func add_point():
	points += 1
	points_label.text = "Points : " + str(points)
	print("Current Points:", points)

func decrease_health():
	lives -= 1
	print("Lives:", lives)

	for i in range(hearts.size()):
		if i < lives:
			hearts[i].show()
		else:
			hearts[i].hide()

	if lives <= 0:
		_on_game_over()

func _on_game_over():
	get_tree().paused = true
	game_over_panel.show()
	_save_points()

func _save_points():
	if PlayerData.current_player.is_empty():
		print("No logged-in player → cannot save points")
		return

	var new_total = int(PlayerData.current_player.get("points", 0)) + points
	PlayerData.current_player["points"] = new_total

	print("Saving Points to DB:", new_total)

	LoginManager.update_points(PlayerData.current_player["id"], new_total)
