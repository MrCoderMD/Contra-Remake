extends Node2D

func _ready() -> void:
	var game=Config.load_game_settings()
	$BgMusic.volume_linear=game["music_volume"]/100.0
	var tween=create_tween()
	tween.tween_property($Title,"position:x",-320,1.0).as_relative()
	await tween.finished
	$BgMusic.play()
	$Control.visible=true
	$Cursor.visible=true

func _on_settings_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/settings.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/stage_transition.tscn")
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_down"):
		$Cursor.position.y+=18
		if $Cursor.position.y>189:
			$Cursor.position.y=153
	elif event.is_action_pressed("ui_up"):
		$Cursor.position.y-=18
		if $Cursor.position.y<153:
			$Cursor.position.y=189
	elif event.is_action_pressed("ui_accept"):
		match $Cursor.position.y:
			153.0:
				_on_play_pressed()
			171.0:
				_on_settings_pressed()
			189.0:
				_on_quit_pressed()
