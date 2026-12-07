extends SolidEnemy
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
var base_hp:=1
var points:=100

func _physics_process(delta: float) -> void:
	super(delta)
	if !self.is_on_floor():
		self.velocity.y+=Global.GRAVITY*delta
	if direction:
		anim.flip_h=(direction<0)
	if abs(self.global_position.x-level.bill.global_position.x)<8:
		if self.direction!=0:
			self.direction=0
			anim.play("idle")
			$FlyTimer.start(0.5)


func _on_fly_timer_timeout() -> void:
	if self.hp>0:
		anim.play("dive")
		await get_tree().create_timer(0.5).timeout
		self.velocity.y=JUMP_VELOCITY/2
		self.set_collision_mask_value(2,false)

func death():
	self.set_collision_layer_value(5,false)
	self.velocity=Vector2.ZERO
	await super()
	self.queue_free()
