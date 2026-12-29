extends Level
class_name  HLevel

var BackPack:=preload("res://Scenes/backpack_soldier.tscn")
var max_lvl_x:int
var time:=5.0

func _ready() -> void:
	super()
	if self.has_node("BackPackTimer"):
		self.get_node("BackPackTimer").start(time)
	resume_music()
	bill.connect("timer_start",on_start_timer)
	bill.connect("timer_stop",on_stop_timer)
	self.boss.connect("stage_clear",finish_stage)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if bill.global_position.y>self.get_node("CameraFollower/Camera2D").global_position.y+120:
		if !bill.fell:
			bill.fell=true
			if bill.state!=bill.get_node("StateMachine/Death"):
				bill.get_node("StateMachine/Death").enter()
	if bill.global_position.x>self.get_node("CameraFollower").global_position.x-53 and bill.global_position.x<max_lvl_x:
		self.get_node("CameraFollower").global_position.x=bill.global_position.x+53

func on_start_timer():
	if self.has_node("BackPackTimer") and bill.global_position.x<self.max_lvl_x:
		self.get_node("BackPackTimer").start(time)
	
func on_stop_timer():
	if self.has_node("BackPackTimer") and bill.global_position.x<self.max_lvl_x:
		time=self.get_node("BackPackTimer").time_left
		self.get_node("BackPackTimer").stop()

func spawn_capsule(y,weapon):
	var capsule=load("res://Scenes/weapon_capsule.tscn").instantiate()
	capsule.global_position=Vector2(bill.global_position.x-get_viewport().get_visible_rect().size.x/2-16,y)
	capsule.weapon=weapon
	call_deferred("add_child",capsule)

func _on_boss_trigger_body_entered(body: Node2D) -> void:
	if body==bill:
		self.get_node("BossTrigger").queue_free()
		var tween=create_tween()
		tween.tween_property($CameraFollower,"global_position:x",self.max_lvl_x+53,1.5)
		await tween.finished
		tween.kill()
		self.boss.activate()
	

func _on_kill_zone_area_entered(area) -> void:
	area.call_deferred("queue_free") # Replace with function body.


func _on_kill_zone_body_entered(body) -> void:
	if body is CharacterBody2D:
		body.call_deferred("queue_free") # Replace with function body.
	
	
func _on_front_kill_zone_area_entered(area: Area2D) -> void:
	area.queue_free()

func _on_back_pack_timer_timeout() -> void:
	var platform_y=[]
	var x=get_viewport().get_camera_2d().global_position.x+get_viewport().get_visible_rect().size.x/2
	var tile_x=floor(x/24)
	for y in range(0,16): #Checking for stable ground
		var coords=$ForegroundTile.get_cell_atlas_coords(Vector2i(tile_x,y))
		if coords==Vector2i.ZERO or coords==Vector2i.RIGHT:
			platform_y.append(y)
	if len(platform_y)>0: #If there are stable grounds
		var y=(platform_y[randi_range(0,len(platform_y)-1)]-2)*24-16 #Choose a random ground tile
		var backpack=BackPack.instantiate()
		backpack.global_position=Vector2(x,y)
		self.get_node("Enemies").call_deferred("add_child",backpack)
	if bill.state in [bill.get_node("StateMachine/Run"),bill.get_node("StateMachine/Jump"),bill.get_node("StateMachine/SwimMove")]:
		$BackPackTimer.start(5.0)


func _on_stop_body_entered(body: Node2D) -> void:
	body.direction.x=0
	
func _on_capsule_trigger_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		if self.capsules[self.trigger_idx] is Array:
			for i in len(self.capsules[self.trigger_idx]):
				spawn_capsule(self.capsule_y[self.trigger_idx][i],self.capsules[self.trigger_idx][i])
		else:
			spawn_capsule(self.capsule_y[self.trigger_idx],self.capsules[self.trigger_idx])
		self.trigger_idx+=1
		$CapsuleTrigger.global_position.x=self.capsule_triggers[self.trigger_idx]

func finish_stage():
	if Global.level!=8:
		bill.direction.x=1
	$CameraFollower/BgMusic.stream=load("res://Sounds/area-clear.mp3")
	$CameraFollower/BgMusic.play()
	await $CameraFollower/BgMusic.finished
	await get_tree().create_timer(1.0).timeout
	if Global.level<8:
		get_tree().change_scene_to_file("res://Scenes/stage_transition.tscn")
	else:
		get_tree().change_scene_to_file("res://Scenes/ending.tscn")
		
