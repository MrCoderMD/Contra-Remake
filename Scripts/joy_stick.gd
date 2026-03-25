extends Node2D

var knob_clampzone_size=144
var deadzone_size:float

@onready var area=$Area
@onready var knob=$Area/Knob

signal joystickpressed(distance:Vector2)

var is_pressed:bool
var touch_idx=-1
var touch_pos:Vector2

func _ready() -> void:
	var gameplay_settings=Config.load_game_settings()
	deadzone_size=(100-gameplay_settings["sensi"])*knob_clampzone_size*0.01

func _process(_delta: float) -> void:
	if knob.position==Vector2.ZERO:
		joystickpressed.emit(Vector2.ZERO)
	else:
		if (knob.position-Vector2.ZERO).length()>=deadzone_size-10:
			joystickpressed.emit((knob.position-Vector2.ZERO)/(knob.position-Vector2.ZERO).length())
		else:
			joystickpressed.emit(Vector2.ZERO)

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed:
			if knob.get_rect().has_point(to_local(event.position)):
				is_pressed=true
				touch_idx=event.index
				
		else:
			if event.index==touch_idx:
				is_pressed=false
				knob.position=Vector2.ZERO
			
	if event is InputEventScreenDrag:
		if is_pressed and touch_idx==event.index:
			touch_pos=event.position-self.global_position
			move_joystick()
			
func move_joystick():
	var pos=touch_pos
	pos=pos.limit_length(knob_clampzone_size)
	knob.position=pos
