extends Area2D

var dir:Vector2
const SPEED:=100

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position+=dir*SPEED*delta

func _on_body_entered(body: CharacterBody2D) -> void:
	body.death()
