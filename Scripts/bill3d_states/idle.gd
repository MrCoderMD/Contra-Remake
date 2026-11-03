extends State
# Called when the node enters the scene tree for the first time.
func enter() -> void:
	parent.upper.play("idle")
	parent.lower.play("idle")
	parent.collisionStand.disabled=false
	parent.state=self


# Called every frame. 'delta' is the elapsed time since the previous frame.
func process_physics(_delta: float) -> void:
	if parent.direction.x!=0:
		$"../Run".enter()
	if parent.has_control:
		if parent.direction.y>0 and parent.is_on_floor():
			$"../Prone".enter()
		#Handle jump.
		elif Input.is_action_just_pressed("ui_accept") and parent.is_on_floor():
			parent.collisionStand.disabled=true
			parent.jump=parent.global_position
			$"../Jump".enter()
	
