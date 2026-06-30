extends Node

const SAVE_PATH := "user://save_"

func save_exists(slot: int) -> bool:
	return FileAccess.file_exists(SAVE_PATH + str(slot) + ".json")

func load_save(slot: int) -> Dictionary:
	var path = SAVE_PATH + str(slot) + ".json"

	if not FileAccess.file_exists(path):
		return {}

	var file = FileAccess.open(path, FileAccess.READ)
	var content = file.get_as_text()

	if content.strip_edges() == "":
		return {}

	var data = JSON.parse_string(content)
	if data == null:
		return {}

	return data

func save_game(slot: int, points: int):
	var data = {
		"points": points
	}

	var file = FileAccess.open(SAVE_PATH + str(slot) + ".json", FileAccess.WRITE)
	file.store_string(JSON.stringify(data))

func is_slot_empty(slot: int) -> bool:
	var data = load_save(slot)
	return data.is_empty()
