extends State

enum Shoot_Action{STAND,PRONE}
var Action_Probability={
	Shoot_Action.STAND:33,
	Shoot_Action.PRONE:33
}
func enter():
	if Global.weapon in [Global.Weapons.M,Global.Weapons.L]:
		Action_Probability[Shoot_Action.STAND]=66
	else:
		Action_Probability[Shoot_Action.PRONE]=66
		
	var step=randi()%100
	if step<Action_Probability[Shoot_Action.STAND]:
		parent.anim.play("shoot")
	else:
		parent.anim.play("prone")
		parent.anim.position.y=10
		parent.collision.shape.size=Vector2(32,12)
		parent.collision.position.y=10
		parent.marker.position=Vector2(16*parent.direction,0)
	
	var bullet_dir=-1 if parent.anim.flip_h else 1
	parent.direction=0
	await parent.anim.animation_finished
	var bullet=parent.level.bullet.instantiate()
	parent.level.call_deferred("add_child",bullet)
	bullet.global_position=parent.marker.global_position
	bullet.dir=Vector2(bullet_dir,0)
	await get_tree().create_timer(0.5).timeout
	if parent.anim.animation=="prone":
		parent.anim.position.y=0
		parent.collision.shape.size=Vector2(12,32)
		parent.collision.position.y=0
	$"../Run".enter()
