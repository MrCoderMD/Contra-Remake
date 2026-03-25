extends AreaEnemy

@onready var level=get_tree().current_scene.stage
var base_hp=8
var points=300

func _on_activate_timeout() -> void:
	var bill=level.get_node("Bill")
	var vec=bill.global_position-self.global_position
	var dir=vec.normalized()
	var angle=atan2(dir.y,dir.x)
	if angle<0:
		angle=abs(angle)
	else:
		angle=2*PI-angle
	angle+=PI/12
	if angle>=2*PI:
		angle-=2*PI
	angle=int(6*angle/PI)*PI/6
	dir=Vector2(Vector2i(Vector2(cos(angle),-sin(angle))*1000)/1000.0)
	$Mount/Gun.global_rotation=2*PI-angle
	$Marker2D.position=dir*24
	for i in 2:
		await get_tree().create_timer(0.5).timeout
		var bullet=load("res://Scenes/bullet_5.tscn").instantiate()
		await get_tree().process_frame
		level.get_node("Enemies").add_child(bullet)
		bullet.global_position=$Marker2D.global_position
		bullet.dir=dir


func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	self.set_collision_layer_value(2,true)
	await get_tree().create_timer(0.3).timeout
	$Mount.texture=load("res://Images/wall_turret_opening.png") # Replace with function body.
	await get_tree().create_timer(0.3).timeout
	$Mount.texture=load("res://Images/wall_turret_mount.png")
	$Mount/Gun.texture=load("res://Images/wall_turret_gun.png")
	$Activate.start(2)

func death():
	$Activate.stop()
	$Mount.visible=false
	$DmgSnd.stream=load("res://Sounds/explode-2.mp3")
	$DmgSnd.play()
	self.set_collision_mask_value(2,false)
	$DeathAnimation.play("default")
	await $DeathAnimation.animation_finished
	self.queue_free()
