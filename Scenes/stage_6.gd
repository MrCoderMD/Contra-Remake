extends HLevel

const bullet=preload("res://Scenes/bullet_6.tscn")

const purifirex=[1056,1184,1280,1344,1512,1664,1776,1904,2064,2104,2160,2232,2336,2480,2616,0]
@onready var purifires=$FireTriggers.get_children()
@onready var boss: SolidEnemy = $Gordea
@onready var shader:ShaderMaterial=$TileMapLayer.material


var cur_fire:=0

func _ready() -> void:
	max_lvl_x=3040
	super()
	bill.connect("timer_start",on_start_timer)
	bill.connect("timer_stop",on_stop_timer)
	$Gordea.connect("stage_clear",finish_stage)
		
func _on_firetrigger_1_body_entered(_body: Node2D) -> void:
	if purifires[cur_fire] is Area2D:
		purifires[cur_fire].activate()
	else:	
		for fire in purifires[cur_fire].get_children():
			fire.activate()
			await get_tree().create_timer(fire.length/12.5).timeout
	cur_fire+=1
	$Firetrigger1.global_position.x=purifirex[cur_fire]

func finish_stage():
	var tween=create_tween()
	tween.tween_property($ColorRect,"size:y",73,0.75)
	await tween.finished
	tween.kill()
	$CameraFollower/BgMusic.stream=load("res://Sounds/area-clear.mp3")
	$CameraFollower/BgMusic.play()
	$StaticBody2D.queue_free()
	bill.direction.x=1

func _on_bullet_kill_zone_area_entered(area: Area2D) -> void:
	if area is EnemyBullet or area is PlayerBullet:
		area.queue_free()


func _on_change_color_body_entered(_body: Node2D) -> void:
	shader.set_shader_parameter("boss_area",true)
	$ChangeColor.queue_free()
