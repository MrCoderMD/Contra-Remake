extends AreaEnemy

@onready var anim: Sprite2D = $Sprite2D


var base_hp:=16
var points:=1000

func _process(_delta: float) -> void:
	self.set_collision_layer_value(6,self.global_position.y==level.bill.base_y)
	
func death():
	super()
	$Sprite2D.region_rect=Rect2(48,0,16,16)
	var blast=level.blast.instantiate()
	blast.global_position=self.global_position
	level.add_child(blast)
	level.check_cores()
