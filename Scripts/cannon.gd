extends AreaEnemy

var	base_hp=16
var points=1000
		
func death():
	super()
	self.get_node("CanonTimer").stop()
	self.get_node("Sprite2D").ruin()
	var blast=level.get_parent().blast.instantiate()
	blast.global_position=self.global_position
	get_tree().current_scene.stage.add_child(blast)
