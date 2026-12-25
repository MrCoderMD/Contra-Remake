extends State

func enter():
	parent.timer_start.emit()
	parent.state=self

func process_physics(_delta:float):
	if parent.is_on_floor():
		parent.collisionStand.disabled=false
		parent.collisionJump.disabled=true
		parent.lower.visible=true
		parent.global_position.y-=16
		$"../Idle".enter()
		
	if parent.direction.x==0:
		$"../SwimIdle".enter()
		
	elif parent.direction.y>0:
		$"../Drowned".enter()
		
	elif parent.direction.y<0:
		parent.upper.play("swim_dshoot")
		parent.marker.position.y=-32
		
	elif parent.direction.y==0:
		if !parent.shoot_anim:
			parent.upper.play("swim_idle")
	
