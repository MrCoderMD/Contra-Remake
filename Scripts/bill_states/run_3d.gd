extends State

# Called when the node enters the scene tree for the first time.
func enter() -> void:
	parent.state=self
	parent.lower.visible=false
	parent.upper.play("run_3d")
	var tween=get_tree().create_tween()
	tween.tween_property(parent,"global_position:y",-16,0.5).as_relative()
	await tween.finished
	tween.kill()
	parent.level.advance()
	print(parent.level.steps)
	if parent.direction.y<0:
		if parent.level.steps<=3:
			print("run")
			parent.set_physics_process(false)
			parent.global_position.y+=16
			parent.set_physics_process(true)
			enter()
		else:
			print("jump")
			$"../Jump".enter()
	else:
		parent.lower.visible=true
		parent.set_physics_process(false)
		parent.global_position.y+=16
		parent.set_physics_process(true)
		$"../Idle".enter()
