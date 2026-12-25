extends Node

var direction:=Vector2.ZERO
var bull_vel:Vector2
var old_dir:int
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	direction=Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	if direction.x==0:
		if get_parent().state==$"../StateMachine/Jump":
			direction.x=old_dir
	direction=Vector2(Vector2i(direction*1000.0)/1000.0)
	match get_parent().player_type:
		0:
			bull_vel=Input.get_vector("ui_left","ui_right","ui_up","ui_down")
		1:
			bull_vel=Vector2(112-0.7*get_parent().marker.global_position.x,get_parent().base_y-get_parent().marker.global_position.y).normalized()
		2:
			bull_vel=Input.get_vector("ui_left","ui_right","ui_up","ui_down")
