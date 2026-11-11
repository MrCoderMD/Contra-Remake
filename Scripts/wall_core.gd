extends AreaEnemy

var base_hp:=8

func death():
	var blast=level.blast.instantiate()
	blast.global_position=self.global_position
	level.add_child(blast)
	$Sprite2D.region_rect=Rect2(48,0,16,16)
	self.set_collision_layer_value(6,false)
