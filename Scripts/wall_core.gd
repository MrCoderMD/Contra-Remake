extends AreaEnemy
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var base_hp:=8
var points:=500

func _ready() -> void:
	super()
	await anim.animation_finished
	self.set_collision_layer_value(6,true)
	
func _process(delta: float) -> void:
	self.set_collision_layer_value(6,self.global_position.y==level.bill.base_y)

func death():
	anim.play("dead")
	var blast=level.blast.instantiate()
	blast.global_position=self.global_position
	level.add_child(blast)
	self.set_collision_layer_value(6,false)
	level.check_cores()
