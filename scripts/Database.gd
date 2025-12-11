extends Node

var db: SQLite

func _ready():
	db = SQLite.new()
	db.path = "user://playerdata.db"

	if db.open_db():
		print("Opened database successfully:", ProjectSettings.globalize_path(db.path))
	else:
		print("❌ Failed to open database!")
		return

	var create_table = """
	CREATE TABLE IF NOT EXISTS player (
		id INTEGER PRIMARY KEY AUTOINCREMENT,
		name TEXT UNIQUE NOT NULL,
		password TEXT NOT NULL,
		points INTEGER DEFAULT 0
	);
	"""
	db.query(create_table)
	print("DB Ready:", ProjectSettings.globalize_path(db.path))


func execute(sql: String, params: Array = []) -> bool:
	if params.is_empty():
		return db.query(sql)
	return db.query_with_bindings(sql, params)


func fetch_player(name: String, password: String) -> Array:
	var sql = "SELECT * FROM player WHERE name = ? AND password = ?"
	if db.query_with_bindings(sql, [name, password]):
		return db.query_result 
	return []

func fetch_all_players() -> Array:
	var sql = "SELECT id, name, points FROM player ORDER BY points DESC"
	var ok := db.query(sql)
	if ok:
		return db.query_result
	return []


func close():
	db.close_db()
	print("🔒 DB Closed")
