extends AreaEnemy

@onready var anim: Sprite2D = $Sprite2D


var base_hp:=16
var points:=1000

func _process(_delta: float) -> void:
	self.set_collision_layer_value(6,self.global_position.y==level.bill.base_y)
	
func death():
	$Sprite2D.region_rect=Rect2(48,0,16,16)
	await super()
	level.check_cores()
