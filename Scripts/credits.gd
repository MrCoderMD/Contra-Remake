extends CanvasLayer

func _on_button_pressed() -> void:
	Config.save_play_settings("hiscore",Global.hiscore)
	get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")
