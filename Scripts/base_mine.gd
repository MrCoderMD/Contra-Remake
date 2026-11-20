extends AreaEnemy

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.global_position.y+=delta*100
	self.set_collision_layer_value(6,level.bill.base_y==112) #Makes sure it will only get damage when the player 
	#is prone
	
func death():
	super()
	var blast=level.blast.instantiate()
	blast.global_position-self.global_position
	level.add_child(blast)
