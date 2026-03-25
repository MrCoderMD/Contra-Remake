extends Sprite2D

var dis:Vector2

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if self.get_rect().has_point(self.to_local(event.position)):
			self.get_parent().button=self
			dis=self.position-event.position
			get_parent().get_node("Control/SoundOptions/Size/Slider").value=(scale.x/Global.default_config[self.name][1])*100
			get_parent().get_node("Control/SoundOptions/Opacity/Slider").value=self.modulate.a*100
			modulate=Color(1.0,0.202,0.023,1.0)
		else:
			if self.get_parent().button==self:
				modulate=Color(1.0,0.202,0.023,1.0)
			else:
				modulate=Color(1.0,1.0,1.0,1.0)
			
	if event is InputEventScreenDrag:
		if self.get_rect().has_point(self.to_local(event.position)) and self.get_parent().button==self:
			self.position=event.position+dis
			self.position.x=clamp(self.position.x,scale.x*get_rect().size.x/2,640-scale.x*get_rect().size.x/2)
			self.position.y=clamp(self.position.y,scale.x*get_rect().size.y/2,360-scale.x*get_rect().size.y/2)
