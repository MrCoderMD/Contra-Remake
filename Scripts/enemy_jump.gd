extends State

func enter():
	if parent.anim.animation!="blast":
		parent.velocity.y=parent.JUMP_VELOCITY/1.5
		parent.anim.play("jump")
		parent.state=self

func process_physics(_delta:float):
	if parent.is_on_floor():
		$"../Run".enter()
