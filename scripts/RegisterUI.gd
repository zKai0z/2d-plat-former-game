extends Control

@onready var username_field = $Username
@onready var password_field = $Password
@onready var result_label = $ResultLabel

func _on_RegisterButton_pressed():
	var name = username_field.text
	var password = password_field.text

	var ok = LoginManager.register_player(name, password)

	if ok:
		result_label.text = "Registered Successfully!"
	else:
		result_label.text = "Register Failed!"
