extends AreaEnemy

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var base_hp:=8
var points:=500

func _ready() -> void:
	super()
	await anim.animation_finished
	self.set_collision_layer_value(6,true)
	$Timer.start(2.0)

func _process(delta: float) -> void:
	self.set_collision_layer_value(6,self.global_position.y==level.bill.base_y)
	
func _on_timer_timeout() -> void:
	var bullet=load("res://Scenes/bullet_5.tscn").instantiate()
	bullet.global_position=self.global_position+Vector2(0,5)
	bullet.z_index=1
	level.get_node("Enemies").add_child(bullet)
	var target_x=bullet.global_position.x+32*int((level.bill.global_position.x-bullet.global_position.x)/32)
	bullet.dir=Vector2(target_x-bullet.global_position.x,level.bill.global_position.y-bullet.global_position.y).normalized()
	
func death():
	$Timer.stop()
	anim.play("dead")
	var blast=level.blast.instantiate()
	blast.global_position=self.global_position
	level.add_child(blast)
	self.set_collision_layer_value(6,false)
