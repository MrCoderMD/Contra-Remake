extends HLevel

@onready var boss: AreaEnemy = $Heart
var Ball=preload("res://Scenes/cotton_ball.tscn")

var capsule_triggers=[192,1120,0]
var capsules=[[Global.Weapons.M,Global.Weapons.B],Global.Weapons.S]
var capsule_y=[[80,160],176]
var trigger_idx:=0


func _ready() -> void:
	super()
	max_lvl_x=2656
	boss.connect("stage_clear",finish_stage)

func finish_stage():
	$CameraFollower/BgMusic.stream=load("res://Sounds/11. Triumphal Return 2 (All Stage Clear).mp3")
	$CameraFollower/BgMusic.play()
	$Stop.set_collision_layer_value(4,true)
	await $CameraFollower/BgMusic.finished
	
