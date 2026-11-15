extends State

func enter() -> void:
	if parent.player_type==parent.PlayerType.NORMAL:
		parent.upper.play("shoot")
		parent.lower.play("idle")
	else:
		parent.upper.play("idle")
		parent.lower.play("idle3d")
	parent.velocity.x=0
	if parent.player_type==1:
		parent.base_y=104
		parent.level.get_node("CameraFollower/BulletKillZone/CollisionShapeIdle").disabled=false
		
	parent.state=self
	parent.timer_stop.emit()

func process_physics(delta:float):
	if !parent.is_on_floor():
		parent.velocity.y+=Global.GRAVITY*delta
		parent.velocity.y=clamp(parent.velocity.y,parent.JUMP_VELOCITY,-parent.JUMP_VELOCITY) #Limiting vertical speed in air
	if parent.direction.x!=0:
		$"../Run".enter()
		
	if parent.has_control:
		#Handle jump.
		if Input.is_action_just_pressed("ui_accept") and parent.is_on_floor():
			parent.collisionStand.disabled=true
			parent.jump=parent.global_position
			if parent.player_type==1:
				parent.level.get_node("CameraFollower/BulletKillZone/CollisionShapeIdle").disabled=true
			$"../Jump".enter()
	 
		#Handle PRONE
		elif parent.direction.y>0 and parent.is_on_floor():
			if parent.player_type!=2:
				if parent.player_type==1:
					parent.level.get_node("CameraFollower/BulletKillZone/CollisionShapeIdle").disabled=true
				$"../Prone".enter()
			
		#Checking shooting in up direction
		elif parent.direction.y<0:
			if parent.player_type==parent.PlayerType.NORMAL:
				parent.upper.play("ushoot")
			elif parent.player_type==parent.PlayerType.PSEUDO3D:
				if parent.level.base_cleared:
					$"../Run3D".enter()
				else:
					$"../Shocked".enter()
		else:
			if !parent.shoot_anim:
				if parent.player_type==parent.PlayerType.NORMAL:
					parent.upper.play("shoot")
				else:
					parent.upper.play("idle")
