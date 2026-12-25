extends AreaEnemy

var base_hp:=5+Global.weapon

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

func _on_timer_timeout() -> void:
	var ball=level.get_parent().Ball.instantiate()
	ball.global_position=self.global_position
	level.add_child(ball)

func death():
	anim.play("blast")
	await anim.animation_finished
	self.queue_free()
	
func _on_visible_on_screen_enabler_2d_screen_entered() -> void:
	$Timer.start()
