extends AreaEnemy
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var base_hp:=10
var points:=5000

signal core_destroyed
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	await get_tree().create_timer(3.0).timeout
	anim.play("opening")
	await anim.animation_finished
	self.set_collision_layer_value(6,true)

func death():
	self.set_collision_layer_value(6,false)
	anim.play("dead")
	var blast=level.blast.instantiate()
	blast.global_position=self.global_position
	level.add_child(blast)
	core_destroyed.emit()
