extends Node2D
class_name Level

const blast:=preload("res://Scenes/blasts.tscn")
const blast2:=preload("res://Scenes/blasts_2.tscn")

@onready var bill=self.get_node("Bill")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_sound()
	await get_tree().create_timer(0.5).timeout

func resume_music():
	self.get_node("CameraFollower/BgMusic").play()

func set_sound():
	var sound=Config.load_game_settings()
	self.get_node("CameraFollower/BgMusic").volume_linear=sound["music_volume"]*0.01
