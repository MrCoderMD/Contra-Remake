class_name State
extends Node

@onready var parent=self.get_parent().get_parent()

func enter():
	pass

func process_frame(_delta:float):
	pass
	
func process_physics(_delta:float):
	pass
	
func exit(_state:State):
	pass
