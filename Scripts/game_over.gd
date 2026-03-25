extends CanvasLayer

@onready var score=$MarginContainer/Score

func _on_fade_timer_timeout() -> void:
	score.visible=!score.visible


func _on_continue_pressed() -> void:
	Global.lives=3
	get_tree().change_scene_to_file("res://Scenes/stage_transition.tscn")

func _on_end_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")
