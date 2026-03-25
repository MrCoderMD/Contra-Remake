extends State

func enter():
	parent.upper.play("swim_drown")
	parent.velocity.x=0
	parent.set_collision_layer_value(3,false)
	parent.state=self

func process_physics(_delta:float):
	if parent.direction.y<=0:
		parent.set_collision_layer_value(3,true)
		$"../SwimIdle".enter()
