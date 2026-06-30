extends Node2D

@onready var buttons = [
	$VBoxContainer/SaveSlot1Button,
	$VBoxContainer/SaveSlot2Button,
	$VBoxContainer/SaveSlot3Button
]

func _ready():
	buttons[0].pressed.connect(func(): _on_slot_pressed(0))
	buttons[1].pressed.connect(func(): _on_slot_pressed(1))
	buttons[2].pressed.connect(func(): _on_slot_pressed(2))

	refresh_slots()


func refresh_slots():
	for i in range(3):
		var data = SaveManager.load_save(i)

		if data.is_empty():
			buttons[i].text = "New +"
		else:
			buttons[i].text = "Points: %s" % data.get("points", 0)


func _on_slot_pressed(slot: int) -> void:
	var data = SaveManager.load_save(slot)

	GameState.current_slot = slot

	if data.is_empty():
		GameState.score = 0
	else:
		GameState.score = data.get("points", 0)

	get_tree().change_scene_to_file("res://scenes/Game/Main.tscn")


func _on_backbutton_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Menu/MainMenu.tscn")
