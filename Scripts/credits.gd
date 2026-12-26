extends CanvasLayer

@onready var sound=Config.load_game_settings()

func _ready() -> void:
	$AudioStreamPlayer2D.volume_linear=sound["music_volume"]*0.01
	var tween=create_tween()
	tween.tween_property($ScrollContainer,"scroll_vertical",1000,84.24)


func _on_rich_text_label_meta_clicked(meta: Variant) -> void:
	if meta=="main_menu":
		get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")
	else:
		OS.shell_open(str(meta))
