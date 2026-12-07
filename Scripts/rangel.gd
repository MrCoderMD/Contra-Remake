extends SolidEnemy

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
var base_hp:=1
var points:=100

func _physics_process(delta: float) -> void:
	super(delta)
	if direction:
		anim.flip_h=(direction<0)
	if abs(self.global_position.x-level.bill.global_position.x)<8:
		if self.direction!=0:
			self.direction=0
			anim.play("shoot")
			$ShootTimer.start(1.0)
		

func _on_shoot_timer_timeout() -> void:
	var bullet=level.Bullet5.instantiate()
	bullet.global_position=$Marker2D.global_position
	bullet.dir=Vector2.DOWN
	level.add_child(bullet)

func death():
	self.set_collision_layer_value(5,false)
	self.velocity=Vector2.ZERO
	await super()
	self.queue_free()
