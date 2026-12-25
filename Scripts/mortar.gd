extends Area2D

var velocity=Vector2(50,-98)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	velocity.y+=Global.GRAVITY*delta
	self.global_position+=velocity*delta


func _on_body_entered(body: Node2D) -> void:
	if body is TileMapLayer and self.velocity.y>0:
		var blast=get_parent().blast2.instantiate()
		blast.global_position=self.global_position
		get_parent().call_deferred("add_child",blast)
		self.queue_free()
