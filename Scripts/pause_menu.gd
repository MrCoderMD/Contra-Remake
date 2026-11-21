extends CanvasLayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$TextureRect.texture=get_tree().current_scene.get_node("SubViewportContainer/SubViewport").get_texture()

func _on_resume_pressed() -> void:
	get_tree().paused=false
	get_tree().current_scene.get_node("SubViewportContainer/SubViewport").get_child(0).set_sound()
	get_tree().current_scene.get_node("SubViewportContainer/SubViewport").get_child(0).bill.set_sfx()
	get_tree().current_scene.get_node("UI")._ready()
	self.queue_free()

func _on_main_menu_pressed() -> void:
	Config.save_play_settings("hiscore",Global.hiscore)
	Config.save_play_settings("level",Global.level)
	get_tree().paused=true
	get_tree().change_scene_to_file("res://Scenes/title_screen.tscn")

func _on_option_pressed() -> void:
	var settings=load("res://Scenes/settings.tscn").instantiate()
	self.add_child(settings)
	settings.is_child=true
