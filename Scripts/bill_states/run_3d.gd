extends State

var steps:=0
# Called when the node enters the scene tree for the first time.
func enter() -> void:
	parent.state=self
	parent.lower.visible=false
	parent.upper.play("run_3d")
	await get_tree().create_timer(0.5).timeout
	steps+=1
	parent.level.advance(steps)
	if parent.direction.y<0:
		if steps<=3:
			enter()
		else:
			$"../Jump".enter()
	else:
		parent.lower.visible=true
		$"../Idle".enter()
