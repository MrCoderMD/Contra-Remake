extends Node2D
class_name Level

const blast:=preload("res://Scenes/blasts.tscn")
const blast2:=preload("res://Scenes/blasts_2.tscn")
const Life:=preload("res://Scenes/life_count.tscn")

@onready var bill=self.get_node("Bill")
@onready var life_bar=self.get_node("CameraFollower/LifeBar")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_sound()
	bill.connect("life_count_update",update_life_count)
	update_life_count()
	if Global.lives>5:
		for i in 4:
			life_bar.add_child(Life.instantiate())
	await get_tree().create_timer(0.5).timeout

func resume_music():
	self.get_node("CameraFollower/BgMusic").play()

func set_sound():
	var sound=Config.load_game_settings()
	self.get_node("CameraFollower/BgMusic").volume_linear=sound["music_volume"]*0.01

func update_life_count():
	if Global.lives<5 and Global.lives>0:
		for life in life_bar.get_children():
			life.queue_free()
		for i in Global.lives-1:
			var life=Life.instantiate()
			life_bar.add_child(life)
	elif Global.lives==0:
		var gmovr=load("res://Scenes/game_over_icon.tscn").instantiate()
		life_bar.add_child(gmovr)
		
