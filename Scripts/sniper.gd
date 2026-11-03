extends AreaEnemy

@onready var anim=$AnimatedSprite2D
@onready var marker=$Marker2D
var base_hp=1
var points:=500

func _ready() -> void:
	$VisibleOnScreenNotifier2D.screen_entered.connect(func():
		_on_activate_timeout()
		$Activate.start(2.0))
	$VisibleOnScreenNotifier2D.screen_exited.connect(func():
		self.queue_free())

func _on_activate_timeout() -> void:
	var bill=level.bill
	var dir=(bill.global_position-self.global_position).normalized()
	var angle=(atan2(dir.y,dir.x)) #calculating the angle b/w bill and sniper
	if angle<0:
		angle=abs(angle)
	else:
		angle=2*PI-angle
	anim.flip_h=(angle>PI/2 and angle<3*PI/2)
	angle=int(8*angle/PI)*PI/8 #setting the angle in 16-direction shooting
	if angle/PI>1.0:
		anim.play("down")
		marker.position=Vector2(-12 if anim.flip_h else 12,7)
	elif angle/PI==1.0:
		anim.play("front")
		marker.position=Vector2(-12 if anim.flip_h else 12,-8)
	else:
		anim.play("up")
		marker.position=Vector2(-9 if anim.flip_h else 9,-19)
	var bullet=load("res://Scenes/bullet_5.tscn").instantiate()
	bullet.dir=Vector2(cos(angle),-sin(angle))
	bullet.global_position=marker.global_position
	level.get_node("Enemies").call_deferred("add_child",bullet)
	$Shoot.play()

func death():
	super()
	$Activate.stop()
	var death_sound=AudioStreamPlayer2D.new()
	death_sound.stream=load("res://Sounds/enemy_death.wav")
	self.add_child(death_sound)
	death_sound.play(0.08)
	self.set_collision_layer_value(2,false)
	anim.play("death")
	await anim.animation_finished
	self.queue_free()


func _on_body_entered(body: CharacterBody2D) -> void:
	body.death() # Replace with function body.
