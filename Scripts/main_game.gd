extends Control

@export var stage:Node2D

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		var pause=load("res://Scenes/pause_menu.tscn").instantiate()
		add_child(pause)
		get_tree().paused=true
