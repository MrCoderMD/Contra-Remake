extends AreaEnemy

var is_hidden:=true
var base_hp:=1
var points:=1000

func _on_timer_timeout() -> void:
	is_hidden=!is_hidden
	self.set_collision_layer_value(6,!is_hidden)
	
	if !is_hidden:
		if get_tree().current_scene.stage is HLevel:
			if abs(get_tree().current_scene.stage.bill.global_position.x-self.global_position.x)<100:
				var bullet=level.abb.instantiate()
				bullet.global_position=$Marker2D.global_position
				level.add_child(bullet)
				$Sprite2D.region_rect=Rect2(174,101,16,32)
				$Sprite2D.offset.y=-32
		else:
			if get_tree().current_scene.stage.bill.global_position.y<self.global_position.y:
				var bullet=level.abb.instantiate()
				bullet.global_position=$Marker2D.global_position
				level.add_child(bullet)
				$Sprite2D.region_rect=Rect2(174,101,16,32)
				$Sprite2D.offset.y=-32
	else:
		$Sprite2D.region_rect=Rect2(157,117,17,16)
		$Sprite2D.offset.y=-16
		
	
	$HideTimer.start(2.5 if is_hidden else 1.5)

func death():
	super()
	$DmgSnd.stream=load("res://Sounds/enemy_death.wav")
	$DmgSnd.play()
	var blast=level.blast.instantiate()
	blast.global_position=self.global_position
	blast.play("red_2")
	self.queue_free()
