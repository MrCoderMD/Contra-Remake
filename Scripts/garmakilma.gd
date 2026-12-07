extends AreaEnemy
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var can_move:=false
var base_hp:=10
var points:=15000

const Projectile=preload("res://Scenes/boss_2_projectile.tscn")

signal stage_clear
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	position.x=160+sin(Time.get_ticks_msec()/300.0)*int(can_move)*43 #To move the boss from x 117 to 203

func death():
	await super()
	level.bill.has_control=false
	level.bill.direction.x=0
	self.set_collision_layer_value(6,false)
	level.get_node("CameraFollower/BgMusic").stop()
	$ShootTimer.stop()
	for enemy in level.get_node("Enemies").get_children():
		if enemy.get_collision_layer_value(6):
			enemy.death()
	visible=false
	var blast=level.blast.instantiate()
	blast.global_position=self.global_position
	level.add_child(blast)
	stage_clear.emit()
	self.queue_free()


func _on_shoot_timer_timeout() -> void:
	var projectile=Projectile.instantiate()
	projectile.global_position=global_position
	level.get_node("Enemies").add_child(projectile)
	
