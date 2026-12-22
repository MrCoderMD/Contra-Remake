extends State

func enter():
	parent.anim. play("to_crouch")
	await parent.anim.animation_finished
	parent.state=self
	parent.marker.position=Vector2(-12,4.5)
	var bullet=parent.level.Bullet.instantiate()
	bullet.dir=Vector2(-1,0)
	parent.level.call_deferred("add_child",bullet)
	bullet.global_position=parent.marker.global_position
	$"../../CollisionShape2D".shape.size.y=15
