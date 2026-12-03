extends Level
class_name Pseudo3DBoss

var Bullet=preload("res://Scenes/bullet_6.tscn")

func _ready() -> void:
	var tween=get_tree().create_tween()
	tween.tween_property($ColorRect,"modulate:a",0.0,0.5)

func _on_bullet_kill_zone_area_entered(area: Area2D) -> void:
	area.queue_free()
		
func _on_ascend_body_entered(body: Node2D) -> void:
	body.visible=false
	body.direction.x=0
	$Dummy.visible=true
	var tween=get_tree().create_tween()
	tween.tween_property($Dummy,"position:y",-240,5.0)
	await tween.finished
	tween.kill()
		
func finish_stage():
	for turret in $Enemies.get_children():
		if turret is AreaEnemy or turret is SolidEnemy:
			if turret.get_collision_layer_value(6):
				turret.death()
			elif turret.has_node("AnimatedSprite2D"):
				if turret.anim.sprite_frames.has_animation("dead") and turret.anim.animation!="dead":
					turret.death()
		else:
			turret.queue_free()
	bill.has_control=false
	bill.direction.x=0
	$CameraFollower/BgMusic.stream=load("res://Sounds/explode.mp3")
	$CameraFollower/BgMusic.play()
	await $CameraFollower/BgMusic.finished
	$CameraFollower/StaticBody2D.queue_free()
	bill.direction.x=-1
	$CameraFollower/BgMusic.stream=load("res://Sounds/area-clear.mp3")
	$CameraFollower/BgMusic.play()
