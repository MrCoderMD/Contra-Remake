extends CharacterBody2D

enum PlayerType{NORMAL,PSEUDO3D,BOSS3D}
@export var player_type:PlayerType=PlayerType.NORMAL

@onready var upper=$Upper
@onready var lower=$Lower
@onready var marker=$Marker2D
@onready var collision=$CollisionStand
@onready var collisionStand=$HurtBox/CollisionStand
@onready var collisionProne=$HurtBox/CollisionProne
@onready var collisionJump=$HurtBox/CollisionJump
@onready var hurtbox: Area2D = $HurtBox
@onready var fire_interval:float=Global.FireInterval[Global.weapon]
@onready var state:=$StateMachine/Jump

@warning_ignore("unused_signal")
signal timer_start
@warning_ignore("unused_signal")
signal timer_stop
@warning_ignore("unused_signal")
signal life_count_update

const SPEED = 75.0
const JUMP_VELOCITY = -192
var level
var direction:=Vector2.ZERO
var bull_vel:=Vector2(1,0)
var bullx=[1,-1]
var is_shooting:=false
var shoot_anim:bool
var bullet
var has_control:=true
var timer:=0
var fell:=false
var jump:=Vector2.ZERO
var base_y:int
var base_cleared:=false

func _ready() -> void:
	await get_tree().process_frame
	if get_collision_mask_value(5):
		invincibility()
	set_sfx()
	level=get_parent()

