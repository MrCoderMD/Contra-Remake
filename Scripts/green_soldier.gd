extends SolidEnemy
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

enum Action{HOP,MJ4,USB,WALK}
var action:Action
enum States{IDLE,RUN,JUMP,CROUCH}
var state:States
var base_hp:=1
var points:=100
var dir:int
var order:int

func _ready() -> void:
	if self.action==Action.HOP:
		state=States.CROUCH
		anim.play("crouch")
		dir=self.direction
		self.direction=0
		$StateChange.start(0.5)
	else:
		state=States.CROUCH
		anim.play("run")
		if self.action==Action.WALK:
			print("walking")
			$StateChange.start(0.5)
		elif self.action==Action.MJ4:
			print("quadra")
			$StateChange.start(1.0)
			$ShootTimer.start(1.0)
		else:
			print("usb")
			$StateChange.start(0.5)
			$ShootTimer.start(0.5)

func _physics_process(delta: float) -> void:
	if direction:
		velocity.x = direction * SPEED
		anim.flip_h=(direction<0)
	else:
		velocity.x = 0
		
	if not is_on_floor():
		self.velocity.y += Global.GRAVITY * delta
	else:
		if self.state==States.JUMP:
			dir=self.direction
			self.direction=0
			anim.play("crouch")
			$StateChange.start(0.5)
			self.state=States.CROUCH

	move_and_slide()


#func handle_jump_state(delta):
	#if not is_on_floor():
		#self.velocity += get_gravity() * delta
	#else:
		#self.direction=0
		#dir=self.direction
		#anim.play("crouch")
		#$StateChange.start(1.0)
		#self.state=States.CROUCH

func _on_state_change_timeout() -> void:
	if state==States.CROUCH:
		if is_on_floor():
			self.direction=dir
			self.velocity.y = JUMP_VELOCITY/2.5
			anim.play("jump")
			await get_tree().process_frame
			self.state=States.JUMP
	elif state==States.RUN:
		if action==Action.WALK:
			dir=self.direction
			direction=0
			anim.play("idle")
			self.state=States.IDLE
			$StateChange.start(0.5)
	elif state==States.IDLE:
		if action==Action.WALK:
			self.direction=sign(dir)
			anim.play("idle")
			self.state=States.IDLE
			$StateChange.start(0.5)


func _on_shoot_timer_timeout() -> void:
	if self.action==Action.MJ4:
		await get_tree().create_timer(0.5).timeout
	var bullet=load("res://Scenes/bullet_5.tscn").instantiate()
	bullet.global_position=self.global_position
	bullet.z_index=1
	level.get_node("Enemies").add_child(bullet)
	bullet.dir=Vector2(-(0.7*self.global_position.x+112)/0.3,level.bill.global_position.y-self.global_position.y)
	if self.action==Action.MJ4:
		_on_state_change_timeout()
