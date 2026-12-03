extends SolidEnemy

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	super()
	direction=sign(160-self.global_position.x)

func _physics_process(delta: float) -> void:
	super(delta)
	if direction:
		anim.flip_h=(direction<0)
	if self.global_position.distance_to(level.bill.global_position)<8:
		if self.direction!=0:
			self.direction=0
			anim.play("shoot")
			$ShootTimer.start(1.0)
		

func _on_shoot_timer_timeout() -> void:
	var bullet=level.Bullet5.instantiate()
	bullet.global_position=$Marker2D.global_position
	bullet.dir=Vector2.DOWN
	level.add_child(bullet)
