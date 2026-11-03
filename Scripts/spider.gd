extends SolidEnemy
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var base_hp:=2

enum States{RUN,DIVE}
var state:=States.DIVE
var can_dive:bool
var points:=100

func _ready() -> void:
	self.direction=-1
	self.up_direction.y=-cos(self.global_rotation)
	self.velocity.y=cos(self.global_rotation)*JUMP_VELOCITY/2
	if self.up_direction.y==1:
		can_dive=(randi()%3<2)
	
func _physics_process(delta: float) -> void:
	super(delta)
	match state:
		States.RUN:
			handle_run_state()
		States.DIVE:
			handle_dive_state()
	
func handle_dive_state():
	if is_on_floor():
		anim.play("run")
		state=States.RUN
		
func handle_run_state():
	if self.global_position.x<level.bill.global_position.x+64:
		if can_dive:
			self.global_rotation_degrees=0
			self.up_direction.y=-1
			state=States.DIVE
			
func death():
	self.set_collision_layer_value(5,false)
	self.set_collision_layer_value(6,false)
	self.velocity=Vector2.ZERO
	self.set_physics_process(false)
	anim.play("blast")
	await anim.animation_finished
	self.queue_free()
