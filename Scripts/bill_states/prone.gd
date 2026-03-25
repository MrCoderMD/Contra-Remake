extends State

func enter():
		parent.upper.visible=false
		parent.lower.play("prone")
		parent.velocity.x=0
		parent.collision.position=Vector2(0,11)
		parent.collision.rotation_degrees=90
		parent.state=self

func process_physics(_delta:float):
	if parent.direction.y<=0:
		parent.collision.position=Vector2(1,1)
		parent.collision.rotation_degrees=0
		parent.upper.visible=true
		$"../Idle".enter()
	
	elif parent.direction.x!=0:
		parent.collision.position=Vector2(1,1)
		parent.collision.rotation_degrees=0
		parent.upper.visible=true
		$"../Run".enter()
		
	if Input.is_action_just_pressed("ui_accept"):
		parent.upper.visible=true
		parent.collision.rotation_degrees=0
		$"../Jump".enter()
	
