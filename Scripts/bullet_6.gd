extends EnemyBullet


func _on_body_entered(_body: Node2D) -> void:
	self.self_kill()

func _on_area_entered(area: Area2D) -> void:
	if area is PlayerBullet:
		self.self_kill()
		
func self_kill():
	var blast=self.get_parent().get_parent().get_parent().blast.instantiate()
	blast.position=self.position
	self.get_parent().call_deferred("add_child",blast)
	self.queue_free()
