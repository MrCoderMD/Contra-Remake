extends State

func enter():
	parent.anim.play("to_stand")
	await parent.anim.animation_finished
	var bill=parent.level.get_node("Bill")
	var dir=(bill.global_position-parent.global_position).normalized()
	var angle=(atan2(dir.y,dir.x)) #calculating the angle b/w bill and sniper
	if angle<0:
		angle=abs(angle)
	else:
		angle=2*PI-angle
	if angle>5*PI/4:
		parent.anim.play("dstand")
	parent.state=self
	parent.marker.position=Vector2(-9,-11.5) if angle<5*PI/4 else Vector2(-9,-4)
	var bullet=parent.level.Bullet.instantiate()
	bullet.dir=Vector2(cos(angle),-sin(angle))
	parent.level.get_node("Enemies").call_deferred("add_child",bullet)
	bullet.global_position=parent.marker.global_position
	$"../../CollisionShape2D".shape.size.y=30
