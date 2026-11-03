extends AreaEnemy

var base_hp=2
var direction:=Vector2.LEFT
const SPEED:=50

var points:=100

func _process(delta: float) -> void:
	self.global_position+=direction*SPEED*delta

func death():
	super()
	self.set_collision_layer_value(6,false)
	self.direction=Vector2.ZERO
	$ReAim.stop()
	$AnimatedSprite2D.play("blast")
	await $AnimatedSprite2D.animation_finished
	self.queue_free()

func _on_re_aim_timeout() -> void:
	direction=get_12_direction(self.global_position.direction_to(level.bill.global_position))

func get_12_direction(dir:Vector2): #To get direction in one of the 12 main ones.
	var angle=(atan2(dir.y,dir.x)) #calculating the angle b/w bill and bundle
	if angle<0:
		angle=abs(angle)
	else:
		angle=2*PI-angle
	angle=int(6*angle/PI)*PI/6 #setting the angle in 12-directional space
	return Vector2(cos(angle),-sin(angle))
