extends SolidEnemy
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

enum Action{MJ4,HOP,WALK,USB}
var action:Action
enum States{IDLE,RUN,JUMP,CROUCH}
var state:States
var base_hp:=1
var points:=100
var invincible:=true
var dir:int
var order:int

func _ready() -> void:
	super()
	get_tree().create_timer(0.5).connect("timeout",func():
		invincible=false
		self.set_collision_layer_value(6,true))
	dir=self.direction
	if self.action==Action.HOP:
		state=States.CROUCH
		anim.play("crouch")
		self.direction=0
		$StateChange.start(0.25)
	else:
		state=States.RUN
		anim.play("run")
		if self.action==Action.WALK:
			$StateChange.start(0.2)
		elif self.action==Action.MJ4:
			$StateChange.start((25+self.order*10)/SPEED)
			$ShootTimer.start((25+self.order*10)/SPEED+0.5)
		else:
			$ShootTimer.start(0.25)

func _physics_process(delta: float) -> void:
	if !invincible:
		self.set_collision_layer_value(6,level.bill.is_on_floor())
	if self.hp>0:
		if direction:
			velocity.x = direction * SPEED*(0.5 if state==States.JUMP else 1.0)
			anim.flip_h=(direction<0)
		else:
			velocity.x = 0
			
		if not is_on_floor():
			self.velocity.y += Global.GRAVITY * delta
		else:
			if self.state==States.JUMP:
				self.direction=0
				anim.play("crouch")
				await get_tree().process_frame
				self.state=States.CROUCH
				$StateChange.start(0.25)

	move_and_slide()

func _on_state_change_timeout() -> void:
	if self.hp>0:
		if state==States.CROUCH:
			if is_on_floor():
				self.direction=dir
				self.velocity.y = JUMP_VELOCITY/3
				anim.play("jump")
				for i in 3:
					await get_tree().process_frame
				var bullet=self.level.Bullet.instantiate()
				bullet.global_position=self.global_position
				bullet.dir=Vector2((0.7*self.global_position.x-112),level.bill.global_position.y-self.global_position.y)/100
				bullet.z_index=1
				level.get_node("Enemies").add_child(bullet)
				self.state=States.JUMP
		elif state==States.RUN:
			if action in [Action.WALK,Action.MJ4]:
				dir=self.direction
				direction=0
				anim.play("idle")
				self.state=States.IDLE
				while abs(0.375*level.bill.global_position.x+100-global_position.x)<=8:
					level.throw_bomb()
					await get_tree().create_timer(0.5).timeout
				$StateChange.start(0.3 if self.action==Action.WALK else 1.0)
		elif state==States.IDLE:
			if action==Action.WALK:
				self.direction=sign(level.bill.global_position.x-global_position.x)
				anim.play("run")
				self.state=States.RUN
				$StateChange.start(2/15.0)
			else:
				self.direction=sign(160-0.375*level.bill.global_position.x+100)
				anim.play("run")
				self.state=States.RUN
				$StateChange.start(2/15.0)
				$ShootTimer.start((2/15.0)+0.5)


func _on_shoot_timer_timeout() -> void:
	if self.hp>0 and !level.base_cleared:
		var bullet
		if !self.level.is_base1 and self.action==Action.USB:
			if randi()%2==1:
				bullet=self.level.Mine.instantiate()
				bullet.global_position=self.global_position+Vector2(0,8)
				bullet.z_index=1
				level.get_node("Enemies").add_child(bullet)
			else:
				level.throw_bomb(self.global_position)
		else:
			bullet=self.level.Bullet.instantiate()
			bullet.global_position=self.global_position
			bullet.dir=Vector2((0.7*self.global_position.x-112),level.bill.global_position.y-self.global_position.y)/100
			bullet.z_index=1
			level.get_node("Enemies").add_child(bullet)
		#100 is the speed of the bullet shot by soldiers. It is divided so that it looks like the bullets are coming
		#at the same speed. If you normalized the vector it will look like a spread shot giving feeling of a top-down
		#view rather that a 3D view.
		if self.action==Action.USB:
			$ShootTimer.start(0.3)

func death():
	await super()
	level._on_kill_zone_body_entered(self)
