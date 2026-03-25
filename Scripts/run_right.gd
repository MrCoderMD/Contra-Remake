extends State

func enter():
	parent.direction=1
	parent.anim.play("run")
	parent.anim.flip_h=false
	parent.ray.target_position.x=20
	parent.state=self

func process_physics(_delta:float):
	if !parent.ray.is_colliding():
		$"../Jump".enter()
