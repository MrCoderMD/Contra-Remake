class_name EnemyBullet
extends Area2D

var dir:Vector2
var SPEED:=100

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position+=dir*SPEED*delta


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	self.queue_free()
