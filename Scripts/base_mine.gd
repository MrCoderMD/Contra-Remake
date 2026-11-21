extends AreaEnemy

var base_hp:=4
var points:=100
@onready var dir=Vector2(self.global_position.x-160,116)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.global_position+=delta*dir/5
	self.set_collision_layer_value(6,level.bill.base_y==112) #Makes sure it will only get damage when the player 
	#is prone
	self.set_collision_layer_value(5,level.bill.base_y!=88 and self.global_position.y>177) #Makes sure the mine 
	#will only hit player when the player is not jumping and its y coord is above 177 so it looks like it hits
	#player when its reaching its legs.
	
func death():
	super()
	dir=Vector2.ZERO
	$AnimatedSprite2D.play("blast")
	await $AnimatedSprite2D.animation_finished
	self.queue_free()
