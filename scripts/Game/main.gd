extends Node2D

#@onready var score_label = $UI/PointsLabel
@onready var pause_menu = $UI/PauseMenu

var paused := false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	pause_menu.process_mode = Node.PROCESS_MODE_WHEN_PAUSED

	pause_menu.visible = false
	update_ui()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		toggle_pause()


func toggle_pause() -> void:
	paused = !paused
	get_tree().paused = paused
	pause_menu.visible = paused


func _on_point_button_pressed() -> void:
	GameState.score += 1
	update_ui()


func update_ui() -> void:
	#score_label.text = "Points: %d" % GameState.score
	pass

func _on_resume_button_pressed() -> void:
	toggle_pause()


func _on_save_and_quit_button_pressed() -> void:
	SaveManager.save_game(GameState.current_slot, GameState.score)

	paused = false
	get_tree().paused = false
	pause_menu.visible = false

	get_tree().change_scene_to_file("res://scenes/Menu/MainMenu.tscn")
