extends Area2D

var HP:=4
var dir:=Vector2.ZERO
const SPEED=400

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.global_position+=dir*SPEED*delta
	
func _on_area_entered(area) -> void:
	if area is AreaEnemy:
		area.damage()
		self.queue_free()


func _on_body_entered(body) -> void:
	if body is SolidEnemy:
		body.damage() # Replace with function body.
		self.queue_free()
