extends Control

@onready var lives=$MarginContainer/Lives
@onready var score=$MarginContainer/Score
@onready var stage=$MarginContainer/Stage

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.level+=1
	lives.text="REST "+str(Global.lives)
	score.text="  "+str(Global.score)+"\n\nHI "+str(Global.hiscore)
	stage.text="STAGE "+str(Global.level)+"\n\n"+Global.level_name[Global.level-1]
	await get_tree().create_timer(2.0).timeout
	get_tree().change_scene_to_file("res://Scenes/main_game.tscn")

func _on_fade_timer_timeout() -> void:
	score.visible=!score.visible
