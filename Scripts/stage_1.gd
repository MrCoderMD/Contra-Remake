extends HLevel
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	max_lvl_x=4944
	super() # Replace with function body.
	resume_music()
	$Enemies/HiddenSniper3.set_process(false)
	bill.connect("timer_start",on_start_timer)
	bill.connect("timer_stop",on_stop_timer)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	super(delta)
	if (bill.global_position.y>=324 and bill.global_position.x<2720) and bill.state!=bill.get_node("StateMachine/Death"):
		bill.global_position.y=323
		bill.get_node("StateMachine/SwimIdle").enter()


func _on_kill_zone_area_entered(area: Area2D) -> void:
	area.call_deferred("queue_free") # Replace with function body.


func _on_kill_zone_body_entered(body: CharacterBody2D) -> void:
	body.call_deferred("queue_free") # Replace with function body.

func destroy_bridge(start):
	for i in 4:
		$BridgeDestroyers/AudioStreamPlayer2D.play()
		#for j in 2:
		$ForegroundTile.set_cell(Vector2i(start,7),2,Vector2i.ZERO)
		$ForegroundTile.set_cell(Vector2i(start+1,7),-1,Vector2i.ZERO)
		$ForegroundTile.set_cell(Vector2i(start,8),-1,Vector2i.ZERO)
		$ForegroundTile.set_cell(Vector2i(start+1,8),-1,Vector2i.ZERO)
		await get_tree().create_timer(1.0).timeout
		$ForegroundTile.set_cell(Vector2i(start,7),-1,Vector2i.ZERO)
		start+=2


func _on_bridge_destroyer_1_body_entered(_body: Node2D) -> void:
	destroy_bridge(48) # Replace with function body.
	$BridgeDestroyers/BridgeDestroyer1.queue_free()


func _on_bridge_destroyer_2_body_entered(_body: Node2D) -> void:
	destroy_bridge(66) # Replace with function body.
	$BridgeDestroyers/BridgeDestroyer2.queue_free()



func _on_gulcan_trigger_1_body_entered(_body: Node2D) -> void:
	await spawn_gulcan($GulcanTriggers/GulcanTrigger1/Marker2D) # Replace with function body.
	$GulcanTriggers/GulcanTrigger1.queue_free()


func _on_gulcan_trigger_2_body_entered(_body: Node2D) -> void:
	await spawn_gulcan($GulcanTriggers/GulcanTrigger2/Marker2D) # Replace with function body.
	$GulcanTriggers/GulcanTrigger2.queue_free()
	
func _on_gulcan_trigger_3_body_entered(_body: Node2D) -> void:
	await spawn_gulcan($GulcanTriggers/GulcanTrigger3/Marker2D) # Replace with function body.
	$GulcanTriggers/GulcanTrigger3.queue_free()

func spawn_gulcan(pos:Marker2D):
	var gulcan=load("res://Scenes/gulcan.tscn").instantiate()
	await get_tree().process_frame
	$Enemies.add_child(gulcan)
	gulcan.global_position=pos.global_position


func _on_bg_music_finished() -> void:
	$CameraFollower/BgMusic.play() # Replace with function body.

func _on_back_pack_timer_timeout() -> void:
	var platform_y=[]
	var x=get_viewport().get_camera_2d().global_position.x+get_viewport().get_visible_rect().size.x/2
	var tile_x=floor(x/24)
	for y in range(0,16):
		var coords=$ForegroundTile.get_cell_atlas_coords(Vector2i(tile_x,y))
		if coords==Vector2i.ZERO or coords==Vector2i.RIGHT:
			platform_y.append(y)
	if len(platform_y)>0:
		var y=(platform_y[randi_range(0,len(platform_y)-1)]-2)*24-16
		var backpack=load("res://Scenes/backpack_soldier.tscn").instantiate()
		backpack.global_position=Vector2(x,y)
		self.get_node("Enemies").call_deferred("add_child",backpack)
	if bill.state in [bill.get_node("StateMachine/Run"),bill.get_node("StateMachine/Jump"),bill.get_node("StateMachine/SwimMove")]:
		$BackPackTimer.start(5.0) # Replace with function body.


func _on_front_kill_zone_area_entered(area: Area2D) -> void:
	area.queue_free()

func spawn_capsule(y,weapon):
	var capsule=load("res://Scenes/weapon_capsule.tscn").instantiate()
	capsule.global_position=Vector2(bill.global_position.x-get_viewport().get_visible_rect().size.x/2-16,y)
	capsule.weapon=weapon
	call_deferred("add_child",capsule)



func _on_capsule_trigger_1_body_entered(body: Node2D) -> void:
	if body==bill:
		spawn_capsule(72,Global.Weapons.R)
		$CapsuleTriggers/CapsuleTrigger1.call_deferred("queue_free")
	
func _on_capsule_trigger_2_body_entered(body: Node2D) -> void:
	if body==bill:
		spawn_capsule(72,Global.Weapons.S)
		$CapsuleTriggers/CapsuleTrigger2.call_deferred("queue_free")
	
func _on_capsule_trigger_3_body_entered(body: Node2D) -> void:
	if body==bill:
		spawn_capsule(288,Global.Weapons.S)
		spawn_capsule(216,Global.Weapons.L)
		$CapsuleTriggers/CapsuleTrigger3.call_deferred("queue_free")


func _on_boss_trigger_body_entered(body: Node2D) -> void:
	if body==bill:
		$BossTrigger.queue_free()
		var tween=create_tween()
		tween.tween_property($CameraFollower,"global_position:x",5016,1.5)
		await tween.finished
		tween.kill()
		$DefenseWall/Cannon1/CanonTimer.start(1.0)
		$DefenseWall/Cannon2/CanonTimer.start(2.0)
