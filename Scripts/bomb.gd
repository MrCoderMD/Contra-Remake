extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _on_area_entered(area: AreaEnemy) -> void:
	area.death()


func _on_body_entered(body: SolidEnemy) -> void:
	body.death()
