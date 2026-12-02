extends AreaEnemy
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var is_external:=false #To check whether the core is spawned by the shield
var base_hp:=8
var points:=500

func _ready() -> void:
	super()
	if !level.is_base1 and self.is_external:
		anim.frame=3
	else:
		await anim.animation_finished
	self.set_collision_layer_value(6,true)
	
func _process(_delta: float) -> void:
	self.set_collision_layer_value(6,self.global_position.y==level.bill.base_y)

func death():
	super()
	anim.play("dead")
	var blast=level.blast.instantiate()
	blast.global_position=self.global_position
	level.add_child(blast)
	await get_tree().create_timer(0.5).timeout
	level.check_cores()