func _physics_process(delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	if has_control:
		direction = $Controls.direction
		if direction.y==0:
			if player_type==PlayerType.NORMAL:
				marker.position=Vector2(-22 if upper.flip_h else 22,-4)
			else:
				marker.position=Vector2(0,-25)
		elif direction.y<0:
			if direction.x==0:
				if state==$StateMachine/Jump:
					if player_type!=PlayerType.PSEUDO3D:
						marker.position=Vector2(0,-22)
					else:
						marker.position=Vector2(0,-15)
				else:
					if player_type==PlayerType.NORMAL:
						marker.position=Vector2(-4 if upper.flip_h else 4,-22)
					elif player_type==PlayerType.BOSS3D:
						marker.position=Vector2(0,-25)
			else:
				if player_type!=PlayerType.PSEUDO3D:
					marker.position=Vector2(-13 if upper.flip_h else 13,-18)
		else:
			if direction.x==0:
				if state==$StateMachine/Jump:
					if player_type==PlayerType.NORMAL:
						marker.position=Vector2.ZERO
					elif player_type==PlayerType.BOSS3D:
						marker.position=Vector2(0,-25)
				elif state==$StateMachine/Prone:
					if player_type==PlayerType.NORMAL:
						marker.position=Vector2(18*Global.bool_to_dir(!upper.flip_h),9)
					else:
						marker.position=Vector2.ZERO
			else:
				if player_type==PlayerType.NORMAL:
					marker.position=Vector2(-13 if upper.flip_h else 13,4)
				elif player_type==PlayerType.BOSS3D:
					marker.position=Vector2(-22 if upper.flip_h else 22,-4)
				
		bull_vel=$Controls.bull_vel #Defining direction vector of the bullet
		if bull_vel==Vector2.ZERO or state==$StateMachine/Prone:
			if player_type==PlayerType.NORMAL:
				bull_vel=Vector2(bullx[int($Upper.flip_h)],0) #Defining direction vector of bullet when PRONE
			elif player_type==PlayerType.BOSS3D:
				bull_vel=Vector2.UP
		
	#When the button will be pressed it will check for the weapon except Machine and Laser
		if state not in [$StateMachine/Drowned,$StateMachine/Death,$StateMachine/Shocked] and has_control:
			if Input.is_action_just_pressed("ui_shoot") and Global.weapon!=Global.Weapons.M and Global.weapon!=Global.Weapons.L:
				if !is_shooting: #Checking if the player can shoot to prevent bullet spam
					is_shooting=true
					$ShootTimer.start(fire_interval)
					$AnimTimer.stop()
					 #Running shoot animation in upper part when button is pressed
					if direction.y==0 or (player_type==PlayerType.BOSS3D and direction.y>0):
						if state in [$StateMachine/Run,$StateMachine/SwimIdle,$StateMachine/SwimMove]:
							shoot_anim=true
							if player_type==PlayerType.PSEUDO3D:
								upper.play("shoot3d")
							else:
								upper.play("shoot" if state not in [$StateMachine/SwimIdle,$StateMachine/SwimMove] else "swim_shoot")
					match Global.weapon:
						Global.Weapons.D: #Condition for Default gun
							launch_bullet("res://Scenes/bullet_1.tscn","res://Sounds/default_gun.wav")
						Global.Weapons.S: #Condition for Spread gun	
							if player_type!=1:
								var bull_dir=atan2(bull_vel.y,bull_vel.x)
								var angle=PI/12 #Limiting spread to 30 deg
								var dirs=[Vector2(cos(bull_dir-angle),sin(bull_dir-angle)),Vector2(cos(bull_dir-angle/2),sin(bull_dir-angle/2)),bull_vel,Vector2(cos(bull_dir+angle/2),sin(bull_dir+angle/2)),Vector2(cos(bull_dir+angle),sin(bull_dir+angle))]
								for n in 5:
									launch_bullet("res://Scenes/bullet_3.tscn","res://Sounds/spread.mp3",300,dirs[n])
							else:
								var deviation=Vector2.RIGHT*0.15
								var dirs=[bull_vel-2*deviation,bull_vel-deviation,bull_vel,bull_vel+deviation,bull_vel+2*deviation]
								for n in 5:
									launch_bullet("res://Scenes/bullet_3.tscn","res://Sounds/spread.mp3",100,dirs[n])
									
						Global.Weapons.F: #Condition for Flamer gun
							launch_bullet("res://Scenes/bullet_4.tscn","res://Sounds/flame-gun.mp3",150)
					$BulletSound.play()
			#Condition when button is pressed and Machine gun is active
			elif Input.is_action_pressed("ui_shoot") and Global.weapon in [Global.Weapons.M,Global.Weapons.L]:
				shoot_anim=true
				if state==$StateMachine/Run:
					if player_type==PlayerType.PSEUDO3D:
						upper.play("shoot3d")
					else:
						upper.play("shoot")
				elif state in [$StateMachine/SwimIdle,$StateMachine/SwimMove]:
					upper.play("swim_shoot")
						
				match Global.weapon:
					Global.Weapons.M:
						if !is_shooting:
							is_shooting=true
							timer+=1
							if timer<3:
								$ShootTimer.start(fire_interval) #Setting a minimum interval between bullets
							else:
								$ShootTimer.start(2*fire_interval) #Setting a minimum interval between bullets
								timer=0
							launch_bullet("res://Scenes/bullet_2.tscn","res://Sounds/default_gun.wav")
							$BulletSound.play()
					#Condition when button is pressed and Laser gun is active
					Global.Weapons.L:
						if !is_shooting:
							is_shooting=true
							$BulletSound.stream=load("res://Sounds/laser.mp3")
							$ShootTimer.start(fire_interval)
							$AnimTimer.stop()
							for i in 4:
								var dis=9 #adjusting distance b/w lasers so that the lasers look as a long beam
								bullet=load("res://Scenes/bullet_laser.tscn").instantiate()
								level.get_node("Enemies").call_deferred("add_child",bullet)
								bullet.z_index=1
								bullet.dir=bull_vel
								bullet.SPEED=30
								bullet.rotation_degrees=atan2(bull_vel.y,bull_vel.x)*180/PI
								bullet.global_position=$Marker2D.global_position+(dis*3-i*dis)*bull_vel
							$BulletSound.play()
			elif Input.is_action_just_released("ui_shoot"):
				if Global.weapon in [Global.Weapons.M,Global.Weapons.L]:
					_on_anim_timer_timeout()
	#Checking direction to move except PRONE state as there will be no movement in PRONE state
	if direction and state not in [$StateMachine/Prone,$StateMachine/Death,$StateMachine/Shocked,$StateMachine/Run3D,$StateMachine/Drowned,$StateMachine/Jump]:
		velocity.x = sign(direction.x) * SPEED
	elif state==$StateMachine/Jump:
		velocity.x = sign($Controls.old_dir) * SPEED
	else: #To stop movement
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if direction.x!=0:
		if state not in [$StateMachine/Prone,$StateMachine/Death,$StateMachine/Shocked,$StateMachine/Run3D,$StateMachine/Drowned]:
			upper.flip_h=(direction.x<0)
			lower.flip_h=(direction.x<0)
			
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
	$HurtBox.set_collision_mask_value(5,false)
	$StateMachine/Death.enter()
	
func respawn():
	$HurtBox.set_collision_mask_value(5,false)
	for i in 40:
		self.visible=!self.visible
		await get_tree().create_timer(0.25).timeout
	$HurtBox.set_collision_mask_value(5,true)

func invincibility():
	$HurtBox.set_collision_mask_value(5,false)
	var shader = load("res://Scripts/bill.gdshader")
	var shader_mat = ShaderMaterial.new()
	shader_mat.shader = shader
	material = shader_mat
	await get_tree().create_timer(10.0).timeout
	material=null
	$HurtBox.set_collision_mask_value(5,true)

func set_sfx():
	var sound=Config.load_game_settings()
	$BulletSound.volume_linear=sound["sfx_volume"]*0.01
	
func launch_bullet(bullet_source:String, sound:String, speed:=400.0, dir=bull_vel):
	bullet=load(bullet_source).instantiate()
	bullet.dir=dir
	bullet.SPEED=speed
	level.get_node("Enemies").call_deferred("add_child",bullet)
	bullet.z_index=1
	$BulletSound.stream=load(sound)
	bullet.global_position=$Marker2D.global_position


func _on_hurt_box_body_entered(_body: Node2D) -> void:
	death()


func _on_hurt_box_area_entered(area: Area2D) -> void:
	if player_type in [PlayerType.NORMAL, PlayerType.BOSS3D] or (player_type == PlayerType.PSEUDO3D and (state == $StateMachine/Idle or area is not EnemyBullet)):
		death()
		if area is EnemyBullet:
			area.queue_free()
		
func _unhandled_input(event):
	if event.is_action_pressed("ui_up"):
		check_input("ui_up")
	elif event.is_action_pressed("ui_down"):
		check_input("ui_down")
	elif event.is_action_pressed("ui_left"):
		check_input("ui_left")
	elif event.is_action_pressed("ui_right"):
		check_input("ui_right")
	elif event.is_action_pressed("ui_accept"):
		check_input("ui_accept")
	elif event.is_action_pressed("ui_shoot"):
		check_input("ui_shoot")


func check_input(input: String):
	for cheat in Global.cheats.keys():
		if input == Global.cheats[cheat][Global.cheats_index[cheat]]:
			Global.cheats_index[cheat] += 1
			if Global.cheats_index[cheat] >= Global.cheats[cheat].size():
				activate_cheat(cheat)
		else:
			Global.cheats_index[cheat] = 0
		

func activate_cheat(cheat:String):
	match cheat:
		"s":
			Global.weapon=Global.Weapons.S
		"m":
			Global.weapon=Global.Weapons.M
		"l":
			Global.weapon=Global.Weapons.L
		"f":
			Global.weapon=Global.Weapons.F
		"god":
			$HurtBox.set_collision_mask_value(5,false)
	fire_interval=Global.FireInterval[Global.weapon]
	var cheat_sound=AudioStreamPlayer2D.new()
	cheat_sound.stream=load("res://Sounds/1-up.mp3")
	self.add_child(cheat_sound)
	cheat_sound.play()
	cheat_sound.connect("finished",cheat_sound.queue_free)
	for index in Global.cheats_index.keys():
		Global.cheats_index[index]=0
