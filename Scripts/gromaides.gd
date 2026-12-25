extends AreaBoss

var base_hp:=32
var points:=10000
var projectile=preload("res://Scenes/boss_3_projectile.tscn")
@onready var music=$"../../CameraFollower/BgMusic"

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
		

func death_function():
	$Shoot.stop()
	$Explosion.process_mode=Node.PROCESS_MODE_INHERIT
	$Explosion.visible=true
	$OpenMouth.call_deferred("queue_free")
	$Gromaides.region_rect=Rect2(323,0,256,192)
	$"../../JumpPos".set_collision_mask_value(4,true)
	
