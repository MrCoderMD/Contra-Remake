extends Node

var direction:=Vector2.ZERO
var bull_vel:Vector2
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	direction=Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	direction=Vector2(Vector2i(direction*1000.0)/1000.0)
	bull_vel=Input.get_vector("ui_left","ui_right","ui_up","ui_down")
