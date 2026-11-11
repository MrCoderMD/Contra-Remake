extends State

func enter():
	parent.upper.play("dshoot" if parent.state==$"../Prone" else "run")
	parent.lower.play("run")
	if parent.player_type==1:
		parent.level.get_node("CameraFollower/BulletKillZone/CollisionShapeIdle").disabled=false
	parent.state=self
	parent.timer_start.emit()

func process_physics(delta:float):
	if parent.is_on_floor():
		if parent.has_control:
			if parent.direction.y>0 and parent.player_type==parent.PlayerType.NORMAL:
				parent.upper.play("dshoot")
				parent.upper.offset.y=-27

			elif parent.direction.y<0 and parent.player_type!=parent.PlayerType.PSEUDO3D:
				parent.upper.play("udshoot")
				parent.upper.offset.y=-32
				
			else:
				if !parent.shoot_anim:
					parent.upper.play("run")
					parent.upper.offset.y=-32
					
			if Input.is_action_just_pressed("ui_accept") and parent.is_on_floor():
				parent.collisionStand.disabled=true
				parent.jump=parent.global_position
				if parent.player_type==1:
					parent.level.get_node("CameraFollower/BulletKillZone/CollisionShapeIdle").disabled=true
				$"../Jump".enter()
	else:
		parent.velocity.y+=Global.GRAVITY*delta
		parent.velocity.y=clamp(parent.velocity.y,parent.JUMP_VELOCITY,-parent.JUMP_VELOCITY) #Limiting vertical speed in air
		if parent.jump==Vector2.ZERO:
			parent.jump=parent.global_position-Vector2.ONE*16
	
	if parent.direction.x==0:
		$"../Idle".enter()
