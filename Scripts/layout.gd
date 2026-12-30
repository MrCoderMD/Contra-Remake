extends CanvasLayer

@onready var button=$jump

var is_child:=false
var dir:=Vector2.ZERO

func _ready() -> void:
	button.modulate=Color(1.0,0.202,0.023,1.0)
	var controls=Config.load_control_settings()
	for buttons in get_children():
		if buttons is Sprite2D:
			buttons.position=controls[buttons.name][0]
			buttons.scale=Global.default_config[buttons.name][1]*controls[buttons.name][1]*Vector2.ONE
			buttons.modulate.a=controls[buttons.name][2]
			
func _process(_delta: float) -> void:
	button.position+=dir

func _on_expand_collapse_toggled(toggled_on: bool) -> void:
	$Control.position.y=-int(toggled_on)*95
	$Control/SoundOptions/Expand_Collapse.text="EXPAND" if toggled_on else "COLLAPSE"


func _on_size_slider_value_changed(value: float) -> void:
	button.scale=(Global.default_config[button.name][1]*value/100)*Vector2.ONE


func _on_opacity_slider_value_changed(value: float) -> void:
	button.modulate.a=value/100

func _on_cancel_pressed() -> void:
	if is_child:
		self.queue_free()
	else:
		get_tree().change_scene_to_file("res://Scenes/settings.tscn")

func _on_default_pressed() -> void:
	for buttons in get_children():
		if buttons is Sprite2D:
			buttons.position=Global.default_config[buttons.name][0]
			buttons.scale=Global.default_config[buttons.name][1]*Vector2.ONE
			buttons.modulate.a=1.0

func _on_save_pressed() -> void:
	for buttons in get_children():
		if buttons is Sprite2D:
			Config.save_control_settings(buttons.name,[buttons.position,buttons.scale.x/Global.default_config[buttons.name][1],buttons.modulate.a])
	if is_child:
		self.queue_free()
	else:
		get_tree().change_scene_to_file("res://Scenes/settings.tscn")


func _on_up_pressed() -> void:
	dir=Vector2.UP
	print(dir)

func _on_down_pressed() -> void:
	dir=Vector2.DOWN
	
func _on_left_pressed() -> void:
	dir=Vector2.LEFT

func _on_right_pressed() -> void:
	dir=Vector2.RIGHT
	
func _on_not_pressed() -> void:
	dir=Vector2.ZERO
