extends State

func enter():
	parent.lower.visible=false
	parent.marker.position=19*Vector2(1,-1)
	if parent.state==$"../Jump":
		parent.upper.play("dip")
		await get_tree().create_timer(0.25).timeout
	parent.upper.play("swim_idle")
	parent.timer_stop.emit()
	parent.velocity.y=0
	parent.collision.shape.size.y=12
	parent.collision.position.y=-6
	parent.state=self

func process_physics(_delta:float):
	if parent.direction.y<0.0:
		parent.upper.play("swim_ushoot")
		
	elif parent.direction.y>0:
		$"../Drowned".enter()
		
	else:
		if !parent.shoot_anim:
			parent.upper.play("swim_idle")
		
	if parent.direction.x!=0:
		$"../SwimMove".enter()
		
	if parent.is_on_floor():
		$"../Run".enter()
