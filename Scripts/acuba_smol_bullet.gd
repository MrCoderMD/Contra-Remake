extends Area2D

var vel:=Vector2.ZERO

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position+=vel*delta
	vel.y+=Global.GRAVITY*delta
	if self.global_position.y>get_tree().current_scene.stage.bill.global_position.y:
		if self.vel.y>0:
			self.set_collision_mask_value(1,true)


func _on_body_entered(body: Node2D) -> void:
	if body.name=="Bill":
		init_blast()
	elif body is TileMapLayer:
		if self.vel.y>100:
			init_blast()
			
func init_blast():
	var blast=get_tree().current_scene.stage.blast2.instantiate()
	blast.global_position=self.global_position
	get_tree().current_scene.stage.call_deferred("add_child",blast)
	self.queue_free()
