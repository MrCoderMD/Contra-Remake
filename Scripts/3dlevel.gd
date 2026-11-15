extends Level
class_name Pseudo3d

var base_cleared:=false
var level=1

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
