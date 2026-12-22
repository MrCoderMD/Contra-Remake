extends AreaEnemy

var base_hp=10
var points:=500

func death():
	await super()
	self.queue_free()

func _on_shoot_timeout() -> void:
	var bullet=level.Bullet.instantiate()
	level.get_node("Enemies").add_child(bullet)
	bullet.global_position=$Marker2D.global_position
	bullet.SPEED=200
	bullet.dir=Vector2.LEFT
	$Shoot2.play()
