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
