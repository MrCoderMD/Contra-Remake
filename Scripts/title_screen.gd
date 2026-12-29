extends Node2D
var cheat_time:=0
func _ready() -> void:
	var game=Config.load_game_settings()
	$BgMusic.volume_linear=game["music_volume"]/100.0
	var tween=create_tween()
	tween.tween_property($Title,"position:x",-320,1.0).as_relative()
	await tween.finished
	$BgMusic.play()
	$Control.visible=true
	$Title/CheatButton.disabled=false

func _on_settings_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/settings.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/stage_transition.tscn")


func _on_cheat_button_pressed() -> void:
	cheat_time+=1
	if cheat_time==10:
		Global.lives=30
		$BgMusic.stream=load("res://Sounds/1-up.mp3")
		$BgMusic.play()
