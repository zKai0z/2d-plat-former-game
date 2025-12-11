extends Control

@onready var username_field = %LoginName
@onready var password_field = %LoginPassword

func _on_LoginButton_pressed():
	var name = username_field.text
	var password = password_field.text

	var result = LoginManager.login_player(name, password)

	if result.size() > 0:
		print("Logged in:", result)
		get_tree().change_scene_to_file("res://scenes/PlayerInfo.tscn")
		PlayerData.current_player = result 
