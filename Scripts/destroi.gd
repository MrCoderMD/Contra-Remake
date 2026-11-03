extends AreaEnemy
@onready var shoot_timer: Timer = $ShootTimer
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var base_hp:=8
var is_dead:=false
var points:=5000

func _on_shoot_timer_timeout() -> void:
	anim.play("open")
	await anim.animation_finished
	var bullet=level.abb.instantiate()
	bullet.vel=Vector2(0,-400)
	self.add_child(bullet)
	await get_tree().create_timer(0.2).timeout
	anim.play_backwards("open")
	await anim.animation_finished
	$ShootTimer.start(3.0)
	
		
func death():
	super()
	$ShootTimer.stop()
	for i in self.get_children():
		if i is Area2D:
			i.queue_free()
	is_dead=true
	var blast=level.blast.instantiate()
	blast.global_position=self.global_position
	self.add_child(blast)
	anim.play("dead")
