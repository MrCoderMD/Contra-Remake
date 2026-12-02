extends AreaEnemy
const Bubble=preload("res://Scenes/boss_4_projectile.tscn")
var base_hp:=10
const points:=7500
signal Death

func activate():
	self.visible=true
	$ShootTimer.start(2.0)
	await get_tree().create_timer(0.5).timeout
	$AnimationPlayer.play("merge")
	self.set_collision_layer_value(6,true)

func _on_shoot_timer_timeout() -> void:
	if self.get_collision_layer_value(6):
		var bubble=Bubble.instantiate()
		bubble.global_position=self.global_position
		self.get_parent().add_child(bubble)
	else:
		for i in 2:
			var bubble=Bubble.instantiate()
			bubble.global_position=self.get_node("Head"+str(i+1)).global_position
			self.get_parent().add_child(bubble)
			
func death():
	super()
	var blast=level.blast.instantiate()
	blast.global_position=self.global_position
	level.add_child(blast)
	Death.emit()
	self.queue_free()
