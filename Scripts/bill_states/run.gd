extends State

func enter():
	parent.upper.play("dshoot" if parent.state==$"../Prone" else "run")
	parent.lower.play("run")
	parent.state=self
	parent.timer_start.emit()

func process_physics(delta:float):
	if parent.is_on_floor():
		if parent.has_control:
			if parent.direction.y>0:
				parent.upper.play("dshoot")
				parent.upper.offset.y=-11
				parent.marker.position.y=5
				
			elif parent.direction.y<0:
				parent.upper.play("udshoot")
				parent.upper.offset.y=-16
				parent.marker.position.y=-17
				
			else:
				if !parent.shoot_anim:
					parent.upper.play("run")
					parent.upper.offset.y=-16
					
			if Input.is_action_just_pressed("ui_accept") and parent.is_on_floor():
				$"../Jump".enter()
	else:
		parent.velocity.y+=Global.GRAVITY*delta
		parent.velocity.y=clamp(parent.velocity.y,parent.JUMP_VELOCITY,-parent.JUMP_VELOCITY) #Limiting vertical speed in air
			
	
	if parent.direction.x==0:
		$"../Idle".enter()
