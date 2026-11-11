extends State

@onready var run_timer=get_tree().create_timer(0.5)

func enter():
	parent.lower.visible=false
	parent.upper.play("run_3d")
	parent.state=self
	run_timer.start(0.5)
	run_timer.connect("timeout",check_run)
	
func check_run():
	if Input.is_action_pressed("ui_up"):
		if !Input.is_action_pressed("ui_left") or !Input.is_action_pressed("ui_right"):
			run_timer.start(0.5)
	else:
		run_timer.stop()
		parent.lower.visible=true
		$"../Idle".enter()
