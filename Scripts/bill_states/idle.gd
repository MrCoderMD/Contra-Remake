extends State

func enter() -> void:
		parent.upper.play("shoot")
		parent.lower.play("idle")
		parent.marker.position.y=-4
		parent.upper.offset.y=-16
		parent.velocity.x=0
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
			$"../Jump".enter()
	 
		#Handle PRONE
		elif parent.direction.y>0 and parent.is_on_floor():
			$"../Prone".enter()
			
		#Checking shooting in up direction
		elif parent.direction.y<0:
			parent.upper.play("ushoot")
				
		else:
			if !parent.shoot_anim:
				parent.upper.play("shoot")
				parent.upper.offset.y=-16
