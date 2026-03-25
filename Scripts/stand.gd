extends State

func enter():
	$"../../AnimatedSprite2D".play("to_stand")
	await $"../../AnimatedSprite2D".animation_finished
	var bill=get_tree().current_scene.stage.get_node("Bill")
	var dir=(bill.global_position-parent.global_position).normalized()
	var angle=(atan2(dir.y,dir.x)) #calculating the angle b/w bill and sniper
	if angle<0:
		angle=abs(angle)
	else:
		angle=2*PI-angle
	if angle>5*PI/4:
		print(angle*180/PI)
		$"../../AnimatedSprite2D".play("dstand")
	parent.state=self
	$"../../Marker2D".position=Vector2(-9,-11.5) if angle<5*PI/4 else Vector2(-9,-4)
	var bullet=load("res://Scenes/bullet_5.tscn").instantiate()
	bullet.dir=Vector2(cos(angle),-sin(angle))
	get_tree().current_scene.stage.get_node("Enemies").call_deferred("add_child",bullet)
	bullet.global_position=$"../../Marker2D".global_position
	$"../../CollisionShape2D".shape.size.y=30
