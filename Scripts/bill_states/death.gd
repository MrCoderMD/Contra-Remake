extends State

func enter():
	parent.state=self
	parent.set_collision_layer_value(3,false)
	parent.lower.visible=false
	parent.get_node("BulletSound").stream=load("res://Sounds/death.mp3")
	parent.get_node("BulletSound").play()
	parent.velocity=Vector2(-50,-72)
	parent.upper.play("death")
	parent.collision.shape.height=16
	await parent.upper.animation_finished
	parent.collision.position=5*Vector2.UP
	parent.collision.shape.height=32
	parent.collision.rotation_degrees=90
	Global.weapon=Global.Weapons.D
	parent.fire_interval=Global.FireInterval[Global.weapon]
	await get_tree().create_timer(2.0).timeout
	parent.set_physics_process(true)
	Global.lives-=1
	if Global.lives<0:
		get_tree().change_scene_to_file("res://Scenes/game_over.tscn")
	else:
		parent.collision.rotation_degrees=0
		parent.invincibility()
		parent.global_position.y=96
		var tile_x=floor(parent.global_position.x/24)
		var platform_y=[]
		while len(platform_y)==0:
			tile_x-=1
			for y in range(0,16):
				var coords=parent.level.get_node("ForegroundTile").get_cell_atlas_coords(Vector2i(tile_x,y))
				if coords==Vector2i.ZERO or coords==Vector2i.RIGHT:
					platform_y.append(y)
		parent.global_position.x=tile_x*24
		await get_tree().create_timer(0.1).timeout
		$"../Jump".enter()
	
func process_physics(delta:float):
	if !parent.is_on_floor():
		parent.velocity.y+=Global.GRAVITY*delta
		parent.velocity.y=clamp(parent.velocity.y,parent.JUMP_VELOCITY,-parent.JUMP_VELOCITY) #Limiting vertical speed in air
		if parent.global_position.y>parent.level.get_node("CameraFollower/Camera2D").global_position.y+188:
			parent.set_physics_process(false)
