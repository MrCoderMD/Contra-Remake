extends HSlider

func _on_value_changed(value: float) -> void:
	self.get_parent().get_node("Value").text=str(int(value))+"%"
