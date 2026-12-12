extends Level
class_name Pseudo3d

var base_cleared:=false
var level=6
var action:int
var steps:=0
const mine_x:=8
const Soldier=preload("res://Scenes/green_soldier.tscn")
const Mine=preload("res://Scenes/base_mine.tscn")
const Bomb=preload("res://Scenes/base_grenade.tscn")
const Bullet=preload("res://Scenes/bullet_5.tscn")
const wall_objs=[preload("res://Scenes/wall_core.tscn"),
	preload("res://Scenes/wall_canon.tscn"),
	preload("res://Scenes/wall_big_core.tscn"),
	preload("res://Scenes/wall_core_shield.tscn")]

func _ready() -> void:
	await get_tree().process_frame
	$BaseSpace.texture=load("res://Images/NES - Contra - Stages - Stage 2 & 4.png")
	$BaseSpace.region_rect=Rect2(0,int(!self.is_base1)*224,256,224)
	$BaseSpace/Electro.visible=true
	$BaseSpace/Electro2.visible=true
	$Wall.visible=true
	@warning_ignore("integer_division")
	for i in len(self.wall_coords[level-1]):
		var obj=wall_objs[self.objs[level-1][i]].instantiate()
		obj.global_position=self.wall_coords[level-1][i]
		$Enemies.add_child(obj)
		if !self.is_base1:
			obj.anim.material.set_shader_parameter("isbase2",true)
			obj.anim.material.set_shader_parameter("pallete",load("res://Images/wall_core_color_pallete_2.png"))
	$BaseSpace/ColorRect.modulate.a=1.0
	await get_tree().process_frame
	var tween=get_tree().create_tween()
	tween.tween_property($BaseSpace/ColorRect,"modulate:a",0.0,1.5)
	await tween.finished
	spawn_green_soldier()
	if self.red_spawn[self.level-1]!=Global.Weapons.D:
		$RedSoldierTimer.start(1.0)

func _on_red_soldier_timer_timeout() -> void:
	var red=load("res://Scenes/red_soldier.tscn").instantiate()
	red.global_position=Vector2(119,109)
	red.weapon=self.red_spawn[self.level-1]
	$Enemies.add_child(red)
	
func check_cores():
	self.cores[level-1]-=1
	if self.cores[level-1]==0:
		for i in $Enemies.get_children():
			if i is AreaEnemy or i is SolidEnemy:
				if i.get_collision_layer_value(6):
					i.death()
		$Wall.visible=false
		$BaseSpace/Electro.visible=false
		$BaseSpace/Electro2.visible=false
		$BaseSpace.texture=load("res://Images/base"+str(int(!self.is_base1)+1)+"_finished.png")
		$BaseSpace.region_rect=Rect2(0,0,256,224)
		for core in $Enemies.get_children():
			core.queue_free()
		for x in range(-1,2,2):
			for y in range(-1,2,2):
				var boom=self.blast.instantiate()
				boom.global_position=$Wall.global_position-Vector2(x,y)*16
				self.add_child(boom)
		$CameraFollower/Blast.play()
		$RedSoldierTimer.stop()
		base_cleared=true
		self.steps=0

func advance():
	self.steps+=1
	if self.steps==1:
		if has_node("Weapon"):
			$Weapon.queue_free()
	$BaseSpace.region_rect=Rect2(0+256*self.steps,0,256,224)
	if self.steps>3:
		level+=1
		if level<=self.Levels:
			base_cleared=false
			self._ready()
		else:
			var boss=self.boss_area.instantiate()
			self.get_parent().add_child(boss)
			self.queue_free()

func spawn_green_soldier():
	@warning_ignore("narrowing_conversion")
	#action=clampi(roundi(randfn(1.5,1.02)),0,3) #will pick an integer which will be mapped to Actions enum
	action=[1,2].pick_random()
	match action:
		1,2: #For HOP and WALK
			var soldier=Soldier.instantiate()
			soldier.direction=[-1,1].pick_random()
			soldier.action=action
			$Enemies.call_deferred("add_child",soldier)
			soldier.global_position=Vector2(160-soldier.direction*41,109) #This exact coord will spawn the 
			#soldier right outside the inner wall without despawning him in killzone
		0: #MJ5 
			var dir=[-1,1].pick_random()
			for i in 4:
				var soldier=Soldier.instantiate()
				soldier.action=action
				soldier.direction=dir
				soldier.order=3-i
				$Enemies.call_deferred("add_child",soldier)
				soldier.global_position=Vector2(160-soldier.direction*41,109) #This exact coord will spawn the 
				#soldier right outside the inner wall without despawning him in killzone
				await get_tree().create_timer(2/15.0).timeout
				#simplification of 10px/75px/s which will spawn a green soldier right fter the previous one has 
				#crossed 10 px
		3: #USB
			var dir=[-1,1]
			for i in 2:
				var soldier=Soldier.instantiate()
				soldier.action=action
				soldier.direction=dir[i]
				$Enemies.call_deferred("add_child",soldier)
				soldier.global_position=Vector2(160-soldier.direction*41,109) #This exact coord will spawn the 
				#soldier right outside the inner wall without despawning him in killzone
				await get_tree().create_timer(1.0).timeout
	
func _on_kill_zone_body_entered(body):
	body.queue_free()
	await get_tree().create_timer(0.5).timeout
	var enemies=0
	for child in $Enemies.get_children():
		if child is SolidEnemy:
			enemies+=1
	if enemies==0 and !self.base_cleared:
		spawn_green_soldier()

func _on_mine_timer_timeout():
	if !self.base_cleared:
		var pattern=randi()%4
		print(pattern)
		if pattern<=1:
			for i in 5:
				throw_mine(i)
				if pattern!=0:
					await get_tree().create_timer(0.25).timeout
		elif pattern==2:
			for i in 5:
				throw_mine(4-i)
				await get_tree().create_timer(0.25).timeout
		else:
			throw_mine(2)
			await get_tree().create_timer(0.25).timeout
			for i in [1,0]:
				throw_mine(i)
				throw_mine(4-i)
				await get_tree().create_timer(0.25).timeout
		$MineTimer.start(3.0)

func throw_mine(i:int):
		var mine=Mine.instantiate()
		var x_pos=($Wall/BaseMineSlot.global_position.x-32)+mine_x+i*12
		mine.global_position=Vector2(x_pos,$Wall/BaseMineSlot.global_position.y)
		mine.z_index=1
		$Enemies.add_child(mine)

func throw_bomb():
	var bomb=Bomb.instantiate()
	bomb.global_position=Vector2(0.375*bill.global_position.x+100,96)
	bomb.z_index=1
	$Enemies.add_child(bomb)
	

func _on_bomb_timer_timeout():
	if !self.base_cleared:
		throw_bomb()
		$BombTimer.start(5.0)

func _on_jump_kill_zone_area_entered(area: Area2D) -> void:
	if area.base_y==$CameraFollower/JumpKillZone.global_position.y:
		area.queue_free()


func _on_idle_kill_zone_area_entered(area: Area2D) -> void:
	if area.base_y==$CameraFollower/IdleKillZone.global_position.y:
		area.queue_free()


func _on_prone_kill_zone_area_entered(area: Area2D) -> void:
	if area.base_y==$CameraFollower/ProneKillZone.global_position.y:
		area.queue_free()


func _on_enemy_bullet_kill_zone_area_entered(area: Area2D) -> void:
	area.queue_free()
