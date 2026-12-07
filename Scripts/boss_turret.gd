extends AreaEnemy
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
var base_hp:=10
var points:=5000

@export var spread:float=45
@onready var angle=deg_to_rad(spread)

func _on_shoot_timer_timeout() -> void:
	anim.play("opening")
	await anim.animation_finished
	self.set_collision_layer_value(6,true)
	var dir=[Vector2(-sin(angle),cos(angle)),Vector2.DOWN,Vector2(sin(angle),cos(angle))]
	var pos=[-10,0,10]
	for i in 3:
		var bullet=level.Bullet.instantiate()
		bullet.dir=dir[i]
		bullet.global_position=self.global_position+Vector2(pos[i],6)
		level.get_node("Enemies").add_child(bullet)
	await get_tree().create_timer(1.0).timeout
	if self.hp>0:
		anim.play_backwards("opening")
		await anim.animation_finished
		anim.play("closed")
		self.set_collision_layer_value(6,false)
		$ShootTimer.start(2.0)
		
func death():
	$ShootTimer.stop()
	await super()
	anim.play("dead")
