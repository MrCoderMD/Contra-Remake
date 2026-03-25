extends State

func enter():
	if parent.anim.animation!="blast":
		parent.anim.play("run")
		parent.anim.flip_h=(parent.direction<0)
		parent.ray.target_position.x=parent.direction*20
		parent.state=self

func process_physics(_delta:float):
	if !parent.ray.is_colliding():
		var step=randi_range(0,1)
		if step==0:
			$"../Jump".enter()
		else:
			parent.direction*=-1
			self.enter()
