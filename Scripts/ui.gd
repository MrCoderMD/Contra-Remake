extends CanvasLayer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var controls=Config.load_control_settings()
	for button in get_children():
		button.position=controls[button.name][0]
		button.scale=controls[button.name][1]*Vector2.ONE
		button.modulate.a=controls[button.name][2]
