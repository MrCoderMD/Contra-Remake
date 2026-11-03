extends Area2D
class_name PlayerBullet

var dir:Vector2
var SPEED:int

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.global_position+=dir*SPEED*delta


func _on_area_entered(area) -> void:
	if area is AreaEnemy:
		area.damage()
		self.call_deferred("queue_free")


func _on_body_entered(body) -> void:
	if body is SolidEnemy or body is RigidBody2D:
		body.damage() # Replace with function body.
		self.call_deferred("queue_free")
