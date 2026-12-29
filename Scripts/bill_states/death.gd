extends State

func enter():
	parent.state=self
	parent.lower.visible=false
	parent.get_node("BulletSound").stream=load("res://Sounds/death.mp3")
	parent.get_node("BulletSound").play()
	parent.velocity=Vector2(-50*int(!parent.player_type==parent.PlayerType.NORMAL),-72)
	parent.upper.visible=true
	parent.upper.play("death" if parent.player_type==parent.PlayerType.NORMAL else "death3d")
	await parent.upper.animation_finished
	Global.weapon=Global.Weapons.D
	parent.fire_interval=Global.FireInterval[Global.weapon]
	Global.lives-=1
	parent.life_count_update.emit()
	await get_tree().create_timer(2.0).timeout
	parent.set_physics_process(true)
	if Global.lives==0:
		get_tree().change_scene_to_file("res://Scenes/game_over.tscn")
	else:
		parent.respawn()
		if parent.fell:
			parent.global_position=parent.jump-Vector2(0,48)
			parent.fell=false
			parent.jump=Vector2.ZERO
		else:
			parent.global_position-=Vector2(48*int(parent.player_type==parent.PlayerType.NORMAL),24)
		await get_tree().create_timer(0.1).timeout
		$"../../Controls".old_dir=0
		$"../Jump".enter()
	
func process_physics(delta:float):
	if !parent.is_on_floor():
		parent.velocity.y+=Global.GRAVITY*delta
		parent.velocity.y=clamp(parent.velocity.y,parent.JUMP_VELOCITY,-parent.JUMP_VELOCITY) #Limiting vertical speed in air
		if parent.level.has_node("CameraFollower/Camera2D"):
			if parent.global_position.y>parent.level.get_node("CameraFollower/Camera2D").global_position.y+120:
				parent.set_physics_process(false)
