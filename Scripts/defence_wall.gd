extends AreaEnemy
@onready var music=$"../CameraFollower/BgMusic"
@onready var bill=get_tree().current_scene.stage.get_node("Bill")

var base_hp=32
var points=10000

func activate():
	$Cannon1/CanonTimer.start(1.0)
	$Cannon2/CanonTimer.start(2.0)
	

func _on_canon2_timer_timeout() -> void:
	if $Cannon1:
		spawn_bullet($Cannon2/Marker2D.global_position) # Replace with function body.
		$Cannon1/CanonTimer.start(2.0)


func _on_canon1_timer_timeout() -> void:
	if $Cannon2:
		spawn_bullet($Cannon1/Marker2D.global_position) # Replace with function body.

func spawn_bullet(pos):
	var bullet=load("res://Scenes/wall_bullet.tscn").instantiate()
	bullet.global_position=pos
	await get_tree().process_frame
	get_tree().current_scene.stage.get_node("Enemies").add_child(bullet)
	
func damage():
	self.hp-=1
	$DmgSnd.play()
	if hp<=0:
		death()
		
func death():
	await super()
	$JumpPoint.set_collision_mask_value(4,true)
	for i in 2:
		if self.get_node("Cannon"+ str(i+1)).get_collision_layer_value(6):
			self.get_node("Cannon"+ str(i+1)).call_deferred("death")
	for i in 2:
		for enemy in get_tree().current_scene.stage.get_node("Enemies").get_children():
			if enemy is AreaEnemy or enemy is SolidEnemy:
				enemy.death()
			else:
				get_tree().current_scene.stage.get_node("Enemies").call_deferred("remove_child",enemy)
	$Cannon1/CanonTimer.stop()
	$Cannon2/CanonTimer.stop()
	bill.direction=Vector2.ZERO
	bill.has_control=false
	self.set_collision_layer_value(2,false)
	$StaticBody2D.queue_free()
	music.stream=load("res://Sounds/base-explosion.mp3")
	music.play()
	await set_tile()
	await get_tree().create_timer(0.5).timeout
	bill.direction.x=1
	bill.get_node("StateMachine/Run").enter()
	music.stream=load("res://Sounds/area-clear.mp3")
	music.connect("finished",func():
		music.queue_free())
	music.play()
	
	
func set_tile():
	var u=7
	var v=6
	for x in range(0,7,2):
		for y in range(0,3,2):
			for i in 2:
				for j in 2:
					$Lower.set_cell(Vector2i(x+i,y+j),0,Vector2i(u+x+i,v+y+j))
					var blast=load("res://Scenes/blasts.tscn").instantiate()
					blast.global_position=$Lower.to_global($Lower.map_to_local(Vector2i(x+i,y+j)))
					blast.play("red")
					blast.connect("animation_finished",func():
						blast.queue_free())
					get_tree().current_scene.stage.add_child(blast)
			await get_tree().create_timer(0.25).timeout
	$Lower.set_cell(Vector2i(7,3),0,Vector2i(13,10))

func _on_jump_point_body_entered(_body: Node2D) -> void:
	bill.velocity.y=-400
	await get_tree().create_timer(0.1).timeout
	bill.get_node("StateMachine/Jump").enter()

func _on_ground_point_body_entered(_body: Node2D) -> void:
	bill.get_node("StateMachine/Run").enter()

func _on_end_point_body_entered(_body: Node2D) -> void:
	bill.direction.x=0
	bill.get_node("StateMachine/Idle").enter()

func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	$Cannon1/CanonTimer.start(2.0)
	await get_tree().create_timer(1.0).timeout
	$Cannon2/CanonTimer.start(3.0)
	$ColorChange.play("color_change")
	$CannonAnimate.play("animate_cannon")
