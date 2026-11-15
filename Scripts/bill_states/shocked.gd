extends State

func enter():
	parent.lower.visible=false
	parent.upper.play("shocked")
	parent.state=self
	$"../../BulletSound".stream=load("res://Sounds/electro.mp3")
	$"../../BulletSound".play()
	$"../../BulletSound".connect("finished",repeat_music)
		
func process_physics(_delta:float):
	if Input.is_action_just_released("ui_up"):
		parent.lower.visible=true
		$"../../BulletSound".stop()
		$"../../BulletSound".disconnect("finished",repeat_music)
		$"../Idle".enter()
		
func repeat_music():
	$"../../BulletSound".play()
	
