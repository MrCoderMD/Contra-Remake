extends VisibleOnScreenNotifier2D

@onready var level=get_parent().get_parent()

func _on_screen_entered() -> void:
	$Timer.start(2.0)


func _on_timer_timeout() -> void:
	var mortar=level.Mortar.instantiate()
	mortar.global_position=$Marker2D.global_position
	level.add_child(mortar)


func _on_screen_exited() -> void:
	$Timer.stop()
