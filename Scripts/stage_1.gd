extends HLevel
# Called when the node enters the scene tree for the first time.
const Bullet=preload("res://Scenes/bullet_5.tscn")
const wall_bullet=preload("res://Scenes/wall_bullet.tscn")
@onready var boss=$Enemies/DefenseWall

func _ready() -> void:
	max_lvl_x=3296
	super() # Replace with function body.
	$Enemies/HiddenSniper3.set_process(false)
	resume_music()
	bill.connect("timer_start",on_start_timer)
	bill.connect("timer_stop",on_stop_timer)
	$Enemies/Canon1.connect("bullet_spawn",spawn_bullet)
	$Enemies/Canon2.connect("bullet_spawn",spawn_bullet)
	boss.connect("stage_clear",finish_stage)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	super(delta)
	if (bill.global_position.y>=324 and bill.global_position.x<2720) and bill.state!=bill.get_node("StateMachine/Death"):
		bill.global_position.y=323
		bill.get_node("StateMachine/SwimIdle").enter()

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

func _on_capsule_trigger_1_body_entered(body: Node2D) -> void:
	if body==bill:
		spawn_capsule(48,Global.Weapons.R)
		$CapsuleTriggers/CapsuleTrigger1.call_deferred("queue_free")
	
func _on_capsule_trigger_2_body_entered(body: Node2D) -> void:
	if body==bill:
		spawn_capsule(48,Global.Weapons.S)
		$CapsuleTriggers/CapsuleTrigger2.call_deferred("queue_free")
	
func _on_capsule_trigger_3_body_entered(body: Node2D) -> void:
	if body==bill:
		spawn_capsule(192,Global.Weapons.S)
		spawn_capsule(144,Global.Weapons.L)
		$CapsuleTriggers/CapsuleTrigger3.call_deferred("queue_free")

func spawn_bullet(pos):
	var bullet=wall_bullet.instantiate()
	bullet.global_position=pos
	await get_tree().process_frame
	$Enemies.add_child(bullet)
