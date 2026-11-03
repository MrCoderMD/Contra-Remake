extends Node2D
class_name Level

const blast:=preload("res://Scenes/blasts.tscn")
const blast2:=preload("res://Scenes/blasts_2.tscn")

@onready var bill=self.get_node("Bill")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_sound()
	await get_tree().create_timer(0.5).timeout
	
func _process(_delta: float) -> void:
	if self is not Pseudo3d:
		if bill.global_position.y>self.get_node("CameraFollower/Camera2D").global_position.y+120:
			if !bill.fell:
				bill.fell=true
				if bill.state!=bill.get_node("StateMachine/Death"):
					bill.get_node("StateMachine/Death").enter()

func resume_music():
	self.get_node("CameraFollower/BgMusic").play()

func set_sound():
	var sound=Config.load_game_settings()
	self.get_node("CameraFollower/BgMusic").volume_linear=sound["music_volume"]*0.01
