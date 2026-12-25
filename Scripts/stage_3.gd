extends Level

@onready var float_pos1=$Floated.global_position.x
@onready var float_pos2=$Floated2.global_position.x
@onready var flamepos=$Flame1.global_position.x

const Bullet=preload("res://Scenes/bullet_5.tscn")
const abb:=preload("res://Scenes/acuba_big_bullet.tscn")
const asb:=preload("res://Scenes/acuba_smol_bullet.tscn")
const boulder:=preload("res://Scenes/boulder.tscn")
const Projectile:=preload("res://Scenes/boss_3_projectile.tscn")

var time:=5.0
var max_lvl_y:=4000
var can_float:=false
var float_time:=0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	resume_music()
	bill.connect("timer_start",on_start_timer)
	bill.connect("timer_stop",on_stop_timer)
	$Enemies/Boss.connect("stage_clear",finish_stage)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if bill.global_position.y>self.get_node("CameraFollower/Camera2D").global_position.y+120:
		if !bill.fell:
			bill.fell=true
			if bill.state!=bill.get_node("StateMachine/Death"):
				bill.get_node("StateMachine/Death").enter()
	if bill.global_position.y<self.get_node("CameraFollower").global_position.y and bill.global_position.y<max_lvl_y:
		self.get_node("CameraFollower").global_position.y=bill.global_position.y
	

func on_start_timer():
	if self.has_node("BackPackTimer"):
		self.get_node("BackPackTimer").start(time)
	
func on_stop_timer():
	time=self.get_node("BackPackTimer").time_left
	self.get_node("BackPackTimer").stop()
	
func _on_boulder_timer_1_timeout() -> void:
	spawn_boulder(Vector2(133,-32))
	
func _on_boulder_timer_2_timeout() -> void:
	spawn_boulder(Vector2(293,-96))
	
func _on_boulder_timer_3_timeout() -> void:
	spawn_boulder(Vector2(261,-128))
	
func _on_boulder_timer_4_timeout() -> void:
	spawn_boulder(Vector2(168,-160))
	
func _on_boulder_timer_5_timeout() -> void:
	spawn_boulder(Vector2(229,-224))

func spawn_boulder(pos:Vector2):
	var rock=boulder.instantiate()
	$Enemies.add_child(rock)
	rock.global_position=pos


func _on_boss_entrance_body_entered(_body: Node2D) -> void:
	$BackPackTimer.stop()
	var tween=get_tree().create_tween()
	tween.tween_property($CameraFollower,"position:y",-1824,1.0)
	tween.tween_property($Enemies/Boss/Gromaides,"modulate:a",1.0,0.75)
	await tween.finished
	$Enemies/Arm1.initialize()
	$Enemies/Arm2.initialize()
	$Enemies/Boss/Shoot.start(5.0)


func _on_jump_pos_body_entered(body: Node2D) -> void:
	body.direction.x=0
	body.get_node("StateMachine/Idle").enter()
	await get_tree().create_timer(0.5).timeout
	bill.velocity.y=-400
	await get_tree().create_timer(0.1).timeout
	body.get_node("StateMachine/Jump").enter()
	await get_tree().create_timer(0.5).timeout
	body.z_index=-2
	$JumpPos.queue_free()	


func _on_back_pack_timer_timeout() -> void:
	var platform_y=[]
	var bx=69+randi_range(0,1)*288 #x-coords for backpack soldier
	var init_tile=$ForegroundTile.local_to_map($ForegroundTile.to_local($CameraFollower.global_position-get_viewport().get_visible_rect().size/2))
	for y in range(1,16): #Checking for stable ground
		var coords=$ForegroundTile.get_cell_atlas_coords(Vector2i(init_tile.x,init_tile.y+y))
		if coords==Vector2i(6,0):
			platform_y.append(init_tile.y+y)
		
	if len(platform_y)>0: #If there are stable grounds
		var index=randi_range(0,len(platform_y)-1)
		var y=$ForegroundTile.to_global($ForegroundTile.map_to_local(Vector2i(0,platform_y[index]))).y-24 #Choose a random ground tile
		var backpack=load("res://Scenes/backpack_soldier.tscn").instantiate()
		backpack.global_position=Vector2(bx,y)
		self.get_node("Enemies").call_deferred("add_child",backpack)
	if bill.state in [bill.get_node("StateMachine/Run"),bill.get_node("StateMachine/Jump"),bill.get_node("StateMachine/SwimMove")]:
		$BackPackTimer.start(5.0)


func _on_kill_zone_body_entered(body: Node2D) -> void:
	body.call_deferred("queue_free") # Replace with function body.


func _on_kill_zone_area_entered(area: Area2D) -> void:
	area.call_deferred("queue_free") # Replace with function body.

func _on_capsule_trigger_1_body_entered(body: Node2D) -> void:
	if body==bill:
		spawn_capsule(get_viewport().get_visible_rect().size.x/3,Global.Weapons.B)
		spawn_capsule(get_viewport().get_visible_rect().size.x*2/3,Global.Weapons.R)
		$CapsuleTrigger1.call_deferred("queue_free")
		
func spawn_capsule(x,weapon):
	var capsule=load("res://Scenes/weapon_capsule.tscn").instantiate()
	capsule.global_position=Vector2(x,bill.global_position.y+get_viewport().get_visible_rect().size.y/2+16)
	capsule.weapon=weapon
	capsule.horiz=false
	call_deferred("add_child",capsule)

func finish_stage():
	bill.direction.x=sign(get_viewport().get_camera_2d().global_position.x-bill.global_position.x)
	$CameraFollower/BgMusic.stream=load("res://Sounds/area-clear.mp3")
	$CameraFollower/BgMusic.connect("finished",func():
		$CameraFollower/BgMusic.queue_free()
		get_tree().change_scene_to_file("res://Scenes/stage_transition.tscn"))
	$CameraFollower/BgMusic.play()
	
