extends AreaEnemy

var is_dead:=false
var	base_hp=16
var points=1000

func damage():
	self.hp-=1
	$"../DmgSnd".play()
	if hp<=0:
		death()
		
func death():
	super()
	self.get_node("CanonTimer").stop()
	is_dead=true
	self.set_collision_layer_value(2,false)
	self.get_node("Sprite2D").ruin()
	var blast=load("res://Scenes/blasts.tscn").instantiate()
	blast.global_position=self.global_position
	blast.play("red")
	get_tree().current_scene.stage.add_child(blast)
	await blast.animation_finished
	blast.queue_free()
	
