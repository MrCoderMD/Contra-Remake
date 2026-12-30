extends Node2D

var direction:Vector2
var bull_vel:Vector2
var old_dir:int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().current_scene.get_node("UI/joystick").connect("joystickpressed",on_joystick_pressed)

func on_joystick_pressed(dir):
	if dir==Vector2.ZERO:
		direction=dir
		bull_vel=(-1 if get_parent().upper.flip_h else 1)*Vector2.RIGHT
	else:
		var angle=atan2(dir.y,dir.x)
		angle=floor((angle+PI/8.0)/(PI/4.0))*(PI/4.0)
		direction=Vector2(int(cos(angle)*1000)/1000.0,int(sin(angle)*1000)/1000.0)
		bull_vel=Vector2(int(cos(angle)*1000)/1000.0,int(sin(angle)*1000)/1000.0)
		if direction.x==0:
			if get_parent().state==$"../StateMachine/Jump":
				direction.x=old_dir
