extends AreaEnemy

var base_hp:=1
var points:=10000
var projectile=preload("res://Scenes/boss_3_projectile.tscn")
@onready var music=$"../CameraFollower/BgMusic"

func _on_shoot_timeout() -> void:
	self.set_collision_layer_value(6,true)
	$OpenMouth.visible=true
	$OpenMouth.play("open")
	await $OpenMouth.animation_finished
	var dirs=[-PI/6,0,PI/6]
	for dir in dirs:
		var inst=projectile.instantiate()
		inst.dir=Vector2(sin(dir),cos(dir))
		self.add_child(inst)
		inst.position=$CollisionShape2D.position
	await get_tree().create_timer(1.0).timeout
	if $OpenMouth:
		$OpenMouth.play("close")
		await $OpenMouth.animation_finished
		self.set_collision_layer_value(6,false)
		$OpenMouth.visible=false
		

func death():
	await super()
	$Shoot.stop()
	if $Arm1:
		$Arm1.call_deferred("death")
	if $Arm2:
		$Arm2.call_deferred("death")
	$Explosion.process_mode=Node.PROCESS_MODE_INHERIT
	$Explosion.visible=true
	$OpenMouth.call_deferred("queue_free")
	$Gromaides.region_rect=Rect2(323,0,256,192)
	for child in self.get_children():
		if child is Area2D:
			child.queue_free()
	level.bill.direction=Vector2.ZERO
	level.bill.has_control=false
	music.stream=load("res://Sounds/base-explosion.mp3")
	music.play()
	await music.finished
	await get_tree().create_timer(1.0).timeout
	$"../JumpPos".set_collision_mask_value(4,true)
	level.bill.direction.x=sign(get_viewport().get_camera_2d().global_position.x-level.bill.global_position.x)
	level.bill.get_node("StateMachine/Run").enter()
	music.stream=load("res://Sounds/area-clear.mp3")
	music.connect("finished",func():
		music.queue_free()
		get_tree().change_scene_to_file("res://Scenes/stage_transition.tscn"))
	music.play()
	
