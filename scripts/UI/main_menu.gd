extends Node2D


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Menu/SaveSelect.tscn")

func _on_settings_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Menu/SettingsMenu.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()
