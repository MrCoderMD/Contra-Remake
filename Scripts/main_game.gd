extends Control

@onready var stage:Node2D=$SubViewportContainer/SubViewport.get_child(0)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		var pause=load("res://Scenes/pause_menu.tscn").instantiate()
		add_child(pause)
		get_tree().paused=true
