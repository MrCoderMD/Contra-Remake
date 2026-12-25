extends Node2D

const Blast=preload("res://Scenes/blasts.tscn")
@onready var sound=Config.load_game_settings()

func _ready() -> void:
	$AudioStreamPlayer2D.volume_linear=sound["music_volume"]*0.01
	$BaseExplosion.volume_linear=sound["music_volume"]*0.01

func explode(pos:Vector2):
	var blast=Blast.instantiate()
	blast.global_position=pos
	blast.get_node("Explode").volume_linear=sound["music_volume"]*0.01
	add_child(blast)

func finish():
	var tween=create_tween()
	tween.tween_property($AudioStreamPlayer2D,"volume_linear",0,3.0)
	await tween.finished
	tween.kill()
	get_tree().change_scene_to_file("res://Scenes/credits.tscn")
