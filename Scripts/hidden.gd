extends State

func enter():
	$"../../AnimatedSprite2D".play_backwards("to_crouch")
	parent.state=self
