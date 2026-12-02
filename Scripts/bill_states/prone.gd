extends State

func enter():
	parent.upper.visible=false
	if parent.player_type==parent.PlayerType.NORMAL:
		parent.lower.play("prone")
	else:
		parent.lower.play("prone3d")
	parent.velocity.x=0
	parent.collisionStand.disabled=true
	parent.collisionProne.disabled=false
	if parent.player_type==1:
		parent.base_y=112
		$"../../HurtBox/CollisionProne".shape.height=16.0
		parent.level.get_node("CameraFollower/BulletKillZone/CollisionShapeProne").disabled=false
	parent.state=self

func process_physics(_delta:float):
	if parent.direction.y<=0:
		parent.collisionStand.disabled=false
		parent.collisionProne.disabled=true
		parent.upper.visible=true
		if parent.player_type==1:
			parent.set_collision_mask_value(6,false)
			parent.set_collision_mask_value(5,true)
			parent.level.get_node("CameraFollower/BulletKillZone/CollisionShapeProne").disabled=true
		$"../Idle".enter()
	
	elif parent.direction.x!=0:
		parent.collisionStand.disabled=false
		parent.collisionProne.disabled=true
		parent.upper.visible=true
		if parent.player_type==1:
			parent.set_collision_mask_value(6,false)
			parent.set_collision_mask_value(5,true)
			parent.level.get_node("CameraFollower/BulletKillZone/CollisionShapeProne").disabled=true
		$"../Run".enter()
		
	if Input.is_action_just_pressed("ui_accept") and parent.player_type==parent.PlayerType.NORMAL:
		parent.upper.visible=true
		parent.collisionProne.disabled=true
		parent.jump=parent.global_position
		if parent.player_type==1:
			parent.level.get_node("CameraFollower/BulletKillZone/CollisionShapeProne").disabled=true
		$"../Jump".enter()
	
