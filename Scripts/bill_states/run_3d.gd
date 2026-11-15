extends State

var run_timer:Timer
var steps:=0

func enter():
	parent.lower.visible=false
	parent.upper.play("run_3d")
	parent.state=self
	await get_tree().create_timer(0.5).timeout
	check_run()
	
func check_run():
	steps+=1
	if steps<5:
		parent.level.advance(steps)
	if steps<4:
		if Input.is_action_pressed("ui_up"):
			if !Input.is_action_pressed("ui_left") or !Input.is_action_pressed("ui_right"):
				enter()
		else:
			parent.lower.visible=true
			$"../Idle".enter()
	else:
		$"../Jump".enter()
