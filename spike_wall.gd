extends AreaEnemy

var base_hp:=16

func death():
	$AnimationPlayer.play("blast")
	for i in $CollisionShape2D.shape.size.y/32:
		var blast=level.blast.instantiate()
		blast.position=Vector2(-16,48+i*32)
		self.add_child(blast)
