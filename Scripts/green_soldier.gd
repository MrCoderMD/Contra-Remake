extends SolidEnemy
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

enum Action{HOP,MJ5,RUNGUN,WALK}

enum States{IDLE,RUN,JUMP,CROUCH}
var state:States
var base_hp:=1
var points:=100

func _physics_process(delta: float) -> void:
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


func handle_idle_state():
	pass
	
func handle_run_state():
	pass
	
func handle_jump_state(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		anim.play("crouch")
		$StateChange.start(1.0)
		self.state=States.CROUCH
		
	
func handle_crouch_state():
	pass

func _on_state_change_timeout() -> void:
	if state==States.CROUCH:
		if is_on_floor():
			velocity.y = JUMP_VELOCITY/2
			anim.play("jump")
			state=States.JUMP
			
		
