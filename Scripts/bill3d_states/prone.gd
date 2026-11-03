extends State


func enter():
	parent.upper.visible=false
	parent.lower.play("prone")
	parent.velocity.x=0
	parent.collisionStand.disabled=true
	parent.collisionProne.disabled=false
	parent.state=self


func process_physics(_delta:float):
	if parent.direction.y<=0:
		parent.collisionStand.disabled=false
		parent.collisionProne.disabled=true
		parent.upper.visible=true
		$"../Idle".enter()
	
	elif parent.direction.x!=0:
		parent.collisionStand.disabled=false
		parent.collisionProne.disabled=true
		parent.upper.visible=true
		$"../Run".enter()
