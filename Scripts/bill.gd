extends CharacterBody2D
@onready var upper=$Upper
@onready var lower=$Lower
@onready var marker=$Marker2D
@onready var collision=$CollisionShape2D
@onready var level=get_tree().current_scene.stage
@onready var fire_interval:float=Global.FireInterval[Global.weapon]
@onready var state:=$StateMachine/Jump

signal timer_start
signal timer_stop

const SPEED = 75.0
const JUMP_VELOCITY = -192

var direction:=Vector2.ZERO
var bull_vel:=Vector2(1,0)
var bullx=[1,-1]
var is_shooting:=false
var shoot_anim:bool
var bullet
var has_control:=false
var timer:=0

func _ready() -> void:
	set_sfx()

func _physics_process(delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	if has_control:
		direction = $Controls.direction
		if direction.y==0:
			marker.position=Vector2(-22 if upper.flip_h else 22,-4)
		elif direction.y<0:
			if direction.x==0:
				if state==$StateMachine/Jump:
					marker.position=Vector2(0,-22)
				else:
					marker.position=Vector2(-4 if upper.flip_h else 4,-22)
			else:
				marker.position=Vector2(-13 if upper.flip_h else 13,-18)
		else:
			if direction.x==0:
				if state==$StateMachine/Jump:
					marker.position=Vector2.ZERO
				elif state==$StateMachine/Prone:
					marker.position=Vector2(18,9)
			else:
				marker.position=Vector2(-13 if upper.flip_h else 13,4)
				
		bull_vel=$Controls.bull_vel #Defining direction vector of the bullet
		if bull_vel==Vector2.ZERO or state==$StateMachine/Prone:
			bull_vel=Vector2(bullx[int($Upper.flip_h)],0) #Defining direction vector of bullet when PRONE
		
	#When the button will be pressed it will check for the weapon except Machine and Laser
		if state not in [$StateMachine/Drowned,$StateMachine/Death] and has_control:
			if Input.is_action_just_pressed("ui_shoot") and Global.weapon!=Global.Weapons.M and Global.weapon!=Global.Weapons.L:
				if !is_shooting: #Checking if the player can shoot to prevent bullet spam
					is_shooting=true
					$ShootTimer.start(fire_interval) #Setting a minimum interval between bullets
					$AnimTimer.stop()
					 #Running shoot animation in upper part when button is pressed
					if direction.y==0:
						if state in [$StateMachine/Run,$StateMachine/SwimIdle,$StateMachine/SwimMove]:
							shoot_anim=true
							upper.offset.y=-16
							upper.play("shoot" if state not in [$StateMachine/SwimIdle,$StateMachine/SwimMove] else "swim_shoot")
					match Global.weapon:
						Global.Weapons.D: #Condition for Default gun
							bullet=load("res://Scenes/bullet_1.tscn").instantiate()
							bullet.dir=bull_vel
							bullet.SPEED=400
							level.get_node("Enemies").call_deferred("add_child",bullet)
							$BulletSound.stream=load("res://Sounds/default_gun.wav")
							bullet.global_position=$Marker2D.global_position
						Global.Weapons.S: #Condition for Spread gun
							var bull_dir=atan2(bull_vel.y,bull_vel.x)
							var angle=PI/12
							var dirs=[Vector2(cos(bull_dir-angle),sin(bull_dir-angle)),Vector2(cos(bull_dir-angle/2),sin(bull_dir-angle/2)),bull_vel,Vector2(cos(bull_dir+angle/2),sin(bull_dir+angle/2)),Vector2(cos(bull_dir+angle),sin(bull_dir+angle))]
							for n in 5:
								bullet=load("res://Scenes/bullet_3.tscn").instantiate()
								bullet.dir=dirs[n]
								bullet.SPEED=350
								level.get_node("Enemies").call_deferred("add_child",bullet)
								bullet.global_position=$Marker2D.global_position
								$BulletSound.stream=load("res://Sounds/spread.mp3")
						Global.Weapons.F: #Condition for Flamer gun
							bullet=load("res://Scenes/bullet_4.tscn").instantiate()
							bullet.dir=bull_vel
							bullet.SPEED=400
							level.get_node("Enemies").call_deferred("add_child",bullet)
							$BulletSound.stream=load("res://Sounds/flame-gun.mp3")
							bullet.global_position=$Marker2D.global_position
					$BulletSound.play()
			#Condition when button is pressed and Machine gun is active
			elif Input.is_action_pressed("ui_shoot") and Global.weapon in [Global.Weapons.M,Global.Weapons.L]:
				if state in [$StateMachine/Run,$StateMachine/SwimIdle,$StateMachine/SwimMove]:
						if direction.y==0:
							shoot_anim=true
							if state == $StateMachine/Run:
								upper.play("shoot")
								upper.offset.y=-16
							else:
								upper.play("swim_shoot")
				match Global.weapon:
					Global.Weapons.M:
						if !is_shooting:
							is_shooting=true
							$ShootTimer.start(fire_interval)
							bullet=load("res://Scenes/bullet_2.tscn").instantiate()
							bullet.dir=bull_vel
							bullet.SPEED=400
							level.get_node("Enemies").call_deferred("add_child",bullet)
							$BulletSound.stream=load("res://Sounds/default_gun.wav")
							bullet.global_position=$Marker2D.global_position
							$BulletSound.play()
			#Condition when button is pressed and Laser gun is active
					Global.Weapons.L:
						if !is_shooting:
							is_shooting=true
							$BulletSound.stream=load("res://Sounds/laser.mp3")
							$BulletSound.play()
							$ShootTimer.start(fire_interval)
							$AnimTimer.stop()
							for i in 4:
								var dis=9 #adjusting distance b/w lasers so that the lasers look as a long beam
								bullet=load("res://Scenes/bullet_laser.tscn").instantiate()
								level.get_node("Enemies").call_deferred("add_child",bullet)
								bullet.dir=bull_vel
								bullet.rotation_degrees=atan2(bull_vel.y,bull_vel.x)*180/PI
								bullet.global_position=$Marker2D.global_position+(dis*3-i*dis)*bullet.dir
			elif Input.is_action_just_released("ui_shoot"):
				if Global.weapon in [Global.Weapons.M,Global.Weapons.L]:
					_on_anim_timer_timeout()
	#Checking direction to move except PRONE state as there will be no movement in PRONE state
	if direction and state not in [$StateMachine/Prone,$StateMachine/Death,$StateMachine/Drowned]:
		velocity.x = sign(direction.x) * SPEED
	else: #To stop movement
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if direction.x!=0:
		if state!=$StateMachine/Prone and state!=$StateMachine/Death:
			upper.flip_h=(direction.x<0)
			lower.flip_h=(direction.x<0)
			marker.position.x=direction.x*18
			
	state.process_physics(delta)
	move_and_slide()
			
#To allow one-sided jumping by temporarly disbling collision
func _on_re_collide_timeout() -> void:
	set_collision_mask_value(1,true) # Replace with function body.

#Enabling bullet shooting
func _on_shoot_timer_timeout() -> void:
	is_shooting=false
	$AnimTimer.start(0.25)
		
func _on_anim_timer_timeout() -> void:
	shoot_anim=false
	if state==$StateMachine/Run:
		upper.play("run")
	elif state in [$StateMachine/SwimIdle,$StateMachine/SwimMove]:
		upper.play("swim_idle")
	
func death():
	$StateMachine/Death.enter()

func invincibility():
	for i in 40:
		self.visible=!self.visible
		await get_tree().create_timer(0.125).timeout
	self.visible=true
	self.set_collision_layer_value(3,true)

func set_sfx():
	var sound=Config.load_game_settings()
	$BulletSound.volume_linear=sound["sfx_volume"]*0.01
