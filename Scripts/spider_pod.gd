extends AreaEnemy

const Spider=preload("res://Scenes/spider.tscn")
var base_hp:=24+Global.weapon*2
var points:=1000

func _on_timer_timeout() -> void:
	$AnimatedSprite2D.play("open")
	var spider=Spider.instantiate()
	spider.position=Vector2(0,-32)
	self.add_child(spider)
	await $AnimatedSprite2D.animation_finished
	$AnimatedSprite2D.play("closed")
	$Timer.start(8)

func death():
	super()
	$Timer.stop()
	var blast=level.blast.instantiate()
	self.add_child(blast)
	$AnimatedSprite2D.play("dead")
	self.set_collision_layer_value(6,false)
