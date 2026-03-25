extends State

func enter():
	if parent.state not in [$"../Prone",$"../Death"]:
		parent.velocity.y = parent.JUMP_VELOCITY
	parent.lower.visible=false
	parent.upper.play("jump")
	parent.state=self
	parent.set_collision_mask_value(1,false)
	parent.collision.shape.height=16
	parent.collision.position=Vector2(0,-14)
	parent.get_node("ReCollide").start(0.5)

func process_physics(delta:float):
	if !parent.is_on_floor():
		parent.velocity.y+=Global.GRAVITY*delta
		parent.velocity.y=clamp(parent.velocity.y,parent.JUMP_VELOCITY,-parent.JUMP_VELOCITY) #Limiting vertical speed in air
		
	else:
		parent.lower.visible=true
		parent.global_position.y-=24
		parent.collision.shape.height=32
		parent.collision.position=Vector2(1,1)
		$"../Idle".enter()
