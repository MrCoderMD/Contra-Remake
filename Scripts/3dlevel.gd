extends Level
class_name Pseudo3d

var base_cleared:=false
var level=1
var action:int
const Soldier=preload("res://Scenes/green_soldier.tscn")
const wall_objs=[preload("res://Scenes/wall_core.tscn"),preload("res://Scenes/wall_canon.tscn"),preload("res://Scenes/wall_big_core.tscn")]

func _ready() -> void:
	for core in $Enemies.get_children():
		core.queue_free()
	await get_tree().process_frame
	bill.get_node("StateMachine/Run3D").steps=0
	$BaseSpace.texture=load("res://Images/NES - Contra - Stages - Stage 2 & 4.png")
	$BaseSpace.region_rect=Rect2(0,0,256,224)
	$BaseSpace/Electro.visible=true
	$BaseSpace/Electro2.visible=true
	$Wall.visible=true
	@warning_ignore("integer_division")
	$Wall.region_rect=Rect2(256+(level-1)/4,224*int(!self.is_base1)+((level-1)%4)*48,64,48)
	for i in len(self.wall_coords[level-1]):
		var obj=wall_objs[self.objs[level-1][i]].instantiate()
		obj.global_position=self.wall_coords[level-1][i]
		$Enemies.add_child(obj)
	$BaseSpace/ColorRect.modulate.a=1.0
	await get_tree().process_frame
	var tween=get_tree().create_tween()
	tween.tween_property($BaseSpace/ColorRect,"modulate:a",0.0,1.5)
	await tween.finished
	spawn_green_soldier()

func check_cores():
	self.cores-=1
	if self.cores<=0:
		for i in $Enemies.get_children():
			if i.get_collision_layer_value(6):
				i.death()
		$Wall.visible=false
		$BaseSpace/Electro.visible=false
		$BaseSpace/Electro2.visible=false
		$BaseSpace.texture=load("res://Images/base"+str(int(!self.is_base1)+1)+"_finished.png")
		$BaseSpace.region_rect=Rect2(0,0,256,224)
		for x in range(-1,2,2):
			for y in range(-1,2,2):
				var boom=self.blast.instantiate()
				boom.global_position=$Wall.global_position-Vector2(x,y)*16
				self.add_child(boom)
		base_cleared=true

func advance(steps:int):
	$BaseSpace.region_rect=Rect2(0+256*steps,0,256,224)
	if steps>3:
		level+=1
		if level<=self.Levels:
			base_cleared=false
			self._ready()
		else:
			var boss=self.boss_area.instantiate()
			self.get_parent().add_child(boss)
			self.queue_free()

func spawn_green_soldier():
	action=1 #will pick an integer which will be mapped to Actions enum
	match action:
		0,3:
			var soldier=Soldier.instantiate()
			soldier.direction=[-1,1].pick_random()
			soldier.action=action
			$Enemies.call_deferred("add_child",soldier)
			soldier.global_position=Vector2(160-soldier.direction*41,109) #This exact coord will spawn the soldier right outside the inner wall without despawning him in killzone
		1:
			var dir=[-1,1].pick_random()
			for i in 4:
				var soldier=Soldier.instantiate()
				soldier.action=action
				soldier.direction=dir
				soldier.order=i
				$Enemies.call_deferred("add_child",soldier)
				soldier.global_position=Vector2(160-soldier.direction*41,109) #This exact coord will spawn the soldier right outside the inner wall without despawning him in killzone
				await get_tree().create_timer(0.2).timeout
		2:
			var dir=[-1,1]
			for i in 2:
				var soldier=Soldier.instantiate()
				soldier.action=action
				soldier.direction=dir[i]
				$Enemies.call_deferred("add_child",soldier)
				soldier.global_position=Vector2(160-soldier.direction*41,109) #This exact coord will spawn the soldier right outside the inner wall without despawning him in killzone
				await get_tree().create_timer(randf_range(0.1,0.5)).timeout
	
func _on_kill_zone_body_entered(body):
	body.queue_free()
	if $Enemies.get_child_count()==len(self.objs[self.level]):
		spawn_green_soldier()
