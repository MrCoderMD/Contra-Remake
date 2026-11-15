extends Pseudo3DBoss

var cores:=4
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	$Enemies/BossCore.connect("core_destroyed",check_cores)
	$Enemies/BossCore2.connect("core_destroyed",check_cores)
	$Enemies/BossCore3.connect("core_destroyed",check_cores)
	$Enemies/BossCore4.connect("core_destroyed",check_cores)
	$Enemies/Garmakilma.connect("stage_clear",finish_stage)
	var tween=get_tree().create_tween()
	tween.tween_property($ColorRect,"modulate:a",0.0,0.5)

func finish_stage():
	$CameraFollower/StaticBody2D.queue_free()
	bill.direction.x=-1
	$CameraFollower/BgMusic.stream=load("res://Sounds/area-clear.mp3")
	$CameraFollower/BgMusic.play()

func _on_bullet_kill_zone_area_entered(area: Area2D) -> void:
	area.queue_free()

func check_cores():
	cores-=1
	if cores<=0:
		$Enemies/Garmakilma.visible=true
		$Enemies/Garmakilma.can_move=true
		$Enemies/Garmakilma.set_collision_layer_value(6,true)
		$Enemies/Garmakilma/ShootTimer.start(1.0)
		
func _on_ascend_body_entered(body: Node2D) -> void:
	body.visible=false
	body.direction.x=0
	$Dummy.visible=true
	var tween=get_tree().create_tween()
	tween.tween_property($Dummy,"position:y",-240,5.0)
	await tween.finished
	tween.kill()
