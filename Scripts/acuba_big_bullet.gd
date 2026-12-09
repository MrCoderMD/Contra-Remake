extends Area2D

var vel:=Vector2(0,-300)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position+=vel*delta
	vel.y+=Global.GRAVITY*delta
	if self.vel.y>=0:
		var blast=get_parent().blast.instantiate() #Create the blast effect
		blast.global_position=self.global_position
		get_parent().add_child(blast)
		for i in range(-1,2): #Spawn 3 smol bullets
			var smol=get_parent().asb.instantiate()
			smol.vel.x=i*75
			smol.global_position=self.global_position
			get_parent().add_child(smol)
		self.queue_free()


func _on_body_entered(_body: Node2D) -> void:
	var blast=get_parent().blast2.instantiate()
	blast.global_position=self.global_position
	get_parent().add_child(blast)
	self.queue_free()
