extends Node

@onready var players_list: VBoxContainer = $RanksPanel/PlayersList

const ROW_SCENE := preload("res://scenes/screens/player_row.tscn")

func _ready():
	load_leaderboard()

func load_leaderboard():
	if players_list == null:
		print("❌ PlayersList not found in scene!")
		return

	clear_children(players_list)

	var players = LoginManager.get_all_players()
	if players.is_empty():
		print("No players found in DB")
		return

	var rank := 1
	for p in players:
		var row = ROW_SCENE.instantiate()
		row.get_node("PlayerRow/Rank").text = str(rank) + "."
		row.get_node("PlayerRow/Name").text = p.get("name", "Unknown")
		row.get_node("PlayerRow/Points").text = str(p.get("points", 0))
		players_list.add_child(row)
		rank += 1

func clear_children(node: Node):
	for child in node.get_children():
		child.queue_free()


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/screens/main_menu.tscn")
