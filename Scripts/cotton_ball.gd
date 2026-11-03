extends AreaEnemy

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var direction:Vector2
var SPEED:=50
var base_hp:=2
var points:=100
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	direction=Vector2(self.global_position.direction_to(level.bill.global_position))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.global_position+=direction*SPEED*delta

func _on_homing_timer_timeout() -> void:
	direction=Vector2.ZERO
	await get_tree().create_timer(0.5).timeout
	SPEED=150
	var dir_change_count=randi()%2+1
	for i in dir_change_count:
		direction=get_12_direction(self.global_position.direction_to(level.bill.global_position))
		await get_tree().create_timer(0.75).timeout

func get_12_direction(dir:Vector2): #To get direction in one of the 12 main ones.
	var angle=(atan2(dir.y,dir.x)) #calculating the angle b/w bill and bundle
	if angle<0:
		angle=abs(angle)
	else:
		angle=2*PI-angle
	angle=int(6*angle/PI)*PI/6 #setting the angle in 12-directional space
	return Vector2(cos(angle),-sin(angle))

func death():
	anim.play("blast")
	self.direction=Vector2.ZERO
	self.set_collision_layer_value(5,false)
	self.set_collision_layer_value(6,false)
	await anim.animation_finished
	self.queue_free()
