extends AreaEnemy

var base_hp=10
var points:=500

func death():
	super()
	var blast=level.blast.instantiate()
	level.add_child(blast)
	blast.global_position=self.global_position
	self.queue_free()

func _on_shoot_timeout() -> void:
	var bullet=level.bullet.instantiate()
	level.get_node("Enemies").add_child(bullet)
	bullet.global_position=$Marker2D.global_position
	bullet.SPEED=200
	bullet.dir=Vector2.LEFT
	$Shoot2.play()
