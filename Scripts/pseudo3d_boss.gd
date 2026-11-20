extends Level
class_name Pseudo3DBoss

func _ready() -> void:
	$Enemies/BossCore.connect("core_destroyed",check_cores)
	$Enemies/BossCore2.connect("core_destroyed",check_cores)
	$Enemies/BossCore3.connect("core_destroyed",check_cores)
	$Enemies/BossCore4.connect("core_destroyed",check_cores)
	self.boss.connect("stage_clear",finish_stage)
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
	
func check_cores():
	self.cores-=1
	if self.cores<=0:
		self.boss.visible=true
		self.boss.can_move=true
		self.boss.set_collision_layer_value(6,true)
		self.boss.get_node("ShootTimer").start(1.0)
		
func finish_stage():
	for turret in $Enemies.get_children():
		if turret.get_collision_layer_value(6):
			turret.death()
	$CameraFollower/StaticBody2D.queue_free()
	bill.direction.x=-1
	$CameraFollower/BgMusic.stream=load("res://Sounds/area-clear.mp3")
	$CameraFollower/BgMusic.play()
