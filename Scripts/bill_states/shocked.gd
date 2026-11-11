extends State

func enter():
	parent.lower.visible=false
	parent.upper.play("shocked")
	parent.state=self
	$"../../BulletSound".stream=load("res://Sounds/electro.mp3")
	$"../../BulletSound".play()
	$"../../BulletSound".connect("finished",func():
		$"../../BulletSound".play()
		)
		
func process_physics(_delta:float):
	if Input.is_action_just_released("ui_up"):
		parent.lower.visible=true
		$"../../BulletSound".stop()
		$"../Idle".enter()
		
