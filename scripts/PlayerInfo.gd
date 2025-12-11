extends Control

@onready var name_label = $DisplayName
@onready var points_label = $DisplayPoints

func _ready():
	var p = PlayerData.current_player
	name_label.text = "Player: " + p.name
	points_label.text = "Points: " + str(p.points)
