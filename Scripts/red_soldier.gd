extends SolidEnemy

enum States{IDLE,JUMP}
var state=States.IDLE

var base_hp:=1
var points:=100
var invincible:=true
var weapon:Global.Weapons

func _ready() -> void:
	super()
	get_tree().create_timer(1.0).connect("timeout",func():
		invincible=false
		self.set_collision_layer_value(6,true))
		
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if state==States.JUMP:
		if not is_on_floor():
			velocity.y += Global.GRAVITY * delta
		else:
			direction=0
			$Sprite2D.region_rect=Rect2(211,66,9,18)
			state=States.IDLE
	if direction:
		velocity.x = direction * SPEED/2
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()


func _on_state_change_timeout() -> void:
	direction=1
	velocity.y=JUMP_VELOCITY/3
	$Sprite2D.region_rect=Rect2(186,63,22,13)
	for i in 3:
		await get_tree().process_frame
	state=States.JUMP

func death():
	await super()
	$StateChange.stop()
	var power=load("res://Scenes/weapon.tscn").instantiate()
	power.global_position=self.global_position
	power.weapon=weapon
	level.call_deferred("add_child",power)
	power.velocity=Vector2(25,-100)
	self.queue_free()
