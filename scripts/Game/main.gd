extends Node2D

@onready var score_label = $UI/PointsLabel
	

var paused := false

func _on_point_button_pressed() -> void:
	GameState.score += 1
	update_ui()
	
func update_ui():
	score_label.text = "Points: %d" % GameState.score
