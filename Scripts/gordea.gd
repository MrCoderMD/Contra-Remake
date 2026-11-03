extends SolidEnemy

enum States{IDLE,WALK,JUMP,SHOOT}
var state=States.IDLE

signal stage_clear
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var marker: Marker2D = $Marker2D
@onready var max_hp=self.hp
@onready var shader:ShaderMaterial=$AnimatedSprite2D.material

var Disk=preload("res://Scenes/disk.tscn")
var points=15000
var base_hp:=64+6*Global.weapon

func _ready() -> void:
	direction=0

func _physics_process(delta: float) -> void:
	if direction!=0:
		anim.flip_h=(direction>0)
	marker.position.x=20 if anim.flip_h else -20
	match state:
		States.WALK:
			handle_walk_state()
		States.JUMP:
			handle_jump_state(delta)

	move_and_slide()
	
func enter_idle_state():
	direction=0
	if hp>0:
		anim.play("idle")
		state=States.IDLE
		await get_tree().create_timer(0.1).timeout
		var next=randi()%3
		match next:
			0:
				velocity.y=JUMP_VELOCITY/1.5
				anim.play("jump")
				for i in 2:
					await get_tree().physics_frame
				state=States.JUMP
			1:
				direction=1 if anim.flip_h else -1
				anim.play("walk")
				state=States.WALK
			2:
				enter_shoot_state()
	
func handle_walk_state():
	velocity.x = direction * SPEED
	
func handle_jump_state(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.y += Global.GRAVITY * delta
	else:
		enter_idle_state()
	
func enter_shoot_state():
	anim.play("shoot")
	var disk=Disk.instantiate()
	get_parent().get_node("Enemies").add_child(disk)
	disk.global_position=marker.global_position
	disk.linear_velocity.x=150 if anim.flip_h else -150
	await get_tree().create_timer(0.75).timeout
	enter_idle_state()

func activate():
	set_collision_layer_value(6,true)
	enter_idle_state()


func _on_wall_checker_body_entered(body: Node2D) -> void:
	if body is StaticBody2D:
		anim.flip_h=!anim.flip_h
		enter_idle_state()

func damage():
	shader.set_shader_parameter("boss_hp",float(hp)/float(base_hp))
	super()

func death():
	super()
	set_collision_layer_value(5,false)
	set_collision_layer_value(6,false)
	direction=0
	set_physics_process(false)
	get_parent().get_node("Enemies").queue_free()
	get_parent().get_node("CameraFollower/BgMusic").stop()
	$DmgSnd.stream=load("res://Sounds/base-explosion.mp3")
	$DmgSnd.play()
	get_parent().bill.has_control=false
	anim.stop()
	anim.visible=false
	var blast=get_parent().blast.instantiate()
	blast.position=$CollisionShape2D.position
	add_child(blast)
	for i in range(-1,2,2):
		for j in range(-1,2,2):
			blast=get_parent().blast.instantiate()
			blast.position=$CollisionShape2D.position+Vector2(i*32,j*32)
			add_child(blast)
	await $DmgSnd.finished
	stage_clear.emit()
	queue_free()
			
