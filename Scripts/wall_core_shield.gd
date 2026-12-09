extends AreaEnemy
@onready var anim: Sprite2D = $Sprite2D

var base_hp:=15
var points:=100
func damage():
	super()
	if self.hp<=base_hp*Global.difficulty/3.0:
		anim.region_rect=Rect2(36,0,16,16)
	elif self.hp<=base_hp*Global.difficulty*2/3.0:
		anim.region_rect=Rect2(18,0,16,16)
		
func death():
	await super()
	var core=level.wall_objs[0].instantiate()
	core.global_position=self.global_position
	core.is_external=true
	self.get_parent().add_child(core)
	core.anim.material.set_shader_parameter("pallete",load("res://Images/wall_core_color_pallete_2.png"))
	self.queue_free()
