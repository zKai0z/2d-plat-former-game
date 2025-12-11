extends Node

@onready var panel_login: Panel = %LoginPanel
@onready var panel_input: Panel = %AddPlayerPanel
@onready var panel_display: Panel = %PlayerInterfacePanel

@onready var login_name: LineEdit = %LoginName
@onready var login_password: LineEdit = %LoginPassword

@onready var name_input: LineEdit = %NameInput
@onready var password_input: LineEdit = %PasswordInput

@onready var name_label: Label = %DisplayName
@onready var points_label: Label = %DisplayPoints


func _ready():
	print("Settings Screen Loaded")

	if PlayerData.current_player.is_empty():
		show_login()
	else:
		update_display()
		show_display()



#region View Switching
func show_login():
	panel_login.show()
	panel_input.hide()
	panel_display.hide()

func show_register():
	panel_login.hide()
	panel_input.show()
	panel_display.hide()

func show_display():
	panel_login.hide()
	panel_input.hide()
	panel_display.show()
#endregion


func _on_login_pressed():
	var name = login_name.text.strip_edges()
	var password = login_password.text.strip_edges()

	print("🔍 Login Attempt:", name)

	var result: Dictionary = LoginManager.login_player(name, password)

	if result.is_empty():
		print("❌ Login Failed: user not found or wrong password")
		return

	print("✅ Login Success:", result)
	PlayerData.current_player = result
	update_display()
	show_display()


func _on_register_pressed():
	show_register()


func _on_save_pressed():
	var new_name = name_input.text.strip_edges()
	var new_password = password_input.text.strip_edges()

	if new_name == "" or new_password == "":
		print("❌ Missing input!")
		return

	print("📌 Register Attempt:", new_name)

	var ok = LoginManager.register_player(new_name, new_password)

	if ok:
		print("🎉 Registered Successfully:", new_name)
		PlayerData.current_player = LoginManager.login_player(new_name, new_password)
		update_display()
		show_display()
	else:
		print("⚠️ Username Taken or Error!")


func _on_edit_pressed():
	show_register()
	name_input.text = PlayerData.current_player.get("name", "")


func _on_logout_pressed():
	print("Logout")
	PlayerData.current_player = {}
	show_login()


func _on_back_pressed():
	get_tree().change_scene_to_file("res://scenes/screens/main_menu.tscn")


func update_display():
	var p = PlayerData.current_player

	name_label.text = "Name: " + p.get("name", "Unknown")

	# Handle missing points field safely
	points_label.text = "Point: " + str(p.get("points", 0))
