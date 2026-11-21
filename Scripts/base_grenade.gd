extends AnimatedSprite2D

@onready var velocity=Vector2((0.625*self.global_position.x-100)/(4*pow(7/Global.GRAVITY,0.5)),-pow(112*Global.GRAVITY,0.5))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	velocity.y+=Global.GRAVITY*delta
	self.global_position+=velocity*delta
	if self.global_position.y>=177:
		self.set_process(false)
		var blast=self.get_parent().get_parent().blast2.instantiate()
		blast.global_position=self.global_position
		blast.z_index=1
		self.get_parent().get_parent().add_child(blast)
		self.queue_free()
