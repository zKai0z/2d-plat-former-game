extends Node

func register_player(name: String, password: String) -> bool:
	name = name.strip_edges()
	password = password.strip_edges()

	if name == "" or password == "":
		return false
	
	
	var exists = Database.fetch_player(name, "")
	
	for row in exists:
		if row.has("name") and row["name"] == name:
			return false

	var sql = "INSERT INTO player (name, password, points) VALUES (?, ?, 0)"
	return Database.execute(sql, [name, password])


func login_player(name: String, password: String) -> Dictionary:
	name = name.strip_edges()
	password = password.strip_edges()

	var result: Array = Database.fetch_player(name, password)

	if result.size() > 0:
		return result[0]

	return {}


func update_points(id: int, new_points: int) -> bool:
	if id == null:
		return false
	var sql = "UPDATE player SET points = ? WHERE id = ?"
	return Database.execute(sql, [new_points, id])


func get_all_players() -> Array:
	return Database.fetch_all_players()
