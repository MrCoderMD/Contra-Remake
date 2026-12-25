extends AreaEnemy
@onready var anim=$AnimatedSprite2D
const Spider=preload("res://Scenes/spider.tscn")
var base_hp:=24+Global.weapon*2
var points:=1000

func _on_timer_timeout() -> void:
	$AnimatedSprite2D.play("open")
	var spider=Spider.instantiate()
	spider.global_position=self.global_position+Vector2(0,-32*cos(self.rotation))
	spider.rotation=self.rotation
	level.get_node("Enemies").add_child(spider)
	await $AnimatedSprite2D.animation_finished
	$AnimatedSprite2D.play("closed")
	$Timer.start(8)

func death():
	super()
	$Timer.stop()
	$AnimatedSprite2D.play("dead")
